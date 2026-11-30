<jsp:directive.page contentType="text/html" pageEncoding="UTF-8" />
<jsp:directive.taglib prefix="c" uri="jakarta.tags.core" />
<jsp:directive.taglib prefix="fmt" uri="jakarta.tags.fmt" />

<jsp:include page="header.jsp" />

<div class="container blog-layout">
    <aside class="blog-sidebar">
        <h2>Meu cantinho</h2>
        <p>Organize suas lembranças e publicações em um só lugar.</p>
        <ul>
            <li><a href="${pageContext.request.contextPath}/postagens">Ver publicações</a></li>
        </ul>
        <div class="stamp">♡<br>feito por mim</div>
        <div class="moldura-adesivos" aria-hidden="true"><img class="adesivo" style="--rot:-7deg" src="${pageContext.request.contextPath}/assets/img/joaninha-mini.svg" alt=""></div>
    </aside>

    <section class="blog-content">
        <header class="page-header">
            <h1>Minhas postagens</h1>
        </header>

        <c:if test="${not empty sessionScope.successMessage}">
            <div class="alert alert-success" role="status">
                <c:out value="${sessionScope.successMessage}" />
            </div>
            <c:remove var="successMessage" scope="session" />
        </c:if>

        <c:url var="novaPostagemUrl" value="/novaPostagem" />
        <a class="btn btn-primary mb-3" href="${novaPostagemUrl}">+ Nova postagem</a>

        <c:choose>
            <c:when test="${empty requestScope.postagens}">
                <div class="alert alert-info" role="status">
                    Você ainda não possui postagens. Que tal escrever a primeira?
                </div>
            </c:when>
            <c:otherwise>
                <div class="table-responsive">
                    <table class="table table-bordered table-striped align-middle">
                        <thead>
                            <tr>
                                <th scope="col">Título</th>
                                <th scope="col">Data</th>
                                <th scope="col">Status</th>
                                <th scope="col">Ações</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${requestScope.postagens}" var="postagem">
                                <c:url var="editarPostagemUrl" value="/editarPostagem">
                                    <c:param name="id" value="${postagem.id}" />
                                </c:url>
                                <c:url var="excluirPostagemUrl" value="/excluirPostagem" />
                                <tr>
                                    <td><c:out value="${postagem.titulo}" /></td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty postagem.dataPublicacao}">
                                                <fmt:formatDate value="${postagem.dataPublicacao}" pattern="dd/MM/yyyy HH:mm" />
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-muted">Data não disponível</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td><c:out value="${postagem.status}" default="Sem status" /></td>
                                    <td>
                                        <div class="d-flex flex-wrap gap-2">
                                            <a class="btn btn-sm btn-primary" href="${editarPostagemUrl}">Editar</a>
                                            <form id="formExcluirPostagem${postagem.id}" action="${excluirPostagemUrl}" method="post" class="d-inline mb-0">
                                                <input type="hidden" name="id" value="${postagem.id}">
                                                <button class="btn btn-sm btn-danger" type="button" onclick="confirmDeletePostagem(${postagem.id})">Excluir</button>
                                            </form>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:otherwise>
        </c:choose>
    </section>

    <aside class="blog-sidebar">
        <h2>Lembrete</h2>
        <p>Uma boa história merece ser guardada. Continue preenchendo seu diário!</p>
        <div class="stamp">✿<br>cada post é uma memória</div>
        <div class="moldura-adesivos" aria-hidden="true"><img class="adesivo" style="--rot:6deg" src="${pageContext.request.contextPath}/assets/img/joaninha-mini.svg" alt=""></div>
    </aside>
</div>

<div class="modal fade" id="confirmDeletePostagemModal" tabindex="-1" aria-labelledby="confirmDeletePostagemModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h2 class="modal-title fs-5" id="confirmDeletePostagemModalLabel">Apagar esta lembrança?</h2>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Fechar"></button>
            </div>
            <div class="modal-body">
                Esta postagem será removida. Tem certeza de que deseja continuar?
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                <button type="button" class="btn btn-danger" id="confirmDeletePostagemButton">Excluir</button>
            </div>
        </div>
    </div>
</div>

<script src="${pageContext.request.contextPath}/assets/js/confirmacao.js"></script>
<jsp:include page="footer.jsp" />
