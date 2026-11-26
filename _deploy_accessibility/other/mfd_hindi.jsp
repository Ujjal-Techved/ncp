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
    int total1  = 0, total2 = 0, type = 0;
    String date = "", date2 = "", title = "";
    String websitePath = other.getMainPath("hindi_website_add_path");
    String websitePathcommon = other.getMainPath("website_path");
    if(session.getAttribute("LIST1HINDI") != null)
        list1 = (ArrayList) session.getAttribute("LIST1HINDI");
    if(session.getAttribute("LIST2HINDI") != null)
        list2 = (ArrayList) session.getAttribute("LIST2HINDI");
    if(session.getAttribute("TYPEHINDI") != null)
        type = Integer.parseInt((String) session.getAttribute("TYPEHINDI"));
    total1 = list1.size();
    total2 = list2.size();
    if(total1 > 0)
    {
        OtherInfo binfo = (OtherInfo) list1.get(total1-1);
        if(binfo != null)
            date = binfo.getDate() != null ? binfo.getDate() : "";
    }
    if(total2 > 0)
    {
        OtherInfo binfo = (OtherInfo) list2.get(total2-1);
        if(binfo != null)
            date2 = binfo.getDate() != null ? binfo.getDate() : "";
    }
    if(date.equals(""))
        date = other.currDateMF();
    if(date2.equals(""))
        date2 = date;
    if(type == 1)
        title = "Mutual Funds as on " + date;
    else if(type == 2)
        title = "Mutual Funds as on " + date;
%>
<head>
    <meta charset="utf-8" />
    <meta name="lang" content="hi" />
    <%@page pageEncoding="UTF-8" %>
    <title>सेबी | <%= title %></title>
    <meta name="title" content = "सेबी | <%= title %>" />
    <meta name="description" content = "भारतीय प्रतिभूति और विनिमय बोर्ड (सेबी) की उद्देशिका में सेबी के मूल कार्यों का उल्लेख इस प्रकार है - प्रतिभूतियों (सिक्यूरिटीज़) में निवेश करने वाले निवेशकों के हितों का संरक्षण करना, प्रतिभूति बाजार (सिक्यूरिटीज़ मार्केट) के विकास का उन्नयन करना तथा उसे विनियमित करना और उससे संबंधित या उसके आनुषंगिक विषयों का प्रावधान करना ।" />
    <meta name="keywords" content = "भारतीय प्रतिभूति और विनिमय बोर्ड, सेबी " />
    <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <link rel="shortcut icon" href="/images/icons/sebi-icon.png" type="text/css" media="all" />
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
    <meta content="width=device-width, initial-scale=1" name="viewport" />
    <link rel="stylesheet" href="<%=websitePathcommon%>fonts/fonts.css" type="text/css">
    <link rel="stylesheet" href="<%=websitePathcommon%>css/reset.css" type="text/css" media="all"/>
    <link rel="stylesheet" href="<%=websitePath%>css/style.css" type="text/css" media="all"/>
    <link rel="stylesheet" href="/css/modal.css"/>
    <link rel="stylesheet" href="<%=websitePathcommon%>css/bootstrap.min1.css"/>
    <link rel="stylesheet" href="<%=websitePathcommon%>css/webslidemenu.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePathcommon%>css/flexslider.css" type="text/css" media="screen" />
    <link rel="stylesheet" href="<%=websitePathcommon%>css/responsive.css" type="text/css" media="all"/>
    <!--[if IE 7]><link rel="stylesheet" href="<%=websitePathcommon%>css/ie7.css" type="text/css" media="all" /><![endif]-->
    <!-- Javascript	================================================== -->
    <!--[if lt IE 9]>
    <script src="<%=websitePathcommon%>js/html5.js"></script>
    <script src="<%=websitePathcommon%>js/css3-mediaqueries.js"></script>
    <link rel="stylesheet" href="<%=websitePathcommon%>css/ie.css" type="text/css" media="all" />
    <![endif]-->    
    <script type="text/javascript" src="<%=websitePathcommon%>js/common.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/commonsite.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/other.js"></script>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
