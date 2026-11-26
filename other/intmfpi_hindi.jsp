<%@page language="java"%>
<%@page import="java.util.ArrayList"%>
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
    String websitePath = other.getMainPath("hindi_website_add_path");
    String websitePathcommon = other.getMainPath("website_path");
    ArrayList fpiList = new ArrayList();
    int count = 0, type = 1, intmId = 0;
    String dateTime = "", title = "", desc = "";
    if(session.getAttribute("INTM_DETAIL") != null)
    {
        OtherInfo intmInfo = (OtherInfo) session.getAttribute("INTM_DETAIL");
        if(intmInfo != null)
        {
            intmId = intmInfo.getIntmId();
            type = intmInfo.getType();
            dateTime = intmInfo.getDate() != null ? intmInfo.getDate() : "";            
            desc = intmInfo.getDesc() != null ? "<strong>Note: </strong>"+intmInfo.getDesc() : "";
            desc += !desc.equals("") ? (!dateTime.equals("") ? " (Registered intermediaries as on date "+dateTime+")" : "") : (!dateTime.equals("") ? dateTime : "");
            title = intmInfo.getTitle() != null ? intmInfo.getTitle() : "";
        }
    }
    if(session.getAttribute("FPI_LIST") != null)
        fpiList = (ArrayList) session.getAttribute("FPI_LIST");
    int recordsperpage = other.getCount();
    if(session.getAttribute("COUNT_LIST") != null)
        count = Integer.parseInt((String) session.getAttribute("COUNT_LIST"));
    int pageSize = count / recordsperpage;
    if(count % recordsperpage > 0)
        pageSize = pageSize + 1;
    int total = fpiList.size();
    int showsizelist = other.getCountList("show_size_list");
    int CurrPageNo = 1;
    String view_intm_path = other.getMainPath("view_intm_path");
