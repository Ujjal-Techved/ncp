<%@page language="java"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.Collection"%>
<%@page import="java.util.Iterator"%>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="com.web.sebiweb.home.HomeInfo" %>
<jsp:useBean id="home" class="com.web.sebiweb.home.Home" scope="page"/>
<!DOCTYPE html>
<html lang="en">
<%
try
{
    String websitePath = home.getMainPath("website_path");
    ArrayList list = new ArrayList();
    if(request.getAttribute("LEGALINFO") != null)
        list = (ArrayList)request.getAttribute("LEGALINFO");
    int total = list.size();
    String title = "";
    int secId = 0;
    if(request.getAttribute("SID") != null)
        secId = (Integer)request.getAttribute("SID");
    if(request.getAttribute("SSID") != null)
    {
        int ssId = (Integer)request.getAttribute("SSID");
        if(ssId == home.getCountList("ssid_actReg"))
            title = "Acts";
        else if(ssId == home.getCountList("ssid_rulesReg"))
            title = "Rules";
        else if(ssId == home.getCountList("ssid_regulation"))
            title = "Regulations";
    }
%>
    <head>
        <meta charset="utf-8"/>
        <%@page pageEncoding="UTF-8" %>
        <title>SEBI | <%= title %></title>
        <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
        <meta name="lang" content="en" />
        <meta name="title" content = "SEBI | <%= title %>" />
        <meta name="description" content = "Securities and Exchange Board of India is made for protect the interests of investors in securities and to promote the development of, and to regulate the securities market and for matters connected therewith or incidental thereto" />
        <meta name="keywords" content = "Securities and Exchange Board of India, SEBI" />
        <link rel="shortcut icon" href="<%=websitePath%>images/icons/sebi-icon.png" type="text/css" media="all">
		<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
		<link rel="stylesheet" href="<%=websitePath%>fonts/fonts.css" type="text/css">
		<link rel="stylesheet" href="<%=websitePath%>css/date_picker2.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePath%>css/reset.css" type="text/css" media="all">
		<link rel="stylesheet" href="<%=websitePath%>css/style.css" type="text/css" media="all">
		<link rel="stylesheet" href="<%=websitePath%>css/modal.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePath%>css/webslidemenu.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePath%>css/prettyPhoto.css" type="text/css" media="screen" />
		<link rel="stylesheet" href="<%=websitePath%>css/flexslider.css" type="text/css" media="screen" />
		<link rel="stylesheet" href="<%=websitePath%>css/responsive.css" type="text/css" media="all">
		<script>
			$(function(){
				$('.input-group.date').datepicker({

					todayHighlight: true,
					autoclose: true
				});
			});
		</script>
		<!--[if IE 7]><link rel="stylesheet" href="css/ie7.css" type="text/css" media="all" /><![endif]-->
		<!-- Javascript
		================================================== -->
		<!--[if lt IE 9]>
			<script src="js/html5.js"></script>
			<script src="js/css3-mediaqueries.js"></script>
			<link rel="stylesheet" href="css/ie.css" type="text/css" media="all" />
		<![endif]-->
        <script type='text/javascript' src="<%=websitePath%>js/commonsite.js"></script>
		<script type='text/javascript' src="<%=websitePath%>js/common.js"></script>
		<script type='text/javascript' src="<%=websitePath%>js/entry.js"></script>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
    <body id="mainContainer">
    <html:form action="/home/HomeAction.do" onsubmit="return false;" styleClass="form-horizontal">
        <html:hidden property="sid"></html:hidden>
        <html:hidden property="ssid"></html:hidden>
        <html:hidden property="smid"></html:hidden>
        <%@include file ="../header.jsp"%>
        <!--header-->
        <div class="wrapper clearfix" id="main-content" role="main">
            <nav class="cfc-main-header breadcrum" aria-label="Breadcrumb">
                <ol class="cfc-breadcrumb">
                    <li><a href="<%=websitePath%>index.html">Home</a> </li>
                    <li>&raquo;</li>
                    <li><a href="<%=websitePath%>legal.html">Legal</a> </li>
                    <li>&raquo;</li>
                    <li class="active_page"><%= title %></li>
                </ol>
            </nav>
            <div class="main_full">
                <div id="member-wrapper" class="clearfix">
                    <section id="inside-menu" class="department-news news-detail">
                        <div class="">
                            <div class="aside stickem">
                                <nav id="nav-main" aria-label="Section menu">
                                    <header class="mob_hide" role="none">
                                        <h3>Legal</h3>
                                        <%--<h3><%=title%></h3>--%>
                                        <span id="triangle">&nbsp;</span><span id="arrow">&nbsp;</span>
                                    </header>
                                    <header class="hide_filter" role="none">
                                        <input type="hidden" id="expcoll" value="1">
                                        <a role="button" tabindex="0" aria-expanded="false" aria-controls="1" onclick="expand_collapse();">
                                            <span class="font-green panel-title filter_text">Legal</span>
                                            <span id="1_arrows" class="filter_arrow" aria-hidden="true">▼</span>
                                        </a>
                                    </header>
                                    <div id="1" class="scroll-div clearfix cssmenu">
                                        <aside class="sidebar" role="none">
                                            <nav class="sidebar-nav" role="none">
                                                <ul class="metismenu" id="auto-collapse-menu-demo">
                                                    <li id='subSect_1'><a href='/sebiweb/home/HomeAction.do?doListing=yes&sid=1&ssid=1&smid=0' aria-expanded='false'>Acts</a></li>
                                                    <li id='subSect_2'><a href='/sebiweb/home/HomeAction.do?doListing=yes&sid=1&ssid=2&smid=0' aria-expanded='false'>Rules</a></li>
                                                    <li id='subSect_3'><a href='/sebiweb/home/HomeAction.do?doListing=yes&sid=1&ssid=3&smid=0' aria-expanded='false'>Regulations</a></li>
                                                    <li id='subSect_4'><a href='/sebiweb/home/HomeAction.do?doListing=yes&sid=1&ssid=4&smid=0' aria-expanded='false'>General Orders</a></li>
                                                    <li id='subSect_5'><a href='/sebiweb/home/HomeAction.do?doListing=yes&sid=1&ssid=5&smid=0' aria-expanded='false'>Guidelines</a></li>
                                                    <li id='subSect_6'><a href='/sebiweb/home/HomeAction.do?doListing=yes&sid=1&ssid=6&smid=0' aria-expanded='false'>Master Circulars</a></li>
                                                    <li id='subSect_7'><a href='/sebiweb/home/HomeAction.do?doListing=yes&sid=1&ssid=7&smid=0' aria-expanded='false'>Circulars</a></li>
                                                    <%-- <script type='text/javascript' src="<%=websitePath%>js/<%=secId%>.js"></script> --%>
                                                </ul>
                                            </nav> 
                                        </aside>
                                    </div> 
                                    <div id="department-news-bottom"></div>
                                </nav>
                                <nav id="nav-mobile"></nav>
                            </div>
                        </div>
                    </section> 
                    <section class="department-slider news-detail-slider news_main">
                        <h1>List of All SEBI <%= title %> (Updated)
                        </h1>
                        <div class="social-share-btn">
                            <script type="text/javascript" src="<%=websitePath%>js/sharenew.js"></script>
                        </div>
                        <div class="social-share clearfix">
                            <section class="main_section top_blank">
                                <div class="main_full">
                                    <div class="navcentre">
                                        <ul>
                                            <li><a class="active"><i class="fa fa-sitemap"></i> Updated List </a></li>
                                            <li><a href="javascript: showHistory();"><i class="fa  fa-table"></i> Historical Data </a></li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="main_full cause_detail top_space">
                                    <div class="table-scrollable">
                                        <table class="table table-striped table-bordered table-hover" id="sample_1">
                                            <thead>
                                                <tr>
                                                    <th width="15%"> Issued Year </th>
                                                    <th width="85%"> <%= title%> </th>
                                                </tr>
                                            </thead>
                                            <tbody>
<%
                                    if(total > 0)
                                    {
                                        HomeInfo info = null;
                                        for(int i=0; i < total; i++)
                                        {
                                            info = (HomeInfo)list.get(i);
%>
                                            <tr>
                                                <td><%=info.getYear() != null ? info.getYear() : ""%></td>
                                                <td><a href="<%=(websitePath+info.getLink())%>" target="_blank"><%=info.getTitle() != null ? info.getTitle() : ""%></a></td>
                                           
                                            </tr>
<%
                                        }
                                    }
%>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </section>
                </div>
            </section>
        </div>
    </div>
</div>
<div id="footer-aside">
    <script type="text/javascript" src="<%=websitePath%>js/footer.js"></script>
</div>
<%@include file ="../logindiv.jsp"%>
<script type="text/javascript" src="<%=websitePath%>js/jquery-2.2.4.min.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/jquery.min.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/b_min.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/webslidemenu1.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/jquery-1.7.1.min.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/sticky.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/custom.js"></script>

<script type='text/javascript' src="<%=websitePath%>js/commonsite.js"></script>
<script type='text/javascript' src="<%=websitePath%>js/common.js"></script>
<script type='text/javascript' src="<%=websitePath%>js/entry.js"></script>
<script type='text/javascript' src="<%=websitePath%>js/front-end.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/emailtofriend.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/asc/jquery.min.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/asc/bootstrap.min.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/asc/jquery.slimscroll.min.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/asc/datatables.min.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/asc/summernote.min.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/asc/app.min.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/asc/table-datatables-scroller.min.js"></script>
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
            addLoadEvent(setmenu('<%=secId+1%>'));
            addLoadEvent(setMenuClass());
            addLoadEvent(function() {
            })
            $(document).ready(function() {
//$('#sample_1').DataTable( {
//    paging: false,
//    searching: false
//"order": [[ 0, "desc" ]]
//} );
} );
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
    request.removeAttribute("LEGALINFO");
    request.removeAttribute("SSID");
}
%>
</html>