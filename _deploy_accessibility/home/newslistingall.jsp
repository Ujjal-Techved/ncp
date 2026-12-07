<%@page language="java"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.Collection"%>
<%@page import="java.util.Iterator"%>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="com.web.sebiweb.home.HomeInfo" %>
<jsp:useBean id="home" class="com.web.sebiweb.home.Home" scope="page"/>
<!DOCTYPE html>
<html lang="en">
<%
try
{
    ArrayList entryList = new ArrayList();
    int count = 0;
    int recordsperpage = home.getCount();
    if(session.getAttribute("COUNT_LIST") != null)
        count = Integer.parseInt((String) session.getAttribute("COUNT_LIST"));
    if(session.getAttribute("ENTRY_LIST") != null)
        entryList = (ArrayList) session.getAttribute("ENTRY_LIST");
    int pageSize = count / recordsperpage;
    if(count % recordsperpage > 0)
        pageSize = pageSize + 1;
    int total = entryList.size();
    int showsizelist = home.getCountList("show_size_list");
    int CurrPageNo = 1;
    String websitePath = home.getMainPath("website_path");
    Collection section = null;
    String str = "", sectName = "";
    int sectionId = 0, cid = 0;
    if(request.getAttribute("SECTION_ID")!=null)
        sectionId =(Integer)request.getAttribute("SECTION_ID");
    if(request.getAttribute("SECTION_LIST")!=null)
        section =(Collection)request.getAttribute("SECTION_LIST");
    if(request.getAttribute("CID")!=null)
        cid =(Integer)request.getAttribute("CID");
    if(section.size() > 0)
    {
        Iterator iter = section.iterator();
        while(iter.hasNext())
        {
            HomeInfo hinfo = (HomeInfo) iter.next();
            if(hinfo != null)
            {
                int id = hinfo.getDdlId();
                String name = hinfo.getDdlValue() != null ? hinfo.getDdlValue(): "";
                if(id > 0)
                {
                    if(sectionId == id)
                    {
                        str += "<li id='sect_"+id+"' class='active_text'><a href=\"javascript: showSectionEntry('"+id+"','0','0');\"><span> "+name+" </span></a></li>";
                        str += "<input type='hidden' id='sectId' value='"+id+"'>";
                        sectName = name;
                    }
                    else
                        str += "<li id='sect_"+id+"'><a href=\"javascript: showSectionEntry('"+id+"','0','0');\"><span> "+name+" </span></a></li>";
                }
            }
        }
    }
%>
    <head>
        <meta charset="utf-8"/>
        <%@page pageEncoding="UTF-8" %>
        <title>SEBI | News List All</title>
        <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
        <meta name="lang" content="en" />
        <meta name="title" content = "SEBI | News List All" />
        <meta name="description" content = "Securities and Exchange Board of India is made for protect the interests of investors in securities and to promote the development of, and to regulate the securities market and for matters connected therewith or incidental thereto" />
        <meta name="keywords" content = "Securities and Exchange Board of India, SEBI" />
        <link rel="shortcut icon" href="<%=websitePath%>images/icons/sebi-icon.png" type="text/css" media="all">
        <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
        <link rel="stylesheet" href="<%=websitePath%>fonts/fonts.css" type="text/css">
        <link rel="stylesheet" href="<%=websitePath%>css/date_picker2.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePath%>css/reset.css" type="text/css" media="all">
        <link rel="stylesheet" href="<%=websitePath%>css/style.css" type="text/css" media="all">
        <link rel="stylesheet" href="<%=websitePath%>css/modal.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePath%>css/webslidemenu.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePath%>css/responsive.css" type="text/css" media="all">        
        <!--[if IE 7]><link rel="stylesheet" href="<%=websitePath%>css/ie7.css" type="text/css" media="all" /><![endif]-->
        <!-- Javascript	================================================== -->
        <!--[if lt IE 9]>
        <script src="<%=websitePath%>js/html5.js"></script>
        <script src="<%=websitePath%>js/css3-mediaqueries.js"></script>
        <link rel="stylesheet" href="<%=websitePath%>css/ie.css" type="text/css" media="all" />
        <![endif]-->
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
    <body id="mainContainer">
    <html:form action="/home/HomeAction.do" onsubmit="return false;" styleClass="form-horizontal">
        <%@include file ="../header.jsp"%>
        <!--header-->
        <div class="wrapper clearfix" id="main-content" role="main">
            <nav class="cfc-main-header breadcrum" aria-label="Breadcrumb">
                <ol class="cfc-breadcrumb" id="brdcrm">
                    <li><a href="<%=websitePath%>index.html">Home</a> </li>
                    <li>&raquo;</li>
                    <li class="active_page"><%=sectName != null && !sectName.equals("") ? sectName : "News Listing"%></li>
                    <span id ="infobrdname"></span>
                </ol>
            </nav>
            <div class="main-full">
                <div id="member-wrapper" class="clearfix">
                    <section id="inside-menu" class="department-news news-detail">
                        <div>
                            <div class="aside stickem">
                                <nav id="nav-main" aria-label="Section menu">
                                    <header class="mob_hide" role="none">
                                        <h3>Section</h3>
                                        <span id="triangle">&nbsp;</span><span id="arrow">&nbsp;</span>
                                    </header>
                                    <header class="hide_filter" role="none">
                                        <input type="hidden" id="expcoll" value="1">
                                        <a role="button" tabindex="0" aria-expanded="false" aria-controls="1" onclick="expand_collapse();">
                                            <span class="font-green panel-title filter_text">Section</span>
                                            <span id="1_arrows" class="filter_arrow" aria-hidden="true">▼</span>
                                        </a>
                                    </header>
                                    <div id="1" class="scroll-div clearfix cssmenu">
                                        <aside class="sidebar" role="none">
                                            <nav class="sidebar-nav" role="none">
                                                <ul class="metismenu" id="auto-collapse-menu-demo">
                                                    <%=str%>
                                                    <% if(cid == 77)
                                                    { %>
                                                    <li class=''><a href="https://www.sebi.gov.in/mdr-repository/mdr_repository.html" target="_blank"><span> Repository</span></a></li>
                                                    <li class=''><a href="https://www.sebi.gov.in/statistics/municipalbonds.html" target="_blank"><span> Statistics</span></a></li>
                                                    <% } %>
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
                    <section class="department-slider news_main news-detail-slider">
                        <h1>
                            <%=sectName != null && !sectName.equals("") ? sectName : "News Listing"%>
                            <span id ="infoname"></span>
                        </h1>
                        <div class="social-share-btn">
                            <script type="text/javascript" src="<%=websitePath%>js/sharenew.js"></script>
                        </div>
                        <div class="social-share clearfix">
                            <section class="main_section">
                                <h3 class="title_name">
                                    <a class="arrows font-green accordion_up user_module search-btn" href="javascript:expand_collapse_search('2');" role="button" aria-expanded="true" aria-controls="2">
                                        <span class="font-green panel-title">Search</span>
                                        <span id="2_search" aria-hidden="true">&#9660;</span>
                                    </a>
                                </h3>
                                <div id="2" class="main_full search_main">
                                    <label class="lable_value" for="search">Search</label>
                                    <div class="search_area report_area">
                                        <html:text property ="search" styleId="search" styleClass="search_keyword" onkeypress='javascript: searchFormNewsListAll_OnEnter(event);' maxlength="200"/>
                                        <script type="text/javascript">
                                             document.getElementById('search').setAttribute('placeholder', 'Search by Title, Keywords, Entity Name');
                                        </script>
                                    </div>
                                    <div class="date_picker_area">
                                        <span class="fr_date"><label for="fromDate">Date :</label></span>
                                        <div class="input-group date from_date">
                                            <html:text property="fromDate" styleId="fromDate" maxlength="10" style ="width:100% !important;" styleClass="form-control input_date input-group-addon"/>
                                            <script type="text/javascript">
                                                 document.getElementById('fromDate').setAttribute('placeholder', 'DD-MM-YYYY'); document.getElementById('fromDate').setAttribute('aria-label', 'From Date (DD-MM-YYYY)');
                                            </script>                                            
                                        </div>
                                        <span class="to_date"><label for="toDate">To</label></span>
                                        <div class="input-group date from_date">
                                            <html:text property="toDate" styleId="toDate" maxlength="10" style ="width:100% !important;" styleClass="form-control input_date input-group-addon"/>
                                            <script type="text/javascript">
                                                 document.getElementById('toDate').setAttribute('placeholder', 'DD-MM-YYYY'); document.getElementById('toDate').setAttribute('aria-label', 'To Date (DD-MM-YYYY)');
                                            </script>
                                        </div>
                                    </div>
                                    <label class="lable_value" for="deptId">Department</label>
                                    <div class="select_sub_section report_sub_section">
                                        <html:select property="deptId" title="Department" styleId="deptId" styleClass="f_control">
                                            <html:optionsCollection filter="false" property="deptColl" label="ddlValue" value="ddlId">
                                            </html:optionsCollection>
                                        </html:select>
                                    </div>
                                    <label class="lable_value" for="sid">Section</label>
                                    <div class="select_sub_section report_sub_section">
                                        <html:select property="sid" styleId="sid" styleClass="f_control" onchange="javascript: fillSubSection();">
                                            <html:optionsCollection filter="false" property="sectionColl" label="ddlValue" value="ddlId">
                                            </html:optionsCollection>
                                        </html:select>
                                    </div>
                                    <label class="lable_value" for="ssid">Sub Section</label>
                                    <div class="select_sub_section report_sub_section" id="ss_div" style="display:none">
                                        <html:select property="ssid" title="Sub Section" styleId="ssid" styleClass="f_control" onchange="javascript: fillSubSectionMenu();">
                                            <html:optionsCollection filter="true" property="subSectionColl" label="ddlValue" value="ddlId">
                                            </html:optionsCollection>
                                        </html:select>
                                    </div>
                                    <label class="lable_value" for="smid">Sub Sub Section</label>
                                    <div id="sm_div1" style="display:none">
                                        <html:select property="smid" title="Sub Sub Section" styleId="smid" styleClass="f_control">
                                            <html:optionsCollection filter="true" property="commomColl" label="ddlValue" value="ddlId">
                                            </html:optionsCollection>
                                        </html:select>
                                    </div>
                                    <label class="lable_value" for="intmid">Intermediary</label>
                                    <div id="sm_div2" style="display:none">
                                        <html:select property="intmid" title="Intermediary" styleId="intmid" styleClass="f_control">
                                            <html:optionsCollection filter="true" property="commomColl" label="ddlValue" value="ddlId">
                                            </html:optionsCollection>
                                        </html:select>
                                    </div>
                                    <label class="lable_value" for="cid">Info For</label>
                                    <div class="select_s_s_list report_sub_section">
                                        <html:select property="cid" styleId="cid" styleClass="f_control">
                                            <html:optionsCollection filter="true" property="catgColl" label="ddlValue" value="ddlId">
                                            </html:optionsCollection>
                                        </html:select>
                                    </div>
                                    <div style="float:left;">
                                    <div class="go_area go-area"><a href="javascript: searchFormNewsListAll('s','-1');" class="go-search go_search">GO</a></div>
                                    <div class="go_area go-area"><a href="javascript: resetFormNewsList();" class="go-search go_search">Reset</a></div>
                                </div></div>
                                <div class="main_full top_space">
                                    <div id="ajax_cat">
<%
                                            int entryCount = count;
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
                                        if (nextCount == 0 && entryCount > recordsperpage)
                                        {
                                            next = "<li><a href=\"javascript: searchFormNewsListAll('n','-1')\" title='Next'><i class='fa'>";
                                            nextclose = "</i></a></li>";
                                        }
                                        else if (nextCount > 0 && entryCount >
                                            ((nextCount*recordsperpage) + recordsperpage))
                                        {
                                            next = "<li><a href=\"javascript: searchFormNewsListAll('n','-1')\" title='Next'><i class='fa'>";
                                            nextclose = "</i></a></li>";
                                            prev = "<li><a href=\"javascript: searchFormNewsListAll('p','-1')\" title='Prev'><i class='fa fa-angle-left'>";
                                            prevclose = "</i></a></li>";
                                        }
                                        else if (nextCount > 0 && entryCount <=
                                            ((nextCount*recordsperpage) + recordsperpage))
                                        {
                                            prev = "<li><a href=\"javascript: searchFormNewsListAll('p','-1')\" title='Prev'><i class='fa fa-angle-left'>";
                                            prevclose = "</i></a></li>";
                                            last = entryCount;
                                        }
                                        else
                                        {
                                            recordsperpage = entryCount;
                                        }
                                    }
                                    else
                                    {
                                        recordsperpage = entryCount;
                                    }
                                    int test = nextCount;
                                    int noOfPages = 1;
                                    if (recordsperpage > 0)
                                    {
                                        noOfPages = entryCount / recordsperpage;
                                        if (entryCount % recordsperpage > 0)
                                            noOfPages += 1;
                                    }
                                    if(total > 0)
                                    {
%>
                        <div class="pagination">
                            <div class="pagination_inner">
                                <p><%= nextCount * recordsperpage + 1%> to <%= last > 0 ? last : nextCount * recordsperpage + recordsperpage%> of <%=entryCount%> records</p>
                            </div>
                            <div class="pagination_outer" role="navigation" aria-label="Pagination">
                                <ul>
                                    <% if(noOfPages > 1 && CurrPageNo != 1) {  %>
                                    <li><a href="javascript: searchFormNewsListAll('n', '0');" title="First" aria-label="First page"><i class="fa fa-angle-double-left"></i></a></li>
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
                                                <li><a class="active" href="#" aria-current="page" aria-label="Page <%=ii+1 %>"><%=ii+1 %></a></li>
                                    <%
                                            }
                                            else
                                            {
                                    %>
                                                <li><a href="javascript: searchFormNewsListAll('n', '<%=ii%>');" aria-label="Page <%= ii+1 %>"><%= ii+1 %></a></li>
                                    <%
                                            }
                                        }
                                    }
                                    %>
                                    <%=next%><%=nextclose%>
                                    <% if (noOfPages > 1 && CurrPageNo != noOfPages) { %>
                                    <li class=""><a href="javascript: searchFormNewsListAll('n','<%=(noOfPages  - 1)%>');" title="Last" aria-label="Last page"><i class="fa fa-angle-double-right"></i></a></li>
                                    <% } %>
                                </ul>
                            </div>
                        </div>
                        <div class='main_full top_space'>
                            <div class='table-scrollable'>
                                <table class='table table-striped table-bordered table-hover bordered fix_table dataTable no-footer' id='sample_1' role='grid' aria-describedby='sample_1_info'>
                                    <thead>
                                        <tr role='row'>
                                            <th style='width:18%'>Date</th>
                                            <th style='width:18%'>Type</th>
                                            <% if(cid == 71) { %><th style='width:18%'>Department Name</th><% } %>
                                            <% if(sectionId == 3) { %><th style='width:18%'>Sub Type</th><% } %>
                                            <th>Title</th>
                                        </tr>
                                    </thead>
                                    <tbody>
