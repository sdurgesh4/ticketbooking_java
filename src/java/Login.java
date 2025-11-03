import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;
import p1.*;

public class Login extends HttpServlet
{ 
    public void doGet(HttpServletRequest req,HttpServletResponse res)throws ServletException,IOException
    {
        PrintWriter pw=res.getWriter();
        res.setContentType("text/html");
                
        try
        {
           
        String u=req.getParameter("txt_username");
        String p=req.getParameter("txt_password");
        Connection con=DB_Connection.get_DBConnection();
        PreparedStatement pst=con.prepareStatement("select * from login,customers where login.userid=? and login.password=? and login.userid=customers.emailid");
        pst.setString(1,u);
        pst.setString(2,p);
        ResultSet rs=pst.executeQuery();
        if(rs.next())
        {
            if(u.equals("admin@bus.com"))
            {
                HttpSession hs=req.getSession(true);
                hs.setAttribute("A1", u);
                hs.setAttribute("A2", rs.getString("customers.fname"));
                res.sendRedirect("mainpage_admin.jsp");
            }
            else
            {
                HttpSession hs=req.getSession(true);
                hs.setAttribute("A1", u);
                hs.setAttribute("A2", rs.getString("customers.fname"));
                res.sendRedirect("mainpage.jsp");
            }
           
            
            
        }
        else
        {
           
             String a="$(document).ready(function(){$('#modal_login') .modal(); $('#modal_login').removeClass('fade')});";
             
           
             req.setAttribute("msg", "Invalid credentials");
             req.setAttribute("msg1", a);
             RequestDispatcher rd=req.getRequestDispatcher("home.jsp");
             rd.include(req, res);
                         
        }
         
        }
        catch(Exception e)
        {
            pw.println(e);
        }
        
    }
}