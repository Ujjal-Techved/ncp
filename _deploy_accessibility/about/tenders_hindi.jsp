<%@page language="java"%>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@page import="java.util.ArrayList"%>
<%@page import="java.io.File"%>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="com.web.sebiweb.about.AboutInfo" %>
<jsp:useBean id="tender" class="com.web.sebiweb.about.About" scope="page"/>
<!DOCTYPE html>
<html lang="hi">
<%
try
{
    ArrayList tenderList = new ArrayList();
    String file = "";
    int count = 0, ch = 0;
    int recordsperpage = tender.getCount();
    if(session.getAttribute("COUNT_LIST") != null)
        count = Integer.parseInt((String) session.getAttribute("COUNT_LIST"));
    if(session.getAttribute("TENDER_LIST") != null)
        tenderList = (ArrayList) session.getAttribute("TENDER_LIST");
    int pageSize = count / recordsperpage;
    if(count % recordsperpage > 0)
        pageSize = pageSize + 1;
    int total = tenderList.size();
    int showsizelist = tender.getCountList("show_size_list");
    int CurrPageNo = 1;
    String websitePath = tender.getMainPath("hindi_website_add_path");
    String websitePathcommon = tender.getMainPath("website_path");
    String viewPath = tender.getMainPath("view_tender_file");
    String addPath = tender.getMainPath("add_tender_file");

    ArrayList periodList = new ArrayList();
    if(session.getAttribute("MONTHYEAR") != null)
        periodList = (ArrayList) session.getAttribute("MONTHYEAR");
    int periodSize = periodList.size();

    AboutInfo info1 = null;
    int awardexists = 0;
    for (int i = 0; i < total; i++)
    {
    info1 = (AboutInfo) tenderList.get(i);
    if(info1.getAwardDate() != null && !info1.getAwardDate().equals(""))
    {
        awardexists = 1;
        break;
    }
    }
%>
	<head>
		<meta charset="utf-8" />
        <meta name="lang" content="hi" />
        <%@page pageEncoding="UTF-8" %>
		<title>सेबी | निविदाएँ </title>
        <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
		<link rel="shortcut icon" href="<%=websitePathcommon%>images/icons/sebi-icon.png" type="text/css" media="all">
        <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1"/>
        <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
        <meta content="width=device-width, initial-scale=1" name="viewport" />
        <link rel="stylesheet" href="<%=websitePathcommon%>fonts/fonts.css" type="text/css">
        <link rel="stylesheet" href="<%=websitePathcommon%>css/date_picker2.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePathcommon%>css/reset.css" type="text/css" media="all">
        <link rel="stylesheet" href="<%=websitePathcommon%>css/style.css" type="text/css" media="all">
        <link rel="stylesheet" href="<%=websitePathcommon%>css/modal.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePath%>css/webslidemenu.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePathcommon%>css/responsive.css" type="text/css" media="all">
        <!--<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.1.1/jquery.min.js"></script>-->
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
						<li class="active_page"> निविदाएँ </li>
					</ol>
				</nav>
				<div id="member-wrapper" class="clearfix">
                    <section id="inside-menu" class="department-news news-detail">
						<div class="">
						<div class="aside stickem">
                                <nav id="nav-main" aria-label="अनुभाग मेनू">
                                    <header class="tender-title mob_hide">
                                        <h3>महीना/वर्ष/स्थिति डालकर खोजें</h3>
                                        <span id="triangle">&nbsp;</span><span id="arrow">&nbsp;</span>
                                    </header>
                                    <header class="hide_filter" role="none">
                                        <input type="hidden" id="expcoll" value="1">
                                        <a role="button" tabindex="0" aria-expanded="false" aria-controls="1" onclick="expand_collapse();">
                                            <span class="font-green panel-title filter_text">महीना/वर्ष/स्थिति डालकर खोजें</span>
                                            <span id="1_arrows" class="filter_arrow" aria-hidden="true">▼</span>
                                        </a>
                                    </header>
                                    <div id="1" class="scroll-div clearfix cssmenu">
                                        <aside class="sidebar" role="none">
                                            <nav class="sidebar-nav" role="none">
                                                <ul class="metismenu" id="auto-collapse-menu-demo1">
                                                    <li id="" class="active_text">                                                        
                                                        <ul aria-expanded="true" class="collapse in">
                                                            <li><a id="m_0000_1" href="javascript: tenderleft('1');" class=""><span>नई निकली हुई निविदाएं</span></a></li>
                                                            <li><a id="m_0000_2" href="javascript: tenderleft('2');" class=""><span>दिए गए टेंडर (निविदाएं)</span></a></li>
                                                            <li><a id="m_0000_3" href="javascript: tenderleft('3');" class=""><span>वे निविदाएं जिनकी तारीख बीत चुकी है</span></a></li>
                                                            <li><a id="m_0000_3" href="javascript: tenderleft('4');" class=""><span>सीमित निविदाएँ</span></a></li>
                                                            <li><a id="m_0000_3" href="javascript: tenderleft('5');" class=""><span>सूचीबद्ध विक्रेताओं/एजेंसियों की सूची</span></a></li>
                                                            <li><a id="m_0000_-1" class="sub_active" href="javascript: tenderleft('-1');"><span>सभी निविदाएं</span></a></li>
                                                        </ul>
                                                    </li>
                                                </ul>
                                                <ul class="metismenu" id="auto-collapse-menu-demo">  
<% 
                                            if(periodSize > 0) {
                                            int year = 0, cc = 0;
                                            AboutInfo periodInfo = null;
                                            for(int j=0; j < periodSize;j++){                                              
                                                periodInfo = (AboutInfo) periodList.get(j);
                                                if(periodInfo != null) {
                                             if(year == 0)
                                             {
                                                 year = periodInfo.getYear();
%>
                                            <li id="li<%=year%>">
                                                <a href='javascript: void(0);' aria-expanded='true'>
                                                    <span class='sidebar-nav-item'> <%=periodInfo.getYear()%></span>
                                                    <span class='fa arrow'></span>
                                                </a>
                                            <ul aria-expanded='true' id="ul<%=year%>">
<%                                             
                                             }
                                             if(year != periodInfo.getYear())
                                             {
                                                 year = periodInfo.getYear();
%>
                                                </ul>
                                                </li>
                                                <li id="li<%=year%>"><a href='javascript: void(0);' aria-expanded='true'><span class='sidebar-nav-item'> <%=periodInfo.getYear()%></span><span class='fa arrow'></span></a>
                                                <ul aria-expanded='true' id="ul<%=year%>">
                                                <li><a id="m_<%=periodInfo.getYear()%>_<%=periodInfo.getMonth()%>" href="javascript: searchFormTender1('n', '0','<%=periodInfo.getYear()%>','<%=periodInfo.getMonth()%>','<%= year %>');"><%= periodInfo.getTitle()%></a></li><%                                              
                                                cc++;
                                             }
                                             else
                                             {
%>
                                                 <li><a id="m_<%=periodInfo.getYear()%>_<%=periodInfo.getMonth()%>" class="" href="javascript: searchFormTender1('n', '0','<%=periodInfo.getYear()%>','<%=periodInfo.getMonth()%>','<%= year %>');"><span><%= periodInfo.getTitle()%></span></a></li>
<%
                                             }
                                            } }
                                            if(true)
                                            {
%>
                                                </ul>
                                                </li>
<%
                                            }
                                            }

%>
										</ul>
                                    </nav>
                                </aside>
                            </div>
                        <div id="department-news-bottom"></div>
                    </nav>
                    <nav id="nav-mobile"></nav>
                </div>
                </div>
            </section>
                    
					<section class="department-slider news-detail-slider news_main">
						<h1>
                            निविदाएँ
                        </h1>
                            <div class="social-share-btn">
                                <script type="text/javascript" src="<%=websitePathcommon%>js/sharenew.js"></script>
                            </div>
                        <div class="social-share clearfix">
                            <section class="main_section">
                                <h3 class="title_name">
                                    <a class="arrows font-green accordion_up user_module search-btn" href="javascript:expand_collapse_search('2');" role="button" aria-expanded="true" aria-controls="2">
                                        <span class="font-green panel-title">खोजें</span>
                                        <span id="2_search" aria-hidden="true">&#9660;</span>
                                    </a>
                                </h3>
                                <div class="main_full search_main" id="2">
                                    <label class="lable_value" for="search">Search</label>
                                    <div class="tender-search">
                                        <html:text property ="search" styleId="search" styleClass="search_keyword" maxlength="200"/>
                                        <script type="text/javascript">
                                             document.getElementById('search').setAttribute('placeholder', 'शीर्षक डालकर खोजें');
                                        </script>
                                    </div>
                                    <div class="date_picker_area">
                                        <span class="fr_date"><label for="fromDate"> तारीख :</label></span>
                                        <div class="input-group date from_date">
                                            <html:text property="fromDate" styleId="fromDate" maxlength="10" style ="width:100% !important;" styleClass="form-control input_date input-group-addon"/>
                                            <script type="text/javascript">
                                                if(document.getElementById('fromDate').value == "")
                                                 document.getElementById('fromDate').setAttribute('placeholder', 'DD-MM-YYYY'); document.getElementById('fromDate').setAttribute('aria-label', 'तारीख से (DD-MM-YYYY)');
                                                else
                                                 document.getElementById('fromDate').removeAttribute('placeholder');
                                            </script>
                                        </div>
                                        <span class="to_date"><label for="toDate"> - </label></span>
                                        <div class="input-group date from_date">
                                            <html:text property="toDate" styleId="toDate" maxlength="10" style="width:100% !important;" styleClass="form-control input_date input-group-addon"/>
                                            <script type="text/javascript">
                                                 document.getElementById('toDate').setAttribute('placeholder', 'DD-MM-YYYY'); document.getElementById('toDate').setAttribute('aria-label', 'तारीख तक (DD-MM-YYYY)');
                                            </script>
                                        </div>
                                    </div>
                                    <html:hidden property="awardIndex" value="-1" /> 
                                    <div class="go_area go-area"><a href="#" onclick="javascript: searchFormTender('s','-1');" class="go-search go_search"> देखें </a></div>
                                    <div class="go_area go-area"><a href="#" onclick="javascript: resetTender();" class="go-search go_search">फिर से डालें</a></div>
                                </div>
                        <div id="ajax_cat">
<%
                                            int tenderCount = count;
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
                                        if (nextCount == 0 && tenderCount > recordsperpage)
                                        {
                                            next = "<li><a href=\"javascript: searchFormTender('n','-1')\" title='Next'><i class='fa'>";
                                            nextclose = "</i></a></li>";
                                        }
                                        else if (nextCount > 0 && tenderCount >
                                            ((nextCount*recordsperpage) + recordsperpage))
                                        {
                                            next = "<li><a href=\"javascript: searchFormTender('n','-1')\" title='Next'><i class='fa'>";
                                            nextclose = "</i></a></li>";
                                            prev = "<li><a href=\"javascript: searchFormTender('p','-1')\" title='Prev'><i class='fa fa-angle-left'>";
                                            prevclose = "</i></a></li>";
                                        }
                                        else if (nextCount > 0 && tenderCount <=
                                            ((nextCount*recordsperpage) + recordsperpage))
                                        {
                                            prev = "<li><a href=\"javascript: searchFormTender('p','-1')\" title='Prev'><i class='fa fa-angle-left'>";
                                            prevclose = "</i></a></li>";
                                            last = tenderCount;
                                        }
                                        else
                                        {
                                            recordsperpage = tenderCount;
                                        }
                                    }
                                    else
                                    {
                                        recordsperpage = tenderCount;
                                    }
                                    int test = nextCount;
                                    int noOfPages = 1;
                                    if (recordsperpage > 0)
                                    {
                                        noOfPages = tenderCount / recordsperpage;
                                        if (tenderCount % recordsperpage > 0)
                                            noOfPages += 1;
                                    }
                                    if(total > 0)
                                    {
%>
                        <div class="pagination">
                            <div class="pagination_inner">
                                <p><%= nextCount * recordsperpage + 1%> से <%= last > 0 ? last : nextCount * recordsperpage + recordsperpage%> (कुल <%=tenderCount%> रिकॉर्ड) </p>
                            </div>
                            <div class="pagination_outer" role="navigation" aria-label="पृष्ठ संख्या">
                                <ul>
                                    <% if(noOfPages > 1 && CurrPageNo != 1) {  %>
                                    <li><a href="javascript: searchFormTender('n', '0');" title="First" aria-label="पहला पृष्ठ"><i class="fa fa-angle-double-left"></i></a></li>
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
                                                <li><a href="javascript: searchFormTender('n', '<%=ii%>');" aria-label="पृष्ठ <%= ii+1 %>"><%= ii+1 %></a></li>
                                    <%
                                            }
                                        }
                                    }
                                    %>
                                    <%=next%><%=nextclose%>
                                    <% if (noOfPages > 1 && CurrPageNo != noOfPages) { %>
                                    <li class=""><a href="javascript: searchFormTender('n','<%=(noOfPages  - 1)%>');" title="Last" aria-label="अंतिम पृष्ठ"><i class="fa fa-angle-double-right"></i></a></li>
                                    <% } %>
                                </ul>
                            </div>
                        </div>
						<div class="main_full cause_detail" style="margin-top:1%">
							<div class="table-scrollable">
								<table class="table table-striped table-bordered table-hover bordered fix_table">
									<thead>
										<tr>
                                            <th width="11%">निविदा सं.</th>
											<th width="12%">जारी किए जाने की तारीख</th>
                                            <th width="12%">अंतिम तारीख</th>
                                            <th width="48%"> ब्यौरे </th>
                                            <c:if test="${aboutForm.awardIndex != 1}">
                                                <% if(awardexists == 1) { %>
                                                <th width="17%">Tenders Awarded</th>
                                                <% } %>
                                            </c:if>
										</tr>
									</thead>
									<tbody>
