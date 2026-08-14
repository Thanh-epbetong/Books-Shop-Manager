<%-- scripts_common.jsp Script chung cuối trang: biến SACHLANE, auth_modal, cart.js. Include bằng: <%@ include
    file="/scripts_common.jsp" %>
    --%>
    <%@ include file="/auth_modal.jsp" %>
        <script>
            window.SACHLANE_CTX = '${pageContext.request.contextPath}';
            window.SACHLANE_LOGGED_IN = ${not empty sessionScope.user ? 'true' : 'false' };
        </script>
        <script src="${pageContext.request.contextPath}/js/cart.js"></script>