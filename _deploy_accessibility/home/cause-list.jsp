<%@page contentType="text/html"%>
<%@page pageEncoding="UTF-8" %>
<%@page language="java" %>
<%@page import="java.util.ArrayList"%>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"%>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"%>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt"%>
<%@page import="com.web.sebiweb.home.CauseInfo" %>
<%!
    /* ===== NCIIPC DAST-001 (CWE-79) output-encoding helpers ===== */
    private static final java.util.regex.Pattern XSS_ENTITY =
        java.util.regex.Pattern.compile("&(#[0-9]{1,7}|#[xX][0-9a-fA-F]{1,6}|[a-zA-Z][a-zA-Z0-9]{1,31});");
    /** HTML-encode for text and quoted attributes. Existing entities (&amp; &#39; ...) are kept, so DB text is not double-encoded. */
    private static String xssEnc(String s) {
        if (s == null) return "";
        int n = s.length();
        StringBuilder b = new StringBuilder(n + 16);
        for (int i = 0; i < n; i++) {
            char c = s.charAt(i);
            switch (c) {
                case '&': {
                    java.util.regex.Matcher m = XSS_ENTITY.matcher(s);
                    m.region(i, n);
                    if (m.lookingAt()) { b.append(m.group()); i = m.end() - 1; } else b.append("&amp;");
                    break;
                }
                case '<':  b.append("&lt;");   break;
                case '>':  b.append("&gt;");   break;
                case '"':  b.append("&quot;"); break;
                case '\'': b.append("&#39;");  break;
                case '`':  b.append("&#96;");  break;
                default:
                    if (c < 0x20 && c != '\t' && c != '\n' && c != '\r') b.append(' '); else b.append(c);
            }
        }
        return b.toString();
    }
    /** Encoded URL for href/src; javascript:, data:, vbscript: etc. become "#". */
    private static String xssUrl(String u) {
        if (u == null) return "#";
        String t = u.trim();
        String l = t.toLowerCase().replaceAll("[\\s\\u0000-\\u001f]", "");
        if (l.startsWith("http://") || l.startsWith("https://")) return xssEnc(t);
        int colon = l.indexOf(':'), slash = l.indexOf('/');
        if (colon == -1 || (slash != -1 && slash < colon)) return xssEnc(t);
        return "#";
    }
    /** For a value placed inside a JS string inside an HTML attribute, e.g. onclick="f('VALUE')". */
    private static String xssJs(String s) {
        if (s == null) return "";
        StringBuilder b = new StringBuilder(s.length() + 16);
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (Character.isLetterOrDigit(c) || c == ' ' || c == '-' || c == '_' || c == '.' || c == ',') b.append(c);
            else { String h = Integer.toHexString(c); b.append("\\u"); for (int k = h.length(); k < 4; k++) b.append('0'); b.append(h); }
        }
        return b.toString();
    }