<%
                                    AboutInfo info = null;
                                    for (int i = 0; i < total; i++)
                                    {
                                        ch = 0;
                                        info = (AboutInfo) tenderList.get(i);
                                        if (info != null)
                                        {
                                            file = info.getAttachfile();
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
                                                    <td><%= info.getTenderNo() != null ? info.getTenderNo() : "" %></td>
                                                    <td><%= tender.changeMonthShort(info.getIssueDate() != null ? info.getIssueDate() : "") %></td>
                                                    <td><%= tender.changeMonthShort(info.getEndDate() != null ? info.getEndDate() : "") %></td>
                                                    <td>
                                                        <ul class="tender-info"><li>
                                                            <a onclick="javascript: setIframeTender('<%= viewPath+file %>', '<%=tender.removeforTender(info.getTitle())%>');" href="javascript:void(0);" title="<%= info.getTitle() %>" target="_blank" data-toggle="modal" data-target="#pdfModal"><%= info.getTitle() %></a>
                                                        </li></ul>
                                                    </td>
                                                    <c:if test="${aboutForm.awardIndex != 1}">
                                                        <% if(awardexists == 1) { %>
                                                    <td><%= info.getAwardDate() != null ? info.getAwardDate() : "" %></td>
                                                    <% } %>
                                                    </c:if>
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
                                <p><%= nextCount * recordsperpage + 1%> से <%= last > 0 ? last : nextCount * recordsperpage + recordsperpage%> (कुल <%=tenderCount%> रिकॉर्ड) </p>
                            </div>
                            <div class="pagination_outer" role="navigation" aria-label="पृष्ठ संख्या">
                                <ul>
                                    <% if (noOfPages > 1 && CurrPageNo != 1) {%>
                                    <li><a href="javascript: searchFormTender('n', '0');" title="First" aria-label="पहला पृष्ठ"><i class="fa fa-angle-double-left"></i></a></li>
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
                                    <li><a href="javascript: searchFormTender('n', '<%=ii%>');" aria-label="पृष्ठ <%= ii + 1%>"><%= ii + 1%></a></li>
                                    <%
                                                }
                                            }
                                        }
                                    %>
                                    <%=next%><%=nextclose%>
                                    <% if (noOfPages > 1 && CurrPageNo != noOfPages) {%>
                                    <li class=""><a href="javascript: searchFormTender('n','<%=(noOfPages - 1)%>');" title="Last" aria-label="अंतिम पृष्ठ"><i class="fa fa-angle-double-right"></i></a></li>
                                    <% }%>
                                </ul>
                            </div>
                        </div>
