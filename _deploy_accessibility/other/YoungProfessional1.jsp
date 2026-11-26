<%@page contentType="text/html"%>
<%@page language="java" %>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"%>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="java.util.ArrayList" %>
<%@page import="com.web.sebiweb.other.OtherInfo" %>
<%@page import="java.util.Date" %>
<%@page import="java.text.SimpleDateFormat" %>
<jsp:useBean id="home" class="com.web.sebiweb.home.Home" scope="page"/>
<!DOCTYPE html>
<html lang="en">
<%
    
    try
    {
        
        String message = "";
        if (request.getAttribute("APPCLOSED") != null)
        {
            message = (String)request.getAttribute("APPCLOSED");
            request.removeAttribute("APPCLOSED");
        }
        if (request.getAttribute("MESSAGE") != null)
        {
            message = (String)request.getAttribute("MESSAGE");
            request.removeAttribute("MESSAGE");
        }
        String websitePath = home.getMainPath("website_path");
        ArrayList list = new ArrayList();
        ArrayList list1 = new ArrayList();
        ArrayList list2 = new ArrayList();
        
        if(session.getAttribute("DNEWHEARINGLISTED") != null)
        {
            list = (ArrayList) session.getAttribute("DNEWHEARINGLISTED");
        }
        if(session.getAttribute("DNEWHEARINGLISTED1") != null)
        {
          list1 = (ArrayList) session.getAttribute("DNEWHEARINGLISTED1");
        }
        int total = list.size();
        int total1 = list1.size();
        String expList = "", eduList = "";
        String outputExpList = "", outputEduList = "";
        int totalMonths = 0;
        //int check = home.getDiffTwoDate(home.currDate1(), "2024-08-06 23:59:59", "yyyy-MM-dd HH:mm:ss");
        int check1 = home.getDiffTwoDate("2026-02-08 12:00:01", home.currDate1(), "yyyy-MM-dd HH:mm:ss");
        //int check1 = home.getDiffTwoDate("2024-06-14 00:00:01", home.currDate1(), "yyyy-MM-dd HH:mm:ss");
        //int check = home.getDiffTwoDate(home.currDate1(), "2024-08-29 23:59:59", "yyyy-MM-dd HH:mm:ss");
        int check = home.getDiffTwoDate(home.currDate1(), "2026-03-02 23:59:59", "yyyy-MM-dd HH:mm:ss");
        if(request.getAttribute("SOFTWAREKNOWLEDGE") != null)
        {
          list2 = (ArrayList) request.getAttribute("SOFTWAREKNOWLEDGE");
          for(int i=0;i<list2.size();i++)
          {
            System.out.println("List2:"+list2.get(i));
          }
        }
        int total3 = list2.size();
        System.out.println("total3"+total3);
        
        java.util.Date now = new java.util.Date();
        String pattern = "yyyy-MM-dd";
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat(pattern);
        String date = simpleDateFormat.format(new Date());
        String startdate = "";
        String enddate = "";
        if (request.getAttribute("YPP_START_DATE") != null && request.getAttribute("YPP_END_DATE") != null)
        {
            startdate = (String)request.getAttribute("YPP_START_DATE");
        }
        if (request.getAttribute("YPP_END_DATE") != null)
        {
            enddate = (String)request.getAttribute("YPP_END_DATE");
        }
        System.out.println("startdate:" +startdate+ " enddate:"+enddate+ " date:"+date);
        
        Date stDt = null, endDt = null, todayDt = null;
        todayDt = simpleDateFormat.parse(date);
        if(!startdate.isEmpty() && !enddate.isEmpty()) {
            stDt = simpleDateFormat.parse(startdate);
            endDt = simpleDateFormat.parse(enddate);
        }
        
%>
<head>
    <%@page pageEncoding="UTF-8" %>
    <meta name="lang" content="en" />
    <title>Application form for "SEBI Young Professional Program" for all domains - Securities Market Operations, Information Technology, Law and Research</title>
    <meta name="title" content = "SEBI | Application for the Post of Executive Director (On Contract / On Deputation Basis)" />
    <meta name="description" content = "Securities and Exchange Board of India is made for protect the interests of investors in securities and to promote the development of, and to regulate the securities market and for matters connected therewith or incidental thereto" />
    <meta name="keywords" content = "Securities and Exchange Board of India, SEBI" />
    <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
    <meta http-equiv="X-UA-Compatible" content="IE=edge"/>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="shortcut icon" href="<%=websitePath%>images/icons/sebi-icon.png" type="text/css" media="all">
    <meta http-equiv="content-type" content="text/html; charset=UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
    <link rel="stylesheet" href="<%=websitePath%>fonts/fonts.css" type="text/css">
    <link rel="stylesheet" href="<%=websitePath%>css/date_picker2.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/reset.css" type="text/css" media="all">
    <link rel="stylesheet" href="<%=websitePath%>css/style.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/modal.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/webslidemenu.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/responsive.css" type="text/css" media="all" />  
    <!--   ----------- popup style start---- -->
    <script type="text/javascript" src="https://code.jquery.com/jquery-1.8.2.js"></script>
    <style type="text/css">
    .inner-box {
        padding: 0px 30px 0px 0px;
    }
    #overlay {
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background-color: #000;
        filter:alpha(opacity=70);
        -moz-opacity:0.7;
        -khtml-opacity: 0.7;
        opacity: 0.7;
        z-index: 100;
        display: none;
    }
    .cnt223 a{
        text-decoration: none;
    }
    .popup{
        width: 100%;
        margin: 0 auto;
        display: none;
        position: fixed;
        z-index: 101;
        top:10%;
    }
    button.btn-popup{
        background-color: #154063;
        color: white;
        padding: 10px;
        text-transform: uppercase;
        font-family: normal;
        font-size: 18px;
        font-weight: 100;
        border: solid 1px black;
    }
    button.btn-popup:hover{
        background-color: #abe7ed;
        color: #000;
        opacity: 1!important;
    }
    .cnt223{
        min-width: 600px;
        width: 600px;
        height: 350px;
        margin: 100px auto;
        background: #f3f3f3;
        position: relative;
        z-index: 103;
        padding: 15px 35px;
        border-radius: 5px;
        box-shadow: 0 2px 5px #000;
    }
    .close-btn{
        margin-top: 30px;
        text-align: center;
        display: flex;
        justify-content: center;
    }
    .sel_option{
        text-overflow: ellipsis;
        color: #255379 !important;
    }
/*    .disabled_field{
        color: #464646 !important;
    }*/
    ::placeholder { 
      color: #255784;
      opacity: 1;
    }
    input[type="text"]:disabled { 
      color: #464646;
      opacity: 0.5;
    }

