<%@page language="java"%>
<%@page import="java.util.ArrayList"%>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<jsp:useBean id="bdao" class="com.web.sebiweb.broker.BrokerDao" scope="page"/>
<%@page import="com.web.sebiweb.broker.BrokerInfo" %>
<!DOCTYPE html>
<html lang="en">
    <%
try
{
        String message = "",message1 = "",marquee="";
        if (request.getAttribute("MESSAGE") != null)
        {
            message = (String)request.getAttribute("MESSAGE");
            request.removeAttribute("MESSAGE");
        }
        if (request.getAttribute("MESSAGE1") != null)
        {
            message1 = (String)request.getAttribute("MESSAGE1");
            request.removeAttribute("MESSAGE1");
        }
        if(request.getAttribute("NOTIFICATION") != null)
            marquee = (String) request.getAttribute("NOTIFICATION");
        String websitePath = bdao.getMainPath("website_path");
        
        ArrayList brokerList = new ArrayList();
        BrokerInfo binfo =  null;
        if(request.getAttribute("BROKER_LIST") != null)
        brokerList = (ArrayList)request.getAttribute("BROKER_LIST");
        
        int total = brokerList.size();
        System.out.println("total  " + total );
%>
    <head>
	<meta charset="utf-8" />
        <meta name="lang" content="en" />
        <%@page pageEncoding="UTF-8" %>
	<title>SEBI | Default / Expelled Stock Broker Details</title>
        <meta name="title" content = "SEBI | Default Broker Details" />
        <meta name="description" content = "Securities and Exchange Board of India is made for protect the interests of investors in securities and to promote the development of, and to regulate the securities market and for matters connected therewith or incidental thereto" />
        <meta name="keywords" content = "Securities and Exchange Board of India, SEBI" />
        <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1" />
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
        <link rel="shortcut icon" href="<%=websitePath%>images/icons/sebi-icon.png" type="text/css" media="all" />
        <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
        <meta content="width=device-width, initial-scale=1" name="viewport" />
        <link rel="stylesheet" href="<%=websitePath%>fonts/fonts.css" type="text/css">
        <link rel="stylesheet" href="<%=websitePath%>css/reset.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePath%>css/style.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePath%>css/modal.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePath%>css/webslidemenu.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePath%>css/responsive.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePath%>css/bootstrap.min1.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePath%>css/components.min1.css" type="text/css" media="all" />
        <link rel="stylesheet" href="<%=websitePath%>css/layout.min.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/common.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/commonsite.js"></script>
        <script type="text/javascript" src="../js/default_broker.js"></script>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
    <body id="mainContainer">
    <html:form action="/broker/BrokerAction.do" onsubmit="return false;" styleClass="form-horizontal">
	<%@include file ="../header.jsp"%>
        <%--<html:hidden property="type"/>--%>
        <!--header-->
            <div class="wrapper clearfix" id="main-content" role="main">
                <div class="two-forth">
                    <nav class="cfc-main-header" aria-label="Breadcrumb">
			<ol class="cfc-breadcrumb">
                            <li> <a href="<%=websitePath%>index.html" title="Go to Home Page">Home</a> </li>
                            <li>&raquo;</li>
                            <li><a href="<%=websitePath%>intermediaries.html" title="Intermediaries / Market Infrastructure Institutions">Intermediaries / Market Infrastructure Institutions</a> </li>
                            <li>&raquo;</li>
                            <li class="active_page">Default / Expelled Stock Brokers</li>
			</ol>
                    </nav>
                    <div id="member-wrapper" class="clearfix" style="background-color:#fff;">
			<section class="inner-box clearfix">
                            <h1>Default / Expelled Stock Brokers
                            </h1>
                            <div class="social-share-btn" id="nonprintableArea">
                                <script type="text/javascript" src="<%=websitePath%>js/sharenew.js"></script>
                            </div>
                                
                            <div class="main_section mirsd-section">
                                <h3 class="title_name">
                                <a class="arrows font-green accordion_up user_module search-btn" href="javascript:expand_collapse_search('2');" role="button" aria-expanded="true" aria-controls="2">
                                    <span class="font-green panel-title">Search any Default / Expelled Stock Brokers</span>
                                    <span id="2_search" aria-hidden="true">▼</span>
                                </a>
                                </h3>
                                <div id="2" class="committee-search">
                                    <div class="search_area circulars-search">
                                        <input class="search_keyword" name="search" placeholder="Search by Broker Name, Trade Name *" onkeypress='javascript: searchValueKey(event);' type="text">
                                    </div>
                                    <span class="colan">Or</span>
                                    <div class="regist_no circular_area">
                                        <input class="form_control" name="regNo" id="" placeholder="Search by registration no. *" onkeypress='javascript: searchValueKey(event);' type="text">
                                    </div>
                                    <div class="go_area go-area mirsd-search-go">
                                        <a class="go-search go_search" href="javascript: searchFormDefaultBroker();">GO</a>
                                    </div>
                                    <div class="go_area go-area">
                                        <a class="go-search go_search" href="javascript: resetBrokerForm();">RESET</a>
                                    </div>
                                    <div class="go_area go-area">
                                        <a class="go-search go_search" href='javascript: void(0);' onclick="javascript: exporttoexcel();" title="Download" style="cursor:pointer;">Export Broker</a>
                                    </div>
                                </div>
                            </div>
                            
                            <div id="ajax_cat">
                                <%
                                    if(total > 0)
                                {
                                    String tileClass ;
                                    for(int i=0; i < total; i++)
                                    {
                                        binfo = (BrokerInfo) brokerList.get(i);
                                        if(binfo !=null)
                                        {
                                            if(i%2 == 0)
                                                tileClass = "card-table-left";
                                            else
                                                tileClass = "card-table-left right";
                                        int defstatus = binfo.getI_def_status();
                                    System.out.println("tradename- "+defstatus);
                                      %>
                                <div class="fixed-table-body card-table">
                                    <div class="<%= tileClass %>">
                                        
                                    <%if(binfo.getApplicantName()!= null && !binfo.getApplicantName().equals("")) { %>
                                        <div class="card-view">
                                            <div class="title"><span>Name</span></div>
                                            <div class="value varun-text">
                                                <span><%= binfo.getApplicantName() %></span>
                                            </div>
                                        </div>
                                    <% } %>
                                    <%if(binfo.getTradename()!= null && !binfo.getTradename().equals("")) { %>
                                        <div class="card-view">
                                            <div class="title"><span>Trade Name  </span></div>
                                            <div class="value varun-text">
                                                <span><%= binfo.getTradename() %></span>
                                            </div>
                                        </div>
                                    <% } %>
                                    <%if(binfo.getRegNo()!= null && !binfo.getRegNo().equals("")) { %>
                                        <div class="card-view">
                                            <div class="title"><span>Registration No.  </span></div>
                                            <div class="value">
                                                <span><%= binfo.getRegNo() %></span>
                                            </div>
                                        </div>
                                    <% } %>
                                    
                                    <%if(binfo.getExchangename()!= null && !binfo.getExchangename().equals("")) { %>
                                        <div class="card-view"><div class="title"><span>Exchange Name  </span></div><div class="value"><span><%= binfo.getExchangename() %></span></div></div>
                                    <% }  
                                           if(defstatus == 1)
                                            {
                                        %>
                                    <div class="card-view">
                                        <div class="title"><span>Status  </span></div>
                                        <div class="value varun-text">
                                            <span>Defaulter</span>
                                        </div>
                                    </div>
                                    <%if(binfo.getD_def_date()!= null && !binfo.getD_def_date().equals("")) { %>
                                        <div class="card-view"><div class="title"><span>Default Action Date  </span></div><div class="value"><span><%= binfo.getD_def_date() %></span></div></div>
                                    <% } %>
                                    <% } 
                                        else if(defstatus == 2)
                                            {
                                        %>
                                    <div class="card-view">
                                        <div class="title"><span>Status  </span></div>
                                        <div class="value varun-text">
                                            <span>Expelled</span>
                                        </div>
                                    </div>
                                        <%if(binfo.getD_exp_date()!= null && !binfo.getD_exp_date().equals("")) { %>
                                        <div class="card-view"><div class="title"><span>Expulsion Action Date  </span></div><div class="value"><span><%= binfo.getD_exp_date() %></span></div></div>
                                    <% } %>
                                    
                                    
                                    <% } 
                                    else if(defstatus == 3)
                                            {
                                    %>
                                    <div class="card-view">
                                        <div class="title"><span>Status  </span></div>
                                        <div class="value varun-text">
                                            <span>Defaulter and expelled</span>
                                        </div>
                                    </div>
                                    <%if(binfo.getD_def_date()!= null && !binfo.getD_def_date().equals("")) { %>
                                        <div class="card-view"><div class="title"><span>Default Action Date  </span></div><div class="value"><span><%= binfo.getD_def_date() %></span></div></div>
                                    <% } %>
                                    <%if(binfo.getD_exp_date()!= null && !binfo.getD_exp_date().equals("")) { %>
                                        <div class="card-view"><div class="title"><span>Expulsion Action Date  </span></div><div class="value"><span><%= binfo.getD_exp_date() %></span></div></div>
                                    <% } %>
                                    <% } %>
                                    
                                    </div>
                                    <% }}} %>
                                </div>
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
        <%@include file ="../logindiv.jsp"%>
        <!-- BEGIN GLOBAL MANDATORY JS -->        
        <script type="text/javascript" src="<%=websitePath%>js/jquery-2.2.4.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/jquery.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/b_min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/webslidemenu1.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/active_menu.js"></script>
        <script type='text/javascript' src="<%=websitePath%>js/front-end.js"></script>        
        <script type="text/javascript" src="<%=websitePath%>js/logindiv.js"></script>
        <!-- BEGIN GLOBAL MANDATORY JS -->
        <!-- BEGIN PAGE LEVEL PLUGINS -->
        <script type="text/javascript" src="<%=websitePath%>js/asc/datatables.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/asc/bootstrap-datepicker.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/jquery.waypoints.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/jquery.counterup.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/asc/app.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/emailtofriend.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/jquery-1.7.1.min.js"></script>
        <script type='text/javascript' src="<%=websitePath%>js/sticky.js"></script>
		<script type="text/javascript" src="<%=websitePath%>js/custom.js"></script>
        <!-- END PAGE LEVEL PLUGINS -->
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