<!doctype html>
<html lang="pt-br">
    <head>
        <title>Diário da Joaninha</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <meta name="theme-color" content="#F3B5C5">
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=DM+Serif+Display&family=Fredoka:wght@400;500;600&family=Mali:wght@400;600;700&family=Nunito:wght@400;600;700&display=swap" rel="stylesheet">
        <script src="assets/js/jquery-3.7.1.min.js" type="text/javascript"></script>
        <script src="assets/js/bootstrap.bundle.min.js" type="text/javascript"></script>
        <script src="assets/js/scrapbook.js" defer type="text/javascript"></script>
        <link href="assets/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
        <link rel="stylesheet" href="assets/css/estilos.css"/>
        <link rel="shortcut icon" href="assets/img/joaninha.svg" type="image/svg+xml">
    </head>
    <body>
        <a class="visually-hidden-focusable btn btn-primary position-absolute" href="#conteudo">Pular para o conteÃºdo</a>
        <header class="site-header">
            <div class="container brand-row">
                <!-- adesivos decorativos (alt vazio: enfeite) -->
                <img class="deco deco-morango" src="assets/img/morango.svg" alt="">
                <img class="deco deco-cereja" src="assets/img/cereja.svg" alt="">
                <img class="deco deco-joaninha deco-joaninha-1" src="assets/img/joaninha-mini.svg" alt="">
                <img class="deco deco-joaninha deco-joaninha-2" src="assets/img/joaninha-mini.svg" alt="">
                <img class="deco deco-margarida" src="assets/img/margarida.svg" alt="">
                <img class="deco deco-camera" src="assets/img/camera.svg" alt="">

                <a class="brand" href="index">
                    <span class="brand-logo"><img src="assets/img/mascote blog.jpg" alt="Jolie, a joaninha, mascote do diÃ¡rio"></span>
                    <span class="brand-text">
                        <strong>Diário da Joaninha</strong>
                        <span>Receitas, lembranças e pequenas descobertas!</span>
                    </span>
                </a>
            </div>
            <div class="blog-nav">
                <div class="container">
                    <nav class="navbar navbar-expand-lg" aria-label="NavegaÃ§Ã£o principal">
                        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNavDropdown" aria-controls="navbarNavDropdown" aria-expanded="false" aria-label="Abrir menu">
                            <span class="navbar-toggler-icon"></span>
                        </button>
                        <div class="collapse navbar-collapse" id="navbarNavDropdown">
                            <ul class="navbar-nav">
                                <% if (session.getAttribute("usuarioLogado") == null) { %>
                                    <li class="nav-item"><a class="nav-link" href="index">Início</a></li>
                                    <li class="nav-item"><a class="nav-link" href="home">Sobre</a></li>
                                    <li class="nav-item"><a class="nav-link" href="contatos">Contatos</a></li>
                                <% } %>
                                <li class="nav-item"><a class="nav-link" href="postagens">Notícias e Artigos</a></li>
                                <li class="nav-item dropdown">
                                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">Opções</a>
                                    <ul class="dropdown-menu">
                                        <% if (session.getAttribute("usuarioLogado") != null) { %>
                                            <li><a class="dropdown-item" href="cadastroProjeto">Inserir projetos</a></li>
                                            <li><a class="dropdown-item" href="listaProjeto">Listar projetos</a></li>
                                            <li><hr class="dropdown-divider"></li>
                                            <li><a class="dropdown-item" href="minhasPostagens">Minhas postagens</a></li>
                                            <li><a class="dropdown-item" href="logout">Sair</a></li>
                                        <% } else { %>
                                            <li><a class="dropdown-item" href="login">Iniciar sessão</a></li>
                                        <% } %>
                                    </ul>
                                </li>
                            </ul>
                        </div>
                    </nav>
                </div>
            </div>
        </header>
        <main class="blog-main" id="conteudo">
