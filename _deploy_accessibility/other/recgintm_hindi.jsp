<%@page language="java"%>
<%@page import="java.util.ArrayList"%>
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
    ArrayList list = new ArrayList();
    if(session.getAttribute("RECG_INTM_LIST_HINDI") != null)
        list = (ArrayList) session.getAttribute("RECG_INTM_LIST_HINDI");
    String websitePath_cms = other.getMainPath("websitepath_cms");
    int total = list.size();
    String websitePath = other.getMainPath("hindi_website_add_path");
    String websitePathcommon = other.getMainPath("website_path");
%>
	<head>
		<meta charset="utf-8" />
        <meta name="lang" content="hi" />
        <%@page pageEncoding="UTF-8" %>
		<title>सेबी | मान्यताप्राप्त मध्यवर्ती </title>
        <meta name="title" content = "सेबी | मान्यताप्राप्त मध्यवर्ती" />
        <meta name="description" content = "भारतीय प्रतिभूति और विनिमय बोर्ड (सेबी) की उद्देशिका में सेबी के मूल कार्यों का उल्लेख इस प्रकार है - प्रतिभूतियों (सिक्यूरिटीज़) में निवेश करने वाले निवेशकों के हितों का संरक्षण करना, प्रतिभूति बाजार (सिक्यूरिटीज़ मार्केट) के विकास का उन्नयन करना तथा उसे विनियमित करना और उससे संबंधित या उसके आनुषंगिक विषयों का प्रावधान करना ।" />
        <meta name="keywords" content = "भारतीय प्रतिभूति और विनिमय बोर्ड, सेबी " />
		<link rel="shortcut icon" href="<%=websitePathcommon%>images/icons/sebi-icon.png" type="text/css" media="all" />
		<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
		<meta content="width=device-width, initial-scale=1" name="viewport" />
		<link rel="stylesheet" href="<%=websitePathcommon%>fonts/fonts.css" type="text/css">
        <link rel="stylesheet" href="<%=websitePathcommon%>css/reset.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePathcommon%>css/style.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePathcommon%>css/modal.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePathcommon%>css/webslidemenu.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePathcommon%>css/responsive.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePathcommon%>css/bootstrap.min1.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePathcommon%>css/components.min1.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePathcommon%>css/layout.min.css" type="text/css" media="all" />
        <!--[if IE 7]><link rel="stylesheet" href="<%=websitePath%>css/ie7.css" type="text/css" media="all" /><![endif]-->
        <!-- Javascript	================================================== -->
        <!--[if lt IE 9]>
        <script src="<%=websitePath%>js/html5.js"></script>
        <script src="<%=websitePath%>js/css3-mediaqueries.js"></script>
        <link rel="stylesheet" href="<%=websitePath%>css/ie.css" type="text/css" media="all" />
        <![endif]-->
        <script type="text/javascript" src="<%=websitePathcommon%>js/common.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/commonsite.js"></script>
        <%-- <script type="text/javascript" src="<%=websitePath%>js/other.js"></script> --%>
        <script type='text/javascript' src="../js/other.js"></script>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
	<body id="mainContainer">
    <html:form action="/other/OtherAction.do" onsubmit="return false;" styleClass="form-horizontal">
			 <%@include file ="../header.jsp"%>
             <html:hidden property="type"/>
        	<!--header-->
			<div class="wrapper clearfix" id="main-content" role="main">
                <div class="two-forth">
                <nav class="cfc-main-header" aria-label="Breadcrumb">
					<ol class="cfc-breadcrumb">
						<li> <a href="<%=websitePath%>index.html" title=" मुख पृष्ठ पर जाएं "> मुख पृष्ठ </a> </li>
                        <li>&raquo;</li>
						<li><a href="<%=websitePath%>intermediaries.html" title=" मध्यवर्ती (इंटरमीडियरी) / बाजार की बुनियादी संस्थाएँ "> मध्यवर्ती (इंटरमीडियरी) / बाजार की बुनियादी संस्थाएँ </a> </li>
						<li>&raquo;</li>
						<li class="active_page"> मान्यताप्राप्त मध्यवर्ती </li>
					</ol>
				</nav>
				<div id="member-wrapper" class="clearfix" style="background-color:#fff;">
					<section class="inner-box clearfix">
						<h1> मान्यताप्राप्त मध्यवर्ती
                        </h1>
                            <div class="social-share-btn" id="nonprintableArea">
                                <script type="text/javascript" src="<%=websitePathcommon%>js/sharenew.js"></script>
                            </div>
						<div class="main_section mirsd-section">
                            <h3 class="title_name">
                            <a class="arrows font-green accordion_up user_module search-btn" href="javascript:expand_collapse_search('2');" role="button" aria-expanded="true" aria-controls="2">
                                <span class="font-green panel-title">किसी भी मध्यवर्ती (इंटरमीडियरी) को खोजें</span>
                                <span id="2_search" aria-hidden="true">▼</span>
                            </a>
                            </h3>
                            <div id="2" class="committee-search">
                                <div class="search_area circulars-search">
                                    <input class="search_keyword" name="search" placeholder="सदस्य का नाम, ट्रेड नाम डालकर खोजें *" onkeypress='javascript: searchValueKey(event);' type="text">
                                </div>
                                <span class="colan">या</span>
                                <div class="regist_no circular_area">
                                    <input class="form_control" name="regNo" id="" placeholder="रजिस्ट्रीकरण सं. डालकर खोजें. *" onkeypress='javascript: searchValueKey(event);' type="text">
                                </div>
                                <div class="department_area circular_area">
                                    <select class="f_control" name="intmId">
                                        <option value="-1">-- सभी मध्यवर्ती (इंटरमीडियरी) --</option>
