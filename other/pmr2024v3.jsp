<%@page language="java"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.LinkedHashMap"%>
<%@page import="java.io.File"%>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="com.web.sebiweb.other.OtherInfo" %>
<%@page import="com.web.sebiweb.other.PMSInfo" %>
<jsp:useBean id="other" class="com.web.sebiweb.other.Other" scope="page"/>
<!DOCTYPE html>
<html lang="en">
    <%
    try
    {    
        ArrayList list1 = null;
        ArrayList list2 = null;
        ArrayList list3 = null;
        ArrayList list4 = null;
        ArrayList list5 = null;
        ArrayList list6 = null;
        ArrayList list7 = null;
        ArrayList list8 = null;
        ArrayList list9 = null;
        ArrayList list10 = null;
        ArrayList list11 = null;
        ArrayList list12 = null;
        ArrayList list13 = null;
        ArrayList list14 = null;
        ArrayList list15 = null;
        ArrayList list16 = null;
        Map<String,ArrayList> map17 = null;
        ArrayList list17 = null;
        ArrayList list17_2 = null;
        ArrayList list18 = null;
        ArrayList list19 = null;
        ArrayList list20 = null;
        ArrayList list24 = null;
        String strategy = null;
        int total1  = 0, total2 = 0, total3 = 0, total4 = 0, total5 = 0, total6 = 0, total7 = 0;
        int total8 = 0, total9 = 0, total10 = 0, total11 = 0,total12 = 0, total13 = 0, total14 = 0, total15 = 0,total16 = 0 ;
        int total17 = 0, total17_2 = 0,total18 = 0, total19 = 0, total20 = 0, total24 = 0; 
        String websitePath = other.getMainPath("website_path");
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
        if(request.getAttribute("LIST7") != null)
            list7 = (ArrayList) request.getAttribute("LIST7");
        if(request.getAttribute("LIST8") != null)
            list8 = (ArrayList) request.getAttribute("LIST8");
        if(request.getAttribute("LIST9") != null)
            list9 = (ArrayList) request.getAttribute("LIST9");
        if(request.getAttribute("LIST10") != null)
            list10 = (ArrayList) request.getAttribute("LIST10");
        if(request.getAttribute("LIST11") != null)
            list11 = (ArrayList) request.getAttribute("LIST11");
        if(request.getAttribute("LIST12") != null)
            list12 = (ArrayList) request.getAttribute("LIST12");
        if(request.getAttribute("LIST13") != null)
            list12 = (ArrayList) request.getAttribute("LIST13");
        if(request.getAttribute("LIST14") != null)
            list14 = (ArrayList) request.getAttribute("LIST14");
        if(request.getAttribute("LIST15") != null)
            list15 = (ArrayList) request.getAttribute("LIST15");
        if(request.getAttribute("LIST16") != null)
            list16 = (ArrayList) request.getAttribute("LIST16");
        if(request.getAttribute("MAP17") != null)
            map17 = (LinkedHashMap<String,ArrayList>) request.getAttribute("MAP17");
        if(request.getAttribute("LIST17_2") != null)
            list17_2 = (ArrayList) request.getAttribute("LIST17_2");
        if(request.getAttribute("LIST18") != null)
            list18 = (ArrayList) request.getAttribute("LIST18");
        if(request.getAttribute("LIST19") != null)
            list19 = (ArrayList) request.getAttribute("LIST19");
        if(request.getAttribute("LIST20") != null)
            list20 = (ArrayList) request.getAttribute("LIST20");
        if(request.getAttribute("LIST24") != null)
            list24 = (ArrayList) request.getAttribute("LIST24");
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
        if(list7 != null)
            total7 = list7.size();
        if(list8 != null)
            total8 = list8.size();
        if(list9 != null)
            total9 = list9.size();
        if(list10 != null)
            total10 = list10.size();
        if(list11 != null)
            total11 = list11.size();
        if(list12 != null)
            total12 = list12.size();
        if(list13 != null)
            total13 = list13.size();
        if(list14 != null)
            total14 = list14.size();
        if(list15 != null)
            total15 = list15.size();
        if(list16 != null)
            total16 = list16.size();
        if(map17 != null)
            total17 = map17.size();
        if(list17_2 != null)
            total17_2 = list17_2.size();
        if(list18 != null)
            total18 = list18.size();
        if(list19 != null)
            total19 = list19.size();
        if(list20 != null)
            total20 = list20.size();
        if(list24 != null)
            total24 = list24.size();
        
        PMSInfo pmObj = (PMSInfo)list7.get(0);
        String pmName = pmObj.getPortfoliomanager();
        String pmId = pmObj.getUniqueid();
    %>
    <head>
        <meta charset="utf-8" />
        <meta name="lang" content="en" />
        <%@page pageEncoding="UTF-8" %>
        <title>SEBI | Portfolio Manager Monthly Report</title>
        <meta name="title" content = "सेबी | Portfolio Manager Monthly Report" />
        <meta name="description" content = "भारतीय प्रतिभूति और विनिमय बोर्ड (सेबी) की उद्देशिका में सेबी के मूल कार्यों का उल्लेख इस प्रकार है - प्रतिभूतियों (सिक्यूरिटीज़) में निवेश करने वाले निवेशकों के हितों का संरक्षण करना, प्रतिभूति बाजार (सिक्यूरिटीज़ मार्केट) के विकास का उन्नयन करना तथा उसे विनियमित करना और उससे संबंधित या उसके आनुषंगिक विषयों का प्रावधान करना ।" />
        <meta name="keywords" content = "भारतीय प्रतिभूति और विनिमय बोर्ड, सेबी " />
        <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
        <link rel="shortcut icon" href="<%=websitePath%>images/icons/sebi-icon.png" type="text/css" media="all">
        <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
        <link rel="stylesheet" href="<%=websitePath%>fonts/fonts.css" type="text/css" />
        <link rel="stylesheet" href="<%=websitePath%>css/reset.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePath%>css/style.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePath%>css/search.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePath%>css/modal.css" type="text/css" />
        <link rel="stylesheet" href="<%=websitePath%>css/bootstrap.min1.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePath%>css/webslidemenu.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePath%>css/responsive.css" type="text/css" media="all" />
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
                if (document.otherForm.pmrId.value == "")
                {
                    alert("Please select company name.");
                    document.otherForm.pmrId.focus();
                    return false;
                }
                if (document.otherForm.year.value == "")
                {
                    alert("Please select year.");
                    document.otherForm.year.focus();
                    return false;
                }
                if (document.otherForm.month.value == "")
                {
                    alert("Please select month.");
                    document.otherForm.month.focus();
                    return false;
                }
                return true;
            }
            function getPMR()
            {
                if (checkPMR())
                {
                    document.otherForm.action = "/sebiweb/other/OtherAction.do?doPmr=yes";
                    document.otherForm.submit();
                }
            }
        </script>
        <script type='text/javascript' src="../js/reportDownload.js"></script>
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
                        <li><a href="<%=websitePath%>index.html" class="breadcrum-action" title="Home">Home</a> </li>
                        <li>&raquo;</li>
                        <li><a href="<%=websitePath%>statistics/statistics.html" title="Statistics">Statistics</a></li>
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
                                <div style="margin-top:20px;">
                                    <div><input type="hidden" name="format" value=""/></div>
                                 <div class="go_area go-area" style="text-align:center;"><a class="go-search go_search" href="javascript: getPMRExcel();">Download Excel</a></div>
                                 <div class="go_area go-area" style="text-align:center;"><a class="go-search go_search" href="javascript: getPMRXml();">Download XML</a></div>
                                </div>
                            </div>
                        </div>
                        <div id="newPMR2021">
                            <div class="org-strong" style="text-align: left;"><h3><strong><u>General Information</u><br/><br></h3> </strong> 
                            </div>
                            <center><strong></strong></center>
                            <div class="portlet purple">
                                <div class=""org-table-1">
                                     <table class="table table-striped table-bordered table-hover background statistics-table">
                                        <thead>
                                            <c:forEach items="${LIST7}" var="obj" varStatus="loopStatus">
                                            <tr>
                                                <th width="50%">Name of the Portfolio Manager</th>
                                                <td width="50%"><c:out value="${obj.portfoliomanager}" /></td>
                                            </tr>
                                            <tr>
                                                <th>Registration Number</th>
                                                <td><c:out value="${obj.uniqueid}" /></td>
                                            </tr>
                                            <tr>
                                                <th>Date of Registration</th>
                                                <td><c:out value="${obj.dateofregistration}" /></td>
                                            </tr>
                                            <tr>
                                                <th>Registered Address of the Portfolio Manager</th>
                                                <td><c:out value="${obj.registeredaddress}" /></td>
                                            </tr>
                                            <tr>
                                                <th>Name of Principal Officer</th>
                                                <td><c:out value="${obj.principalofficer}" /></td>
                                            </tr>
                                            <tr>
                                                <th>Email ID of the Principal Officer</th>
                                                <td><c:out value="${obj.emailofprincipalofficer}" /></td>
                                            </tr>
                                            <tr>
                                                <th>Contact Number (Direct) of the Principal Officer</th>
                                                <td><c:out value="${obj.contactnoofprincipalofficer}" /></td>
                                            </tr>
                                            <tr>
                                                <th>Name of Compliance Officer</th>
                                                <td><c:out value="${obj.complianceofficer}" /></td>
                                            </tr>
                                            <tr>
                                                <th>Email ID of the Compliance Officer</th>
                                                <td><c:out value="${obj.emailofcomplianceofficer}" /></td>
                                            </tr>
                                            <tr>
                                                <th>No. of clients as on last day of the month</th>
                                                 <td><c:out value="${obj.noofuniqueclients}" /></td>
                                            </tr>
                                            <tr>
                                                <th>Total Assets under Management (AUM) as on last day of the month (Amount in INR crores)</th>
                                                <td><c:out value="${obj.assetundermanagement}" /></td>
                                            </tr>
                                            </c:forEach>  
                                        </thead>
                                    </table>
                                </div>
                            </div>
                            <br><br>
                            <div class="org-strong" style="text-align: left;"><h3><strong><u>Summary of Monthly Compliance Report for <%= request.getAttribute("month") %> </u><br/></h3> </strong> 
                            </div>
                            <div class="org-strong" style="text-align: left;"><h3><strong>Break-up of clients of the Portfolio Manager <br/><br></h3> </strong> 
                            </div>
                            
                            <div class="portlet purple">
                                <div class="org-table-1">
                                    <table class="table table-striped table-bordered table-hover background statistics-table">
                                        <thead>
                                            <tr>
                                                <th rowspan="2" style="text-align: center;">Particulars</th>
                                                <th colspan="3" style="text-align: center;">Domestic Clients</th>
                                                <th colspan="3" style="text-align: center;">Foreign Clients</th>
                                                <th>&nbsp;</th>
                                            </tr>
                                            <tr>
                                                <th style="text-align: center;">PF/EPFO</th>
                                                <th style="text-align: center;">Corporates</th>
                                                <th style="text-align: center;">Non-Corporates</th>
                                                <th style="text-align: center;">Non-Residents</th>
                                                <th style="text-align: center;">FPI</th>
                                                <th style="text-align: center;">Others</th>
                                                <th style="text-align: center;">Total</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach items="${LIST8}" var="obj" varStatus="loopStatus">
                                            <tr>
                                                <td style="text-align: left;"><strong>No. of unique Clients as on last day of the month</strong></td>
                                                <td style="text-align: right;"><c:out value="${obj.clientpfepfo}" /></td>
                                                <td style="text-align: right;"><c:out value="${obj.clientcorporates}" /></td>
                                                <td style="text-align: right;"><c:out value="${obj.clientnoncorporates}" /></td>
                                                <td style="text-align: right;"><c:out value="${obj.clientnonresidents}" /></td>
                                                <td style="text-align: right;"><c:out value="${obj.clientfpi}" /></td>
                                                <td style="text-align: right;"><c:out value="${obj.clientothers}" /></td>
                                                <td style="text-align: right;"><c:out value="${obj.clienttotal}" /></td>
                                            </tr>
                                            <tr>
                                                <td style="text-align: left;"><strong>Assets under Management (AUM) as on last day of the month  (Amount in INR crores)</strong></td>
                                                <td style="text-align: right;"><c:out value="${obj.mngpfepfo}" /></td>
                                                <td style="text-align: right;"><c:out value="${obj.mngcorporates}" /></td>
                                                <td style="text-align: right;"><c:out value="${obj.mngnoncorporates}" /></td>
                                                <td style="text-align: right;"><c:out value="${obj.mngnonresidents}" /></td>
                                                <td style="text-align: right;"><c:out value="${obj.mngfpi}" /></td>
                                                <td style="text-align: right;"><c:out value="${obj.mngothers}" /></td>
                                                <td style="text-align: right;"><c:out value="${obj.mngtotal}" /></td>
                                            </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                    <br><br>
                                </div>
                            </div>
                            <div class="org-strong" style="text-align: left;"><h3><strong>Break-up of assets under management of the Portfolio Manager<br/><br></h3> </strong> 
                            </div>
                            <div class="portlet purple">
                                <div class="org-table-1">
                                    <table class="table table-striped table-bordered table-hover background statistics-table">
                                        <thead>
                                            <tr>
                                                <th>&nbsp;</th>
                                                <th colspan="12" style="text-align: center;">Assets under Management as on last day of the month (Amount in INR crores)</th>
                                            </tr>
                                            <tr>
                                                <th style="text-align: center;">Type of PMS Service</th>
                                                <th colspan="2" style="text-align: center;">Equity</th>
                                                <th colspan="2" style="text-align: center;">Plain Debt</th>
                                                <th colspan="2" style="text-align: center;">Structured Debt</th>
                                                <th colspan="3" style="text-align: center;">Derivatives</th>
                                                <th style="text-align: center;">Mutual Funds</th>
                                                <th style="text-align: center;">Others</th>
                                                <th style="text-align: center;">Total</th>
                                            </tr>
                                            <tr>
                                                <th>&nbsp;</th>
                                                <th style="text-align: center;">Listed</th>
                                                <th style="text-align: center;">Unlisted</th>
                                                <th style="text-align: center;">Listed</th>
                                                <th style="text-align: center;">Unlisted</th>
                                                <th style="text-align: center;">Listed</th>
                                                <th style="text-align: center;">Unlisted</th>
                                                <th style="text-align: center;">Equity</th>
                                                <th style="text-align: center;">Commodity</th>
                                                <th style="text-align: center;">Others</th>
                                                <th>&nbsp;</th>
                                                <th>&nbsp;</th>
                                                <th>&nbsp;</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach items="${LIST9}" var="objpms3" varStatus="loopStatus">
                                            <tr>
                                                <td style="text-align: left;"><strong>Discretionary</strong></td>
                                                <td style="text-align: right;"><c:out value="${objpms3.disequitylist}" /></td>
                                                <td style="text-align: right;"><c:out value="${objpms3.disequityunlist}" /></td>
                                                
                                                <td style="text-align: right;"><c:out value="${objpms3.displaindebtlist}" /></td>
                                                <td style="text-align: right;"><c:out value="${objpms3.displaindebtunlist}" /></td>
                                                
                                                <td style="text-align: right;"><c:out value="${objpms3.disstructuredebtlist}" /></td>
                                                <td style="text-align: right;"><c:out value="${objpms3.disstructuredebtunlist}" /></td>
                                                
                                                <td style="text-align: right;"><c:out value="${objpms3.disderivativeequity}" /></td>
                                                <td style="text-align: right;"><c:out value="${objpms3.disderivativecomm}" /></td>
                                                <td style="text-align: right;"><c:out value="${objpms3.disderivativeothers}" /></td>
                                                
                                                <td style="text-align: right;"><c:out value="${objpms3.dismutualfund}" /></td>
                                                
                                                <td style="text-align: right;"><c:out value="${objpms3.disothers}" /></td>
                                                
                                                <td style="text-align: right;"><c:out value="${objpms3.distotal}" /></td>
                                            </tr>
                                            <tr>
                                                <td style="text-align: left;"><strong>Non-Discretionary</strong></td>
                                                <td style="text-align: right;"><c:out value="${objpms3.nondisequitylist}" /></td>
                                                <td style="text-align: right;"><c:out value="${objpms3.nondisequityunlist}" /></td>
                                                
                                                <td style="text-align: right;"><c:out value="${objpms3.nondisplaindebtlist}" /></td>
                                                <td style="text-align: right;"><c:out value="${objpms3.nondisplaindebtunlist}" /></td>
                                                
                                                <td style="text-align: right;"><c:out value="${objpms3.nondisstructuredebtlist}" /></td>
                                                <td style="text-align: right;"><c:out value="${objpms3.nondisstructuredebtunlist}" /></td>
                                                
                                                <td style="text-align: right;"><c:out value="${objpms3.nondisderivativeequity}" /></td>
                                                <td style="text-align: right;"><c:out value="${objpms3.nondisderivativecomm}" /></td>
                                                <td style="text-align: right;"><c:out value="${objpms3.nondisderivativeothers}" /></td>
                                                
                                                <td style="text-align: right;"><c:out value="${objpms3.nondismutualfund}" /></td>
                                                
                                                <td style="text-align: right;"><c:out value="${objpms3.nondisothers}" /></td>
                                                
                                                <td style="text-align: right;"><c:out value="${objpms3.nondistotal}" /></td>
                                            </tr>
                                            <tr>
                                                <th><strong>Co-Investment</strong></th>
                                                <td style="text-align: right;"><c:out value="" /></td>
                                                <td style="text-align: right;"><c:out value="${objpms3.coinvequityunlist}" /></td>
                                                
                                                <td style="text-align: right;"><c:out value="" /></td>
                                                <td style="text-align: right;"><c:out value="${objpms3.coinvplaindebtunlist}" /></td>
                                                
                                                <td style="text-align: right;"><c:out value="" /></td>
                                                <td style="text-align: right;"><c:out value="${objpms3.coinvstructuredebtunlist}" /></td>
                                                
                                                <td style="text-align: right;"><c:out value="" /></td>
                                                <td style="text-align: right;"><c:out value="" /></td>
                                                <td style="text-align: right;"><c:out value="" /></td>
                                                
                                                <td style="text-align: right;"><c:out value="" /></td>
                                                
                                                <td style="text-align: right;"><c:out value="${objpms3.coinvothers}" /></td>
                                                
                                                <td style="text-align: right;"><c:out value="${objpms3.coinvtotal}" /></td> 
                                            </tr>
                                            <tr>
                                                <th><strong>Advisory</strong></th>
                                                <td colspan="11">&nbsp;</td>
                                                <td style="text-align: right;"><c:out value="${objpms3.advisoryserviceaumtotal}" /></td> 
                                            </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                            
                            <br/><br/>
                            
                                    <div class="org-strong" style="text-align: center;">
                                        <h2>
                                            <strong><u>Detailed Information Of monthly compliance report for Month and Year</u></strong> 
                                            <br>
                                        </h2>
                                    </div>
                                    <div class="org-strong" style="text-align: center;padding-top: 5px;">
                                        <h3>
                                            <strong><u>Type of Services Offered</u><br></strong> 
                                        </h3>
                                    </div>
                            
                                    <div class="portlet purple">
                                        <div class="org-table-1">
                                            <table class="table table-striped table-bordered table-hover background statistics-table">
                                                <thead>
                                                    <tr>
                                                        <th style="text-align: center;">Sr. No.</th>
                                                        <th style="text-align: center;">Type of Service Offered</th>
                                                        <th style="text-align: center;">Whether the service is offered</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <c:forEach items="${LIST20}" var="obj" varStatus="loopStatus">
                                                        <tr>
                                                            <td style="text-align: center;">1</td>
                                                            <td style="text-align: center;">Discretionary Service</td>
                                                            <td style="text-align: center;"><c:out value="${obj.discretionaryservice}" /></td>
                                                        </tr>
                                                        <tr>
                                                            <td style="text-align: center;">2</td>
                                                            <td style="text-align: center;">Non-Discretionary Service</td>
                                                            <td style="text-align: center;"><c:out value="${obj.nondiscretionaryservice}" /></td>
                                                        </tr>
                                                        <tr>
                                                            <td style="text-align: center;">3</td>
                                                            <td style="text-align: center;">Advisory Service</td>
                                                            <td style="text-align: center;"><c:out value="${obj.advisoryservice}" /></td>
                                                        </tr> 
                                                        <tr>
                                                            <td style="text-align: center;">4</td>
                                                            <td style="text-align: center;">Co-investment Service</td>
                                                            <td style="text-align: center;"><c:out value="${obj.coinvestmentservice}" /></td>
                                                        </tr> 
                                                    </c:forEach>
                                                </tbody>
                                            </table>
                                            <br><br>
                                        </div>
                                    </div>
                                    <div class="org-strong" style="text-align: center;">
                                        <h3>
                                            <strong><u>I.   Data for Discretionary Services</u><br></strong> 
                                        </h3>
                                    </div>
                                    <div class="org-strong" style="text-align: left;">
                                        <h3>
                                            <strong>A. <u>Break-up of clients of the Portfolio Manager</u></strong> 
                                        </h3> 
                                    </div>
                                    <div class="portlet purple">
                                        <div class="org-table-1">
                                            <table class="table table-striped table-bordered table-hover background statistics-table">
                                                <thead>
                                                    <tr>
                                                        <th rowspan="2" style="text-align: center;">Particulars</th>
                                                        <th colspan="3" style="text-align: center;">Domestic Clients</th>
                                                        <th colspan="3" style="text-align: center;">Foreign Clients</th>
                                                        <th>&nbsp;</th>
                                                    </tr>
                                                    <tr>
                                                        <th style="text-align: center;">PF/EPFO</th>
                                                        <th style="text-align: center;">Corporates</th>
                                                        <th style="text-align: center;">Non-Corporates</th>
                                                        <th style="text-align: center;">Non-Residents</th>
                                                        <th style="text-align: center;">FPI</th>
                                                        <th style="text-align: center;">Others</th>
                                                        <th style="text-align: center;">Total</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <c:forEach items="${LIST10}" var="obj" varStatus="loopStatus">
                                                    <tr>
                                                        <td style="text-align: left;"><strong>No. of unique Clients as on last day of the month</strong></td>
                                                        <td style="text-align: right;"><c:out value="${obj.clientpfepfo}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.clientcorporates}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.clientnoncorporates}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.clientnonresidents}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.clientfpi}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.clientothers}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.clienttotal}" /></td>
                                                    </tr>
                                                    <tr>
                                                        <td style="text-align: left;"><strong>Assets under Management (AUM) as on last day of the month (Amount in INR crores)</strong></td>
                                                        <td style="text-align: right;"><c:out value="${obj.mngpfepfo}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.mngcorporates}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.mngnoncorporates}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.mngnonresidents}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.mngfpi}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.mngothers}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.mngtotal}" /></td>
                                                    </tr>
                                                    </c:forEach>
                                                </tbody>
                                            </table>
                                            <br><br>
                                        </div>
                                    </div>
                                    <div class="org-strong" style="text-align: left;">
                                        <h3>
                                            <strong>B. <u>Break-up of assets under management of the Portfolio Manager</u> </strong> 
                                        </h3> 
                                    </div>
                                    <div class="portlet purple">
                                        <div class="org-table-1">
                                            <table class="table table-striped table-bordered table-hover background statistics-table">
                                                <thead>
                                                    <tr>
                                                        <th rowspan="2">Investment Approach</th>
                                                        <th colspan="12" style="text-align: center;">Assets under Management (AUM) as on last day of the month (Amount in INR crores)</th>
                                                    </tr>
                                                    <tr> 
                                                        <th colspan="2" style="text-align: center;">Equity</th>
                                                        <th colspan="2" style="text-align: center;">Plain Debt</th>
                                                        <th colspan="2" style="text-align: center;">Structured Debt</th>
                                                        <th colspan="3" style="text-align: center;">Derivatives</th>
                                                        <th rowspan="2" style="text-align: center;">Mutual Funds</th>
                                                        <th rowspan="2" style="text-align: center;">Others</th>
                                                        <th rowspan="2" style="text-align: center;">Total</th>
                                                    </tr>
                                                    <tr>
                                                        <th>&nbsp;</th>
                                                        <th style="text-align: center;">Listed</th>
                                                        <th style="text-align: center;">Unlisted</th>
                                                        <th style="text-align: center;">Listed</th>
                                                        <th style="text-align: center;">Unlisted</th>
                                                        <th style="text-align: center;">Listed</th>
                                                        <th style="text-align: center;">Unlisted</th>
                                                        <th style="text-align: center;">Equity</th>
                                                        <th style="text-align: center;">Commodity</th>
                                                        <th style="text-align: center;">Others</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <c:forEach items="${LIST13}" var="obj" varStatus="loopStatus">
                                                        <tr>
                                                            <th><c:out value="${obj.approachname}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj.equitylist}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj.equityunlist}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj.plaindebtlist}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj.plaindebtunlist}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj.structdebtlist}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj.structdebtunlist}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj.derivatequity}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj.derivatecommodity}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj.derivateothers}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj.mutualfunds}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj.others}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj.totalapproach}" /></th>
                                                        </tr>
                                                    </c:forEach>
                                                    <c:forEach items="${LIST13_total}" var="obj" varStatus="loopStatus">
                                                        <tr>
                                                            <th><strong>Total</strong></th>
                                                            <th style="text-align: center;"><c:out value="${obj.totalequitylist}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj.totalequityunlist}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj.totalplaindebtlist}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj.totalplaindebtunlist}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj.totalstructdebtlist}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj.totalstructdebtunlist}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj.totalderivatequity}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj.totalderivatecommodity}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj.totalderivateothers}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj.totalmutualfunds}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj.totalothers}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj.totaloftotal}" /></th>
                                                        </tr>
                                                    </c:forEach>    
                                                </tbody>
                                            </table>
                                            <br><br>
                                        </div>
                                    </div>
                                    <!-- C. Funds Inflow/ Outflow -->
                                    <div class="org-strong" style="text-align: left;">
                                        <h3>
                                            <strong>C. <u>Funds Inflow/ Outflow</u></strong> 
                                        </h3> 
                                    </div>
                                    <div class="portlet purple">
                                        <div class="org-table-1">
                                            <table class="table table-striped table-bordered table-hover background statistics-table">
                                                <thead>
                                                    <tr>
                                                        <th>Investment Approach</th>
                                                        <th colspan="3">Funds Inflow/Outflow in the Approach Druing the Month</th>
                                                        <th colspan="3">Funds Inflow/Outflow in the Approach Druing the FY</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <tr>
                                                        <td>&nbsp;</td>
                                                        <td>Inflow during the month<br>(in INR crores)</td>
                                                        <td>Outflow during the month<br>(in INR crores)</td>
                                                        <td>Net Inflow (+ve)/ Outflow (-ve) during the month<br>(in INR crores)</td>
                                                        <td>Inflow during the FY since April 01 to <%= request.getAttribute("month") %> <br>(in INR crores)</td>
                                                        <td>Outflow during the FY since April 01 to  <%= request.getAttribute("month") %> <br>(in INR crores)</td>
                                                        <td>Net Inflow (+ve)/ Outflow (-ve) during the FY since April 01 to  <%= request.getAttribute("month") %> <br>(in INR crores)</td>
                                                    </tr>
                                                    <c:forEach items="${LIST21}" var="obj" varStatus="loopStatus">
                                                    <tr>
                                                         <td style="text-align: left;"><c:out value="${obj.approachname}" /></td>
                                                         <td style="text-align: right;"><c:out value="${obj.inflowmonth}" /></td>
                                                         <td style="text-align: right;"><c:out value="${obj.outflowmonth}" /></td>
                                                         <td style="text-align: right;"><c:out value="${obj.netinoutflowmonth}" /></td>
                                                         <td style="text-align: right;"><c:out value="${obj.inflowduring}" /></td>
                                                         <td style="text-align: right;"><c:out value="${obj.outflowduring}" /></td>
                                                         <td style="text-align: right;"><c:out value="${obj.netinoutflowduring}" /></td>
                                                    </tr>
                                                    </c:forEach>
                                                    <c:forEach items="${LIST21_total}" var="obj" varStatus="loopStatus">
                                                    <tr>
                                                         <td><strong>Total</strong></td>
                                                         <td style="text-align: right;"><c:out value="${obj.inflowmonth}" /></td>
                                                         <td style="text-align: right;"><c:out value="${obj.outflowmonth}" /></td>
                                                         <td style="text-align: right;"><c:out value="${obj.netinoutflowmonth}" /></td>
                                                         <td style="text-align: right;"><c:out value="${obj.inflowduring}" /></td>
                                                         <td style="text-align: right;"><c:out value="${obj.outflowduring}" /></td>
                                                         <td style="text-align: right;"><c:out value="${obj.netinoutflowduring}" /></td>
                                                    </tr>
                                                    </c:forEach>
                                                </tbody>
                                            </table>
                                            <br><br>
                                        </div>
                                    </div>
                                    <!-- D. Transaction Data -->
                                    <div class="org-strong" style="text-align: left;">
                                        <h3>
                                            <strong>D. <u>Transaction Data</u></strong> 
                                        </h3> 
                                    </div>
                                    <div class="portlet purple">
                                        <div class="org-table-1">
                                            <table class="table table-striped table-bordered table-hover background statistics-table">
                                                <thead>
                                                    <tr>
                                                        <th style="text-align: left; width: 10%;">SI. No.</th>
                                                        <th  style="text-align: left; width: 40%;">Particulars</th>
                                                        <th  style="text-align: center; width: 40%;">Figures</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <c:forEach items="${LIST15}" var="obj" varStatus="loopStatus">
                                                        <tr>
                                                            <td>1</td>
                                                            <td>Sales in the month (in INR crores)</td>
                                                            <td style="text-align: center;"><c:out value="${obj.salesinmonth}" /></td>
                                                        </tr>
                                                        <tr>
                                                            <td>2</td>
                                                            <td>Purchase in the month (in INR crores)</td>
                                                            <td style="text-align: center;"><c:out value="${obj.purchinmonth}" /></td>
                                                        </tr>
                                                        <tr>
                                                            <td>3</td>
                                                            <td>Portfolio Turnover Ratio = (Higher of Purchase or Sales in the month/ Average AUM) </td>
                                                            <td style="text-align: center;"><c:out value="${obj.turnoverratio1}" /></td>
                                                        </tr>
                                                    </c:forEach>
                                                </tbody>
                                            </table>
                                            <p><i>Note: Average AUM to be computed based on daily average</i></p>
                                            <br><br>
                                        </div>
                                    </div>
                                    <!-- E. Performance Data -->
                                    <div class="org-strong" style="text-align: left;">
                                        <h3>
                                            <strong>E. <u>Performance Data</u></strong> 
                                        </h3> 
                                    </div>
                                    <div class="portlet purple">
                                        <div class="org-table-1">
                                            <table class="table table-striped table-bordered table-hover background statistics-table">
                                                <thead>
                                                    <tr>
                                                        <!-- <th style="text-align: center;" colspan="3">Name of the Portfolio Manager <br> Registration Number</th> -->
                                                        <th style="text-align: center;" colspan="3"><%= pmName %> <br> <%= pmId %></th>
                                                        <th style="text-align: center;" colspan="9">TWRR Returns (%)</th>
                                                    </tr>
                                                    <tr>                                                        
                                                        <th>Strategy</th>
                                                        <th>Investment Approach</th>
                                                        <th>AUM (INR Cr.)</th>
                                                        <th>1 Month</th>
                                                        <th>3 Month</th>
                                                        <th>6 Month</th>
                                                        <th>1 Year</th>
                                                        <th>2 Year</th>
                                                        <th>3 Year</th>
                                                        <th>4 Year</th>
                                                        <th>5 Year</th>
                                                        <th>Since Inception</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <%
                                                        for(Map.Entry<String,ArrayList> entry : map17.entrySet()){
                                                            strategy = entry.getKey();
                                                            list17 = (ArrayList<PMSInfo>)entry.getValue();  
                                                    %>
                                                            <tr>
                                                                <td rowspan="<%= list17.size()*2 + 1 %>"><%= strategy %></td>
                                                            </tr>
                                                        <%
                                                            PMSInfo info;
                                                            for(Object obj : list17){
                                                                info = (PMSInfo) obj;
                                                        %>
                                                            <tr>
                                                                <td><%= info.getApproachname() %></td>
                                                                <td style="text-align: right;"><%= info.getAum_in_cr() %></td>
                                                                <td style="text-align: right;"><%= info.getMnth_ret_1() %></td>
                                                                <td style="text-align: right;"><%= info.getMnth_ret_3() %></td>
                                                                <td style="text-align: right;"><%= info.getMnth_ret_6() %></td>
                                                                <td style="text-align: right;"><%= info.getYear_ret_1() %></td>
                                                                <td style="text-align: right;"><%= info.getYear_ret_2() %></td>
                                                                <td style="text-align: right;"><%= info.getYear_ret_3() %></td>
                                                                <td style="text-align: right;"><%= info.getYear_ret_4() %></td>
                                                                <td style="text-align: right;"><%= info.getYear_ret_5() %></td>
                                                                <td style="text-align: right;"><%= info.getSince_incp() %></td>
                                                            </tr>
                                                            <tr>
                                                                <td style="text-align: right;"><%= info.getBenchname() %></td>
                                                                <td></td>
                                                                <td style="text-align: right;"><%= info.getBk_mnth_ret_1() %></td>
                                                                <td style="text-align: right;"><%= info.getBk_mnth_ret_3() %></td>
                                                                <td style="text-align: right;"><%= info.getBk_mnth_ret_6() %></td>
                                                                <td style="text-align: right;"><%= info.getBk_year_ret_1() %></td>
                                                                <td style="text-align: right;"><%= info.getBk_year_ret_2() %></td>
                                                                <td style="text-align: right;"><%= info.getBk_year_ret_3() %></td>
                                                                <td style="text-align: right;"><%= info.getBk_year_ret_4() %></td>
                                                                <td style="text-align: right;"><%= info.getBk_year_ret_5() %></td>
                                                                <td style="text-align: right;"><%= info.getBk_since_incp() %></td>
                                                            </tr>
                                                    <%
                                                            }
                                                        }
                                                    %> 
                                                </tbody>
                                            </table>
                                            
                                            <br><br>
                                        </div>
                                    </div>

                                    <div class="portlet purple">
                                        <div class="org-table-1">
                                            <table class="table table-striped table-bordered table-hover background statistics-table">
                                                <thead>
                                                    <tr>
                                                        <!-- <th style="text-align: center;">Name of the Portfolio Manager</th> -->
                                                        <th style="text-align: center;"><%= pmName %> </th>
                                                        <th style="text-align: center;" colspan="2">Portfolio Turnover Ratio</th>
                                                    </tr>
                                                    <tr>                                                        
                                                        <th>Investment Approach</th>
                                                        <th>1 month</th>
                                                        <th>1 year</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    
                                                    <%
                                                        PMSInfo info;
                                                        for(Object obj : list17_2){
                                                            info = (PMSInfo) obj;
                                                    %>
                                                            <tr>
                                                                <td><%= info.getApproachname() %></td>
                                                                <td style="text-align: right;"><%= info.getPrtf_turn_rat_1_mnth() %></td>
                                                                <td style="text-align: right;"><%= info.getPrtf_turn_rat_1_year() %></td>
                                                            </tr>
                                                    <%
                                                            
                                                        }
                                                    %> 
                                                </tbody>
                                            </table>
                                            
                                            <br><br>
                                        </div>
                                    </div>





                                    

                                    <!-- II. Data for Non-Discretionary Services -->




                                    <div class="org-strong" style="text-align: center;padding-top: 10px;">
                                        <h3>
                                            <strong>II. <u>Data for Non-Discretionary Services</u><br></strong> 
                                        </h3>
                                    </div>
                                    <div class="org-strong" style="text-align: left;">
                                        <h3>
                                            <strong>F. <u>Break-up of clients of the Portfolio Manager</u></strong> 
                                        </h3> 
                                    </div>
                                    <div class="portlet purple">
                                        <div class="org-table-1">
                                            <table class="table table-striped table-bordered table-hover background statistics-table">
                                                <thead>
                                                    <tr>
                                                        <th rowspan="2" style="text-align: center;">Particulars</th>
                                                        <th colspan="3" style="text-align: center;">Domestic Clients</th>
                                                        <th colspan="3" style="text-align: center;">Foreign Clients</th>
                                                        <th>&nbsp;</th>
                                                    </tr>
                                                    <tr>
                                                        <th style="text-align: center;">PF/EPFO</th>
                                                        <th style="text-align: center;">Corporates</th>
                                                        <th style="text-align: center;">Non-Corporates</th>
                                                        <th style="text-align: center;">Non-Residents</th>
                                                        <th style="text-align: center;">FPI</th>
                                                        <th style="text-align: center;">Others</th>
                                                        <th style="text-align: center;">Total</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <c:forEach items="${LIST11}" var="obj" varStatus="loopStatus">
                                                    <tr>
                                                        <td style="text-align: left;"><strong>No. of unique Clients as on last day of the month</strong></td>
                                                        <td style="text-align: right;"><c:out value="${obj.clientpfepfo}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.clientcorporates}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.clientnoncorporates}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.clientnonresidents}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.clientfpi}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.clientothers}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.clienttotal}" /></td>
                                                    </tr>
                                                    <tr>
                                                        <td style="text-align: left;"><strong>Assets under Management (AUM) as on last day of the month (Amount in INR crores)</strong></td>
                                                        <td style="text-align: right;"><c:out value="${obj.mngpfepfo}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.mngcorporates}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.mngnoncorporates}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.mngnonresidents}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.mngfpi}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.mngothers}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.mngtotal}" /></td>
                                                    </tr>
                                                    </c:forEach>
                                                </tbody>
                                            </table>
                                            <br><br>
                                        </div>
                                    </div>
                                    <div class="org-strong" style="text-align: left;">
                                        <h3>
                                            <strong>G. <u>Break-up of assets under management of the Portfolio Manager</u></strong> 
                                        </h3> 
                                    </div>
                                    <div class="portlet purple">
                                        <div class="org-table-1">
                                            <table class="table table-striped table-bordered table-hover background statistics-table">
                                                <thead>
                                                    <tr>
                                                        <th colspan="12" style="text-align: center;">Assets under Management as on last day of the month (Amount in INR crores)</th>
                                                    </tr>
                                                    <tr> 
                                                        <th colspan="2" style="text-align: center;">Equity</th>
                                                        <th colspan="2" style="text-align: center;">Plain Debt</th>
                                                        <th colspan="2" style="text-align: center;">Structured Debt</th>
                                                        <th colspan="3" style="text-align: center;">Derivatives</th>
                                                        <th rowspan="2" style="text-align: center;">Mutual Funds</th>
                                                        <th rowspan="2" style="text-align: center;">Others</th>
                                                        <th rowspan="2" style="text-align: center;">Total</th>
                                                    </tr>
                                                    <tr>
                                                        <th style="text-align: center;">Listed</th>
                                                        <th style="text-align: center;">Unlisted</th>
                                                        <th style="text-align: center;">Listed</th>
                                                        <th style="text-align: center;">Unlisted</th>
                                                        <th style="text-align: center;">Listed</th>
                                                        <th style="text-align: center;">Unlisted</th>
                                                        <th style="text-align: center;">Equity</th>
                                                        <th style="text-align: center;">Commodity</th>
                                                        <th style="text-align: center;">Others</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <c:forEach items="${LIST14}" var="obj1" varStatus="loopStatus">
                                                        <tr>
                                                            <th style="text-align: center;"><c:out value="${obj1.equitylist}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj1.equityunlist}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj1.plaindebtlist}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj1.plaindebtunlist}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj1.structdebtlist}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj1.structdebtunlist}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj1.derivatequity}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj1.derivatecommodity}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj1.derivateothers}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj1.mutualfunds}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj1.others}" /></th>
                                                            <th style="text-align: center;"><c:out value="${obj1.totalapproach}" /></th>
                                                        </tr>
                                                        
                                                    </c:forEach>
                                                </tbody>
                                            </table>
                                            <br><br>
                                        </div>
                                    </div>
                                    <!-- C. Funds Inflow/ Outflow -->
                                    <div class="org-strong" style="text-align: left;">
                                        <h3>
                                            <strong>H. <u>Funds Inflow/ Outflow</u></strong> 
                                        </h3> 
                                    </div>
                                    <div class="portlet purple">
                                        <div class="org-table-1">
                                            <table class="table table-striped table-bordered table-hover background statistics-table">
                                                <thead>
                                                    <tr>
                                                        <th colspan="3">Funds Inflow/Outflow Druing the Month</th>
                                                        <th colspan="3">Funds Inflow/Outflow Druing the FY</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <tr>
                                                        <td>Inflow during the month<br>(in INR crores)</td>
                                                        <td>Outflow during the month<br>(in INR crores)</td>
                                                        <td>Net Inflow (+ve)/ Outflow (-ve) during the month<br>(in INR crores)</td>
                                                        <td>Inflow during the FY since April 01 to <%= request.getAttribute("month") %> <br>(in INR crores)</td>
                                                        <td>Outflow during the FY since April 01 to <%= request.getAttribute("month") %><br>(in INR crores)</td>
                                                        <td>Net Inflow (+ve)/ Outflow (-ve) during the FY since April 01 to <%= request.getAttribute("month") %><br>(in INR crores)</td>
                                                    </tr>
                                                    <tr>
                                                        <c:forEach items="${LIST22}" var="obj" varStatus="loopStatus">
                                                            <td style="text-align: right;"><c:out value="${obj.inflowmonth}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.outflowmonth}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.netinoutflowmonth}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.inflowduring}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.outflowduring}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.netinoutflowduring}" /></td>
                                                        </c:forEach>
                                                    </tr>
                                                </tbody>
                                            </table>
                                            <br><br>
                                        </div>
                                    </div>
                                    <!-- D. Transaction Data -->
                                    <div class="org-strong" style="text-align: left;">
                                        <h3>
                                            <strong>I. <u>Transaction Data</u></strong> 
                                        </h3> 
                                    </div>
                                    <div class="portlet purple">
                                        <div class="org-table-1">
                                            <table class="table table-striped table-bordered table-hover background statistics-table">
                                                <thead>
                                                    <tr>
                                                        <th style="text-align: left; width: 10%;">SI. No.</th>
                                                        <th  style="text-align: left; width: 40%;">Particulars</th>
                                                        <th  style="text-align: center; width: 40%;">Figures</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <c:forEach items="${LIST16}" var="obj" varStatus="loopStatus">
                                                    <tr>
                                                        <td>1</td>
                                                        <td>Sales in the month (in INR crores)</td>
                                                        <td style="text-align: center;"><c:out value="${obj.salesinmonth}" /></td>
                                                    </tr>
                                                    <tr>
                                                        <td>2</td>
                                                        <td>Purchase in the month (in INR crores)</td>
                                                        <td style="text-align: center;"><c:out value="${obj.purchinmonth}" /></td>
                                                    </tr>
                                                    <tr>
                                                        <td>3</td>
                                                        <td>Portfolio Turnover Ratio = (Higher of Purchase or Sales in the month/ Average AUM) </td>
                                                        <td style="text-align: center;"><c:out value="${obj.turnoverratio1}" /></td>
                                                    </tr>
                                                    </c:forEach>
                                                </tbody>
                                            </table>
                                            <p><i>Note: Average AUM to be computed based on daily average</i></p>
                                            <br><br>
                                        </div>
                                    </div>
                                    <!-- E. Performance Data -->
                                    <div class="org-strong" style="text-align: left;">
                                        <h3>
                                            <strong>J. <u>Performance Data</u></strong> 
                                        </h3> 
                                    </div>
                                    <div class="portlet purple">
                                        <div class="org-table-1">
                                            <table class="table table-striped table-bordered table-hover background statistics-table">
                                                <thead>
                                                    <tr>
                                                        <th rowspan="2">AUM (in INR Cr)</th>
                                                        <th colspan="2">Returns(%)</th>
                                                        <th colspan="2">Portfolio Turnover Ratio</th>
                                                    </tr>
                                                    <tr>
                                                        <th>1 month</th>
                                                        <th>1 year</th>
                                                        <th>1 month</th>
                                                        <th>1 year</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <c:forEach items="${LIST18}" var="obj" varStatus="loopStatus">
                                                        <tr>
                                                            <th><c:out value="${obj.aum_in_cr}" /></th>
                                                            <th><c:out value="${obj.mnth_ret_1}" /></th>
                                                            <th><c:out value="${obj.year_ret_1}" /></th>
                                                            <th><c:out value="${obj.prtf_turn_rat_1_mnth}" /></th>
                                                            <th><c:out value="${obj.prtf_turn_rat_1_year}" /></th>
                                                        </tr>
                                                    </c:forEach>
                                                </tbody>
                                            </table>
                                            <br><br>
                                        </div>
                                    </div>



                                    <!-- III. Data for Advisory Services -->
                                    <div class="org-strong" style="text-align: center;">
                                        <h3>
                                            <strong>III. <u>Data for Advisory Services</u><br></strong> 
                                        </h3>
                                    </div>

                                    <div class="org-strong" style="text-align: left;">
                                        <h3>
                                            <strong>K. <u>Break-up of clients base of the Portfolio Manager</u></strong> 
                                        </h3> 
                                    </div>
                                    <div class="portlet purple">
                                        <div class="org-table-1">
                                            <table class="table table-striped table-bordered table-hover background statistics-table">
                                                <thead>
                                                    <tr>
                                                        <th rowspan="2" style="text-align: center; width: 30%;">Type of Client</th>
                                                        <th colspan="3" style="text-align: center;">Domestic Clients</th>
                                                        <th colspan="3" style="text-align: center;">Foreign Clients</th>
                                                        <th>&nbsp;</th>
                                                    </tr>
                                                    <tr>
                                                        <th style="text-align: center;">PF/EPFO</th>
                                                        <th style="text-align: center;">Corporates</th>
                                                        <th style="text-align: center;">Non-Corporates</th>
                                                        <th style="text-align: center;">Non-Residents</th>
                                                        <th style="text-align: center;">FPI</th>
                                                        <th style="text-align: center;">Others</th>
                                                        <th style="text-align: center;">Total</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <c:forEach items="${LIST12}" var="obj" varStatus="loopStatus">
                                                    <tr>
                                                        <td style="text-align: left;"><strong>No. of Clients as on last day of the month</strong></td>
                                                        <td style="text-align: right;"><c:out value="${obj.clientpfepfo}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.clientcorporates}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.clientnoncorporates}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.clientnonresidents}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.clientfpi}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.clientothers}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.clienttotal}" /></td>
                                                    </tr>
                                                    <tr>
                                                        <td style="text-align: left;"><strong>Value of the Assets for which Advisory Services are being given (Amount in INR crores)</strong></td>
                                                        <td style="text-align: right;"><c:out value="${obj.mngpfepfo}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.mngcorporates}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.mngnoncorporates}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.mngnonresidents}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.mngfpi}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.mngothers}" /></td>
                                                        <td style="text-align: right;"><c:out value="${obj.mngtotal}" /></td>
                                                    </tr>
                                                    </c:forEach>
                                                </tbody>
                                            </table>
                                            <br><br>
                                        </div>
                                    </div>

                                    <!-- V. Data on Co-Investment Service -->

                                    <div class="org-strong" style="text-align: center;">
                                        <h3>
                                            <strong>IV. <u>Data for Co-investment Services</u><br></strong> 
                                        </h3>
                                    </div>


                                    <div class="org-strong" style="text-align: left;">
                                        <h3>
                                            <strong>L. <u>Break-up of clients of the Portfolio Manager</u></strong> 
                                        </h3> 
                                    </div> 
                                    <div class="portlet purple">
                                        <div class="org-table-1">
                                            <table class="table table-striped table-bordered table-hover background statistics-table">
                                                <thead>
                                                    <tr>
                                                        <th rowspan="2" style="text-align: center;">Type of Client</th>
                                                        <th colspan="2" style="text-align: center;">Domestic Clients</th>
                                                        <th colspan="3" style="text-align: center;">Foreign Clients</th>
                                                        <th rowspan="2" style="text-align: center;">Total</th>
                                                    </tr>
                                                    <tr>
                                                        <th>Corporates</th>
                                                        <th>Non-Corporates</th>
                                                        <th>Corporates</th>
                                                        <th>Non Residents</th>
                                                        <th>Others</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <c:forEach items="${LIST24}" var="obj" varStatus="loopStatus">
                                                        <tr>
                                                            <td style="text-align: left;">No. of unique Clients as on last day of the month</td>
                                                            <td style="text-align: right;"><c:out value="${obj.i_uc_ld_corp}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.i_uc_ld_ncorp}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.i_uc_ld_fcorp}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.i_uc_ld_nresd}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.i_uc_ld_others}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.i_uc_ld_total}" /></td>
                                                        </tr>
                                                        <tr>
                                                            <td style="text-align: left;">Value of the Assets for which Co-investment Services are being given (Amount in INR crores)</td>
                                                            <td style="text-align: right;"><c:out value="${obj.i_aum_ld_corp}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.i_aum_ld_ncorp}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.i_aum_ld_fcorp}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.i_aum_ld_nresd}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.i_aum_ld_others}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.i_aum_ld_total}" /></td>
                                                        </tr>
                                                    </c:forEach>
                                                </tbody>
                                            </table>
                                            <p><i>Note: AUM may be calculated on cost basis or in any manner as may be specified by SEBI</i></p>
                                            <br><br>
                                        </div>
                                    </div>
                                    
                                    <div class="org-strong" style="text-align: left;">
                                        <h3>
                                            <strong>M.	<u>Break-up of assets under management of the Portfolio Manager</u></strong> 
                                        </h3> 
                                    </div> 
                                    <div class="portlet purple">
                                        <div class="org-table-1">
                                            <table class="table table-striped table-bordered table-hover background statistics-table">
                                                <thead>
                                                    <tr>
                                                        <th rowspan="2" style="text-align: center;">Funds In-flow in the month</th>
                                                        <th rowspan="2" style="text-align: center;">Funds Out-flow in the month</th>
                                                        <th colspan="5" style="text-align: center;">Assets Under Management as on last day of the month (in INR crores)</th>
                                                    </tr>
                                                    <tr>
                                                        <th>Unlisted Equity</th>
                                                        <th>Unlisted Plain Debt</th>
                                                        <th>Unlisted Structured Debt</th>
                                                        <th>Others</th>
                                                        <th>Total</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <c:forEach items="${LIST24}" var="obj" varStatus="loopStatus">
                                                        <tr>
                                                            <td style="text-align: right;"><c:out value="${obj.i_fund_in}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.i_fund_out}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.i_aum_eq_ul}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.i_aum_pl_debt_ul}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.i_aum_str_debt_ul}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.i_aum_others}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.i_aum_total}" /></td>
                                                        </tr>
                                                    </c:forEach>
                                                </tbody>
                                            </table>
                                            <br>
                                        </div>
                                    </div>


                                     <!-- IV. Data on Complaints -->

                                    <div class="org-strong" style="text-align: center;">
                                        <h3>
                                            <strong>V. <u>Data on Complaints</u><br></strong> 
                                        </h3>
                                    </div>


                                    <!-- <div class="org-strong" style="text-align: left;">
                                        <h3>
                                            <strong>K. Break-up of clients base of the Portfolio Manager</strong> 
                                        </h3> 
                                    </div> -->
                                    <div class="portlet purple">
                                        <div class="org-table-1">
                                            <table class="table table-striped table-bordered table-hover background statistics-table">
                                                <thead>
                                                    <tr>
                                                        <th rowspan="3" style="text-align: center; width: 30%;">Type of Client</th>
                                                        <th colspan="4" style="text-align: center;">Total No. of complaints</th>
                                                        
                                                    </tr>
                                                    <tr>
                                                        <th>Pending at the beginning of the month</th>
                                                        <th>Received during the month</th>
                                                        <th>Resolved during the month</th>
                                                        <th>Pending at the end of the month</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <c:forEach items="${LIST19}" var="obj" varStatus="loopStatus">
                                                        <tr>
                                                            <td>Domestic - PF/ EPFO</td>
                                                            <td style="text-align: right;"><c:out value="${obj.dompfepfopenbeg}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.dompfepforeceived}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.dompfepforesolved}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.dompfepfopenend}" /></td>
                                                        </tr>
                                                        <tr>
                                                            <td>Domestic Corporates</td>
                                                            <td style="text-align: right;"><c:out value="${obj.domcorppenbeg}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.domcorpreceived}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.domcorpresolved}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.domcorppenend}" /></td>
                                                        </tr>
                                                        <tr>
                                                            <td>Domestic Non-Corporates</td>
                                                            <td style="text-align: right;"><c:out value="${obj.domnoncorppenbeg}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.domnoncorpreceived}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.domnoncorpresolved}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.domnoncorppenend}" /></td>
                                                        </tr>
                                                        <tr>
                                                            <td>Foreign - NR</td>
                                                            <td style="text-align: right;"><c:out value="${obj.foreignnrpenbeg}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.foreignnrreceived}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.foreignnrresolved}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.foreignnrpenend}" /></td>
                                                        </tr>
                                                        <tr>
                                                            <td>Foreign - FPI</td>
                                                            <td style="text-align: right;"><c:out value="${obj.foreignfpipenbeg}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.foreignfpireceived}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.foreignfpiresolved}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.foreignfpipenend}" /></td>
                                                        </tr>
                                                        <tr>
                                                            <td>Foreign - Corporates</td>
                                                            <td style="text-align: right;"><c:out value="${obj.foreigncorppenbeg}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.foreigncorpreceived}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.foreigncorpresolved}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.foreigncorppenend}" /></td>
                                                        </tr>
                                                        <tr>
                                                            <td>Foreign - Others</td>
                                                            <td style="text-align: right;"><c:out value="${obj.foreignotherspenbeg}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.foreignothersreceived}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.foreignothersresolved}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.foreignotherspenend}" /></td>
                                                        </tr>
                                                        <tr>
                                                            <td><strong>Total</strong></td>
                                                            <td style="text-align: right;"><c:out value="${obj.totalpendingbeg}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.totalreceived}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.totalresolved}" /></td>
                                                            <td style="text-align: right;"><c:out value="${obj.totalpendingend}" /></td>
                                                        </tr>
                                                    </c:forEach>
                                                </tbody>
                                            </table>
                                            <p><i>Note: Data on investor complaints registered through SCORES or which are directly received by Portfolio Manager to be provided</i></p>
                                            <br><br>
                                        </div>
                                    </div>
                                    
                        </div>
                    </section>
                </div>
            </div>
            <div class="clearfix"></div>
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
            <script type="text/javascript" src="<%=websitePath%>js/date_picker1.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/date_picker2.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/front-end.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/common.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/commonsite.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/search.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/emailtofriend.js"></script>
            <script type="text/javascript">
            function addLoadEvent(func) {
                var oldonload = window.onload;
                if (typeof window.onload != 'function') {
                    window.onload = func;
                } else {
                    window.onload = function () {
                        if (oldonload) {
                            oldonload();
                        }
                    }
                }
            }
            addLoadEvent(chcklogin());
            addLoadEvent(getmarquee());
            addLoadEvent(function () {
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