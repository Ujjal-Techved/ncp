<%@page language="java"%>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@page import="java.util.ArrayList"%>
<%@page import="java.io.File"%>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="com.web.sebiweb.about.AboutInfo" %>
<jsp:useBean id="meeting" class="com.web.sebiweb.about.About" scope="page"/>
<!DOCTYPE html>
<html lang="hi">
<%
try
{
    ArrayList meetingDates = new ArrayList();
    ArrayList meetingList = new ArrayList();
    AboutInfo info = null;
    String file1 = "", file2 = "", year = "";
    int ch1 = 0, ch2 = 0;
    if(request.getAttribute("MEETING_DATES") != null)
        meetingDates = (ArrayList) request.getAttribute("MEETING_DATES");
    if(request.getAttribute("MEETING_LIST") != null)
        meetingList = (ArrayList) request.getAttribute("MEETING_LIST");
    if(request.getAttribute("YEAR") != null)
        year = (String) request.getAttribute("YEAR");
    
    String websitePath = meeting.getMainPath("hindi_website_add_path");
    String websitePathcommon = meeting.getMainPath("website_path");
    String viewPath = meeting.getMainPath("view_meeting_file");
    String addPath = meeting.getMainPath("add_meeting_file");
    int total = meetingDates.size();
    String meetName = "";
%>
	<head>
		<meta charset="utf-8" />
		<title>सेबी | बोर्ड की बैठकें </title>
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
        <meta name="lang" content="hi" />
		<link rel="shortcut icon" href="<%=websitePathcommon%>images/icons/sebi-icon.png" type="text/css" media="all" />
		<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
		<meta content="width=device-width, initial-scale=1" name="viewport" />
        <meta content="charset=utf-8" />
        <meta content="width=device-width, initial-scale=1" name="viewport" />
		<link rel="stylesheet" href="<%=websitePathcommon%>fonts/fonts.css" type="text/css" />
		<link rel="stylesheet" href="<%=websitePathcommon%>css/boardmeetings.css" type="text/css" />

        <link rel="stylesheet" href="<%=websitePathcommon%>css/date_picker2.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePathcommon%>css/reset.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePathcommon%>css/style.css" type="text/css" media="all" />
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
		<script type="text/javascript" src="<%=websitePath%>js/commonsite.js"></script>
        <script type='text/javascript' src="<%=websitePath%>js/common.js"></script>
        <script type='text/javascript' src="<%=websitePath%>js/about.js"></script>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
<body id="mainContainer">
<html:form action="/about/AboutAction.do" onsubmit="return false;" styleClass="form-horizontal">
<html:hidden property="currYear" />
         <%@include file ="../header.jsp"%>
			<div class="wrapper clearfix" id="main-content" role="main">
				<nav class="cfc-main-header" aria-label="Breadcrumb">
					<ol class="cfc-breadcrumb">
						<li><a href="<%=websitePath%>index.html" title=" मुख पृष्ठ पर जाने के लिए यहां क्लिक करे "> मुख पृष्ठ </a> </li>
						<li>&raquo;</li>
                        <li><a href="<%=websitePath%>about-sebi.html" title=" सेबी के बारे में ">सेबी के बारे में</a> </li>
                        <li>&raquo;</li>
						<li class="active_page"> बोर्ड की बैठकें </li>
					</ol>
				</nav>
				<div id="member-wrapper" class="clearfix">
					<section class="inner-box clearfix">
						<h1>
                                                    बोर्ड की बैठक
                                                </h1>
                                            <div class="social-share-btn">
                                                <script type="text/javascript" src="<%=websitePathcommon%>js/sharenew.js"></script>
                                            </div>
						<div class="member">
                            <div class="year-s">
                                <h6>वर्ष चुनें </h6>
                                <div class="yearpaginator">
                                    <input type="hidden" value='<%if(year != null && !year.equals("")) { %><%= year %><% } %>' name="year"/>
                                    <ul class="pagination">
                                        <li><a href="javascript: changeYear('2');" class="yr-nav yr-nav-left"><em class="fa fa-chevron-left yr-nav-left"></em></a></li>
                                        <li><a href="#" id="yearid" class="yr-item yr-selected yr-today"><%if(year != null && !year.equals("")) { %> <%= year %> <% } %></a></li>
                                        <li><a href="javascript: changeYear('1');" class="yr-nav yr-nav-right"><em class="fa fa-chevron-right yr-nav-right"></em></a></li>
                                    </ul>
                                </div>
                            </div>
                            
                            <div class="date-s">
                                <h6>बैठक के परिणाम देखने के लिए तारीख चुनें</h6>
                                <div class="well">
                                    <div class="datepaginator-lg responsive">
                                        <ul id="media-news">
<%
                                if(total > 0) {
                                        for(int i=0; i < total; i++)
                                        {
                                            info = (AboutInfo) meetingDates.get(i);
                                            if(info != null)
                                            {
                                                if(i == (total-1))
                                                {
                                                    meetName = info.getSubject();
%>
                                                <li class="dp-item dp-selected" id="li<%=info.getMeetingId()%>"><a href="javascript: fillTableDiv('<%= info.getMeetingId() %>', '<%= info.getSubject()%>');" title="<%= info.getSubject() %>"><%= meeting.changeMonthMeeting(info.getReportDate()) %></a></li>
                                                <input type="hidden" id="meetingId" value="<%=info.getMeetingId()%>"/>
<%
                                                }
                                                else
                                                {
%>
                                                <li class="dp-item" id="li<%=info.getMeetingId()%>"><a href="javascript: fillTableDiv('<%= info.getMeetingId() %>', '<%= info.getSubject()%>');" title="<%= info.getSubject() %>"><%= meeting.changeMonthMeeting(info.getReportDate()) %></a></li>
<%
                                                }
                                            }
                                            info = null;
                                        }
                                    }
                                        total = 0;
%>
                                        </ul>
                                    </div>
                                    <div class="dp-nav dp-nav-prv">
                                        <!--<a id="prev2" href="#" class="dp-nav-left" style="display: inline !important;"><em class="fa fa-chevron-left"></em></a>-->
                                        <a id="prev2" href="#" class="dp-nav-left"><em class="fa fa-chevron-left"></em></a>
                                    </div>
                                    <div class="dp-nav dp-nav-nxt">
                                        <!--<a id="next2" href="#" class="dp-nav-right" style="display: inline !important;"><em class="fa fa-chevron-right"></em></a>-->
                                        <a id="next2" href="#" class="dp-nav-right"><em class="fa fa-chevron-right"></em></a>
                                    </div>
                                </div>
                            </div> 
                        </div>
						<div class="main_full cause_detail" id="table_div">
<%
                        total = meetingList.size();
                        if(total > 0)
                        {
%>			
                            <h2><%= meetName %></h2>
                            <div class="table-scrollable">
                                <table class="table table-striped table-bordered table-hover bordered">
                                        <thead>
                                                <tr>
                                                        <th width="7%" style="text-align:center;">क्र.सं.</th>
                                                        <th width="83%" style="text-align:center;">विषय</th>
                                                        <th width="5%" style="text-align:center;">कार्य-सूची *</th>
                                                        <th width="5%" style="text-align:center;">निर्णय</th>
                                                </tr>
                                        </thead>
                                        <tbody>
<%                                        
                                        info = null;
                                        String subject;
                                        for(int i=0; i < total; i++)
                                        {
                                            ch1 = 0;
                                            ch2 = 0;
                                            info = (AboutInfo) meetingList.get(i);
                                            if (info != null)
                                            {
                                                subject = info.getSubject() != null ? info.getSubject() : "";
                                                file1 = info.getFile1();
                                                file2 = info.getFile2();
                                                if(file1 != null && !file1.equals(""))
                                                {
                                                    File f1 = new File(addPath+file1);
                                                    if(f1.exists())
                                                        ch1 = 1;
                                                }
                                                if(file2 != null && !file2.equals(""))
                                                {
                                                    File f2 = new File(addPath+file2);
                                                    if(f2.exists())
                                                        ch2 = 1;
                                                }
%>
                                                    <tr>
                                                        <td style="text-align:center;"> <%= (i+1) %> </td>
                                                        <td><ul><li><a href='#' title='<%= subject %>'><%= subject %></a></li></ul></td>
                                                        <td style="text-align:center;">
                                                            <%if(ch1 == 1) { %>
                                                                    <a onclick="javascript: setIframe('<%= viewPath+file1 %>');" href="javascript:void(0);" target="_blank" class="btn btn-info btn-lg" data-toggle="modal" data-target="#pdfModal">
                                                                    <em class="fa fa-file-pdf-o"></em></a>
                                                            <% } %>
                                                        </td>
                                                        <td style="text-align:center;">
                                                            <%if(ch2 == 1) { %>
                                                                    <a onclick="javascript: setIframe('<%= viewPath+file2 %>');" href="javascript:void(0);" target="_blank" class="btn btn-info btn-lg" data-toggle="modal" data-target="#pdfModal">
                                                                        <em class="fa fa-file-pdf-o"></em></a>
                                                            <% } %>
                                                        </td>
                                                    </tr>
<%
                                            }
                                        }
%>
                                        </tbody>
                                    </table>
                                </div>

                                <div class="clearfix"></div><br/>
                                <div class="clearfix"></div><br/>
                                <hr>
                                <div class="main_full cause_detail">
                                    <p>* कार्य-सूची में जिन प्रस्तावों का जिक्र है वे बोर्ड के समक्ष रखे गए हैं, और यह निर्णय बोर्ड द्वारा लिया जाएगा कि उनके संबंध में कार्यवाही की जानी है या नहीं या फिर उनमें कुछ बदलाव किए जाने हैं ।  इस संबंध में बोर्ड द्वारा लिए गए निर्णय की जानकारी बोर्ड की अगली बैठक में इसकी पुष्टि किए जाने के बाद अपलोड की जाएगी ।
                                    </p>
                                </div>
<%
                            }
                            else
                            {
%>
                                <div class="pagination">
                                    <div class="pagination_inner">
                                        <p><%= meeting.getMainPath("record_not_found")%></p>
                                    </div>
                                </div>
<%
                            }
%>
                            </div><br/>
					</section>
				</div>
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
                            <h4 class="modal-title">बैठक की विवरण</h4>
                        </div>
                        <div class="modal-body">
                            <div style="text-align: center;">                                
                                <iframe id="iframe" class="tender_pdf" frameborder="0"></iframe>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
			<%@include file ="../logindiv.jsp"%>        
        <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/emailtofriend.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/jquery-2.2.4.min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/jquery.min.js"></script>
		<script type="text/javascript" src="<%=websitePathcommon%>js/b_min.js"></script>
		<script type="text/javascript" src="<%=websitePathcommon%>js/webslidemenu1.js"></script>
		<script type="text/javascript" src="<%=websitePathcommon%>js/jquery-1.7.1.min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/sticky.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/custom.js"></script>
		<script type="text/javascript" src="<%=websitePathcommon%>js/jquery.flexslider.js"></script>
		<script type="text/javascript" src="<%=websitePathcommon%>js/jquery.carouFredSel-5.6.1_meeting.js"></script>
		<script type="text/javascript" src="<%=websitePathcommon%>js/cufon-yui.js"></script>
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
    request.removeAttribute("MEETING_DATES");
    request.removeAttribute("MEETING_List");
}
%>
</html>