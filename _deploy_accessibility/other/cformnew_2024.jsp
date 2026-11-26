<%@page contentType="text/html"%>
<%@page language="java" %>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="java.util.ArrayList" %>
<%@page import="com.web.sebiweb.other.OtherInfo" %>
<jsp:useBean id="home" class="com.web.sebiweb.home.Home" scope="page"/>
<!DOCTYPE html>
<html lang="en">
<%
try
{
    String message = "";
    if (request.getAttribute("MESSAGE") != null)
    {
        message = (String)request.getAttribute("MESSAGE");
        request.removeAttribute("MESSAGE");
    }
    String websitePath = home.getMainPath("website_path");
    ArrayList list = new ArrayList();
    if(session.getAttribute("DNEWHEARINGLISTED") != null)
    {
        list = (ArrayList) session.getAttribute("DNEWHEARINGLISTED");
    }
    int total = list.size();
    //int check1 = home.getDiffTwoDate("2024-06-11 16:47:01", home.currDate1(), "yyyy-MM-dd HH:mm:ss");
    int check1 = home.getDiffTwoDate("2026-06-26 00:00:01", home.currDate1(), "yyyy-MM-dd HH:mm:ss");
    int check = home.getDiffTwoDate(home.currDate1(), "2026-07-25 23:59:59", "yyyy-MM-dd HH:mm:ss");
    //int check = home.getDiffTwoDate(home.currDate1(), "2024-06-11 15:29:59", "yyyy-MM-dd HH:mm:ss");
%>
<head>
    <%@page pageEncoding="UTF-8" %>
    <meta name="lang" content="en" />
    <title>SEBI | Application for the Post of Executive Director (On Contract / On Deputation basis)</title>
    <meta name="title" content = "SEBI | Application for the Post of Executive Director (On Contract / On Deputation Basis)" />
    <meta name="description" content = "Securities and Exchange Board of India is made for protect the interests of investors in securities and to promote the development of, and to regulate the securities market and for matters connected therewith or incidental thereto" />
    <meta name="keywords" content = "Securities and Exchange Board of India, SEBI" />
    <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <link rel="shortcut icon" href="<%=websitePath%>images/icons/sebi-icon.png" type="text/css" media="all">
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
    <link rel="stylesheet" href="<%=websitePath%>fonts/fonts.css" type="text/css">
    <link rel="stylesheet" href="<%=websitePath%>css/date_picker2.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/reset.css" type="text/css" media="all">
    <link rel="stylesheet" href="<%=websitePath%>css/style.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/modal.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/webslidemenu.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/responsive.css" type="text/css" media="all" />    
    <!--[if IE 7]><link rel="stylesheet" href="<%=websitePath%>css/ie7.css" type="text/css" media="all" /><![endif]-->
    <!-- Javascript	================================================== -->
    <!--[if lt IE 9]>
    <script src="<%=websitePath%>js/html5.js"></script>
    <script src="<%=websitePath%>js/css3-mediaqueries.js"></script>
    <link rel="stylesheet" href="<%=websitePath%>css/ie.css" type="text/css" media="all" />
    <![endif]-->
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
        .sel_option{
            color: #2c2c2c;
        }
    </style>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
<body id="mainContainer">
<html:form action="/other/OtherAction.do" onsubmit="return false;" styleClass="form-horizontal" enctype="multipart/form-data">
<html:hidden property="cformId"/>
<html:hidden property="doSaveCareerEd2022"/>
<html:hidden property="doSaveCareerEd2024"/>
<html:hidden property="doSaveCareerEd2025"/>
<html:hidden property="currdate"/>
<html:hidden property="curryear"/>
<html:hidden property="hiddenFlag" />
<input type="hidden" id='agehidden' value="0" />
<%@include file ="../header.jsp"%>
    <!--header-->
    <div class="wrapper clearfix" id="main-content" role="main">
        <div class="two-forth">
            <nav class="cfc-main-header" aria-label="Breadcrumb">
                <ol class="cfc-breadcrumb">
                    <li><a href="<%=websitePath%>index.html" class="breadcrum-hover">Home</a></li>
                    <li>&raquo;</li>
                    <li><a href="<%=websitePath%>about-sebi.html" class="breadcrum-hover">About SEBI</a></li>
                    <li>&raquo;</li>
                    <li><a href="<%=websitePath%>alldepartment.html" class="breadcrum-hover">Functions Of Departments / Divisions</a></li>
                    <li>&raquo;</li>
                    <li><a href='<%=websitePath%>department/human-resources-department-37/overview.html' class='breadcrum-hover'>Human Resources Department (HRD)</a></li><li>&raquo;</li>
                    <li class="active_page">Careers</li>                       
                </ol>
            </nav>
                <div id="member-wrapper" class="clearfix">
                    <section class="inner-box clearfix">                           
                        <h1>Application for the Post of Executive Director - 1(one) post (On Contract / On Deputation basis)
                        </h1><br/>
                        <div class="social-share-btn">
                            <script type="text/javascript" src="<%=websitePath%>js/sharenew.js"></script>
                        </div>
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
                            <span class="comments-form-note" style="margin: 0px; margin-top: 10px; margin-bottom: 5px;">Fields mark with <span class="mandatory">*</span> are mandatory.</span>
                            <span class="comments-form-note" style="margin: 0px; margin-top: 5px; margin-bottom: 10px;">Please avoid using special characters / bullet points in fields. Abide by character limit of fields<br> <span>
                            <span class="comments-form-note" style="margin: 0px; margin-top: 5px; margin-bottom: 10px;">Please note that the e-form shall not accept any type of special characters such as ( ) { } [ ] ~ ! @ # $ % ^ & * etc.<br> <span>
                            <br>
                            <div class="f_width bottom_space">
                                <div class="full_name fl_left null line_height">
                                    <b><label for="firstname">Name in full(all Capital)</label> <span class="mandatory">*</span> </b>
                                    <span class="fl_right"><b>:</b></span>
                                </div>
                                <div class="c-m-3 fl_left">									
                                    <html:text property='firstname' styleId="firstname" styleClass="form_control" maxlength="100"/>
                                    <script type="text/javascript">
                                        document.getElementById('firstname').setAttribute('placeholder', 'First *');
                                    </script>   
                                </div>
                                <div class="c-m-3 fl_left"><html:text property='middlename' styleId="middlename" styleClass="form_control" maxlength="100"/></div>
                                <script type="text/javascript">
                                    document.getElementById('middlename').setAttribute('placeholder', 'Middle');
                                </script> 
                                <div class="c-m-3 fl_left"><html:text property='surname' styleId="surname" styleClass="form_control" maxlength="100"/></div>
                                <script type="text/javascript">
                                    document.getElementById('surname').setAttribute('placeholder', 'Surname *');
                                </script> 
                            </div>
                            <div class="f_width bottom_space">
                                <div class="full_name fl_left null line_height">
                                    <b><label for="firstnamef">Father's Name</label> <span class="mandatory">*</span></b>
                                    <span class="fl_right"><b>:</b></span>
                                </div>
                                <div class="c-m-3 fl_left"><html:text property='firstnamef' styleId="firstnamef" styleClass="form_control" maxlength='100' /></div>
                                <script type="text/javascript">
                                    document.getElementById('firstnamef').setAttribute('placeholder', 'First *');
                                </script>   
                                <div class="c-m-3 fl_left"><html:text property='middlenamef' styleId="middlenamef" styleClass="form_control" maxlength='100' /></div>    
                                <script type="text/javascript">
                                    document.getElementById('middlenamef').setAttribute('placeholder', 'Middle');
                                </script> 
                                <div class="c-m-3 fl_left"><html:text property='surnamef' styleId="surnamef" styleClass="form_control" maxlength='100'/></div>
                                <script type="text/javascript">
                                    document.getElementById('surnamef').setAttribute('placeholder', 'Surname *');
                                </script> 
                            </div>			
                            <div class="f_width bottom_space">
                                <div class="full_name fl_left null line_height">
                                    <b>Sex <span class="mandatory">*</span> </b>
                                    <span class="fl_right"><b>:</b></span>
                                </div>
                                <div class="c-m-3 fl_left">
                                    <label for=""><span class="fl_left">Male</span> <span class="fl_left radio_top" style="margin: 0px;"><input type="radio" name="gender" value="Male" checked/></span></label>
                                    <label for=""><span class="fl_left" style="margin-left: 10px;">Female</span> <span class="fl_left radio_top" style="margin: 0px;"><input type="radio" name="gender" value="Female"/></span></label>
                                </div>
                                <div class="c-m-3 fl_left">
                                    <b><label for="category">Category</label> <span class="mandatory">*</span> </b>
                                    <span class="fl_right"><b>:</b></span>
                                </div>
                                <div class="c-m-3 fl_left">
                                    <html:select property='category' styleId="category" styleClass="sel_option">
                                        <html:option value="">--Select Category--</html:option>
                                        <html:option value="Unreserved">Unreserved</html:option>
                                        <html:option value="OBC">OBC</html:option>
                                        <html:option value="SC">SC</html:option>
                                        <html:option value="ST">ST</html:option>
                                        <html:option value="PwBD">PwBD</html:option>
                                    </html:select>
                                </div>
                            </div>			
                            <div class="f_width bottom_space">
                                <div class="full_name fl_left null line_height">
                                    <b><label for="dayform">Date of Birth</label> <span class="mandatory">*</span> </b>
                                    <span class="fl_right"><b>:</b></span>
                                </div>
                                <div class="c-m-3 fl_left">
                                    <span class="lable_text date_width">
                                        <html:select property="dayform" styleId="dayform" styleClass="select_control dd" onchange="javascript: getAge();">
                                            <html:option value="">DD</html:option>
                                            <html:option value="01">01</html:option>
                                            <html:option value="02">02</html:option>
                                            <html:option value="03">03</html:option>
                                            <html:option value="04">04</html:option>
                                            <html:option value="05">05</html:option>
                                            <html:option value="06">06</html:option>
                                            <html:option value="07">07</html:option>
                                            <html:option value="08">08</html:option>
                                            <html:option value="09">09</html:option>
                                            <html:option value="10">10</html:option>
                                            <html:option value="11">11</html:option>
                                            <html:option value="12">12</html:option>
                                            <html:option value="13">13</html:option>
                                            <html:option value="14">14</html:option>
                                            <html:option value="15">15</html:option>
                                            <html:option value="16">16</html:option>
                                            <html:option value="17">17</html:option>
                                            <html:option value="18">18</html:option>
                                            <html:option value="19">19</html:option>
                                            <html:option value="20">20</html:option>
                                            <html:option value="21">21</html:option>
                                            <html:option value="22">22</html:option>
                                            <html:option value="23">23</html:option>
                                            <html:option value="24">24</html:option>
                                            <html:option value="25">25</html:option>
                                            <html:option value="26">26</html:option>
                                            <html:option value="27">27</html:option>
                                            <html:option value="28">28</html:option>
                                            <html:option value="29">29</html:option>
                                            <html:option value="30">30</html:option>
                                            <html:option value="31">31</html:option>
                                        </html:select>
                                        <html:select property="monthform" styleClass="select_control mm" onchange="javascript: getAge();">
                                            <html:option value="">MM</html:option>
                                            <html:option value="01">Jan</html:option>
                                            <html:option value="02">Feb</html:option>
                                            <html:option value="03">Mar</html:option>
                                            <html:option value="04">Apr</html:option>
                                            <html:option value="05">May</html:option>
                                            <html:option value="06">Jun</html:option>
                                            <html:option value="07">Jul</html:option>
                                            <html:option value="08">Aug</html:option>
                                            <html:option value="09">Sep</html:option>
                                            <html:option value="10">Oct</html:option>
                                            <html:option value="11">Nov</html:option>
                                            <html:option value="12">Dec</html:option>
                                        </html:select>
                                        <html:select property="yearform" styleClass="select_control yyyy" onchange="javascript: getAge();">
                                        <html:option value="">YYYY</html:option>
                                        <html:option value="1969">1969</html:option>
                                        <html:option value="1970">1970</html:option>
                                        <html:option value="1971">1971</html:option>
                                        <html:option value="1972">1972</html:option>
                                        <html:option value="1973">1973</html:option>
                                        <html:option value="1974">1974</html:option>
                                        <html:option value="1975">1975</html:option>
                                        <html:option value="1976">1976</html:option>
                                        <html:option value="1977">1977</html:option>
                                        <html:option value="1978">1978</html:option>
                                        <html:option value="1979">1979</html:option>
                                        <html:option value="1980">1980</html:option>
                                        <html:option value="1981">1981</html:option>
                                        <html:option value="1982">1982</html:option>
                                        <html:option value="1983">1983</html:option>
                                        <html:option value="1984">1984</html:option>
                                        <html:option value="1985">1985</html:option>
                                        <html:option value="1986">1986</html:option>
                                        </html:select>                                   	
                                    </span>
                                    <span id="agespan" class="fl_left" style="font-style: italic; color: #154063;display:none;"></span>
                            </div>
                            <div class="c-m-3 fl_left">
                                <b><label for="myFile">Upload Photo (.jpg, .jpeg, .png, .gif) <br>Not more than 2MB</label>  </b>
                                <span class="fl_right"><b>:</b></span>
                            </div>
                            <div class="c-m-3 fl_left">
                                <html:file property="photo" styleId="myFile" size="50" />
                            </div>
                        </div>							
                        <div class="f_width bottom_space">
                            <div class="full_name fl_left null line_height">
                                <b><label for="totalexp">Total Exp. (in Months)</label> <span class="mandatory">*</span></b>
                            </div>
                            <div class="c-m-3 fl_left">
                                <html:text property="totalexp" styleClass="form_control" maxlength="3" styleId="totalexp" onchange="javascript: setYMLabel();" onfocus="disablePaste('totalexp')" onkeypress="return allowPositiveNumber1(event);" onmousedown="DisableRightClick(event)" onkeydown="DisableRightClick(event)" readonly="true" style="background-color: #ccc;"/>
                            </div>
                            <div class="c-m-3 fl_left"><span class="fl_left" id="totalspan" style='font-style: italic; color: #154063;'></span></div>                            
                        </div>
                        <div class="f_width bottom_space">
                            <div class="full_name fl_left null line_height">
                                &nbsp;
                            </div>
                            <div class="c-m-6 fl_left">
                                <span class="fl_left" style='font-style: italic; color: #154063;'>System will calculate if you add rows in Detailed work experience below.</span>
                            </div>
                        </div>
                        <div class="f_width bottom_space">
                            <div class="full_name fl_left null line_height">
                                <b>Mode of Appointment <span class="mandatory">*</span></b>
                            </div>
                            <div class="c-m-4 fl_left">
                                <label><html:radio property="mode" value="1"/> On Deputation</label>
                                <label><html:radio property="mode" value="2"/> On Contract</label>
                            </div>
                            <div class="c-m-3 fl_left"><span class="fl_left" id="totalspan" style='font-style: italic; color: #154063;'></span></div>
                        </div>
<!--                        <div class="f_width bottom_space">
                            <div class="full_name fl_left null line_height">
                                <b>Post of Executive Director <span class="mandatory">*</span></b>
                            </div>
                            <div class="c-m-3 fl_left">
                                <label><html:radio property="postval" value="General"/> General</label>
                            </div>
                            <div class="c-m-3 fl_left"><span class="fl_left" id="totalspan" style='font-style: italic; color: #154063;'></span></div>
                        </div>-->
                        <div class="f_width bottom_space2">
                            <div class="table-scrollable table_area">									
                                <table class="table table-striped table-bordered table-hover" id="rowTable">
                                    <thead>
                                        <tr>
                                            <th colspan="8">
                                                <div style="float:left;">Details of Work Experience as on 30/06/2026 (Latest one first): <span class="mandatory">*</span></div>
                                                <div><a href='#' onclick="javascript: openNewRecord('1', '-1'); javascript: getFlag('1');" data-toggle='modal' data-target='#hearingnotice1' class="add_more">+ Add Rows</a></div>
                                            </th>
                                        </tr>
                                        <tr>
                                            <th width="22%" rowspan="2">Employer Name & Address</th>
                                            <th width="12%" rowspan="2">Designation</th>
                                            <th width="18%" rowspan="2">Job Profile</th>
                                            <th width="24%" colspan="2" class="t_center">Period</th>
                                            <th width="15%" colspan="2" class="t_center">Duration</th>
                                            <th width="8%" rowspan="2" class="t_center">Action</th>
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
                                        if(total > 0)
                                        {
                                            int flag = 1;
                                            for (int n = 0; n < total; n++)
                                            {                   
                                                OtherInfo newinfo = (OtherInfo) list.get(n);
                                                if(newinfo != null && newinfo.getFlag() == flag)
                                                {       
%>
                                                    <tr>
                                                        <input type = 'hidden' name = 'htype1' value = '1'/>   
                                                        <td><input type='text' class='form_control' name='employeername' value='<%=newinfo.getName()%>' id='employeername<%=(flag+n+flag)%>' readonly="true"/></td>
                                                        <td><input type='text' class='form_control' name='designation' value='<%=newinfo.getDesignation()%>' id='designation<%=(flag+n+flag)%>' readonly="true"/></td>
                                                        <td><input type='text' class='form_control' name='profile' value='<%=newinfo.getProfile()%>' id='profile<%=(flag+n+flag)%>' readonly="true"/></td>
                                                        <td class='t_center'>
                                                            <div class='input-group date'>
                                                                <input type='text' id='fromdate<%=flag+n+flag%>' name='fromdate' readonly="true" value='<%=(newinfo.getFromdate() != null ? newinfo.getFromdate() : "")%>' placeholder='DD-MM-YYYY' class='form-control input_date input-group-addon form_control' />
                                                            </div>
                                                        </td>
                                                        <td class='t_center'>
                                                            <div class='input-group date'>
                                                                <input type='text' id='todate<%=flag+n+flag%>' name='todate' readonly="true" value='<%=(newinfo.getTodate() != null ? newinfo.getTodate() : "")%>' placeholder='DD-MM-YYYY' class='form-control input_date input-group-addon form_control' />
                                                            </div>
                                                        </td>
                                                        <td class='t_center'><input type='text' class='form_control' name='yearemp'  id='yearemp<%=flag+n+flag%>' value="<%=(newinfo.getYear())%>" readonly="true" /></td>
                                                        <td class='t_center'><input type='text' class='form_control' name='monthemp' id='monthemp<%=flag+n+flag%>' value="<%=(newinfo.getMonth())%>" readonly="true" /></td>
                                                        <td class='t_center'>
                                                            <a href='#' data-toggle='modal' data-target='#hearingnotice1' onclick="javascript: openNewRecord('<%=flag%>', '<%=n%>');" class='edit' title='Edit'><i class='fa fa-edit fa-lg' aria-hidden='true'></i></a>
                                                            <a href="javascript: deleteHearingRecordd('<%=n%>', '<%=flag%>');" class='cl_icon' title='Delete'><i class='fa fa-close fa-lg' aria-hidden='true'></i></a>
                                                        </td>
                                                        </tr>
<%
                                                }
                                            }
                                        }
%>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                        <div class="f_width bottom_space2">
                        <div class="table-scrollable table_area">
                            <table class="table table-striped table-bordered table-hover">
                                <thead>
                                    <tr>
                                        <th colspan="7">
                                            Academic Qualifications as on 30/06/2026:
                                        </th>
                                    </tr>	
                                    <tr>
                                        <th width="15%">Qualification</th>
                                        <th width="18%">Examination</th>
                                        <th width="17%">Main Subjects</th>
                                        <th width="12%">Year of passing</th>
                                        <th width="13%">University / Institute</th>
                                        <th width="13%">Overall (%) of marks</th>
                                        <th width="12%">Class/ Division</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>Graduation <span class="mandatory">*</span></td>
                                        <td><html:text property="field1_1" maxlength="200" styleClass="form_control" /></td>
                                        <td><html:text property="field1_2" maxlength="200" styleClass="form_control" /></td>
                                        <td><html:text property="field1_3" maxlength="4" styleClass="form_control" styleId="field1_3" onfocus="disablePaste('field1_3')" onkeypress="return allowPositiveNumber1(event);" onmousedown="DisableRightClick(event)" onkeydown="DisableRightClick(event)" /></td>
                                        <td><html:text property="field1_4" maxlength="200" styleClass="form_control" /></td>
                                        <td><html:text property="field1_5" maxlength="5" styleClass="form_control" styleId="field1_5" onfocus="disablePaste('field1_5')" onkeypress="return allowPositiveNumber(event);" onmousedown="DisableRightClick(event)" onkeydown="DisableRightClick(event)" /></td>
                                        <td><html:text property="field1_6" maxlength="200" styleClass="form_control" /></td>
                                    </tr>
                                    <tr>
                                        <td>Post-Graduation <span class="mandatory">*</span></td>
                                        <td><html:text property="field2_1" maxlength="200" styleClass="form_control" /></td>
                                        <td><html:text property="field2_2" maxlength="200" styleClass="form_control" /></td>
                                        <td><html:text property="field2_3" maxlength="4" styleClass="form_control" styleId="field2_3" onfocus="disablePaste('field2_3')" onkeypress="return allowPositiveNumber1(event);" onmousedown="DisableRightClick(event)" onkeydown="DisableRightClick(event)" /></td>
                                        <td><html:text property="field2_4" maxlength="200" styleClass="form_control" /></td>
                                        <td><html:text property="field2_5" maxlength="5" styleClass="form_control" styleId="field2_5" onfocus="disablePaste('field2_5')" onkeypress="return allowPositiveNumber(event);" onmousedown="DisableRightClick(event)" onkeydown="DisableRightClick(event)" /></td>
                                        <td><html:text property="field2_6" maxlength="200" styleClass="form_control" /></td>
                                    </tr>
                                    <tr>
                                        <td>Any Other (1)</td>
                                        <td><html:text property="field3_1" maxlength="200" styleClass="form_control" /></td>
                                        <td><html:text property="field3_2" maxlength="200" styleClass="form_control" /></td>
                                        <td><html:text property="field3_3" maxlength="4" styleClass="form_control" styleId="field3_3" onfocus="disablePaste('field3_3')" onkeypress="return allowPositiveNumber1(event);" onmousedown="DisableRightClick(event)" onkeydown="DisableRightClick(event)" /></td>
                                        <td><html:text property="field3_4" maxlength="200" styleClass="form_control" /></td>
                                        <td><html:text property="field3_5" maxlength="5" styleClass="form_control" styleId="field3_5" onfocus="disablePaste('field3_5')" onkeypress="return allowPositiveNumber(event);" onmousedown="DisableRightClick(event)" onkeydown="DisableRightClick(event)" /></td>
                                        <td><html:text property="field3_6" maxlength="200" styleClass="form_control" /></td>
                                    </tr>
                                    <tr>
                                        <td>Any Other (2)</td>
                                        <td><html:text property="field4_1" maxlength="200" styleClass="form_control" /></td>
                                        <td><html:text property="field4_2" maxlength="200" styleClass="form_control" /></td>
                                        <td><html:text property="field4_3" maxlength="4" styleClass="form_control" styleId="field4_3" onfocus="disablePaste('field4_3')" onkeypress="return allowPositiveNumber1(event);" onmousedown="DisableRightClick(event)" onkeydown="DisableRightClick(event)" /></td>
                                        <td><html:text property="field4_4" maxlength="200" styleClass="form_control" /></td>
                                        <td><html:text property="field4_5" maxlength="5" styleClass="form_control" styleId="field4_5" onfocus="disablePaste('field4_5')" onkeypress="return allowPositiveNumber(event);" onmousedown="DisableRightClick(event)" onkeydown="DisableRightClick(event)" /></td>
                                        <td><html:text property="field4_6" maxlength="200" styleClass="form_control" /></td>
                                    </tr>
                                    <tr>
                                        <td>Any Other (3)</td>
                                        <td><html:text property="field5_1" maxlength="200" styleClass="form_control" /></td>
                                        <td><html:text property="field5_2" maxlength="200" styleClass="form_control" /></td>
                                        <td><html:text property="field5_3" maxlength="4" styleClass="form_control" styleId="field5_3" onfocus="disablePaste('field5_3')" onkeypress="return allowPositiveNumber1(event);" onmousedown="DisableRightClick(event)" onkeydown="DisableRightClick(event)" /></td>
                                        <td><html:text property="field5_4" maxlength="200" styleClass="form_control" /></td>
                                        <td><html:text property="field5_5" maxlength="5" styleClass="form_control" styleId="field5_5" onfocus="disablePaste('field5_5')" onkeypress="return allowPositiveNumber(event);" onmousedown="DisableRightClick(event)" onkeydown="DisableRightClick(event)" /></td>
                                        <td><html:text property="field5_6" maxlength="200" styleClass="form_control" /></td>
                                    </tr>
                                    <tr>
                                        <td>Any Other (4)</td>
                                        <td><html:text property="field6_1" maxlength="200" styleClass="form_control" /></td>
                                        <td><html:text property="field6_2" maxlength="200" styleClass="form_control" /></td>
                                        <td><html:text property="field6_3" maxlength="4" styleClass="form_control" styleId="field6_3" onfocus="disablePaste('field6_3')" onkeypress="return allowPositiveNumber1(event);" onmousedown="DisableRightClick(event)" onkeydown="DisableRightClick(event)" /></td>
                                        <td><html:text property="field6_4" maxlength="200" styleClass="form_control" /></td>
                                        <td><html:text property="field6_5" maxlength="5" styleClass="form_control" styleId="field6_5" onfocus="disablePaste('field6_5')" onkeypress="return allowPositiveNumber(event);" onmousedown="DisableRightClick(event)" onkeydown="DisableRightClick(event)" /></td>
                                        <td><html:text property="field6_6" maxlength="200" styleClass="form_control" /></td>
                                    </tr>
                                    <tr>
                                        <td>Any Other (5)</td>
                                        <td><html:text property="field7_1" maxlength="200" styleClass="form_control" /></td>
                                        <td><html:text property="field7_2" maxlength="200" styleClass="form_control" /></td>
                                        <td><html:text property="field7_3" maxlength="4" styleClass="form_control" styleId="field7_3" onfocus="disablePaste('field7_3')" onkeypress="return allowPositiveNumber1(event);" onmousedown="DisableRightClick(event)" onkeydown="DisableRightClick(event)" /></td>
                                        <td><html:text property="field7_4" maxlength="200" styleClass="form_control" /></td>
                                        <td><html:text property="field7_5" maxlength="5" styleClass="form_control" styleId="field7_5" onfocus="disablePaste('field7_5')" onkeypress="return allowPositiveNumber(event);" onmousedown="DisableRightClick(event)" onkeydown="DisableRightClick(event)" /></td>
                                        <td><html:text property="field7_6" maxlength="200" styleClass="form_control" /></td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                        <div class="f_width top_space bottom_space">
                            <div class="c-m-8" style="padding-left: 0px;">
                                <b><label for="it_exp">You may like to highlight qualification in Information Technology (IT)</label></b>
                            </div>
                            <div>
                                <html:textarea property="it_exp" styleId="it_exp" cols="115" rows="5" style="width: 100%;" onkeydown="limitText(this.form.it_exp,this.form.countdown,1000);" onkeyup="limitText(this.form.it_exp,this.form.countdown,1000);"></html:textarea>
                                <font size="1">(Maximum characters: 1000)<br>
                                    <span>You have <input readonly type="text" name="countdown" size="3" value="1000" style="display:inline-block"> characters left.</span></font>
                                </div>                           
                            </div>
                        </div>
                    </div>
                    <div>
                    <div class="c-m-8" style="padding-left: 0px; font-size: 18px;">
                    <b><label for="it_exp">Postal Address</label></b>
                    </div>
                    </div>
                    <br>
                    <div class="f_width bottom_space">
                        <div class="full_name fl_left null line_height">
                            <b><label for="address">Address Line 1</label> <span class="mandatory">*</span></b>
                            <span class="fl_right"><b>:</b></span>
                        </div>
                        <div class="c-m-3 fl_left"><html:text property="address" styleId="address" styleClass="form_control" maxlength="500"/></div>
                        <div class="c-m-3 fl_left">
                            <b><label for="address1">Address Line 2</label> </b>
                            <span class="fl_right"><b>:</b></span>
                        </div>
                        <div class="c-m-3 fl_left"><html:text property="address1" styleId="address1" styleClass="form_control" maxlength="500"/></div>
                    </div>
                    <div class="f_width bottom_space">
                        <div class="full_name fl_left null line_height">
                            <b><label for="district">District</label> <span class="mandatory">*</span></b>
                            <span class="fl_right"><b>:</b></span>
                        </div>
                        <div class="c-m-3 fl_left"><html:text property="district" styleId="district" styleClass="form_control" maxlength="100" onkeypress="return allowAlphabets(event);"/></div>
                        <div class="c-m-3 fl_left">
                            <b><label for="state">State</label> <span class="mandatory">*</span></b>
                            <span class="fl_right"><b>:</b></span>
                        </div>
                        <div class="c-m-3 fl_left"><html:text property="state" styleId="state" styleClass="form_control" maxlength="100" /></div>
                    </div>
                    <div class="f_width bottom_space">
                        <div class="full_name fl_left null line_height">
                            <b><label for="pincode">Pincode</label> <span class="mandatory">*</span></b>
                            <span class="fl_right"><b>:</b></span>
                        </div>
                        <div class="c-m-3 fl_left"><html:text property="pincode" styleClass="form_control" maxlength="6" styleId="pincode" onfocus="disablePaste('pincode')" onkeypress="return allowPositiveNumber1(event);" onmousedown="DisableRightClick(event)" onkeydown="DisableRightClick(event)"/></div>
                        <div class="c-m-3 fl_left">
                            <b><label for="email">E Mail</label> <span class="mandatory">*</span> </b>
                            <span class="fl_right"><b>:</b></span>
                        </div>
                        <div class="c-m-3 fl_left"><html:text property="email" styleId="email" styleClass="form_control" maxlength="200" /></div>
                    </div>
                    <div class="f_width bottom_space">
                        <div class="full_name fl_left null line_height">
                            <b><label for="mobile">Mobile</label> <span class="mandatory">*</span></b>
                            <span class="fl_right"><b>:</b></span>
                        </div>
                        <div class="c-m-3 fl_left"><html:text property="mobile" styleClass="form_control" maxlength="10" styleId="mobile" /></div>
                        <div class="c-m-3 fl_left">
                            <b><label for="tel">Telephone with STD code</label></b>
                            <span class="fl_right"><b>:</b></span>
                        </div>
                        <div class="c-m-3 fl_left"><html:text property="tel" styleClass="form_control" maxlength="16" styleId="tel" /></div>
                    </div>
                    <div class='f_width bottom_space'>
                        <div class='two-column-1 sm-two-column-1 bottom_space2'>
                            <span class='kp-dropcap lable_font-1'><label for="txtInputreg">Please fill the captcha code without space</label></span>
                            <input type='text' name="txtCaptcha_reg" id='txtCaptcha_reg' readonly class='captcha_text contact-captcha' maxlength='20' onfocus="javascript: disableCopy('txtCaptcha_reg');" onmousedown='javascript: DisableRightClick(event)' onkeydown="DisableRightClick(event)"/>
                            <input type='button' id='btnrefresh' class='refreshcaptcha' onClick='DrawCaptchaReg();'/>
                            <div id='audio'></div><a href="javascript: speakcaptcha('txtCaptcha_reg');" title='Text to Speech' style='float: left;'><em class='fa fa-volume-up'></em></a>
                            <div class='cl'>
                                <input type='text' class='captcha_input' name='cap_reg' id='txtInputreg' maxlength='20' onfocus="javascript: disablePaste('txtInputreg');" onmousedown='javascript: DisableRightClick(event)' onkeydown="DisableRightClick(event)" autocomplete="off"/>
                            </div>
                        </div>
                    </div>
                    <div class='f_width bottom_space'>
                        <input type="checkbox" name="terms" id="terms" class="md-check" />
                        <label for="terms">
                            <span></span>
                            <span class="check"></span>
                            <span class="box"></span>
                            I declare that the information furnished above is true and correct to the best of my knowledge & belief.
                            I understand that if at any stage, if found that any information given in this application is false/ incorrect or that
                            I do not satisfy the eligibility criteria according to the Board, my candidature/ appointment is liable to be cancelled/ terminated.
                            I have read and understood the stipulations given in the advertisement and hereby undertake to abide by them.
                        </label>
                    </div>
                    <div class="full bottom_space submit_reset main_submit" id="suDiv">
                        <a href="javascript:submitCform();" class="submit submit_reset">Submit</a>
                        <a href="javascript:resetCform();" class="reset submit_reset">Reset</a>
                    </div>                   
                    <div class="main_full">
                        <div class="alert-success">
                            <strong>Note:</strong><br/>
                            a. Additional pages may be used to provide extra details when emailing copy of the application to SEBI-HRD.<br/>
                            b. Kindly do not use abbreviations/ acronyms in the on-line form.
                        </div>
                    </div>
<%
                    }