<%
                        HomeInfo info = null;
                        String name, title, reportDate,ext="",url;
                        int httpexists;
                        for (int i = 0; i < total; i++)
                        {
                            info = (HomeInfo) entryList.get(i);
                            if (info != null)
                            {
                                name = info.getSname() != null ? info.getSname() : "";
                                title = info.getTitle() != null ? info.getTitle() : "";
                                reportDate = (info.getEntryDate() != null ? info.getEntryDate() : "").intern();
                                if(info.getFolderName() != null && !info.getFolderName().equals("") && info.getFolderName().lastIndexOf(".") != -1)
                                    ext = info.getFolderName().substring(info.getFolderName().lastIndexOf("."));
                                if(ext.equals(".rar") || ext.equals(".zip"))
                                    ext = "download";
                                else
                                    ext="";
                                httpexists = info.getFolderName().indexOf("http");
                                if(httpexists == 0)
                                    url = info.getFolderName();
                                else
                                    url = websitePath+info.getFolderName();
%>
                                    <tr role='row' class='odd'>
                                    <td><%= reportDate %></td>
                                    <td><%if(name != null && !name.equals("")) { %><%= name %><% } else { %>Others<% } %></td>
                                    <% if(cid == 71) { %><td><%= info.getDeptName() != null ? info.getDeptName() : "" %></td><% } %>
                                    <% if(sectionId == 3) { %><td><%= info.getSubsectionName1() != null ? info.getSubsectionName1() : "" %></td><% } %>
                                    <td><a href="<%= url %>" <%=ext%> target="_blank" title="<%= title %>" class="points"> <%= title %></a></td>
                                </tr>
<%
                            }
                            info = null;
                        }