</style>
<!--   ----------- popup style end---- -->
<style>
body{ font-family:Arial, Helvetica, sans-serif;}
.res-box {
    float: left;
    margin: 5px;
    padding: 5px;
    width: 300px;
    height: 300px;
    border: 1px solid black;
}
.table-scrollable>table>tbody>tr>td, .table-scrollable>table>tbody>tr>th, .table-scrollable>table>tfoot>tr>td, .table-scrollable>table>tfoot>tr>th, .table-scrollable>table>thead>tr>td, .table-scrollable>table>thead>tr>th {
    border: 1px solid #bbb !important;
    font-size: 12px !important;
}
</style>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
<body id="mainContainer" onload="checkDomain();getTechnical();">
    <html:form action="/other/OtherAction.do"   onsubmit="return false;" styleClass="form-horizontal" enctype="multipart/form-data">
        <html:hidden property="cformId"/>
        <html:hidden property="doSaveYoungProfessional2021"/>
        <html:hidden property="doSaveYoungProfessional2024"/>
        <html:hidden property="currdate"/>
        <html:hidden property="curryear"/>
        <html:hidden property="hiddenFlag" />
        <html:hidden property="hiddenFlag1" />

        <input type="hidden" id='agehidden' value="0" />
        <%@include file ="../header.jsp"%>
        <!--header-->
        <div class="wrapper clearfix" id="main-content" role="main">
            <div class="two-forth">
                <div class="cfc-main-header">
                    <ul class="cfc-breadcrumb">
                        <li><a href="<%=websitePath%>index.html" class="breadcrum-hover">Home</a></li>
                        <li>&raquo;</li>
                        <li><a href="<%=websitePath%>about-sebi.html" class="breadcrum-hover">About SEBI</a></li>
                        <li>&raquo;</li>
                        <li><a href="<%=websitePath%>alldepartment.html" class="breadcrum-hover">Functions Of Departments / Divisions</a></li>
                        <li>&raquo;</li>
                        <li><a href='<%=websitePath%>department/human-resources-department-37/overview.html' class='breadcrum-hover'>Human Resources Department (HRD)</a></li><li>&raquo;</li>
                        <li class="active_page">Careers</li>                       
                    </ul>
                    <div id="member-wrapper" class="clearfix">
                        <section class="inner-box clearfix">                           
                            <h1>Application form for "SEBI Young Professional Program" for domains - Securities Market Operations, Information Technology, Law, Research and Rajbhasha
                                <div class="social-share-btn">
                                    <script type="text/javascript" src="../js/sharenew.js"></script>
                                </div>
                            </h1><br/>
                            <%
                        if(check1 <= 0){
%>
                            <br/><br/>
                            <div class="panel panel-danger">
                                <div style="color: red; font-weight: bold; font-size: 16px; text-align: center;">
                                    Online application process has not started yet.
                                </div>
                            </div>
<%
                        }
                        else if(check <= 0)
                        {
%>
                            <br/><br/>
                            <div class="panel panel-danger">
                                <div style="color: red; font-weight: bold; font-size: 16px; text-align: center;">
                                    Online application process is over.
                                </div>
                            </div>
<%
                                }
                                else
                                {
                                %>
                                <% if (!message.equals("")) {  %>
                                <div class="panel panel-danger">
                                    <div class="panel-heading">
                                        <b><font color="red"><%=message%></font></b>
                                    </div>
                                </div>
                                <% } %>
                                <span class="comments-form-note" style="margin: 0px; margin-top: 10px; margin-bottom: 5px;">Fields marked with <span class="mandatory">*</span> are mandatory.</span>
                                <p class="comments-form-note" style="margin: 0px; margin-top: 5px; margin-bottom: 10px;">Please avoid using special characters / bullet points and abide by the character limit of fields<p>
                        </section>
                    </div>
                                    <div class="f_width bottom_space">
                                        <div class="full_name fl_left null line_height">
                                            <b><label for="firstname">Name in full</label> <span class="mandatory">*</span> </b>
                                            
                                        </div>
                                        <div class="c-m-3 fl_left">									
                                            <html:text property='firstname' styleId="firstname" styleClass="form_control" maxlength="50"/>
                                            <script type="text/javascript">
                                                document.getElementById('firstname').setAttribute('placeholder', 'First *');
                                            </script>   
                                        </div>
                                        <div class="c-m-3 fl_left"><html:text property='middlename' styleId="middlename" styleClass="form_control" maxlength="50"/></div>
                                        <script type="text/javascript">
                                            document.getElementById('middlename').setAttribute('placeholder', 'Middle');
                                        </script> 
                                        <div class="c-m-3 fl_left"><html:text property='surname' styleId="surname" styleClass="form_control" maxlength="50"/></div>
                                        <script type="text/javascript">
                                            document.getElementById('surname').setAttribute('placeholder', 'Surname ');
                                        </script> 
                                    </div>
                                    <div class="f_width bottom_space">
                                        <div class="full_name fl_left null line_height">
                                            <b><label for="firstnamef">Father's/Mother's/Guardian's Name</label> <span class="mandatory">*</span></b>
                                            
                                        </div>
                                        <div class="c-m-3 fl_left"><html:text property='firstnamef' styleId="firstnamef" styleClass="form_control" maxlength='50' /></div>
                                        <script type="text/javascript">
                                            document.getElementById('firstnamef').setAttribute('placeholder', 'First *');
                                        </script>   
                                        <div class="c-m-3 fl_left"><html:text property='middlenamef' styleId="middlenamef" styleClass="form_control" maxlength='50' /></div>    
                                        <script type="text/javascript">
                                            document.getElementById('middlenamef').setAttribute('placeholder', 'Middle');
                                        </script> 
                                        <div class="c-m-3 fl_left"><html:text property='surnamef' styleId="surnamef" styleClass="form_control" maxlength='50'/></div>
                                        <script type="text/javascript">
                                            document.getElementById('surnamef').setAttribute('placeholder', 'Surname ');
                                        </script> 
                                    </div>			
                                    <div class="f_width bottom_space">
                                        <div class="full_name fl_left null line_height">
                                            <b>Gender <span class="mandatory">*</span> </b>
                                            
                                        </div>
                                        <div class="c-m-3 fl_left">
                                            <label for=""><span class="fl_left">Male</span> 
                                             <span class="fl_left radio_top" style="margin: 0px;">
                                                 <html:radio property='gender' styleId="gender" value="Male"/>

                                             </label>
                                             <label for=""><span class="fl_left" style="margin-left: 10px;">Female</span> 
                                                 <span class="fl_left radio_top" style="margin: 0px;">
                                                     <html:radio property='gender' styleId="gender" value="Female"/>

                                                 </label>
                                                 <label for=""><span class="fl_left" style="margin-left: 10px;">Others</span> 
                                                    <span class="fl_left radio_top" style="margin: 0px;">
                                                        <html:radio property='gender' styleId="gender" value="Others"/>
                                                    </label>
                                                </div>
                                                <div class="c-m-3 fl_left" style="text-align: right;">
                                                    <b><label for="category">Nationality</label> <span class="mandatory">*</span> </b>
                                                    
                                                </div>
                                                <div class="c-m-3 fl_left">
                                                    <html:select property='category' onchange="javascript: Catcheck();" styleId="category" styleClass="sel_option">
                                                        <html:option value="">--Select Nationality--</html:option>
                                                        <html:option value="Indian">Indian</html:option>
                                                        <html:option value="Other">Other</html:option>
                                                    </html:select>
                                                </div>
                                                <div class="c-m-4 fl_right">
                                                    <span id="demo" style="color:red;line-height: 2;"></span>
                                                </div>
                                            </div>			
                                            <table border=0 width='35%' align='left'>
                                               <tr>
                                                   <td width='50%' class="f_width bottom_space">  
                                                    <b>Date of Birth <span class="mandatory">*</span></b>
                                                </td>
                                                <td width='50%'> 
                                                    <div class="input-group date" style="margin-bottom: 12px;">
                                                        <html:text property='dob' styleId="dob" styleClass="form_control input_date input-group-addon form_control" maxlength="10" onchange="javascript: checkDob()"/>
                                                        <script type="text/javascript">
                                                            document.getElementById('dob').setAttribute('placeholder', 'DD-MM-YYYY');
                                                        </script> 
                                                        <span class="error" id="lblError"></span>
                                                    </div>
                                                </td>
                                            </tr>
                                        </table>
<!--                                    </div>			-->
                                    <div class="f_width bottom_space">
                                        <div class="full_name fl_left null line_height">
                                            <b><label for="address">Applicant's Address & </label></b>
                                            
                                        </div>
                                        <div class="c-m-3 fl_left">			
                                           <html:text property='apartment' styleId="apartment" styleClass="form_control" maxlength="100"/>
                                       </div>
                                       <script type="text/javascript">
                                        document.getElementById('apartment').setAttribute('placeholder', 'Address1 *');
                                    </script> 
                                    <div class="c-m-3 fl_left">
                                        <html:text property='building' styleId="building" styleClass="form_control" maxlength="100"/>
                                    </div>
                                    <script type="text/javascript">
                                        document.getElementById('building').setAttribute('placeholder', 'Address2 ');
                                    </script> 
                                    <div class="c-m-3 fl_left">
                                        <html:text property='locality' styleId="locality" styleClass="form_control" maxlength="50"/>
                                    </div>
                                    <script type="text/javascript">
                                        document.getElementById('locality').setAttribute('placeholder', 'Locality *');
                                    </script> 
                                    <div class="full_name fl_left null line_height">
                                        <b><label for="address">Contact Details</label> <span class="mandatory">*</span></b>
                                        
                                    </div>
                                    <div class="c-m-3 fl_left" style="margin-top: 7px;">
                                        <html:text property='district' styleId="district" styleClass="form_control" maxlength="50"/>
                                    </div>
                                    <script type="text/javascript">
                                        document.getElementById('district').setAttribute('placeholder', 'District');
                                    </script> 
                                    <div class="c-m-3 fl_left" style="margin-top: 7px;">
                                        <html:text property='city' styleId="city" styleClass="form_control" maxlength="50"/>
                                    </div>
                                    <script type="text/javascript">
                                        document.getElementById('city').setAttribute('placeholder', 'City *');
                                    </script> 
                                    <div class="c-m-3 fl_left" style="margin-top: 7px;">
                                        <html:select property='state' styleId="state" styleClass="form_control">
                                         <html:option value="">Select State or Union Territory *</html:option>
                                         <html:option value="Andhra Pradesh">Andhra Pradesh</html:option>
                                         <html:option value="Andaman and Nicobar Islands">Andaman and Nicobar Islands</html:option>
                                         <html:option value="Arunachal Pradesh">Arunachal Pradesh</html:option>
                                         <html:option value="Assam">Assam</html:option>
                                         <html:option value="Bihar">Bihar</html:option>
                                         <html:option value="Chandigarh">Chandigarh</html:option>
                                         <html:option value="Chhattisgarh">Chhattisgarh</html:option>
                                         <html:option value="Dadra and Nagar Haveli and Daman and Diu">Dadra & Nagar Haveli and Daman & Diu</html:option>
                                         <html:option value="Delhi">Delhi</html:option>
                                         <html:option value="Lakshadweep">Lakshadweep </html:option>Laddakh 
                                         <html:option value="Ladakh">Ladakh</html:option> 
                                         <html:option value="Puducherry">Puducherry</html:option>
                                         <html:option value="Goa">Goa</html:option>
                                         <html:option value="Gujarat">Gujarat</html:option>
                                         <html:option value="Haryana">Haryana</html:option>
                                         <html:option value="Himachal Pradesh">Himachal Pradesh</html:option>
                                         <html:option value="Jammu and Kashmir">Jammu and Kashmir</html:option>
                                         <html:option value="Jharkhand">Jharkhand</html:option>
                                         <html:option value="Karnataka">Karnataka</html:option>
                                         <html:option value="Kerala">Kerala</html:option>
                                         <html:option value="Madhya Pradesh">Madhya Pradesh</html:option>
                                         <html:option value="Maharashtra">Maharashtra</html:option>
                                         <html:option value="Manipur">Manipur</html:option>
                                         <html:option value="Meghalaya">Meghalaya</html:option>
                                         <html:option value="Mizoram">Mizoram</html:option>
                                         <html:option value="Nagaland">Nagaland</html:option>
                                         <html:option value="Odisha">Odisha</html:option>
                                         <html:option value="Punjab">Punjab</html:option>
                                         <html:option value="Rajasthan">Rajasthan</html:option>
                                         <html:option value="Sikkim">Sikkim</html:option>
                                         <html:option value="Tamil Nadu">Tamil Nadu</html:option>
                                         <html:option value="Telangana">Telangana</html:option>
                                         <html:option value="Tripura">Tripura</html:option>
                                         <html:option value="Uttar Pradesh">Uttar Pradesh</html:option>
                                         <html:option value="Uttarakhand">Uttarakhand</html:option>
                                         <html:option  value="West Bengal">West Bengal</html:option>
                                     </html:select>
                                 </div>
                             </div>
                             <div class="full_name fl_left null line_height">
                               &nbsp;
                           </div>
                           <div class="c-m-3 fl_left">
                             <html:text property='landmark' styleId="landmark" styleClass="form_control" maxlength="50"/>
                         </div>
                         <script type="text/javascript">
                            document.getElementById('landmark').setAttribute('placeholder', 'Landmark ');
                        </script> 
                        <div class="c-m-3 fl_left">
                            <html:text property='pincode' styleId="pincode" styleClass="form_control" maxlength="6" onchange="javascript: checkpincode()"/>
                        </div>
                        <script type="text/javascript">
                            document.getElementById('pincode').setAttribute('placeholder', 'Pincode *');
                        </script> 
                        <div class="c-m-3 fl_left">
                            <html:text property='email' styleId="email" styleClass="form_control" maxlength="200"/>
                        </div>
                        <script type="text/javascript">
                            document.getElementById('email').setAttribute('placeholder', 'Email *');
                        </script> 
                        <div class="full_name fl_left null line_height">
                            <b><label for="">&nbsp;</b>
                            </div>
                            <div class="c-m-3 fl_left" style="margin-top: 7px;">
                                <html:text property='mobile' styleId="mobile" styleClass="form_control" maxlength="10" onchange="javascript: checkmobile()"/>
                            </div>
                            <script type="text/javascript">
                                document.getElementById('mobile').setAttribute('placeholder', 'Mobile No *');
                            </script> 
                            <div class="c-m-3 fl_left">&nbsp;</div>
                            <div class="c-m-3 fl_left">&nbsp;</div>
                            <div class="c-m-3 fl_left">&nbsp;</div>
                            <div class="full_name fl_left null line_height">
                                <b><label for="">&nbsp;</b>
                                </div>

                                <div class="full_name fl_left null line_height">
                                    <b><label for="">&nbsp;</b>
                                    </div>
                                    <div class="c-m-3 fl_left" style="margin-top: 7px;">
                                        <html:text property='aadhar' styleId="aadhar" styleClass="form_control" maxlength="12" onchange="javascript: checkaadhar()"/>
                                    </div>
                                    <script type="text/javascript">
                                        document.getElementById('aadhar').setAttribute('placeholder', 'Aadhar No.');
                                    </script>
                                    <div class="c-m-3 fl_left" style="margin-top: 7px;">
                                        <html:text property='pannumber' styleId="pannumber"  maxlength="10" styleClass="form_control" onchange="javascript: ValidatePAN();"  />
                                    </div>
                                    <script type="text/javascript">
                                        document.getElementById('pannumber').setAttribute('placeholder', 'Permanent Account Number (PAN) *');
                                    </script> 
                                    <div class="full_name fl_left null line_height">
                                        <b><label for="">&nbsp;</b>
                                        </div>
                                        <!-- Application to be made for SEBI YPP 2021 for the domain -->
                                        <div class="f_width bottom_space" style="margin-top: 50px;">
                                            <div class="fl_left null line_height" style="width: 34%;">
                                                <b><label for="totalexp">Application to be made for SEBI YPP for the domain </label><span class="mandatory">*</span></b>
                                            </div>
                                            <div class="c-m-3 fl_left">
                                                <html:select property='domain' styleId="domain" styleClass="sel_option" onchange="javascript: checkDomain();" style="width: 85%;">
                                                    <html:option value="">--Select Domain--</html:option>
                                                    <html:option value="Securities Market Operations">Securities Market Operations</html:option>
                                                    <html:option value="Law">Law</html:option>
                                                    <html:option value="Research">Research</html:option>
                                                    <html:option value="Rajbhasha">Rajbhasha</html:option>
                                                    <html:option value="Informationtechnology">Information Technology</html:option>
                                                </html:select>
                                            </div>                           
                                        </div>
                                        <!-- Academic Qualifications -->
                                        <div class="f_width bottom_space2">
                                            <div class="table-scrollable table_area">
                                                <table class="table table-striped table-bordered table-hover"  id="rowTableEdu">
                                                    <thead>
                                                        <tr>
                                                            <th colspan="10">
                                                                <div style="float:left;">Educational Qualifications <span class="mandatory">*</span></div>
                                                                <div><a href='#' onclick="javascript: openNewEducationRecord('1', '-1'); javascript: getFlag('1');" data-toggle='modal' data-target='#addQualification' class="add_more" id="add_row" disabled="disabled">+ Add Rows</a></div>
                                                            </th>
                                                        </tr>   
                                                        <tr>
                                                            <th width="15%">Qualification Type</th>
                                                            <th width="18%">Examination/Others</th>
                                                            <th width="17%">Subject/Specialization/Others</th>
                                                            <th width="12%">Name of Educational Institute/University/Others </th>
                                                            <th width="13%">Year</th>
                                                            <th width="13%">Month</th>
                                                            <th width="13%">Percentage</th>
                                                            <th width="12%">Aggregate CGPA/out of CGPA </th>
                                                            <th width="12%">Achievements/Thesis Topic/Remarks</th>
                                                            <th width="8%" rowspan="2" class="t_center">Action</th>
                                                        </tr>
                                                        
                                                    </thead>
                                                    <tbody id="scnackorder1">
                                                          
                                                        <%
                                                            if(total > 0)
                                                            {
                                                                
                                                                for (int n = 0; n < total; n++)
                                                                {                   
                                                                    OtherInfo newinfo = (OtherInfo) list.get(n);
                                                                    if(newinfo != null)
                                                                    {   
                                                                        eduList += Integer.toString(newinfo.getFlag()) + ",";
                                                                        String cgpa = newinfo.getPasscgpa() + " / "+newinfo.getPasscgpaout();
                                                                    %>
                                                                    <tr id='<%= "EduRow"+ newinfo.getFlag() %>'>
                                                                        <input type = 'hidden' name='<%= "htype"+ newinfo.getFlag()%>' id='<%= "htype"+ newinfo.getFlag()%>' value='1'/>     
                                                                        <td><input  type='text' class='form_control' name='<%= "qualification"+ newinfo.getFlag() %>' value='<%=newinfo.getQualification()%>' id='qualification<%=newinfo.getFlag()%>' readonly /><input  type='hidden' name='qualcount' id='qualcount' value='<%=total%>'/>
                                                                        </td>
                                                                        <%
                                                                         if (newinfo.getExamination().equals("Others"))
                                                                        {
                                                                            %>
                                                                            <td><input type='hidden' class='form_control' name='<%= "examination"+ newinfo.getFlag() %>' readonly value='<%=newinfo.getExamination()%>' id='examination<%=newinfo.getFlag()%>' />
                                                                         <input type='text' class='form_control' name='<%= "examinationothers"+ newinfo.getFlag() %>' readonly value='<%=newinfo.getExaminationothers()%>' id='examinationothers<%=newinfo.getFlag()%>' />
                                                                     </td>
                                                                       <% }
                                                                        else
                                                                        {%>
                                                                    <td><input type='text' class='form_control' name='<%= "examination"+ newinfo.getFlag() %>' readonly value='<%=newinfo.getExamination()%>' id='examination<%=newinfo.getFlag()%>' />
                                                                        <input type='hidden' class='form_control' name='<%= "examinationothers"+ newinfo.getFlag() %>' readonly value='<%=newinfo.getExaminationothers()%>' id='examinationothers<%=newinfo.getFlag()%>' />
                                                                     </td>
                                                                            <% }
                                                                            if (newinfo.getSpecialisation().equals("Others"))
                                                                            {
                                                                            %>
                                                                            
                                                                            
                                                                     <td><input type='hidden' class='form_control' name='<%= "specialisation"+ newinfo.getFlag() %>' value='<%=newinfo.getSpecialisation()%>' id='specialisation<%=newinfo.getFlag()%>' readonly/>
                                                                      <input type='text' class='form_control' name='<%= "specialisationothers"+ newinfo.getFlag() %>' value='<%=newinfo.getSpecialisationothers()%>' id='specialisationothers<%=newinfo.getFlag()%>' readonly/>
                                                                  </td>
                                                                  <% }
                                                                        else
                                                                        {%>
                                                                        <td><input type='text' class='form_control' name='<%= "specialisation"+ newinfo.getFlag() %>' value='<%=newinfo.getSpecialisation()%>' id='specialisation<%=newinfo.getFlag()%>' readonly/>
                                                                      <input type='hidden' class='form_control' name='<%= "specialisationothers"+ newinfo.getFlag() %>' value='<%=newinfo.getSpecialisationothers()%>' id='specialisationothers<%=newinfo.getFlag()%>' readonly/>
                                                                  </td>
                                                                  <% }
                                                                        if (newinfo.getUniversity().equals("Others"))
                                                                        {%>
                                                                  <td><input type='hidden' class='form_control' name='<%= "university"+ newinfo.getFlag() %>'  readonly value='<%=newinfo.getUniversity()%>' id='university<%=newinfo.getFlag()%>' />
                                                                    <input type='text' class='form_control' name='<%= "universityothers"+ newinfo.getFlag() %>'  readonly value='<%=newinfo.getUniversityothers()%>' id='universityothers<%=newinfo.getFlag()%>' />
                                                                </td>
                                                                <% }
                                                                        else
                                                                        {%>
                                                                        <td><input type='text' class='form_control' name='<%= "university"+ newinfo.getFlag() %>'  readonly value='<%=newinfo.getUniversity()%>' id='university<%=newinfo.getFlag()%>' />
                                                                    <input type='hidden' class='form_control' name='<%= "universityothers"+ newinfo.getFlag() %>'  readonly value='<%=newinfo.getUniversityothers()%>' id='universityothers<%=newinfo.getFlag()%>' />
                                                                </td>
                                                                <% }
                                                                        
                                                                        %>
                                                                <td><input type='text' class='form_control' name='<%= "passyear"+ newinfo.getFlag() %>' readonly value='<%=newinfo.getPassyear()%>' id='passyear<%=newinfo.getFlag()%>' /></td>
                                                                <td><input type='text' class='form_control' name='<%= "passmonth"+ newinfo.getFlag() %>' readonly value='<%=newinfo.getPassmonth()%>' id='passmonth<%=newinfo.getFlag()%>' /></td>
                                                                <td class='t_center'><input type='text' class='form_control' name='<%= "passpercent"+ newinfo.getFlag() %>' readonly  id='passpercent<%=newinfo.getFlag()%>' value="<%=(newinfo.getPasspercent())%>" readonly="true" /></td>
                                                                <td class='t_center'>
                                                                    <input type='hidden' class='form_control' name='passcgpa<%=newinfo.getFlag()%>' readonly id='passcgpa<%=newinfo.getFlag()%>' value="<%=(newinfo.getPasscgpa())%>" readonly="true" />
                                                                    <input type='hidden' class='form_control' name='passcgpaout<%=newinfo.getFlag()%>' readonly id='passcgpaout<%=newinfo.getFlag()%>' value="<%=(newinfo.getPasscgpaout())%>" readonly="true" />
                                                                    <input type='text' style='width:50px;height:27px;' id='cgpa<%=newinfo.getFlag()%>' value='<%=cgpa%>' readonly/>
                                                                </td>
                                                                <td><input type='text' class='form_control' name='<%= "achievement"+ newinfo.getFlag() %>' readonly value='<%=newinfo.getAchievement()%>' id='achievement<%=newinfo.getFlag()%>' /></td>
                                                                <td class='t_center'>
                                                                    <a href='#' data-toggle='modal' data-target='#addQualification' onclick="javascript: openNewEduRecord('<%="EduRow"+newinfo.getFlag()%>', '<%=newinfo.getFlag()%>');" class='edit'><i class='fa fa-edit fa-lg' aria-hidden='true'></i></a>
                                                                    <a href="javascript: deleteEduRow('<%="EduRow"+ newinfo.getFlag()%>');" class='cl_icon'><i class='fa fa-close fa-lg' aria-hidden='true'></i></a>
                                                                </td>
                                                            </tr>
                                                            <%
                                                            }
                                                        }
                                                    outputEduList = eduList.substring(0, eduList.length()-1); 
                                                    }
                                                %>
                                            </tbody>
                                            <input type = 'hidden' name='eduRowList' id='eduRowList' value='<%=outputEduList%>'/> 
                                        </table>
                                    </div>
                                </div>
                                <!-- Application to be made work experience -->
                                <div class="f_width bottom_space2">
                                    <div class="table-scrollable table_area">									
                                        <table class="table table-striped table-bordered table-hover" id="rowTableExp">
                                            <thead>
                                                <tr>
                                                    <th colspan="12">
                                                        <div style="float:left;">Details of Work Experience  <span class="mandatory">*</span></div>
                                                        <div><a href='#' onclick="javascript: openNewRecord('1', '-1'); javascript: getFlag1('1');" data-toggle='modal' data-target='#hearingnotice1' class="add_more" id="add_row1">+ Add Rows</a></div>
                                                    </th>
                                                </tr>
                                                <tr>
                                                    <th width="11%" rowspan="2" align="center">Employer Name</th>
                                                    <th width="11%" rowspan="2" align="center">Employer Address</th>
                                                    <th width="12%" rowspan="2" align="center">Latest Designation held</th>
                                                    <th width="10%" rowspan="2">Job Profile</th>
                                                    <th width="24%" colspan="2" class="t_center">Period</th>
                                                    <th width="15%" colspan="2" class="t_center">Duration</th>
                                                    <th width="5%" rowspan="2" class="t_center">Experience in</th>
                                                    <th width="5%" rowspan="2" class="t_center">Experience Type</th>
                                                    <th width="5%" rowspan="2" class="t_center">Accomplishment</th>
                                                    <th width="5%" rowspan="2" class="t_center">Action</th>
                                                </tr>
                                                <tr>
                                                    <th class="t_center">From</th>
                                                    <th class="t_center">To</th>
                                                    <th class="t_center">Years</th>
                                                    <th class="t_center">Months</th>
                                                </tr>
                                                
                                            </thead>
                                            <tbody id="scnackorder">
                                                
                                                <%
                                                    if(total1 > 0)
                                                    {
                                                       
                                                        for (int n = 0; n < total1; n++)
                                                        {                   
                                                            OtherInfo newinfo = (OtherInfo) list1.get(n);
                                                            if(newinfo != null)
                                                            {  
                                                                expList += Integer.toString(newinfo.getFlag1()) + ",";
                                                                totalMonths += newinfo.getYear()*12 + newinfo.getMonth();
                                                            %>
                                                                <tr id='<%= "ExpRow"+ newinfo.getFlag1() %>'>
                                                                <input type = 'hidden' name ='<%= "htype2"+ newinfo.getFlag1()%>' id='<%= "htype2"+ newinfo.getFlag1()%>' value = '1'/>     
                                                                <td><input type='text' class='form_control' name='<%="employeername" +newinfo.getFlag1()%>' value='<%=newinfo.getName()%>' id='employeername<%=newinfo.getFlag1()%>' readonly/><input  type='hidden' name='expcount' id='expcount' value='<%=total1%>'/></td>
                                                                <td><input type='text' class='form_control' name='<%="employeeraddress" +newinfo.getFlag1()%>' value='<%=newinfo.getAddress()%>' id='employeeraddress<%=newinfo.getFlag1()%>' readonly /></td>
                                                                <td><input type='text' class='form_control' name='<%="designation" +newinfo.getFlag1()%>' value='<%=newinfo.getDesignation()%>' id='designation<%=newinfo.getFlag1()%>'  readonly /></td>
                                                                <td><input type='text' class='form_control' name='<%="profile" +newinfo.getFlag1()%>' value='<%=newinfo.getProfile()%>' id='profile<%=newinfo.getFlag1()%>' readonly />
                                                                  <input  type='hidden' name='expcount' id='expcount' value='<%=total%>'/>
                                                                  <td class='t_center'>
                                                                    <div class='input-group date'>
                                                                        <input type='text' id='fromdate<%=newinfo.getFlag1()%>' name='<%="fromdate" +newinfo.getFlag1()%>' readonly="true" value='<%=(newinfo.getFromdate() != null ? newinfo.getFromdate() : "")%>' placeholder='DD-MM-YYYY' class='form-control input_date input-group-addon form_control' readonly/>
                                                                    </div>
                                                                </td>
                                                                <td class='t_center'>
                                                                    <div class='input-group date'>
                                                                        <input type='text' id='todate<%=newinfo.getFlag1()%>' name='<%="todate" +newinfo.getFlag1()%>' readonly="true" value='<%=(newinfo.getTodate() != null ? newinfo.getTodate() : "")%>' placeholder='DD-MM-YYYY' class='form-control input_date input-group-addon form_control' readonly/>
                                                                    </div>
                                                                </td>
                                                                <td class='t_center'><input type='text' class='form_control' name='<%="yearemp" +newinfo.getFlag1()%>'  id='yearemp<%=newinfo.getFlag1()%>' value="<%=(newinfo.getYear())%>" readonly="true" /></td>
                                                                <td class='t_center'><input type='text' class='form_control' name='<%="monthemp" +newinfo.getFlag1()%>' id='monthemp<%=newinfo.getFlag1()%>' value="<%=(newinfo.getMonth())%>" readonly="true" /></td>
                                                                <td><input type='text' class='form_control' name='<%="financesector" +newinfo.getFlag1()%>' value='<%=newinfo.getFinancesector()%>' id='financesector<%=newinfo.getFlag1()%>' readonly/></td>
                                                                <td><input type='text' class='form_control' name='<%="experiencetype" +newinfo.getFlag1()%>' value='<%=newinfo.getExperiencetype()%>' id='experiencetype<%=newinfo.getFlag1()%>' readonly/></td>
                                                                <td><input type='text' class='form_control' name='<%="accomplishment" +newinfo.getFlag1()%>' value='<%=newinfo.getAccomplishment()%>' id='accomplishment<%=newinfo.getFlag1()%>' readonly/></td>
                                                                <td class='t_center'>
                                                                    <a href='#' data-toggle='modal' data-target='#hearingnotice1' onclick="javascript: openNewExpRecord('<%="ExpRow"+ newinfo.getFlag1()%>', '<%=newinfo.getFlag1()%>');" class='edit'><i class='fa fa-edit fa-lg' aria-hidden='true'></i></a>
                                                                    <a href="javascript: deleteExpRow('<%="ExpRow"+ newinfo.getFlag1()%>');" class='cl_icon'><i class='fa fa-close fa-lg' aria-hidden='true'></i></a>
                                                                </td>
                                                            </tr>
                                                            <%
                                                            }
                                                        }
                                                         outputExpList = expList.substring(0, expList.length()-1);   
                                                    }
                                                %>
                                            </tbody>
                                            <input type = 'hidden' name='expRowList' id='expRowList' value='<%=outputExpList%>'/>
                                            <input type = 'hidden' name='totalexp' id='totalexp' value='<%=totalMonths%>'/>
                                        </table>
                                    </div>
                                        <div>Total Work Experience: <span id="totalspan">
                                                <%
                                                    if(totalMonths>0) {
                                                        int years = totalMonths /12;
                                                        int months = totalMonths % 12;
                                                        if (months>0) {
                                                            %>
                                                            <%=years%> year(s) and <%=months%> month(s)
                                                <%
                                                        }
                                                    else {
                                                    %>
                                                            <%=years%> year(s)
                                                <%
                                                    }
                                                    }
                                                %>
                                        </span></div>
                                </div>
                                <div class="f_width bottom_space">
                                    <div class="c-m-4" style="padding-left: 0px;">
                                        <b><label for="totalexp">Certifications / Scholarships</label></b>
                                    </div>
                                    <div>
                                        <html:textarea property="certification" styleId="certification" cols="115" rows="5" style="width: 100%;" onkeydown="limitText(this.form.certification,this.form.countdown,200);" onkeyup="limitText(this.form.certification,this.form.countdown,200);"></html:textarea>
                                        <font size="1">(Maximum characters: 200)<br>
                                            <span>You have <input readonly type="text" name="countdown" size="3" value="200" style="display:inline-block"> characters left.</span></font>
                                        </div>                           
                                    </div>
                                    <!-- Extra- Curricular Activities -->
                                    <div class="f_width bottom_space">
                                        <div class="c-m-6" style="padding-left: 0px;margin-top: 8px;">
                                            <b><label for="totalexp">Extracurricular Activities / Key Projects / Internships / Volunteering Experience</label></b>
                                        </div>
                                        <div>
                                            <html:textarea property="extraactivity" styleId="extraactivity" cols="115" rows="5" style="width: 100%;" onkeydown="limitText1(this.form.extraactivity,this.form.countdown1,300);" onkeyup="limitText1(this.form.extraactivity,this.form.countdown1,300);"></html:textarea>
                                            <font size="1">(Maximum characters: 300)<br>
                                                <span>You have <input readonly type="text" name="countdown1" size="3" value="300" style="display:inline-block"> characters left.</span></font>
                                            </div>                           
                                        </div>
                                         <!-- Statement of Purpose -->
                                        <div class="f_width bottom_space">
                                            <div class="c-m-3" style="padding-left: 0px;margin-top: 8px;">
                                                <b><label for="totalexp">Statement of Purpose </label><span class="mandatory">*</span></b>
                                            </div>
                                            <div>
                                                <html:textarea property="statementpurpose"  styleId="statementpurpose" cols="115" rows="5" style="width: 100%;" onkeydown="limitText2(this.form.statementpurpose,this.form.countdown2,2000);" onkeyup="limitText2(this.form.statementpurpose,this.form.countdown2,2000);"></html:textarea>
                                                <font size="1">(Maximum characters: 2000)<br>
                                                    <span>You have <input readonly type="text" name="countdown2" size="3" value="2000" style="display:inline-block"> characters left.</span></font>
                                                </div>                           
                                            </div>
                                            <!-- Statement of Purpose -->
                                            <div class="f_width bottom_space">
                                            <div class="c-m-6" style="padding-left: 0px;margin-top: 8px;">
                                                    <b><label for="totalexp">Knowledge of Statistical Software</label></b>
                                                </div>
                                                <div>
                                                   <html:textarea property="statisticsknowledge"  styleId="statisticsknowledge" cols="115" rows="5" style="width: 100%;" disabled="true" onkeydown="limitText3(this.form.statisticsknowledge,this.form.countdown3,100);" onkeyup="limitText3(this.form.statisticsknowledge,this.form.countdown3,100);"></html:textarea>
                                                   <font size="1">(Maximum characters: 100)<br>
                                                        <span>You have <input readonly type="text" name="countdown3" size="3" value="100" style="display:inline-block"> characters left.</span></font>
                                                    </div>                          
                                                </div>
                                                <!-- Statement of Purpose -->
                                                <div class="f_width bottom_space">
                                                    <div class="c-m-9" style="padding-left: 0px;margin-top: 8px;">
                                                        <b><label for="totalexp">Technical Skills (IT Domain) (Multiple skills may be selected by pressing Ctrl. Button)</label></b>
                                                    </div>
                                                    <div>
                                                     <div class="c-m-9 fl_left">
                                                         <html:select onchange="getTechnical()"   property ="technicalknowledge" styleId="technicalknowledge" styleClass="sel_option" style="width: 250px;" disabled="true">
                                                            <html:option value="">--Select--</html:option>
                                                            <html:option value="software">Software Development / Database Skill</html:option>
                                                            <html:option value="cybersecurity">Cyber Security</html:option>
                                                        </html:select>
                                                        <html:select property="softwareknowledge" styleId="softwareknowledge" style="width: 250px;" multiple="true">		
                                                        </html:select><br>
                                                        <%		 
                                                         if(total3>0)							
                                                         {
                                                         %>
                                                         <%
                                                          for(int m=0;m<total3; m++)
                                                          {
                                                              if(list2.get(m).equals("Java"))
                                                              {
                                                              %>
                                                              <input type="hidden" name="soft1" id="soft1" value="Java"/>
                                                              <%
                                                                 break;
                                                             }
                                                         }
                                                     %>
                                                     <% 
                                                      for(int m=0;m<total3; m++)
                                                      {
                                                          if(list2.get(m).equals("AngularJS"))
                                                          {
                                                          %>
                                                          <input type="hidden" name="soft2" id="soft2" value="AngularJS"/>
                                                          <%				break;
                                                          }
                                                      }
                                                  %>
                                                  <%
                                                      for(int m=0;m<total3; m++)
                                                      {
                                                          if(list2.get(m).equals("SAP-ABAP/Webdynpro"))
                                                          {
                                                          %>
                                                          <input type="hidden" name="soft3" id="soft3" value="SAP-ABAP/Webdynpro"/>
                                                          <%				break;
                                                          }
                                                      }
                                                  %>
                                                  <%
                                                      for(int m=0;m<total3; m++)
                                                      {
                                                          if(list2.get(m).equals("Python"))
                                                          {

                                                          %>
                                                          <input type="hidden" name="soft4" id="soft4" value="Python"/>
                                                          <%				break;
                                                          }
                                                      }
                                                  %>
                                                  <%

                                                      for(int m=0;m<total3; m++)
                                                      {

                                                          if(list2.get(m).equals("IBM BPM"))
                                                          {

                                                          %>
                                                          <input type="hidden" name="soft5" id="soft5" value="IBM BPM"/>
                                                          <%				break;
                                                          }


                                                      }
                                                  %>

                                                  <%

                                                      for(int m=0;m<total3; m++)
                                                      {

                                                          if(list2.get(m).equals("DB2"))
                                                          {

                                                          %>
                                                          <input type="hidden" name="soft6" id="soft6" value="DB2"/>
                                                          <%				break;
                                                          }


                                                      }



                                                  %>

                                                  <%

                                                      for(int m=0;m<total3; m++)
                                                      {

                                                          if(list2.get(m).equals("Oracle"))
                                                          {

                                                          %>
                                                          <input type="hidden" name="soft7" id="soft7" value="Oracle"/>
                                                          <%				break;
                                                          }


                                                      }



                                                  %>

                                                  <%

                                                      for(int m=0;m<total3; m++)
                                                      {

                                                          if(list2.get(m).equals("PostgreSQL"))
                                                          {

                                                          %>
                                                          <input type="hidden" name="soft8" id="soft8" value="PostgreSQL"/>
                                                          <%				break;
                                                          }


                                                      }



                                                  %>

                                                  <%

                                                      for(int m=0;m<total3; m++)
                                                      {

                                                          if(list2.get(m).equals("MySQL"))
                                                          {

                                                          %>
                                                          <input type="hidden" name="soft9" id="soft9" value="MySQL"/>
                                                          <%				break;
                                                          }


                                                      }



                                                  %>

                                                  <%

                                                      for(int m=0;m<total3; m++)
                                                      {

                                                          if(list2.get(m).equals("React"))
                                                          {

                                                          %>
                                                          <input type="hidden" name="soft10" id="soft10" value="React"/>
                                                          <%				break;
                                                          }


                                                      }



                                                  %>

                                                  <%

                                                      for(int m=0;m<total3; m++)
                                                      {

                                                          if(list2.get(m).equals("Data Security"))
                                                          {

                                                          %>
                                                          <input type="hidden" name="soft11" id="soft11" value="Data Security"/>
                                                          <%				break;
                                                          }


                                                      }



                                                  %>

                                                  <%

                                                      for(int m=0;m<total3; m++)
                                                      {

                                                          if(list2.get(m).equals("Network Security"))
                                                          {

                                                          %>
                                                          <input type="hidden" name="soft12" id="soft12" value="Network Security"/>
                                                          <%				break;
                                                          }


                                                      }



                                                  %>

                                                  <%

                                                      for(int m=0;m<total3; m++)
                                                      {

                                                          if(list2.get(m).equals("System Security"))
                                                          {

                                                          %>
                                                          <input type="hidden" name="soft13" id="soft13" value="System Security"/>
                                                          <%				break;
                                                          }


                                                      }



                                                  %>
                                                  
                                                  <%

                                                      for(int m=0;m<total3; m++)
                                                      {

                                                          if(list2.get(m).equals("Vue"))
                                                          {

                                                          %>
                                                          <input type="hidden" name="soft14" id="soft14" value="Vue"/>
                                                          <%				break;
                                                          }


                                                      }



                                                  %>
                                                  
                                                  <%

                                                      for(int m=0;m<total3; m++)
                                                      {

                                                          if(list2.get(m).equals("Digital Forensic analysis"))
                                                          {

                                                          %>
                                                          <input type="hidden" name="soft15" id="soft15" value="Digital Forensic analysis"/>
                                                          <%				break;
                                                          }


                                                      }



                                                  %>
                                                  
                                                   <%

                                                      for(int m=0;m<total3; m++)
                                                      {

                                                          if(list2.get(m).equals("OSINT Frameworks"))
                                                          {

                                                          %>
                                                          <input type="hidden" name="soft16" id="soft16" value="OSINT Frameworks"/>
                                                          <%				break;
                                                          }


                                                      }



                                                  %>
                                                  
                                                   <%

                                                      for(int m=0;m<total3; m++)
                                                      {

                                                          if(list2.get(m).equals("LLMs"))
                                                          {

                                                          %>
                                                          <input type="hidden" name="soft17" id="soft17" value="LLMs"/>
                                                          <%				break;
                                                          }


                                                      }



                                                  %>
                                                  
                                                   <%

                                                      for(int m=0;m<total3; m++)
                                                      {

                                                          if(list2.get(m).equals("Terradata"))
                                                          {

                                                          %>
                                                          <input type="hidden" name="soft18" id="soft18" value="Terradata"/>
                                                          <%				break;
                                                          }


                                                      }



                                                  %>
                                                                                                  
                                                  <% 
                                                  }
                                              %>
                                              <input type="hidden" name="soft1" id="soft1" value="dummy1"/>
                                              <input type="hidden" name="soft2" id="soft2" value="dummy2"/>
                                              <input type="hidden" name="soft3" id="soft3" value="dummy3"/>
                                              <input type="hidden" name="soft4" id="soft4" value="dummy4"/>
                                              <input type="hidden" name="soft5" id="soft5" value="dummy5"/>
                                              <input type="hidden" name="soft6" id="soft6" value="dummy6"/>
                                              <input type="hidden" name="soft7" id="soft7" value="dummy7"/>
                                              <input type="hidden" name="soft8" id="soft8" value="dummy8"/>
                                              <input type="hidden" name="soft9" id="soft9" value="dummy9"/>
                                              <input type="hidden" name="soft10" id="soft10" value="dummy10"/>

                                              <input type="hidden" name="soft11" id="soft11" value="dummy11"/>
                                              <input type="hidden" name="soft12" id="soft12" value="dummy12"/>
                                              <input type="hidden" name="soft13" id="soft13" value="dummy13"/>
                                              <input type="hidden" name="soft14" id="soft14" value="dummy13"/>
                                              <input type="hidden" name="soft15" id="soft15" value="dummy13"/>
                                              <input type="hidden" name="soft16" id="soft16" value="dummy13"/>
                                              <input type="hidden" name="soft17" id="soft17" value="dummy13"/>
                                              <input type="hidden" name="soft18" id="soft18" value="dummy13"/>

                                          </div> 
                                          <!-- Computer Security -->
                                          <div class="f_width bottom_space">
                                            <div class="c-m-6" style="padding-left: 0px;margin-top: 8px;">
                                                <b><label for="Domain">Knowledge of Cyber Security Products (IT Domain)</label></b>
                                            </div>
                                            <div>
                                                <html:textarea property="computersecurity" styleId="computersecurity" cols="115" rows="2" style="width: 100%;" disabled="true" onkeydown="limitText5(this.form.computersecurity,this.form.countdown5,100);" onkeyup="limitText5(this.form.computersecurity,this.form.countdown5,100);"></html:textarea>
                                                <font size="1">(Maximum characters: 100)<br>
                                                    <span>You have <input readonly type="text" name="countdown5" size="3" value="100" style="display:inline-block"> characters left.</span></font>
                                                </div>                           
                                            </div>
                                            <div class="f_width bottom_space">
                                                <div class="c-m-12" style="padding-left: 0px;margin-top: 8px;">
                                                    <b><label for="totalexp">Graduate Aptitude Test in Engineering (GATE) Score (IT Domain)</label></b> 
                                                    <html:text property="gatescore" disabled="true"  styleId="gatescore"   style="width: 150px;display:inline-block;" maxlength="3"/>                           
                                                </div>                           

                                            </div>
                                        </div>  

                                    </div>
                <div class='f_width bottom_space' style="margin-top: 20px;">
                    <input type="checkbox" name="terms" id="terms" class="md-check" />
                    <label for="terms">
                        <span></span>
                        <span class="check"></span>
                        <span class="box"></span>
                        I declare that the information furnished above is true and correct to the best of my knowledge & belief.
                        I understand that if at any stage, it is found that any information given in this application is false/ incorrect or that
                        I do not satisfy the eligibility criteria according to the Board, my candidature/ engagement is liable to be cancelled/ terminated.
                        I have read and understood the stipulations given in the advertisement and hereby undertake to abide by them.
                    </label>
                </div>


                <%
                if(stDt != null && endDt != null && !stDt.after(todayDt) && !endDt.before(todayDt))
                {
                  %>
                  <div class="full bottom_space submit_reset main_submit" id="suDiv">
                    <a href="javascript:submitCform();" class="submit submit_reset">Submit</a>
                    <a href="javascript:resetCform();" class="reset submit_reset">Reset</a> 
                </div> 
                  <%
                }
                else
                {

                }
                %>                           
                <div class="main_full">
                    <div class="alert-success">
                        <strong>Note:</strong><br/>
                        A. For queries/clarifications regarding different aspects of SEBI Young Professional Program, the applicants are advised to refer to the advertisement issued by SEBI in this regard and available under the “Careers” section on SEBI Website.<br>
                        B. The form will enable/disable certain fields based on the options selected by the applicants. <br>
                        C. Kindly do not use abbreviations / acronyms / special characters in the online form.<br>
                        D. Any difficulties faced in the submission of application form may be emailed at YPP@sebi.gov.in.

                    </div>
                </div>
                        <%
                        }
                    %>
            </div>
        </div>
    </div>
            <input type="hidden" id="sdate" value="<%=startdate%>"/>
