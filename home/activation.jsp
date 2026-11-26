<%@page import="java.util.*"%>
<%@page import="com.web.sebiweb.home.*"%>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt"  %>

<jsp:useBean id="home" class="com.web.sebiweb.home.Home" scope="page"/>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html lang="en">
<%
    try
    {
        String uid = request.getParameter("id") != null ? request.getParameter("id") : "";
        String ipAddrStr = home.checkIPAddress(request.getHeader("X-FORWARDED-FOR")); // proxy
        if(ipAddrStr == null || ipAddrStr.equals(""))
            ipAddrStr = home.checkIPAddress(request.getHeader("X-FORWARDED-FOR"));
        String message = "";
        if(!uid.equals(""))
        {
            int val = home.updateActivationLink(uid, ipAddrStr);
            if(val == 2)
                message = "You have already activated your account.";
            else if(val == 1)
                message = "Thank you for registering with us.";
            else
                message = "Please try again later.";
        }
        else
            message = "Please try with valid url.";
        String websitePath = home.getMainPath("website_path");
%>
<%@page pageEncoding="UTF-8" %>
        <head>
		<title>Securities and Exchange Board of India</title>
        <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
        <meta name="lang" content="en" />
        <meta name="title" content = "Securities and Exchange Board of India" />
        <meta name="description" content = "Securities and Exchange Board of India is made for protect the interests of investors in securities and to promote the development of, and to regulate the securities market and for matters connected therewith or incidental thereto" />
        <meta name="keywords" content = "Securities and Exchange Board of India, SEBI" />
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
<html:form action="/home/HomeAction.do">
<%@include file ="../header.jsp"%>
        <!--header-->
        <div class="wrapper clearfix" id="main-content" role="main">
            <div class="two-forth">
                <div class="cfc-main-header">
                    <ul class="cfc-breadcrumb">
                        <li><a href="<%=websitePath%>index.html" title="Go to Home Page">Home</a></li>
                        <li>&raquo;</li>
                        <li class="active_page">Activation</li>
                    </ul>
                    <div id="member-wrapper" class="clearfix">
                        <section class="inner-box clearfix">
                            <h1>Activation</h1>
                        <h4><b><%=message%></b> </h4>
                        </section>
                    </div>
                </div>
            </div>
        </div>
        <div id='footer-aside'>
              <script type="text/javascript" src="<%=websitePath%>js/footer.js"></script>
          </div>
        <%@include file ="../logindiv.jsp"%>        
        <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
        <script type='text/javascript' src="<%=websitePath%>js/jquery-2.2.4.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/jquery.min.js"></script>
		<script type="text/javascript" src="<%=websitePath%>js/b_min.js"></script>
		<script type="text/javascript" src="<%=websitePath%>js/webslidemenu1.js"></script>
		<script type="text/javascript" src="<%=websitePath%>js/jquery-1.7.1.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/sticky.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/custom.js"></script>
		<script type="text/javascript" src="<%=websitePath%>js/jquery.flexslider.js"></script>
		<script type="text/javascript" src="<%=websitePath%>js/cufon-yui.js"></script>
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