%>
                                    </tbody>
                                </table>
                            </div>
                        </div>
						<div class="pagination">
                            <div class="pagination_inner">
                                <p><%= nextCount * recordsperpage + 1%> to <%= last > 0 ? last : nextCount * recordsperpage + recordsperpage%> of <%=entryCount%> records</p>
                            </div>
                            <div class="pagination_outer" role="navigation" aria-label="Pagination">
                                <ul>
                                    <% if (noOfPages > 1 && CurrPageNo != 1) {%>
                                    <li><a href="javascript: searchFormNewsListAll('n', '0');" title="First" aria-label="First page"><i class="fa fa-angle-double-left"></i></a></li>
                                    <% }%>
                                    <%= prev%><%= prevclose%>
                                    <%
                                    for (int ii = a1; ii <= a2; ii++) {
                                    if (ii >= 0 && ii < noOfPages) {
                                        if (ii == test) {
                                    %>
                                    <li><a class="active" href="#" aria-current="page" aria-label="Page <%=ii + 1%>"><%=ii + 1%></a></li>
                                    <%
                                            } else {
                                    %>
                                    <li><a href="javascript: searchFormNewsListAll('n', '<%=ii%>');" aria-label="Page <%= ii + 1%>"><%= ii + 1%></a></li>
                                    <%
                                                }
                                            }
                                        }
                                    %>
                                    <%=next%><%=nextclose%>
                                    <% if (noOfPages > 1 && CurrPageNo != noOfPages) {%>
                                    <li class=""><a href="javascript: searchFormNewsListAll('n','<%=(noOfPages - 1)%>');" title="Last" aria-label="Last page"><i class="fa fa-angle-double-right"></i></a></li>
                                    <% }%>
                                </ul>
                            </div>
                        </div>