<%
                                        for(int i=0; i < total; i++)
                                        {
                                            OtherInfo info = (OtherInfo) list.get(i);
                                            if(info != null)
                                            {
%>
                                                <option value="<%=info.getIntmDetId()%>"><%=info.getTitle()%></option>
<%
                                            }
                                        }
%>
                                    </select>
                                </div>
                            <div class="go_area go-area mirsd-search-go"><a class="go-search go_search" href="javascript: searchFormRecgIntm();">खोजें</a></div>
                            <div class="go_area go-area"><a class="go-search go_search" href="../other/OtherAction.do?doRecognisedHindi=yes">संक्षिप्त ब्यौरा</a></div>
                            </div>
                        </div>
                        <div id="ajax_cat">
                            <div class="table-scrollable table-scrollable-borderless">
                                <table class="table table-striped table-hover table-light fpi-table reco-table">
                                    <thead>
                                        <tr>
                                            <th style="width:10%;">क्र.सं.</th>
                                            <th style="width:70%;">मध्यवर्ती (इंटरमीडियरी) का प्रकार</th>
                                            <th style="width:20%;text-align: right;">संख्या</th>
                                            <th style="width:7%;text-align: right;">डाउनलोड</th>
                                        </tr>
                                    </thead>
                                    <tbody>
<%
                                    int ccc = 0;
                                    if(total > 0)
                                    {
                                        String divClass = "";
                                        for(int i=0; i < total; i++)
                                        {
                                            OtherInfo info = (OtherInfo) list.get(i);
                                            if(info != null)
                                            {
                                                if(i%2 == 0)
                                                    divClass = "highlight-counter";
                                                else
                                                    divClass = "highlight-counter-1";
%>
                                                <tr>
                                                    <td><%=(++ccc)%> </td>
                                                    <td class="qu_desc-reco-reco highlight-reco">
                                                        <div class="<%= divClass %>"></div><a href="/sebiweb/other/OtherAction.do?doRecognisedFpiHindi=yes&intmId=<%=info.getIntmDetId()%>" class="recognised-count" title="<%= info.getTitle() %>"><%=info.getTitle()%></a>
                                                    </td>
                                                    <td><div class="counter-up"><span data-counter="counterup" id="intm_<%=(i+1)%>" data-value="<%=info.getCount()%>"><%=info.getCount()%></span></div></td>
                                                    <td class="dwnld-icon">
                                                        <a href='javascript: void(0); 'onclick="javascript: exporttoexcel('<%=info.getIntmDetId()%>');" title="Download" style="cursor:pointer;">
                                                           <i class="fa fa-download" aria-hidden="true"></i>
                                                        </a>
                                                    </td>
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
				</div>
			</div>
			<!--wrapper-->
			<!--end:footer-aside-->
		</div>
        <div class="clearfix"></div>
        <div id="footer-aside">
            <script type="text/javascript" src="<%=websitePath%>js/footer.js"></script>
        </div>
        <div class="modal fade" id="pdfModal" role="dialog">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <button type="button" class="close" data-dismiss="modal">&times;</button>
                        <h4 class="modal-title">Intermediaries Details</h4>
                    </div>
                    <div class="modal-body">
                        <div style="text-align: center;">
                            <!--<iframe src="http://docs.google.com/gview?url=http://www.pdf995.com/samples/pdf.pdf&amp;embedded=true" class="tender_pdf" frameborder="0"></iframe>-->
                            <iframe id="iframe" class="tender_pdf" frameborder="0"></iframe>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <%@include file ="../logindiv.jsp"%>
        <!-- BEGIN GLOBAL MANDATORY JS -->
        <script type="text/javascript" src="<%=websitePathcommon%>js/asc/active_date.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/jquery.min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/b_min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/active_menu.js"></script>
        <script type='text/javascript' src="<%=websitePathcommon%>js/front-end.js"></script>
        <script type='text/javascript' src="<%=websitePathcommon%>js/sticky.js"></script>
        <!-- BEGIN GLOBAL MANDATORY JS -->

        <!-- BEGIN PAGE LEVEL PLUGINS -->
        <script type="text/javascript" src="<%=websitePathcommon%>js/asc/datatables.min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/asc/bootstrap-datepicker.min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/jquery.waypoints.min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/jquery.counterup.min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/asc/app.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/emailtofriend.js"></script>
        <!-- END PAGE LEVEL PLUGINS -->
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