<!-- Qualification Modal -->
<div class="modal fade" id="addQualification" role="dialog">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal">&times;</button>
                <h4 class="modal-title">Educational Qualifications</h4>
                <h5>*Certain fields will be enabled/disabled based on the option selected by the applicant.</h5>
            </div>
                <div class="modal-body">
                    <!-- Qualification Type -->
                    <div class="f_width bottom_space">
                        <div class="fl_left null line_height" style="width: 25%;">
                            <b><label for="qualification">Qualification Type</label> : <span class="mandatory">*</span></b>
                        </div>
                        <div class="c-m-9 fl_left">
                            <select onchange="getQualification()"  name ="qualification_modal" id="qualification_modal" class="sel_option">
                                <option value="">--Select Qualification--</option>
                                <option value="Graduation">Graduation</option>
                                <option value="Post-Graduation">Post-Graduation</option>
                                <option value="Doctorate">Doctorate</option>
                                <option value="Chartered-Accountant">Chartered Accountant</option>
                                <option value="Company-Secretary">Company Secretary</option>
                                <option value="Cost-Management-Accountant">Cost Management Accountant</option>
                                <option value="Chartered-Financial-Analyst">Chartered Financial Analyst (CFA) from CFA Institute (USA)</option>
                                <option value="2-year-diploma">2 Year Diploma</option>
                            </select>
                        </div>                           
                    </div>
                    <!-- Examination -->
                    <div class="f_width bottom_space" id="examinationdiv">
                        <div class="fl_left null line_height" style="width: 25%;">
                            <b><label for="examination">Examination</label> : <span class="mandatory">*</span></b>
                        </div>
                        <div class="c-m-9 fl_left">
                            <select id='examination_modal'  name='examination_modal' onchange="checkEducation()"  class="sel_option">
                                <option value="">--Select Examination--</option>
                                <option value="Engineering/Technology">Engineering/Technology</option>
                                <option value="MCA">MCA</option>
                                <option value="MBA">MBA</option>
                                <option value="MTECH">MTECH</option>
                                <option value="MSc">MSc</option>
                                <option value="Law">Law</option>
                                <option value="Commerce">Commerce</option>
                                <option value="Economics">Economics</option>
                                <option value="Finance">Finance</option>
                                <option value="Applied Statistics">Applied Statistics</option>
                                <option value="Management/Business Administration">Management/Business Administration</option>
                                <option value="Science">Science</option>
                                <option value="Econometrics">Econometrics </option>
                                <option value="Financial Economics">Financial Economics</option>
                                <option value="Business Economics">Business Economics</option>
                                <option value="HumanitiesArts">Humanities/Arts</option>
                                <option value="Sanskrit">Sanskrit</option>
                                <option value="English">English</option>
                                <option value="Hindi">Hindi</option>
                                <option value="Hindi Translation">Hindi Translation</option>
                                <option value="Medicine">Medicine</option>
                                <option value="CFA - Level 3">CFA - Level 3</option>
                                <option value="Others">Others</option>
                            </select>
                        </div>                           
                    </div>
                    <!-- Percentage Marks -->
                    <div class="f_width bottom_space" id="examination_othersdiv">
                        <div class="fl_left null line_height" style="width: 25%;">
                            <b><label for="examination_other">Examination Others</label> :</b>
                        </div>
                        <div class="c-m-9 fl_left">
                            <input type="text" name="examinationothers_modal"   maxlength="100" value="" class="sel_option" id="examinationothers_modal" disabled>
                            <script type="text/javascript">
                                document.getElementById('examinationothers_modal').setAttribute('placeholder', 'Examinations Others');
                            </script>
                        </div>                           
                    </div>
                    <!-- Subject/Specialization -->
                    <div class="f_width bottom_space" id="specializationdiv">
                        <div class="fl_left null line_height" style="width: 25%;">
                            <b><label for="specialization">Subject/Specialization</label> : <span class="mandatory">*</span></b>
                        </div>
                        <div class="c-m-9 fl_left">
                            <select name="specialisation_modal" class="sel_option" id="specialisation_modal" onchange="checkSpecialisation()">
                                <option value="">--Select Specialisation--</option>
                                <option value="Computer Science">Computer Science</option>
                                <option value="Electronics">Electronics</option>
                                <option value="Electronics & Communication">Electronics & Communication</option>
                                <option value="Finance">Finance</option>
                                <option value="Law">Law</option>
                                <option value="Information Technology">Information Technology</option>
                                <option value="Systems">Systems</option>
                                <option value="Systems">Analytics</option>
                                <option value="Statistics">Statistics</option>
                                <option value="Economics">Economics</option>
                                <option value="Hindi as a subject at Bachelor’s Degree level">Hindi as a subject at Bachelor’s Degree level</option>
                                <option value="English as a subject at Bachelor’s Degree level">English as a subject at Bachelor’s Degree level</option>
                                <option value="Others">Others</option>
                            </select>
                        </div>                           
                    </div>
                    <!-- Percentage Marks -->
                    <div class="f_width bottom_space" id="specialisation_othersdiv">
                        <div class="fl_left null line_height" style="width: 25%;">
                            <b><label for="specialisation_other">Subject/Specialization Others</label> : </b>
                        </div>
                        <div class="c-m-9 fl_left">
                            <input type="text" name="specialisationothers_modal"   maxlength="100" value="" class="form_control" id="specialisationothers_modal"  disabled>
                            <script type="text/javascript">
                                document.getElementById('specialisationothers_modal').setAttribute('placeholder', 'Specialisation Others');
                            </script>
                        </div>                         
                    </div>
                    <!-- Name of Educational Institute/University -->
                    <div class="f_width bottom_space">
                        <div class="fl_left null line_height" style="width: 25%;">
                            <b><label for="Institute">Name of Educational Institute/University</label> : <span class="mandatory">*</span></b>
                        </div>
                        <div class="c-m-9 fl_left">
                            <select name="university_modal" onchange="checkUniversity()" class="sel_option" id="university_modal">
                                <option value="">--Select Examination Passed--</option>
                                <option value="Others">Others</option>
                            </select>
                        </div>                           
                    </div>
                    <div class="f_width bottom_space" id="university_othersdiv">
                        <div class="fl_left null line_height" style="width: 25%;">
                            <b><label for="university_others">University Others</label> : </b>
                        </div>
                        <div class="c-m-9 fl_left">
                            <input type="text" name="universityothers_modal" maxlength="100" value="" class="form_control" id="universityothers_modal"  disabled>
                            <script type="text/javascript">
                                document.getElementById('universityothers_modal').setAttribute('placeholder', 'University Others');
                            </script>
                        </div>                           
                    </div>
                    <!-- Year -->
                    <div class="f_width bottom_space">
                        <div class="fl_left null line_height" style="width: 25%;">
                            <b><label for="year_of_passing">Year of Passing</label> : <span class="mandatory">*</span></b>
                        </div>
                        <div class="c-m-9 fl_left">
                            <select name="passyear_modal" class="sel_option" id="passyear_modal">
                                <option value="">--Select Year--</option>
                                <option value="2008">2008</option> 
                                <option value="2009">2009</option>  
                                <option value="2010">2010</option>                            
                                <option value="2011">2011</option>
                                <option value="2012">2012</option>
                                <option value="2013">2013</option>
                                <option value="2014">2014</option>
                                <option value="2015">2015</option>
                                <option value="2016">2016</option>
                                <option value="2017">2017</option>
                                <option value="2018">2018</option>
                                <option value="2019">2019</option>
                                <option value="2020">2020</option>
                                <option value="2021">2021</option>
                                <option value="2022">2022</option>
                                <option value="2023">2023</option>
                                <option value="2024">2024</option>
                                <option value="2025">2025</option>
                                <option value="2026">2026</option>
                            </select>
                        </div>                           
                    </div>
                    <!-- MONTH -->
                    <div class="f_width bottom_space">
                        <div class="fl_left null line_height" style="width: 25%;">
                            <b><label for="month_of_passing">Month of Passing</label> : <span class="mandatory">*</span></b>
                        </div>
                        <div class="c-m-9 fl_left">
                            <select name="passmonth_modal" class="sel_option" id="passmonth_modal"><option value="">--Select Month--</option>
                               <option value="January">January</option>  
                               <option value="February">February</option>  
                               <option value="March">March</option>                            
                               <option value="April">April</option>
                               <option value="May">May</option>
                               <option value="June">June</option>
                               <option value="July">July</option>
                               <option value="August">August</option>
                               <option value="September">September</option>
                               <option value="October">October</option>
                               <option value="November">November</option>
                               <option value="December">December</option>
                           </select>
                       </div>                           
                    </div>
                    <!-- Percentage Marks -->
                    <div class="f_width bottom_space" id="percentagediv">
                        <div class="fl_left null line_height" style="width: 25%;">
                            <b><label for="percentage_marks">Percentage Marks</label> : <span class="mandatory">*</span></b>
                        </div>
                        <div class="c-m-9 fl_left">
                            <input type="text" name="passpercent_modal" maxlength="5" value="" class="form_control" id="passpercent_modal">
                            <script type="text/javascript">
                                document.getElementById('passpercent_modal').setAttribute('placeholder', 'Enter Percentage');
                            </script>
                        </div>                           
                    </div>
                    <p><br>
                        <span>i. Candidates with CA, CS and CMA shall provide the percentage of aggregate marks in the final level of course,</span><br>
                        <span>ii. Candidates with CFA / Doctorate Degree are not required to enter any value under Percentage Marks,</span><br>
                        <span>iii. Candidates with other qualifications shall provide the percentage of aggregate marks for the course,</span><br>
                        <span>iv. Candidates with CGPA shall convert the same in to percentage as per the formula approved by their university / college</span><br>
                    </p>
                    <!-- Aggregate CGPA -->
                    <div class="f_width bottom_space" id="aggregatediv">
                        <div class="fl_left null line_height" style="width: 25%;">
                            <b><label for="aggregate_cgpa">Aggregate CGPA</label> : </b>
                        </div>
                        <div class="c-m-9 fl_left">
                            <input type="text" name="passcgpa_modal" maxlength="3" value="" class="form_control" id="passcgpa_modal">
                            <script type="text/javascript">
                                document.getElementById('passcgpa_modal').setAttribute('placeholder', 'Enter Aggregate');
                            </script>
                        </div>                           
                    </div>

                    <div class="f_width bottom_space" id="outofaggregatediv">
                        <div class="fl_left null line_height" style="width: 25%;">
                            <b><label for="outofaggregate_cgpa">Out of CGPA</label> : </b>
                        </div>
                        <div class="c-m-9 fl_left">
                            <input type="text" name="outofpasscgpa_modal" maxlength="2" value="" class="form_control" id="outofpasscgpa_modal">
                            <script type="text/javascript">
                                document.getElementById('outofpasscgpa_modal').setAttribute('placeholder', 'Out of Aggregate CGPA');
                            </script>
                        </div>                           
                    </div>
                    <!-- Academic Achievements -->
                    <div class="f_width bottom_space">
                        <div class="fl_left null line_height" style="width: 25%;">
                            <b><label for="achivements">Achievements/Thesis Topic/Remarks</label> :</b>
                        </div>
                        <div class="c-m-9 fl_left">
                            <textarea name="achievement_modal" cols="115" rows="5" style="max-width: 100%;" id="achievement_modal" onkeydown="limitText4(this.form.achievement_modal,this.form.countdown4, 100);" onkeyup="limitText2(this.form.achievement_modal,this.form.countdown4, 100);">
                            </textarea>
                            <font size="1">(Maximum characters: 100)<br>
                            <span>You have <input readonly type="text" name="countdown4" size="3" value="100" style="display:inline-block"> characters left.</span></font>
                        </div>                           
                    </div>
                    <br>
                    <div class="submit_reset main_submit" style="margin-top: 20px;">
                        <a href="javascript: addEduRow();" class="submit submit_reset" id="addBtnId1">Add</a>
                        <a class="submit submit_reset"  href="javascript: closeEducationRecord();">Close</a>
                    </div>
                </div>
        </div>
    </div>
