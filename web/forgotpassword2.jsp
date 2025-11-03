<%-- 
    Document   : forgotpassword2
    Created on : Jan 12, 2017, 4:24:10 PM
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
    $('#frmforgotpassword2').formValidation({
       
        framework: 'bootstrap',
        
        icon: {
            valid: 'glyphicon glyphicon-ok',
            invalid: 'glyphicon glyphicon-remove',
            validating: 'glyphicon glyphicon-refresh'
        },
        
        live:'disabled',
        fields: {

           txtpassword: {
                validators: {
                    notEmpty: {
                        message: 'The new password value is required'
                        
                    },
                   

                    identical: {
                        field: 'txtreenterpassword',
                        message: 'The password and confirm password do not match'

                    },
                     stringLength: {
                        min: 8,
                        message: 'The password must be less than 8 characters'
                    }
                 }
            },
            txtconfirmpassword: {
                validators: {
                    notEmpty: {
                        message: 'The confirm password value is required'
                        
                    },
                    

                    identical: {
                        field: 'txtnewpassword',
                        message: 'The password and confirm password do not match'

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
            <a href="#" class="btn btn-default" style="font-weight:  bolder;">Basic details</a>
            <a href="#" class="btn btn-default " style="font-weight:  bolder">OTP/Hint answer</a>
            <a href="#" class="btn btn-default completed" style="font-weight:  bolder;color:white">New Password</a>
        </div>
	
       
       
         <div class="container-fluid">
             
                  <form role="form" name="frmforgotpassword2" id="frmforgotpassword2" action="ForgotPassword2" method="post" style="padding-top: 10px"  >
                     <div class="form-group">
                        <input type="password" class="form-control" name="txtpassword" placeholder="Enter new password" ${disabled} >
                    </div>
                    <div class="form-group">
                        <input type="password" class="form-control" name="txtconfirmpassword" placeholder="Re-enter password" ${disabled}  >
                    </div>
                     <div class="form-group text-center">
                        <button type="submit" class="btn btn-success"  style=" width:25%"${disabled}>Submit</button>
                    </div>
                    <input type="hidden" name="userid" value="${userid}">
              </form>                            
            </div>
    </div>
         </div>
        </div>
       </div>
    
    </body>
</html>
