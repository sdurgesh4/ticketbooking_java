<%-- 
    Document   : signup1
    Created on : Jan 9, 2017, 5:22:15 PM
    Author     : Administrator
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
       <%@include file="head.jsp" %>
        <div class="row" >
         <div class="col-md-4 col-md-offset-4" style="padding-top:100px" >
           ${errormsg}
             <legend style="border-bottom:2px solid">Enter details</legend>
                  <form role="form" name="frmsignup" id="frmsignup" action="Signup1" method="post"  >
                    <div class="form-group">
                        <input type="text" class="form-control" name="txtotp1" placeholder="Enter OTP value" ${autofocus} ${disabled} >
                    </div>
                           <input type="hidden"  name="fname" value="${fname}">  
                            <input type="hidden"  name="lname" value="${lname}">
                             <input type="hidden"  name="mobile" value="${mobile}">
                              <input type="hidden"  name="emailid" value="${emailid}">
                              <input type="hidden"  name="question" value="${question}">
                              <input type="hidden"  name="answer" value="${answer}">
                               <input type="hidden"  name="otpvalue" value="${otp}" >
                               <input type="hidden"  name="password" value="${password}" >
                    <div class="form-group text-center">
                        <button type="submit"  class="btn btn-success" id="submit" style="width:100%" ${disabled}  >Submit</button>
                    </div>
              </form>                            
            </div>
    </div>
      
    </body>
</html>
