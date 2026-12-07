<%@page language="java"%>
<%@page import="java.util.ArrayList"%>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="com.web.sebiweb.other.OtherInfo" %>
<%@page import="com.web.sebiweb.other.OtherRegulatoryRptInfo" %>
<jsp:useBean id="other" class="com.web.sebiweb.other.Other" scope="page"/>
<!DOCTYPE html>
<html lang="en">
<%
try
{
    ArrayList list = new ArrayList();
    if(session.getAttribute("RECG_INTM_LIST") != null)
        list = (ArrayList) session.getAttribute("RECG_INTM_LIST");
    String websitePath = other.getMainPath("website_path");
    String websitePath_cms = other.getMainPath("websitepath_cms");
    int total = list.size();
    
    //int count = 10; //0;
    int recordsperpage = other.getCount();
    int count  = other.getRegulatoryTotalRows(null,null,null);//search,fromDate,toDate
    //if(session.getAttribute("COUNT_LIST") != null)
        //count = Integer.parseInt((String) session.getAttribute("COUNT_LIST"));
    
    session.setAttribute("NEXTVALUE","1");
    
    //recordsperpage = 2;   //for test purpose
                                                                //search,fromDate,toDate
    ArrayList listRegRpt = (ArrayList)other.getRegulatoryReport(null,null,null,0,recordsperpage);
    int lRegRptSize = listRegRpt.size();
    int totalReg = listRegRpt.size();
    
    
    
    int pageSize = count / recordsperpage;
    if(count % recordsperpage > 0)
        pageSize = pageSize + 1;
    //int total = entryList.size();
    int showsizelist = other.getCountList("show_size_list");
    int CurrPageNo = 1;
%>
	<head>
	<meta charset="utf-8" />
        <meta name="lang" content="en" />
        <%@page pageEncoding="UTF-8" %>
	<title>SEBI | Regulatory Sandbox</title>
        <meta name="title" content = "SEBI | Regulatory Sandbox" />
        <meta name="description" content = "Securities and Exchange Board of India is made for protect the interests of investors in securities and to promote the development of, and to regulate the securities market and for matters connected therewith or incidental thereto" />
        <meta name="keywords" content = "Securities and Exchange Board of India, SEBI" />
        <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1" />
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
        <link rel="shortcut icon" href="<%=websitePath%>images/icons/sebi-icon.png" type="text/css" media="all" />
        <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
        <meta content="width=device-width, initial-scale=1" name="viewport" />
        <link rel="stylesheet" href="<%=websitePath%>fonts/fonts.css" type="text/css">
        <link rel="stylesheet" href="<%=websitePath%>css/date_picker2.css" type="text/css" media="all">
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
        <script type="text/javascript" src="<%=websitePath%>js/common.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/commonsite.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/other.js"></script>
        <script type="text/javascript" src="../js/RegulatorySandbox.js?var=1.7"></script>
        <style type="text/css">
            .td_center{text-align: center;}
            .td_justify{text-align: justify;}
        </style>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
    <body id="mainContainer">
    <html:form action="/other/OtherAction.do" onsubmit="return false;" styleClass="form-horizontal">
            <%@include file ="../header.jsp"%>
            <html:hidden property="type"/>
        	<!--header-->
		<div class="wrapper clearfix" id="main-content" role="main">
                <div class="two-forth">
                <nav class="cfc-main-header" aria-label="Breadcrumb">
                    <ol class="cfc-breadcrumb">
                        <li> <a href="<%=websitePath%>index.html" title="Go to Home Page">Home</a> </li>
                        <li>&raquo;</li>
                        <li><a href="<%=websitePath%>filings.html" title="Filings">Filings</a> </li>
                        <li>&raquo;</li>
                        <li><a href="<%=websitePath%>filings/processing-status.html">Processing Status</a></li>
                        <li>&raquo;</li>
                        <li class="active_page">Regulatory Sandbox</li>
                    </ol>
		</nav>
				<div id="member-wrapper" class="clearfix" style="background-color:#fff;">
					<section class="inner-box clearfix">
						<h1>Regulatory Sandbox
                        </h1>
                        <div class="social-share-btn" id="nonprintableArea">
                            <script type="text/javascript" src="<%=websitePath%>js/sharenew.js"></script>
                        </div>
						<div class="main_section mirsd-section">
                            <h3 class="title_name">
                            <a class="arrows font-green accordion_up user_module search-btn" href="javascript:expand_collapse_search('2');" role="button" aria-expanded="true" aria-controls="2">
                                <span class="font-green panel-title">Search any Regulatory Sandbox</span>
                                <span id="2_search" aria-hidden="true">▼</span>
                            </a>
                            </h3>
                            <div id="2" class="committee-search">
                                
                                <div class="search_area circulars-search">
                                    <input class="search_keyword" id="search" name="search" placeholder="Search by Applicant Name" onkeypress='javascript: searchValueKey(event);' type="text">
                                </div>
                                <div class="date_picker_area">
                                        <span class="fr_date"><label for="fromDate">Date :</label></span>
                                        <div class="input-group date from_date">
                                            <input type="text" name="fromDate" maxlength="10" value="" style="width:100% !important;" class="form-control input_date input-group-addon" id="fromDate" placeholder="DD-MM-YYYY" tabindex="204">
                                            <script type="text/javascript">
                                                 document.getElementById('fromDate').setAttribute('placeholder', 'DD-MM-YYYY'); document.getElementById('fromDate').setAttribute('aria-label', 'From Date (DD-MM-YYYY)');
                                            </script>                                            
                                        </div>
                                        <span class="to_date"><label for="toDate">To</label></span>
                                        <div class="input-group date from_date">
                                            <input type="text" name="toDate" maxlength="10" value="" style="width:100% !important;" class="form-control input_date input-group-addon" id="toDate" placeholder="DD-MM-YYYY" tabindex="205">
                                            <script type="text/javascript">
                                                 document.getElementById('toDate').setAttribute('placeholder', 'DD-MM-YYYY'); document.getElementById('toDate').setAttribute('aria-label', 'To Date (DD-MM-YYYY)');
                                            </script>
                                        </div>
                                    </div>
                                    <div class="go_area go-area mirsd-search-go"><a class="go-search go_search" href="javascript: getRegulatoryInfoData('s','-1') ;">GO</a></div>
                                    <div class="go_area go-area"><a class="go-search go_search" href="javascript: resetRegulatoryForm();">RESET</a></div>
                            </div>
                        </div>
                        <div id="ajax_cat">
<%
                    if( totalReg>0 ) {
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
                                    <div id="nextValDiv">
                                            <input type="hidden" id="nextValue" name="nextValue" value="<%=CurrPageNo%>">
                                    </div>
<%
                                        if (nextCount == 0 && entryCount > recordsperpage)
                                        {
                                            next = "<li><a href=\"javascript: getRegulatoryInfoData('n','-1')\" title='Next'><i class='fa'>";
                                            nextclose = "</i></a></li>";
                                        }
                                        else if (nextCount > 0 && entryCount >
                                            ((nextCount*recordsperpage) + recordsperpage))
                                        {
                                            next = "<li><a href=\"javascript: getRegulatoryInfoData('n','-1')\" title='Next'><i class='fa'>";
                                            nextclose = "</i></a></li>";
                                            prev = "<li><a href=\"javascript: getRegulatoryInfoData('p','-1')\" title='Prev'><i class='fa fa-angle-left'>";
                                            prevclose = "</i></a></li>";
                                        }
                                        else if (nextCount > 0 && entryCount <=
                                            ((nextCount*recordsperpage) + recordsperpage))
                                        {
                                            prev = "<li><a href=\"javascript: getRegulatoryInfoData('p','-1')\" title='Prev'><i class='fa fa-angle-left'>";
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
                                    //if(total > 0)
                                    //{
%>
                        <div id="paginationDiv1" class="pagination">
                            <div class="pagination_inner">
                                <p><%= nextCount * recordsperpage + 1%> to <%= last > 0 ? last : nextCount * recordsperpage + recordsperpage%> of <%=entryCount%> records</p>
                            </div>
                            <div class="pagination_outer" role="navigation" aria-label="Pagination">
                                <ul>
                                    <% if(noOfPages > 1 && CurrPageNo != 1) {  %>
                                    <li><a href="javascript: getRegulatoryInfoData('n', '0');" title="First" aria-label="First page"><i class="fa fa-angle-double-left"></i></a></li>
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
                                                <li><a href="javascript: getRegulatoryInfoData('n', '<%=ii%>');" aria-label="Page <%= ii+1 %>"><%= ii+1 %></a></li>
                                    <%
                                            }
                                        }
                                    }
                                    %>
                                    <%=next%><%=nextclose%>
                                    <% if (noOfPages > 1 && CurrPageNo != noOfPages) { %>
                                    <li class=""><a href="javascript: getRegulatoryInfoData('n','<%=(noOfPages  - 1)%>');" title="Last" aria-label="Last page"><i class="fa fa-angle-double-right"></i></a></li>
                                    <% } %>
                                </ul>
                            </div>
                        </div>
                            
                            <div class="table-scrollable table-scrollable-borderless">
                                <table class="table table-striped table-hover table-light fpi-table reco-table">
                                    <thead>
                                        <tr>
                                            <th colspan="5" style="text-align:center;" >Status of application received under Regulatory Sandbox as on 
                                            <% if(lRegRptSize > 0) { 
                                                OtherRegulatoryRptInfo orrInfo = (OtherRegulatoryRptInfo) listRegRpt.get(0);
                                                if(orrInfo != null)
                                                {
                                            %><%=orrInfo.getApp_created_date_max() %>
                                            <%  }//if(orrInfo != null)
                                            %>
                                        
                                            <%} //if(lRegRptSize > 0)%>
                                    
                                            </th>
                                        </tr>
                                        <tr>
                                            <th colspan="5"><center>SEBI endeavours to process the application within 30 working days.</center></th>
                                        </tr>
                                        
                                        <tr>
                                            <th style="width:5%;text-align: center;">Sr. No.</th>
                                            <th style="width:20%;text-align: center;"> Name of the Applicant</th>
                                            <th style="width:13%;text-align: center;">Date of receipt of Application</th>
                                            <th style="width:50%;text-align: center;">Description</th>
                                            <th style="width:15%;text-align: center;">Application Status</th>
                                        </tr>
                                </thead>
                                <tbody id="reg_tbl_bdy">
                                    
                                            <%
                                                 //ArrayList listRegRpt = (ArrayList)other.getRegulatoryReport();
                                                 int size = listRegRpt.size();
                                                 //orrInfo.getSerial_no()
                                                 int sr_no=1;
                                                        if(size > 0)
                                                        {
                                                            OtherRegulatoryRptInfo orrInfo;
                                                            for(int i = 0; i < size; i++)
                                                            {
                                                               orrInfo = (OtherRegulatoryRptInfo) listRegRpt.get(i);
                                                                if(orrInfo != null)
                                                                {
                                            %>
                                        <tr>    
                                            <td width="5%" class="td_center"><%= sr_no++ %></td>
                                            <td width="20%"><%= orrInfo.getApp_name() %></td>
                                            <td width="13%" class="td_center"><%= orrInfo.getApp_rcpt_date() %></td>
                                            <td width="50%" class='td_justify'><%= orrInfo.getDescription() %></td>
                                            <td width="15%" class="td_center"><%= orrInfo.getApp_status() %></td>
                                        </tr>
                                        <%                      } //if(info != null
                                                            }//for(int i = 0; i < size; i++)
                                                        }//if(size > 0)
                                        %>
                                </tbody>
                                </table>
                                <div id="paginationDiv2" class="pagination">
                            <div class="pagination_inner">
                                <p><%= nextCount * recordsperpage + 1%> to <%= last > 0 ? last : nextCount * recordsperpage + recordsperpage%> of <%=entryCount%> records</p>
                            </div>
                            <div class="pagination_outer" role="navigation" aria-label="Pagination">
                                <ul>
                                    <% if(noOfPages > 1 && CurrPageNo != 1) {  %>
                                    <li><a href="javascript: getRegulatoryInfoData('n', '0');" title="First" aria-label="First page"><i class="fa fa-angle-double-left"></i></a></li>
                                    <% } %>
                                    <%= prev %><%= prevclose %>
                                    <%
                                    //int a1 = test - showsizelist;
                                    //int a2 = test + showsizelist;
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
                                                <li><a href="javascript: getRegulatoryInfoData('n', '<%=ii%>');" aria-label="Page <%= ii+1 %>"><%= ii+1 %></a></li>
                                    <%
                                            }
                                        }
                                    }
                                    %>
                                    <%=next%><%=nextclose%>
                                    <% if (noOfPages > 1 && CurrPageNo != noOfPages) { %>
                                    <li class=""><a href="javascript: getRegulatoryInfoData('n','<%=(noOfPages  - 1)%>');" title="Last" aria-label="Last page"><i class="fa fa-angle-double-right"></i></a></li>
                                    <% } %>
                                </ul>
                            </div>
                        </div>
                                <table>
                                <thead>
                                        <tr>
                                            <td colspan="5" class="td_justify">SEBI follows a transparent procedure for processing the application received under Regulatory Sandbox. By and large, reply is sent to the applicant within a period of 30 working days. Once the requirements are complied with, as advised in our letter, the applicants may be admitted for testing under the Regulatory Sandbox. The applicants may please note that in case they provide incomplete/ vague information or supporting documents, wherever required, are not enclosed, this may lead to further correspondence and delay in processing of their applications. </td>
                                        </tr>
                                        <tr>
                                            <td colspan="5" class="td_justify">In case the application has remained unattended or there is an inordinate delay, the applicant should not hesitate in writing to General Manager, Shri Vishal Padole (vishalp@sebi.gov.in) or Executive Director (ED), Shri Jeevan Sonparote (jeevans@sebi.gov.in)</td>
                                        </tr>
                                    </thead>
                                    <tbody>