%>
                </section>
            </div>
        </div>
    </div>
</div>
<div class="modal fade" id="hearingnotice1" role="dialog">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal">&times;</button>
                <h4 class="modal-title">Details of Work Experience as on 30/06/2026:</h4>
            </div>
            <div class="modal-body">
                <table class="table table-striped table-bordered table-hover" id="rowTable">
                    <thead>
                        <tr>
                            <th width="20%" rowspan="2">Employer Name & Address</th>
                            <th width="15%" rowspan="2">Designation</th>
                            <th width="15%" rowspan="2">Job Profile</th>
                            <th width="33%" colspan="2" class="t_center">Period</th>
                            <th width="17%" colspan="2" class="t_center">Duration</th>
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
                            <td class="t_center"><input name='year_modal' id='year_modal' type="text" class="form_control" maxlength='8' readonly='true' /></td>
                            <td class="t_center"><input type="text" name="month_modal" id='month_modal' class="form_control" maxlength='2' /></td>
                        </tr>
                    </tbody>
                </table>
                
                <div class="submit_reset main_submit" style="margin-top: 20px;">
                    <a href="javascript: addHearingRecord();" class="submit submit_reset" id="addBtnId">Add</a>
                    <a class="submit submit_reset"  href="javascript: closeHearingRecord();">Close</a>
                </div>
            </div>
        </div>
    </div>
</div>                            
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
    <script type="text/javascript" src="../js/cform_2020.js"></script>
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
        if (typeof window.onload != 'function') {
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
    addLoadEvent(DrawCaptchaReg());
    addLoadEvent(getAge());
    addLoadEvent(function() {
    })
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