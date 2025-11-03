import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;
import p1.*;
import java.text.*;

public class MakePayment1 extends HttpServlet
{
    public void doGet(HttpServletRequest req,HttpServletResponse res)throws ServletException,IOException
    {
        PrintWriter pw=res.getWriter();
        res.setContentType("text/html");
        HttpSession hs=req.getSession(false);
        try
        {
           // String userid=req.getParameter("txtuserid").trim();
            String busno=req.getParameter("busno").trim();
            String date1=req.getParameter("date").trim();
            String cost=req.getParameter("cost").trim();
            
            SimpleDateFormat f = new SimpleDateFormat("EEEE, d MMM yyyy");
            java.util.Date d = f.parse(date1);
            f.applyPattern("yyyy-MM-dd");
            String d1 = f.format(d);
        
            String n[]=req.getParameterValues("tr");
            String g[]=req.getParameterValues("r"); 
            String tr="";
            for(int i=0;i<n.length;i++)
            {
               String gender=req.getParameter("r"+(i+1));
               tr=tr+"<input type='hidden' name='tr' value="+n[i]+">";
               tr=tr+"<input type='hidden' name='r' value="+g[i]+">";
               
            }
           
        
        Connection con=DB_Connection.get_DBConnection();
        PreparedStatement pst1=con.prepareStatement("select source,destination,TIME_FORMAT(starttime, '%H:%i'),TIME_FORMAT(endtime, '%H:%i'),cost from bus where busno=?");
        pst1.setString(1, busno);
       
        ResultSet rs=pst1.executeQuery();
       
        if(rs.next()==true)
        {         
           
                
                req.setAttribute("busno",busno); 
                req.setAttribute("source",rs.getString("source")); 
                req.setAttribute("destination",rs.getString("destination")); 
                req.setAttribute("cost",(rs.getInt("cost")*n.length)); 
                req.setAttribute("starttime",rs.getString(3)); 
                req.setAttribute("endtime",rs.getString(4)); 
                req.setAttribute("date",d1);
                req.setAttribute("data", tr);
              
               
                    RequestDispatcher rd=req.getRequestDispatcher("makepayment1.jsp");
                    rd.forward(req, res);
              
                      
        }
        
        }
        catch(Exception e)
        {
            pw.println(e);
        }

              
        
    }
}