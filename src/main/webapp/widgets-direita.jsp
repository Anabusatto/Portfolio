<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%-- Coluna direita reutilizável: busca, player, galeria, livros, links e frase.
     Uso:  <jsp:include page="widgets-direita.jsp" /> --%>
<aside class="blog-col blog-col--dir" aria-label="Widgets do diário">

    <section class="widget w-busca">
        <h2>Pesquisar no blog</h2>
        <form action="postagens" method="get" role="search" data-busca>
            <input type="search" name="q" placeholder="receitas, flores…" aria-label="Pesquisar nas publicações" maxlength="60">
            <button type="submit">Buscar</button>
        </form>
        <p class="resultado" aria-live="polite"></p>
    </section>

    <section class="widget w-player">
        <h2>Tocando agora</h2>
        <div class="ipod" data-player>
            <span class="ipod-notas" aria-hidden="true">♪ ♫</span>
            <div class="ipod-tela">
                <div class="topo"><span>B&amp;J RADIO</span><span>♡ 01</span></div>
                <span class="faixa">Bigmouth Strikes Again</span>
                <span class="artista">The &amp; Smiths</span>
                <span class="tempo">0:00 / 3:07</span>
                <div class="ipod-prog"><i></i></div>
            </div>
            <div class="ipod-roda">
                <button class="b b-menu" type="button" tabindex="-1" aria-hidden="true">MENU</button>
                <button class="b b-ant" type="button" data-ant aria-label="Faixa anterior">⏮</button>
                <button class="b b-prox" type="button" data-prox aria-label="Próxima faixa">⏭</button>
                <button class="centro" type="button" data-play aria-label="Tocar">▶</button>
            </div>
        </div>
        <p class="ipod-nota-rodape">(player ilustrativo, só o clima!)</p>
    </section>

    <section class="widget w-galeria">
        <h2>Galeria</h2>
        <div class="galeria" data-galeria>
            <button type="button" data-src="assets/img/galeria-1.svg" data-legenda="piquenique de morangos"><figure class="polaroid"><img src="assets/img/galeria-1.svg" alt="Morangos em um pano xadrez" loading="lazy"><figcaption>morangos</figcaption></figure></button>
            <button type="button" data-src="assets/img/galeria-2.svg" data-legenda="um dia de céu azul"><figure class="polaroid"><img src="assets/img/galeria-2.svg" alt="Colinas verdes sob um céu azul" loading="lazy"><figcaption>céu azul</figcaption></figure></button>
            <button type="button" data-src="assets/img/galeria-3.svg" data-legenda="hora do chá"><figure class="polaroid"><img src="assets/img/galeria-3.svg" alt="Xícara de chá sorridente" loading="lazy"><figcaption>hora do chá</figcaption></figure></button>
            <button type="button" data-src="assets/img/galeria-4.svg" data-legenda="flores do jardim"><figure class="polaroid"><img src="assets/img/galeria-4.svg" alt="Margaridas e uma joaninha" loading="lazy"><figcaption>jardim</figcaption></figure></button>
        </div>
    </section>

    <section class="widget w-livros">
        <h2>Meus livros</h2>
        <button class="livro" type="button" data-livro="receitas-vo" aria-pressed="false"><span class="capa" style="background:#E987A5">♡</span><span><b>Alice no País das Maravilhas</b><small>Lewis Carroll</small></span></button>
        <button class="livro" type="button" data-livro="pequeno-principe" aria-pressed="false"><span class="capa" style="background:#7FA9D1">★</span><span><b>O Pequeno Príncipe</b><small>Saint-Exupéry</small></span></button>
        <button class="livro" type="button" data-livro="jardim-secreto" aria-pressed="false"><span class="capa" style="background:#8DB267">✿</span><span><b>A Bela e a Fera</b><small>Jeanne-Marie Leprince</small></span></button>
        <button class="livro" type="button" data-livro="mulherzinhas" aria-pressed="false"><span class="capa" style="background:#F5A46D">❀</span><span><b>A Divina Comédia</b><small>Dante Alighieri</small></span></button>
        <p class="ipod-nota-rodape">clique para marcar como lido</p>
    </section>

    <section class="widget w-frase" data-frase="frases">
        <h2>Frase do dia</h2>
        <blockquote>“As coisas que fazemos fazem coisas em nós.”</blockquote>
        <button type="button">outra frase ✿</button>
    </section>

    <section class="widget">
        <h2>Link externo</h2>
        <ul class="lista-links">
            <li><a href="https://www.ifc.edu.br" target="_blank" rel="noopener noreferrer">IFC — Campus Videira</a></li>
        </ul>
    </section>

</aside>
