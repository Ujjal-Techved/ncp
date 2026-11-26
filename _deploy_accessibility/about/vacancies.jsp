<%@page language="java" %>
<%@page import="java.util.ArrayList"%>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"%>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"%>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt"%>
<%@page import="com.web.sebiweb.about.AboutInfo" %>
<jsp:useBean id="vacancies" class="com.web.sebiweb.about.About" scope="page"/>
<jsp:useBean id="geturl" class="com.web.sebiweb.about.About" scope="page"/>
<!DOCTYPE html>
<html lang="en">
    <%
    try
    {
        ArrayList list = vacancies.getVacancies();
        ArrayList yearlist = vacancies.getYears();
        
        String dateindex = "";
    //    String websitePath = vacancies.getMainPath("website_path");
        String websitePath = geturl.getMainPath("website_path");
        if(list.size() > 0)
        {
            AboutInfo info = (AboutInfo) list.get(0);
            if(info != null)
            {
                dateindex = info.getReportdate() != null ? info.getReportdate() : "";
            }
        }
        if(yearlist.size() > 0)
        {
            AboutInfo year_info = (AboutInfo) yearlist.get(0);
        }
    %>
    <head>
        <%@page pageEncoding="UTF-8" %>
        <%@page contentType="text/html"%>
        <title>SEBI | Vacancies</title>
        <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
        <meta name="lang" content="en" />
        <meta name="title" content = "SEBI | VACANCIES" />
        <meta name="description" content = "Securities and Exchange Board of India is made for protect the interests of investors in securities and to promote the development of, and to regulate the securities market and for matters connected therewith or incidental thereto" />
        <meta name="keywords" content = "Securities and Exchange Board of India, SEBI" />
        <link rel="shortcut icon" href="<%=websitePath%>images/icons/sebi-icon.png" type="text/css" media="all">
        <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">

        <link rel="stylesheet" href="<%=websitePath%>fonts/fonts.css" type="text/css" />
        <link rel="stylesheet" href="<%=websitePath%>css/reset.css" type="text/css" media="all">
        <link rel="stylesheet" href="<%=websitePath%>css/style.css" type="text/css" media="all">
        <link rel="stylesheet" href="<%=websitePath%>css/modal.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePath%>css/webslidemenu.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePath%>css/prettyPhoto.css" type="text/css" media="screen" />
        <link rel="stylesheet" href="<%=websitePath%>css/flexslider.css" type="text/css" media="screen" />
        <link rel="stylesheet" href="<%=websitePath%>css/responsive.css" type="text/css" media="all">

        <script type="text/javascript" src="<%=websitePath%>js/jquery.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/b_min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/webslidemenu1.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/jquery-1.7.1.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/right-sidemenu.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/jquery.flexslider.js"></script>

        <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/jquery.carouFredSel-5.6.1.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/jquery.prettyPhoto.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/jflickrfeed.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/cufon-yui.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/custom.js"></script>

        <script type="text/javascript" src="<%=websitePath%>js/active_menu.js"></script>
        <script type='text/javascript' src="<%=websitePath%>js/date_picker1.js"></script>
        <script type='text/javascript' src="<%=websitePath%>js/date_picker2.js"></script>
        <script type='text/javascript' src="<%=websitePath%>js/front-end.js"></script> 
        <style type="text/css">
            .sub_active_class{
                background-color: #4a7497 !important;
                color: #fff !important;
            }
        </style>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
    <body id="mainContainer">
        <html:form action="/home/HomeAction.do" onsubmit="return false;" styleClass="form-horizontal">
            <header id="header">
                <script type="text/javascript" src="<%=websitePath%>js/header.js"></script>
            </header>
            <div class="full_width_menu">
                <div id="header-bottom" class="wrapper clearfix" >
                    <div class="wsmenucontainer clearfix">
                        <div class="overlapblackbg"></div>
                        <div class="wsmobileheader clearfix">
                            <a id="wsnavtoggle" class="animated-arrow"><span></span></a>
                        </div>
                        <div class="header">
                            <nav class="wsmenu clearfix">
                                <script type="text/javascript" src="<%=websitePath%>js/menu.js"></script>
                            </nav>
                        </div>
                    </div>
                </div>
            </div>
            <div class="header-marquee">
                <div id="marquee-horizontal"></div>
            </div>
            <div class="wrapper clearfix" id="main-content" role="main">
                <nav class="cfc-main-header" aria-label="Breadcrumb">
                    <ol class="cfc-breadcrumb">
                        <li><a href="<%=websitePath%>index.html">Home</a> </li>
                        <li role="none"><span aria-hidden="true">&raquo;</span></li>
                        <li><a href="<%=websitePath%>about-sebi.html">About SEBI</a> </li>
                        <li role="none"><span aria-hidden="true">&raquo;</span></li>
                        <li><a href="<%=websitePath%>alldepartment.html">Functions Of Departments / Divisions</a></li>
                        <li role="none"><span aria-hidden="true">&raquo;</span></li>
                        <li><a href="<%=websitePath%>department/human-resources-department-37/overview.html">Human Resources Department (HRD)</a></li>
                        <li role="none"><span aria-hidden="true">&raquo;</span></li>
                        <li><a href="#">Careers</a></li>
                        <li role="none"><span aria-hidden="true">&raquo;</span></li>
                        <li class="active_page">Vacancies</li>
                    </ol>
                </nav>
                <div class="main_full">
                    <div id="member-wrapper" class="clearfix">
                        <section id="inside-menu" class="department-news news-detail">							
                            <div>
                                <div class="aside stickem">
                                    <nav id="nav-main" aria-label="Careers">
                                        <header class="mob_hide" role="none">
                                            <h2>Careers</h2>
                                            <span id="triangle">&nbsp;</span>
                                            <span id="arrow">&nbsp;</span> 
                                        </header>

                                        <header class="hide_filter" role="none">
                                            <input type="hidden" id="expcoll" value="1"/>
                                            <a role="button" tabindex="0" aria-expanded="false" aria-controls="1" onclick="expand_collapse();">
                                                <span class="font-green panel-title filter_text">Vacancies</span>
                                                <span id="1_arrows" class="filter_arrow" aria-hidden="true">&#9660;</span>
                                            </a>
                                        </header>


                                        <div class="clearfix cssmenu" id="1">
                                            <aside class="sidebar" role="none">
                                                <nav class="sidebar-nav" role="none">
                                                    <ul class="metismenu" id="auto-collapse-menu-demo">
                                                        <li><a href="<%=websitePath%>department/human-resources-department-37/overview.html" ><span> Overview</span></a></li>
                                                        <li><a href="<%=websitePath%>department/human-resources-department-37/committee.html" ><span> Committees</span></a></li>
                                                        <li><a href="<%=websitePath%>department/human-resources-department-37/contact.html" ><span> Contact</span></a></li>
                                                        <li class="active_text active">
                                                            <a href="#" ><span><span style="color: white; display: inline; font-size: inherit;">Careers</span></span>
                                                                <span class="fa arrow" aria-hidden="true"></span>
                                                            </a>
                                                            <ul>
                                                                <li><a href="<%=websitePath%>department/human-resources-department-37/why-join-sebi.html" >Why Join SEBI</a></li>
                                                                <li><a href="<%=websitePath%>department/human-resources-department-37/who-should-join-sebi.html" >Who Should Join SEBI</a></li>
                                                                <li><a href="<%=websitePath%>department/human-resources-department-37/opportunity.html" >Opportunities At SEBI</a></li>
                                                                <li>
                                                                    <a href="#"  class="sub_active" aria-current="page"><span class="sidebar-nav-item"><strong>Vacancies</strong></span></a>                   
                                                                </li>
                                                                <li><a href="AboutAction.do?doResults=yes" >Results</a></li>
                                                                <li><a href="AboutAction.do?doInternships=yes" >Young Professional Program / Internship</a></li>
                                                                <li>
                                                                    <a href="AboutAction.do?doMiscellaneous=yes" ><span class="sidebar-nav-item">Miscellaneous</span></a>
                                                                </li>
                                                                <li>
                                                                    <a href="<%=websitePath%>department/human-resources-department-37/recreational-activities-for-the-staff.html" >
                                                                        Recreational Activities For The Staff
                                                                    </a>
                                                                </li>
                                                                <li><a href="<%=websitePath%>department/human-resources-department-37/employee-profile-in-sebi.html" >Employee Profile In SEBI </a></li>
                                                            </ul>
                                                        </li>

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
                            <div class="main_full clearfix">

                                <section class="main_section">
                                    <h1 style="">Vacancies 
                                    </h1>
                                    <div class="social-share-btn">
                                        <script type="text/javascript" src="<%=websitePath%>js/sharenew.js"></script>
                                    </div>
                                    <section class="main_section mirsd-section">
                                        <h2 class="title_name"> <a href="javascript:expand_collapse_search('2');" class="arrows font-green accordion_up user_module search-btn" role="button" aria-expanded="true" aria-controls="2"> <span class="font-green panel-title">Search</span> <span id="2_search" aria-hidden="true">▼</span> </a> </h2>
                                        <div class="main_full search_main" id="2">
                                            <label class="lable_value" for="search">Search By Title</label>
                                            <div class="hrd-search">
                                                <input type="hidden" name="langType" id="langType" value="1" />
                                                <input type="text" onkeypress="javascript: getCareerList_OnEnter(event);" style="width:100%;" placeholder="Search By Title" name="search" id="search" class="search_keyword" />
                                            </div>
                                            <div class="hrd-area department_area">
                                                <select title="Select Year" name="year" id="year" class="form-control">
                                                    <option value="">All Years&nbsp;</option>
                                                    <%
                                                        int sizee = yearlist.size();
                                                        if(sizee > 0)
                                                        {
                                                            for(int i = 0; i < sizee; i++)
                                                            {
                                                                AboutInfo infoo = (AboutInfo) yearlist.get(i);
                                                                if(infoo != null)
                                                                {
                                                                    if(i == 0){ %>
                                                                       <option value="<%= infoo.getYear_str() %>" selected><%= infoo.getYear_str() %></option>
                                                                  <%}
                                                                    else{ %>
                                                                       <option value="<%= infoo.getYear_str() %>"><%= infoo.getYear_str() %></option>
                                                                  <%}
                                                                    infoo = null;
                                                                }
                                                            }
                                                            yearlist.clear();
                                                        }
                                                    %>
                                                </select>
                                            </div>
                                            <div class="go_area go-area"><a href="javascript: getCareerList('s','1');" class="go-search go_search">GO</a></div>
                                            <div class="go_area go-area"><a href="javascript: resetFormDeptArticle();" class="go-search go_search">Reset</a></div>
                                        </div>
                                    </section>

                                    <section class="main_section mirsd-section" style="background-color: white;">
                                        <div class="table-scrollable" style="width:100%;" id="ajax_cat">
                                            <table class="table table-striped table-bordered table-hover bordered fix_table" style="width:100%;">
                                                <thead>
                                                    <tr>
                                                        <th class="date" style="width: 12%;">Date</th>
                                                        <th class="title" style="width: 88%;">Title</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <%
                                                        int size = list.size();
                                                        String link;
                                                        if(size > 0)
                                                        {
                                                            for(int i = 0; i < size; i++)
                                                            {
                                                                AboutInfo info = (AboutInfo) list.get(i);
                                                                if(info != null)
                                                                {
                                                    %>
                                                    <tr>
                                                        <td width="11%"><%= info.getReportdate() != null && !info.getReportdate().equals("") ? info.getReportdate() : "-" %></td>
                                                        <td width="89%"><a href="/sebiweb/other/careerdetail.jsp?careerId=<%= info.getCareerid() %>" target="_blank"><%= info.getTitleEng() != null && !info.getTitleEng().equals("") ? info.getTitleEng() : "-" %></a></td>
                                                    </tr>
                                                    <%
                                                                    info = null;
                                                                 }
                                                            }
                                                            list.clear();
                                                        }
                                                    %>
                                                </tbody>
                                            </table>
                                        </div>
                                    </section>

                                </section>
                        </section>
                    </div>
                    </section>
                </div>
            </section>



        </div>
    </div>
    <div id='footer-aside'>
        <script type="text/javascript" src="<%=websitePath%>js/footer.js"></script>
    </div>
    <script type="text/javascript" src="<%=websitePath%>js/logindiv.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/emailtofriend.js" ></script>
    <script type="text/javascript" src="<%=websitePath%>js/commonsite.js"></script>  
    <script type="text/javascript" src="<%=websitePath%>js/department.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js" defer onload=""></script> 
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
                                addLoadEvent(setmenu('1'));
                                addLoadEvent(chcklogin());
                                addLoadEvent(getmarquee());
                                addLoadEvent(getCareerList('s', '1'));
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
%>
</html>