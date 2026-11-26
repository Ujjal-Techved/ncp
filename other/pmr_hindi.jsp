<%@page language="java"%>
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
    ArrayList list3 = null;
    ArrayList list4 = null;
    ArrayList list5 = null;
    ArrayList list6 = null;
    int total1  = 0, total2 = 0, total3 = 0, total4 = 0, total5 = 0, total6 = 0;
    String websitePath = other.getMainPath("hindi_website_add_path");
    String websitePathcommon = other.getMainPath("website_path");
    if(request.getAttribute("LIST1") != null)
        list1 = (ArrayList) request.getAttribute("LIST1");
    if(request.getAttribute("LIST2") != null)
        list2 = (ArrayList) request.getAttribute("LIST2");
    if(request.getAttribute("LIST3") != null)
        list3 = (ArrayList) request.getAttribute("LIST3");
    if(request.getAttribute("LIST4") != null)
        list4 = (ArrayList) request.getAttribute("LIST4");
    if(request.getAttribute("LIST5") != null)
        list5 = (ArrayList) request.getAttribute("LIST5");
    if(request.getAttribute("LIST6") != null)
        list6 = (ArrayList) request.getAttribute("LIST6");
    if(list1 != null)
        total1 = list1.size();
    if(list2 != null)
        total2 = list2.size();
    if(list3 != null)
        total3 = list3.size();
    if(list4 != null)
        total4 = list4.size();
    if(list5 != null)
        total5 = list5.size();
    if(list6 != null)
        total6 = list6.size();
%>
<head>
    <meta charset="utf-8" />
    <meta name="lang" content="hi" />
    <%@page pageEncoding="UTF-8" %>
    <title>सेबी | Portfolio Manager Monthly Report</title>
    <meta name="title" content = "सेबी | Portfolio Manager Monthly Report" />
    <meta name="description" content = "भारतीय प्रतिभूति और विनिमय बोर्ड (सेबी) की उद्देशिका में सेबी के मूल कार्यों का उल्लेख इस प्रकार है - प्रतिभूतियों (सिक्यूरिटीज़) में निवेश करने वाले निवेशकों के हितों का संरक्षण करना, प्रतिभूति बाजार (सिक्यूरिटीज़ मार्केट) के विकास का उन्नयन करना तथा उसे विनियमित करना और उससे संबंधित या उसके आनुषंगिक विषयों का प्रावधान करना ।" />
    <meta name="keywords" content = "भारतीय प्रतिभूति और विनिमय बोर्ड, सेबी " />
    <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <link rel="shortcut icon" href="<%=websitePathcommon%>images/icons/sebi-icon.png" type="text/css" media="all">
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
    <link rel="stylesheet" href="<%=websitePathcommon%>fonts/fonts.css" type="text/css" />
	<link rel="stylesheet" href="<%=websitePathcommon%>css/reset.css" type="text/css" media="all" />
	<link rel="stylesheet" href="<%=websitePathcommon%>css/style.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePathcommon%>css/search.css" type="text/css" media="all" />
	<link rel="stylesheet" href="<%=websitePathcommon%>css/modal.css" type="text/css" />
    <link rel="stylesheet" href="<%=websitePathcommon%>css/bootstrap.min1.css" type="text/css" media="all" />
	<link rel="stylesheet" href="<%=websitePathcommon%>css/webslidemenu.css" type="text/css" media="all" />
	<link rel="stylesheet" href="<%=websitePathcommon%>css/responsive.css" type="text/css" media="all" />
	<script type="text/javascript" src="<%=websitePathcommon%>js/common.js"></script>
	<script type="text/javascript" src="<%=websitePath%>js/commonsite.js"></script>    
    <script type="text/javascript" src="<%=websitePathcommon%>js/search.js"></script>
    <!--[if IE 7]><link rel="stylesheet" href="<%=websitePath%>css/ie7.css" type="text/css" media="all" /><![endif]-->
    <!-- Javascript	================================================== -->
    <!--[if lt IE 9]>
    <script src="<%=websitePath%>js/html5.js"></script>
    <script src="<%=websitePath%>js/css3-mediaqueries.js"></script>
    <link rel="stylesheet" href="<%=websitePath%>css/ie.css" type="text/css" media="all" />
    <![endif]-->
    <script type="text/javascript">
        function checkPMR()
        {
            if(document.otherForm.pmrId.value == "")
            {
                alert("Please select company name.");
                document.otherForm.pmrId.focus();
                return false;
            }
            if(document.otherForm.year.value == "")
            {
                alert("Please select year.");
                document.otherForm.year.focus();
                return false;
            }
            if(document.otherForm.month.value == "")
            {
                alert("Please select month.");
                document.otherForm.month.focus();
                return false;
            }
            return true;
        }
        function getPMR()
        {
            if(checkPMR())
            {
                document.otherForm.action = "/sebiweb/other/OtherAction.do?doPmrHindi=yes";
                document.otherForm.submit();
            }
        }
    </script>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
