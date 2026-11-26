<%@page language="java"%>
<%@page import="java.io.File"%>
<%@page import="java.util.ArrayList"%>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="com.web.sebiweb.about.AboutInfo" %>
<jsp:useBean id="other" class="com.web.sebiweb.about.About" scope="page"/>
<!DOCTYPE html>
<html lang="en">
<%
try
{
    AboutInfo quickInfo = null;
    String viewDeptPath = other.getMainPath("view_department_file_path");
    String addDeptPath = other.getMainPath("add_department_file_path");
    if(request.getAttribute("QUICK_INFO") != null)
        quickInfo = (AboutInfo) request.getAttribute("QUICK_INFO");
    int type=0, ch = 0; String title = "",typename = "",filename = "";
    if(quickInfo != null)
    {
        type = quickInfo.getCommitteesId();
        title = quickInfo.getTitle() != null ? quickInfo.getTitle() : "";
        if(type == 1)
            typename = "Quick Links";
        else if(type == 2)
            typename = "Resources";
        filename = quickInfo.getAttachfile() != null ? quickInfo.getAttachfile() : "";
        if(!filename.equals(""))
        {
            File f = new File(addDeptPath+filename);
            if(f.exists())
                ch = 1;

        }
    }
    String websitePath = other.getMainPath("website_path");
%>
<head>
	<meta charset="utf-8" />
	<title>SEBI | <%= title %></title>
    <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="lang" content="en" />
    <meta name="title" content = "SEBI | <%= title %>" />
    <meta name="description" content = "Securities and Exchange Board of India is made for protect the interests of investors in securities and to promote the development of, and to regulate the securities market and for matters connected therewith or incidental thereto" />
    <meta name="keywords" content = "Securities and Exchange Board of India, SEBI" />
	<link rel="shortcut icon" href="<%=websitePath%>images/icons/sebi-icon.png" type="text/css" media="all" />
	<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
	<link rel="stylesheet" href="<%=websitePath%>fonts/fonts.css" type="text/css" />
    <link rel="stylesheet" href="<%=websitePath%>css/bootstrap.min1.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/components.min1.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/layout.min.css" type="text/css" media="all" />
	<link rel="stylesheet" href="<%=websitePath%>css/reset.css" type="text/css" media="all" />
	<link rel="stylesheet" href="<%=websitePath%>css/style.css" type="text/css" media="all" />
	<link rel="stylesheet" href="<%=websitePath%>css/modal.css" type="text/css" />
	<link rel="stylesheet" href="<%=websitePath%>css/webslidemenu.css" type="text/css" media="all" />
	<link rel="stylesheet" href="<%=websitePath%>css/responsive.css" type="text/css" media="all" />	
	<script type="text/javascript" src="<%=websitePath%>js/commonsite.js"></script>
	<!--[if IE 7]><link rel="stylesheet" href="<%=websitePath%>css/ie7.css" type="text/css" media="all" /><![endif]-->
	<!-- Javascript	================================================== -->
	<!--[if lt IE 9]>
	<script src="<%=websitePath%>js/html5.js"></script>
	<script src="<%=websitePath%>js/css3-mediaqueries.js"></script>
	<link rel="stylesheet" href="<%=websitePath%>css/ie.css" type="text/css" media="all" />
	<![endif]-->
	<script type="text/javascript" src="<%=websitePath%>js/other.js"></script>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
<body id="mainContainer">
<html:form action="/other/OtherAction.do" onsubmit="return false;" styleClass="form-horizontal">
    <%@include file ="../header.jsp"%>
    <input type="hidden" name="mno" value="44"/>
    <div class="wrapper clearfix" id="main-content" role="main">
        <nav class="cfc-main-header" aria-label="Breadcrumb">
            <ol class="cfc-breadcrumb">
                <li><a href="<%=websitePath%>index.html" title="Go to Home Page">Home</a></li>
                <li>&raquo;</li>
                <li><a href="<%=websitePath%>about-sebi.html" title="Go to About SEBI">About SEBI</a></li>
                 <li>&raquo;</li>
                 <li><a href="<%=websitePath%>alldepartment.html" title="Go to Functions of Department / Divisions">Functions of Department / Divisions</a></li>
                 <li>&raquo;</li>
                <%--<li><a href="../other/OtherAction.do?doMutualFund=yes&mftype=<%= type%>" title="Go to <%= (typename) %>"><%= (typename) %></a></li>
                <li>&raquo;</li>--%>
                <li class="active_page"><%= title %></li>
            </ol>
        </nav>
        <div id="member-wrapper" class="clearfix" style="background-color:#fff;">
			<section class="inner-box clearfix">
				<h1><%= title %></h1>
                                <div class="social-share-btn">
					<script type="text/javascript" src="<%=websitePath%>js/shareentry.js"></script>
				</div>
                <div class="member">
<%
                if(ch == 1)
                {
%>
                    <div class='cover'>
                        <iframe src='<%=websitePath%>web/?file=<%= viewDeptPath+filename %>' width='100%' style='max-height:90%; height:600px;' allowfullscreen webkitallowfullscreen></iframe>
                    </div>
<%
                }
%>
                </div>
            </section>
				<br/><br/>
			</div>
		</div>
    <div class="clearfix"></div>
    <div id="footer-aside">
        <script type="text/javascript" src="<%=websitePath%>js/footer.js"></script>
    </div>
	<script type="text/javascript" src="<%=websitePath%>js/emailtofriend.js"></script>
	<script type="text/javascript" src="<%=websitePath%>js/logindiv.js"></script>

    <script type="text/javascript" src="<%=websitePath%>js/jquery-2.2.4.min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/jquery.min.js"></script>
	<script type="text/javascript" src="<%=websitePath%>js/b_min.js"></script>
	<script type="text/javascript" src="<%=websitePath%>js/webslidemenu1.js"></script>
	<script type="text/javascript" src="<%=websitePath%>js/jquery-1.7.1.min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/sticky.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/custom.js"></script>
	<script type="text/javascript" src="<%=websitePath%>js/jquery.flexslider.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/sticky.js"></script>
	<script type="text/javascript" src="<%=websitePath%>js/cufon-yui.js"></script>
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
finally
{
    request.removeAttribute("FUND_LIST");
    request.removeAttribute("FUND_INFO");
}
%>
</html>