%>
	<head>
		<meta charset="utf-8" />
        <meta name="lang" content="hi" />
        <%@page pageEncoding="UTF-8" %>
		<title>सेबी | <%= title %></title>
        <meta name="title" content = "सेबी | <%= title %>" />
        <meta name="description" content = "भारतीय प्रतिभूति और विनिमय बोर्ड (सेबी) की उद्देशिका में सेबी के मूल कार्यों का उल्लेख इस प्रकार है - प्रतिभूतियों (सिक्यूरिटीज़) में निवेश करने वाले निवेशकों के हितों का संरक्षण करना, प्रतिभूति बाजार (सिक्यूरिटीज़ मार्केट) के विकास का उन्नयन करना तथा उसे विनियमित करना और उससे संबंधित या उसके आनुषंगिक विषयों का प्रावधान करना ।" />
        <meta name="keywords" content = "भारतीय प्रतिभूति और विनिमय बोर्ड, सेबी " />
        <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
		<link rel="shortcut icon" href="<%=websitePathcommon%>images/icons/sebi-icon.png" type="text/css" media="all" />
		<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
		<meta content="width=device-width, initial-scale=1" name="viewport" />
		<link rel="stylesheet" href="<%=websitePathcommon%>fonts/fonts.css" type="text/css">
        <link rel="stylesheet" href="<%=websitePathcommon%>css/date_picker2.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePathcommon%>css/reset.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePathcommon%>css/style.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePath%>css/modal.css" type="text/css" media="all" />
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
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
	<body id="mainContainer">
    <html:form action="/other/OtherAction.do" onsubmit="return false;" styleClass="form-horizontal">
			 <%@include file ="../header.jsp"%>
             <html:hidden property="intmId"/>
             <input type="hidden" id="curr_alp" name="curr_alp"/>
             <input type="hidden" name="mno" value="43"/>
        	<!--header-->
			<div class="wrapper clearfix" id="main-content" role="main">
                <div class="two-forth">
                <nav class="cfc-main-header" aria-label="Breadcrumb">
					<ol class="cfc-breadcrumb">
						<li> <a href="<%=websitePath%>index.html" title=" मुख पृष्ठ पर जाएं "> मुख पृष्ठ </a> </li>
                        <li>&raquo;</li>
						<li><a href="<%=websitePath%>intermediaries.html" title=" मध्यवर्ती (इंटरमीडियरी) / बाजार की बुनियादी संस्थाएँ ">  मध्यवर्ती (इंटरमीडियरी) / बाजार की बुनियादी संस्थाएँ </a> </li>
						<li>&raquo;</li>
						<li><a href="/sebiweb/other/OtherAction.do?doRecognisedHindi=yes" title=" मान्यताप्राप्त मध्यवर्ती पर जाएं "> मान्यताप्राप्त मध्यवर्ती </a></li>
						<li>&raquo;</li>
                        <li class="active_page"><%= title %></li>
					</ol>
				</nav>
				<div id="member-wrapper" class="clearfix" style="background-color:#fff;">
					<section class="inner-box clearfix">
						<h1><%= title %>
                        </h1>
                            <div class="social-share-btn" id="nonprintableArea">
                                <script type="text/javascript" src="<%=websitePath%>js/shareentry.js"></script>
                            </div>
						
                        <div class="main_section mirsd-section">
                            <h3 class="title_name">
                                <a class="arrows font-green accordion_up user_module search-btn" href="javascript:expand_collapse_search('2');" role="button" aria-expanded="true" aria-controls="2">
                                    <span class="font-green panel-title">खोजें</span>
                                    <span id="2_search" aria-hidden="true">▼</span>
                                </a>
                            </h3>
                            <div id="2" class="committee-search">
                                <div class="portlet-body util-btn-margin-bottom-5 bottom_space2">
                                <div class="clearfix">
                                    <a href="javascript: searchFormFpiAlp('A1');" id="A1" class="btn default-button a-z">0-9</a>
                                    <a href="javascript: searchFormFpiAlp('A');" id="A" class="btn default-button a-z">A</a>
                                    <a href="javascript: searchFormFpiAlp('B');" id="B" class="btn default-button a-z"> B</a>
                                    <a href="javascript: searchFormFpiAlp('C');" id="C" class="btn default-button a-z"> C</a>
                                    <a href="javascript: searchFormFpiAlp('D');" id="D" class="btn default-button a-z"> D </a>
                                    <a href="javascript: searchFormFpiAlp('E');" id="E" class="btn default-button a-z"> E </a>
                                    <a href="javascript: searchFormFpiAlp('F');" id="F" class="btn default-button a-z"> F </a>
                                    <a href="javascript: searchFormFpiAlp('G');" id="G" class="btn default-button a-z"> G</a>
                                    <a href="javascript: searchFormFpiAlp('H');" id="H" class="btn default-button a-z">H</a>
                                    <a href="javascript: searchFormFpiAlp('I');" id="I" class="btn default-button a-z"> I</a>
                                    <a href="javascript: searchFormFpiAlp('J');" id="J" class="btn default-button a-z"> J</a>
                                    <a href="javascript: searchFormFpiAlp('K');" id="K" class="btn default-button a-z"> K </a>
                                    <a href="javascript: searchFormFpiAlp('L');" id="L" class="btn default-button a-z"> L </a>
                                    <a href="javascript: searchFormFpiAlp('M');" id="M" class="btn default-button a-z"> M </a>
                                    <a href="javascript: searchFormFpiAlp('N');" id="N" class="btn default-button a-z"> N</a>
                                    <a href="javascript: searchFormFpiAlp('O');" id="O" class="btn default-button a-z">O</a>
                                    <a href="javascript: searchFormFpiAlp('P');" id="P" class="btn default-button a-z"> P</a>
                                    <a href="javascript: searchFormFpiAlp('Q');" id="Q" class="btn default-button a-z"> Q</a>
                                    <a href="javascript: searchFormFpiAlp('R');" id="R" class="btn default-button a-z"> R </a>
                                    <a href="javascript: searchFormFpiAlp('S');" id="S" class="btn default-button a-z"> S </a>
                                    <a href="javascript: searchFormFpiAlp('T');" id="T" class="btn default-button a-z"> T </a>
                                    <a href="javascript: searchFormFpiAlp('U');" id="U" class="btn default-button a-z"> U</a>
                                    <a href="javascript: searchFormFpiAlp('V');" id="V" class="btn default-button a-z"> V</a>
                                    <a href="javascript: searchFormFpiAlp('W');" id="W" class="btn default-button a-z"> W</a>
                                    <a href="javascript: searchFormFpiAlp('X');" id="X" class="btn default-button a-z"> X </a>
                                    <a href="javascript: searchFormFpiAlp('Y');" id="Y" class="btn default-button a-z"> Y </a>
                                    <a href="javascript: searchFormFpiAlp('Z');" id="Z" class="btn default-button a-z"> Z </a>
                                </div>
                            </div>

                                <div class="two-column two-column-intermediaries sm-two-column bottom_space2 search-inter small-two-column">
                                    <span class="kp-dropcap lable_font">नाम / ट्रेड नाम</span>
                                    <span class="colan">:</span>
                                    <span class="lable_text"><html:text property ="name" styleClass="form_control" onkeypress='javascript: searchGo_OnEnter(event);' maxlength="200"/></span>
                                </div>
                                <div class="two-column two-column-intermediaries sm-two-column bottom_space2 search-inter small-two-column">
                                    <span class="kp-dropcap lable_font">रजिस्ट्रीकरण सं.</span>
                                    <span class="colan">:</span>
                                    <span class="lable_text"><html:text property ="regNo" styleClass="form_control" onkeypress='javascript: searchGo_OnEnter(event);' maxlength="200"/></span>
                                </div>
                                <div class="two-column two-column-intermediaries sm-two-column bottom_space2 search-inter small-two-column">
                                    <span class="kp-dropcap lable_font">संपर्क व्यक्ति</span>
                                    <span class="colan">:</span>
                                    <span class="lable_text"><html:text property ="contPer" styleClass="form_control" onkeypress='javascript: searchGo_OnEnter(event);' maxlength="200"/></span>
                                </div>
                                <div class="two-column two-column-intermediaries sm-two-column bottom_space2 search-inter small-two-column">
                                    <span class="kp-dropcap lable_font">ईमेल</span>
                                    <span class="colan">:</span>
                                    <span class="lable_text"><html:text property ="email" styleClass="form_control" onkeypress='javascript: searchGo_OnEnter(event);' maxlength="200"/></span>
                                </div>
                                <div class="two-column two-column-intermediaries sm-two-column bottom_space2 search-inter small-two-column">
                                    <span class="kp-dropcap lable_font">स्थान</span>
                                    <span class="colan">:</span>
                                    <span class="lable_text"><html:text property ="location" styleId="location" styleClass="form_control" onkeypress='javascript: searchGo_OnEnter(event);' maxlength="200"/>
                                    <script type="text/javascript">
                                         <% if(intmId == 29) { %>
                                         document.getElementById('location').setAttribute('placeholder', 'राज्य, शहर, पता, देश के नाम से खोजें');
                                         <% } else { %>
                                         document.getElementById('location').setAttribute('placeholder', 'राज्य या शहर का नाम अथवा पता डालकर खोजें');
                                             <% } %>
                                    </script>
                                    </span>
                                </div>
                                <% if(intmId == 1 || intmId == 2 || intmId == 3 || intmId == 26 || intmId == 30 || intmId == 31 || intmId == 32) { %>
                                <div class="two-column two-column-intermediaries sm-two-column bottom_space2 search-inter small-two-column">
                                    <span class="kp-dropcap lable_font">एक्सचेंज का नाम</span>
                                    <span class="colan">:</span>
                                    <span class="lable_text">
                                        <html:select property="exchange" styleClass="f_control">
                                            <html:optionsCollection filter="true" property="exchanges" value="clienttype" label="total">
                                            </html:optionsCollection>
                                        </html:select>
                                    </span>
                                </div>
                                <% }if(intmId == 3 || intmId == 26) { %>
                                <div class="two-column two-column-intermediaries sm-two-column bottom_space2 search-inter small-two-column">
                                    <span class="kp-dropcap lable_font">संबद्ध दलाल / रजिस्ट्रीकरण सं.</span>
                                    <span class="colan">:</span>
                                    <span class="lable_text"><html:text property ="affiliated" styleClass="form_control" onkeypress='javascript: searchGo_OnEnter(event);' maxlength="200"/></span>
                                </div>
                                <% } %>
                            <div class="go_area go-area" style="text-align:center;"><a class="go-search go_search" href="javascript: searchGo();">देखें</a></div>
                            <div class="go_area go-area" style="text-align:center;"><a class="go-search go_search" href="javascript: searchAllIntm();">पूरा रिकॉर्ड दिखाएँ</a></div></div>
                        </div>
                        <% if(desc != null && !desc.equals("")) { %>
                        <div class="org-benchmark">
                            <h4 style="padding-bottom:10px;"><%= desc %></h4>
                        </div>
                        <% } %>
                        <div id="ajax_cat">
