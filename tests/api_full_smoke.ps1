$ErrorActionPreference = 'Continue'

param(
  [string]$BaseUrl,
  [string]$Token
)

if (-not $BaseUrl -or -not $Token) { throw 'Usage: -BaseUrl http://127.0.0.1:8000/api/v1 -Token <bearer>' }

$headers = @{ 'Authorization' = "Bearer $Token"; 'Accept'='application/json'; 'Content-Type'='application/json' }
$results = New-Object System.Collections.Generic.List[object]

function Try-Step {
  param($name, $method, $url, $action)
  try {
    $data = & $action
    $ok = $true
    $status = 200
    $note = ''
    if ($null -ne $data -and $data.PSObject.Properties.Name -contains 'success') { $ok = [bool]$data.success }
    if ($null -ne $data -and $data.PSObject.Properties.Name -contains 'message') { $note = $data.message }
    $results.Add([pscustomobject]@{ step=$name; method=$method; url=$url; ok=$ok; note=$note }) | Out-Null
    return $data
  } catch {
    $results.Add([pscustomobject]@{ step=$name; method=$method; url=$url; ok=$false; note=$_.Exception.Message }) | Out-Null
    return $null
  }
}

# 1) Auth/user
$user = Try-Step 'Get user' 'GET' '/user' { Invoke-RestMethod -Uri "$BaseUrl/user" -Headers $headers -Method GET }
$meId = $null; if ($user) { $meId = $user.data.user.id }

# 2) Products & Categories
$products = Try-Step 'List products' 'GET' '/products' { Invoke-RestMethod -Uri "$BaseUrl/products?per_page=5" -Headers $headers -Method GET }
$productId = $null; if ($products) { $productId = $products.data.data[0].id }
$categories = Try-Step 'List categories' 'GET' '/categories' { Invoke-RestMethod -Uri "$BaseUrl/categories" -Headers $headers -Method GET }

# 3) News CRUD
$newsId = $null
$newsCreate = Try-Step 'Create news' 'POST' '/news' {
  $body = @{ title='Tin test API'; excerpt='Tóm tắt'; content='Nội dung'; image=''; category='xu-hướng'; is_featured=$false; is_published=$true } | ConvertTo-Json
  Invoke-RestMethod -Uri "$BaseUrl/news" -Headers $headers -Method POST -Body $body
}
if ($newsCreate) { $newsId = $newsCreate.data.id }
if ($newsId) { Try-Step 'Update news' 'PUT' "/news/$newsId" { $b=@{ title='Tin test API (sửa)'; is_published=$true }|ConvertTo-Json; Invoke-RestMethod -Uri "$BaseUrl/news/$newsId" -Headers $headers -Method PUT -Body $b } | Out-Null }
if ($newsId) { Try-Step 'Delete news' 'DELETE' "/news/$newsId" { Invoke-RestMethod -Uri "$BaseUrl/news/$newsId" -Headers $headers -Method DELETE } | Out-Null }

# 4) FAQ CRUD
$faqId = $null
$faqCreate = Try-Step 'Create FAQ' 'POST' '/faqs' {
  $b=@{ question='FAQ test'; answer='2-5 ngày'; sort_order=999; is_visible=$true }|ConvertTo-Json
  Invoke-RestMethod -Uri "$BaseUrl/faqs" -Headers $headers -Method POST -Body $b
}
if ($faqCreate) { $faqId = $faqCreate.data.id }
if ($faqId) { Try-Step 'Update FAQ' 'PUT' "/faqs/$faqId" { $b=@{ answer='3-7 ngày' }|ConvertTo-Json; Invoke-RestMethod -Uri "$BaseUrl/faqs/$faqId" -Headers $headers -Method PUT -Body $b } | Out-Null }
if ($faqId) { Try-Step 'Delete FAQ' 'DELETE' "/faqs/$faqId" { Invoke-RestMethod -Uri "$BaseUrl/faqs/$faqId" -Headers $headers -Method DELETE } | Out-Null }

# 5) Category CRUD (admin)
$catNewId = $null
$catCreate = Try-Step 'Create category' 'POST' '/categories' { $b=@{ name='Danh mục test API' }|ConvertTo-Json; Invoke-RestMethod -Uri "$BaseUrl/categories" -Headers $headers -Method POST -Body $b }
if ($catCreate) { $catNewId=$catCreate.data.id }
if ($catNewId) { Try-Step 'Update category' 'PUT' "/categories/$catNewId" { $b=@{ name='Danh mục test API (sửa)' }|ConvertTo-Json; Invoke-RestMethod -Uri "$BaseUrl/categories/$catNewId" -Headers $headers -Method PUT -Body $b } | Out-Null }
if ($catNewId) { Try-Step 'Delete category' 'DELETE' "/categories/$catNewId" { Invoke-RestMethod -Uri "$BaseUrl/categories/$catNewId" -Headers $headers -Method DELETE } | Out-Null }

