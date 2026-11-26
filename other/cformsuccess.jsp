<%@page contentType="text/html"%>
<%@page language="java" %>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="com.web.sebiweb.home.*" %>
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
%>
	<head>
		<%@page pageEncoding="UTF-8" %>
        <meta name="lang" content="en" />
		<title>SEBI | Application for the Post of Chief Economist (On Contractbasis)</title>
        <meta name="title" content = "SEBI | Application for the Post of Chief Economist (On Contractbasis)" />
        <meta name="description" content = "Securities and Exchange Board of India is made for protect the interests of investors in securities and to promote the development of, and to regulate the securities market and for matters connected therewith or incidental thereto" />
        <meta name="keywords" content = "Securities and Exchange Board of India, SEBI" />
        <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
		<link rel="shortcut icon" href="<%=websitePath%>images/icons/sebi-icon.png" type="text/css" media="all">
		<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
		<link rel="stylesheet" href="<%=websitePath%>fonts/fonts.css" type="text/css" media="all">
		<link rel="stylesheet" href="<%=websitePath%>css/reset.css" type="text/css" media="all">
		<link rel="stylesheet" href="<%=websitePath%>css/style.css" type="text/css" media="all">
		<link rel="stylesheet" href="<%=websitePath%>css/modal.css" type="text/css" media="all">
		<link rel="stylesheet" href="<%=websitePath%>css/webslidemenu.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePath%>css/prettyPhoto.css" type="text/css" media="screen" />
		<link rel="stylesheet" href="<%=websitePath%>css/flexslider.css" type="text/css" media="screen" />
		<link rel="stylesheet" href="<%=websitePath%>css/responsive.css" type="text/css" media="all">		
        <!--[if IE 7]><link rel="stylesheet" href="<%=websitePath%>css/ie7.css" type="text/css" media="all" /><![endif]-->
        <!-- Javascript	================================================== -->
        <!--[if lt IE 9]>
        <script src="<%=websitePath%>js/html5.js"></script>
        <script src="<%=websitePath%>js/css3-mediaqueries.js"></script>
        <link rel="stylesheet" href="<%=websitePath%>css/ie.css" type="text/css" media="all" />
        <![endif]-->
        <script src="<%=websitePath%>js/common.js" type="text/javascript"></script>
        <script src="<%=websitePath%>js/commonsite.js" type="text/javascript"></script>
        <script src="<%=websitePath%>js/careerform.js" type="text/javascript"></script>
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
		</style>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
<body id="mainContainer">
<html:form action="/other/OtherAction.do" onsubmit="return false;" styleClass="form-horizontal">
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
                    <h1>Application for the Post of Chief Economist (On Contractbasis)
                    </h1><br/>
                    <div class="social-share-btn">
                        <script type="text/javascript" src="<%=websitePath%>js/sharenew.js"></script>
                    </div>
                    <div class="panel panel-danger">
                        <div class="panel-heading">
                            <b>Thank you for submitting the form.</b>
                        </div>
                    </div>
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
                <h4 class="modal-title">Details of Work Experience as on 30/09/2017:</h4>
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
                                    <input type="text" name='fromdate_modal' id='fromdate_modal' placeholder="DD-MM-YYYY" class="form-control input_date input-group-addon form_control" maxlength='10' />
                                </div>
                            </td>
                            <td class="t_center">
                                <div class="input-group date">
                                    <input type="text" name='todate_modal' id='todate_modal' placeholder="DD-MM-YYYY" class="form-control input_date input-group-addon form_control" maxlength='10' />
                                </div>
                            </td>
                            <td class="t_center"><input name='year_modal' id='year_modal' type="text" class="form_control" maxlength='8' /></td>
                            <td class="t_center"><input type="text" name="month_modal" id='month_modal' class="form_control" maxlength='2' /></td>
                        </tr>
                    </tbody>
                </table>
                <div class="submit_reset main_submit" style="margin-top: 20px;">
                    <a href="javascript: addHearingRecord();" class="btn green" id="addBtnId">Add</a>
                    <a class="btn dark btn-outline"  href="javascript: closeHearingRecord();">Close</a>
                </div>
            </div>
        </div>
    </div>
</div>                            
<div id='footer-aside'>  
  <script type="text/javascript" src="<%=websitePath%>js/footer.js"></script>
</div>
<%@include file ="../logindiv.jsp"%>
<script type='text/javascript' src="<%=websitePath%>js/jquery-2.2.4.min.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/jquery.min.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/b_min.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/webslidemenu1.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/jquery-1.7.1.min.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/sticky.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/custom.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/jquery.flexslider.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/cufon-yui.js"></script>

<script type="text/javascript" src="<%=websitePath%>js/emailtofriend.js"></script>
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
    addLoadEvent(function() {
    })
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