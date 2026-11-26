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
    if(request.getAttribute("FUND_LIST") != null)
        list = (ArrayList) request.getAttribute("FUND_LIST");
    int total = list.size();
    OtherInfo fundInfo = null;
    if(request.getAttribute("FUND_INFO") != null)
        fundInfo = (OtherInfo) request.getAttribute("FUND_INFO");
    int type, mfId = 0; String title = "";
    if(fundInfo != null)
    {
        type = fundInfo.getType();
        title = fundInfo.getSubject1() != null ? fundInfo.getSubject1() : "";
        if(type == 1)
            title += " (SAI)";
        else if(type == 2)
            title += " (SID)";
        else if(type == 3)
            title += " (KIM)";
        mfId = fundInfo.getMfId();
    }
    String websitePath = other.getMainPath("website_path");
%>
<head>
	<meta charset="utf-8" />
    <meta name="lang" content="en" />
	<title>SEBI | <%= title %></title>
    <meta name="title" content = "SEBI | <%= title %>" />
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
    <input type="hidden" name="mno" value="44"/>
    <input type="hidden" name="mfId" value="<%=mfId%>"/>
    <div class="wrapper clearfix" id="main-content" role="main">
        <nav class="cfc-main-header" aria-label="Breadcrumb">
            <ol class="cfc-breadcrumb">               
                <li><a href="../other/OtherAction.do?doMutualFundSebi=yes" title="Go to Mutual Fund Page">Mutual Fund [SAI,SID,KIM]</a></li>
                <li>&raquo;</li>
                <li class="active_page"><%= title %></li>
            </ol>
        </nav>
        <div id="member-wrapper" class="clearfix" style="background-color:#fff;">
			<section class="inner-box clearfix">
				<h1><%= title %></h1>
                <div class="clearfix"></div>
                <div class="portlet purple">
                    <div class="org-table-1">
                        <table class="table table-striped table-bordered table-hover background statistics-table">
                            <thead>
                                <tr>
                                  <th width="7%"><strong>Sr.No</strong></th>
                                  <th width="93%"><strong><%=title%></strong></th>
                                </tr>
                            </thead>
                            <tbody>
    <%
                            if(total > 0)
                            {
                                OtherInfo info = null;
                                for(int i=0; i < total; i++)
                                {
                                    info = (OtherInfo)list.get(i);
                                    if(info != null)
                                    {
    %>
                                        <tr>
                                            <td> <%=(i+1)%> </td>
                                            <td><a href="javascript: getFundDetailsSebi('<%= info.getId() %>');" style="cursor: pointer;" title="<%= info.getName() %>"><%= info.getName() %></a></td>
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
            </section>
				<br/><br/>
			</div>
		</div>
    <div class="clearfix"></div>  
    <script type="text/javascript" src="<%=websitePath%>js/jquery-2.2.4.min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/jquery.min.js"></script>
	<script type="text/javascript" src="<%=websitePath%>js/b_min.js"></script>
	<script type="text/javascript" src="<%=websitePath%>js/webslidemenu1.js"></script>
	<script type="text/javascript" src="<%=websitePath%>js/jquery-1.7.1.min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/sticky.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/custom.js"></script>
	<script type="text/javascript" src="<%=websitePath%>js/jquery.flexslider.js"></script>
	<script type="text/javascript" src="<%=websitePath%>js/cufon-yui.js"></script>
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