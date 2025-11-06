
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="com.entity.User"%>
<%@page import="com.entity.BookDetails"%>
<%@page import="java.util.List"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.BookDAOImpl"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Recent Books</title>
<%@include file="all_component/allCss.jsp"%>

<!-- Ensure jQuery is loaded -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<style type="text/css">
.crd-ho:hover {
	background-color: #ffe6e6;
}
#toast {
	min-width: 300px;
	position: fixed;
	bottom: 30px;
	left: 50%;
	transform: translateX(-50%);
	background: #333;
	padding: 10px;
	color: white;
	text-align: center;
	z-index: 999;
	font-size: 18px;
	visibility: hidden;
	box-shadow: 0px 0px 100px #000;
}
#toast.display {
	visibility: visible;
	animation: fadeIn 0.5s, fadeOut 0.5s 2.5s;
}
@keyframes fadeIn {
	from { bottom: 0; opacity: 0; }
	to { bottom: 30px; opacity: 1; }
}
@keyframes fadeOut {
	from { bottom: 30px; opacity: 1; }
	to { bottom: 0; opacity: 0; }
}
</style>
</head>

<body>

<%
User u = (User)session.getAttribute("userobj");
%>

<c:if test="${not empty addCart}">
	<div id="toast">${addCart}</div>
	<script type="text/javascript">
		function showToast(content) {
			$('#toast').addClass("display");
			$('#toast').html(content);
			setTimeout(() => {
				$("#toast").removeClass("display");
			}, 2000);
		}
		showToast("${addCart}");
	</script>
	<c:remove var="addCart" scope="session"/>
</c:if>

<%@include file="all_component/navbar.jsp"%>

<div class="container-fluid">
	<div class="row p-3">
		<%
		BookDAOImpl dao = new BookDAOImpl(DBConnect.getConn());
		List<BookDetails> list = dao.getAllNewBooks();
		for (BookDetails b : list) {
		%>
		<div class="col-md-3 mb-3">
			<div class="card crd-ho">
				<div class="card-body text-center">
					<img alt="" src="book/<%=b.getPhotoName()%>" style="width: 100px; height: 150px" class="img-thumbnail">
					<p><%=b.getBookName()%></p>
					<p><%=b.getAuthor()%></p>
					<p>Categories: <%=b.getBookCategory()%></p>
					<div class="row">
						<div class="col-12 mb-1">
							<%
							if (u == null) {
							%>
							<a href="login.jsp" class="btn btn-danger btn-sm w-100">
								<i class="fa-solid fa-cart-plus"></i> Add cart
							</a>
							<%
							} else {
							%>
							<a href="cart?bid=<%=b.getBookId()%>&uid=<%=u.getId()%>" class="btn btn-danger btn-sm w-100">
								<i class="fa-solid fa-cart-plus"></i> Add cart
							</a>
							<%
							}
							%>
						</div>
						<div class="col-6">
							<a href="view_book.jsp?bid=<%=b.getBookId()%>" class="btn btn-success btn-sm w-100">View Details</a>
						</div>
						<div class="col-6">
							<a class="btn btn-danger btn-sm w-100 disabled">
								<i class="fa-solid fa-indian-rupee-sign"></i> <%=b.getPrice()%>
							</a>
						</div>
					</div>
				</div>
			</div>
		</div>
		<%
		}
		%>
	</div>
</div>

</body>
</html>