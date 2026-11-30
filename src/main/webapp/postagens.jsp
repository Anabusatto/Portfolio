<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="model.Postagem" %>
<%!
    /* Escapa HTML para que textos digitados pelos usuários não quebrem a página (XSS). */
    private static String esc(Object o) {
        if (o == null) return "";
        return String.valueOf(o).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
                .replace("\"", "&quot;").replace("'", "&#39;");
    }
%>
<jsp:include page="header.jsp" />

<div class="container blog-layout">

  <jsp:include page="widgets-esquerda.jsp" />

  <section class="blog-content">
    <header class="page-header">
      <h1>Notícias e artigos</h1>
      <p>Publicações da comunidade</p>
    </header>
    <% List<Postagem> postagens = (List<Postagem>) request.getAttribute("postagens"); %>

    <% if (postagens == null || postagens.isEmpty()) { %>
        <div class="alert alert-info">Ainda não existem publicações.</div>
    <% } %>

    <div class="posts-list">
    <% if (postagens != null) { for (Postagem postagem : postagens) { %>
        <article class="blog-card" data-id="<%= postagem.getId() %>" id="post-<%= postagem.getId() %>">
            <span class="washi washi--joaninha"></span>
            <h2><%= esc(postagem.getTitulo()) %></h2>

            <% if (postagem.getImagem() != null) { %>
                <img class="post-image" src="<%= esc(postagem.getImagem()) %>" alt="Imagem da postagem <%= esc(postagem.getTitulo()) %>" loading="lazy">
            <% } %>

            <p><%= esc(postagem.getConteudo()) %></p>
            <small class="post-meta">Publicado por <strong><%= esc(postagem.getAutorNome()) %></strong> em
                <%= new SimpleDateFormat("dd/MM/yyyy HH:mm").format(postagem.getDataPublicacao()) %>
            </small>
            <div class="post-acoes">
                <button type="button" class="btn-coracao" data-coracao="<%= postagem.getId() %>" aria-pressed="false">
                    <span class="cor" aria-hidden="true">♡</span> <span class="n">gostei</span>
                </button>
            </div>
        </article>
    <% } } %>
    </div>

    <nav class="pager" data-pager aria-label="Navegação entre publicações"></nav>
  </section>

  <jsp:include page="widgets-direita.jsp" />

</div>
<jsp:include page="footer.jsp" />
