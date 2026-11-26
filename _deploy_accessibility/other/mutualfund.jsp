<%@page language="java"%>
<%@page import="java.util.ArrayList"%>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="com.web.sebiweb.other.OtherInfo" %>
<jsp:useBean id="other" class="com.web.sebiweb.other.Other" scope="page"/>
<!DOCTYPE html>
<html lang="en">
<%
try
{
    ArrayList list = new ArrayList();
    if(request.getAttribute("MUTUAL_FUND_LIST") != null)
        list = (ArrayList) request.getAttribute("MUTUAL_FUND_LIST");
    int total = list.size();
    String websitePath = other.getMainPath("website_path");
    String mfname = "";
    if(request.getAttribute("MUTUAL_TYPE_NAME") != null)
        mfname = (String) request.getAttribute("MUTUAL_TYPE_NAME");
%>
<head>
	<meta charset="utf-8" />
    <meta name="lang" content="en" />
	<title>SEBI | <%= mfname %></title>
    <meta name="title" content = "SEBI | <%= mfname %>" />
    <meta name="description" content = "Securities and Exchange Board of India is made for protect the interests of investors in securities and to promote the development of, and to regulate the securities market and for matters connected therewith or incidental thereto" />
    <meta name="keywords" content = "Securities and Exchange Board of India, SEBI" />
    <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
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
    <main role="main">
    <div class="wrapper clearfix" id="main-content">
        <nav class="cfc-main-header" aria-label="breadcrumb">
            <ol class="cfc-breadcrumb">
                <li><a href="<%=websitePath%>index.html" title="Go to Home Page">Home</a></li>
                 <li role="none"><span aria-hidden="true">&raquo;</span></li>
                 <li><a href="<%=websitePath%>filings.html" title="Go to Filings">Filings</a></li>
                 <li role="none"><span aria-hidden="true">&raquo;</span></li>
                 <li><a href="<%=websitePath%>filings/mutual-funds.html" title="Go to Mutual Funds">Mutual Funds</a></li>
                 <li role="none"><span aria-hidden="true">&raquo;</span></li>
                <li class="active_page"><%= mfname %></li>
            </ol>
        </nav>
        <div id="member-wrapper" class="clearfix" style="background-color:#fff;">
			<section class="inner-box clearfix">
				<h1><%= mfname %></h1>
                                <div class="social-share-btn">
					<script type="text/javascript" src="<%=websitePath%>js/sharenew.js"></script>
				</div>
                <div class="table-scrollable table-scrollable-borderless">
                    <table class="table table-striped table-hover table-light fpi-table reco-table mutual-table">
                        <tbody>
<%
                                if(total > 0)
                                {
                                    OtherInfo info = null;
                                    String tileClass = "";
                                    for(int i=0; i < total; i++)
                                    {
                                        info = (OtherInfo)list.get(i);
                                        if(info != null)
                                        {
                                            if(i%2 == 0)
                                                tileClass = "highlight-counter";
                                            else
                                                tileClass = "highlight-counter-1";
%>
                                            <tr>
                                                <td width="5%"> <%=(i+1)%> </td>
                                                <td width="65%" class="highlight-reco mutual"><div class="<%= tileClass %>"></div><%= info.getName() %></td>
                                                <c:choose>
                                                    <c:when test="${otherForm.mftype == 1}">
                                                        <% if(info.getSaiCount() > 0) { %>
                                                            <td width="10%"><a href="javascript: getMutualFund('1', '<%= info.getMfId() %>');" style="cursor: pointer;" title="SAI"><strong><center>SAI</center></strong></a></td>
                                                        <% } else { %>
                                                            <td width="10%"><center>-</center></td>
                                                        <% } %>
                                                    </c:when>
                                                    <c:when test="${otherForm.mftype == 2}">
                                                        <% if(info.getSidCount() > 0) { %>
                                                            <td><a href="javascript: getMutualFund('2', '<%= info.getMfId() %>');" style="cursor: pointer;" title="SID"><strong><center>SID (<%= info.getSidCount()%>)</center></strong></a></td>
                                                        <% } else { %>
                                                            <td width="10%"><center>-</center></td>
                                                        <% } %>
                                                    </c:when>
                                                    <c:when test="${otherForm.mftype == 3}">
                                                        <% if(info.getKimCount() > 0) { %>
                                                            <td width="10%"><a href="javascript: getMutualFund('3', '<%= info.getMfId() %>');" style="cursor: pointer;" title="KIM"><strong><center>KIM  (<%= info.getKimCount()%>)</center></strong></a></td>
                                                        <% } else { %>
                                                            <td width="10%"><center>-</center></td>
                                                        <% } %>
                                                    </c:when>
                                                </c:choose>
                                            </tr>
<%
                                        }
                                    }
                                }
%>
                        </tbody>
                    </table>
                </div>
            </section>
				<br/><br/>
			</div>
		</div>
    <div class="clearfix"></div>
    </main>
    <div id="footer-aside">
        <script type="text/javascript" src="<%=websitePath%>js/footer.js"></script>
    </div>
	<script type="text/javascript" src="<%=websitePath%>js/emailtofriend.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/jquery-2.2.4.min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/jquery.min.js"></script>
	<script type="text/javascript" src="<%=websitePath%>js/b_min.js"></script>
	<script type="text/javascript" src="<%=websitePath%>js/webslidemenu1.js"></script>
	<script type="text/javascript" src="<%=websitePath%>js/jquery-1.7.1.min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/sticky.js"></script>
	<script type="text/javascript" src="<%=websitePath%>js/jquery.flexslider.js"></script>
	<script type="text/javascript" src="<%=websitePath%>js/cufon-yui.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/custom.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/commonsite.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/logindiv.js"></script>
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
    request.removeAttribute("MUTUAL_FUND_LIST");
}
%>
</html>