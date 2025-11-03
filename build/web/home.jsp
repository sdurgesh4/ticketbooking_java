
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Bus.com</title>
        <% 
        response.setHeader("Cache-Control","no-cache");
        response.setHeader("Cache-Control","no-store");
        session.removeAttribute("A1");
        session.removeAttribute("A2");
        
        
        %>
          <%@include file="head.jsp" %>
          <link rel="stylesheet" href="https://www.w3schools.com/w3css/4/w3.css">
        <script>
            
             //used to display date time picker
            $(function () {
             
                $('#datetimepicker1').datetimepicker({
                    format: 'DD/MM/YYYY',
                    minDate : new Date()
                });
            });
            
            ${msg1}  
                
            $(document).ready(function() {
   $('#frmlogin').formValidation({
       
       framework: 'bootstrap',
       container:'tooltip',
       icon: {
            valid: 'glyphicon glyphicon-ok',
            invalid: 'glyphicon glyphicon-remove',
            validating: 'glyphicon glyphicon-refresh'
        },
        
        live:'disabled',
        fields: {
            
            txtemailid: {
                validators: {
                    notEmpty:{
                         message: 'Userid is required'
                    },
                    emailAddress: {
                        message:'Invalid format'
                    }
                }
            },
            txtpwd: {
                validators: {
                    notEmpty:{
                         message: 'Password is required'
                    }
                    
                }
            }
        }
       
        });
    });
    
        </script>
        
    </head>
    <body>
      
        
   <div class="row" style="padding-top: 100px">
             <div class="col-md-8">
                 <div class="container-fluid">
                         <div class="w3-container" style="background-image: url('images/banner.jpg');">
  <h2>Welcome</h2>
  <p>India's No. 1 online bus ticket booking site</p>
  <p> 25,000+ people booked from Mumbai
      <br>
      <br>
      <br>
      <br>
      <br>
      <br>
      <br>
      <br>
      <br>
      <br>
      <br>
      <br>
      
  </p>

</div>
      </div>
         </div>
                      
         
            
            <div class="col-md-3">
                 <div class="panel panel-primary" >
                     <div class="panel-heading" style="font-weight: bolder;  ">Travel with us</div>
                     <div class="panel-body">
                <form id="frmbook" name="frmbook" action="BookBus" method="post" role="form">
                     <div class="form-group">
                        <label for="txtsource">Source:</label>
                         <div class="form-group">
                            <input type="text" class="form-control" id="txtsource" name="txtsource">
                         </div>
                      </div>
                      <div class="form-group">
                        <label for="txtdestination">Destination:</label>
                        <div class="form-group">
                                <input type="text" class="form-control" id="txtdestination" name="txtdestination">
                        </div>
                      </div>
                      <div class="form-group">  
                        <label  for="date">Journey Date:</label>
                            
                                <div class='input-group date' id='datetimepicker1' >
                                    <input type='text' class="form-control" name="txtdate"/>
                                    <span class="input-group-addon">
                                        <span class="glyphicon glyphicon-calendar"></span>
                                    </span>
                                </div>
                            
                      </div>
                      <button type="submit" class="btn btn-success" style="width:100%"><span class="glyphicon glyphicon-search"></span> Search Buses</button>
                     
                </form>
            </div>
             
         </div>
         </div>
            <div class="col-md-3">
                
                
            </div>
            
         </div>
    </body>
</html>
