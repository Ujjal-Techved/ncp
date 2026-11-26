<%@page language="java"%>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@page import="java.util.ArrayList"%>
<%@page import="java.io.File"%>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="com.web.sebiweb.other.OtherInfo" %>
<jsp:useBean id="other" class="com.web.sebiweb.other.Other" scope="page"/>
<!DOCTYPE html>
<html lang="hi">
<%
try
{    
    ArrayList list1 = null;
    ArrayList list2 = null;
    int total1  = 0, total2 = 0;
    String date = "", title = "";
    String websitePath = other.getMainPath("hindi_website_add_path");
    String websitePathcommon = other.getMainPath("website_path");
    if(session.getAttribute("TLIST1HINDI") != null)
        list1 = (ArrayList) session.getAttribute("TLIST1HINDI");
    if(session.getAttribute("TLIST2HINDI") != null)
        list2 = (ArrayList) session.getAttribute("TLIST2HINDI");
    if(session.getAttribute("DATEHINDI") != null)
        date = (String) session.getAttribute("DATEHINDI");
    if(list1 != null)
        total1 = list1.size();
    if(list2 != null)
        total2 = list2.size();
    title = "Mutual Funds Trends";
%>
<head>
    <meta charset="utf-8" />
    <meta name="lang" content="hi" />
    <%@page pageEncoding="UTF-8" %>
    <title>सेबी | <%= title %></title>
    <meta name="title" content = "सेबी | <%= title %>" />
    <meta name="description" content = "भारतीय प्रतिभूति और विनिमय बोर्ड (सेबी) की उद्देशिका में सेबी    के मूल कार्यों का उल्लेख इस प्रकार है - प्रतिभूतियों (सिक्यूरिटीज़) में निवेश करने वाले निवेशकों के हितों का संरक्षण करना, प्रतिभूति बाजार (सिक्यूरिटीज़ मार्केट) के विकास का उन्नयन करना तथा उसे विनियमित करना और उससे संबंधित या उसके आनुषंगिक विषयों का प्रावधान करना ।" />
    <meta name="keywords" content = "भारतीय प्रतिभूति और विनिमय बोर्ड, सेबी " />
    <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <link rel="shortcut icon" href="/images/icons/sebi-icon.png" type="text/css" media="all">
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
    <link rel="stylesheet" href="<%=websitePathcommon%>fonts/fonts.css" type="text/css">
    <link rel="stylesheet" href="<%=websitePathcommon%>css/date_picker2.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePathcommon%>css/reset.css" type="text/css" media="all">
    <link rel="stylesheet" href="<%=websitePath%>css/style.css" type="text/css" media="all">
    <link rel="stylesheet" href="/css/modal.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePathcommon%>css/bootstrap.min1.css"/>
    <link rel="stylesheet" href="<%=websitePathcommon%>css/webslidemenu.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePathcommon%>css/responsive.css" type="text/css" media="all">
    <script type='text/javascript' src="<%=websitePathcommon%>js/common.js"></script>
    <script type='text/javascript' src="<%=websitePath%>js/commonsite.js"></script>
    <script type='text/javascript' src="<%=websitePath%>js/other.js"></script>
    <!--[if IE 7]><link rel="stylesheet" href="<%=websitePathcommon%>css/ie7.css" type="text/css" media="all" /><![endif]-->
    <!-- Javascript	================================================== -->
    <!--[if lt IE 9]>
    <script src="<%=websitePathcommon%>js/html5.js"></script>
    <script src="<%=websitePathcommon%>js/css3-mediaqueries.js"></script>
    <link rel="stylesheet" href="<%=websitePathcommon%>css/ie.css" type="text/css" media="all" />
    <![endif]-->
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
<body id="mainContainer">
<html:form action="/other/OtherAction.do" onsubmit="return false;" styleClass="form-horizontal">
<html:hidden property="currdate" />
<%@include file ="../header.jsp"%>
<div class="wrapper clearfix" id="main-content" role="main">
    <div class="two-forth">
        <nav class="cfc-main-header" aria-label="Breadcrumb">
            <ol class="cfc-breadcrumb">
                <li><a href="<%=websitePath%>index.html" class="breadcrum-action" title="Home"> मुख पृष्ठ </a> </li>
                <li>&raquo;</li>
                <li><a href="<%=websitePath%>statistics/statistics.html" title="Statistics"> सांख्यिकी </a></li>
                <li>&raquo;</li>
                <li><a href="/sebiweb/other/mutualfunds.jsp" title="Mutual Funds">Mutual Funds</a></li>
                <li>&raquo;</li>
                <li class="active_page" style="padding-left:8px;"><%= title %></li>
            </ol>
        </nav>
        <div id="member-wrapper" class="clearfix" style="background-color:#fff;">
            <section class="inner-box clearfix">
                <h1><%=title%>
                </h1>
                <div class="social-share-btn">
                    <script type="text/javascript" src="<%=websitePathcommon%>js/sharenew.js"></script>
                </div>
                <div class="main_full">                    
                    <div class="date_section">
                        <div class="date_name">Date :</div>
                        <div class="input-group date date_mf">
                            <html:text property="date" styleId="date" maxlength="10" styleClass="form-control input_date input-group-addon"/>
                            <script type="text/javascript">
                                 document.getElementById('date').setAttribute('placeholder', 'DD-MM-YYYY');
                            </script>
                        </div>
                        <div class="search_btn" style="width: 40px;"><a class="go-search" href="javascript: getmfd();">Go</a></div>
                    </div>
                </div>
<%
                if(total1 > 0)
                {
%>
                <div class="org-main">
                    <div class="org">
                        <p><strong>Daily Trends in Mutual Funds Investments upto <%=date%></strong></p>
                    </div>
                </div>
                <div class="portlet purple">
                    <div class="org-table-1">
                        <table class="table table-striped table-bordered table-hover background statistics-table" >
                            <thead>
                                <tr>
                                    <th width="18%">Trading Date</th>
                                    <th width="11%">Debt/Equity</th>
                                    <th width="26%">Gross Purchases(Rs Crore)</th>
                                    <th width="21%">Gross Sales(Rs Crore)</th>
                                    <th width="24%">Net Investment (Rs Crore)</th>
                                </tr>
                            </thead>
                            <tbody>
<%
                                if(total1 > 0)
                                {
                                    double t1 = 0, t2 = 0, t3 = 0, t4 = 0, t5 = 0, t6 = 0;
                                    for(int i = 0; i < total1; i++)
                                    {
                                        OtherInfo info1 = (OtherInfo) list1.get(i);
                                        if(info1 != null)
                                        {
                                            t1 += info1.getEquitypurchase();
                                            t2 += info1.getEquitysale();
                                            t3 += info1.getEquitynet();
                                            t4 += info1.getDebtpurchase();
                                            t5 += info1.getDebtsale();
                                            t6 += info1.getDebtnet();
%>
                                        <tr>
                                            <td rowspan="2"><%= info1.getDate() != null ? other.changeMonthShort(info1.getDate()) : "" %></td>
                                            <td>Equity</td>
                                            <td><%= other.getDecimalTwoDigit(info1.getEquitypurchase(), 2) %></td>
                                            <td><%= other.getDecimalTwoDigit(info1.getEquitysale(), 2) %></td>
                                            <td><%= other.getDecimalTwoDigit(info1.getEquitynet(), 2) %></td>
                                        </tr>
                                        <tr>
                                            <td>Debt</td>
                                            <td><%= other.getDecimalTwoDigit(info1.getDebtpurchase(), 2) %></td>
                                            <td><%= other.getDecimalTwoDigit(info1.getDebtsale(), 2) %></td>
                                            <td><%= other.getDecimalTwoDigit(info1.getDebtnet(), 2) %></td>
                                        </tr>
<%
                                        info1 = null;
                                        }
                                    }
%>
                                    <tr>
                                        <td rowspan="2">Total</td>
                                        <td>Equity</td>
                                        <td><%= other.getDecimalTwoDigit(t1, 3) %></td>
                                        <td><%= other.getDecimalTwoDigit(t2, 3) %></td>
                                        <td><%= other.getDecimalTwoDigit(t3, 3) %></td>
                                    </tr>
                                    <tr>
                                        <td>Debt</td>
                                        <td><%= other.getDecimalTwoDigit(t4, 3) %></td>
                                        <td><%= other.getDecimalTwoDigit(t5, 3) %></td>
                                        <td><%= other.getDecimalTwoDigit(t6, 3) %></td>
                                    </tr>
                                    <tr>
                                        <td colspan="6">The above report is compiled on the basis of reports submitted to SEBI by custodians on <%=date%>
                                            and constitutes trades conducted by Mutual Funds on and upto the previous trading day.
                                        </td>
                                    </tr>
<%
                                }
%>
                            </tbody>
                        </table>
                        <div class="org-main">
                            <div class="org"><p class="statistics-para">
                                Discrepancies in total figures, if any, are due to rounding off
                            </p><br/></div>
                        </div>
                    </div>
                </div>
<%
                }
                if(total2 > 0)
                {
%>
                <div class="clear"></div>
                <div class="org-strong">
                    <strong>Daily Trends in Mutual Funds Derivative Trades on <%=other.changeMonthShort(date)%></strong>
                </div>
                <div class="portlet purple">
                    <div class="org-table-1">
                        <table class="table table-striped table-bordered table-hover background statistics-table" >
                            <thead>
                                <tr>
                                    <th width="15%" rowspan="2" widtd="10%">Trading Date</th>
                                    <th width="17%" rowspan="2" widtd="13%">Derivative Products</th>
                                    <th colspan="2">Buy</th>
                                    <th colspan="2">Sell</th>
                                    <th colspan="2">Open Interest at the end of the date
                                </tr>
                                <tr>
                                    <td><strong>No. of Contracts</strong></td>
                                    <td><strong>Amount in Crore</strong></td>
                                    <td><strong>No. of Contracts</strong></td>
                                    <td><strong>Amount in Crore</strong></td>
                                    <td><strong>No. of Contracts</strong></td>
                                    <td><strong>Amount in Crore</strong></td>
                                </tr>
                            </thead>
                            <tbody>
<%
                            if(total2 > 0)
                            {
                                String newDate = "", dt = "";
                                for(int i = 0; i < total2; i++)
                                {
                                    OtherInfo info1 = (OtherInfo) list2.get(i);
                                    if(info1 != null)
                                    {
                                        date = info1.getDate() != null ? info1.getDate() : "";
                                        if (newDate.equals(date))
                                            dt = "";
                                        else
                                        {
                                            dt = info1.getDate() != null ? info1.getDate() : "";
                                            newDate = dt;
                                        }
%>
                                        <tr>
                                            <% if(!dt.equals("")) { %><td rowspan="5" widtd="10%"><%= other.changeMonthShort(dt) %></td><% } %>
                                            <td width="13%"><%= info1.getDtype() != null ? info1.getDtype() : "" %></td>
                                            <td><%= info1.getBuyno() %></td>
                                            <td><%= other.getDecimalTwoDigit(info1.getBuyvalue(), 2) %></td>
                                            <td><%= info1.getSellno() %></td>
                                            <td><%= other.getDecimalTwoDigit(info1.getSellvalue(), 2) %></td>
                                            <td><%= info1.getOpenno() %></td>
                                            <td><%= other.getDecimalTwoDigit(info1.getOpenvalue(), 2) %></td>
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
                <div class="org-benchmark stat">
                    <h4>The above report is compiled on the basis of reports submitted to SEBI by NSE and BSE
                        on <%=other.changeMonthShort(date)%> and constitutes Mutual Funds trading / position of the same trading day.
                    </h4>
                </div>
<%
                }
%>
            </section>
        </div>
    </div>
</div>
<div class="clearfix"></div>
<div id="footer-aside">
    <script type="text/javascript" src="<%=websitePath%>js/footer.js"></script>
</div>
<%@include file ="../logindiv.jsp"%>
<script type="text/javascript" src="<%=websitePathcommon%>js/jquery-2.2.4.min.js"></script>
<script type="text/javascript" src="<%=websitePathcommon%>js/jquery.min.js"></script>
<script type="text/javascript" src="<%=websitePathcommon%>js/b_min.js"></script>
<script type="text/javascript" src="<%=websitePathcommon%>js/webslidemenu1.js"></script>
<script type="text/javascript" src="<%=websitePathcommon%>js/jquery-1.7.1.min.js"></script>
<script type="text/javascript" src="<%=websitePathcommon%>js/sticky.js"></script>
<script type="text/javascript" src="<%=websitePathcommon%>js/custom.js"></script>
<script type="text/javascript" src="<%=websitePathcommon%>js/right-sidemenu.js"></script>
<script type="text/javascript" src="<%=websitePathcommon%>js/jquery.flexslider.js"></script>
<script type='text/javascript' src="<%=websitePathcommon%>js/date_picker1.js"></script>
<script type='text/javascript' src="<%=websitePathcommon%>js/date_picker2.js"></script>
<script type="text/javascript" src="<%=websitePathcommon%>js/front-end.js"></script>
<script type="text/javascript" src="<%=websitePathcommon%>js/jflickrfeed.min.js"></script>
<script type="text/javascript" src="<%=websitePathcommon%>js/cufon-yui.js"></script>
<script type="text/javascript" src="<%=websitePathcommon%>js/jquery.carouFredSel-5.6.1.js"></script>
<script type="text/javascript" src="<%=websitePathcommon%>js/kendo.web.min.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
<script type="text/javascript" src="<%=websitePathcommon%>js/emailtofriend.js"></script>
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