<%-- 
    Document   : bookflight1
    Created on : Feb 1, 2017, 4:26:46 PM
    Author     : shruti
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
         <%@include file="head.jsp" %>
         <script>
             


             $(document).ready(function() {
                 $("#btnsubmit").click(function(e){
                 var nt=$("input[name=t1]").val();
                 var busno=$("input[name=busno]").val();
               
                 var date=$("input[name=date]").val();
                   
                 var cost=$("input[name=cost]").val();
                 
               $("#d1").load("TravellersDetails_Login?nt="+nt+"&busno="+busno+"&date="+date+"&cost="+cost);
               
               
					
          
         });
         });
         </script>
         
    </head>
    <body> 
        <%
        
        response.setHeader("Cache-Control","no-cache");
        response.setHeader("Cache-Control","no-store");
        if((String)session.getAttribute("A1")==null)
               {
            response.sendRedirect("home.jsp");
            return;
               }
       
        %>
        <div class="container" style="padding-top: 100px">
            <div class="row" >
                
                <div class="col-md-offset-3 col-md-3 text-info" style="font-weight: bolder;font-size: 20px;">${date}</div>
                <div class="col-md-3 text-info text-right" style="font-weight: bolder;font-size: 20px;">Bus no.:${busno}</div>
                    
            </div>
               
          
                <div class="row">
                    <div class="col-md-offset-3 col-md-6">
          <div class="panel panel-info" style="margin:0 auto" >
              
              <div class="panel-heading" style="font-weight: bolder;">Review booking details</div>
                    <div class="panel-body">
              <span class="pull-left" style="font-size: 20px;font-weight: bolder"> ${source}</span> <i class="fa fa-long-arrow-right" style="font-size: 30px;padding-left: 30%" ></i><span class="pull-right" style="font-size: 20px;font-weight: bolder"> ${destination}</span>
               <br/>
               <span class="pull-left"> (${starttime})</span><span style="padding-right:10px"></span> <span class="pull-right"> (${endtime})</span>
               <br/><br/><br/>
               <span class="pull-right text-danger" style="font-weight:bold;font-size: 16px">Fare\person:<span  style="font-size: 30px;font-weight:bolder;padding-left: 20px"><i class="fa fa-rupee"></i>  ${cost}</span></span>
               <br/><br/><br/>
              
          </div>
          </div>
                </div>
                </div>
               <br/>
               <div class="row">
                    <div class="col-md-offset-3 col-md-6">
               
                   <form class="form-horizontal" id="frm_travellers" >
                       <label for="t1">Enter no. of Travellers</label> <input type="text" class="form-control" name="t1">
                        <div class="form-group" style="padding-top:2%">
                            <div class="text-center"><button type="button" class="btn btn-success" id="btnsubmit" name="btnsubmit" > Submit</button></div>
                        </div>
                       
                        <input type="hidden" name="date" value="${dt}"/>
                        <input type="hidden" name="busno" value="${busno}"/>
                        <input type="hidden" name="cost" value="${cost}"/>
                   </form>
               
                </div>
          </div>
                   
                   <div class='row'>
                       <div class='col-md-offset-3 col-md-6' id="d1">
                       </div>
                   </div>
                    </div>
               </div>
               
               
        </div>
        xyz
    </body>
</html>
