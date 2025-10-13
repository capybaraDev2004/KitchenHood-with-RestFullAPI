(function(){
    // Widget Chatbot nổi ở góc phải dưới, tránh dùng màu tím theo yêu cầu
    const API_URL = '/api/v1/chatbot/message'; // REST endpoint đã khai báo

    let container, toggleBtn, panel, header, body, footer, input, sendBtn, typingNode;

    function createEl(tag, className, html){
        const el = document.createElement(tag);
        if (className) el.className = className;
        if (html) el.innerHTML = html;
        return el;
    }

    function ensureStyles(){
        if (document.getElementById('chatbot-widget-styles')) return;
        const style = document.createElement('style');
        style.id = 'chatbot-widget-styles';
        style.textContent = `
        .kh-chatbot-container{position:fixed;right:20px;bottom:20px;z-index:1055;}
        .kh-chatbot-toggle{width:56px;height:56px;border-radius:50%;border:none;background:linear-gradient(135deg,#3498db,#2980b9);color:#fff;box-shadow:0 10px 25px rgba(41,128,185,.35);display:flex;align-items:center;justify-content:center;cursor:pointer}
        .kh-chatbot-toggle:hover{transform:translateY(-2px);box-shadow:0 16px 35px rgba(41,128,185,.45)}
        .kh-chatbot-panel{width:340px;max-width:92vw;height:460px;background:#fff;border-radius:16px;box-shadow:0 20px 45px rgba(0,0,0,.18);display:none;flex-direction:column;overflow:hidden}
        .kh-chatbot-header{background:linear-gradient(135deg,#3498db,#1e40af);color:#fff;padding:12px 14px;display:flex;align-items:center;justify-content:space-between}
        .kh-chatbot-header .title{font-weight:700}
        .kh-chatbot-body{flex:1;background:#f1f5f9;padding:12px;overflow:auto}
        .kh-chatbot-footer{display:flex;gap:8px;padding:10px;background:#ffffff;border-top:1px solid #e2e8f0}
        .kh-chatbot-input{flex:1;border:1px solid #e2e8f0;border-radius:12px;padding:10px 12px;outline:none}
        .kh-chatbot-send{border:none;border-radius:10px;background:#3498db;color:#fff;padding:0 14px}
        .kh-bubble{max-width:85%;padding:10px 12px;border-radius:12px;margin:8px 0;box-shadow:0 2px 6px rgba(0,0,0,.06);white-space:pre-wrap}
        .kh-bubble.user{background:#e3f2fd;color:#0f172a;margin-left:auto;border-top-right-radius:6px}
        .kh-bubble.bot{background:#ffffff;color:#0f172a;margin-right:auto;border-top-left-radius:6px}
        .kh-typing{display:flex;align-items:center;gap:6px;background:#fff;color:#64748b;border-radius:12px;padding:8px 10px;margin:8px 0;max-width:60%}
        .kh-dot{width:6px;height:6px;border-radius:50%;background:#94a3b8;animation:kh-blink 1.2s infinite}
        .kh-dot:nth-child(2){animation-delay:.2s}
        .kh-dot:nth-child(3){animation-delay:.4s}
        @keyframes kh-blink{0%,80%,100%{opacity:.3}40%{opacity:1}}
        `;
        document.head.appendChild(style);
    }

    function appendBubble(text, who){
        const bubble = createEl('div', `kh-bubble ${who}`);
        bubble.textContent = text;
        body.appendChild(bubble);
        body.scrollTop = body.scrollHeight;
    }

    function showTyping(){
        removeTyping();
        const wrap = createEl('div', 'kh-typing');
        wrap.appendChild(createEl('span','kh-dot'));
        wrap.appendChild(createEl('span','kh-dot'));
        wrap.appendChild(createEl('span','kh-dot'));
        body.appendChild(wrap);
        typingNode = wrap;
        body.scrollTop = body.scrollHeight;
    }

    function removeTyping(){
        if (typingNode && typingNode.parentNode) typingNode.parentNode.removeChild(typingNode);
        typingNode = null;
    }

    async function sendMessage(){
        const text = (input.value||'').trim();
        if(!text) return;
        appendBubble(text, 'user');
        input.value = '';
        showTyping();
        try{
            const res = await fetch(API_URL, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ message: text })
            });
            const json = await res.json();
            removeTyping();
            if (json && json.success) {
                appendBubble(json.answer, 'bot');
            } else {
                appendBubble(json.error || 'Xin lỗi, hệ thống bận. Vui lòng thử lại.', 'bot');
            }
        }catch(e){
            removeTyping();
            appendBubble('Có lỗi kết nối. Vui lòng thử lại.', 'bot');
        }
    }

    function mount(){
        ensureStyles();
        container = createEl('div', 'kh-chatbot-container');
        toggleBtn = createEl('button', 'kh-chatbot-toggle', '<i class="fas fa-comments"></i>');
        panel = createEl('div', 'kh-chatbot-panel');
        header = createEl('div', 'kh-chatbot-header');
        header.appendChild(createEl('div', 'title', '<i class="fas fa-robot me-2"></i>Trợ lý KitchenHood'));
        const closeBtn = createEl('button', 'btn btn-sm btn-light');
        closeBtn.innerHTML = '<i class="fas fa-times"></i>';
        closeBtn.onclick = () => { panel.style.display='none'; };
        header.appendChild(closeBtn);

        body = createEl('div', 'kh-chatbot-body');
        footer = createEl('div', 'kh-chatbot-footer');
        input = createEl('input', 'kh-chatbot-input');
        input.placeholder = 'Nhập câu hỏi của bạn...';
        sendBtn = createEl('button', 'kh-chatbot-send', '<i class="fas fa-paper-plane"></i>');

        sendBtn.addEventListener('click', sendMessage);
        input.addEventListener('keydown', function(e){ if(e.key==='Enter' && !e.shiftKey){ e.preventDefault(); sendMessage(); }});

        footer.appendChild(input);
        footer.appendChild(sendBtn);
        panel.appendChild(header);
        panel.appendChild(body);
        panel.appendChild(footer);
        container.appendChild(panel);
        container.appendChild(toggleBtn);
        document.body.appendChild(container);

        toggleBtn.addEventListener('click', function(){
            const visible = panel.style.display === 'flex';
            panel.style.display = visible ? 'none' : 'flex';
            if (!visible && body.children.length === 0){
                // Lời chào ban đầu
                appendBubble('Xin chào! Tôi có thể hỗ trợ gì cho bạn về máy hút mùi?', 'bot');
            }
        });
    }

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', mount);
    } else {
        mount();
    }
})();


