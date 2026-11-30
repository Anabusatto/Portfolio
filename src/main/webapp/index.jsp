<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%-- Fragmento: o header.jsp e o footer.jsp já são incluídos por quem chama esta página. --%>

<div class="container blog-layout">

    <jsp:include page="widgets-esquerda.jsp" />

    <article class="blog-content">
        <header class="page-header">
            <h1 id="titulo">Seja muito bem-vindo!</h1>
            <p>Um espaço aconchegante para ser você mesmo!</p>
        </header>

        <h2>Informações que você encontrará neste site</h2>

        <div class="sobre-lista">
            <div>
                <img src="assets/img/coelho.svg" alt="">
                <h3>Nossa história</h3>
                <p>Conheça a proposta deste site e descubra como ele foi criado para reunir informações úteis em um só lugar.</p>
            </div>
            <div>
                <img src="assets/img/joaninha-mini.svg" alt="">
                <h3>Curiosidades</h3>
                <p>Confira conteúdos interessantes, ideias e informações relevantes.</p>
            </div>
            <div>
                <img src="assets/img/morango.svg" alt="">
                <h3>Outras informações</h3>
                <p>Informações de interesse geral ficam disponíveis nas seções de notícias e artigos.</p>
            </div>
        </div>

        <p>Fique atento às novas publicações para acompanhar as informações mais relevantes desta comunidade.</p>

        <!-- página de diário: texto à mão + polaroid -->
        <section class="diario-pagina" aria-labelledby="querido-diario">
            <span class="washi washi--amarelo" style="left:22%"></span>
            <span class="washi washi--azul washi--canto-d"></span>
            <div>
                <p class="data-dia" id="querido-diario">Querido diário <b>♡</b></p>
                <div class="texto-mao">
                    <p>Hoje encontrei um cantinho</p>
                    <p>cheio de ideias e curiosidades</p>
                    <p>tinha chá, flores e muita</p>
                    <p>coisa gostosa pra contar!</p>
                </div>
                <span class="rabisco" aria-hidden="true"></span>
                <ul class="cafe-lista">
                    <li class="feito"><span>Muffin de Leite ninho</span></li>
                    <li><span>Bolo de Cenoura</span></li>
                    <li><span>Biscoitinhos Natalinos</span></li>
                </ul>
            </div>
            <div class="lado">
                <figure class="polaroid">
                    <span class="washi washi--verde"></span>
                    <img src="assets/img/Joaninha Cozinheira na Cozinha Aconchegante.png" alt="Joaninha Cozinheira na Cozinha Aconchegante">
                </figure>
                <span class="etiqueta">Lembrança de hoje</span>
            </div>
        </section>

        <!-- cartão de receita -->
        <section class="receita" aria-labelledby="receita-titulo">
            <img class="adesivo receita-selo" style="--rot:8deg;width:64px" src="assets/img/joaninha-mini.svg" alt="">
            <h2 id="receita-titulo">Biscoitinhos <small>de manteiga com morango</small></h2>
            <div class="receita-corpo">
                <div>
                    <h3>Ingredientes</h3>
                    <ul>
                        <li>200 g de manteiga sem sal</li>
                        <li>1/2 xícara de açúcar</li>
                        <li>2 xícaras de farinha de trigo</li>
                        <li>1 gema + 1 colher (chá) de baunilha</li>
                        <li>1 pitada de sal</li>
                        <li>geleia de morango a gosto</li>
                    </ul>
                    <ol class="receita-passos">
                        <li>Misture a manteiga com o açúcar até virar um creme claro.</li>
                        <li>Junte a gema, a baunilha, o sal e a farinha aos poucos.</li>
                        <li>Faça bolinhas, apoie num papel manteiga e marque o centro com o dedinho.</li>
                        <li>Asse a 180 °C por 12 minutos e recheie com a geleia ainda morna.</li>
                    </ol>
                </div>
                <div class="ilustra">
                    <div class="dica"><b>dica</b>deixe a massa descansar na geladeira por 30 minutos!</div>
                </div>
            </div>
        </section>
    </article>

    <jsp:include page="widgets-direita.jsp" />

</div>

