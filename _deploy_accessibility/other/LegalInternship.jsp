<%@page contentType="text/html"%>
<%@page language="java" %>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"%>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="java.util.ArrayList" %>
<%@page import="com.web.sebiweb.other.OtherInfo" %>
<%@page import="java.util.Date" %>
<%@page import="java.text.SimpleDateFormat" %>
<%@page import="java.util.Calendar" %>
<jsp:useBean id="home" class="com.web.sebiweb.home.Home" scope="page"/>
<!DOCTYPE html>
<html lang="en">
<%
try {
    String message = "";
    if (request.getAttribute("MESSAGE") != null) {
        message = (String) request.getAttribute("MESSAGE");
        request.removeAttribute("MESSAGE");
    }
    String websitePath = home.getMainPath("website_path");
    ArrayList list = new ArrayList();
    ArrayList list2 = new ArrayList();
    if (session.getAttribute("DNEWHEARINGLISTED") != null) {
        list = (ArrayList) session.getAttribute("DNEWHEARINGLISTED");
    }
    int total = list.size();
    String expList = "", eduList = "";
    String outputEduList = "";
    int totalMonths = 0;
    int check = home.getDiffTwoDate(home.currDate1(), "2022-07-17 23:59:59", "yyyy-MM-dd HH:mm:ss");
    int total2 = list2.size();
    System.out.println("total2" + total2);
    java.util.Date now = new java.util.Date();
    String pattern = "yyyy-MM-dd";
    SimpleDateFormat simpleDateFormat = new SimpleDateFormat(pattern);
    String date = simpleDateFormat.format(new Date());
    String startdate = "";
    String enddate = "";
    if (request.getAttribute("LIP_START_DATE") != null && request.getAttribute("LIP_END_DATE") != null) {
        startdate = (String) request.getAttribute("LIP_START_DATE");
    }
    if (request.getAttribute("LIP_END_DATE") != null) {
        enddate = (String) request.getAttribute("LIP_END_DATE");
    }
    String startD = "", endD = "";
    if (request.getAttribute("LIP_START_DAY") != null && request.getAttribute("LIP_END_DAY") != null) {
        startD = (String) request.getAttribute("LIP_START_DAY");
    }
    if (request.getAttribute("LIP_END_DAY") != null) {
        endD = (String) request.getAttribute("LIP_END_DAY");
    }
    System.out.println("startdate:" + startdate + " enddate:" + enddate + " date:" + date);
    System.out.println("startday:" + startD + " endday:" + endD);
    Date stDt = null, endDt = null, todayDt = null;
    todayDt = simpleDateFormat.parse(date);
    if (!startdate.isEmpty() && !enddate.isEmpty()) {
        stDt = simpleDateFormat.parse(startdate);
        endDt = simpleDateFormat.parse(enddate);
    }
    int dd = Calendar.getInstance().get(Calendar.DAY_OF_MONTH);
    int startDy=Integer.parseInt(startD);
    int endDy=Integer.parseInt(endD);
    System.out.println("dd:-"+dd);
    System.out.println("startD:-"+startDy+"endD:-"+endDy);
%>
<head>
    <%@page pageEncoding="UTF-8" %>
    <meta name="lang" content="en" />
    <title>Application Form For Legal Internship in Securities And Exchange Board Of India</title>
    <meta name="title" content = "SEBI | Application for the Post of Executive Director (On Contract / On Deputation Basis)" />
    <meta http-equiv="Content-Security-Policy" content = "upgrade-insecure-requests" />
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
    <script type="text/javascript" src="https://www.sebi.gov.in/sj/LegalIntenship.js"></script>
    <style>
        .sel_option{
            color: #2c2c2c;
        }
        .inner-box {
            padding: 0px 30px 0px 0px;
        }
        .txt-color:hover{
            color: blue;
        }
    </style>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
<body id="mainContainer" onload="">
    <html:form action="/other/OtherAction.do" onsubmit="return false;" styleClass="form-horizontal" enctype="multipart/form-data">
        <html:hidden property="legalformid"/>
        <html:hidden property="doSaveLegalIntership2022"/>
        <html:hidden property="currdate"/>
        <html:hidden property="curryear"/>
        <html:hidden property="hiddenFlag" />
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
                            <h1>Application Form For Legal Internship in the Securities And Exchange Board Of India  
                                
                            </h1><br/>
                            <%
                            if (check < 0) {
                            %>
                            <br/><br/>
                            <div class="panel panel-danger">
                                <div style="color: red; font-weight: bold; font-size: 16px; text-align: center;">
                                    The application window for internship (legal) shall be open from 1st to 7th of every month.
                                </div>
                            </div>
                            <%
                        } else {
                        %>
                        <% if (!message.equals("")) {%>
                        <div class="panel panel-danger">
                            <div class="panel-heading">
                                <b><font color="red"><%=message%></font></b>
                            </div>
                        </div>
                        <% } 
        
        if(stDt != null && endDt != null && !stDt.after(todayDt) && !endDt.before(todayDt) && (startDy <= dd && endDy >= dd))
        {
            
    %>
                        <span class="comments-form-note" style="margin: 0px; margin-top: 10px; margin-bottom: 5px;">Fields marked with <span class="mandatory">*</span> are mandatory.</span>
                        <div class="full bottom_space submit_reset main_submit" id="suDiv"><br>
                    <a href="https://www.sebi.gov.in/sebi_data/GUIDELINES_FOR_LEGAL_INTERNSHIP.pdf" download="GUIDELINES FOR INTERNSHIP IN THE LEGAL DEPARTMENT AT SEBI" class="txt-color" target="_blank" style = "float: left; margin-top: -20px; padding: 8px 12px;background-color:#255379 ; color: white; border-radius: 4px; font:">Internship Guidelines</a>
                </div>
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
                        <b><label for="firstnamef">Father's / Mother's / Guardian's Name</label> <span class="mandatory">*</span></b>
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
                 <div class="f_width bottom_space" >
                            <div class="full_name fl_left null line_height">
                                <b><label for="age">Age</label> <span class="mandatory">*</span></b>
                            </div>
                            <div class="c-m-3 fl_left">
                                <html:text property='age' styleId="age" styleClass="form_control" maxlength="200"/>
                            </div>
                            <script type="text/javascript">
                                document.getElementById('age').setAttribute('placeholder', 'Age*');
                            </script>   
                 </div>
                <div class="f_width bottom_space">
                    <div class="full_name fl_left null line_height">
                        <b>Gender <span class="mandatory">*</span> </b>
                    </div>
                    <div class="c-m-3 fl_left">
                        <label for=""><span class="fl_left">Male</span> 
                            <span class="fl_left radio_top" style="margin: 0px;"/>
                                <html:radio property='gender' styleId="gender" value="Male"/>
                            </label>
                            <label for=""><span class="fl_left" style="margin-left: 10px;">Female</span> 
                                <span class="fl_left radio_top" style="margin: 0px;"/>
                                    <html:radio property='gender' styleId="gender" value="Female"/>
                                </label>
                                <label for=""><span class="fl_left" style="margin-left: 10px;">Others</span> 
                                    <span class="fl_left radio_top" style="margin: 0px;"/>
                                        <html:radio property='gender' styleId="gender" value="Others"/>
                                    </label>
                                </div>
                                <div class="c-m-4 fl_right">
                                    <span id="demo" style="color:red;line-height: 2;"></span>
                                </div>
                            </div>			
                            <div class="f_width bottom_space">
                                <div class="full_name fl_left null line_height">
                                    <b><label for="address">Residential Address</label> <span class="mandatory">*</span></b>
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
                                    &nbsp;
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
                              <html:text property='pincode' styleId="pincode" styleClass="form_control" maxlength="6" onchange="javascript: checkpincode();"/>
                          </div>
                          <script type="text/javascript">
                            document.getElementById('pincode').setAttribute('placeholder', 'Pincode *');
                        </script> 
                        <div class="full_name fl_left null line_height">
                            &nbsp;
                        </div>
                        <div class="f_width bottom_space" style="margin-top: 25px;">
                            <div class="full_name fl_left null line_height">
                                <b><label for="address">Applicant's Contact Detail</label> <span class="mandatory">*</span></b>
                            </div>
                            <div class="c-m-3 fl_left">
                                <html:text property='email' styleId="email" styleClass="form_control" maxlength="200"/>
                            </div>
                            <script type="text/javascript">
                                document.getElementById('email').setAttribute('placeholder', 'Email *');
                            </script> 

                            <div class="c-m-3 fl_left">
                                <html:text property='mobile' styleId="mobile" styleClass="form_control" maxlength="10"/>
                            </div>
                            <script type="text/javascript">
                                document.getElementById('mobile').setAttribute('placeholder', 'Mobile Number *');
                            </script>  
                        </div>
                        <div class="f_width bottom_space" style="margin-top: 15px;">
                            <div class="full_name fl_left null line_height">
                                <b><label for="college address">Law School / College / University’s Address</label> <span class="mandatory">*</span></b>
                            </div>
                            <div class="c-m-3 fl_left">			
                                <html:text property='clg_apartment' styleId="clg_apartment" styleClass="form_control" maxlength="100"/>
                            </div>
                            <script type="text/javascript">
                                document.getElementById('clg_apartment').setAttribute('placeholder', 'Address1 *');
                            </script> 
                            <div class="c-m-3 fl_left">
                                <html:text property='clg_building' styleId="clg_building" styleClass="form_control" maxlength="100"/>
                            </div>
                            <script type="text/javascript">
                                document.getElementById('clg_building').setAttribute('placeholder', 'Address2 ');
                            </script> 
                            <div class="c-m-3 fl_left">
                                <html:text property='clg_locality' styleId="clg_locality" styleClass="form_control" maxlength="50"/>
                            </div>
                            <script type="text/javascript">
                                document.getElementById('clg_locality').setAttribute('placeholder', 'Locality *');
                            </script> 
                            
                            <div class="c-m-3 fl_left" style="margin-top: 7px;">
                                <html:text property='clg_district' styleId="clg_district" styleClass="form_control" maxlength="50"/>
                            </div>
                            <script type="text/javascript">
                                document.getElementById('clg_district').setAttribute('placeholder', 'District');
                            </script> 
                            <div class="c-m-3 fl_left" style="margin-top: 7px;">
                                <html:text property='clg_city' styleId="clg_city" styleClass="form_control" maxlength="50"/>
                            </div>
                            <script type="text/javascript">
                                document.getElementById('clg_city').setAttribute('placeholder', 'City *');
                            </script> 
                            <div class="c-m-3 fl_left" style="margin-top: 7px;">
                                <html:select property='clg_state' styleId="clg_state" styleClass="form_control">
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
                            <html:text property='clg_landmark' styleId="clg_landmark" styleClass="form_control" maxlength="50"/>
                        </div>
                        <script type="text/javascript">
                            document.getElementById('clg_landmark').setAttribute('placeholder', 'Landmark ');
                        </script> 
                        <div class="c-m-3 fl_left">
                          <html:text property='clg_pincode' styleId="clg_pincode" styleClass="form_control" maxlength="6" onchange="javascript: checkpincode();"/>
                      </div>
                      <script type="text/javascript">
                        document.getElementById('clg_pincode').setAttribute('placeholder', 'Pincode *');
                    </script> 
                    <div class="full_name fl_left null line_height">
                        &nbsp;
                    </div>
                    <div class="f_width bottom_space" style="margin-top:15px;">
                        <div class="fl_left null line_height" >
                            <b><label for="cover">Cover letter on letterhead of Law School / College / University (in the format attached)</label><span class="mandatory">*</span></b>
                        </div>
                        <div class="c-m-3 fl_left"  style="width: 54%;">
                            <input type="file" id="filename" name="filename"  accept=".pdf,.doc,.docx" >
                            <a href="https://www.sebi.gov.in/sebi_data/Cover_Letter_for_legal_internship.pdf" download="Format of the cover letter" class="txt-color">Format of the cover letter (Click Here To Download)</a>   
                        </div>  
                    </div>
                    <!-- Course type and year of study-->
                    <div class="f_width bottom_space">
                        <div class="full_name fl_left null line_height" style="width:43%" >
                            <b><label for="course">Course type and current year of study</label><span class="mandatory">*</span></b>
                        </div>
                        <div class="c-m-6 fl_left"  >
                            <html:select property='coursetype' styleId="coursetype" styleClass="sel_option">
                                <html:option value="">--Select Course type and current year of study--</html:option>
                                <html:option value="2nd year of 3 Year LLB course">2nd year of 3 Year LLB course</html:option>
                                <html:option value="3rd year of 3 Year LLB course">3rd year of 3 Year LLB course</html:option>
                                <html:option value="4th year of 5 Year LLB course">4th year of 5 Year LLB course</html:option>
                                <html:option value="5th year of 5 Year LLB course">5th year of 5 Year LLB course</html:option>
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
                                        <th width="18%">Law School / College / University</th>
                                        <th width="18%">Whether recognised by the Bar Council of India (Yes/No)</th>
                                        <th width="36%">Aggregate percentage marks of all previous semesters/trimesters/years for which results have been declared (In case, only CGPA is mentioned on the mark-sheets, percentage shall be calculated as per the formula provided by the University and mentioned on the cover letter )</th>
                                        <!--<th width="18%">Aggregate CGPA/ out of CGPA</th> -->
                                        <th width="12%">Action</th>
                                    </tr>
                                </thead>
                                <tbody id="scnackorder1">
                                    <%
                                    if (total > 0) {
                                        for (int n = 0; n < total; n++) {
                                            OtherInfo newinfo = (OtherInfo) list.get(n);
                                            if (newinfo != null) {
                                                eduList += Integer.toString(newinfo.getFlag()) + ",";
                                                String cgpa = newinfo.getPasscgpa() + " / " + newinfo.getPasscgpaout();
                                            %>
                                            <tr id='<%= "EduRow" + newinfo.getFlag()%>'>
                                                <input type = 'hidden' name='<%= "htype" + newinfo.getFlag()%>' id='<%= "htype" + newinfo.getFlag()%>' value='1'/>     
                                                <td><input type='text' class='form_control' name='<%= "lawschool" + newinfo.getFlag()%>' value='<%=newinfo.getLawschool()%>' id='lawschool<%=newinfo.getFlag()%>' readonly /><input  type='hidden' name='qualcount' id='qualcount' value='<%=total%>'/>
                                                </td>
                                                <td><input type='text' class='form_control' name='<%= "recognised" + newinfo.getFlag()%>' value='<%=newinfo.getRecognised()%>' id='recognised<%=newinfo.getFlag()%>' readonly/>
                                                </td>
                                                <td class='t_center'>
                                                    <input type='text' class='form_control' name='<%= "passpercent" + newinfo.getFlag()%>' value='<%=(newinfo.getPasspercent())%>' id='passpercent<%=newinfo.getFlag()%>' readonly/></td>
                                                <td class='t_center'>
                                                    <input type='hidden' class='form_control' name='passcgpa<%=newinfo.getFlag()%>' value='<%=(newinfo.getPasscgpa())%>' id='passcgpa<%=newinfo.getFlag()%>' readonly/>
                                                    <input type='hidden' class='form_control' name='passcgpaout<%=newinfo.getFlag()%>' value='<%=(newinfo.getPasscgpaout())%>' id='passcgpaout<%=newinfo.getFlag()%>' readonly/>
                                                    <input type='text' style='width:50px;height:27px;' id='cgpa<%=newinfo.getFlag()%>' value='<%=cgpa%>' readonly/>
                                                </td>
                                                <td class='t_center'>
                                                    <a href='#' data-toggle='modal' data-target='#addQualification' onclick="javascript: openNewEduRecord('<%="EduRow" + newinfo.getFlag()%>', '<%=newinfo.getFlag()%>');" class='edit'><i class='fa fa-edit fa-lg' aria-hidden='true'></i></a>
                                                    <a href="javascript: deleteEduRow('<%="EduRow" + newinfo.getFlag()%>');" class='cl_icon'><i class='fa fa-close fa-lg' aria-hidden='true'></i></a>
                                                </td>
                                            </tr>
                                            <%
                                        }
                                    }
                                    outputEduList = eduList.substring(0, eduList.length() - 1);
                                }
                            %>
                        </tbody>
                        <input type = 'hidden' name='eduRowList' id='eduRowList' value='<%=outputEduList%>'/> 
                    </table>
                </div>
            </div>
        </div>
        <!-- Publications/Research Papers/Dissertation -->
        <div class="f_width bottom_space">
            <div class="c-m-6" style="padding-left: 0px;margin-top: 8px;">
                <b><label for="certification">Publications /Research Papers /Participation in Moot Courts (if any)</label></b>
            </div>
            <div>
                <html:textarea property="certification" styleId="certification" cols="115" rows="5" style="width: 100%;" onkeydown="limitText(this.form.certification,this.form.countdown,500);" onkeyup="limitText(this.form.certification,this.form.countdown,500);"></html:textarea>
                <font size="1">(Maximum characters: 500)<br>
                    <span>You have <input readonly type="text" name="countdown" size="3" value="500" style="display:inline-block"> characters left.</span>
                </font>
            </div>                           
        </div>
        <!-- Prior Internships -->
        <div class="f_width bottom_space">
            <div class="c-m-3" style="padding-left: 0px;margin-top: 8px;">
                <b><label for="extraactivity">Details of Prior Internship (if any)</label></b>
            </div>
            <div>
                <html:textarea property="extraactivity" styleId="extraactivity" cols="115" rows="5" style="width: 100%;" onkeydown="limitText1(this.form.extraactivity,this.form.countdown1,500);" onkeyup="limitText1(this.form.extraactivity,this.form.countdown1,500);"></html:textarea>
                <font size="1">(Maximum characters: 500)<br>
                    <span>You have <input readonly type="text" name="countdown1" size="3" value="500" style="display:inline-block"> characters left.</span>
                </font>
            </div>                            
        </div>
        <input type="hidden" id="allPrefs" name="allPrefs"/>
        <!--PREFERENCE CITY -->
        <div class="f_width bottom_space" style="margin-top: 25px;">
        <div class="full_name fl_left null line_height">
                <b><label for="citypreference">Centers Preferred for Internship</label></b>
            </div>
        <div class="c-m-3 fl_left" style="width: 70%; display: flex; flex-wrap:nowrap; gap: 20px;">
            <select id="pref1" name="pref1" class="form_control" onchange="preventDuplicates()" style="width: 50%; display: flex; flex-wrap:nowrap; gap: 5px;"></select>
            <select id="pref2" name="pref2" class="form_control" onchange="preventDuplicates()" style="width: 50%; display: flex; flex-wrap:nowrap; gap: 5px;"></select>
            <select id="pref3" name="pref3" class="form_control" onchange="preventDuplicates()" style="width: 50%;"></select>
            <select id="pref4" name="pref4" class="form_control" onchange="preventDuplicates()" style="width: 50%;"></select>
            <select id="pref5" name="pref5" class="form_control" onchange="preventDuplicates()" style="width: 50%;"></select>
        </div>
        </div>
        <div class="f_width bottom_space" style="margin-top: 25px;">
        <div class="full_name fl_left null line_height">
            <b><label for="internMonth">Month of Internship</label> <span class="mandatory">*</span></b>
        </div>
        <div class="c-m-3 fl_left">
        <html:text property='internMonth' styleId="internMonth" readonly="true" styleClass="form_control"/>
        </div>
        <script type="text/javascript">
            document.getElementById("internMonth").setAttribute("placeholder","Internship Month");
        </script>
        </div>
        </div>
    <div class='f_width bottom_space' style="margin-top: 20px;">
        <input type="checkbox" name="terms" id="terms" class="md-check" />
        <label for="terms">
            <span class="mandatory">*</span>
            <span class="check"></span>
            <span class="box"></span>
            I declare that the information furnished above is true and correct to the best of my knowledge. I certify, that the application is accompanied by a cover letter in the specified format, and I understand that if at any stage, it is found that any information given in this application is false or incorrect or that I do not satisfy the eligibility criteria provided by SEBI, my application/ internship is liable to be cancelled/ terminated and information in this respect may be communicated by SEBI to my educational institution.
        </label>
    </div>
<!--    <div class='f_width bottom_space'>
        <input type="checkbox" name="terms1" id="terms1" class="md-check" />
        <label for="terms1">
            <span class="mandatory">*</span>
            <span class="check"></span>
            <span class="box"></span>
            I have read and understood the stipulations given in the advertisement and hereby undertake to abide by them.
        </label>
    </div>-->
    
    <div class="full bottom_space submit_reset main_submit" id="suDiv">
        <a href="javascript:submitCform();" class="submit submit_reset">Submit</a>
        <a href="javascript:resetCform();" class="reset submit_reset">Reset</a> 
    </div> 
     <%
              
}
else{
                %>    
                <div class="panel panel-danger">
                    <div style="color: red; font-weight: bold; font-size: 16px; text-align: center;">
                        The application window for internship (legal) shall be open from the 1st to the 7th of every month. Kindly note that only applications seeking internship during the immediate forthcoming month shall be considered.  (For example; applicants seeking internship in the month August are advised to apply in the month of July).<br><br>
                        Applicants may note that upon opening of the application window, the details mentioned in the application form <a href="https://www.sebi.gov.in/sebi_data/Application_Form.pdf" download="click here to view the application form" class="txt-color" target="_blank">(click here to view the application form)</a> along with the cover letter in the specified format <a href="https://www.sebi.gov.in/sebi_data/Cover_Letter_for_legal_internship.pdf" download="Format of the cover letter" class="txt-color" target="_blank">(click here to view the format of the cover letter)</a> shall have to be submitted in order to make an application for internship. Applicants may refer to the guidelines for the internship <a href="https://www.sebi.gov.in/sebi_data/GUIDELINES_FOR_LEGAL_INTERNSHIP.pdf" download="GUIDELINES FOR INTERNSHIP IN THE LEGAL DEPARTMENT AT SEBI" class="txt-color" target="_blank">(click here to view the guidelines)</a> before submitting their applications.<br><br>
                        Applicants may further note that only the applications received through the application window shall be considered as valid applications for internship.  Applications submitted through any other mode shall not be processed.  The selected applicants shall be intimated through email at the email address provided in the application forms. No other communication or clarifications in respect of the status of the application shall be entertained.<br><br>
                        In case an applicant faces any technical issue while submitting the online application form, he/she may send a mail to legalinternship@sebi.gov.in .
                    </div>
                </div>
                <%
                }
                %> 
    <div class="sign_button">
        <div class="main_full">

        </div>
        <%
    }
%>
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
                <!-- Law School/University -->
                <div class="f_width bottom_space" id="lawschooldiv">
                    <div class="fl_left null line_height" style="width: 25%;">
                        <b><label for="lawschool">Law School / College / University</label> : <span class="mandatory">*</span></b>
                    </div>
                    <div class="c-m-9 fl_left">
                        <input type="text" name="lawschool_modal" maxlength="200" value="" class="form_control" id="lawschool_modal">
                        <script type="text/javascript">
                            document.getElementById('lawschool_modal').setAttribute('placeholder', 'Enter Law School /College / University Name');
                        </script>
                    </div>                           
                </div>
                <!-- Whether recognised -->
                <div class="f_width bottom_space" id="recogniseddiv">
                    <div class="fl_left null line_height" style="width: 25%;">
                        <b><label for="recognised">Whether recognised by the Bar Council of India </label> : <span class="mandatory">*</span></b>
                    </div>
                    <div class="c-m-9 fl_left">
                        <select name="recognised_modal" class="sel_option" id="recognised_modal">
                            <option value="">--Select --</option>
                            <option value="Yes">Yes</option>
                            <option value="No">No</option>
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
                            document.getElementById('passpercent_modal').setAttribute('placeholder', 'Enter Percentage Marks');
                        </script>
                    </div>                           
                </div>
                
                
                <br>
                <br>
                <div class="submit_reset main_submit" style="margin-top: 20px;">
                    <a href="javascript: addEduRow();" class="submit submit_reset" id="addBtnId1">Add</a>
                    <a class="submit submit_reset"  href="javascript: closeEducationRecord();">Close</a>
                </div>
            </div>
        </div>
    </div>
</div>   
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
<script type='text/javascript' src="<%=websitePath%>js/date_picker1.js"></script>
<!--<script type="text/javascript" src="../js/LegalInternship.js"></script>-->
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
</script>
<script type="text/javascript" >
    $("form").attr('autocomplete', 'off');
</script>
</html:form>
</body>
<%
} catch (Exception e) {
    e.printStackTrace();
}
%>
</html>