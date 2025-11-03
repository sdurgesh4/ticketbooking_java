import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;
import java.text.*;
import p1.*;

public class BookBus1_Login extends HttpServlet
{
    public void doGet(HttpServletRequest req,HttpServletResponse res)throws ServletException,IOException
    {
        PrintWriter pw=res.getWriter();
        res.setContentType("text/html");
       HttpSession hs=req.getSession(false);
        try
        {
            
        String busno=req.getParameter("busno").trim();
        String date1=req.getParameter("date").trim();
        
        SimpleDateFormat f = new SimpleDateFormat("EEEE, d MMM yyyy");
        java.util.Date d = f.parse(date1);
       
        
        String dt=new SimpleDateFormat("yyyy-MM-dd").format(d);
        
        Connection con=DB_Connection.get_DBConnection();
        PreparedStatement pst1=con.prepareStatement("select source,destination,TIME_FORMAT(starttime, '%H:%i'),TIME_FORMAT(endtime, '%H:%i'),cost from bus where busno=?");
        pst1.setString(1, busno);
       
        ResultSet rs=pst1.executeQuery();
       
        if(rs.next()==true)
        {         
           
                
                    req.setAttribute("busno",busno); 
                    req.setAttribute("source",rs.getString("source")); 
                    req.setAttribute("destination",rs.getString("destination")); 
                    req.setAttribute("cost",rs.getString("cost")); 
                    req.setAttribute("starttime",rs.getString(3)); 
                    req.setAttribute("endtime",rs.getString(4)); 
                    req.setAttribute("date",date1);
                    req.setAttribute("dt",dt);
                    RequestDispatcher rd=req.getRequestDispatcher("bookbus1_1.jsp");
                    rd.forward(req, res);
               
                      
        }
        
        }
        catch(Exception e)
        {
            pw.println(e);
        }

              
        
    }
}