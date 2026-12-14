<%@page language="java" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@page import="java.util.ArrayList"%>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"%>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"%>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt"%>
<%@page import="com.web.sebiweb.home.HomeInfo" %>
<jsp:useBean id="home" class="com.web.sebiweb.home.Home" scope="page"/>
<!DOCTYPE html>
<html lang="hi">
<%
try
{
    ArrayList list = home.getLatestPB();
    String dateindex = "";
    String websitePath = home.getMainPath("hindi_website_add_path");
    String websitePathcommon = home.getMainPath("website_path");
    if(list.size() > 0)
    {
        HomeInfo info = (HomeInfo) list.get(0);
        if(info != null)
        {
            dateindex = info.getDateindex() != null ? info.getDateindex() : "";
        }
    }
%>
	<head>
		<%@page pageEncoding="UTF-8" %>
		<title>सेबी | मामलों की सूची</title>
        <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
        <meta name="lang" content="hi" />
        <meta name="title" content = "सेबी | मामलों की सूची" />
        <meta name="description" content = "भारतीय प्रतिभूति और विनिमय बोर्ड (सेबी) की उद्देशिका में सेबी के मूल कार्यों का उल्लेख इस प्रकार है - प्रतिभूतियों (सिक्यूरिटीज़) में निवेश करने वाले निवेशकों के हितों का संरक्षण करना, प्रतिभूति बाजार (सिक्यूरिटीज़ मार्केट) के विकास का उन्नयन करना तथा उसे विनियमित करना और उससे संबंधित या उसके आनुषंगिक विषयों का प्रावधान करना ।" />
        <meta name="keywords" content = "भारतीय प्रतिभूति और विनिमय बोर्ड, सेबी " />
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
                        <li> <a href="<%=websitePath%>index.html" title=" मुख पृष्ठ पर जाने के लिए यहां क्लिक करे ">मुखपृष्ठ</a> </li>
                        <li>&raquo;</li>
                        <li> <a href="<%=websitePath%>status.html" title="Go to Status Page">स्थिति</a> </li>
                        <li>&raquo;</li>
                        <li class="active_page">मामलों की सूची</li>
                    </ol>
                </nav>
                <div id="member-wrapper" class="clearfix">
                        <section class="inner-box clearfix">
                            <h1>मामलों की सूची</h1>
                            <div class="social-share-btn">
                                <script type="text/javascript" src="<%=websitePathcommon%>js/sharenew.js"></script>
                            </div>
                            <div class="accordion_container">
                                <div class="border_view">
                                <div class="cause_head" role="heading" aria-level="2">
                                    <strong>पूर्णकालिक सदस्यों और जाँच / न्यायनिर्णायक अधिकारियों के समक्ष सुनवाई</strong>
                                </div>                                
                                </div>
                            </div>
                            <div class="main_full">
                                <div class="date_section">
                                    <div class="date_name">तारीख :</div>
                                    <div style="float: left;">
                                        <input type="text" class="search_keyword" placeholder="DD-MM-YYYY" name="date" value="<%=dateindex%>" />
                                    </div>
                                    <a href="javascript: calForm('0','0','0', '0');" style="margin-left: 10px;margin-right: 10px;float: left;line-height: 25px;"><i class="fa fa-calendar" aria-hidden="true"></i></a>
                                    <div id="caldiv" style="margin-top: 30px;width: 270px;position: absolute;z-index:10000;"></div>
                                    <div class="showhim">
                                        <a class="info_cer" href="#" role="button" aria-expanded="false" aria-controls="causeListInfo" aria-label="जानकारी: सुनवाई / आदेश की तारीख" onclick="$('.showme').toggle(); return false;"><i class="fa fa-info-circle" aria-hidden="true"></i></a>
                                        <div class="showme" id="causeListInfo">
                                            <div class="main_full">
                                                <div class="alert-success">
                                                    <span class="selected"></span>
                                                    <strong>Dates highlighted in green means that there are one or more hearings on that date.</strong>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
									<div class="search_btn" style="width: 40px;"><a class="go-search" href="javascript: getpublicboard('1');">देखें</a></div>
								</div>
								<div class="search_c_list">
									<div class="search_key">
										<input type="text" class="search_keyword" placeholder="एंटिटी का नाम या मामले का नाम डालकर खोजें" name="search" onkeypress='javascript: getpublicboard_OnEnter(event);'/>
									</div>
									<div class="search_btn"><a class="go-search" href="javascript: getpublicboard('2');">खोजें</a></div>
								</div>
							</div>
                            <div id="ajax_div">
                                <div class="main_full cause_detail" style="margin-top:10px;">
                                    <div class="table-scrollable">
                                    <table class="table table-striped table-bordered table-hover">
                                        <thead>
                                            <tr>
                                                <th class="d_o_h">सुनवाई / आदेश की तारीख</th>
                                                <th class="proc">कार्यवाहियाँ</th>
                                                <th class="n_o_e">एंटिटी का नाम</th>
                                                <th class="i_m">मामले का नाम</th>
                                                <th class="au_be">प्राधिकारी / पीठ (बेंच) </th>
                                                <th class="t_timings">समय</th>
                                                <th class="prev_date">सुनवाई की पिछली तारीख</th>
                                                <th class="office">कार्यालय</th>
                                                <th class="remarks">टिप्पणियाँ</th>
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
                                                        HomeInfo info = (HomeInfo) list.get(i);
                                                        if(info != null)
                                                        {
                                                            String result = info.getRemarks() != null ? info.getRemarks()  :"";
                                                            link = "".intern();
                                                            if(result.equals("Order / Report Issued"))
                                                                link = (info.getLink() != null ? info.getLink() : "").intern();
%>
                                                            <tr>
                                                                <td><%= info.getDate() != null && !info.getDate().equals("") ? home.changeMonthShort(info.getDate()) : "-" %></td>
                                                                <td><%= info.getAdjenq() != null && !info.getAdjenq().equals("") ? info.getAdjenq() : "-" %></td>
                                                                <td><%= info.getName() != null && !info.getName().equals("") ? info.getName() : "-" %></td>
                                                                <td><%= info.getMatterof() != null && !info.getMatterof().equals("") ? info.getMatterof() : "-" %></td>
                                                                <td><%= info.getAuthority() != null && !info.getAuthority().equals("") ? info.getAuthority() : "-" %></td>
                                                                <td><%= info.getTime() != null && !info.getTime().equals("") ? info.getTime() : "-" %></td>
                                                                <td><%= info.getPreviousDate() != null && !info.getPreviousDate().equals("") ? info.getPreviousDate() : "-" %></td>
                                                                <td><%= info.getPlace() != null && !info.getPlace().equals("") ? info.getPlace() : "-" %></td>
                                                                <td>
<%
                                                                    if(result.equals("Order / Report Issued") && !link.equals(""))
                                                                    {
%>
                                                                        <label style='background-color: #36c6d3;padding: 3px 5px;color: #fff;'><a href="<%=link%>" target="_blank" style="text-decoration:underline;"><%=result%></a></label> <i class="fa fa-file-pdf-o"></i>
<%
                                                                    }
                                                                    else if(result.equals("Order / Report Issued") && link.equals(""))
                                                                    {
%>
                                                                        <%=result%>
<%
                                                                    }
                                                                    else
                                                                    {
%>
                                                                        <%=result%>
<%
                                                                    }
%>
                                                                </td>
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
            <script type="text/javascript" src="<%=websitePathcommon%>js/emailtofriend.js"></script>
            <%@include file ="../logindiv.jsp"%>

            <script type="text/javascript" src="<%=websitePathcommon%>js/jquery.min.js"></script>
            <script type="text/javascript" src="<%=websitePathcommon%>js/b_min.js"></script>
            <script type="text/javascript" src="<%=websitePathcommon%>js/webslidemenu1.js"></script>
            <script type="text/javascript" src="<%=websitePathcommon%>js/jquery-1.7.1.min.js"></script>
            <script type="text/javascript" src="<%=websitePathcommon%>js/jquery.flexslider.js"></script>
            <script type="text/javascript" src="<%=websitePathcommon%>js/jquery.carouFredSel-5.6.1.js"></script>
            <script type="text/javascript" src="<%=websitePathcommon%>js/jquery.prettyPhoto.js"></script>
            <script type="text/javascript" src="<%=websitePathcommon%>js/jflickrfeed.min.js"></script>
            <script type="text/javascript" src="<%=websitePathcommon%>js/kendo.web.min.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
            <script type="text/javascript" src="<%=websitePathcommon%>js/sticky.js"></script>
            <script type="text/javascript" src="<%=websitePathcommon%>js/cufon-yui.js"></script>
            <script type="text/javascript" src="<%=websitePathcommon%>js/custom.js"></script>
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