<%
                            int fpiCount = count;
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
                            if (nextCount == 0 && fpiCount > recordsperpage)
                            {
                                next = "<li><a href=\"javascript: searchFormFpi('n','-1')\" title='Next'><i class='fa'>";
                                nextclose = "</i></a></li>";
                            }
                            else if (nextCount > 0 && fpiCount >
                                ((nextCount*recordsperpage) + recordsperpage))
                            {
                                next = "<li><a href=\"javascript: searchFormFpi('n','-1')\" title='Next'><i class='fa'>";
                                nextclose = "</i></a></li>";
                                prev = "<li><a href=\"javascript: searchFormFpi('p','-1')\" title='Prev'><i class='fa fa-angle-left'>";
                                prevclose = "</i></a></li>";
                            }
                            else if (nextCount > 0 && fpiCount <=
                                ((nextCount*recordsperpage) + recordsperpage))
                            {
                                prev = "<li><a href=\"javascript: searchFormFpi('p','-1')\" title='Prev'><i class='fa fa-angle-left'>";
                                prevclose = "</i></a></li>";
                                last = fpiCount;
                            }
                            else
                            {
                                recordsperpage = fpiCount;
                            }
                        }
                        else
                        {
                            recordsperpage = fpiCount;
                        }
                        int test = nextCount;
                        int noOfPages = 1;
                        if (recordsperpage > 0)
                        {
                            noOfPages = fpiCount / recordsperpage;
                            if (fpiCount % recordsperpage > 0)
                                noOfPages += 1;
                        }
                        if(total > 0)
                        {
%>
                            <div class="pagination">
                                <div class="pagination_inner">
                                    <p><%=fpiCount%> रिकॉर्ड में से <%= nextCount * recordsperpage + 1%> से <%= last > 0 ? last : nextCount * recordsperpage + recordsperpage%> तक</p>
                                </div>
                                <div class="pagination_outer" role="navigation" aria-label="पृष्ठ संख्या">
                                    <ul>
                                        <% if(noOfPages > 1 && CurrPageNo != 1) {  %>
                                        <li><a href="javascript: searchFormFpi('n', '0');" title="First" aria-label="पहला पृष्ठ"><i class="fa fa-angle-double-left"></i></a></li>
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
                                                    <li><a href="javascript: searchFormFpi('n', '<%=ii%>');" aria-label="पृष्ठ <%= ii+1 %>"><%= ii+1 %></a></li>
<%
                                                }
                                            }
                                        }
