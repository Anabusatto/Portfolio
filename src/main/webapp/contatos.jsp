<%@page contentType="text/html" pageEncoding="UTF-8"%>

<jsp:include page="header.jsp"/>
    <div class="container blog-layout">
        <aside class="blog-sidebar">
            <h2>Você sabia?</h2>
            <p class="mao">Muita gente acredita que avistar uma joaninha traz boa sorte!</p>
            <div class="moldura-adesivos" aria-hidden="true">
                <img class="adesivo" style="--rot:-6deg" src="assets/img/joaninha-mini.svg" alt="">
            </div>
        </aside>
        <article class="blog-content">
            <header class="page-header">
                <h1>Contatos</h1>
                <p>Escreva uma carta para o nosso cantinho</p>
            </header>
            <p><strong>Quer compartilhar uma sugestão?</strong> Use esta página para deixar um recado sobre ideias, projetos ou conteúdos que gostaria de ver por aqui.</p>
            <form class="carta-form" data-contato>
                <img class="selo adesivo" src="assets/img/joaninha-mini.svg" alt="" style="--rot:8deg">
                <div class="mb-3">
                    <label class="form-label" for="nomeContato">Seu nome</label>
                    <input class="form-control" id="nomeContato" type="text" placeholder="Como podemos chamar você?">
                </div>
                <div class="mb-3">
                    <label class="form-label" for="mensagemContato">Mensagem</label>
                    <textarea class="form-control" id="mensagemContato" rows="5" placeholder="Escreva seu recado..."></textarea>
                </div>
                <button class="btn btn-primary mb-3" type="button">Enviar recado ♡</button>
            </form>
        </article>
        <aside class="blog-sidebar">
            <h2>Horários</h2>
            <p>Estamos sempre gostando de novidades e cuidando das próximas páginas do diário.</p>
            <div class="stamp">✉<br>cartas são bem-vindas</div>
        </aside>
    </div>
<jsp:include page="footer.jsp"/>
