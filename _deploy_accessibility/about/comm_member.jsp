<%@page language="java"%>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@page import="java.util.ArrayList"%>
<%@page import="java.io.File"%>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="com.web.sebiweb.about.*" %>
<jsp:useBean id="committee" class="com.web.sebiweb.about.About" scope="page"/>
<!DOCTYPE html>
<html lang="en">
<%
try
{
    ArrayList member_list = new ArrayList();
    int count = 0, ch = 0;
    int recordsperpage = committee.getCount();
    if(request.getAttribute("MEMBER_LIST") != null)
        member_list = (ArrayList) request.getAttribute("MEMBER_LIST");
    String title = "", file = "", strDesc="", generaltext = "";
    AboutInfo ainfo = (AboutInfo) request.getAttribute("MEMBER_INFO");
    if(ainfo != null)
    {
        title = ainfo.getTitle() != null ? ainfo.getTitle() : "";
        file = ainfo.getAttachfile() != null ? ainfo.getAttachfile() : "";
        generaltext = ainfo.getGeneraltext() != null ? ainfo.getGeneraltext() : "";
    }
    
    int pageSize = count / recordsperpage;
    if(count % recordsperpage > 0)
        pageSize = pageSize + 1;
    int total = member_list.size();
    int showsizelist = committee.getCountList("show_size_list");
    int CurrPageNo = 1;
    String websitePath = committee.getMainPath("website_path");

    String viewPath = committee.getMainPath("view_comm_file");
    String addPath = committee.getMainPath("add_comm_file");
    if(file != null && !file.equals(""))
    {
        strDesc = committee.readHTMLFile(file, addPath);        
    }
%>
	<head>
		<meta charset="utf-8" />
		<title>SEBI | Committee Members</title>
        <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
        <meta name="lang" content="en" />
        <meta name="title" content = "SEBI | Committee Members" />
        <meta name="description" content = "Securities and Exchange Board of India is made for protect the interests of investors in securities and to promote the development of, and to regulate the securities market and for matters connected therewith or incidental thereto" />
        <meta name="keywords" content = "Securities and Exchange Board of India, SEBI" />
		<link rel="shortcut icon" href="<%=websitePath%>images/icons/sebi-icon.png" type="text/css" media="all" />
		<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
		<meta content="width=device-width, initial-scale=1" name="viewport" />
        <meta content="width=device-width, initial-scale=1" name="viewport" />
		<link rel="stylesheet" href="<%=websitePath%>fonts/fonts.css" type="text/css" />
        <link rel="stylesheet" href="<%=websitePath%>css/date_picker2.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePath%>css/reset.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePath%>css/style.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePath%>css/modal.css" type="text/css" media="all" />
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
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
	<body id="mainContainer">
		<html:form action="/about/AboutAction.do" onsubmit="return false;" styleClass="form-horizontal">
            <html:hidden property="fromDate"/>
            <html:hidden property="toDate"/>
            <html:hidden property="search"/>
            <html:hidden property="committeesId"/>
			 <%@include file ="../header.jsp"%>
        	<!--header-->
			<div class="wrapper clearfix" id="main-content" role="main">
				<nav class="cfc-main-header" aria-label="Breadcrumb">
					<ol class="cfc-breadcrumb">
						<li><a href="<%=websitePath%>index.html" title="Go to Home Page">Home</a> </li>
						<li>&raquo;</li>
                        <li> <a href="<%=websitePath%>about-sebi.html" title="Go to About SEBI Page">About SEBI</a> </li>
                        <li>&raquo;</li>
						<%--<li><a href="javascript: goBackToComm();">SEBI Committees</a></li>--%>
						<li><a href="/sebiweb/about/AboutAction.do?doCommittee=yes">SEBI Committees</a></li>
                        <li>&raquo;</li>
                      <li class="active_page"><%= title %></li>
					</ol>
				</nav>
				<div id="member-wrapper" class="clearfix" style="background-color:#fff;">
					<section class="inner-box clearfix">
						<h1>
                                                    <%= title %>
                                                </h1>
                                                <div class="social-share-btn">
                                                    <script type="text/javascript" src="<%=websitePath%>js/sharenew.js"></script>
                                                </div>
						<div class="main_full cause_detail">
							<div class="table-scrollable">
								<table class="table table-striped table-bordered table-hover bordered fix_table">
									<thead>
										<tr>
											<th width="5%">#</th>
											<th width="90%">Members Details</th>
											<th width="13%">Capacity</th>
										</tr>
									</thead>
									<tbody>
<%
                                    AboutInfo info = null;
                                    for (int i = 0; i < total; i++)
                                    {
                                        info = (AboutInfo) member_list.get(i);
                                        if (info != null)
                                        {
%>
										<tr>
											<td><%= (i+1)%></td>
											<td><%= info.getName() != null ? info.getName() : "" %><br />
                                                <%=info.getDesignation() != null && !info.getDesignation().equals("") ? info.getDesignation()+", " : "" %><%=info.getOrganization() != null ? info.getOrganization() : "" %></td>
											<td><%= info.getCapacity() != null ? info.getCapacity() : "" %></td>
										</tr>
<%
                                        }
                                        info = null;
                                    }
%>
									</tbody>
								</table>
                        </div>
                        <% if(!generaltext.equals("")) {%><div class="clearfix"></div><br/><%=generaltext%><% } %>
                        <div class="clearfix"></div><br/>
                        <h3><b>Terms of reference of the Committee:</b> </h3>
                            <hr>
                            <div class="main_full cause_detail">
                                <p><%= strDesc %>
                                </p>
                            </div>
						</div>
					</section>
				</div>
			</div>
			<!--wrapper-->
			<div class="clearfix"></div>
            <div id="footer-aside">
                <script type="text/javascript" src="<%=websitePath%>js/footer.js"></script>
            </div>
            <script type="text/javascript" src="<%=websitePath%>js/emailtofriend.js"></script>
			<!--end:footer-aside-->
			<%@include file ="../logindiv.jsp"%>
			<!--end:footer-->
            <script type="text/javascript" src="<%=websitePath%>js/jquery-2.2.4.min.js"></script>
			<script type="text/javascript" src="<%=websitePath%>js/jquery.min.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/b_min.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/webslidemenu1.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/jquery-1.7.1.min.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/sticky.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/custom.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/jquery.flexslider.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/cufon-yui.js"></script>            
            <script type='text/javascript' src="<%=websitePath%>js/date_picker1.js"></script>
            <script type='text/javascript' src="<%=websitePath%>js/date_picker2.js"></script>
            <script type='text/javascript' src="<%=websitePath%>js/front-end.js"></script>
			<script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>

            <script type='text/javascript' src="<%=websitePath%>js/commonsite.js"></script>
            <script type='text/javascript' src="<%=websitePath%>js/common.js"></script>
            <script type='text/javascript' src="<%=websitePath%>js/about.js"></script>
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
				addLoadEvent(setmenu('1'));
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