%>
                                        <%=next%><%=nextclose%>
                                        <% if (noOfPages > 1 && CurrPageNo != noOfPages) { %>
                                        <li class=""><a href="javascript: searchFormFpi('n','<%=(noOfPages  - 1)%>');" title="Last" aria-label="अंतिम पृष्ठ"><i class="fa fa-angle-double-right"></i></a></li>
                                        <% } %>
                                    </ul>
                                </div>
                            </div><br/><br/>
<%
                            if(type == 1)
                            {
                                if(total > 0)
                                {
                                    OtherInfo info = null;
                                    String tileClass, filename;
                                    for(int i=0; i < total; i++)
                                    {
                                        info = (OtherInfo)fpiList.get(i);
                                        if(info != null)
                                        {
                                            if(i%2 == 0)
                                                tileClass = "card-table-left";
                                            else
                                                tileClass = "card-table-left right";
                                            filename = info.getFilename() != null ? info.getFilename() : "";
                                            if(!filename.equals(""))
                                                filename = view_intm_path + filename;
%>
                                            <div class="fixed-table-body card-table">
                                                <div class="<%= tileClass %>">
                                                    <%if(info.getName()!= null && !info.getName().equals("")) { %>
                                                        <div class="card-view"><div class="title"><span>नाम</span></div><div class="value varun-text"><span><%= info.getName() %></span></div></div>
                                                    <% } %>
                                                    <%if(info.getTradename()!= null && !info.getTradename().equals("")) { %>
                                                        <div class="card-view"><div class="title"><span>ट्रेड नाम</span></div><div class="value varun-text"><span><%= info.getTradename() %></span></div></div>
                                                    <% } %>
                                                    <%if(info.getFiiname()!= null && !info.getFiiname().equals("")) { %>
                                                        <div class="card-view"><div class="title"><span>एफआईआई का नाम</span></div><div class="value varun-text"><span><%= info.getFiiname() %></span></div></div>
                                                    <% } %>
                                                    <%if(info.getRegNo()!= null && !info.getRegNo().equals("")) { %>
                                                        <div class="card-view"><div class="title"><span>रजिस्ट्रीकरण सं.</span></div><div class="value"><span><%= info.getRegNo() %></span></div></div>
                                                    <% } %>
                                                    <%if(info.getModel()!= null && !info.getModel().equals("")) { 
                                                            if(info.getIntmId() == 47) {
                                                    %>
                                                        <div class="card-view"><div class="title"><span>मॉडल</span></div><div class="value"><span><%= info.getModel() %></span></div></div>
                                                    <%      }
                                                        }
                                                    %>   
                                                    <%if(info.getEmail()!= null && !info.getEmail().equals("")) { %>
                                                        <div class="card-view"><div class="title"><span>ईमेल</span></div><div class="value"><span><%= info.getEmail() %></span></div></div>
                                                    <% } %>
                                                    <%if(info.getMobNo()!= null && !info.getMobNo().equals("")) { %>
                                                        <div class="card-view"><div class="title"><span>मोबाइल सं.</span></div><div class="value"><span><%= info.getMobNo() %></span></div></div>
                                                    <% } %>
                                                    <%if(info.getPhone()!= null && !info.getPhone().equals("")) { %>
                                                        <div class="card-view"><div class="title"><span>दूरभाष</span></div><div class="value"><span><%= info.getPhone() %></span></div></div>
                                                    <% } %>
                                                    <%if(info.getFax()!= null && !info.getFax().equals("")) { %>
                                                        <div class="card-view"><div class="title"><span>फैक्स नं.</span></div><div class="value"><span><%= info.getFax() %></span></div></div>
                                                    <% } %>
                                                    <%if(info.getAddress()!= null && !info.getAddress().equals("")) { %>
                                                        <div class="card-view"><div class="title"><span>पता</span></div><div class="value"><span><%= info.getAddress() %></span></div></div>
                                                    <% } %>
                                                    <%if(info.getContPer()!= null && !info.getContPer().equals("")) { %>
                                                        <div class="card-view"><div class="title"><span>संपर्क व्यक्ति</span></div><div class="value"><span><%= info.getContPer() %></span></div></div>
                                                    <% } %>
                                                    <%if(info.getCrsp_address()!= null && !info.getCrsp_address().equals("")) { %>
                                                    <%
                                                        if(info.getIntmId() == 29){
                                                    %>
                                                               <div class="card-view" style="display:none;"><div class="title"><span>पत्राचार का पता</span></div><div class="value"><span><%= info.getCrsp_address() %></span></div></div>
                                                    <%
                                                           }
                                                            else{
                                                    %>
                                                               <div class="card-view" style=""><div class="title"><span>पत्राचार का पता</span></div><div class="value"><span><%= info.getCrsp_address() %></span></div></div>
                                                    <%
                                                            }
                                                        }
                                                    %>
                                                    <%if(info.getCrsp_email()!= null && !info.getCrsp_email().equals("")) { %>
                                                        <div class="card-view"><div class="title"><span>पत्राचार ईमेल</span></div><div class="value"><span><%= info.getCrsp_email() %></span></div></div>
                                                    <% } %>
                                                    <%if(info.getCrsp_phone()!= null && !info.getCrsp_phone().equals("")) { %>
                                                        <div class="card-view"><div class="title"><span>पत्राचार टेलीफोन</span></div><div class="value"><span><%= info.getCrsp_phone() %></span></div></div>
                                                    <% } %>
                                                    <%if(info.getCrsp_fax()!= null && !info.getCrsp_fax().equals("")) { %>
                                                        <div class="card-view"><div class="title"><span>पत्राचार फैक्स</span></div><div class="value"><span><%= info.getCrsp_fax() %></span></div></div>
<%
                                                    }
                                                    if(info.getIntmId() == 27)
                                                    {
%>
                                                        <div class="card-view"><div class="title"><span>मान्यता अवधि</span></div><div class="value"><span>बोर्ड द्वारा निलंबित या रद्द किए जाने तक मान्य</span></div></div>
<%
                                                    }
                                                    else if(info.getIntmId() == 22){

                                                    if((info.getValidFrom()!= null && !info.getValidFrom().equals("")) || (info.getValidTo()!= null && !info.getValidTo().equals(""))) { 
%>
                                                        <div class="card-view"><div class="title"><span><%if((info.getValidFrom()!= null && !info.getValidFrom().equals(""))) { %> सूचीबद्धता अवधि <% } else { %> तक सूचीबद्ध <% } %></span></div><div class="value"><span><%= info.getValidFrom()!= null && !info.getValidFrom().equals("") ? info.getValidFrom()+" - " : "" %><%= info.getValidTo()!= null && !info.getValidTo().equals("") ? info.getValidTo() : "Perpetual" %></span></div></div>
                                                        
                                                    <% } %>    

<%                                                  }
                                                    else
                                                    {
%>
                                                    <%if((info.getValidFrom()!= null && !info.getValidFrom().equals("")) || (info.getValidTo()!= null && !info.getValidTo().equals(""))) { %>
                                                        <div class="card-view"><div class="title"><span><%if((info.getValidFrom()!= null && !info.getValidFrom().equals(""))) { %> मान्यता अवधि <% } else { %> Valid Upto <% } %></span></div><div class="value"><span><%= info.getValidFrom()!= null && !info.getValidFrom().equals("") ? info.getValidFrom()+" - " : "" %><%= info.getValidTo()!= null && !info.getValidTo().equals("") ? info.getValidTo() : "Perpetual" %></span></div></div>
                                                    <% } %>
<%
                                                    }
%>
                                                    <%if(info.getExchangename()!= null && !info.getExchangename().equals("")) { %>
                                                        <div class="card-view"><div class="title"><span>एक्सचेंज का नाम</span></div><div class="value"><span><%= info.getExchangename() %></span></div></div>
                                                    <% } %>
                                                    <%if(info.getAffiliate()!= null && !info.getAffiliate().equals("")) { %>
                                                        <div class="card-view"><div class="title"><span>संबद्ध दलाल</span></div><div class="value"><span><%= info.getAffiliate() %></span></div></div>
                                                    <% } %>
                                                    <%--
                                                    <%if(info.getRecregno()!= null && !info.getRecregno().equals("")) { %>
                                                        <div class="card-view"><div class="title"><span>संबद्ध दलाल की रजिस्ट्रीकरण सं.</span></div><div class="value"><span><%= info.getRecregno() %></span></div></div>
                                                    <% } %>
                                                    --%>
                                                    <%if(info.getCountry()!= null && !info.getCountry().equals("")) { %>
                                                        <div class="card-view"><div class="title"><span>देश का नाम</span></div><div class="value"><span><%= info.getCountry() %></span></div></div>
                                                    <% } %>
                                                    <%if(info.getOfficename()!= null && !info.getOfficename().equals("")) { %>
                                                        <div class="card-view"><div class="title"><span>कार्यालय का नाम</span></div><div class="value"><span><%= info.getOfficename() %></span></div></div>
                                                    <% } %>
                                                    <%--
                                                    <%if(!filename .equals("")) { %>
                                                        <div class="card-view"><div class="title"><span>शाखाओं</span></div><div class="value"><span><a href="<%=filename%>">Download File</a></span></div></div>
                                                    <% } %>
                                                    --%>
                                                </div>
                                            </div>
<%
                                        }
                                    }
                                }
                            }
                            else if(type == 2)
                            {
%>
                                <div class="table-scrollable scroll-table table-scrollable-borderless" style="width:100%;">
                                    <table class="table table-striped table-hover reco-table fpi-table" width="100%" style="width:100%;">
                                        <thead>
                                            <tr>
                                                <th width="6%">क्र.सं.</th>
                                                <th width="20%">नाम</th>
                                                <%--<% if(intmId == 35 || intmId == 34 || intmId == 40 || intmId == 41 || intmId == 44 || intmId == 45) {%>--%>
                                                <% if(intmId == 40 || intmId == 41 || intmId == 44 || intmId == 45) {%>
                                                    <th width="20%">शाखाओं</th>
                                                <% } else if(intmId == 43) { %>
                                                    <th width="15%">सँभालना</th>
                                                <% } else if(intmId != 4 && intmId != 34 && intmId != 35){ %>
                                                <th width="12%">रजिस्ट्रीकरण संख्या</th>
                                                <th width="15%">मान्यता अवधि</th>
                                                <th width="10%">श्रेणी</th>
                                                <th width="37%">पता</th>
                                                <%}%>
                                            </tr>
                                        </thead>
                                        <tbody>
<%
                                if(total > 0)
                                {
                                    OtherInfo info = null;
                                    String lineClass = "", filename;
                                    for(int i=0; i < total; i++)
                                    {
                                        info = (OtherInfo)fpiList.get(i);
                                        if(info != null)
                                        {
                                            if(i%2 == 0)
                                                lineClass = "highlight-counter";
                                            else
                                                lineClass = "highlight-counter-1";
                                            filename = info.getFilename() != null ? info.getFilename() : "";
                                            if(!filename.equals(""))
                                                filename = view_intm_path + filename;
%>                                    
                                            <tr>
                                                <td><%= (i+1) %></td>
                                                <td class="highlight-reco"> 
                                                    <div class="<%= lineClass %>"></div><a class="recognised-count"><%= info.getName()!= null ? info.getName() : "" %></a>
                                                </td>
                                                <%--<% if(intmId == 35 || intmId == 34 || intmId == 40 || intmId == 41 || intmId == 44 || intmId == 45) {%>--%>
                                                <% if(intmId == 40 || intmId == 41 || intmId == 44 || intmId == 45) {%>
                                                <%if(!filename .equals("")) { %>
                                                       <td><a href="<%=filename%>">फ़ाइल डाउनलोड करें</a></td>
                                                    <% } %>
                                                <% } else if(intmId == 43) { %>
                                                    <td><%= info.getTradename()!= null ? info.getTradename() : "" %></td>
                                                <% } else if(intmId != 4 && intmId != 34 && intmId != 35) { %>
                                                <td><%= info.getRegNo()!= null ? info.getRegNo() : "" %></td>
                                                <td><%if((info.getValidFrom()!= null && !info.getValidFrom().equals("")) || (info.getValidTo()!= null && !info.getValidTo().equals(""))) { %><%= info.getValidFrom()!= null ? info.getValidFrom() : "NA" %> - <%= info.getValidTo()!= null && !info.getValidTo().equals("") ? info.getValidTo() : "Perpetual" %><% } %></td>
                                                <td><%= info.getCatgName()!= null ? info.getCatgName() : "" %></td>
                                                <td>
                                                    <%= info.getAddress()!= null ? info.getAddress()+"<br/>" : "" %>
                                                    <%= info.getPhone()!= null && !info.getPhone().equals("") ? "Tel: "+info.getPhone()+"<br/>" : "" %>
                                                    <%= info.getEmail()!= null && !info.getEmail().equals("") ? "Email: "+info.getEmail() : "" %>
                                                    <% if(info.getCrsp_address()!= null && !info.getCrsp_address().equals("")) { %>
                                                        <br/><%= info.getContPer() != null && !info.getContPer().equals("") ? "Contact Person : "+info.getContPer()+"<br/>" : "" %>
                                                        <b>Correspondence Address : </b><%= info.getCrsp_address() %><br/>
                                                        <%= info.getCrsp_phone() != null && !info.getCrsp_phone().equals("") ? "Tel: "+info.getCrsp_phone()+"<br/>" : "" %>
                                                        <%= info.getCrsp_email() != null && !info.getCrsp_email().equals("") ? "Email: "+info.getCrsp_email() : "" %>
                                                    <% } %>
                                                </td>
                                                <% } %>
                                            </tr>
<%
                                        }
                                    }
                                }
%>                                            
                                        </tbody>
                                    </table>
                                </div>
<%
                            }
%>
                            
                            <div class="pagination">
                                <div class="pagination_inner">
                                    <p><%=fpiCount%> रिकॉर्ड में से <%= nextCount * recordsperpage + 1%> से <%= last > 0 ? last : nextCount * recordsperpage + recordsperpage%> तक</p>
                                </div>
                                <div class="pagination_outer" role="navigation" aria-label="पृष्ठ संख्या"><br/>
                                    <ul>
                                        <% if (noOfPages > 1 && CurrPageNo != 1) {%>
                                        <li><a href="javascript: searchFormFpi('n', '0');" title="First" aria-label="पहला पृष्ठ"><i class="fa fa-angle-double-left"></i></a></li>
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
                                    <li><a href="javascript: searchFormFpi('n', '<%=ii%>');" aria-label="पृष्ठ <%= ii + 1%>"><%= ii + 1%></a></li>
                                    <%
                                                }
                                            }
                                        }
                                    %>
                                    <%=next%><%=nextclose%>
                                    <% if (noOfPages > 1 && CurrPageNo != noOfPages) {%>
                                    <li class=""><a href="javascript: searchFormFpi('n','<%=(noOfPages - 1)%>');" title="Last" aria-label="अंतिम पृष्ठ"><i class="fa fa-angle-double-right"></i></a></li>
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
                            <iframe id="iframe" class="tender_pdf" frameborder="0"></iframe>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <%@include file ="../logindiv.jsp"%>
        <script type='text/javascript' src="<%=websitePathcommon%>js/jquery-2.2.4.min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/jquery.min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/b_min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/webslidemenu1.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/jquery-1.7.1.min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/sticky.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/custom.js"></script>        
        <script type='text/javascript' src="<%=websitePathcommon%>js/date_picker1.js"></script>
        <script type='text/javascript' src="<%=websitePathcommon%>js/date_picker2.js"></script>
        <script type='text/javascript' src="<%=websitePathcommon%>js/front-end.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/asc/jquery.min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/asc/bootstrap.min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/asc/jquery.slimscroll.min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/jquery.waypoints.min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/jquery.counterup.min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/asc/app.min.js"></script>        
        <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/emailtofriend.js"></script>
        <script type='text/javascript' src="<%=websitePath%>js/commonsite.js"></script>
		<script type='text/javascript' src="<%=websitePathcommon%>js/common.js"></script>
                <%--<script type='text/javascript' src="<%=websitePath%>js/other.js"></script>--%>
		<script type='text/javascript' src="/sebiweb/js/other.js"></script>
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
finally
{
    request.removeAttribute("RECG_INTM_LIST");
}
%>
</html>