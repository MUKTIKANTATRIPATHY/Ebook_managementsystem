
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	<%@page import="java.util.List"%>
	\<%@page import="com.entity.Cart"%>
<%@page import="com.entity.User"%>
	<%@page import="com.DAO.CartDAOImpl"%>
<%@page import="com.DB.DBConnect"%>
	<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Cart Page</title>
<%@ include file="/all_component/allCss.jsp"%>
</head>
<body style="background-color: #f0f1f2;">
	<%@ include file="/all_component/navbar.jsp"%>
	
	<c:if test="${empty userobj }">
	<c:redirect url = "login.jsp"></c:redirect>
	</c:if>
	
<c:if test="${not empty succMsg }">
<div class="alert alert-success" role="alert">${succMsg }
</div>
<c:remove var="succMsg" scope = "session"/>
</c:if>

<c:if test="${not empty failedMsg }">
<div class="alert alert-danget" role="alert">${failedMsg } </div>
<c:remove var="failedMsg" scope = "session"/>
</c:if>

	<div class="container">
		<div class="row p-2">
			<div class="col-md-6">


				<div class="card bg-white">
					<div class="card-body">
						<h3 class="text-center text-success">Your Selected Items</h3>
						<table class="table table-striped">
							<thead>
								<tr>
									<th scope="col">Book Name</th>
									<th scope="col">Author</th>
									<th scope="col">Price</th>
									<th scope="col">Action</th>
								</tr>
							</thead>
							<tbody>
								<tr>
								
								 <%
								 User u = (User)session.getAttribute("userobj");
								 CartDAOImpl dao = new CartDAOImpl(DBConnect.getConn());
								List<Cart>  cart = dao.getBookByUser(u.getId());
								Double totalPrice = 0.00;
								
								for(Cart c : cart){
									totalPrice = c.getTotalPrice();
								%>  
								
									<th scope="row"><%=c.getBookname() %></th>
									<td><%=c.getAuthor() %></td>
									<td><%=c.getPrice() %></td>
									<td>
									<a href = "remove_book?bid=<%=c.getBid() %> && uid = <%=c.getUserId() %>" class = "btn btn-sm btn-danger">Remove</a>
									</td>
								</tr>
								
								<%}
								
								%>
								
								<tr>
								<td>Total Price</td>
								<td></td>
								<td></td>
								<td><%=totalPrice %></td>
								</tr>
								
							</tbody>
						</table>

					</div>
				</div>
			</div>
			
			
			<div class="col-md-6">
				<div class="card">
					<div class="card-body">

						<h3 class="text-center text-success">Your Details For Order</h3>
						<div class="col-md-8 offset-md-2">
  
      <form action="OrderServlet" method="post">
        
        <!-- Row 1 -->
        <div class="form-row">
          <div class="form-group col-md-6">
            <label for="email1">Name</label>
            <input type="text" class="form-control" id="email1" value = "<%=u.getName()%>" readonly="readonly">
          </div>
          <div class="form-group col-md-6">
            <label for="password1">Email</label>
            <input type="email" class="form-control" id="password1" value = "<%=u.getEmail()%>" readonly="readonly">
          </div>
        </div>

        <!-- Row 2 -->
        <div class="form-row">
          <div class="form-group col-md-6">
            <label for="email2">Phone no.</label>
            <input type="number" class="form-control" id="email2" value = "<%=u.getPhoneno()%>" readonly="readonly">
          </div>
          <div class="form-group col-md-6">
            <label for="password2">Address</label>
            <input type="text" class="form-control" id="password2"  placeholder="Address">
          </div>
        </div>

        <!-- Row 3 -->
        <div class="form-row">
          <div class="form-group col-md-6">
            <label for="email3">Landmark</label>
            <input type="text" class="form-control" id="email3" >
          </div>
          <div class="form-group col-md-6">
            <label for="password3">City</label>
            <input type="text" class="form-control" id="password3" >
          </div>
        </div>

        <!-- Row 4 -->
        <div class="form-row">
          <div class="form-group col-md-6">
            <label for="email4">State</label>
            <input type="text" class="form-control" id="email4" >
          </div>
          <div class="form-group col-md-6">
            <label for="password4">Pin Code</label>
            <input type="number" class="form-control" id="password4" >
          </div>
        </div>

      <div class = "form-group">
      <label>Payment mode</label>
      <select class = "form-control">
      <option>--select--</option>
      <option>Phone pe</option>
      <option>google pay</option>
      <option>paytm</option>
      <option>Cash On Delivery</option>
      </select>
      </div>

<div class = "text-center">
<button class = "btn btn-warning">Order Now</button>
<a href = "index.jsp" class = "btn btn-success">Continue Shopping</a>
</div>

      </form>
    
				
			  </div>
				</div>
			</div>
		</div>
	</div>

</body>
</html>