<body id="mainContainer">
<html:form action="/other/OtherAction.do" onsubmit="return false;" styleClass="form-horizontal">
<html:hidden property="currdate" />
<%@include file ="../header.jsp"%>
<div class="wrapper clearfix" id="main-content" role="main">    
        <nav class="cfc-main-header" aria-label="Breadcrumb">
            <ol class="cfc-breadcrumb">
                <li><a href="<%=websitePath%>index.html" class="breadcrum-action" title="Home"> मुख पृष्ठ </a> </li>
                <li>&raquo;</li>
                <li><a href="<%=websitePath%>statistics/statistics.html" title=" सांख्यिकी "> सांख्यिकी </a></li>
                <li>&raquo;</li>
                <li class="active_page" style="padding-left:8px;">Portfolio Manager Monthly Report</li>
            </ol>
        </nav>
        <div id="member-wrapper" class="clearfix" style="background-color:#fff;">
            <section class="inner-box clearfix">
                <h1>Portfolio Manager Monthly Report
                </h1>
                <div class="social-share-btn">
                    <script type="text/javascript" src="<%=websitePath%>js/sharenew.js"></script>
                </div>
                <div class="clearfix"></div>
                <div class="main_section mirsd-section">
                    <h3 class="title_name">
                        <a class="arrows font-green accordion_up user_module search-btn" href="javascript:expand_collapse_search('2');" role="button" aria-expanded="true" aria-controls="2">
                            <span class="font-green panel-title">Search</span>
                            <span id="2_search" aria-hidden="true">▼</span>
                        </a>
                    </h3>
                    <div id="2" class="committee-search" style="display: block;">
                        <div class="dd_area portfolio-search">
                            <html:select property="pmrId" styleClass="f_control">                                               
                                <html:optionsCollection filter="true" property="pmrids" value="clienttype" label="total">
                                </html:optionsCollection>
                            </html:select>
                        </div>                        
                        <div class="dd_area">
                            <html:select property="year" styleClass="f_control">                                               
                                <html:optionsCollection filter="true" property="years" value="clienttype" label="total">
                                </html:optionsCollection>
                            </html:select>
                        </div>                        
                        <div class="dd_area">
                            <html:select property="month" styleClass="f_control">
                                <html:option value="">-- Select month -- </html:option>
                                <html:option value="1">January</html:option>
                                <html:option value="2">February</html:option>
                                <html:option value="3">March</html:option>
                                <html:option value="4">April</html:option>
                                <html:option value="5">May</html:option>
                                <html:option value="6">June</html:option>
                                <html:option value="7">July</html:option>
                                <html:option value="8">August</html:option>
                                <html:option value="9">September</html:option>
                                <html:option value="10">October</html:option>
                                <html:option value="11">November</html:option>
                                <html:option value="12">December</html:option>
                            </html:select>
                        </div>
                        <div>
							<div class="go_area go-area"><a class="go-search go_search" href="javascript: getPMR();" title="Go">Go</a></div>
						</div>
                    </div>
                </div>
