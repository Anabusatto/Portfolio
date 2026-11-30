/* ==========================================================================
   Diário da Joaninha — interações do scrapbook
   Cada bloco é independente e só roda se o elemento existir na página.
   Atributos usados nos JSPs:  data-cal, data-arquivo, data-busca, data-player,
   data-galeria, data-livro, data-frase, data-pager, data-coracao, data-contato
   ========================================================================== */
(function () {
    "use strict";
    /* evita rodar duas vezes se o script for carregado em dobro */
    if (window.__diarioJoaninha) return;
    window.__diarioJoaninha = true;

    var $ = function (s, r) { return (r || document).querySelector(s); };
    var $$ = function (s, r) { return Array.prototype.slice.call((r || document).querySelectorAll(s)); };
    var reduzMovimento = window.matchMedia && window.matchMedia("(prefers-reduced-motion: reduce)").matches;

    /* armazenamento local seguro (pode estar bloqueado) */
    var guardar = {
        ler: function (k, padrao) { try { var v = localStorage.getItem("joaninha:" + k); return v === null ? padrao : JSON.parse(v); } catch (e) { return padrao; } },
        gravar: function (k, v) { try { localStorage.setItem("joaninha:" + k, JSON.stringify(v)); } catch (e) { /* ignora */ } }
    };

    /* ---------- bilhetinho (toast) ---------- */
    var toastEl, toastTimer;
    function bilhete(msg) {
        if (!toastEl) {
            toastEl = document.createElement("div");
            toastEl.className = "toast-nota";
            toastEl.setAttribute("role", "status");
            toastEl.setAttribute("aria-live", "polite");
            document.body.appendChild(toastEl);
        }
        toastEl.textContent = msg;
        toastEl.classList.add("is-on");
        clearTimeout(toastTimer);
        toastTimer = setTimeout(function () { toastEl.classList.remove("is-on"); }, 3200);
    }

    /* ---------- corações que sobem ---------- */
    function coracoes(el) {
        if (reduzMovimento) return;
        var r = el.getBoundingClientRect();
        ["♡", "♥", "✿"].forEach(function (c, i) {
            var s = document.createElement("span");
            s.className = "coracoes-pop";
            s.textContent = c;
            s.style.left = (r.left + r.width / 2 + (i - 1) * 16) + "px";
            s.style.top = (r.top + r.height / 2) + "px";
            s.style.color = ["#E987A5", "#C94B50", "#F5A46D"][i];
            s.style.animationDelay = (i * 80) + "ms";
            document.body.appendChild(s);
            setTimeout(function () { s.remove(); }, 1200);
        });
    }
    /* adesivos respondem ao clique */
    document.addEventListener("click", function (e) {
        var a = e.target.closest && e.target.closest(".deco, .adesivo");
        if (a) coracoes(a);
    });

    /* ---------- imagens quebradas viram uma ilustração ---------- */
    document.addEventListener("error", function (e) {
        var img = e.target;
        if (img && img.tagName === "IMG" && !img.dataset.fallback) {
            img.dataset.fallback = "1";
            img.src = base() + "assets/img/foto-placeholder.svg";
        }
    }, true);
    function base() {
        var s = $('script[src*="scrapbook.js"]');
        return s ? s.getAttribute("src").replace(/assets\/js\/scrapbook\.js.*$/, "") : "";
    }

    /* ---------- calendário ---------- */
    function calendario(box) {
        if (box.dataset.pronto) return; box.dataset.pronto = "1";
        var hoje = new Date();
        var ref = new Date(hoje.getFullYear(), hoje.getMonth(), 1);
        var semana = ["D", "S", "T", "Q", "Q", "S", "S"];
        var fmt = new Intl.DateTimeFormat("pt-BR", { month: "long", year: "numeric" });
        var topo = document.createElement("div"); topo.className = "cal-topo";
        var ant = document.createElement("button"); ant.type = "button"; ant.textContent = "◀"; ant.setAttribute("aria-label", "Mês anterior");
        var prox = document.createElement("button"); prox.type = "button"; prox.textContent = "▶"; prox.setAttribute("aria-label", "Próximo mês");
        var titulo = document.createElement("strong"); titulo.setAttribute("aria-live", "polite");
        topo.appendChild(ant); topo.appendChild(titulo); topo.appendChild(prox);
        var grade = document.createElement("div"); grade.className = "cal-grade";
        var rodape = document.createElement("p"); rodape.className = "cal-rodape";
        box.appendChild(topo); box.appendChild(grade); box.appendChild(rodape);

        function desenhar() {
            titulo.textContent = fmt.format(ref);
            grade.innerHTML = "";
            semana.forEach(function (d) { var s = document.createElement("span"); s.className = "sem"; s.textContent = d; grade.appendChild(s); });
            var primeiro = ref.getDay();
            var total = new Date(ref.getFullYear(), ref.getMonth() + 1, 0).getDate();
            for (var i = 0; i < primeiro; i++) grade.appendChild(document.createElement("span"));
            for (var d = 1; d <= total; d++) {
                var s = document.createElement("span"); s.className = "dia"; s.textContent = d;
                if (d === hoje.getDate() && ref.getMonth() === hoje.getMonth() && ref.getFullYear() === hoje.getFullYear()) { s.classList.add("hoje"); s.setAttribute("aria-label", "hoje"); }
                grade.appendChild(s);
            }
            rodape.textContent = "hoje é dia " + hoje.getDate() + " ♡";
        }
        ant.addEventListener("click", function () { ref.setMonth(ref.getMonth() - 1); desenhar(); });
        prox.addEventListener("click", function () { ref.setMonth(ref.getMonth() + 1); desenhar(); });
        desenhar();
    }

    /* ---------- publicações: arquivo, busca, paginação, curtidas ---------- */
    function publicacoes() {
        var lista = $(".posts-list");
        var cards = lista ? $$(".blog-card", lista) : [];
        var porPagina = 3;
        var pagina = 1;
        var termo = "";
        var pager = $("[data-pager]");
        var info = $("[data-busca] .resultado");

        /* arquivo na lateral */
        var arq = $("[data-arquivo]");
        if (arq) {
            arq.innerHTML = "";
            if (!cards.length) {
                var p = document.createElement("li");
                var a = document.createElement("a"); a.href = "postagens"; a.textContent = "Ver todas as publicações";
                p.appendChild(a); arq.appendChild(p);
            }
            cards.forEach(function (c, i) {
                if (!c.id) c.id = "post-" + (c.dataset.id || i + 1);
                var li = document.createElement("li");
                var a = document.createElement("a");
                a.href = "#" + c.id;
                a.textContent = ($("h2", c) || {}).textContent || "Publicação " + (i + 1);
                a.addEventListener("click", function (ev) {
                    var pos = visiveis().indexOf(c);
                    if (pos === -1) { ev.preventDefault(); termo = ""; resetBusca(); pos = cards.indexOf(c); }
                    pagina = Math.floor(pos / porPagina) + 1; render();
                    setTimeout(function () { c.scrollIntoView({ behavior: reduzMovimento ? "auto" : "smooth", block: "center" }); }, 30);
                });
                li.appendChild(a); arq.appendChild(li);
            });
        }

        function texto(c) { return (c.textContent || "").toLowerCase(); }
        function visiveis() { return cards.filter(function (c) { return !termo || texto(c).indexOf(termo) !== -1; }); }

        function render() {
            var v = visiveis();
            var paginas = Math.max(1, Math.ceil(v.length / porPagina));
            if (pagina > paginas) pagina = paginas;
            cards.forEach(function (c) { c.classList.add("is-hidden"); });
            v.slice((pagina - 1) * porPagina, pagina * porPagina).forEach(function (c) { c.classList.remove("is-hidden"); });

            var vazio = $(".sem-resultado");
            if (cards.length && !v.length) {
                if (!vazio) { vazio = document.createElement("div"); vazio.className = "sem-resultado"; lista.appendChild(vazio); }
                vazio.textContent = "Nada encontrado para “" + termo + "”… tente outra palavrinha ♡";
            } else if (vazio) { vazio.remove(); }

            if (info) info.textContent = termo ? (v.length + (v.length === 1 ? " página encontrada" : " páginas encontradas")) : "";
            if (!pager) return;
            pager.innerHTML = "";
            if (v.length <= porPagina) return;
            function btn(rot, alvo, extra) {
                var b = document.createElement("button"); b.type = "button"; b.textContent = rot;
                if (extra === "atual") b.setAttribute("aria-current", "page");
                if (extra === "off") b.disabled = true;
                b.addEventListener("click", function () { pagina = alvo; render(); lista.scrollIntoView({ behavior: reduzMovimento ? "auto" : "smooth", block: "start" }); });
                pager.appendChild(b);
            }
            btn("◀ anterior", pagina - 1, pagina === 1 ? "off" : "");
            for (var i = 1; i <= paginas; i++) btn(String(i), i, i === pagina ? "atual" : "");
            btn("próxima ▶", pagina + 1, pagina === paginas ? "off" : "");
            var t = document.createElement("div"); t.className = "pager-info";
            t.textContent = "página " + pagina + " de " + paginas + " · " + v.length + " publicações";
            pager.appendChild(t);
        }

        /* busca */
        var form = $("[data-busca]");
        var campo = form ? $("input[name=q]", form) : null;
        function resetBusca() { if (campo) campo.value = ""; }
        if (form && campo && cards.length) {
            var q = new URLSearchParams(location.search).get("q");
            if (q) { campo.value = q; termo = q.trim().toLowerCase(); }
            form.addEventListener("submit", function (ev) { ev.preventDefault(); termo = campo.value.trim().toLowerCase(); pagina = 1; render(); });
            campo.addEventListener("input", function () { termo = campo.value.trim().toLowerCase(); pagina = 1; render(); });
        }

        /* curtidas */
        var curtidas = guardar.ler("curtidas", {});
        $$("[data-coracao]").forEach(function (b) {
            var id = b.dataset.coracao;
            var n = $(".n", b);
            function pintar() {
                var on = !!curtidas[id];
                b.setAttribute("aria-pressed", on ? "true" : "false");
                if (n) n.textContent = on ? "adorei!" : "gostei";
            }
            pintar();
            b.addEventListener("click", function () {
                curtidas[id] = !curtidas[id]; guardar.gravar("curtidas", curtidas); pintar();
                if (curtidas[id]) coracoes(b);
            });
        });

        if (cards.length) render();
    }

    /* ---------- player (ilustrativo) ---------- */
    function player(el) {
        var faixas = [
            { n: "Receita de domingo", a: "Biscoitos & Cia", t: 187 },
            { n: "Chá de morango", a: "Joaninha Lo-fi", t: 214 },
            { n: "Carta para o verão", a: "Cantinho Sonoro", t: 162 },
            { n: "Flores no caderno", a: "Margarida Beat", t: 203 }
        ];
        var i = guardar.ler("faixa", 0) % faixas.length;
        var seg = 0, timer = null;
        var nome = $(".faixa", el), art = $(".artista", el), tempo = $(".tempo", el), barra = $(".ipod-prog i", el), play = $("[data-play]", el);
        function mm(s) { return Math.floor(s / 60) + ":" + ("0" + (s % 60)).slice(-2); }
        function pintar() {
            var f = faixas[i];
            nome.textContent = f.n; art.textContent = f.a;
            tempo.textContent = mm(seg) + " / " + mm(f.t);
            barra.style.width = (seg / f.t * 100) + "%";
            el.classList.toggle("is-playing", !!timer);
            play.textContent = timer ? "❚❚" : "▶";
            play.setAttribute("aria-label", timer ? "Pausar" : "Tocar");
        }
        function passo() { seg++; if (seg >= faixas[i].t) { troca(1); } pintar(); }
        function alterna() { if (timer) { clearInterval(timer); timer = null; } else { timer = setInterval(passo, 1000); } pintar(); }
        function troca(d) { i = (i + d + faixas.length) % faixas.length; seg = 0; guardar.gravar("faixa", i); pintar(); }
        play.addEventListener("click", alterna);
        $("[data-ant]", el).addEventListener("click", function () { troca(-1); });
        $("[data-prox]", el).addEventListener("click", function () { troca(1); });
        pintar();
    }

    /* ---------- galeria com lightbox ---------- */
    function galeria(box) {
        var botoes = $$("button[data-src]", box);
        var lb = document.createElement("div");
        lb.className = "lightbox"; lb.setAttribute("role", "dialog"); lb.setAttribute("aria-modal", "true"); lb.setAttribute("aria-label", "Foto ampliada");
        lb.innerHTML = '<figure><button type="button" class="fechar" aria-label="Fechar">✕</button><button type="button" class="ant" aria-label="Foto anterior">◀</button><img alt=""><figcaption></figcaption><button type="button" class="prox" aria-label="Próxima foto">▶</button></figure>';
        document.body.appendChild(lb);
        var img = $("img", lb), cap = $("figcaption", lb), atual = 0, ultimo = null;
        function mostrar(n) {
            atual = (n + botoes.length) % botoes.length;
            img.src = botoes[atual].dataset.src; img.alt = botoes[atual].dataset.legenda || "";
            cap.textContent = botoes[atual].dataset.legenda || "";
        }
        function abrir(n) { ultimo = document.activeElement; mostrar(n); lb.classList.add("is-on"); $(".fechar", lb).focus(); }
        function fechar() { lb.classList.remove("is-on"); if (ultimo) ultimo.focus(); }
        botoes.forEach(function (b, n) { b.addEventListener("click", function () { abrir(n); }); });
        $(".fechar", lb).addEventListener("click", fechar);
        $(".ant", lb).addEventListener("click", function () { mostrar(atual - 1); });
        $(".prox", lb).addEventListener("click", function () { mostrar(atual + 1); });
        lb.addEventListener("click", function (e) { if (e.target === lb) fechar(); });
        document.addEventListener("keydown", function (e) {
            if (!lb.classList.contains("is-on")) return;
            if (e.key === "Escape") fechar();
            if (e.key === "ArrowLeft") mostrar(atual - 1);
            if (e.key === "ArrowRight") mostrar(atual + 1);
        });
    }

    /* ---------- livros lidos ---------- */
    function livros() {
        var lidos = guardar.ler("livros", {});
        $$("[data-livro]").forEach(function (b) {
            var id = b.dataset.livro;
            b.setAttribute("aria-pressed", lidos[id] ? "true" : "false");
            b.addEventListener("click", function () {
                lidos[id] = !lidos[id]; guardar.gravar("livros", lidos);
                b.setAttribute("aria-pressed", lidos[id] ? "true" : "false");
                if (lidos[id]) coracoes(b);
            });
        });
    }

    /* ---------- frase do dia e fatos de joaninha (data-frase="frases" | "fatos") ---------- */
    var LISTAS = {
        frases: [
            "As coisas que fazemos fazem coisas em nós.",
            "A felicidade fica linda em você!",
            "Pequenos passos também chegam longe.",
            "Receita boa é a que cheira a casa.",
            "Guarde as lembranças como flores num caderno.",
            "Hoje é um bom dia para colar uma estrelinha."
        ],
        fatos: [
            "Muita gente acredita que avistar uma joaninha traz boa sorte!",
            "As joaninhas adoram comer pulgões, grandes aliadas do jardim.",
            "As pintinhas e as cores ajudam a avisar: não sou uma boa refeição!",
            "Sob o casco vermelho, as joaninhas escondem asas para voar.",
            "Existem milhares de espécies de joaninhas pelo mundo."
        ]
    };
    function frases(box) {
        var lista = LISTAS[box.dataset.frase] || LISTAS.frases;
        var q = $("blockquote", box), b = $("button", box);
        var n = new Date().getDate() % lista.length;
        function mostrar() { q.textContent = "\u201c" + lista[n] + "\u201d"; }
        mostrar();
        b.addEventListener("click", function () { n = (n + 1) % lista.length; mostrar(); coracoes(b); });
    }

    /* ---------- lista de tarefas da página de diário ---------- */
    function checklist() {
        $$(".cafe-lista li").forEach(function (li) {
            li.setAttribute("tabindex", "0"); li.setAttribute("role", "checkbox");
            li.setAttribute("aria-checked", li.classList.contains("feito") ? "true" : "false");
            function alterna() { var on = li.classList.toggle("feito"); li.setAttribute("aria-checked", on ? "true" : "false"); }
            li.addEventListener("click", alterna);
            li.addEventListener("keydown", function (e) { if (e.key === " " || e.key === "Enter") { e.preventDefault(); alterna(); } });
        });
    }

    /* ---------- contatos (recado local) ---------- */
    function contato(form) {
        var btn = $("button", form), nome = $("input", form), msg = $("textarea", form);
        btn.addEventListener("click", function () {
            if (!msg.value.trim()) { bilhete("Escreva um recadinho primeiro ♡"); msg.focus(); return; }
            var quem = nome.value.trim() || "amiga(o)";
            bilhete("Recado guardado, " + quem + "! Obrigada pela cartinha ✉");
            coracoes(btn); form.reset();
        });
    }

    /* ---------- partida ---------- */
    function iniciar() {
        $$("[data-cal]").forEach(calendario);
        $$("[data-player]").forEach(player);
        $$("[data-galeria]").forEach(galeria);
        $$("[data-frase]").forEach(frases);
        $$("[data-contato]").forEach(contato);
        livros(); checklist(); publicacoes();
    }
    if (document.readyState === "loading") document.addEventListener("DOMContentLoaded", iniciar); else iniciar();
})();