# 6) Inventory
if ($productId) { Try-Step 'Inventory list' 'GET' '/inventory' { Invoke-RestMethod -Uri "$BaseUrl/inventory" -Headers $headers -Method GET } | Out-Null }
if ($productId) { Try-Step 'Inventory add-stock' 'POST' "/inventory/$productId/add-stock" { $b=@{ quantity=1; notes='add stock api' }|ConvertTo-Json; Invoke-RestMethod -Uri "$BaseUrl/inventory/$productId/add-stock" -Headers $headers -Method POST -Body $b } | Out-Null }
Try-Step 'Inventory history' 'GET' '/inventory/history' { Invoke-RestMethod -Uri "$BaseUrl/inventory/history?per_page=5" -Headers $headers -Method GET } | Out-Null

# 7) Cart -> Checkout -> Orders -> Payment
$cartItemId=$null
if ($productId) {
  Try-Step 'Cart add' 'POST' '/cart/add' { $b=@{ product_id=$productId; quantity=1 }|ConvertTo-Json; Invoke-RestMethod -Uri "$BaseUrl/cart/add" -Headers $headers -Method POST -Body $b } | Out-Null
  $cart = Try-Step 'Cart get' 'GET' '/cart' { Invoke-RestMethod -Uri "$BaseUrl/cart" -Headers $headers -Method GET }
  if ($cart) { $cartItemId=$cart.data.cart.items[0].id }
  if ($cartItemId) { Try-Step 'Select items' 'POST' '/cart/select-items' { $b=@{ selected_items=@($cartItemId) }|ConvertTo-Json; Invoke-RestMethod -Uri "$BaseUrl/cart/select-items" -Headers $headers -Method POST -Body $b } | Out-Null }
}

$orderId=$null
$chk = Try-Step 'Checkout' 'POST' '/checkout' {
  $b=@{ shipping_name="Nguyễn Văn A"; shipping_phone="0123456789"; shipping_address="Số 123, đường ABC"; shipping_province_id=1; shipping_province_name="Hà Nội"; shipping_district_id=1; shipping_district_name="Cầu Giấy"; shipping_ward_id=1; shipping_ward_name="Dịch Vọng"; payment_method="momo"; notes="API smoke" }|ConvertTo-Json
  Invoke-RestMethod -Uri "$BaseUrl/checkout" -Headers $headers -Method POST -Body $b
}
if ($chk) { $orderId=$chk.data.order.id }

if ($orderId) {
  Try-Step 'Orders list' 'GET' '/orders' { Invoke-RestMethod -Uri "$BaseUrl/orders" -Headers $headers -Method GET } | Out-Null
  Try-Step 'Order show' 'GET' "/orders/$orderId" { Invoke-RestMethod -Uri "$BaseUrl/orders/$orderId" -Headers $headers -Method GET } | Out-Null
  Try-Step 'Payment MoMo' 'POST' "/payment/momo/$orderId" { Invoke-RestMethod -Uri "$BaseUrl/payment/momo/$orderId" -Headers $headers -Method POST } | Out-Null
  Try-Step 'Order status' 'GET' "/orders/$orderId/status" { Invoke-RestMethod -Uri "$BaseUrl/orders/$orderId/status" -Headers $headers -Method GET } | Out-Null
  Try-Step 'Order cancel' 'POST' "/orders/$orderId/cancel" { Invoke-RestMethod -Uri "$BaseUrl/orders/$orderId/cancel" -Headers $headers -Method POST } | Out-Null
}

# 8) User management (show self)
if ($meId) {
  Try-Step 'User show' 'GET' "/users/$meId" { Invoke-RestMethod -Uri "$BaseUrl/users/$meId" -Headers $headers -Method GET } | Out-Null
}

# 9) Chat (self to self)
if ($meId) {
  Try-Step 'Chat send' 'POST' '/chat/send' { $b=@{ receiver_id=$meId; message='Ping' }|ConvertTo-Json; Invoke-RestMethod -Uri "$BaseUrl/chat/send" -Headers $headers -Method POST -Body $b } | Out-Null
  Try-Step 'Chat history' 'GET' "/chat/history/$meId" { Invoke-RestMethod -Uri "$BaseUrl/chat/history/$meId" -Headers $headers -Method GET } | Out-Null
}

$results | ConvertTo-Json -Depth 6

