<%@page language="java"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.io.File"%>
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
        
        ArrayList list7_mid = null;
        ArrayList list8_mid = null;
        ArrayList list9_mid = null;
        
        int total7_mid = 0, total8_mid = 0, total9_mid = 0;
        String websitePath = other.getMainPath("website_path");
        
        if(request.getAttribute("LIST7_mid") != null)
            list7_mid = (ArrayList) request.getAttribute("LIST7_mid");
        if(request.getAttribute("LIST8_mid") != null)
            list8_mid = (ArrayList) request.getAttribute("LIST8_mid");
        if(request.getAttribute("LIST9_mid") != null)
            list9_mid = (ArrayList) request.getAttribute("LIST9_mid");
        
        
        if(list7_mid != null)
            total7_mid = list7_mid.size();
        if(list8_mid != null)
            total8_mid = list8_mid.size();
        if(list9_mid != null)
            total9_mid = list9_mid.size();
        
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
                            <div class="org-strong" style="text-align: left;"><h3><strong>General Information<br/><br></h3> </strong> 
                            </div>
                            <center><strong></strong></center>
                            <div class="portlet purple">
                                <div class=""org-table-1">
                                     <table class="table table-striped table-bordered table-hover background statistics-table">
                                        <thead>
                                            <c:forEach items="${LIST7_mid}" var="obj" varStatus="loopStatus">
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
                                                <th>Total Assets under Management as on last day of the month (Amount in INR crores)</th>
                                                <td><c:out value="${obj.assetundermanagement}" /></td>
                                            </tr>
                                            </c:forEach>  
                                        </thead>
                                    </table>
                                </div>
                            </div>
                            <br><br>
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
                                            <c:forEach items="${LIST8_mid}" var="obj" varStatus="loopStatus">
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
                                            <c:forEach items="${LIST9_mid}" var="objpms3" varStatus="loopStatus">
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