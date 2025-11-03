<%-- 
    Document   : forgotpassword1
    Created on : Jan 12, 2017, 4:21:29 PM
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
    $('#frmforgotpassword1').formValidation({
       
        framework: 'bootstrap',
       
        icon: {
            valid: 'glyphicon glyphicon-ok',
            invalid: 'glyphicon glyphicon-remove',
            validating: 'glyphicon glyphicon-refresh'
        },
        
        live:'disabled',
        fields: {
             txtsecret_ans: {
                validators: {
                    notEmpty:{
                         message: 'Value is required'
                    }
                  
                }
            }
        }
    });
}); 

         </script>
      
    </head>
    <body>
      
    
       
       <div class="container-fluid" style="padding-top: 100px" >
        <div class="row">
         <div class="col-md-4 col-md-offset-4" >
            ${errormsg}
             <div class="well" style="padding-top: 0px;padding-left: 0px;padding-right: 0px;width:418px;" >  
        <div class="btn-group btn-breadcrumb">
            <a href="#" class="btn btn-default" style="font-weight:  bolder">Basic details</a>
            <a href="#" class="btn btn-default completed" style="font-weight:  bolder;color:white" >OTP/Hint answer</a>
            <a href="#" class="btn btn-default " style="font-weight:  bolder">New Password</a>
        </div>
	
       
       
         <div class="container-fluid">
                 
            
                  <form role="form"  id="frmforgotpassword1" action="ForgotPassword1" method="post" style="padding-top: 10px"  >
                    <div class="form-group">
                        <label for="txtsecret_ans" > ${question} </label>
                        <input type="text" class="form-control" name="txtsecret_ans" id="txtsecret_ans" placeholder="Enter answer"  >
                        <input type="hidden" name="userid" value="${userid}">
                         <input type="hidden" name="option" value="${option}">
                    </div>
                     <ul class="pager">
                     <a class="btn btn-primary pull-left" href="forgotpassword.jsp"> << Previous</a>
                      <button type="submit" class="btn btn-primary pull-right">Next >></button>
                    </ul>
                         
              </form>                            
            </div>
    </div>
    
    </body>
</html>