<body id="mainContainer">
<html:form action="/other/OtherAction.do" onsubmit="return false;" styleClass="form-horizontal">
<%@include file ="../header.jsp"%>
<div class="wrapper clearfix" id="main-content" role="main">
    <div class="two-forth">
        <nav class="cfc-main-header" aria-label="Breadcrumb">
            <ol class="cfc-breadcrumb">
                <li><a href="<%=websitePath%>index.html" class="breadcrum-action" title="Home">  मुख पृष्ठ  </a> </li>
                <li>&raquo;</li>
                <li><a href="<%=websitePath%>statistics/statistics.html" title="Statistics">  सांख्यिकी  </a></li>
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
<%
                if(total1 > 0)
                {
%>
                <div class="org-main">
                    <div class="org">
                        <p><strong>Trends in Transactions on Stock Exchanges by Mutual Funds (as on <%=other.changeMonthShort(date)%>)<br/>
                            (Provisional and subject to revision) April 2007
                        </strong>
                        </p>
                    </div>
                </div>
                <div class="clearfix"></div>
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
                                    if(type == 2)
                                    {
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
<%
                                    }
%>
                                    <tr>
                                        <td colspan="6">The above report is compiled on the basis of reports submitted to SEBI by custodians on	<%= date %>
                                            and constitutes trades conducted by Mutual Funds.
                                        </td>
                                    </tr>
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
%>
                <div class="org-strong">
                    <strong>Trends in Transactions on Stock Exchanges by Mutual Funds (since January 2000)</strong>
                </div>
                <div class="portlet purple">
                    <div class="org-table-1">
                        <table class="table table-striped table-bordered table-hover background statistics-table" >
                            <thead>
                                <tr>
                                    <th width="18%">Period</th>
                                    <th width="11%">Debt/Equity</th>
                                    <th width="26%">Gross Purchases(Rs Crore)</th>
                                    <th width="21%">Gross Sales(Rs Crore)</th>
                                    <th width="24%">Net Investment (Rs Crore)</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td rowspan="2">April 2008-Mar 2009</td>
                                    <td>Equity</td>
                                    <td>144068</td>
                                    <td>137085</td>
                                    <td>6983</td>
                                </tr>
                                <tr>
                                    <td>Debt</td>
                                    <td>327744</td>
                                    <td>245942</td>
                                    <td>81803</td>
                                </tr>
                                <tr>
                                    <td rowspan="2">April 2007-Mar 2008</td>
                                    <td>Equity</td>
                                    <td>217578</td>
                                    <td>201274</td>
                                    <td>16306</td>
                                </tr>
                                <tr>
                                    <td>Debt</td>
                                    <td>298605</td>
                                    <td>224816</td>
                                    <td>73790</td>
                                </tr>
                                <tr>
                                    <td rowspan="2">April 2006-Mar 2007</td>
                                    <td>Equity</td>
                                    <td>135948.16</td>
                                    <td>126885.82</td>
                                    <td>9062.34</td>
                                </tr>
                                <tr>
                                    <td>Debt</td>
                                    <td>153733.05</td>
                                    <td>101189.59</td>
                                    <td>52543.46</td>
                                </tr>
                                <tr>
                                    <td rowspan="2">April 2005-Mar 2006</td>
                                    <td>Equity</td>
                                    <td>100435.90</td>
                                    <td>86133.70</td>
                                    <td>14302.20</td>
                                </tr>
                                <tr>
                                    <td>Debt</td>
                                    <td>109804.91</td>
                                    <td>73003.67</td>
                                    <td>36801.24</td>
                                </tr>
                                <tr>
                                    <td rowspan="2">April 2004-Mar 2005</td>
                                    <td>Equity</td>
                                    <td>45045.25</td>
                                    <td>44597.23</td>
                                    <td>448.02</td>
                                </tr>
                                <tr>
                                    <td>Debt</td>
                                    <td>62186.46</td>
                                    <td>45199.17</td>
                                    <td>16987.29</td>
                                </tr>
                                <tr>
                                    <td rowspan="2">April 2003-Mar 2004</td>
                                    <td>Equity</td>
                                    <td>36663.58</td>
                                    <td>35355.67</td>
                                    <td>1307.91</td>
                                </tr>
                                <tr>
                                    <td>Debt</td>
                                    <td>63169.93</td>
                                    <td>40469.18</td>
                                    <td>22700.75</td>
                                </tr>
                                <tr>
                                    <td rowspan="2">April 2002-Mar 2003</td>
                                    <td>Equity</td>
                                    <td>14520.89</td>
                                    <td>16587.59</td>
                                    <td>-2066.70</td>
                                </tr>
                                <tr>
                                    <td>Debt</td>
                                    <td>46663.83</td>
                                    <td>34059.41</td>
                                    <td>12604.42</td>
                                </tr>
                                <tr>
                                    <td rowspan="2">April 2001-Mar 2002</td>
                                    <td>Equity</td>
                                    <td>12098.11</td>
                                    <td>15893.99</td>
                                    <td>-3795.88</td>
                                </tr>
                                <tr>
                                    <td>Debt</td>
                                    <td>33583.64</td>
                                    <td>22624.42</td>
                                    <td>10959.22</td>
                                </tr>
                                <tr>
                                    <td rowspan="2">April 2000-Mar 2001</td>
                                    <td>Equity</td>
                                    <td>11375.78</td>
                                    <td>20142.76</td>
                                    <td>-2766.98</td>
                                </tr>
                                <tr>
                                    <td>Debt</td>
                                    <td>13512.17</td>
                                    <td>8488.68</td>
                                    <td>5023.49</td>
                                </tr>
                                <tr>
                                    <td rowspan="2">Jan 2000-Mar 2000</td>
                                    <td>Equity</td>
                                    <td>11070.54</td>
                                    <td>11492.19</td>
                                    <td>-421.65</td>
                                </tr>
                                <tr>
                                    <td>Debt</td>
                                    <td>2764.72</td>
                                    <td>1864.29</td>
                                    <td>900.43</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
<%
                if(total2 > 0)
                {
%>
                <div class="org-strong">
                    <strong>Daily Trends in Mutual Funds Derivative Trades on <%=other.changeMonthShort(date2)%></strong>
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
%>
                            </tbody>
                        </table>
                    </div>
                </div>
<%
                }
%>
                <div class="org-benchmark stat">
                    <h4>The above report is compiled on the basis of reports submitted to SEBI by NSE and BSE on <%=other.changeMonthShort(date2)%> and constitutes
                        Mutual Funds trading / position of the same trading day.
                    </h4>
                </div>
            </section>
        </div>
    </div>
</div>
<div class="clearfix"></div>
<div id="footer-aside">
    <script type="text/javascript" src="<%=websitePath%>js/footer.js"></script>
</div>
<%@include file ="../logindiv.jsp"%>
<script type='text/javascript' src="<%=websitePathcommon%>js/jquery-2.2.4.min.js"></script>
<script type='text/javascript' src="<%=websitePathcommon%>js/jquery.min.js"></script>
<script type='text/javascript' src="<%=websitePathcommon%>js/b_min.js"></script>
<script type="text/javascript" src="<%=websitePathcommon%>js/webslidemenu1.js"></script>
<script type="text/javascript" src="<%=websitePathcommon%>js/jquery-1.7.1.min.js"></script>
<script type="text/javascript" src="<%=websitePathcommon%>js/sticky.js"></script>
<script type="text/javascript" src="<%=websitePathcommon%>js/custom.js"></script>
<script type="text/javascript" src="<%=websitePathcommon%>js/jquery.flexslider.js"></script>
<script type="text/javascript" src="<%=websitePathcommon%>js/cufon-yui.js"></script>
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