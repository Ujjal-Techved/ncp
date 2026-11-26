<%@page contentType="text/html; charset=UTF-8" %>
<%@page language="java"%>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="java.util.ArrayList"%>
<%@page import="java.io.File"%>
<%@page import="com.web.sebiweb.other.*"%>
<jsp:useBean id="faq" class="com.web.sebiweb.other.Other" scope="page"/>
<!DOCTYPE html>
<html lang="hi">
<%
try
{
    //String websitePath = faq.getMainPath("website_path");
    ArrayList list = new ArrayList();
    if (request.getAttribute("FAQ_LIST") != null)
        list = (ArrayList) request.getAttribute("FAQ_LIST");
    int total = list.size();
    String viewPath = faq.getMainPath("view_faq_file");
    String websitePath = faq.getMainPath("hindi_website_add_path");
    String websitePathcommon = faq.getMainPath("website_path");
%>
	<head>
		<meta charset="utf-8" />
        <meta name="lang" content="hi" />
		<title>सेबी | अक्सर पूछे जाने वाले प्रश्न (एफएक्यू)</title>
        <meta name="title" content = "सेबी | FAQ's" />
        <meta name="description" content = "भारतीय प्रतिभूति और विनिमय बोर्ड (सेबी) की उद्देशिका में सेबी के मूल कार्यों का उल्लेख इस प्रकार है - प्रतिभूतियों (सिक्यूरिटीज़) में निवेश करने वाले निवेशकों के हितों का संरक्षण करना, प्रतिभूति बाजार (सिक्यूरिटीज़ मार्केट) के विकास का उन्नयन करना तथा उसे विनियमित करना और उससे संबंधित या उसके आनुषंगिक विषयों का प्रावधान करना ।" />
        <meta name="keywords" content = "भारतीय प्रतिभूति और विनिमय बोर्ड, सेबी " />
        <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
		<link rel="shortcut icon" href="<%=websitePathcommon%>images/icons/sebi-icon.png" type="text/css" media="all" />
		<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
		<meta content="width=device-width, initial-scale=1" name="viewport" />
		<link rel="stylesheet" href="<%=websitePathcommon%>fonts/fonts.css" type="text/css" />
		<link rel="stylesheet" href="<%=websitePathcommon%>css/reset.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePathcommon%>css/style.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePathcommon%>css/modal.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePathcommon%>css/date_picker2.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePathcommon%>css/webslidemenu.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePathcommon%>css/responsive.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePathcommon%>css/bootstrap.min1.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePathcommon%>css/components.min1.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
	<body id="mainContainer">
        <html:form action="/other/OtherAction.do" onsubmit="return false;">
            <html:hidden property="doFaqHindi"/>
			<%@include file ="../header.jsp"%>
        	<div class="wrapper clearfix" id="main-content" role="main">
				<nav class="cfc-main-header" aria-label="Breadcrumb">
					<ol class="cfc-breadcrumb">
						<li><a href="<%=websitePath%>index.html" class="breadcrum-action">मुख पृष्ठ</a> </li>
						<li class="active-breadcrum">&raquo;</li>
						<li class="active_page">अक्सर पूछे जाने वाले प्रश्न (एफएक्यू)</li>
					</ol>
				</nav>
				<div id="member-wrapper" class="clearfix" style="background-color:#fff;">
					<section class="inner-box clearfix">
                        <h1>अक्सर पूछे जाने वाले प्रश्न (एफएक्यू)
                        </h1>
                        <div class="social-share-btn">
                            <script type="text/javascript" src="<%=websitePath%>js/sharenew.js"></script>
                        </div>
                        <section class="main_section committee-section">
                        <h3 class="title_name">
                            <a class="arrows font-green accordion_up user_module search-btn" href="javascript:expand_collapse_search('2');" title="खोजें" role="button" aria-expanded="true" aria-controls="2">
                                <span class="font-green panel-title">खोजें</span>
                                <span id="2_search" aria-hidden="true">&#9660;</span>
                            </a>
                        </h3>
                        <div id="2" class="committee-search">
                            <div class="comm-search search_area"><html:text property ="faqSearchIndex" styleId="faqSearchIndex" styleClass="search_keyword" onfocus="if (this.value == 'Search by Category Name / Title') {this.value = '';}" onblur="if (this.value == '') {this.value = 'Search by Category Name / Title';}" maxlength="200"/></div>
                            <div class="date_picker_area">

                                <span class="fr_date">तारीख से:</span>
                                <div class="input-group date from_date">
                                    <html:text property="faqFromDate" styleClass="form-control input_date input-group-addon" style="width:100% !important;" onfocus="if (this.value == 'DD-MM-YYYY') {this.value = '';}" onblur="if (this.value == '') {this.value = 'DD-MM-YYYY';}" maxlength="10"/>
                                    <!--<span class=""><i class="fa fa-calendar" aria-hidden="true"></i></span>-->
                                </div>
                                <span class="to_date">-</span>
                                <div class="input-group date from_date">
                                    <html:text property="faqToDate" styleClass="form-control input_date input-group-addon" style="width:100% !important;" onfocus="if (this.value == 'DD-MM-YYYY') {this.value = '';}" onblur="if (this.value == '') {this.value = 'DD-MM-YYYY';}" maxlength="10"/>
                                </div>
                            </div>
                             <div class="go-area go_area"><a class="go-search go_search" href="javascript: searchFormFaq();" title="Go">देखें</a></div>
                        </div>
                        </section>

    						<div class="accordion_container" id="ajax_cat">
                            <% 
                            if(total > 0)
                            {
                               String name = "";
                               for(int i = 0; i < total; i++)
                                {
                                   OtherInfo info = (OtherInfo) list.get(i);
                                   if(info != null)
                                    {
                                       if(name.equals(""))
                                       {
                                            name = info.getName();
%>
                                            <div class="border_view">
                                                <div class="accordion_head">
                                                    <strong><%= info.getName() != null ? info.getName() : "" %></strong>
                                                    <span class="plusminus">और देखें</span>
                                                </div>
                                                <div class="accordion_body" style="display:none;">
                                                    <div class="table-scrollable scroll-table text_key_3">
                                                        <table width="91%" class="table table-striped table-bordered table-hover bordered fix_table">
                                                            <thead>
                                                                <tr>
                                                                    <th width="10%">तारीख</th>
                                                                    <th width="90%">ब्यौरे</th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
<%
                                       }
                                       if(!name.equals(info.getName()))
                                       {
                                           name = info.getName();
%>
                                                            </tbody>
                                                        </table>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="border_view">
                                                <div class="accordion_head">
                                                    <strong><%= info.getName() != null ? info.getName() : "" %></strong>
                                                    <span class="plusminus">और देखें</span>
                                                </div>
                                                <div class="accordion_body" style="display:none;">
                                                    <div class="table-scrollable scroll-table text_key_3">
                                                        <table width="91%" class="table table-striped table-bordered table-hover bordered fix_table">
                                                            <thead>
                                                                <tr>
                                                                    <th width="10%">तारीख</th>
                                                                    <th width="90%">ब्यौरे</th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <tr>
                                                                    <td><%= info.getDate() != null ? faq.changeMonthShort(info.getDate()) : "NA" %></td>
                                                                    <td><ul class="tender-info"><li><a href="<%=viewPath+info.getFile()%>" title="<%= info.getTitle() != null ? info.getTitle() : "NA" %>" target="_blank"><%= info.getTitle() != null ? info.getTitle() : "NA" %></a></li></ul></td>
                                                                </tr>

<%

                                       }
                                       else
                                       {
%>
                                                                <tr>
                                                                    <td><%= info.getDate() != null ? faq.changeMonthShort(info.getDate()) : "NA" %></td>
                                                                    <td><ul class="tender-info"><li><a href="<%=viewPath+info.getFile()%>" title="<%= info.getTitle() != null ? info.getTitle() : "NA" %>" target="_blank"><%= info.getTitle() != null ? info.getTitle() : "NA" %></a></li></ul></td>
                                                                </tr>
<%
                                       }
                                       if(i == (total-1))
                                           {
%>
                                                            </tbody>
                                                        </table>
                                                    </div>
                                                </div>
                                            </div>
<%
                                            }
                                    }
                               }
                            }
                            else
                            {
%>
                                <p><%= faq.getMainPath("record_not_found") %></p>
<%
                            }
%>
							</div>
					</section>
				</div>
			</div>
			<div class="clearfix"></div>
			<div id="footer-aside">
        <script type="text/javascript" src="<%=websitePath%>js/footer.js"></script>
    </div>

        <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/jquery-2.2.4.min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/jquery.min.js"></script>
		<script type="text/javascript" src="<%=websitePathcommon%>js/b_min.js"></script>
		<script type="text/javascript" src="<%=websitePathcommon%>js/webslidemenu1.js"></script>
		<script type="text/javascript" src="<%=websitePathcommon%>js/jquery-1.7.1.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/sticky.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/custom.js"></script>
		<script type="text/javascript" src="<%=websitePathcommon%>js/jquery.flexslider.js"></script>
		<script type="text/javascript" src="<%=websitePathcommon%>js/jquery.carouFredSel-5.6.1.js"></script>
		<script type="text/javascript" src="<%=websitePathcommon%>js/jflickrfeed.min.js"></script>
		<script type="text/javascript" src="<%=websitePathcommon%>js/kendo.web.min.js"></script>
		<script type="text/javascript" src="<%=websitePathcommon%>js/cufon-yui.js"></script>
 		<script type="text/javascript" src="<%=websitePathcommon%>js/logindiv.js"></script>
		<script type='text/javascript' src="<%=websitePathcommon%>js/date_picker1.js"></script>
		<script type='text/javascript' src="<%=websitePathcommon%>js/date_picker2.js"></script>
		<script type="text/javascript" src="<%=websitePath%>js/front-end.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/commonsite.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/emailtofriend.js"></script>
		<script type='text/javascript' src="<%=websitePath%>js/other.js"></script>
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
} catch(Exception e) {
e.printStackTrace();
} finally {
}
%>
</html>
