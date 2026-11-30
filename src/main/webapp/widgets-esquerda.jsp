<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%-- Coluna esquerda reutilizável: perfil, arquivo, calendário e adesivos.
     Uso:  <jsp:include page="widgets-esquerda.jsp" /> --%>
<aside class="blog-col blog-col--esq" aria-label="Perfil do diário">

    <section class="widget w-perfil">
        <figure class="polaroid avatar">
            <img src="assets/img/mascote blog.jpg" alt="Jolie, a joaninha, mascote do diário">
        </figure>
        <strong>Oiie, aqui é a Jolie!</strong>
        <p>Este é meu cantinho de ideias, receitas e memórias adoráveis.</p>
    </section>

    <section class="widget w-arquivo hide-sm">
        <h2>Meu arquivo</h2>
        <ul class="lista-links" data-arquivo>
            <li><a href="postagens">Todas as notícias</a></li>
        </ul>
    </section>

    <section class="widget hide-sm">
        <h2>Tenha um bom dia!</h2>
        <div class="cal" data-cal></div>
    </section>

    <section class="widget w-fato hide-sm" data-frase="fatos">
        <h2>Você sabia?</h2>
        <img class="adesivo fato-joaninha" style="--rot:-8deg" src="assets/img/joaninha-mini.svg" alt="">
        <blockquote></blockquote>
        <button type="button">outro fato</button>
    </section>

</aside>