%>
<jsp:useBean id="home" class="com.web.sebiweb.home.Home" scope="page"/>
<!DOCTYPE html>
<html lang="en">
<%
try
{
    String dt = request.getParameter("dt") != null ? request.getParameter("dt") : "";
    String en = request.getParameter("entityName") != null ? request.getParameter("entityName") : "";
    ArrayList list = new ArrayList();
    if(dt.equals(""))
        list = home.getLatestPBNew();
    else
        list = home.getPublicboardByDateNew(dt, en);
    String dateindex = "";
    String websitePath = home.getMainPath("website_path");
    if(list.size() > 0)
    {
        CauseInfo info = (CauseInfo) list.get(0);
        if(info != null)
        {
            dateindex = info.getDateindex() != null ? info.getDateindex() : "";
        }
    }
%>
    <head>        
        <title>SEBI | Cause List</title>
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
        <meta name="lang" content="en" />
        <meta name="title" content = "SEBI | Cause List" />
        <meta name="description" content = "Securities and Exchange Board of India is made for protect the interests of investors in securities and to promote the development of, and to regulate the securities market and for matters connected therewith or incidental thereto" />
        <meta name="keywords" content = "Securities and Exchange Board of India, SEBI" />
        <link rel="shortcut icon" href="<%=websitePath%>images/icons/sebi-icon.png" type="text/css" media="all">
        <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
        <link rel="stylesheet" href="<%=websitePath%>fonts/fonts.css" type="text/css" />
        <link rel="stylesheet" href="<%=websitePath%>css/reset.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePath%>css/style.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePath%>css/modal.css">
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
        <script src="<%=websitePath%>js/common.js" type="text/javascript"></script>
        <script src="<%=websitePath%>js/commonsite.js" type="text/javascript"></script>
        <script src="<%=websitePath%>js/causelist.js" type="text/javascript"></script>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
<body id="mainContainer">
<html:form action="/home/HomeAction.do" onsubmit="return false;" styleClass="form-horizontal">
<%@include file ="../header.jsp"%>
<div class="wrapper clearfix" id="main-content" role="main">
    <nav class="cfc-main-header" aria-label="Breadcrumb">
        <ol class="cfc-breadcrumb">
            <li> <a href="<%=websitePath%>index.html" title="Go to Home Page">Home</a> </li>
            <li role="none"><span aria-hidden="true">&raquo;</span></li>
            <li> <a href="<%=websitePath%>status.html" title="Go to Status Page">Status</a> </li>
            <li role="none"><span aria-hidden="true">&raquo;</span></li>
            <li class="active_page"> Cause List</li>
        </ol>
    </nav>
    <div id="member-wrapper" class="clearfix">
        <section class="inner-box clearfix">
            <h1>Cause List</h1>
            <div class="social-share-btn">
                <script type="text/javascript" src="<%=websitePath%>js/sharenew.js"></script>
            </div>
            <div class="accordion_container">
                <div class="border_view">
                    <div class="cause_head" role="heading" aria-level="2">
                        <strong>Hearing for WTMs and Enquiry / Adjudication Officers</strong>
                    </div>
                </div>
            </div>
            <div class="main_full">
                <div class="date_section">
                    <div class="showhim">
                        <a class="info_cer" href="#" role="button" aria-expanded="false" aria-controls="causeListInfo" aria-label="Information: Hearing / Order Dates" onclick="$('.showme').toggle(); return false;">info</a>
                        <div class="showme" id="causeListInfo">
                            <div class="main_full">
                                <div class="alert-success">
                                    <span class="selected"></span>
                                    <strong>Dates highlighted in green means that there are one or more hearings on that date.</strong>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="date_name"><label for="date">Date :</label></div>
                    <div style="float: left;">
                        <input type="text" class="search_keyword" placeholder="DD-MM-YYYY" aria-label="Date (DD-MM-YYYY)" name="date" id="date" value="<%=dateindex%>" />
                    </div>
                    <a href="javascript: calFormNew('0','0','0', '0');" aria-label="Select date" style="margin-left: 10px;margin-right: 10px;float: left;line-height: 25px;"><em class="fa fa-calendar" aria-hidden="true"></em></a>
                    <div id="caldiv" style="margin-top: 30px;width: 270px;position: absolute;z-index:10000;"></div>
<!--                    <div class="showhim">
                        <a class="info_cer" href="#" role="button" aria-expanded="false" aria-controls="causeListInfo" aria-label="Information: Hearing / Order Dates" onclick="$('.showme').toggle(); return false;">info</a>
                        <div class="showme">
                            <div class="main_full">
                                <div class="alert-success">
                                    <span class="selected"></span>
                                    <strong>Dates highlighted in green means that there are one or more hearings on that date.</strong>
                                </div>
                            </div>
                        </div>
                    </div>                    -->
                    <div class="search_btn" style="width: 40px;"><a class="go-search" href="javascript: getpublicboardNew('1');">Go</a></div>
                </div>
                <div class="search_c_list">
                    <label class="lable_value" for="search">Search Name of Entity, In Matter of</label>
                    <div class="search_key">
                        <input type="text" class="search_keyword" placeholder="Search Name of Entity, In Matter of" name="search" id="search" value="<%=xssEnc(en)%>" onkeypress='javascript: getpublicboard_OnEnterNew(event);'/>
                    </div>
                    <div class="search_btn"><a class="go-search" href="javascript: getpublicboardNew('2');">Search</a></div>
                </div>
            </div>
            <div id="ajax_div">
                <div class="main_full cause_detail" style="margin-top:10px;">
                    <div class="table-scrollable">
                        <table class="table table-striped table-bordered table-hover">
                            <thead>
                                <tr>
                                    <th class="d_o_h">Hearing / Order Date</th>
                                    <th class="proc">Proceedings</th>
                                    <th class="n_o_e">Name Of The Entity</th>
                                    <th class="i_m">In the matter of</th>
                                    <th class="au_be">Authority / Bench</th>
                                    <th class="t_timings">Timings</th>
                                    <th class="prev_date">Previous Hearing Date</th>
                                    <th class="office">Office</th>
                                    <th class="remarks">Remarks</th>
                                </tr>
                            </thead>
                            <tbody>
<%
                            int size = list.size();
                            if(size > 0)
                            {
                                for(int i = 0; i < size; i++)
                                {
                                    CauseInfo info = (CauseInfo) list.get(i);
                                    if(info != null)
                                    {
                                        String result = info.getRemarks() != null ? info.getRemarks()  :"";
%>
                                        <tr>
                                            <td><%= info.getDate() != null && !info.getDate().equals("") ? info.getDate() : "-" %></td>
                                            <td><%= info.getProceedingno() != null && !info.getProceedingno().equals("") ? info.getProceedingno() : "-" %></td>
                                            <td><%= info.getName() != null && !info.getName().equals("") ? info.getName() : "-" %></td>
                                            <td><%= info.getMatterof() != null && !info.getMatterof().equals("") ? info.getMatterof() : "-" %></td>
                                            <td><%= info.getAuthority() != null && !info.getAuthority().equals("") ? info.getAuthority() : "-" %></td>
                                            <td><%= info.getTime() != null && !info.getTime().equals("") ? info.getTime() : "-" %></td>
                                            <td><%= info.getPreviousDate() != null && !info.getPreviousDate().equals("") ? info.getPreviousDate() : "-" %></td>
                                            <td><%= info.getPlace() != null && !info.getPlace().equals("") ? info.getPlace() : "-" %></td>
                                            <td><%=result%></td>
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
                </div>
            </div>
            <div class="main_full">
                <div class="alert-success">
                    <strong>Disclaimer:</strong>
                    The information contained in this page is indicative only. The entities are required to confirm the same with relevant authority.
                </div>
            </div>
        </section>
    </div>
</div>
<div id='footer-aside'>
    <script type="text/javascript" src="<%=websitePath%>js/footer.js"></script>
</div>
<script type="text/javascript" src="<%=websitePath%>js/emailtofriend.js"></script>
<%@include file ="../logindiv.jsp"%>
<script type='text/javascript' src="<%=websitePath%>js/jquery-2.2.4.min.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/jquery.min.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/b_min.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/webslidemenu1.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/jquery-1.7.1.min.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/sticky.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/custom.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/jquery.flexslider.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/jquery.carouFredSel-5.6.1.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/jquery.prettyPhoto.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/jflickrfeed.min.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/kendo.web.min.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/cufon-yui.js"></script>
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
    addLoadEvent(setmenu('6'));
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