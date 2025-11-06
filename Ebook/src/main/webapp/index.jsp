<%@ page import="com.entity.User"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.BookDAOImpl"%>
<%@page import="com.entity.BookDetails"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Ebook: Index</title>
<%@include file="all_component/allCss.jsp"%>
<style type="text/css">
.back-img {
	background: url("image/book5.jpg");
	height: 50vh;
	width: 100%;
	background-repeat: no-repeat;
	background-size: cover;
}
.crd-ho:hover {
	background-color: #ffe6e6;
}
</style>
</head>
<body style="background-color: #ffffcc;">

<%
User u = (User)session.getAttribute("userobj");
%>

<%@include file="all_component/navbar.jsp"%>

<div class="container-fluid back-img">
	<h1 class="text-center text-danger">E-Book Management System</h1>
</div>

<hr>

<!-- ✅ Recent Books -->
<div class="container">
	<h3>Recent Books</h3>
	<div class="row">
		<%
		BookDAOImpl dao2 = new BookDAOImpl(DBConnect.getConn());
		List<BookDetails> list2 = dao2.getRecentBooks();
		for (BookDetails b : list2) {
		%>
		<div class="col-md-3 mb-3">
			<div class="card crd-ho">
				<div class="card-body text-center">
					<img alt="" src="book/<%=b.getPhotoName()%>" style="width: 150px; height: 200px" class="img-thumblin">
					<p><%=b.getBookName()%></p>
					<p><%=b.getAuthor()%></p>
					<p>Categories: <%=b.getBookCategory()%></p>
					<div class="row">
						<div class="col-12 mb-1">
							<% if (u == null) { %>
								<a href="login.jsp" class="btn btn-danger btn-sm w-100"><i class="fa-solid fa-cart-plus"></i> Add cart</a>
							<% } else { %>
								<a href="cart?bid=<%=b.getBookId()%>&uid=<%=u.getId()%>" class="btn btn-danger btn-sm w-100"><i class="fa-solid fa-cart-plus"></i> Add cart</a>
							<% } %>
						</div>
						<div class="col-6">
							<a href="view_books.jsp" class="btn btn-success btn-sm w-100">View Details</a>
						</div>
						<div class="col-6">
							<a class="btn btn-danger btn-sm w-100 disabled"><i class="fa-solid fa-indian-rupee-sign"></i> <%=b.getPrice()%></a>
						</div>
					</div>
				</div>
			</div>
		</div>
		<% } %>
	</div>
	<div class="text-center mt-1">
		<a href="all_recent_book.jsp" class="btn btn-danger btn-sm">View All</a>
	</div>
</div>

<hr>

<!-- ✅ New Books -->
<div class="container">
	<h3>New Books</h3>
	<div class="row">
		<%
		BookDAOImpl dao = new BookDAOImpl(DBConnect.getConn());
		List<BookDetails> list = dao.getNewBook();
		for (BookDetails b : list) {
		%>
		<div class="col-md-3 mb-3">
			<div class="card crd-ho">
				<div class="card-body text-center">
					<img alt="" src="book/<%=b.getPhotoName()%>" style="width: 160px; height: 200px" class="img-thumblin">
					<p><%=b.getBookName()%></p>
					<p><%=b.getAuthor()%></p>
					<p>Categories: <%=b.getBookCategory()%></p>
					<div class="row">
						<div class="col-12 mb-1">
							<% if (u == null) { %>
								<a href="login.jsp" class="btn btn-danger btn-sm w-100"><i class="fa-solid fa-cart-plus"></i> Add cart</a>
							<% } else { %>
								<a href="cart?bid=<%=b.getBookId()%>&uid=<%=u.getId()%>" class="btn btn-danger btn-sm w-100"><i class="fa-solid fa-cart-plus"></i> Add cart</a>
							<% } %>
						</div>
						<div class="col-6">
							<a href="view_book.jsp?bid=<%=b.getBookId()%>" class="btn btn-success btn-sm w-100">View Details</a>
						</div>
						<div class="col-6">
							<a class="btn btn-danger btn-sm w-100 disabled"><i class="fa-solid fa-indian-rupee-sign"></i> <%=b.getPrice()%></a>
						</div>
					</div>
				</div>
			</div>
		</div>
		<% } %>
	</div>
	<div class="text-center mt-1">
		<a href="all_new_book.jsp" class="btn btn-danger btn-sm">View All</a>
	</div>
</div>

<hr>

<!-- ✅ Old Books -->
<div class="container">
	<h3>Old Books</h3>
	<div class="row">
		<%
		BookDAOImpl dao3 = new BookDAOImpl(DBConnect.getConn());
		List<BookDetails> list3 = dao3.getOldBooks();
		for (BookDetails b : list3) {
		%>
		<div class="col-md-3 mb-3">
			<div class="card crd-ho">
				<div class="card-body text-center">
					<img alt="" src="book/<%=b.getPhotoName()%>" style="width: 150px; height: 200px" class="img-thumblin">
					<p><%=b.getBookName()%></p>
					<p><%=b.getAuthor()%></p>
					<p>Categories: <%=b.getBookCategory()%></p>
					<div class="row">
						<div class="col-12 mb-1">
							<% if (u == null) { %>
								<a href="login.jsp" class="btn btn-danger btn-sm w-100"><i class="fa-solid fa-cart-plus"></i> Add cart</a>
							<% } else { %>
								<a href="cart?bid=<%=b.getBookId()%>&uid=<%=u.getId()%>" class="btn btn-danger btn-sm w-100"><i class="fa-solid fa-cart-plus"></i> Add cart</a>
							<% } %>
						</div>
						<div class="col-6">
							<a href="view_book.jsp?bid=<%=b.getBookId()%>" class="btn btn-success btn-sm w-100">View Details</a>
						</div>
						<div class="col-6">
							<a class="btn btn-danger btn-sm w-100 disabled"><i class="fa-solid fa-indian-rupee-sign"></i> <%=b.getPrice()%></a>
						</div>
					</div>
				</div>
			</div>
		</div>
		<% } %>
	</div>
	<div class="text-center mt-1">
		<a href="all_old_book.jsp" class="btn btn-danger btn-sm">View All</a>
	</div>
</div>

<%@include file="all_component/footer.jsp"%>

</body>
</html>