<%
                                    } else {
%>
                        <div class="pagination">
                            <div class="pagination_inner">
                                <p><%= home.getMainPath("record_not_found")%></p>
                            </div>
                        </div>
<%
                                    }
%>
                        </div>
                        </div>
                            </section>
                        </div>
                    </section>
                </div>
            </div>
            <!--one-third-->
        </div>
        <!--wrapper-->
        <div id="footer-aside">
            <script type="text/javascript" src="<%=websitePath%>js/footer.js"></script>
        </div>
        <div id="entryModal" class="modal fade" role="dialog"></div>
        <script type="text/javascript" src="<%=websitePath%>js/emailtofriend.js"></script>
        <%@include file ="../logindiv.jsp"%>
        <script type="text/javascript" src="<%=websitePath%>js/jquery-2.2.4.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/jquery.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/b_min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/webslidemenu1.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/jquery-1.7.1.min.js"></script>        
        <script type="text/javascript" src="<%=websitePath%>js/sticky.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/custom.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/right-sidemenu.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/jquery.flexslider.js"></script>
         <script type='text/javascript' src="<%=websitePath%>js/date_picker1.js"></script>
        <script type='text/javascript' src="<%=websitePath%>js/date_picker2.js"></script>
		<script type='text/javascript' src="<%=websitePath%>js/common.js"></script>
        <script type='text/javascript' src="<%=websitePath%>js/commonsite.js"></script>
		<script type='text/javascript' src="<%=websitePath%>js/entry.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/front-end.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/jflickrfeed.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/cufon-yui.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/jquery.carouFredSel-5.6.1.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/kendo.web.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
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
            addLoadEvent(infoOnLoad());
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