<%
                                    int ccc = 0;
                                    if(total > 0)
                                    {
                                        String divClass = "";
                                        for(int i=0; i < total; i++)
                                        {
                                            OtherInfo info = (OtherInfo) list.get(i);
                                            if(info != null)
                                            {
                                                if(i%2 == 0)
                                                    divClass = "highlight-counter";
                                                else
                                                    divClass = "highlight-counter-1";
%>
                                                <tr>
                                                    <td><%=(++ccc)%> </td>
                                                    <td class="qu_desc-reco-reco highlight-reco">
                                                        <div class="<%= divClass %>"></div><a href="/sebiweb/other/OtherAction.do?doRecognisedFpi=yes&intmId=<%=info.getIntmDetId()%>" class="recognised-count" title="<%= info.getTitle() %>"><%=info.getTitle()%></a>
                                                    </td>
                                                    <td><div class="counter-up"><span data-counter="counterup" id="intm_<%=(i+1)%>" data-value="<%=info.getCount()%>"><%=info.getCount()%></span></div></td>
                                                    <td class="dwnld-icon">
                                                        <a href='javascript: void(0);' onclick="javascript: exporttoexcel('<%=info.getIntmDetId()%>');" title="Download" style="cursor:pointer;">
                                                           <i class="fa fa-download" aria-hidden="true"></i>
                                                        </a>
                                                    </td>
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
                } else {//totalReg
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
        <%@include file ="../logindiv.jsp"%>
        <!-- BEGIN GLOBAL MANDATORY JS -->        
        <script type="text/javascript" src="<%=websitePath%>js/jquery-2.2.4.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/jquery.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/b_min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/webslidemenu1.js"></script>
        
        <script type="text/javascript" src="<%=websitePath%>js/active_menu.js"></script>
        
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
        
        <script type='text/javascript' src="<%=websitePath%>js/date_picker1.js"></script>
        <script type='text/javascript' src="<%=websitePath%>js/date_picker2.js"></script>
        
        <script type="text/javascript" src="<%=websitePath%>js/front-end.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/jflickrfeed.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/cufon-yui.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/jquery.carouFredSel-5.6.1.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/kendo.web.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/filter/js/theme.js"></script>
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
<script type="text/javascript">
    function fun () {
    document.getElementById("search").value="";
} 
    fun();
    document.getElementById("search").value="";
</script>

</html>