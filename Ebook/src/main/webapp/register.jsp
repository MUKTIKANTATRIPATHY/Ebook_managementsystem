<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ebook : Register</title>
    <%@ include file="/all_component/allCss.jsp" %>
</head>
<body style="background-color: #f0f1f2;">
    <%@ include file="/all_component/navbar.jsp" %>

    <div class="container p-2">
        <div class="row">
            <div class="col-md-4 offset-md-4">
                <div class="card">
                    <div class="card-body">
                        <h4 class="text-center">Registration Page</h4>

                        <c:if test="${not empty succMsg}">
                            <p class="text-center text-success">${succMsg}</p>
                            <c:remove var="succMsg" scope="session"/>
                        </c:if>

                        <c:if test="${not empty failedMsg}">
                            <p class="text-center text-danger">${failedMsg}</p>
                            <c:remove var="failedMsg" scope="session"/>
                        </c:if>

                        <form action="register" method="post">
                            <div class="form-group">
                                <label for="name">Enter your name</label>
                                <input type="text" class="form-control" id="name" placeholder="Enter your full name" required name="fname">
                            </div>

                            <div class="form-group">
                                <label for="email">Email address</label>
                                <input type="email" class="form-control" id="email" placeholder="Enter email" required name="email">
                            </div>

                            <div class="form-group">
                                <label for="phone">Phone no.</label>
                                <input type="number" class="form-control" id="phone" placeholder="Enter phone no" required name="phoneno">
                            </div>

                            <div class="form-group">
                                <label for="password">Password</label>
                                <input type="password" class="form-control" id="password" placeholder="Password" required name="password">
                            </div>

                            <div class="form-check">
                                <input type="checkbox" class="form-check-input" name="check" id="exampleCheck1">
                                <label class="form-check-label" for="exampleCheck1">Agree terms and conditions</label>
                            </div>

                            <button type="submit" class="btn btn-primary">Submit</button>
                        </form>

                    </div>
                </div>
            </div>
        </div>
    </div>
    <div style="margin-top:130px;">
 <%@ include file="/all_component/footer.jsp" %>
   </div>
</body>
</html>

