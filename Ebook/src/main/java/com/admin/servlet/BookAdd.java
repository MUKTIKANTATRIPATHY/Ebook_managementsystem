package com.admin.servlet;

import java.io.IOException;
import java.io.File;
import com.DAO.BookDAOImpl;
import com.DB.DBConnect;
import com.entity.BookDetails;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

@WebServlet("/add_books")
@MultipartConfig
public class BookAdd extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		try {
			String bookName = req.getParameter("bname");
			String author = req.getParameter("author");
			String price = req.getParameter("price");
			String categories = req.getParameter("categories");
			String status = req.getParameter("status");
			Part part = req.getPart("bimg");
			String fileName = part.getSubmittedFileName();

			BookDetails b = new BookDetails(bookName, author, price, categories, status, fileName, "admin");

			BookDAOImpl dao = new BookDAOImpl(DBConnect.getConn());

			boolean f = dao.addBook(b);

			HttpSession session = req.getSession();
			if (f) {

				session.setAttribute("succMsg", "Book Added Successfully.....");
				resp.sendRedirect("admin/add_book.jsp");
			}

			else {

				session.setAttribute("failedMsg", "Something Went Wrong.....");
				resp.sendRedirect("admin/add_book.jsp");
			}

			String path = getServletContext().getRealPath("") + "book";

			File file = new File(path);
			part.write(path + File.separator + fileName);

		} catch (Exception e) {
			e.printStackTrace();
		}

	}

}
