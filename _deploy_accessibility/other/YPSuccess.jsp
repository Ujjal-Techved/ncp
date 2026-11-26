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
    String pdfData = "";
    if (request.getAttribute("REGID") != null)
    {
        message = (String)request.getAttribute("REGID");
        request.removeAttribute("REGID");
    }
    String websitePath = home.getMainPath("website_path");
    
    if (request.getAttribute("PDFDATA") != null)
    {
        pdfData = (String)request.getAttribute("PDFDATA");
        request.removeAttribute("PDFDATA");
//        System.out.println("pdfData:"+pdfData);
    }
    
%>
	<head>
        <%@page pageEncoding="UTF-8" %>
        <meta name="lang" content="en" />
        <title>Application form for "SEBI Young Professional Program" for domains - Securities Market Operations and Information Technology</title>
        <meta name="title" content = "Application form for "SEBI Young Professional Program" for all domains - Securities Market Operations, Information Technology, Law and Research" />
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
                        .ft-s{
                            font-size: 11pt;
                        }
		</style>
                <script type="text/javascript">
            
        
       
</script>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
<body id="mainContainer">
<html:form action="/other/OtherAction.do" onsubmit="return false;" styleClass="form-horizontal">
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
                    <h1>Application Form for Young Professional - Securities Market Operations / Information Technology / Legal / Research / Rajbhasha
                        <div class="social-share-btn">
                            <script type="text/javascript" src="<%=websitePath%>js/sharenew.js"></script>
                        </div>
                    </h1><br/>  
                    <div class="panel panel-danger">
                        <div class="panel-heading">
                            <div class="ft-s" style="margin-top: 10px!important;display: inline-block;">
                                <span>Thank you for submitting your application for SEBI Young Professional Program.</span><br>
                                <span style="margin-top: 30px;display: inline-block;">Kindly take note of your<b> Application Number: </b><font color="red" class="ft-s"><%=message%>.</font> Please mention the Application Number in all future correspondences with SEBI.</span><br>
                            </div>
                            <div style="margin-top: 30px;" class="ft-s"><b>Please download your Application Form from the display window below for future reference.</b></div>
                            <iframe id="iframeid" src="" width="100%" height="600" style="overflow:hidden; margin-bottom:10px;margin-top: 10px;" tabindex="185"></iframe>                    
                        </div>
                    </div>
                </section>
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
    function base64ToArrayBuffer(base64) {
            var binaryString = window.atob(base64);
            var binaryLen = binaryString.length;
            var bytes = new Uint8Array(binaryLen);
            for (var i = 0; i < binaryLen; i++) {
                var ascii = binaryString.charCodeAt(i);
                bytes[i] = ascii;
            }
            return bytes;
        }
        
        function iframeDidLoad(data) {
        var arrrayBuffer = base64ToArrayBuffer(data); //data is the base64 encoded string
        var blob = new Blob([arrrayBuffer], {type: "application/pdf"});
        var link = window.URL.createObjectURL(blob);
        
                document.getElementById('iframeid').src=link;
                //window.open(link,'', 'height=650,width=840');
                if (window.navigator && window.navigator.msSaveOrOpenBlob) {
                        window.navigator.msSaveOrOpenBlob(blob, "yppApplicationForm.pdf");
                        return;
                } 
                else {

                }
        }
        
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
    });
</script>
<script>
    var data = "<%=pdfData%>";
//    console.log(data);
    iframeDidLoad(data);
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