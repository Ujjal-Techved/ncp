<%@page language="java"%>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.Collection"%>
<%@page import="java.util.Iterator"%>
<%@page import="java.io.File"%>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="com.web.sebiweb.home.HomeInfo" %>
<jsp:useBean id="home" class="com.web.sebiweb.home.Home" scope="page"/>
<!DOCTYPE html>
<html lang="hi">
<%
try
{
    ArrayList entryList = new ArrayList();
    int count = 0;
    int recordsperpage = home.getCount();
    if(session.getAttribute("COUNT_LIST") != null)
        count = Integer.parseInt((String) session.getAttribute("COUNT_LIST"));
    if(session.getAttribute("ENTRY_LIST_HINDI") != null)
        entryList = (ArrayList) session.getAttribute("ENTRY_LIST_HINDI");
    int pageSize = count / recordsperpage;
    if(count % recordsperpage > 0)
        pageSize = pageSize + 1;
    int total = entryList.size();
    int showsizelist = home.getCountList("show_size_list");
    int CurrPageNo = 1;
    String websitePath = home.getMainPath("hindi_website_add_path");
    String websitePathcommon = home.getMainPath("website_path");
    Collection section = null;
    String sectName = "", subSectName = "", subSectMenuName = "",sectNameEng = "", subSectNameEng = "";
    int sectionId = 0,subsectionId=0, subsectionMenuId = 0;
    if(request.getAttribute("SECTION_ID")!=null)
        sectionId =(Integer)request.getAttribute("SECTION_ID");
    if(request.getAttribute("SUBSECTION_ID")!=null)
        subsectionId =(Integer)request.getAttribute("SUBSECTION_ID");
    if(request.getAttribute("SUBSECTION_MENU_ID")!=null)
        subsectionMenuId =(Integer)request.getAttribute("SUBSECTION_MENU_ID");
    if(request.getAttribute("SECTION_NAME")!=null)
        sectName =(String)request.getAttribute("SECTION_NAME");
    if(request.getAttribute("SUB_SECTION_NAME")!=null)
        subSectName =(String)request.getAttribute("SUB_SECTION_NAME");
    if(request.getAttribute("SUB_SECTION_MENU_NAME")!=null)
        subSectMenuName =(String)request.getAttribute("SUB_SECTION_MENU_NAME");
    if(request.getAttribute("SECTION_NAMEENG")!=null)
        sectNameEng =(String)request.getAttribute("SECTION_NAMEENG");
    if(request.getAttribute("SUB_SECTION_NAMEENG")!=null)
        subSectNameEng =(String)request.getAttribute("SUB_SECTION_NAMEENG");
    if(request.getAttribute("SECTION_LIST")!=null)
        section =(Collection)request.getAttribute("SECTION_LIST");
    int subseccount=0;
    if(request.getAttribute("SUBSECTCOLLSIZE")!=null)
        subseccount =(Integer)request.getAttribute("SUBSECTCOLLSIZE");
    int deptcount=0;
    if(request.getAttribute("DEPTCOLLSIZE")!=null)
        deptcount =(Integer)request.getAttribute("DEPTCOLLSIZE");
    int intmcount=0;
    if(request.getAttribute("INTMCOLLSIZE")!=null)
        intmcount =(Integer)request.getAttribute("INTMCOLLSIZE");
    int propOrderId = home.getCountList("ssid_orders");
    int propCirId = home.getCountList("ssid_circulars");
    int propMufunDraId = home.getCountList("ssid_MufunDra");
    int propGuidelineId = home.getCountList("ssid_guideline");
    int propGeneralOrderId = home.getCountList("ssid_general_order");
    int propMasterCircularId = home.getCountList("ssid_master_circulars");
    
System.out.println("website url: "+websitePath);
%>
    <head>
        <meta charset="utf-8"/>
        <%@page pageEncoding="UTF-8" %>
        <title>सेबी | <%=subSectName%></title>
        <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
        <meta name="lang" content="hi" />
        <meta name="title" content = "सेबी | <%=subSectName%>" />
        <meta name="description" content = "भारतीय प्रतिभूति और विनिमय बोर्ड (सेबी) की उद्देशिका में सेबी के मूल कार्यों का उल्लेख इस प्रकार है - प्रतिभूतियों (सिक्यूरिटीज़) में निवेश करने वाले निवेशकों के हितों का संरक्षण करना, प्रतिभूति बाजार (सिक्यूरिटीज़ मार्केट) के विकास का उन्नयन करना तथा उसे विनियमित करना और उससे संबंधित या उसके आनुषंगिक विषयों का प्रावधान करना ।" />
        <meta name="keywords" content = "भारतीय प्रतिभूति और विनिमय बोर्ड, सेबी " />
        <link rel="shortcut icon" href="<%=websitePathcommon%>images/icons/sebi-icon.png" type="text/css" media="all">
        <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1"/>
        <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
        <link rel="stylesheet" href="<%=websitePathcommon%>fonts/fonts.css" type="text/css">
        <link rel="stylesheet" href="<%=websitePathcommon%>css/date_picker2.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePathcommon%>css/reset.css" type="text/css" media="all">
        <link rel="stylesheet" href="<%=websitePathcommon%>css/style.css" type="text/css" media="all">
        <link rel="stylesheet" href="<%=websitePathcommon%>css/modal.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePath%>css/webslidemenu.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePathcommon%>css/responsive.css" type="text/css" media="all">        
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
    <body id="mainContainer" onload="javascript:setMenuClass();">
    <html:form action="/home/HomeAction.do" onsubmit="return false;" styleClass="form-horizontal">
        <html:hidden property="sid"></html:hidden>
        <input type="hidden" name="ssidhidden" value="<%=subsectionId%>" />
        <input type="hidden" name="smidhidden" value="<%=subsectionMenuId%>" />
        <input type="hidden" name="sectName" value="<%=sectName%>">
        <%@include file ="../header.jsp"%>
        <!--header-->
        <div class="wrapper clearfix" id="main-content" role="main">
            <nav class="cfc-main-header breadcrum" aria-label="Breadcrumb">
                <ol class="cfc-breadcrumb" id="brdcrm">
                    <li><a href="<%=websitePath%>index.html" title=" मुख पृष्ठ पर जाने के लिए यहां क्लिक करे "> मुख पृष्ठ </a> </li>
                    <li>&raquo;</li>
                    <li><a href="<%=websitePath+home.replaceURL(sectNameEng)%>.html"><%=sectName%></a></li>
                    <li>&raquo;</li>
                    <%if(subSectMenuName != null && !subSectMenuName.equals("")) { %>
                        <li><a href="<%=websitePath+home.replaceURL(sectNameEng)+"/"+home.replaceURL(subSectNameEng)%>.html"><%=subSectName%></a></li>
                        <li>&raquo;</li>
                        <li class="active_page"><%=subSectMenuName%></li>
                    <% } else {  %>
                        <li class="active_page"><%=subSectName%></li>
                    <% }  %>
                </ol>
            </nav>
            <div class="main_full">
                <div id="member-wrapper" class="clearfix">
                    <section id="inside-menu" class="department-news news-detail">
                        <div class="">
                            <div class="aside stickem">
                                <nav id="nav-main" aria-label="अनुभाग मेनू">
                                    <header class="mob_hide" role="none">
                                        <h3><%=sectName%></h3>
                                        <span id="triangle">&nbsp;</span><span id="arrow">&nbsp;</span>
                                    </header>
                                    <header class="hide_filter" role="none">
                                        <input type="hidden" id="expcoll" value="1">
                                        <a role="button" tabindex="0" aria-expanded="false" aria-controls="1" onclick="expand_collapse();">
                                            <span class="font-green panel-title filter_text"><%=sectName%></span>
                                            <span id="1_arrows" class="filter_arrow" aria-hidden="true">▼</span>
                                        </a>
                                    </header>
                                    <div id="1" class="scroll-div clearfix cssmenu">
                                        <aside class="sidebar" role="none">
                                            <nav class="sidebar-nav" role="none">
                                                <ul class="metismenu" id="auto-collapse-menu-demo">
                                                    <script type='text/javascript' src="<%=websitePath%>js/<%=sectionId%>.js"></script>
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
                            <%=sectName%>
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
                                <div id="2" class="main_full search_main">
                                    <label class="lable_value" for="search">Search</label>
                                    <div class="search_area report_area">
                                        <html:text property ="search" styleId="search" styleClass="search_keyword" onkeypress='javascript: searchFormNewsList_OnEnter(event);' maxlength="200"/>
                                        <script type="text/javascript">
                                             document.getElementById('search').setAttribute('placeholder', 'शीर्षक, शब्द, एंटिटी का नाम डालकर खोजें');
                                        </script>
                                    </div>
                            <c:choose>
                                <c:when test="${homeForm.ssid == 24 || homeForm.ssid == 32}">
                                    <div class="datreport-date">
                                        <span class="fr_date report_fr" style="width: 5%;float: left;"><label for="fromYear">From :</label></span>
                                        <div class="">
                                            <html:select property="fromYear" styleId='fromYear' styleClass="f_control report_f_control" style="width: 15%;float: left;">
                                                <html:option value="">Select Year</html:option>
                                                <html:optionsCollection filter="true" property="yearColl" label="ddlValue" value="ddlId">
                                                </html:optionsCollection>
                                            </html:select>
                                        </div>
                                        <span class="to_date" style="width: 2%;float: left;"><label for="toYear">To</label></span>
                                        <div class="report-date">
                                            <html:select property="toYear" styleId="toYear" styleClass="f_control report_f" style="width: 15%;float: left;margin-right: 8px;">
                                                <html:option value="">Select Year</html:option>
                                                <html:optionsCollection filter="true" property="yearColl" label="ddlValue" value="ddlId">
                                                </html:optionsCollection>
                                            </html:select>
                                        </div>
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <div class="date_picker_area">
                                        <span class="fr_date"><label for="fromDate"> तारीख :</label></span>
                                        <div class="input-group date from_date">
                                            <html:text property="fromDate" styleId="fromDate" maxlength="10" style ="width:100% !important;" styleClass="form-control input_date input-group-addon"/>
                                            <script type="text/javascript">
                                                 document.getElementById('fromDate').setAttribute('placeholder', 'DD-MM-YYYY'); document.getElementById('fromDate').setAttribute('aria-label', 'तारीख से (DD-MM-YYYY)');
                                            </script>
                                        </div>
                                        <span class="to_date"><label for="toDate"> - </label></span>
                                        <div class="input-group date from_date">
                                            <html:text property="toDate" styleId="toDate" maxlength="10" style ="width:100% !important;" styleClass="form-control input_date input-group-addon"/>
                                            <script type="text/javascript">
                                                 document.getElementById('toDate').setAttribute('placeholder', 'DD-MM-YYYY'); document.getElementById('toDate').setAttribute('aria-label', 'तारीख तक (DD-MM-YYYY)');
                                            </script>
                                        </div>
                                    </div>
                                </c:otherwise>
                            </c:choose>
                                    <% if(deptcount > 1) { %>
                                    <label class="lable_value" for="deptId">Department</label>
                                    <div class="select_sub_section report_sub_section" id="dept_div">
                                        <html:select property="deptId" title="विभाग" styleId="deptId" styleClass="f_control">
                                            <html:optionsCollection filter="false" property="deptColl" label="ddlValue" value="ddlId">
                                            </html:optionsCollection>
                                        </html:select>
                                    </div>
                                    <% } %>
                                    <label class="lable_value" for="ssid">Sub Section</label>
                                    <div class="select_sub_section report_sub_section" id="ss_div">
                                        <html:select property="ssid" title="उप अनुभाग" styleId="ssid" styleClass="f_control" onchange="javascript: fillSubSectionMenu();">
                                            <html:optionsCollection filter="true" property="subSectionColl" label="ddlValue" value="ddlId">
                                            </html:optionsCollection>
                                        </html:select>
                                    </div>
                                    <div id="sm_div">
                                    <% if(subseccount > 1) { %>
                                    <label class="lable_value" for="smid">Sub Sub Section</label>
                                        <div class="select_s_s_list report_sub_section" id='sm_div1'>
                                            <html:select property="smid" title="उप-उप अनुभाग" styleId="smid" styleClass="f_control">
                                                <html:optionsCollection filter="true" property="commomColl" label="ddlValue" value="ddlId">
                                                </html:optionsCollection>
                                            </html:select>
                                        </div>
                                    <% } %>
                                    <% if(intmcount > 1) { %>
                                        <c:choose>
                                            <c:when test="${homeForm.ssid == 7 || homeForm.ssid == 9}">
                                                <label class="lable_value" for="intmid">Intermediary</label>
                                                <div class="select_s_s_list report_sub_section" id='sm_div2'>
                                                    <html:select property="intmid" title="मध्यवर्ती" styleId="intmid" styleClass="f_control">
                                                        <html:optionsCollection filter="true" property="intmColl" label="ddlValue" value="ddlId">
                                                        </html:optionsCollection>
                                                    </html:select>
                                                </div>
                                            </c:when>
                                        </c:choose>
                                    <% } %>
                                    </div>
                                    <div style="float:left;">
                                        <div class="go_area report-area"><a href="javascript: searchFormNewsList('s','-1');" class="go-search"> देखें </a></div>
                                        <div class="go_area"><a href="javascript: resetFormNewsList();" class="go-search">फिर से डालें</a></div>
                                        <c:choose>
                                            <c:when test="${homeForm.ssid == 3 || homeForm.ssid == 6 || homeForm.ssid == 7 || homeForm.ssid == 9}">
                                                <div class="go_area go-area"><a href="javascript: searchValueAdvance();" class="go-search go_search">विस्तृत खोज</a></div>
                                            </c:when>
                                        </c:choose>
                                    </div>
                                </div>
                                <div class="main_full top_space">
                                    <div id="ajax_cat">
                                        <c:choose>
                                            <c:when test="${homeForm.smid == 1}">
                                                <div class="main_full">
                                                    <div class="alert-success">
                                                        <strong>दावात्याग:</strong>&nbsp;
                                                        प्रतिभूति अपीलीय न्यायाधिकरण (सैट) द्वारा 6 जुलाई, 2015 के बाद पारित किए गए आदेशों को देखने के लिए कृपया&nbsp;<a href="http://sat.gov.in/scripts/search.asp" style="color:blue" aria-label="सैट द्वारा 6 जुलाई, 2015 के बाद पारित आदेश sat.gov.in पर देखें">यहाँ क्लिक करें &nbsp;<em class="fa fa-external-link"></em></a>
                                                    </div>
                                                </div>
                                            </c:when> 
                                            <c:when test="${homeForm.smid == 6}">
                                                <div class='pay_now alert-success' style='font-size: 12px;'>1 जून, 2019 से पारित किए जाने वाले आदेशों में लगाई गई न्यायनिर्णयन शास्तियों (अड्जूडिकेशन पेनल्टीज़) के ऑनलाइन भुगतान के लिए यहाँ क्लिक करें   
                                                    <a href='https://siportal.sebi.gov.in/intermediary/AOPaymentGateway.html' target='_blank'>भुगतान करें</a>
                                                </div>
                                            </c:when>  
                                            <c:when test="${homeForm.smid == 3}">
                                                <div class='pay_now alert-success' style='font-size: 12px;'>निपटारे की स्कीम (सेटलमेंट स्कीम), 2020 के संबंध में ऑनलाइन भुगतान हेतु यहाँ क्लिक करें    
                                                    <a href='https://siportal.sebi.gov.in/intermediary/AOPaymentGateway.html' target='_blank'>भुगतान करें</a>
                                                </div>
                                            </c:when>
                                            <c:when test="${homeForm.smid == 2}">
                                                <div class='pay_now alert-success' style='font-size: 12px;'>भारतीय प्रतिभूति और विनिमय बोर्ड अधिनियम, 1992 (सेबी एक्ट, 1992) की धारा 11ख (2) [11बी (2)] के तहत 1 सितम्बर, 2020 को या उसके बाद पारित किए गए आदेशों के माध्यम से लगाई गई शास्तियों (पेनल्टी) के ऑनलाइन भुगतान के लिए यहाँ क्लिक करें    
                                                    <a href='https://siportal.sebi.gov.in/intermediary/AOPaymentGateway.html' target='_blank'>भुगतान करें</a>
                                                </div>
                                            </c:when> 
                                            <c:when test="${homeForm.smid == 0 && homeForm.ssid == 50 && homeForm.sid == 2}">
                                                <div class='pay_now alert-success' style='font-size: 12px;'>21 फ़रवरी 2019 के पश्चात् जारी किए गए वसूली प्रमाणपत्रों की देय राशि के ऑनलाइन भुगतान हेतु यहाँ  
                                                    <a href='https://siportal.sebi.gov.in/intermediary/AOPaymentGateway.html?CSRFToken=siPortal&&categoryType=Recovery' target='_blank'>क्लिक करें</a>
                                                </div>
                                            </c:when>
                                            <c:when test="${homeForm.smid == 133 && homeForm.ssid == 9 && homeForm.sid == 2}">
                                                <div class='pay_now alert-success' style='font-size: 12px;'>For Online Payment of Penalties w.r.t orders passed by ED / CGM (Quasi-Judicial Authorities), Click on
                                                    <a href='https://siportal.sebi.gov.in/intermediary/AOPaymentGateway.html' target='_blank'>भुगतान करें</a>
                                                </div>
                                            </c:when>
                                            <c:when test="${homeForm.smid == 0 && homeForm.ssid == 7}">
                                                <div class="navcentre">
                                                    <ul>
                                                        <li><a class="active" tabindex="174"><i class="fa fa-sitemap"></i> सक्रिय </a></li>
                                                        <li><a href="javascript: showCircularArchive();" tabindex="175"><i class="fa  fa-table"></i>पुरालेख</a></li>
                                                    </ul>
                                                </div>
                                            </c:when>
                                            <c:when test="${homeForm.smid == 37 && homeForm.ssid == 39}">
                                                <div class="navcentre">
                                                    <ul>
                                                        <li><a class="active" tabindex="174"><i class="fa fa-sitemap"></i> सक्रिय </a></li>
                                                        <li><a href="javascript: showMufunDraArchive();" tabindex="175"><i class="fa  fa-table"></i>पुरालेख</a></li>
                                                    </ul>
                                                </div>
                                            </c:when>
                                            <c:when test="${homeForm.smid == 0 && homeForm.ssid == 4}">
                                                <div class="navcentre">
                                                    <ul>
                                                        <li><a class="active" tabindex="196"><i class="fa fa-sitemap"></i> सक्रिय </a></li>
                                                        <li><a href="javascript: showGeneralOrderArchive();" tabindex="197"><i class="fa  fa-table"></i> पुरालेख</a></li>
                                                    </ul>
                                                </div>
                                            </c:when>
                                            <c:when test="${homeForm.smid == 0 && homeForm.ssid == 5}">
                                                <div class="navcentre">
                                                    <ul>
                                                        <li><a class="active" tabindex="196"><i class="fa fa-sitemap"></i> सक्रिय </a></li>
                                                        <li><a href="javascript: showGuidelineArchive();" tabindex="197"><i class="fa  fa-table"></i> पुरालेख</a></li>
                                                    </ul>
                                                </div>
                                            </c:when>
                                            <c:when test="${homeForm.smid == 0 && homeForm.ssid == 6}">
                                                <div class="navcentre">
                                                    <ul>
                                                        <li><a class="active" tabindex="196"><i class="fa fa-sitemap"></i> सक्रिय </a></li>
                                                        <li><a href="javascript: showMastercirCularArchive();" tabindex="197"><i class="fa  fa-table"></i> पुरालेख</a></li>
                                                    </ul>
                                                </div>
                                            </c:when>
                                            <c:when test="${homeForm.smid == 0 && homeForm.ssid == 11}">
                                                <div class="navcentre">
                                                    <ul>
                                                        <li><a class="active" tabindex="174"><i class="fa fa-sitemap"></i> सक्रिय </a></li>
                                                        <li><a href="javascript: showTradingArchive();" tabindex="175"><i class="fa  fa-table"></i>पुरालेख</a></li>
                                                    </ul>
                                                </div>
                                            </c:when>
                                        </c:choose>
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
                                            next = "<li><a href=\"javascript: searchFormNewsList('n','-1')\" title='Next'><i class='fa'>";
                                            nextclose = "</i></a></li>";
                                        }
                                        else if (nextCount > 0 && entryCount >
                                            ((nextCount*recordsperpage) + recordsperpage))
                                        {
                                            next = "<li><a href=\"javascript: searchFormNewsList('n','-1')\" title='Next'><i class='fa'>";
                                            nextclose = "</i></a></li>";
                                            prev = "<li><a href=\"javascript: searchFormNewsList('p','-1')\" title='Prev'><i class='fa fa-angle-left'>";
                                            prevclose = "</i></a></li>";
                                        }
                                        else if (nextCount > 0 && entryCount <=
                                            ((nextCount*recordsperpage) + recordsperpage))
                                        {
                                            prev = "<li><a href=\"javascript: searchFormNewsList('p','-1')\" title='Prev'><i class='fa fa-angle-left'>";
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
                                <p><%= nextCount * recordsperpage + 1%> से <%= last > 0 ? last : nextCount * recordsperpage + recordsperpage%> (कुल <%=entryCount%> रिकॉर्ड)</p>
                            </div>
                            <div class="pagination_outer" role="navigation" aria-label="पृष्ठ संख्या">
                                <ul>
                                    <% if(noOfPages > 1 && CurrPageNo != 1) {  %>
                                    <li><a href="javascript: searchFormNewsList('n', '0');" title="First" aria-label="पहला पृष्ठ"><i class="fa fa-angle-double-left"></i></a></li>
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
                                                <li><a href="javascript: searchFormNewsList('n', '<%=ii%>');" aria-label="पृष्ठ <%= ii+1 %>"><%= ii+1 %></a></li>
                                    <%
                                            }
                                        }
                                    }
                                    %>
                                    <%=next%><%=nextclose%>
                                    <% if (noOfPages > 1 && CurrPageNo != noOfPages) { %>
                                    <li class=""><a href="javascript: searchFormNewsList('n','<%=(noOfPages  - 1)%>');" title="Last" aria-label="अंतिम पृष्ठ"><i class="fa fa-angle-double-right"></i></a></li>
                                    <% } %>
                                </ul>
                            </div>
                        </div>
                        <div class='main_full top_space'>
                            <div class='table-scrollable'>
                                <table class='table table-striped table-bordered table-hover bordered fix_table dataTable no-footer' id='sample_1' role='grid' aria-describedby='sample_1_info'>
                                    <thead>
                                        <tr role='row'>
                                            <th style='width:18%'>तारीख</th>
                                            <!--<th style='width:18%'>Name</th>-->
                                            <% if(subsectionId == 23) {%>
                                                <th>PR No.</th>
                                            <% } %>
                                            <th>शीर्षक</th>
                                            <% if(subsectionId == 24) { %>
                                            <th>हिन्दी</th>
                                            <th> अंग्रेजी </th>
                                            <% } %>
                                        </tr>
                                    </thead>
                                    <tbody>