<%
                                    } else {
%>
                        <div class="pagination">
                            <div class="pagination_inner">
                                <p><%= tender.getMainPath("record_not_found")%></p>
                            </div>
                        </div>
<%
                                    }
%>
                        </div>
                        </section>
                    </div>
					</section>
				</div>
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
                        <h4 class="modal-title"><span id="title_span">Tender Details</span></h4>
                    </div>
                    <div class="modal-body">
                        <div style="text-align: center;">
                            <!--<iframe src="http://docs.google.com/gview?url=http://www.pdf995.com/samples/pdf.pdf&amp;embedded=true" class="tender_pdf" frameborder="0"></iframe>-->
                            <iframe id="iframe" class="tender_pdf" frameborder="0" width='400' height='300' allowfullscreen webkitallowfullscreen></iframe>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <%@include file ="../logindiv.jsp"%>
        
		<script type='text/javascript' src="<%=websitePathcommon%>js/common.js"></script>
        <script type='text/javascript' src="<%=websitePath%>js/commonsite.js"></script>
		<script type='text/javascript' src="<%=websitePath%>js/about.js"></script>

        <!-- BEGIN GLOBAL MANDATORY JS -->
        <script type="text/javascript" src="<%=websitePathcommon%>js/jquery-2.2.4.min.js"></script>
			<script type="text/javascript" src="<%=websitePathcommon%>js/jquery.min.js"></script>
			<script type="text/javascript" src="<%=websitePathcommon%>js/b_min.js"></script>
            <script type="text/javascript" src="<%=websitePathcommon%>js/webslidemenu1.js"></script>
            <script type="text/javascript" src="<%=websitePathcommon%>js/jquery-1.7.1.min.js"></script>
            <script type="text/javascript" src="<%=websitePathcommon%>js/sticky.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/custom.js"></script>            
			<!-- END GLOBAL MANDATORY JS -->

			<!-- BEGIN PAGE LEVEL PLUGINS -->
			<script type='text/javascript' src="<%=websitePathcommon%>js/date_picker1.js"></script>
            <script type='text/javascript' src="<%=websitePathcommon%>js/date_picker2.js"></script>
            <script type="text/javascript" src="<%=websitePathcommon%>js/front-end.js"></script>
			<script type="text/javascript" src="<%=websitePathcommon%>js/emailtofriend.js"></script>            
            <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
			<!-- END PAGE LEVEL PLUGINS -->
<script type="text/javascript">
    $(function(){
	$('.input-group.date').datepicker({
		todayHighlight: true,
		autoclose: true,
		orientation: 'bottom auto'
	});
});
</script>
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
%>
</html>