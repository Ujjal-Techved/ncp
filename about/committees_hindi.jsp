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
<html lang="hi">
<%
try
{
    ArrayList commList = new ArrayList();
    if(request.getAttribute("COMMITTEES_LIST") != null)
        commList = (ArrayList) request.getAttribute("COMMITTEES_LIST");
    String websitePath = committee.getMainPath("hindi_website_add_path");
    String websitePathcommon = committee.getMainPath("website_path");
%>
	<head>
		<meta charset="utf-8" />
        <meta name="lang" content="hi" />
        <%@page pageEncoding="UTF-8" %>
		<title>सेबी | भारतीय प्रतिभूति और विनिमय बोर्ड (सेबी) की समितियाँ</title>
		<link rel="shortcut icon" href="<%=websitePathcommon%>images/icons/sebi-icon.png" type="text/css" media="all" />
		<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
        <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
		<meta content="width=device-width, initial-scale=1" name="viewport" />
        <meta content="width=device-width, initial-scale=1" name="viewport" />
		<link rel="stylesheet" href="<%=websitePathcommon%>fonts/fonts.css" type="text/css" />
        <link rel="stylesheet" href="<%=websitePathcommon%>css/date_picker2.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePathcommon%>css/reset.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePathcommon%>css/style.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePathcommon%>css/committee.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePathcommon%>css/modal.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePath%>css/webslidemenu.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePathcommon%>css/responsive.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePathcommon%>css/bootstrap.min1.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePathcommon%>css/components.min1.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePathcommon%>css/layout.min.css" type="text/css" media="all" />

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
    <html:form action="/about/AboutAction.do" onsubmit="return false;" styleClass="form-horizontal">
        <html:hidden property="doMember"/>
        <html:hidden property="committeesId"/>
			 <%@include file ="../header.jsp"%>
        	<!--header-->
			<div class="wrapper clearfix" id="main-content" role="main">
                <div class="two-forth">
                <nav class="cfc-main-header" aria-label="Breadcrumb">
					<ol class="cfc-breadcrumb">
						<li> <a href="<%=websitePath%>index.html" title=" मुख पृष्ठ पर जाने के लिए यहां क्लिक करे ">मुख पृष्ठ</a> </li>
						<li>&raquo;</li>
                        <li> <a href="<%=websitePath%>about-sebi.html" title=" सेबी के बारे में ">सेबी के बारे में</a> </li>
                        <li>&raquo;</li>
						<li class="active_page">भारतीय प्रतिभूति और विनिमय बोर्ड (सेबी) की समितियाँ</li>
					</ol>
				</nav>
				<div id="member-wrapper" class="clearfix" style="background-color:#fff;">
                    <section class="inner-box clearfix">
                        <div class="org-benchmark">
                            <h1>
                                भारतीय प्रतिभूति और विनिमय बोर्ड (सेबी) की समितियाँ
                            </h1>
                            <div class="social-share-btn">
                                <script type="text/javascript" src="<%=websitePathcommon%>js/sharenew.js"></script>
                            </div>
                        </div>
                        <div class="main_full" id="1">
                            <section class="main_section committee-section">
                                <h3 class="title_name">
                                    <a class="arrows font-green accordion_up user_module search-btn" href="javascript:expand_collapse_search('2');" role="button" aria-expanded="true" aria-controls="2">
                                        <span class="font-green panel-title">खोजें</span>
                                        <span id="2_search" aria-hidden="true">&#9660;</span>
                                    </a>
                                </h3>
                                <div id="2">
                                <div class="committee-search">
                                    <html:text property ="search" styleId="search" styleClass="search_keyword" maxlength="200"/>
                                    <script type="text/javascript">
                                         document.getElementById('search').setAttribute('placeholder', 'शीर्षक / सदस्य का नाम डालकर खोजें');
                                    </script>
                                </div>
                                <div class="date_picker_committee">
                                    <span class="fr_date">तारीख :</span>
                                    <div class="input-group date from_date">
                                        <html:text property="fromDate" styleId="fromDate" maxlength="10" style ="width:100% !important;" styleClass="form-control input_date input-group-addon"/>
                                        <script type="text/javascript">
                                            if(document.getElementById('fromDate').value == "")
                                             document.getElementById('fromDate').setAttribute('placeholder', 'DD-MM-YYYY');
                                        </script>
                                    </div>
                                    <span class="to_date">-</span>
                                    <div class="input-group date from_date">
                                        <html:text property="toDate" styleId="toDate" maxlength="10" style="width:100% !important;" styleClass="form-control input_date input-group-addon"/>
                                        <script type="text/javascript">
                                             document.getElementById('toDate').setAttribute('placeholder', 'DD-MM-YYYY');
                                        </script>
                                    </div>
                                </div>
                                <div class="dept_select">
                                    <html:select property="deptId" styleClass="f_control">
                                        <html:option value ="-1">-- सभी --</html:option>
                                        <html:option value ="1">सक्रिय</html:option>
                                        <html:option value ="2">अन्य</html:option>
                                    </html:select>
                                </div>
                                <div class="go_area"><a href="#" onclick="javascript: searchFormComm();" class="go-search">देखें</a></div>
                                </div>
                            </section>
                        </div>
                        <div class="clearfix"></div>
                        <div id="com_ajax">
<%
                        AboutInfo commInfo = null;
                        int total,ccv=0;
                        String title = "";
                        ArrayList list =  committee.getListFromList(commList, 1);
                        total = list.size();
                        if(total > 0)
                        {
                            ccv++;
    %>
                                        <div class="benchmark-dept">
                                            <table class="table table-striped table-bordered table-hover bordered fix_table">
                                                <thead>
                                                    <tr>
                                                        <th width="10%">तारीख</th>
                                                        <th width="90%">ब्यौरे</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
    <%
                                        for(int j=0; j < total; j++)
                                        {
                                            commInfo = (AboutInfo) list.get(j);
                                            if(commInfo != null)
                                            {
                                                title = commInfo.getTitle() != null ? commInfo.getTitle() : "";
    %>
                                                    <tr>
                                                        <td><%= commInfo.getReportDate() != null ? committee.changeMonthShort(commInfo.getReportDate()) : "" %></td>
                                                        <td>
                                                            <a href="javascript: void(0);" onclick="javascript: getMemberList('<%=commInfo.getCommitteesId()%>');" title="<%= title %>"> <%= title %></a>
                                                        </td>
                                                    </tr>
    <%
                                            }
                                            commInfo = null;
                                        }
    %>
                                                </tbody>
                                            </table>
                                        </div>
    <%
                                    }
                        list =  committee.getListFromList(commList, 2);
                        total = list.size();
                        if(total > 0)
                        {
                            ccv++;
                            String commtitle = "";
%>
                                        <div class="org-bench">
                                            <strong style="color:#3f79a8;">अन्य</strong>
                                        </div><br/>
                                        <div class="benchmark-dept">
                                            <table class="table table-striped table-bordered table-hover bordered fix_table">
                                                <thead>
                                                    <tr>
                                                        <th width="10%">तारीख</th>
                                                        <th width="90%">ब्यौरे</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
    <%
                                        for(int j=0; j < total; j++)
                                        {
                                            commInfo = (AboutInfo) list.get(j);
                                            if(commInfo != null)
                                            {
                                                commtitle = commInfo.getTitle() != null ? commInfo.getTitle() : "";
    %>
                                                    <tr>
                                                        <td><%= commInfo.getReportDate() != null ? committee.changeMonthShort(commInfo.getReportDate()) : "" %></td>
                                                        <td>
                                                            <a href="javascript: void(0);" onclick="javascript: getMemberList('<%=commInfo.getCommitteesId()%>');" title="<%= commtitle %>"> <%= commtitle %></a>
                                                        </td>
                                                    </tr>
    <%
                                            }
                                            commInfo = null;
                                        }
    %>
                                                </tbody>
                                            </table>
                                        </div>
<%
                            }
                            if(ccv <= 0)
                            {
%>
                                <div class="benchmark-dept">
                                    कोई रिकॉर्ड नहीं मिला
                                </div>
<%
                            }
%>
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
        <!-- BEGIN GLOBAL MANDATORY JS -->
        <script type="text/javascript" src="<%=websitePathcommon%>js/jquery.min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/b_min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/webslidemenu1.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/jquery-1.7.1.min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/custom.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/sticky.js"></script>
        <!-- END GLOBAL MANDATORY JS -->

        <!-- BEGIN PAGE LEVEL PLUGINS -->
        <script type='text/javascript' src="<%=websitePathcommon%>js/date_picker1.js"></script>
		<script type='text/javascript' src="<%=websitePathcommon%>js/date_picker2.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/front-end.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/emailtofriend.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/common.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/commonsite.js"></script>
        <script type='text/javascript' src="<%=websitePath%>js/about.js"></script>
        <!-- END PAGE LEVEL PLUGINS -->

            <%@include file ="../logindiv.jsp"%>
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
    request.removeAttribute("COMMITTEES_LIST");
    request.removeAttribute("DEPARTMENT_LIST");
}
%>
</html>