<%
                        HomeInfo info = null;
                        String title, reportDate,urlHindi,prno,ext="";
                        int ch;
                        for (int i = 0; i < total; i++)
                        {
                            info = (HomeInfo) entryList.get(i);
                            if (info != null)
                            {
                                title = info.getTitle() != null ? info.getTitle() : "";
                                reportDate = (info.getEntryDate() != null ? info.getEntryDate() : "").intern();
                                urlHindi = (info.getUrlHindi() != null ? info.getUrlHindi() : "").intern();
                                prno = (info.getDdlValue() != null ? info.getDdlValue() : "").intern();
                                if(info.getFolderName() != null && !info.getFolderName().equals("") && info.getFolderName().lastIndexOf(".") != -1)
                                    ext = info.getFolderName().substring(info.getFolderName().lastIndexOf("."));
                                if(ext.equals(".rar") || ext.equals(".zip"))
                                    ext = "download";
                                else
                                    ext="";
%>
                                <tr role='row' class='odd'>
                                    <td><%= home.changeMonthShort(reportDate) %></td>
                                    <% if(subsectionId == 23) {%>
                                    <td><%= prno %></td>
                                    <% } %>
                                    <% if(info.getSubsectionId() != 24) { %><td><a href="<%= websitePathcommon+info.getFolderName() %>" <%=ext%> target="_blank" title="<%= title %>" class="points"> <%= title %></a></td> <% } else { %>
                                    <td><%= title %></td>
                                    <td><% if(!urlHindi.equals("")) { %><a href="<%= websitePathcommon+urlHindi %>" target="_blank" title="<%= title %>" class="points">हिन्दी</a><% } else { %>-<% } %></td>
                                    <td><a href="<%= websitePathcommon+info.getFolderName() %>" <%=ext%> target="_blank" title="<%= title %>" class="points">अंग्रेजी</a></td>
                                    <%  } %>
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
                        <!--</div>-->
						<div class="pagination">
                            <div class="pagination_inner">
                                <p><%= nextCount * recordsperpage + 1%> से <%= last > 0 ? last : nextCount * recordsperpage + recordsperpage%> (कुल <%=entryCount%> रिकॉर्ड) </p>
                            </div>
                            <div class="pagination_outer" role="navigation" aria-label="पृष्ठ संख्या">
                                <ul>
                                    <% if (noOfPages > 1 && CurrPageNo != 1) {%>
                                    <li><a href="javascript: searchFormNewsList('n', '0');" title="First" aria-label="पहला पृष्ठ"><i class="fa fa-angle-double-left"></i></a></li>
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
                                    <li><a href="javascript: searchFormNewsList('n', '<%=ii%>');" aria-label="पृष्ठ <%= ii + 1%>"><%= ii + 1%></a></li>
                                    <%
                                                }
                                            }
                                        }
                                    %>
                                    <%=next%><%=nextclose%>
                                    <% if (noOfPages > 1 && CurrPageNo != noOfPages) {%>
                                    <li class=""><a href="javascript: searchFormNewsList('n','<%=(noOfPages - 1)%>');" title="Last" aria-label="अंतिम पृष्ठ"><i class="fa fa-angle-double-right"></i></a></li>
                                    <% }%>
                                </ul>
                            </div>
                        </div>
