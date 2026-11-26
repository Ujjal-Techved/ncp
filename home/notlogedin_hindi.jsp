<%@page contentType="text/html"%>
<%@page language="java" %>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="com.web.sebiweb.home.*" %>
<jsp:useBean id="home" class="com.web.sebiweb.home.Home" scope="page"/>
<!DOCTYPE html>
<html lang="hi">
<%
try
{
    String websitePath = home.getMainPath("website_path");
    String message = "";
    if(request.getAttribute("LOGINFAIL") != null)
    {
       message = (String)request.getAttribute("LOGINFAIL");
       request.removeAttribute("LOGINFAIL");
    }
%>
	<head>
		<%@page pageEncoding="UTF-8" %>
		<title> सेबी | My SEBI</title>
        <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
        <meta name="lang" content="hi" />
        <meta name="title" content = "सेबी | My SEBI" />
        <meta name="description" content = "भारतीय प्रतिभूति और विनिमय बोर्ड (सेबी) की उद्देशिका में सेबी के मूल कार्यों का उल्लेख इस प्रकार है - प्रतिभूतियों (सिक्यूरिटीज़) में निवेश करने वाले निवेशकों के हितों का संरक्षण करना, प्रतिभूति बाजार (सिक्यूरिटीज़ मार्केट) के विकास का उन्नयन करना तथा उसे विनियमित करना और उससे संबंधित या उसके आनुषंगिक विषयों का प्रावधान करना ।" />
        <meta name="keywords" content = "भारतीय प्रतिभूति और विनिमय बोर्ड, सेबी " />
		<link rel="shortcut icon" href="<%=websitePath%>images/icons/sebi-icon.png" type="text/css" media="all" />
		<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
		<link rel="stylesheet" href="<%=websitePath%>fonts/fonts.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePath%>css/reset.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePath%>css/style.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePath%>css/modal.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePath%>css/webslidemenu.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePath%>css/flexslider.css" type="text/css" media="screen" />
		<link rel="stylesheet" href="<%=websitePath%>css/responsive.css" type="text/css" media="all" />
		<script type="text/javascript" src="<%=websitePath%>js/jquery.min.js"></script>
		<script type="text/javascript" src="<%=websitePath%>js/b_min.js"></script>
		<script type="text/javascript" src="<%=websitePath%>js/webslidemenu1.js"></script>
		<script type="text/javascript" src="<%=websitePath%>js/jquery-1.7.1.min.js"></script>
		<script type="text/javascript" src="<%=websitePath%>js/jquery.flexslider.js"></script>
		<script type="text/javascript" src="<%=websitePath%>js/cufon-yui.js"></script>
		<script type="text/javascript" src="<%=websitePath%>js/custom.js"></script>
        <!--[if IE 7]><link rel="stylesheet" href="<%=websitePath%>css/ie7.css" type="text/css" media="all" /><![endif]-->
        <!-- Javascript	================================================== -->
        <!--[if lt IE 9]>
        <script src="<%=websitePath%>js/html5.js"></script>
        <script src="<%=websitePath%>js/css3-mediaqueries.js"></script>
        <link rel="stylesheet" href="<%=websitePath%>css/ie.css" type="text/css" media="all" />
        <![endif]-->
        <script src="<%=websitePath%>js/common.js" type="text/javascript"></script>
        <script src="<%=websitePath%>js/commonsite.js" type="text/javascript"></script>
        <script src="<%=websitePath%>js/profile.js" type="text/javascript"></script>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
	<body id="mainContainer">
		<html:form action="/home/HomeAction.do" onsubmit="return false;" styleClass="form-horizontal">
			<%@include file ="../header.jsp"%>
			<!--header-->
			<div class="wrapper clearfix" id="main-content" role="main">
				<div class="two-forth">
                        <nav class="cfc-main-header" aria-label="Breadcrumb">
                            <ol class="cfc-breadcrumb">
                                <li><a href="<%=websitePath%>index.html" title=" मुख पृष्ठ पर जाने के लिए यहां क्लिक करे ">Home</a></li>
                                <li>&raquo;</li>
                                <li class="active_page">My SEBI</li>
                            </ol>
                        </nav>
					<div id="member-wrapper" class="clearfix">
						<section class="inner-box clearfix">
                            <h1>MY SEBI</h1><br/>
							<div class="accordion_container">
                                <div class="border_view">
                                    <div class="cause_head">
                                        <strong>
                                            <% if(message != null && !message.equals("")) {  %>
                                               <%= message %>
                                            <% } else { %>
                                            You are not logged in. Please login / register using the button from top-right of the page.</strong>
                                            <% } %>
                                    </div>
                                </div>
                            </div>
						</section>
					</div>
				</div>
			</div>
            <div id='footer-aside'>
              <script type="text/javascript" src="<%=websitePath%>js/footer.js"></script>
            </div>
            <%@include file ="../logindiv.jsp"%>                
            <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
			</html:form>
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
</body>
<%
}
catch(Exception e)
{
    e.printStackTrace();
}
%>
	</html>