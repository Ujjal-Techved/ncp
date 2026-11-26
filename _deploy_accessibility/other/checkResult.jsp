<%@page contentType="text/html"%>
<%@page language="java" %>
<%@page import="java.util.ArrayList"%>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"%>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"%>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt"%>
<%@page import="com.web.sebiweb.home.HomeInfo" %>
<jsp:useBean id="home" class="com.web.sebiweb.home.Home" scope="page"/>
<!DOCTYPE html>
<html lang="en">
<%
try
{
    ArrayList list = home.getLatestPB();
    String dateindex = "";
    String websitePath = home.getMainPath("website_path");
    if(list.size() > 0)
    {
        HomeInfo info = (HomeInfo) list.get(0);
        if(info != null)
        {
            dateindex = info.getDateindex() != null ? info.getDateindex() : "";
        }
    }
%>
	<head>
		<%@page pageEncoding="UTF-8" %>
        <meta name="lang" content="en" />
		<title>SEBI | Results of interviews for the post of Officers Grade A - Information System (Technical Stream) - Marksheet and cut-off marks</title>
        <meta name="title" content = "SEBI | Results of interviews for the post of Officers Grade A - Information System (Technical Stream) - Marksheet and cut-off marks" />
        <meta name="description" content = "Securities and Exchange Board of India is made for protect the interests of investors in securities and to promote the development of, and to regulate the securities market and for matters connected therewith or incidental thereto" />
        <meta name="keywords" content = "Securities and Exchange Board of India, SEBI" />
        <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
		<link rel="shortcut icon" href="<%=websitePath%>images/icons/sebi-icon.png" type="text/css" media="all">
		<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
		<link rel="stylesheet" href="<%=websitePath%>fonts/fonts.css" type="text/css" />
		<link rel="stylesheet" href="<%=websitePath%>css/reset.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePath%>css/style.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePath%>css/modal.css">
		<link rel="stylesheet" href="<%=websitePath%>css/webslidemenu.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePath%>css/responsive.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePath%>css/bootstrap.min1.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePath%>css/components.min1.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePath%>css/layout.min.css" type="text/css" media="all" />

		
        <!--[if IE 7]><link rel="stylesheet" href="<%=websitePath%>css/ie7.css" type="text/css" media="all" /><![endif]-->
        <!-- Javascript	================================================== -->
        <!--[if lt IE 9]>
        <script src="<%=websitePath%>js/html5.js"></script>
        <script src="<%=websitePath%>js/css3-mediaqueries.js"></script>
        <link rel="stylesheet" href="<%=websitePath%>css/ie.css" type="text/css" media="all" />
        <![endif]-->
        <script src="<%=websitePath%>js/common.js" type="text/javascript"></script>
        <script src="<%=websitePath%>js/commonsite.js" type="text/javascript"></script>
        <script src="<%=websitePath%>js/other.js" type="text/javascript"></script>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
	<body id="mainContainer">
        <html:form action="/home/HomeAction.do" onsubmit="return false;" styleClass="form-horizontal">
            <%@include file ="../header.jsp"%>
            <div class="wrapper clearfix" id="main-content" role="main">
                <nav class="cfc-main-header" aria-label="Breadcrumb">
                    <ol class="cfc-breadcrumb">
                        <li> <a href="<%=websitePath%>index.html" title="Go to Home Page">Home</a> </li>
                        <li>&raquo;</li>
                        <li class="active_page"> Results of interviews for the post of Officers Grade A - Information System (Technical Stream) - Marksheet and cut-off marks</li>
                    </ol>
                </nav>
                <div id="member-wrapper" class="clearfix">
                        <section class="inner-box clearfix">
                            <h1>Results of interviews for the post of Officers Grade A - Information System (Technical Stream) - Marksheet and cut-off marks</h1>
                            <div class="social-share-btn">
                                <script type="text/javascript" src="<%=websitePath%>js/sharenew.js"></script>
                            </div>
                            <table width="96%" border="0" cellspacing="0" cellpadding="0" align="center">
                                <tbody>
                                    <tr>
                                        <td style="padding-top:15px;padding-bottom:10px;">
                                            <table width="60%" border="0" cellspacing="3" cellpadding="3" align="center" class="common">

                                                <tbody><tr>
                                                        <td width="120px"><b>Roll No.</b></td>
                                                        <td width="10px"><b>:</b></td>
                                                        <td><input type="text" name="rollNo" value="" style="border:#c8d0ec 1px solid;padding:4px;width:90%;"></td>
                                                    </tr>
                                                    <tr>
                                                        <td>&nbsp;</td>
                                                        <td>&nbsp;</td>
                                                        <td>&nbsp;</td>
                                                    </tr>
                                                    <tr>
                                                        <td><b>Date of Birth<br/>(DD-MM-YYYY)</b></td>
                                                        <td><b>:</b></td>
                                                        <td><input type="password" name="password" value="" style="border:#c8d0ec 1px solid;padding:4px;width:90%;"></td>
                                                    </tr>
                                                   <tr>
                                                        <td>&nbsp;</td>
                                                        <td>&nbsp;</td>
                                                    </tr>
                                                   <tr>
                                                        <td>&nbsp;</td>
                                                        <td></td>
                                                        <td align="right" style="padding-right:38px">
                                                            <td><a href="javascript: loginForm();" class="go-search go_search">Login</a></td>
                                                            <td><a href="javascript: resetForm();" class="go-search go_search">Reset</a></td>
                                                        </td>
                                                    </tr>

                                            </tbody></table>
                                        </td>
                                    </tr>
                            </tbody></table><br/>
                            <div id="ajax_div">
                            </div>
						</section>
					</div>
			</div>
            <div id='footer-aside'>
              <script type="text/javascript" src="<%=websitePath%>js/footer.js"></script>
            </div>
            <script type="text/javascript" src="<%=websitePath%>js/emailtofriend.js"></script>
            <%@include file ="../logindiv.jsp"%>
            <script type='text/javascript' src="<%=websitePath%>js/jquery-2.2.4.min.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/jquery.min.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/b_min.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/webslidemenu1.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/jquery-1.7.1.min.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/sticky.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/custom.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/jquery.flexslider.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/jquery.carouFredSel-5.6.1.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/jquery.prettyPhoto.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/jflickrfeed.min.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/kendo.web.min.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>            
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
				addLoadEvent(setmenu('6'));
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