<%
                                    } else {
%>
                        <div class="pagination">
                            <div class="pagination_inner">
                                <p><%= home.getMainPath("record_not_found_hindi")%></p>
                            </div>
                        </div>
<%
                                    }
%>
                            <c:choose>
                                <c:when test="${homeForm.smid == 2}">
                                    <div class="main_full" style="margin-bottom:10px;">
                                        <div class="alert-success">
                                            <strong>11 B Order Summary</strong> <a href="javascript:void(0)" onclick="document.getElementById('light').style.display='block';document.getElementById('fade').style.display='block'">Click here</a>
                                            <div id="light" class="white_content">
                                                <div class='contholder'>
                                                    <h4>11 B Order Summary</h4>
                                                    <a class="dclose" href="javascript:void(0)" onclick="document.getElementById('light').style.display='none';document.getElementById('fade').style.display='none'" title="close"><span aria-hidden="true">×</span></a>
                                                </div>
                                                <div class="table-scrollable table-scrollable-borderless" style='overflow:auto;overflow-y:scroll;width: 275px;height:125px;margin-top: 19px;'>
                                                    <table class="table table-striped table-hover ordersum">
                                                        <thead>
                                                            <tr style="line-height: 26px;">
                                                                <th>Year</th>
                                                                <th>Download File</th>
                                                            </tr>
                                                        </thead>
                                                        <tbody>
                                                            <tr style="line-height: 26px;">
                                                                <td>2022 </td>
                                                                <td class="dwnld-icon"><a href="https://www.sebi.gov.in/enforcement/orders/11B%20Order%20Summar%2001.01.2022%20to%2031.08.2022.xlsx" title="Download" style="cursor:pointer;"><i class="fa fa-download" aria-hidden="true"></i></a></td>
                                                            </tr>
