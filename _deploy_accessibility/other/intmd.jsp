<%@page language="java"%>
<%@page import="java.util.ArrayList"%>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="com.web.sebiweb.other.OtherInfo" %>
<jsp:useBean id="other" class="com.web.sebiweb.other.Other" scope="page"/>
<!DOCTYPE html>
<html lang="en">
    <%
        try {
            ArrayList fpiList = new ArrayList();
            int count = 0, type = 1, intmId = 0;
            String dateTime = "", title = "", desc = "";
            if (session.getAttribute("INTM_DETAIL") != null) {
                OtherInfo intmInfo = (OtherInfo) session.getAttribute("INTM_DETAIL");
                if (intmInfo != null) {
                    intmId = intmInfo.getIntmId();
                    type = intmInfo.getType();
                    dateTime = intmInfo.getDate() != null ? intmInfo.getDate() : "";
                    desc = "";//intmInfo.getDesc() && !intmInfo.getDesc().equals("") != null ? "<strong>Note: </strong>"+intmInfo.getDesc() : "";
                    desc += !desc.equals("") ? (!dateTime.equals("") ? " (Registered intermediaries as on date " + dateTime + ")" : "") : (!dateTime.equals("") ? dateTime : "");
                    title = intmInfo.getTitle() != null ? intmInfo.getTitle() : "";
                }
            }
            if (session.getAttribute("FPI_LIST") != null) {
                fpiList = (ArrayList) session.getAttribute("FPI_LIST");
            }
            int recordsperpage = other.getCount();
            if (session.getAttribute("COUNT_LIST") != null) {
                count = Integer.parseInt((String) session.getAttribute("COUNT_LIST"));
            }
            int pageSize = count / recordsperpage;
            if (count % recordsperpage > 0) {
                pageSize = pageSize + 1;
            }
            int total = fpiList.size();
            int showsizelist = other.getCountList("show_size_list");
            int CurrPageNo = 1;
            String websitePath = other.getMainPath("website_path");
            String view_intm_path = other.getMainPath("view_intm_path");
    %>
    <head>
        <meta charset="utf-8" />
        <meta name="lang" content="en" />
        <%@page pageEncoding="UTF-8" %>
        <title>SEBI | Details of Cancelled/Surrendered/Expired/Suspended Intermediaries</title>
        <meta name="title" content = "SEBI | Entities Registered with SEBI & Permitted to Send Stock Tips using Bulk SMS" />
        <meta name="description" content = "Securities and Exchange Board of India is made for protect the interests of investors in securities and to promote the development of, and to regulate the securities market and for matters connected therewith or incidental thereto" />
        <meta name="keywords" content = "Securities and Exchange Board of India, SEBI" />
        <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
        <link rel="shortcut icon" href="<%=websitePath%>images/icons/sebi-icon.png" type="text/css" media="all" />
        <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
        <meta content="width=device-width, initial-scale=1" name="viewport" />
        <link rel="stylesheet" href="<%=websitePath%>fonts/fonts.css" type="text/css">
        <link rel="stylesheet" href="<%=websitePath%>css/date_picker2.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePath%>css/reset.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePath%>css/style.css" type="text/css" media="all" />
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
        <script type='text/javascript' src="<%=websitePath%>js/commonsite.js"></script>
        <script type='text/javascript' src="<%=websitePath%>js/common.js"></script>
        <script type='text/javascript' src="../js/other.js"></script>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
    <body id="mainContainer">
        <html:form action="/other/OtherAction.do" onsubmit="return false;" styleClass="form-horizontal">
            <%@include file ="../header.jsp"%>
            <input type="hidden" name="typeId"/>
            <input type="hidden" id="curr_alp" name="curr_alp"/>
            <input type="hidden" name="mno" value="43"/>             
            <!--header-->
            <div class="wrapper clearfix" id="main-content" role="main">
                <div class="two-forth">
                    <nav class="cfc-main-header" aria-label="Breadcrumb">
                        <ol class="cfc-breadcrumb">
                            <li> <a href="<%=websitePath%>index.html" title="Go to Home Page">Home</a> </li>
                            <li>&raquo;</li>
                            <li><a href="<%=websitePath%>intermediaries.html" title="Intermediaries / Market Infrastructure Institutions">Intermediaries / Market Infrastructure Institutions</a> </li>
                            <li>&raquo;</li>
                            <li><a class="active_page" title="Details of Cancelled/Surrendered/Expired/Suspended Intermediaries">Details of Cancelled/Surrendered/Expired/Suspended Intermediaries</a></li>

                        </ol>
                    </nav>
                    <div id="member-wrapper" class="clearfix" style="background-color:#fff;">
                        <section class="inner-box clearfix">
                            <h1>Details of Cancelled/Surrendered/Expired/Suspended Intermediaries
                            </h1>
                            <div class="social-share-btn" id="nonprintableArea">
                                <script type="text/javascript" src="<%=websitePath%>js/shareentry.js"></script>
                            </div>

                            <div class="main_section mirsd-section">
                                <h3 class="title_name">
                                    <a class="arrows font-green accordion_up user_module search-btn" href="javascript:expand_collapse_search('2');" role="button" aria-expanded="true" aria-controls="2">
                                        <span class="font-green panel-title">Search</span>
                                        <span id="2_search" aria-hidden="true">▼</span>
                                    </a>
                                </h3>
                                <div id="2" class="committee-search">
                                    <div class="portlet-body util-btn-margin-bottom-5 bottom_space2">
                                        <div class="clearfix">
                                            <a href="javascript: searchFormFpiAlp2('A1');" id="A1" class="btn default-button a-z">0-9</a>
                                            <a href="javascript: searchFormFpiAlp2('A');" id="A" class="btn default-button a-z">A</a>
                                            <a href="javascript: searchFormFpiAlp2('B');" id="B" class="btn default-button a-z"> B</a>
                                            <a href="javascript: searchFormFpiAlp2('C');" id="C" class="btn default-button a-z"> C</a>
                                            <a href="javascript: searchFormFpiAlp2('D');" id="D" class="btn default-button a-z"> D </a>
                                            <a href="javascript: searchFormFpiAlp2('E');" id="E" class="btn default-button a-z"> E </a>
                                            <a href="javascript: searchFormFpiAlp2('F');" id="F" class="btn default-button a-z"> F </a>
                                            <a href="javascript: searchFormFpiAlp2('G');" id="G" class="btn default-button a-z"> G</a>
                                            <a href="javascript: searchFormFpiAlp2('H');" id="H" class="btn default-button a-z">H</a>
                                            <a href="javascript: searchFormFpiAlp2('I');" id="I" class="btn default-button a-z"> I</a>
                                            <a href="javascript: searchFormFpiAlp2('J');" id="J" class="btn default-button a-z"> J</a>
                                            <a href="javascript: searchFormFpiAlp2('K');" id="K" class="btn default-button a-z"> K </a>
                                            <a href="javascript: searchFormFpiAlp2('L');" id="L" class="btn default-button a-z"> L </a>
                                            <a href="javascript: searchFormFpiAlp2('M');" id="M" class="btn default-button a-z"> M </a>
                                            <a href="javascript: searchFormFpiAlp2('N');" id="N" class="btn default-button a-z"> N</a>
                                            <a href="javascript: searchFormFpiAlp2('O');" id="O" class="btn default-button a-z">O</a>
                                            <a href="javascript: searchFormFpiAlp2('P');" id="P" class="btn default-button a-z"> P</a>
                                            <a href="javascript: searchFormFpiAlp2('Q');" id="Q" class="btn default-button a-z"> Q</a>
                                            <a href="javascript: searchFormFpiAlp2('R');" id="R" class="btn default-button a-z"> R </a>
                                            <a href="javascript: searchFormFpiAlp2('S');" id="S" class="btn default-button a-z"> S </a>
                                            <a href="javascript: searchFormFpiAlp2('T');" id="T" class="btn default-button a-z"> T </a>
                                            <a href="javascript: searchFormFpiAlp2('U');" id="U" class="btn default-button a-z"> U</a>
                                            <a href="javascript: searchFormFpiAlp2('V');" id="V" class="btn default-button a-z"> V</a>
                                            <a href="javascript: searchFormFpiAlp2('W');" id="W" class="btn default-button a-z"> W</a>
                                            <a href="javascript: searchFormFpiAlp2('X');" id="X" class="btn default-button a-z"> X </a>
                                            <a href="javascript: searchFormFpiAlp2('Y');" id="Y" class="btn default-button a-z"> Y </a>
                                            <a href="javascript: searchFormFpiAlp2('Z');" id="Z" class="btn default-button a-z"> Z </a>
                                        </div>
                                    </div>

                                    <div class="two-column two-column-intermediaries sm-two-column bottom_space2 search-inter small-two-column">
                                        <span class="kp-dropcap lable_font">Intemediary</span>
                                        <span class="colan">:</span>
                                        <span class="lable_text">
                                            <html:select property="intmId" styleId="intmId" styleClass="f_control" onchange="javascript:showotherfield()">
                                                <html:option value="-1">-- Select Intermediary --</html:option>
                                                <html:option value="13">Investment Advisors</html:option>
                                                <html:option value="14">Research Analyst</html:option>
                                                <html:option value="33">Portfolio Managers</html:option>
                                                <html:option value="16">Alternative Investment Funds</html:option>
                                                <html:option value="21">Venture Capital Funds</html:option>
                                            </html:select>
                                        </span>
                                    </div>
                                    <div class="two-column two-column-intermediaries sm-two-column bottom_space2 search-inter small-two-column">
                                        <span class="kp-dropcap lable_font">Status</span>
                                        <span class="colan">:</span>
                                        <span class="lable_text">
                                            <html:select property="regStatus" styleId="regStatus" styleClass="f_control" onchange="javascript:showotherfield()">
                                                <html:option value="">-- Select status --</html:option>
                                                <html:option value="Surrendered">Surrendered</html:option>
                                                <html:option value="Expired">Expired</html:option>
                                                <html:option value="Suspended">Suspended</html:option>
                                                <html:option value="Cancelled">Cancelled</html:option>
                                            </html:select>
                                        </span>
                                    </div>
                                    <div class="two-column two-column-intermediaries sm-two-column bottom_space2 search-inter small-two-column">
                                        <span class="kp-dropcap lable_font">Name / Trade Name</span>
                                        <span class="colan">:</span>
                                        <span class="lable_text"><html:text property ="name" styleClass="form_control" onkeypress='javascript: searchGo2_OnEnter(event);' maxlength="200"/></span>
                                    </div>
                                    <div class="two-column two-column-intermediaries sm-two-column bottom_space2 search-inter small-two-column">
                                        <span class="kp-dropcap lable_font">Registration No.</span>
                                        <span class="colan">:</span>
                                        <span class="lable_text"><html:text property ="regNo" styleClass="form_control" onkeypress='javascript: searchGo2_OnEnter(event);' maxlength="200"/></span>
                                    </div>
                                    <div class="two-column two-column-intermediaries sm-two-column bottom_space2 search-inter small-two-column">
                                        <span class="kp-dropcap lable_font">Contact Person</span>
                                        <span class="colan">:</span>
                                        <span class="lable_text"><html:text property ="contPer" styleClass="form_control" onkeypress='javascript: searchGo2_OnEnter(event);' maxlength="200"/></span>
                                    </div>
                                    <div class="two-column two-column-intermediaries sm-two-column bottom_space2 search-inter small-two-column">
                                        <span class="kp-dropcap lable_font">Email</span>
                                        <span class="colan">:</span>
                                        <span class="lable_text"><html:text property ="email" styleClass="form_control" onkeypress='javascript: searchGo2_OnEnter(event);' maxlength="200"/></span>
                                    </div>
                                    <div class="two-column two-column-intermediaries sm-two-column bottom_space2 search-inter small-two-column">
                                        <span class="kp-dropcap lable_font">Location</span>
                                        <span class="colan">:</span>
                                        <span class="lable_text"><html:text property ="location" styleId="location" styleClass="form_control" onkeypress='javascript: searchGo2_OnEnter(event);' maxlength="200"/>
                                            <script type="text/javascript">
                                                document.getElementById('location').setAttribute('placeholder', 'Search by State,City,Address');
                                            </script>
                                        </span>
                                    </div>
                                    <%-- <% if(intmId == 1 || intmId == 2 || intmId == 3 || intmId == 26 || intmId == 30 || intmId == 31 || intmId == 32) { %> --%>
                                    <div class="two-column two-column-intermediaries sm-two-column bottom_space2 search-inter small-two-column" id="sdid1" style="display:none;">
                                        <span class="kp-dropcap lable_font">Exchange Name</span>
                                        <span class="colan">:</span>
                                        <span class="lable_text">
                                            <html:select property="exchange" styleClass="f_control">
                                                <html:optionsCollection filter="true" property="exchanges" value="clienttype" label="total">
                                                </html:optionsCollection>
                                            </html:select>
                                            <%-- <html:text property ="exchange" styleClass="form_control" maxlength="200"/> --%>
                                        </span>
                                    </div>
                                    <%--<% }if(intmId == 3 || intmId == 26) { %>--%>
                                    <div class="two-column two-column-intermediaries sm-two-column bottom_space2 search-inter small-two-column" id="sdid2" style="display:none;">
                                        <span class="kp-dropcap lable_font">Affiliated Broker / Reg No.</span>
                                        <span class="colan">:</span>
                                        <span class="lable_text"><html:text property ="affiliated" styleClass="form_control" onkeypress='javascript: searchGo2_OnEnter(event);' maxlength="200"/></span>
                                    </div>
                                    <%--<% } %>--%>
                                    <div class="go_area go-area" style="text-align:center;"><a class="go-search go_search" href="javascript: searchGo2();">GO</a></div>
                                    <div class="go_area go-area" style="text-align:center;"><a class="go-search go_search" href="javascript: searchAllIntm2();">Show All Records</a></div></div>
                            </div>
                            <% if (desc != null && !desc.equals("")) {%>
                            <div class="org-benchmark">
                                <h4 style="padding-bottom:10px;"><%= desc%></h4>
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
                                    if (session.getAttribute("NEXTVALUE") != null) {
                                        CurrPageNo = Integer.parseInt((String) session.getAttribute("NEXTVALUE"));
                                        nextCount = CurrPageNo - 1;
                                %>
                                <input type="hidden" name="nextValue" value="<%=CurrPageNo%>">
                                <%
                                        if (nextCount == 0 && fpiCount > recordsperpage) {
                                            next = "<li><a href=\"javascript: searchFormFpi2('n','-1')\" title='Next'><i class='fa'>";
                                            nextclose = "</i></a></li>";
                                        } else if (nextCount > 0 && fpiCount
                                                > ((nextCount * recordsperpage) + recordsperpage)) {
                                            next = "<li><a href=\"javascript: searchFormFpi2('n','-1')\" title='Next'><i class='fa'>";
                                            nextclose = "</i></a></li>";
                                            prev = "<li><a href=\"javascript: searchFormFpi2('p','-1')\" title='Prev'><i class='fa fa-angle-left'>";
                                            prevclose = "</i></a></li>";
                                        } else if (nextCount > 0 && fpiCount
                                                <= ((nextCount * recordsperpage) + recordsperpage)) {
                                            prev = "<li><a href=\"javascript: searchFormFpi2('p','-1')\" title='Prev'><i class='fa fa-angle-left'>";
                                            prevclose = "</i></a></li>";
                                            last = fpiCount;
                                        } else {
                                            recordsperpage = fpiCount;
                                        }
                                    } else {
                                        recordsperpage = fpiCount;
                                    }
                                    int test = nextCount;
                                    int noOfPages = 1;
                                    if (recordsperpage > 0) {
                                        noOfPages = fpiCount / recordsperpage;
                                        if (fpiCount % recordsperpage > 0) {
                                            noOfPages += 1;
                                        }
                                    }
                                    if (total > 0) {
                                %>
                                <div class="pagination">
                                    <div class="pagination_inner">
                                        <p><%= nextCount * recordsperpage + 1%> to <%= last > 0 ? last : nextCount * recordsperpage + recordsperpage%> of <%=fpiCount%> records</p>
                                    </div>
                                    <div class="pagination_outer" role="navigation" aria-label="Pagination">
                                        <ul>
                                            <% if (noOfPages > 1 && CurrPageNo != 1) {  %>
                                            <li><a href="javascript: searchFormFpi2('n', '0');" title="First" aria-label="First page"><i class="fa fa-angle-double-left"></i></a></li>
                                                    <% }%>
                                                    <%= prev%><%= prevclose%>
                                                    <%
                                                        int a1 = test - showsizelist;
                                                        int a2 = test + showsizelist;
                                                        for (int ii = a1; ii <= a2; ii++) {
                                                            if (ii >= 0 && ii < noOfPages) {
                                                                if (ii == test) {
                                                    %>
                                            <li><a class="active" href="#" aria-current="page" aria-label="Page <%=ii + 1%>"><%=ii + 1%></a></li>
                                                <%
                                                } else {
                                                %>
                                            <li><a href="javascript: searchFormFpi2('n', '<%=ii%>');" aria-label="Page <%= ii + 1%>"><%= ii + 1%></a></li>
                                                <%
                                                            }
                                                        }
                                                    }
                                                %>
                                                <%=next%><%=nextclose%>
                                                <% if (noOfPages > 1 && CurrPageNo != noOfPages) {%>
                                            <li class=""><a href="javascript: searchFormFpi2('n','<%=(noOfPages - 1)%>');" title="Last" aria-label="Last page"><i class="fa fa-angle-double-right"></i></a></li>
                                                    <% } %>
                                        </ul>
                                    </div>
                                </div><br/><br/>
                                <%
                                    //   if(type == 1)
                                    //  {
                                    if (total > 0) {
                                        OtherInfo info = null;
                                        String tileClass, filename;
                                        for (int i = 0; i < total; i++) {
                                            info = (OtherInfo) fpiList.get(i);
                                            if (info != null) {
                                                if (i % 2 == 0) {
                                                    tileClass = "card-table-left";
                                                } else {
                                                    tileClass = "card-table-left right";
                                                }
                                                filename = info.getFilename() != null ? info.getFilename() : "";
                                                if (!filename.equals("")) {
                                                    filename = view_intm_path + filename;
                                                }
                                %>
                                <div class="fixed-table-body card-table">
                                    <div class="<%= tileClass%>">
                                        <%if (info.getName() != null && !info.getName().equals("")) {%>
                                        <div class="card-view"><div class="title"><span>Name</span></div><div class="value varun-text"><span><%= info.getName()%></span></div></div>
                                                    <% } %>
                                                    <%if (info.getTradename() != null && !info.getTradename().equals("")) {%>
                                        <div class="card-view"><div class="title"><span>Trade Name</span></div><div class="value varun-text"><span><%= info.getTradename()%></span></div></div>
                                                    <% } %>
                                                    <%if (info.getFiiname() != null && !info.getFiiname().equals("")) {%>
                                        <div class="card-view"><div class="title"><span>FII Name</span></div><div class="value varun-text"><span><%= info.getFiiname()%></span></div></div>
                                                    <% } %>
                                                    <%if(info.getRegNo()!= null && !info.getRegNo().equals("")) { %>
                                        <div class="card-view"><div class="title"><span>Registration No.</span></div><div class="value"><span><%= info.getRegNo() %></span></div></div>
                                                    <% } %>                                  
                                        <%if (info.getIntmtype() != null && !info.getIntmtype().equals("")) {%>
                                        <div class="card-view"><div class="title"><span>Type</span></div><div class="value"><span><%= info.getIntmtype()%></span></div></div>
                                                    <% } %>
                                                    <%if (info.getEmail() != null && !info.getEmail().equals("")) {%>
                                        <div class="card-view"><div class="title"><span>E-mail</span></div><div class="value"><span><%= info.getEmail()%></span></div></div>
                                                    <% } %>
                                                    <%if (info.getMobNo() != null && !info.getMobNo().equals("")) {%>
                                        <div class="card-view"><div class="title"><span>Mobile No.</span></div><div class="value"><span><%= info.getMobNo()%></span></div></div>
                                                    <% } %>
                                                    <%if (info.getPhone() != null && !info.getPhone().equals("")) {%>
                                        <div class="card-view"><div class="title"><span>Telephone</span></div><div class="value"><span><%= info.getPhone()%></span></div></div>
                                                    <% } %>
                                                    <%if (info.getFax() != null && !info.getFax().equals("")) {%>
                                        <div class="card-view"><div class="title"><span>Fax No.</span></div><div class="value"><span><%= info.getFax()%></span></div></div>
                                                    <% } %>
                                                    <%if (info.getAddress() != null && !info.getAddress().equals("")) {%>
                                        <div class="card-view"><div class="title"><span>Address</span></div><div class="value"><span><%= info.getAddress()%></span></div></div>
                                                    <% } %>
                                                    <%if (info.getRegStatus() != null && !info.getRegStatus().equals("")) {%>
                                        <div class="card-view"><div class="title"><span>Status</span></div><div class="value"><span><%= info.getRegStatus()%></span></div></div>
                                                    <% } %>
                                                    <%if (info.getContPer() != null && !info.getContPer().equals("")) {%>
                                        <div class="card-view"><div class="title"><span>Contact Person</span></div><div class="value"><span><%= info.getContPer()%></span></div></div>
                                                    <% } %>
                                                    <%if (info.getCrsp_address() != null && !info.getCrsp_address().equals("")) {%>
                                        <div class="card-view"><div class="title"><span>Correspondence Address</span></div><div class="value"><span><%= info.getCrsp_address()%></span></div></div>
                                                    <% } %>
                                                    <%if (info.getCrsp_email() != null && !info.getCrsp_email().equals("")) {%>
                                        <div class="card-view"><div class="title"><span>Correspondence E-mail</span></div><div class="value"><span><%= info.getCrsp_email()%></span></div></div>
                                                    <% } %>
                                                    <%if (info.getCrsp_phone() != null && !info.getCrsp_phone().equals("")) {%>
                                        <div class="card-view"><div class="title"><span>Correspondence Telephone</span></div><div class="value"><span><%= info.getCrsp_phone()%></span></div></div>
                                                    <% } %>
                                                    <%if (info.getCrsp_fax() != null && !info.getCrsp_fax().equals("")) {%>
                                        <div class="card-view"><div class="title"><span>Correspondence Fax</span></div><div class="value"><span><%= info.getCrsp_fax()%></span></div></div>
                                                    <% } %>
                                    </div>
                                </div>
                                <%
                                            }
                                        }
                                    }
                                    //  }
                                    //   else if(type == 2)
                                    //   {
                                %>
                                <%--              <div class="table-scrollable scroll-table table-scrollable-borderless" style="width:100%;">
                                                  <table class="table table-striped table-hover reco-table fpi-table" width="100%" style="width:100%;">
                                                      <thead>
                                                          <tr>
                                                              <th width="6%">Sr. No.</th>
                                                              <th width="20%">Name</th>
                                                              <%if(intmId == 35 || intmId == 34 || intmId == 40 || intmId == 41 || intmId == 44 || intmId == 45) {%>
                                                              <th width="20%">Branches</th>
                                                              <% } else if(intmId != 4){%>
                                                              <th width="12%">Reg. No.</th>
                                                              <th width="15%">Validity</th>
                                                              <th width="10%">Category</th>
                                                              <th width="37%">Address</th>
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
                                                              <% if(intmId == 35 || intmId == 34 || intmId == 40 || intmId == 41 || intmId == 44 || intmId == 45) {%>
                                                              <%if(!filename .equals("")) { %>
                                                                     <td><a href="<%=filename%>">Download File</a></td>
                                                                  <% } %>
                                                              <% } else if(intmId != 4) { %>
                                                              <td><%= info.getRegNo()!= null ? info.getRegNo() : "" %></td>
                                                              <td><%= info.getValidFrom()!= null ? info.getValidFrom() : "NA" %> - <%= info.getValidTo()!= null && !info.getValidTo().equals("") ? info.getValidTo() : "NA" %></td>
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
                                              </div>  --%>
                                <%
                                    // }
%>

                                <div class="pagination">
                                    <div class="pagination_inner">
                                        <p><%= nextCount * recordsperpage + 1%> to <%= last > 0 ? last : nextCount * recordsperpage + recordsperpage%> of <%=fpiCount%> records</p>
                                    </div>
                                    <div class="pagination_outer" role="navigation" aria-label="Pagination"><br/>
                                        <ul>
                                            <% if (noOfPages > 1 && CurrPageNo != 1) {%>
                                            <li><a href="javascript: searchFormFpi2('n', '0');" title="First" aria-label="First page"><i class="fa fa-angle-double-left"></i></a></li>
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
                                            <li><a href="javascript: searchFormFpi2('n', '<%=ii%>');" aria-label="Page <%= ii + 1%>"><%= ii + 1%></a></li>
                                                <%
                                                            }
                                                        }
                                                    }
                                                %>
                                                <%=next%><%=nextclose%>
                                                <% if (noOfPages > 1 && CurrPageNo != noOfPages) {%>
                                            <li class=""><a href="javascript: searchFormFpi2('n','<%=(noOfPages - 1)%>');" title="Last" aria-label="Last page"><i class="fa fa-angle-double-right"></i></a></li>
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
            <script type='text/javascript' src="<%=websitePath%>js/jquery-2.2.4.min.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/jquery.min.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/b_min.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/webslidemenu1.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/jquery-1.7.1.min.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/sticky.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/custom.js"></script>
            <script type='text/javascript' src="<%=websitePath%>js/date_picker1.js"></script>
            <script type='text/javascript' src="<%=websitePath%>js/date_picker2.js"></script>
            <script type='text/javascript' src="<%=websitePath%>js/front-end.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/asc/jquery.min.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/asc/bootstrap.min.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/asc/jquery.slimscroll.min.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/jquery.waypoints.min.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/jquery.counterup.min.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/asc/app.min.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
            <script type="text/javascript" src="<%=websitePath%>js/emailtofriend.js"></script>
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
                                                addLoadEvent(chcklogin());
                                                addLoadEvent(getmarquee());
                                                addLoadEvent(function () {
                                                })
            </script>
            <script type="text/javascript">
                $("form").attr('autocomplete', 'off');
            </script>
        </html:form>
    </body>
    <%
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            request.removeAttribute("RECG_INTM_LIST");
        }
    %>
</html>
