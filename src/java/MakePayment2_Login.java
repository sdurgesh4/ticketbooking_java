import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;
import p1.*;
import java.text.*;
import java.util.*;
import java.util.Properties;
import javax.mail.*;
import javax.mail.internet.*;

public class MakePayment2_Login extends HttpServlet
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
            String cost=req.getParameter("cost").trim();
            String n[]=req.getParameterValues("tr");
            String r[]=req.getParameterValues("r");
            String emailid="";
            if(hs.getAttribute("A1")==null)
            {
                emailid=req.getParameter("txtemailid").trim();
            }
            else
            {
                emailid=hs.getAttribute("A1").toString();
            }
           
            
            SimpleDateFormat df = new SimpleDateFormat("yyyy-MM-dd");
            String d = df.format(new java.util.Date()).toString();

            Calendar cl=Calendar.getInstance();
        
            String bid="";

            Connection con=DB_Connection.get_DBConnection();
            PreparedStatement pst=con.prepareStatement("select max(bid) from booking_master");
            
            ResultSet rs1=pst.executeQuery(); 
            rs1.next();
            String v=rs1.getString(1);
            if(v!=null)
            {
                    if(String.valueOf(cl.get(Calendar.YEAR)).equals(v.substring(1,5)))
                    {
                        if(String.format("%02d",cl.get(Calendar.MONTH)+1).equals(v.substring(5,7)))
                        { 
                            
                            int v1=Integer.parseInt(v.substring(v.length()-5));
                            v1=v1+1;
                            bid="B"+cl.get(Calendar.YEAR)+String.format("%02d",cl.get(Calendar.MONTH)+1)+String.format("%05d",v1);
                        }
                        else
                        {   
                                bid="B"+cl.get(Calendar.YEAR)+String.format("%02d",cl.get(Calendar.MONTH)+1)+"00001"; 
                        }
                    }
                    
                    else
                    {
                            bid="B"+cl.get(Calendar.YEAR)+String.format("%02d",cl.get(Calendar.MONTH)+1)+"00001";
                    }
            }
            else
            {

                    bid="B"+cl.get(Calendar.YEAR)+String.format("%02d",cl.get(Calendar.MONTH)+1)+"00001";
            }
        
        
            PreparedStatement pst1=con.prepareStatement("insert into booking_master values(?,?,?,?,?,?,?,?)");
            pst1.setString(1, bid);
            pst1.setString(2,hs.getAttribute("A1").toString());
            pst1.setString(3,d);
            pst1.setString(4,busno);
            pst1.setString(5,date1);
            pst1.setString(6,cost);
            pst1.setString(7,"CreditCard");
            pst1.setInt(8,n.length);
            pst1.executeUpdate();
            pst1.close();
            String data="";
           for(int i=0;i<n.length;i++)
            {
                
                PreparedStatement pst2=con.prepareStatement("insert into booking_details values(?,?,?)");
                pst2.setString(1, bid);
                pst2.setString(2,n[i]);
                pst2.setString(3,r[i]);
                pst2.executeUpdate();
                pst2.close();
                data=data+"<b>Traveller "+(i+1)+"</b>:"+n[i]+" ("+(r[i].equals("m")?"Male":"Female") +")<br/>";
            }
           
           

           PreparedStatement pst2=con.prepareStatement("select source,destination,TIME_FORMAT(starttime, '%H:%i'),TIME_FORMAT(endtime, '%H:%i'),cost from bus where busno=?");
            pst2.setString(1, busno);
            ResultSet rs2=pst2.executeQuery(); 
            rs2.next();
          
          req.setAttribute("bid",bid);
          req.setAttribute("j_date",date1);
          req.setAttribute("b_date",d);
          req.setAttribute("cost", cost);
          req.setAttribute("busno", busno);
          req.setAttribute("source", rs2.getString("source"));
          req.setAttribute("destination", rs2.getString("destination"));
          req.setAttribute("starttime", rs2.getString(3)); 
          req.setAttribute("endtime", rs2.getString(4));
          req.setAttribute("data", data);
          
                     
         
            Properties p=new Properties();
            p.put("mail.smtp.starttls.enable","true");//here smtp donot get start security gets started
            p.put("mail.smtp.auth","true");
            p.put("mail.smtp.host","smtp.gmail.com");
            p.put("mail.smtp.port","587");

            Session s= Session.getInstance(p,new Authenticator()
            {
                    protected PasswordAuthentication getPasswordAuthentication() 
                    {
                            return new PasswordAuthentication(DB_Connection.SENDERS_EMAILID,DB_Connection.SENDERS_PASSWORD);
                    }	
            });

            MimeMessage msg=new MimeMessage(s);//multipurpose internet mail extension mime
            msg.setFrom(new InternetAddress(DB_Connection.SENDERS_EMAILID));
            msg.addRecipient(Message.RecipientType.TO,new InternetAddress(emailid));//here type recipient email id
            msg.setSubject("Bus Booking Receipt");
            String m="<h3><br>Your bus booking details<br/>Following are the details of bus booking:<br/>bus no:"+busno+"<br/>date:"+date1+"<br/>cost:"+cost+"<br/>from "+rs2.getString("source")+" "+ rs2.getString(3)+" to "+rs2.getString("destination")+" "+ rs2.getString(4)+"<br/>"+data+"<br/>Please contact if any problem.";
            msg.setText(m,"UTF-8","html");
            Transport.send(msg);
            RequestDispatcher rd=req.getRequestDispatcher("confirmbooking_1.jsp");
            rd.forward(req, res);    
        
          
          
          
        
        }
        catch(Exception e)
        {
            pw.println(e);
        }

              
        
    }
}