<%
                if(total1 > 0)
                {
%>                
                <div class="org-strong"> <strong>PORTFOLIO MANAGER REPORT - <c:out value="${requestScope.PMRNAME}" /><br/>
                    (Data is available from January 2013 onwards)<br/><br/>
                    Discretionary Services </strong> 
                </div>
                <div class="portlet purple">
                    <div class="org-table-1">
                        <table class="table table-striped table-bordered table-hover background statistics-table">
                            <thead>
                                <tr>
                                    <th width="11%">S.No.</th>
                                    <th width="12%">Types of Clients</th>
                                    <th width="12%">No of Investors</th>
                                    <th colspan="8">Net Assets under management as on (month ended : <c:out value="${requestScope.MY}" />)</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td rowspan="3">&nbsp;</td>
                                    <td rowspan="3">&nbsp;</td>
                                    <td rowspan="3">&nbsp;</td>
                                    <td width="18%" colspan="2"><strong>Equity</strong></td>
                                    <td width="14%" colspan="2"><strong>Debt</strong></td>
                                    <td width="8%"><strong>Equity Derivative</strong></td>
                                    <td width="9%"><strong>Mutual Funds</strong></td>
                                    <td width="8%"><strong>Others</strong></td>
                                    <td width="8%"><strong>Total</strong></td>
                                </tr>
                                <tr>
                                    <td><strong>Listed</strong></td>
                                    <td><strong>Unlisted</strong></td>
                                    <td><strong>Plain Debt</strong></td>
                                    <td><strong>Stru. Debt</strong></td>
                                    <td colspan="4">&nbsp;</td>
                                </tr>
                                <tr>
                                    <td colspan="8"><center><strong>(Rs. In Crores)</strong></center></td>
                                </tr>
                                <c:forEach items="${LIST1}" var="obj" varStatus="loopStatus">
                                    <tr>
                                        <td width="48" align="center"><c:out value="${loopStatus.index+1}" /></td>
                                        <td width="82" align="left"><c:out value="${obj.clienttype}"/></td>
                                        <td width="72" align=right"><c:out value="${obj.investorno}"/></td>
                                        <td width="50" align=right"><c:out value="${obj.equitylisted}"/></td>
                                        <td width="64" align=right"><c:out value="${obj.equityunlisted}"/></td>
                                        <td width="43" align=right"><c:out value="${obj.debt}"/></td>
                                        <td width="43" align=right"><c:out value="${obj.structureddebt}"/></td>
                                        <td width="75" align=right"><c:out value="${obj.equityderi}"/></td>
                                        <td width="62" align=right"><c:out value="${obj.mfval}"/></td>
                                        <td width="55" align=right"><c:out value="${obj.others}"/></td>
                                        <td width="45" align=right"><c:out value="${obj.total}"/></td>
                                    </tr>                                    
                                </c:forEach>    
                            </tbody>
                        </table>
                    </div>
                </div><br/>
<%
                }
                if(total5 > 0)
                {
%>
                <div class="org-strong"><strong>Particulars</strong> </div>
                    <div class="portlet purple">
                        <div class="org-table-1">
                            <table class="table table-striped table-bordered table-hover background statistics-table">
                                <thead>
                                    <tr>
                                        <th width="20%">Gross Sales in the month (amount in crores) Gross Purchases in the month </th>
                                        <th width="20%">Gross Purchases in the month (amount in crores)</th>
                                        <th width="20%">Portfolio Turnover Ratio (Cumulative Purchases / Funds under Portfolio)</th>
                                        <th width="20%">Performance of Portfolio manager as on month end in % (On weighted averate basis for all clients)</th>
                                        <th width="20%">Value of Assets managed under PF /EPFO (if any)(amount in crores)</th>
                                    </tr>
                                </thead>
                                <tbody>
                                <c:forEach items="${LIST5}" var="obj" varStatus="loopStatus">
                                    <tr>                                        
                                        <td><c:out value="${obj.grosssales}"/></td>
                                        <td><c:out value="${obj.grosspur}"/></td>
                                        <td><c:out value="${obj.turnoverratio}"/></td>
                                        <td><c:out value="${obj.pmperformance}"/></td>
                                        <td><c:out value="${obj.assetvalue}"/></td>
                                    </tr>                                    
                                </c:forEach>    
                            </tbody>
                        </table>
                    </div>
                </div><br/>
<%
                }   
                if(total2 > 0)
                {
%>
                <div class="org-strong"><strong>Non-Discretionary Services</strong> </div>
                    <div class="portlet purple">
                        <div class="org-table-1">
                            <table class="table table-striped table-bordered table-hover background statistics-table">
                                <thead>
                                    <tr>
                                        <th width="11%">S.No.</th>
                                        <th width="12%">Types of Clients</th>
                                        <th width="12%">No of Investors</th>
                                        <th colspan="8">Net Assets under management as on (month ended : <c:out value="${requestScope.PMRNAME}" />)</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td rowspan="3">&nbsp;</td>
                                        <td rowspan="3">&nbsp;</td>
                                        <td rowspan="3">&nbsp;</td>
                                        <td width="18%" colspan="2"><strong>Equity</strong></td>
                                        <td width="14%" colspan="2"><strong>Debt</strong></td>
                                        <td width="8%"><strong>Equity Derivative</strong></td>
                                        <td width="9%"><strong>Mutual Funds</strong></td>
                                        <td width="8%"><strong>Others</strong></td>
                                        <td width="8%"><strong>Total</strong></td>
                                    </tr>
                                    <tr>
                                        <td><strong>Listed</strong></td>
                                        <td><strong>Unlisted</strong></td>
                                        <td><strong>Plain Debt</strong></td>
                                        <td><strong>Stru. Debt</strong></td>
                                        <td colspan="4">&nbsp;</td>
                                    </tr>
                                    <tr>
                                        <td colspan="8"><center><strong>(Rs. In Crores)</strong></center></td>
                                    </tr>
                                    <c:forEach items="${LIST2}" var="obj" varStatus="loopStatus">
                                        <tr>
                                            <td width="48" align="center"><c:out value="${loopStatus.index+1}" /></td>
                                            <td width="82" align="left"><c:out value="${obj.clienttype}"/></td>
                                            <td width="72" align=right"><c:out value="${obj.investorno}"/></td>
                                            <td width="50" align=right"><c:out value="${obj.equitylisted}"/></td>
                                            <td width="64" align=right"><c:out value="${obj.equityunlisted}"/></td>
                                            <td width="43" align=right"><c:out value="${obj.debt}"/></td>
                                            <td width="43" align=right"><c:out value="${obj.structureddebt}"/></td>
                                            <td width="75" align=right"><c:out value="${obj.equityderi}"/></td>
                                            <td width="62" align=right"><c:out value="${obj.mfval}"/></td>
                                            <td width="55" align=right"><c:out value="${obj.others}"/></td>
                                            <td width="45" align=right"><c:out value="${obj.total}"/></td>
                                        </tr>                                   
                                    </c:forEach>    
                                </tbody>
                            </table>
                        </div>
                    </div><br/>
<%
                }
                if(total6 > 0)
                {
%>
                <div class="org-strong"><strong>Particulars</strong> </div>
                <div class="portlet purple">
                    <div class="org-table-1">
                        <table class="table table-striped table-bordered table-hover background statistics-table">
                            <thead>
                                <tr>
                                    <th width="20%">Gross Sales in the month (amount in crores) Gross Purchases in the month </th>
                                    <th width="20%">Gross Purchases in the month (amount in crores)</th>
                                    <th width="20%">Portfolio Turnover Ratio (Cumulative Purchases / Funds under Portfolio)</th>
                                    <th width="20%">Performance of Portfolio manager as on month end in % (On weighted averate basis for all clients)</th>
                                    <th width="20%">Value of Assets managed under PF /EPFO (if any)(amount in crores)</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${LIST6}" var="obj" varStatus="loopStatus">
                                    <tr>                                        
                                        <td><c:out value="${obj.grosssales}"/></td>
                                        <td><c:out value="${obj.grosspur}"/></td>
                                        <td><c:out value="${obj.turnoverratio}"/></td>
                                        <td><c:out value="${obj.pmperformance}"/></td>
                                        <td><c:out value="${obj.assetvalue}"/></td>
                                    </tr>                                    
                                </c:forEach>    
                            </tbody>
                        </table>
                    </div>
                </div><br/>
<%
                }   
                if(total4 > 0)
                {
%>
                <div class="org-strong"><strong>Advisory Services</strong> </div>
                    <div class="portlet purple">
                        <div class="org-table-1">
                            <table class="table table-striped table-bordered table-hover background statistics-table">
                                <thead>
                                    <tr>
                                        <th width="7%">S.No</th>
                                        <th width="69%">Advisory Business</th>
                                        <th width="24%">Total</th>
                                    </tr>
                                </thead>
                                <tbody>
                                <c:forEach items="${LIST4}" var="obj" varStatus="loopStatus">
                                    <tr>
                                        <td><c:out value="${loopStatus.index+1}" /></td>
                                        <td><c:out value="${obj.clienttype}"/></td>
                                        <td><c:out value="${obj.total}"/></td>
                                    </tr>                                    
                                </c:forEach>    
                            </tbody>
                        </table>
                    </div>
                </div><br/>
<%
                } 
                if(total3 > 0)
                {
%>
                <div class="org-strong"><strong>Complaints</strong> </div>
                    <div class="portlet purple">
                        <div class="org-table-1">
                            <table class="table table-striped table-bordered table-hover background statistics-table">
                                <thead>
                                    <tr>
                                        <th width="7%">S.No</th>
                                        <th width="25%">Type of Clients</th>
                                        <th width="17%">Total No of Complaints Pending at the beginning of the month</th>
                                        <th width="17%">No.of complaints Received during the month</th>
                                        <th width="17%">No.of complaints resolved during the month</th>
                                        <th width="17%">No.of complaints Pending at the end of the month</th>
                                    </tr>
                                </thead>
                                <tbody>
                                <c:forEach items="${LIST3}" var="obj" varStatus="loopStatus">
                                    <tr>
                                        <td><c:out value="${loopStatus.index+1}" /></td>
                                        <td><c:out value="${obj.clienttype}"/></td>
                                        <td><c:out value="${obj.compstrt}"/></td>                                        
                                        <td><c:out value="${obj.comprecd}"/></td>
                                        <td><c:out value="${obj.compreso}"/></td>
                                        <td><c:out value="${obj.comppend}"/></td>
                                    </tr>                                    
                                </c:forEach>    
                                </tbody>
                            </table>
                        </div>
                    </div><br/>                
<%
                } 