</div>   
<!-- Work Experience Modal -->
<div class="modal fade" id="hearingnotice1" role="dialog">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal">&times;</button>
                <h4 class="modal-title">Details of Work Experience </h4>
            </div>
            <div class="modal-body">
                <table class="table table-striped table-bordered table-hover" id="rowTable">
                    <thead>
                        <tr>
                            <th width="10%" rowspan="2" align="center">Employer Name</th>
                            <th width="10%" rowspan="2" align="center">Employer Address</th>
                            <th width="15%" rowspan="2" align="center">Latest Designation held</th>
                            <th width="15%" rowspan="2">Job Profile</th>
                            <th width="33%" colspan="2" class="t_center">Period</th>
                            <th width="12%" colspan="2" class="t_center">Duration</th>
                            <th width="12%" rowspan="2" class="t_center">Experience in</th>
                            <th width="12%" rowspan="2" class="t_center">Experience Type</th>
                            <th width="12%" rowspan="2" class="t_center">Accomplishment</th>
                        </tr>
                        <tr>
                            <th class="t_center">From</th>
                            <th class="t_center">To</th>
                            <th class="t_center">Years</th>
                            <th class="t_center">Months</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><input type="text" name='employeername_modal' id='employeername_modal' class="form_control" maxlength='200' /></td>
                            <td><input type="text" name='employeeraddress_modal' id='employeeraddress_modal' class="form_control" maxlength='200' /></td>
                            <td><input type="text" name='designation_modal' id='designation_modal' class="form_control" maxlength='200' /></td>
                            <td><input type="text" name='profile_modal' id='profile_modal' class="form_control" maxlength='200' /></td>
                            <td class="t_center">
                                <div class="input-group date">
                                    <input type="text" name='fromdate_modal' id='fromdate_modal' placeholder="DD-MM-YYYY" class="form-control input_date input-group-addon form_control" maxlength='10' onblur="javascript: setYearMonth();" onchange="javascript: setYearMonth();" />
                                </div>
                            </td>
                            <td class="t_center">
                                <div class="input-group date">
                                    <input type="text" name='todate_modal' id='todate_modal' placeholder="DD-MM-YYYY" class="form-control input_date input-group-addon form_control" maxlength='10' onblur="javascript: setYearMonth();" onchange="javascript: setYearMonth();" />
                                </div>
                            </td>
                            <td class="t_center"><input name='year_modal' id='year_modal' type="text" class="form_control" maxlength='8' readonly /></td>
                            <td class="t_center"><input type="text" name="month_modal" id='month_modal' class="form_control" maxlength='2' readonly/></td>
                            <td> <select id='finance_modal' class="sel_option">
                                <option value="">--Select--</option>
                                <option value="Financial Sector">Financial Sector</option>
                                <option value="Corporate and Securities Law">Corporate and Securities Law</option>
                                <option value="Research">Research</option>
                                <option value="S/w Development">S/w Development</option>
                                <option value="Cyber Security">Cyber Security</option>
                                <option value="Hindi Typing">Hindi Typing</option>
                                <option value="Hindi Translation">Hindi Translation</option>
                            </select></td>
                            <td> <select id='experience_modal' class="sel_option">
                                <option value="">--Select--</option>
                                <option value="Full-Time">Full-Time</option>
                                <option value="Internship">Internship</option>
                            </select></td>
                            <td> <textarea  name='accomplishment_modal' id='accomplishment_modal'  class="form_control" cols="30" rows="5" maxlength='100' > </textarea></td>
                        </tr>
                    </tbody>
                </table>
                <div class="submit_reset main_submit" style="margin-top: 20px;">
                    <a href="javascript: addExpRow();" class="submit submit_reset" id="addBtnId">Add</a>
                    <a class="submit submit_reset"  href="javascript: closeHearingRecord();">Close</a>
                </div>
            </div>
        </div>
    </div>
