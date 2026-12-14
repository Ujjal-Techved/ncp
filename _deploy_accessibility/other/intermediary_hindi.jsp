<%@ page contentType="text/html; charset=UTF-8" %>
<%@page language="java"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.io.File"%>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="com.web.sebiweb.other.OtherInfo" %>
<%!
    /* Accessibility: plain-text, attribute-safe label from a title (tags removed, encoded). */
    private static String a11yLabel(String s) {
        if (s == null) return "";
        s = s.replaceAll("<[^>]*>", " ").replaceAll("\\s+", " ").trim();
        return s.replaceAll("&(?![a-zA-Z][a-zA-Z0-9]*;|#[0-9]+;|#[xX][0-9a-fA-F]+;)", "&amp;").replace("\"", "&quot;").replace("'", "&#39;").replace("<", "&lt;").replace(">", "&gt;");
    }
%>
<jsp:useBean id="other" class="com.web.sebiweb.other.Other" scope="page"/>
<!DOCTYPE html>
<html lang="hi">
<%
try
{
    ArrayList list = new ArrayList();
    String file = "", type = "";
    int count = 0, ch = 0, cc = 0;
    int recordsperpage = other.getCount();
    if(session.getAttribute("COUNT_LIST") != null)
        count = Integer.parseInt((String) session.getAttribute("COUNT_LIST"));
    if(session.getAttribute("INTERMEDIARY_LIST") != null)
        list = (ArrayList) session.getAttribute("INTERMEDIARY_LIST");
    if(session.getAttribute("INTERMEDIARY_TYPE") != null)
        type = (String) session.getAttribute("INTERMEDIARY_TYPE");
    int pageSize = count / recordsperpage;
    if(count % recordsperpage > 0)
        pageSize = pageSize + 1;
    int total = list.size();
    int showsizelist = other.getCountList("show_size_list");
    int CurrPageNo = 1;
    String websitePath = other.getMainPath("hindi_website_add_path");
    String websitePathcommon = other.getMainPath("website_path");
    String addPath = other.getMainPath("add_intermediary");
    String viewPath = other.getMainPath("view_intermediary");
%>
	<head>
		<meta charset="utf-8" />
        <meta name="lang" content="hi" />
        <%@page pageEncoding="UTF-8" %>
		<title>सेबी | <%=type%></title>
        <meta name="title" content = "सेबी | <%=type%>" />
        <meta name="description" content = "भारतीय प्रतिभूति और विनिमय बोर्ड (सेबी) की उद्देशिका में सेबी के मूल कार्यों का उल्लेख इस प्रकार है - प्रतिभूतियों (सिक्यूरिटीज़) में निवेश करने वाले निवेशकों के हितों का संरक्षण करना, प्रतिभूति बाजार (सिक्यूरिटीज़ मार्केट) के विकास का उन्नयन करना तथा उसे विनियमित करना और उससे संबंधित या उसके आनुषंगिक विषयों का प्रावधान करना ।" />
        <meta name="keywords" content = "भारतीय प्रतिभूति और विनिमय बोर्ड, सेबी " />
		<link rel="shortcut icon" href="<%=websitePathcommon%>images/icons/sebi-icon.png" type="text/css" media="all" />
		<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
		<meta content="width=device-width, initial-scale=1" name="viewport" />
		<link rel="stylesheet" href="<%=websitePathcommon%>fonts/fonts.css" type="text/css">
        <link rel="stylesheet" href="<%=websitePathcommon%>css/reset.css" type="text/css" media="all"/>
        <link rel="stylesheet" href="<%=websitePathcommon%>css/style.css" type="text/css" media="all"/>
        <link rel="stylesheet" href="<%=websitePathcommon%>css/modal.css"/>
        <link rel="stylesheet" href="<%=websitePath%>css/webslidemenu.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePathcommon%>css/flexslider.css" type="text/css" media="screen" />
        <link rel="stylesheet" href="<%=websitePathcommon%>css/responsive.css" type="text/css" media="all"/>
        <link rel="stylesheet" href="<%=websitePathcommon%>css/bootstrap.min1.css" type="text/css" media="all" />
        <!--[if IE 7]><link rel="stylesheet" href="<%=websitePathcommon%>css/ie7.css" type="text/css" media="all" /><![endif]-->
        <!-- Javascript	================================================== -->
        <!--[if lt IE 9]>
        <script src="<%=websitePathcommon%>js/html5.js"></script>
        <script src="<%=websitePathcommon%>js/css3-mediaqueries.js"></script>
        <link rel="stylesheet" href="<%=websitePathcommon%>css/ie.css" type="text/css" media="all" />
        <![endif]-->
        <script src="<%=websitePathcommon%>js/jquery.min.js"></script>
        <script src="<%=websitePathcommon%>js/b_min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/webslidemenu1.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/jquery-1.7.1.min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/jquery.flexslider.js"></script>
        <script type='text/javascript' src="<%=websitePathcommon%>js/front-end.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/sticky.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/cufon-yui.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/custom.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/common.js"></script>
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
						<li> <a href="<%=websitePath%>index.html" title=" मुख पृष्ठ पर जाने के लिए यहां क्लिक करे ">मुखपृष्ठ</a> </li>
                        <li>&raquo;</li>
						<li><a href="<%=websitePath%>intermediaries.html" title=" मध्यवर्ती (इंटरमीडियरी) / बाज़ार की बुनियादी संस्थाएँ पृष्ठ पर जाने के लिए यहां क्लिक करे "> मध्यवर्ती (इंटरमीडियरी) / बाज़ार की बुनियादी संस्थाएँ पृष्ठ पर जाने के लिए यहां क्लिक करे </a> </li>
						<li>&raquo;</li>
						<li class="active_page"><%=type%></li>
					</ol>
				</nav>
				<div id="member-wrapper" class="clearfix" style="background-color:#fff;">
					<section class="inner-box clearfix">
						<h1><%=type%>
                        </h1>
                            <div class="social-share-btn" id="nonprintableArea">
                                <script type="text/javascript" src="<%=websitePathcommon%>js/sharenew.js"></script>
                            </div>
                        <div class="main_section mirsd-section">
                            <h3 class="title_name">
                            <a class="arrows font-green accordion_up user_module search-btn" onclick="expand_collapse_search('1');" role="button" aria-expanded="true" aria-controls="1" tabindex="0">
                                <span class="font-green panel-title">खोजें</span>
                                <span id="1_search" aria-hidden="true">▼</span>
                            </a>
                            </h3>
                            <div class="main_full" id="1">
                                <div class="tender-search reco-search">
                                    <html:text property ="search" styleId="search" styleClass="search_keyword" onkeypress='javascript: searchFormIntermediary_OnEnter(event);' maxlength="200"/>
                                    <script type="text/javascript">
                                         document.getElementById('search').setAttribute('placeholder', 'शीर्षक का नाम डालकर खोजें');
                                    </script>
                                </div>
                                <div class="go_area"><a href="javascript: void(0);" onclick="javascript: searchFormIntermediary('s','-1');" class="go-search">देखें</a></div>
                            </div>
                        </div>
                        <div id="ajax_cat">
<%
                                            int intermediaryCount = count;
                                            int nextCount = 0;
                                            String prev = "";
                                            String prevclose = "";
                                            String next = "";
                                            String nextclose = "";
                                            int last = 0;
                                            if (session.getAttribute("NEXTVALUE") != null)
                                            {
                                                CurrPageNo = Integer.parseInt((String)session.getAttribute("NEXTVALUE"));
                                                nextCount = CurrPageNo - 1;
%>
                                            <input type="hidden" name="nextValue" value="<%=CurrPageNo%>">
<%
                                        if (nextCount == 0 && intermediaryCount > recordsperpage)
                                        {
                                            next = "<li><a href=\"javascript: searchFormIntermediary('n','-1')\" title='Next' href='#'><i class='fa'>";
                                            nextclose = "</i></a></li>";
                                        }
                                        else if (nextCount > 0 && intermediaryCount >
                                            ((nextCount*recordsperpage) + recordsperpage))
                                        {
                                            next = "<li><a href=\"javascript: searchFormIntermediary('n','-1')\" title='Next' href='#'><i class='fa'>";
                                            nextclose = "</i></a></li>";
                                            prev = "<li><a href=\"javascript: searchFormIntermediary('p','-1')\" title='Prev' href='#'><i class='fa fa-angle-left'>";
                                            prevclose = "</i></a></li>";
                                        }
                                        else if (nextCount > 0 && intermediaryCount <=
                                            ((nextCount*recordsperpage) + recordsperpage))
                                        {
                                            prev = "<li><a href=\"javascript: searchFormIntermediary('p','-1')\" title='Prev' href='#'><i class='fa fa-angle-left'>";
                                            prevclose = "</i></a></li>";
                                            last = intermediaryCount;
                                        }
                                        else
                                        {
                                            recordsperpage = intermediaryCount;
                                        }
                                    }
                                    else
                                    {
                                        recordsperpage = intermediaryCount;
                                    }
                                    int test = nextCount;
                                    int noOfPages = 1;
                                    if (recordsperpage > 0)
                                    {
                                        noOfPages = intermediaryCount / recordsperpage;
                                        if (intermediaryCount % recordsperpage > 0)
                                            noOfPages += 1;
                                    }
                                    if(total > 0)
                                    {
%>
                        <div class="pagination">
                            <div class="pagination_inner">
                                <p><%= nextCount * recordsperpage + 1%> से <%= last > 0 ? last : nextCount * recordsperpage + recordsperpage%> (कुल <%=intermediaryCount%> रिकॉर्ड)</p>
                            </div>
                            <div class="pagination_outer" role="navigation" aria-label="पृष्ठ संख्या">
                                <ul>
                                    <% if(noOfPages > 1 && CurrPageNo != 1) {  %>
                                    <li><a href="javascript: searchFormIntermediary('n', '0');" title="First" aria-label="पहला पृष्ठ" href="#"><i class="fa fa-angle-double-left"></i></a></li>
                                    <% } %>
                                    <%= prev %><%= prevclose %>
                                    <%
                                    int a1 = test - showsizelist;
                                    int a2 = test + showsizelist;
                                    for(int ii = a1; ii <= a2; ii++)
                                    {
                                        if(ii >= 0 && ii < noOfPages)
                                        {
                                            if(ii == test)
                                            {
                                    %>
                                                <li><a class="active" href="#" aria-current="page" aria-label="पृष्ठ <%=ii+1 %>"><%=ii+1 %></a></li>
                                    <%
                                            }
                                            else
                                            {
                                    %>
                                                <li><a href="javascript: searchFormIntermediary('n', '<%=ii%>');" aria-label="पृष्ठ <%= ii+1 %>"><%= ii+1 %></a></li>
                                    <%
                                            }
                                        }
                                    }
                                    %>
                                    <%=next%><%=nextclose%>
                                    <% if (noOfPages > 1 && CurrPageNo != noOfPages) { %>
                                    <li class=""><a href="javascript: searchFormIntermediary('n','<%=(noOfPages  - 1)%>');" title="Last" aria-label="अंतिम पृष्ठ" href="#"><i class="fa fa-angle-double-right"></i></a></li>
                                    <% } %>
                                </ul>
                            </div>
                        </div>
						<div class="main_full cause_detail" style="margin-top:1%">
							<div class="table-scrollable">
								<table class="table table-striped table-bordered table-hover bordered fix_table">
									<thead>
										<tr>
                                            <th width="3%">#</th>
<%
                                            if(type.equals("Application Formats and Fees"))
                                            {
%>
                                                <th width="83%">ब्यौरे</th>
                                                <th width="7%">फीस</th>
<%
                                            }
                                            else
                                            {
%>
                                                <th width="90%">ब्यौरे</th>
<%
                                            }
%>
                                            <th width="7%" style="text-align: center;">ईमेल</th>
										</tr>
									</thead>
									<tbody>
<%
                                    OtherInfo info = null;
                                    for (int i = 0; i < total; i++)
                                    {
                                        ch = 0;
                                        info = (OtherInfo) list.get(i);
                                        if (info != null)
                                        {
                                            file = info.getFile();
                                            if(file != null && !file.equals(""))
                                            {
                                                File f = new File(addPath+file);
                                                if(f.exists())
                                                    ch = 1;
                                            }
                                            if(ch == 1)
                                            {
%>
                                                <tr>
                                                    <td><%=(++cc)%></td>
                                                    <td>
                                                        <ul class="tender-info">
                                                            <li>
                                                                <a onclick="javascript: setIframe('<%= viewPath+file %>');" href="javascript:void(0);" title="<%= info.getTitle() %>" target="_blank" class="btn-info btn-lg" data-toggle="modal" data-target="#pdfModal"><%= info.getTitle() %></a>
                                                            </li>
                                                        </ul>
                                                    </td>
<%
                                                    if(type.equals("Application Formats and Fees"))
                                                    {
                                                        if(info.getFees() != null && !info.getFees().equals(""))
                                                        {
%>

                                                        <td class="email-icon">
                                                            <a role="button" tabindex="0" aria-label="शुल्क - <%= a11yLabel(info.getTitle()) %>" onclick="javascript: showfees('<%= info.getId() %>','<%= info.getTitle()%>')" title="fees" data-toggle='modal' data-target='#myModal' style="cursor: pointer;">
                                                                <i class="fa fa-rupee" aria-hidden="true"></i>
                                                            </a>
                                                        </td>
                                                        <%-- <td><%= info.getFees() != null ? info.getFees() : "" %></td> --%>
<%
                                                        }
                                                        else
                                                        {
%>
                                                            <td class="email-icon">लागू नहीं</td>
<%
                                                        }
                                                    }
%>
                                                    <td class="email-icon">
                                                        <a role="button" tabindex="0" aria-label="ईमेल - <%= a11yLabel(info.getTitle()) %>" onclick="javascript: sharemethod('4', '<%= viewPath+file %>', '', '23', '<%= info.getId() %>')" data-toggle="modal" data-target="#mailModal" style='cursor: pointer;'>
                                                           <i class="fa fa-envelope-o" aria-hidden="true"></i>
                                                        </a>
                                                    </td>
                                                </tr>
<%
                                            }
                                        }
                                        info = null;
                                    }
%>
									</tbody>
								</table>
					    </div><br/>
						</div>
                        <br>
						<div class="pagination">
                            <div class="pagination_inner">
                                <p><%= nextCount * recordsperpage + 1%> से <%= last > 0 ? last : nextCount * recordsperpage + recordsperpage%> (कुल <%=intermediaryCount%> रिकॉर्ड)</p>
                            </div>
                            <div class="pagination_outer" role="navigation" aria-label="पृष्ठ संख्या">
                                <ul>
                                    <% if (noOfPages > 1 && CurrPageNo != 1) {%>
                                    <li><a href="javascript: searchFormIntermediary('n', '0');" title="First" aria-label="पहला पृष्ठ" href="#"><i class="fa fa-angle-double-left"></i></a></li>
                                    <% }%>
                                    <%= prev%><%= prevclose%>
                                    <%
                                    for (int ii = a1; ii <= a2; ii++) {
                                    if (ii >= 0 && ii < noOfPages) {
                                        if (ii == test) {
                                    %>
                                    <li><a class="active" href="#" aria-current="page" aria-label="पृष्ठ <%=ii + 1%>"><%=ii + 1%></a></li>
                                    <%
                                            } else {
                                    %>
                                    <li><a href="javascript: searchFormIntermediary('n', '<%=ii%>');" aria-label="पृष्ठ <%= ii + 1%>"><%= ii + 1%></a></li>
                                    <%
                                                }
                                            }
                                        }
                                    %>
                                    <%=next%><%=nextclose%>
                                    <% if (noOfPages > 1 && CurrPageNo != noOfPages) {%>
                                    <li class=""><a href="javascript: searchFormIntermediary('n','<%=(noOfPages - 1)%>');" title="Last" aria-label="अंतिम पृष्ठ" href="#"><i class="fa fa-angle-double-right"></i></a></li>
                                    <% }%>
                                </ul>
                            </div>
                        </div>
<%
                                    } else {
%>
                                        <div class="pagination">
                                            <div class="pagination_inner">
                                                <p><%= other.getMainPath("record_not_found")%></p>
                                            </div>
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
            <div class="modal fade" id="myModal" tabindex="-1" role="dialog">
            <div class="modal-dialog modal-dialog2" role="document">
            <div class="modal-content">

            <div class="modal-header"><button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">×</span></button><h4 class="modal-title" id="headingLabel"></h4></div>
            <div class="modal-body" id="deptModal">
            </div></div></div>
        </div>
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
                            <iframe id="iframe" class="tender_pdf" width="100%" style="max-height:90%; height:600px;" allowfullscreen webkitallowfullscreen></iframe>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <%@include file ="../logindiv.jsp"%>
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