%>
                <br/>
                    <div class="org-benchmark stat">						
                        <h4><strong>Disclaimer:</strong> The performance of the PM has not been approved or recommended by 
                        SEBI nor SEBI certifies the accuracy or adequacy of the Monthly Report. The monthly report of the 
                        Portfolio Manager (PM) has been prepared by the individual Portfolio Manager as required by SEBI 
                        circular on " Monthly reporting by Portfolio Managers" dated October 08, 2010 and filed with SEBI. 
                        The monthly report, inter-alia, contains 'performance of the PM during the month'. It may be noted 
                        that the relationship between the PM and the client is contractual in nature and the PM mainly 
                        provides customized service taking into consideration the need of customers, their preferences, 
                        risk profiling, suitability etc. Further, no pooling is allowed and no units are issued as in the 
                        case Mutual fund. Therefore, the performance of one portfolio manager may not be comparable 
                        with the performance of another.</h4>
                    </div>
            </section>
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
<script type="text/javascript" src="<%=websitePathcommon%>js/date_picker1.js"></script>
<script type="text/javascript" src="<%=websitePathcommon%>js/date_picker2.js"></script>
<script type="text/javascript" src="<%=websitePathcommon%>js/front-end.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/emailtofriend.js"></script>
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
    request.removeAttribute("PMRNAME");
    request.removeAttribute("MY");
    request.removeAttribute("LIST1");
    request.removeAttribute("List2");
    request.removeAttribute("List3");
    request.removeAttribute("List4");
    request.removeAttribute("List5");
    request.removeAttribute("List6");
}
%>
</html>