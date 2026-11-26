<%@page language="java"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.io.File"%>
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
    String careerIds = request.getParameter("careerId") != null ? request.getParameter("careerId") : "0";
    int careerId = 0;
    try
    {
        careerId = Integer.parseInt(careerIds);
    }
    catch(Exception e)
    {
    }
    ArrayList list = null;
    int type = 0, total  = 0;
    String pdffile = "", title = "", remarks = "";
    OtherInfo info = other.getCareesDetailHindi(careerId);
    String addPath = other.getMainPath("add_carrers_file");
    String viewPath = other.getMainPath("view_carrers_file");
    if(info != null)
    {
        type = info.getType();
        pdffile = info.getFile() != null ? info.getFile() : "";
        title  = info.getName() != null ? info.getName() : "";
        remarks = info.getRemarks() != null ? info.getRemarks() : "";
        if(type == 2)
        {
            list = other.getCareerDetailListHindi(careerId);
            total = list.size();
        }
    }
    int ch = 0;
    String websitePath = other.getMainPath("hindi_website_add_path");
    String websitePathcommon = other.getMainPath("website_path");
%>
<head>
    <meta charset="utf-8" />
    <meta name="lang" content="hi" />
    <%@page pageEncoding="UTF-8" %>
    <title>सेबी | Careers - <%= title %></title>
    <meta name="title" content = "सेबी |  Careers - <%= title %>" />
    <meta name="description" content = "भारतीय प्रतिभूति और विनिमय बोर्ड (सेबी) की उद्देशिका में सेबी के मूल कार्यों का उल्लेख इस प्रकार है - प्रतिभूतियों (सिक्यूरिटीज़) में निवेश करने वाले निवेशकों के हितों का संरक्षण करना, प्रतिभूति बाजार (सिक्यूरिटीज़ मार्केट) के विकास का उन्नयन करना तथा उसे विनियमित करना और उससे संबंधित या उसके आनुषंगिक विषयों का प्रावधान करना ।" />
    <meta name="keywords" content = "भारतीय प्रतिभूति और विनिमय बोर्ड, सेबी " />
    <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <link rel="shortcut icon" href="<%=websitePathcommon%>images/icons/sebi-icon.png" type="text/css" media="all">
		<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1"/>
        <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
		<link rel="stylesheet" href="<%=websitePathcommon%>fonts/fonts.css" type="text/css" />
		<link rel="stylesheet" href="<%=websitePathcommon%>css/reset.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePathcommon%>css/style.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePathcommon%>css/modal.css">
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
        <script src="<%=websitePath%>js/common.js" type="text/javascript"></script>
        <script src="<%=websitePath%>js/commonsite.js" type="text/javascript"></script>
    <style type="text/css">
        .record {
        display: flex;
        margin-bottom: 10px;
        margin-right:10px;
        }
        .record-number{ width:50px; text-align:center; border-right: 2px solid #36c6d3 !important; vertical-align:middle;}
        .record-number-alt{ width:50px; text-align:center; border-right: 2px solid #659be0 !important; vertical-align:middle;}
        a.record-hyperlink {
        display: inline-block;
        margin-bottom: 0;
        padding-top: 2px;
        width: 100%;
        padding-left:10px;
        vertical-align:middle;
        }
        a.record-selected{ font-weight:bold;}
        .icon-pdf {display: inline;padding-right: 8px;width: 20%;}
    </style>
    <script type="text/javascript">
        function setIframeCareer(title, url)
        {
            document.getElementById("titlediv").innerHTML = title;
            //url = "https://www.sebi.gov.in/web/?file="+url;
            window.top.$('#iframeid').attr('src', 'about:blank');
            setTimeout(function() {
                window.top.$('#iframeid').attr('src', url);
            }, 1000);
        }
    </script>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
<body id="mainContainer">
<html:form action="/other/OtherAction.do" onsubmit="return false;" styleClass="form-horizontal">
<%@include file ="../header.jsp"%>
<div class="wrapper clearfix" id="main-content" role="main">
    <div class="two-forth">
        <nav class="cfc-main-header" aria-label="Breadcrumb">
            <ol class="cfc-breadcrumb">
                <li><a href="<%=websitePath%>index.html" class="breadcrum-hover"> मुख पृष्ठ </a></li>
                <li>&raquo;</li>
                <li><a href="<%=websitePath%>about-sebi.html" class="breadcrum-hover"> सेबी के बारे में </a></li>
                <li>&raquo;</li>
                <li><a href="<%=websitePath%>alldepartment.html" class="breadcrum-hover"> विभागों / प्रभागों के कार्य </a></li>
                <li>&raquo;</li>
                <li><a href='<%=websitePath%>department/human-resources-department-37/overview.html' class='breadcrum-hover'>मानव संसाधन विकास विभाग (HRD)</a></li>
                <li>&raquo;</li>
                <li><a href="<%=websitePath%>department/human-resources-department-37/career.html" title="Careers">Careers</a></li>
                <% if(!title.equals("")) {%><li>&raquo;</li>
                <li class="active_page" style="padding-left:8px;"><%= title %></li><% } %>
            </ol>
        </nav>
        <div id="member-wrapper" class="clearfix" style="background-color:#fff;">
            <section class="inner-box clearfix">
                <h1><%=title%>
                </h1>
                <div class="social-share-btn">
                    <script type="text/javascript" src="<%=websitePathcommon%>js/sharenew.js"></script>
                </div>
                <div class="member">
<%
                if(careerId > 0)
                {
                    if(type == 1)
                    {
                        if(!pdffile.equals(""))
                        {
                            File f = new File(addPath + pdffile);
                            if(f.exists())
                                ch = 1;
                        }
                        if(ch == 1)
                        {
%>
                            <div class="member">
                                <iframe src="<%=viewPath + pdffile%>" width="100%" style="max-height:90%; height:600px; margin-bottom:10px;" allowfullscreen webkitallowfullscreen></iframe>
                            </div>
<%
                        }
                    }
                    else if(type == 2 && total > 0)
                    {
%>
                        <div class="main_full cause_detail">
<%
                        String pdffirst = "", titlefirst = "";
                        int srno = 0;
                        for(int i = 0; i < total; i++)
                        {
                            OtherInfo oinfo = (OtherInfo) list.get(i);
                            String titlelist = "", url = "", filenamelist = "";
                            if(oinfo != null)
                            {
                                titlelist = oinfo.getName() != null ? oinfo.getName() : "";
                                url = oinfo.getUrl() != null ? oinfo.getUrl() : "";
                                filenamelist = oinfo.getFile() != null ? oinfo.getFile() : "";
                                if(!filenamelist.equals("") && pdffirst.equals(""))
                                {
                                    pdffirst = filenamelist;
                                    titlefirst = titlelist;
                                }
%>                    
                                <div class="record"><span class="record-number"><%=++srno%></span>
<%                                  
                                    if(!url.equals(""))
                                    {
%>
                                        <a href="<%= url%>" title="<%=titlelist%>" class="record-hyperlink" target="_blank"><span class="icon-pdf"><em class="fa fa-external-link"></em></span> <%=titlelist%></a>
<%
                                    }
                                    else
                                    {
%>
                                        <a href="javascript: setIframeCareer('<%= titlelist %>', '<%=viewPath+filenamelist%>');" title="<%=titlelist%>" class="record-hyperlink"><span class="icon-pdf"><em class="fa fa-file-pdf-o"></em></span> <%=titlelist%></a>
<%
                                    }
%>
                                </div>                                
<%
                            }
                        }
                        if(!pdffirst.equals(""))
                        {
                            File f = new File(addPath + pdffirst);
                            if(f.exists())
                                ch = 1;
                        }
                        if(!pdffirst.equals(""))
                        {
%>
                            <div class="table-scrollable table-scrollable-borderless">
                                <div class="org-strong">
                                    <h2 id="titlediv"><%=titlefirst%></h2>
                                </div>
                                <iframe id="iframeid" src="<%=viewPath + pdffirst%>" width="100%" height="600px" style="overflow:hidden; margin-bottom:10px;"></iframe>
                            </div>                        
<%
                        }
%>
                        </div>
<%
                    }
                    if(!remarks.equals(""))
                    {
%>
                        <div class="main_full">
                            <%=remarks%>
                        </div>
<%
                    }
                }
%>
                </div>
           </section>
        </div>
    </div>
</div>
<div class="clearfix"></div>
<div id="footer-aside">
    <script type="text/javascript" src="<%=websitePath%>js/footer.js"></script>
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
<script type="text/javascript" src="<%=websitePathcommon%>js/jquery.carouFredSel-5.6.1.js"></script>
<script type="text/javascript" src="<%=websitePathcommon%>js/jquery.prettyPhoto.js"></script>
<script type="text/javascript" src="<%=websitePathcommon%>js/jflickrfeed.min.js"></script>
<script type="text/javascript" src="<%=websitePathcommon%>js/kendo.web.min.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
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