<!--                                                            <tr style="line-height: 26px;">
                                                                <td>2022 </td>
                                                                <td class="dwnld-icon"><a href="https://www.sebi.gov.in/enforcement/orders/Order-11B-2022.xlsx" title="Download" style="cursor:pointer;"><i class="fa fa-download" aria-hidden="true"></i></a></td>
                                                            </tr>-->
                                                            <tr style="line-height: 26px;">
                                                                <td>2021 </td>
                                                                <td class="dwnld-icon"><a href="https://www.sebi.gov.in/enforcement/orders/Order-11B-2021.xlsx" title="Download" style="cursor:pointer;"><i class="fa fa-download" aria-hidden="true"></i></a></td>
                                                            </tr>
                                                            <tr style="line-height: 26px;">
                                                                <td>2020 </td>
                                                                <td class="dwnld-icon"><a href="https://www.sebi.gov.in/enforcement/orders/Order-11B-2020_new.xlsx" title="Download" style="cursor:pointer;"><i class="fa fa-download" aria-hidden="true"></i></a></td>
                                                            </tr>
                                                            <tr style="line-height: 26px;">
                                                                <td>2019 </td>
                                                                <td class="dwnld-icon"><a href="https://www.sebi.gov.in/enforcement/orders/Order-11B-2019_new.xlsx" title="Download" style="cursor:pointer;"><i class="fa fa-download" aria-hidden="true"></i></a></td>
                                                            </tr>
                                                            <tr style="line-height: 26px;">
                                                                <td>2018 </td>
                                                                <td class="dwnld-icon"><a href="https://www.sebi.gov.in/enforcement/orders/Order-11B-2018_new.xlsx" title="Download" style="cursor:pointer;"><i class="fa fa-download" aria-hidden="true"></i></a></td>
                                                            </tr>
                                                            <tr style="line-height: 26px;">
                                                                <td>2017 </td>
                                                                <td class="dwnld-icon"><a href="https://www.sebi.gov.in/enforcement/orders/Order-11B-2017.xlsx" title="Download" style="cursor:pointer;"><i class="fa fa-download" aria-hidden="true"></i></a></td>
                                                            </tr>
                                                            <tr style="line-height: 26px;">
                                                                <td>2016 </td>
                                                                <td class="dwnld-icon"><a href="https://www.sebi.gov.in/enforcement/orders/Order-11B-2016.xlsx" title="Download" style="cursor:pointer;"><i class="fa fa-download" aria-hidden="true"></i></a></td>
                                                            </tr>
                                                            <tr style="line-height: 26px;">
                                                                <td>2015 </td>
                                                                <td class="dwnld-icon"><a href="https://www.sebi.gov.in/enforcement/orders/Order-11B-2015.xlsx" title="Download" style="cursor:pointer;"><i class="fa fa-download" aria-hidden="true"></i></a></td>
                                                            </tr>
                                                            <tr style="line-height: 26px;">
                                                                <td>2014 </td>
                                                                <td class="dwnld-icon"><a href="https://www.sebi.gov.in/enforcement/orders/Order-11B-2014.xlsx" title="Download" style="cursor:pointer;"><i class="fa fa-download" aria-hidden="true"></i></a></td>
                                                            </tr>
                                                        </tbody>
                                                    </table>
                                                </div>
                                            </div>
                                            <div id="fade"></div>
                                        </div>
                                         <div style="margin-top: 10px;">
                                            <b>Disclaimer:</b> Data is provided for convenience. In case of any discrepancy, kindly refer to the original order on website.<br/>
                                            "Some of the orders may have been appealed in SAT/SC and directions may be stayed or set aside. Information regarding filing of appeal / status of appeal is not incorporated in the data."
                                        </div>
                                    </div>
                                </c:when>
                            </c:choose>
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
        <script type="text/javascript" src="<%=websitePathcommon%>js/emailtofriend.js"></script>
        <%@include file ="../logindiv.jsp"%>
        <script type="text/javascript" src="<%=websitePathcommon%>js/jquery.min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/b_min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/webslidemenu1.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/jquery-1.7.1.min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/sticky.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/custom.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/right-sidemenu.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/jquery.flexslider.js"></script>
	<script type='text/javascript' src="<%=websitePathcommon%>js/common.js"></script>
        <script type='text/javascript' src="<%=websitePath%>js/commonsite.js"></script>
        <script type='text/javascript' src="<%=websitePath%>js/entry.js"></script>
        <script type='text/javascript' src="<%=websitePathcommon%>js/date_picker1.js"></script>
        <script type='text/javascript' src="<%=websitePathcommon%>js/date_picker2.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/front-end.js"></script>

        <script type="text/javascript" src="<%=websitePathcommon%>js/jflickrfeed.min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/cufon-yui.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/jquery.carouFredSel-5.6.1.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/kendo.web.min.js"></script>        
        <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/filter/js/theme.js"></script>
         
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
            addLoadEvent(setmenu('<%=sectionId+1%>'));
            addLoadEvent(setSideMenuListing());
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