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
    if(session.getAttribute("RECG_INTM_LIST") != null)
        list = (ArrayList) session.getAttribute("RECG_INTM_LIST");
    String websitePath = other.getMainPath("website_path");
    String websitePath_cms = other.getMainPath("websitepath_cms");
    int total = list.size();
%>
	<head>
		<meta charset="utf-8" />
        <meta name="lang" content="en" />
        <%@page pageEncoding="UTF-8" %>
		<title>SEBI | Recognised Intermediaries</title>
        <meta name="title" content = "SEBI | Recognised Intermediaries" />
        <meta name="description" content = "Securities and Exchange Board of India is made for protect the interests of investors in securities and to promote the development of, and to regulate the securities market and for matters connected therewith or incidental thereto" />
        <meta name="keywords" content = "Securities and Exchange Board of India, SEBI" />
        <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1" />
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
		<link rel="shortcut icon" href="<%=websitePath%>images/icons/sebi-icon.png" type="text/css" media="all" />
		<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
		<meta content="width=device-width, initial-scale=1" name="viewport" />
		<link rel="stylesheet" href="<%=websitePath%>fonts/fonts.css" type="text/css">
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
        <script type="text/javascript" src="<%=websitePath%>js/common.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/commonsite.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/other.js"></script>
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
						<li> <a href="<%=websitePath%>index.html" title="Go to Home Page">Home</a> </li>
                        <li>&raquo;</li>
						<li><a href="<%=websitePath%>intermediaries.html" title="Intermediaries / Market Infrastructure Institutions">Intermediaries / Market Infrastructure Institutions</a> </li>
						<li>&raquo;</li>
						<li class="active_page">Recognised Intermediaries</li>
					</ol>
				</nav>
				<div id="member-wrapper" class="clearfix" style="background-color:#fff;">
					<section class="inner-box clearfix">
						<h1>Recognised Intermediaries
                        </h1>
                        <div class="social-share-btn" id="nonprintableArea">
                            <script type="text/javascript" src="<%=websitePath%>js/sharenew.js"></script>
                        </div>
						<div class="main_section mirsd-section">
                            <h3 class="title_name">
                            <a class="arrows font-green accordion_up user_module search-btn" href="javascript:expand_collapse_search('2');" role="button" aria-expanded="true" aria-controls="2">
                                <span class="font-green panel-title">Search any Intermediaries across all types</span>
                                <span id="2_search" aria-hidden="true">▼</span>
                            </a>
                            </h3>
                            <div id="2" class="committee-search">
                                <div class="search_area circulars-search">
                                    <input class="search_keyword" name="search" placeholder="Search by Member Name, Trade Name *" onkeypress='javascript: searchValueKey(event);' type="text">
                                </div>
                                <span class="colan">Or</span>
                                <div class="regist_no circular_area">
                                    <input class="form_control" name="regNo" id="" placeholder="Search by registration no. *" onkeypress='javascript: searchValueKey(event);' type="text">
                                </div>
                                <div class="department_area circular_area">
                                    <select class="f_control" name="intmId">
                                        <option value="-1">--All Intermediaries--</option>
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
                            <div class="go_area go-area mirsd-search-go"><a class="go-search go_search" href="javascript: searchFormRecgIntm();">GO</a></div>
                            <div class="go_area go-area"><a class="go-search go_search" href="../other/OtherAction.do?doRecognised=yes">Summary</a></div>
                            </div>
                        </div>
                        <div id="ajax_cat">
                            <div class="table-scrollable table-scrollable-borderless">
                                <table class="table table-striped table-hover table-light fpi-table reco-table">
                                    <thead>
                                        <tr>
                                            <th style="width:10%;">Sr. No.</th>
                                            <th style="width:70%;"> Type of Intermediary</th>
                                            <th style="width:20%;text-align: right;">Count</th>
                                            <th style="width:7%;text-align: right;">Download</th>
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
                                                        <div class="<%= divClass %>"></div><a href="/sebiweb/other/OtherAction.do?doRecognisedFpi=yes&intmId=<%=info.getIntmDetId()%>" class="recognised-count" title="<%= info.getTitle() %>"><%=info.getTitle()%></a>
                                                    </td>
                                                    <td><div class="counter-up"><span data-counter="counterup" id="intm_<%=(i+1)%>" data-value="<%=info.getCount()%>"><%=info.getCount()%></span></div></td>
                                                    <td class="dwnld-icon">
                                                        <a href='javascript: void(0);' onclick="javascript: exporttoexcel('<%=info.getIntmDetId()%>');" title="Download" style="cursor:pointer;">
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
        <script type="text/javascript" src="<%=websitePath%>js/jquery-2.2.4.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/jquery.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/b_min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/webslidemenu1.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/active_menu.js"></script>
        <script type='text/javascript' src="<%=websitePath%>js/front-end.js"></script>        
        <script type="text/javascript" src="<%=websitePath%>js/logindiv.js"></script>
        <!-- BEGIN GLOBAL MANDATORY JS -->
        <!-- BEGIN PAGE LEVEL PLUGINS -->
        <script type="text/javascript" src="<%=websitePath%>js/asc/datatables.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/asc/bootstrap-datepicker.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/jquery.waypoints.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/jquery.counterup.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/asc/app.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/emailtofriend.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/jquery-1.7.1.min.js"></script>
        <script type='text/javascript' src="<%=websitePath%>js/sticky.js"></script>
		<script type="text/javascript" src="<%=websitePath%>js/custom.js"></script>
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