</div>       
    <!-- onload popup start -->
    <div class='popup'>
        <div class='cnt223'>
            <h1 style="line-height: 2;color:#000;font-size: 24px;">Instructions For Filling Application Form For YPP</h1>
            <h3 style="line-height: 2;font-size: 15px;">Please read the instructions carefully and then click "continue" to proceed.</h3>
            <div class="alert-success">
                A. For queries/clarifications regarding different aspects of SEBI Young Professional Program, the applicants are advised to refer to the advertisement issued by SEBI in this regard and available under the “Careers” section on SEBI Website.<br>
                B. The form will enable/disable certain fields based on the options selected by the applicants. <br>
                C. Kindly do not use abbreviations / acronyms / special characters in the online form.<br>
                D. Any difficulties faced in the submission of application form may be emailed at YPP@sebi.gov.in.
            </div>
            <div class="close-btn">
                <button class='close1 btn-popup'>Continue</button>
            </div>
        </div>
    </div>
    <!-- onload popup end -->
    <!-- footer start -->
    <div id='footer-aside'>
      <script type="text/javascript" src="<%=websitePath%>js/footer.js"></script>
  </div>
  <%@include file ="../logindiv.jsp"%>
  <script type="text/javascript" src="<%=websitePath%>js/emailtofriend.js"></script>
  <script type='text/javascript' src="<%=websitePath%>js/jquery-2.2.4.min.js"></script>
  <script type="text/javascript" src="<%=websitePath%>js/jquery.min.js"></script>
  <script type="text/javascript" src="<%=websitePath%>js/b_min.js"></script>
  <script type="text/javascript" src="<%=websitePath%>js/webslidemenu1.js"></script>
  <script type="text/javascript" src="<%=websitePath%>js/jquery-1.7.1.min.js"></script>
  <script type="text/javascript" src="<%=websitePath%>js/sticky.js"></script>
  <script type="text/javascript" src="<%=websitePath%>js/custom.js"></script>
  <script type="text/javascript" src="<%=websitePath%>js/right-sidemenu.js"></script>
  <script type="text/javascript" src="<%=websitePath%>js/jquery.flexslider.js"></script>
  <script type='text/javascript' src="<%=websitePath%>js/common.js"></script>
  <script type='text/javascript' src="<%=websitePath%>js/commonsite.js"></script>
  <script type="text/javascript" src="../js/YoungProfessional.js"></script> 
  <script type='text/javascript' src="<%=websitePath%>js/date_picker1.js"></script>
  <script type='text/javascript' src="<%=websitePath%>js/date_picker2.js"></script>
  <script type="text/javascript" src="<%=websitePath%>js/front-end.js"></script>
  <script type="text/javascript" src="<%=websitePath%>js/jflickrfeed.min.js"></script>
  <script type="text/javascript" src="<%=websitePath%>js/cufon-yui.js"></script>
  <script type="text/javascript" src="<%=websitePath%>js/jquery.carouFredSel-5.6.1.js"></script>
  <script type="text/javascript" src="<%=websitePath%>js/kendo.web.min.js"></script>
  <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
  <script type="text/javascript">
    function addLoadEvent(func) {
        var oldonload = window.onload;
        if (typeof window.onload !== 'function') {
            window.onload = func;
        } else {
            window.onload = function() {
                if (oldonload) {
                    oldonload();
                }
            }
        }
    }
    addLoadEvent(chcklogin());
    addLoadEvent(getmarquee());
//    addLoadEvent(DrawCaptchaReg());
//    addLoadEvent(getAge());
//    addLoadEvent(function() {
//    })
</script>
<script type='text/javascript'>
    $(function(){
        var url = new URL(window.location.href);
        var c = url.searchParams.get("doYoungProfessional2021");
        if (c === 'yes') {
            var overlay = $('<div id="overlay"></div>');
            overlay.show();
            overlay.appendTo(document.body);
            $('.popup').show();
            $('.close1').click(function(){
                $('.popup').hide();
                overlay.appendTo(document.body).remove();
                return false;
            });
          

            $('.close1').click(function(){
                $('.popup').hide();
                overlay.appendTo(document.body).remove();
                return false;
            });
        }

    });
</script>
<script type="text/javascript">
    $("form").attr('autocomplete', 'off');
</script>
</html:form>
</body>
    <%
        }
        catch(Exception e)
        {
            e.printStackTrace();
        }
    %>
</html>