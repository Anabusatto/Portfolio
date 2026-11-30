<%@page contentType="text/html" pageEncoding="UTF-8"%>

<jsp:include page="header.jsp"/>
    <div class="container blog-layout">
        <aside class="blog-sidebar profile-card">
            <img src="assets/img/mascote blog.jpg" alt="Jolie, a joaninha">
            <strong>Bem-vindo ao Diário da Joaninha</strong>
            <p>Receitas, Encontros e Pequenos Momentos Guardados com Carinho.</p>
            <span class="etiqueta">Ass: Jolie, a joaninha</span>
        </aside>
        <article class="blog-content">
            <header class="page-header">
                <h1>Sobre este cantinho</h1>
                <p>Páginas simples de uma vida cheia de detalhes</p>
            </header>
            <p><strong>Nosso cantinho</strong> é um espaço feito para reunir histórias bonitas, projetos criativos e novidades da comunidade.</p>
            <p>Inspirado nos cadernos de recortes antigos, cada publicação pode guardar uma fotografia, uma receita, uma curiosidade ou uma lembrança especial.</p>
            <p>Fique à vontade para explorar as notícias e conhecer os projetos.</p>

            <div class="sobre-lista">
                <div><img src="assets/img/camera.svg" alt=""><h3>Fotografias</h3><p>Cada lembrança vira uma polaroid colada no caderno.</p></div>
                <div><img src="assets/img/bolo.svg" alt=""><h3>Receitas</h3><p>Passo a passo com cheirinho de cozinha da vovó.</p></div>
                <div><img src="assets/img/margarida.svg" alt=""><h3>Pequenas coisas</h3><p>Flores, canções e comidinhas.</p></div>
            </div>
        </article>
        <aside class="blog-sidebar">
            <h2>Nosso lembrete</h2>
            <div class="stamp">♡<br>A felicidade fica linda em você!</div>
            <div class="moldura-adesivos" aria-hidden="true">
                <img class="adesivo" style="--rot:8deg" src="assets/img/joaninha-mini.svg" alt="">
            </div>
        </aside>
    </div>
<jsp:include page="footer.jsp"/>
