<%@page language="java"%>
<%@page import="java.util.ArrayList"%>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="com.web.sebiweb.holiday.HolidayInfo" %>
<jsp:useBean id="holiday" class="com.web.sebiweb.holiday.Holiday" scope="page"/>
<!DOCTYPE html>
<html lang="en">
<%
try
{
    String websitePath = holiday.getMainPath("website_path");
    ArrayList officeList = new ArrayList();
    if(session.getAttribute("OFFICE_LIST") != null)
        officeList = (ArrayList) session.getAttribute("OFFICE_LIST");
    ArrayList list = new ArrayList();
    if(session.getAttribute("HOLI_LIST") != null)
        list = (ArrayList) session.getAttribute("HOLI_LIST");
    int listtotal = list.size();
    ArrayList sortedDay = new ArrayList();
    sortedDay = holiday.getdayFromList(list);
    int ssize = sortedDay.size();
    ArrayList sortedOffices = new ArrayList();
    sortedOffices = holiday.getofficeFromList(officeList);
    int sosize = sortedOffices.size();
    String monthname="";
    String yearname="";
    if(listtotal > 0)
    {
        for(int j = 0; j < listtotal; j++)
        {
            HolidayInfo monthinfo = (HolidayInfo) list.get(j);
            int monthin = Integer.parseInt(holiday.separateDate(monthinfo.getDdate()));
            monthname = holiday.getDateName(monthin);
            yearname = holiday.extractYear(monthinfo.getDdate());
        }
    }
    ArrayList dlist = holiday.getOfficeList(-1, 1);
    int dtotal = dlist.size();
%>
<head>
    <meta charset="utf-8" />
    <title>SEBI | Public Holidays</title>
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="lang" content="en" />
    <meta name="title" content = "SEBI | Public Holidays" />
    <meta name="description" content = "Securities and Exchange Board of India is made for protect the interests of investors in securities and to promote the development of, and to regulate the securities market and for matters connected therewith or incidental thereto" />
    <meta name="keywords" content = "Securities and Exchange Board of India, SEBI" />

    <link rel="shortcut icon" href="<%=websitePath%>images/icons/sebi-icon.png" type="text/css" media="all" />
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
    <meta content="width=device-width, initial-scale=1" name="viewport" />
    <link rel="stylesheet" href="<%=websitePath%>fonts/fonts.css" type="text/css" />
    <link rel="stylesheet" href="<%=websitePath%>css/date_picker2.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/reset.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/style.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/boardmeetings.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/modal.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/webslidemenu.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/responsive.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/bootstrap.min1.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/components.min1.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/layout.min.css" type="text/css" media="all" />
    <!--[if IE 7]><link rel="stylesheet" href="css/ie7.css" type="text/css" media="all" /><![endif]-->    
    <!--[if IE 7]><link rel="stylesheet" href="<%=websitePath%>css/ie7.css" type="text/css" media="all" /><![endif]-->
    <!-- Javascript
		================================================== -->
    <!--[if lt IE 9]>
    <script src="<%=websitePath%>js/html5.js"></script>
    <script src="<%=websitePath%>js/css3-mediaqueries.js"></script>
    <link rel="stylesheet" href="<%=websitePath%>css/ie.css" type="text/css" media="all" />
    <![endif]-->
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
<body id="mainContainer">
<html:form action="/holiday/HolidayAction.do" onsubmit="return false;" styleClass="form-horizontal">
<html:hidden property="currYear"/>
<%@include file ="../header.jsp"%>
<div class="wrapper clearfix" id="main-content" role="main">
    <nav class="cfc-main-header" aria-label="Breadcrumb">
        <ol class="cfc-breadcrumb">
            <li><a href="<%=websitePath%>index.html" class="breadcrum-action">Home</a> </li>
            <li>&raquo;</li>
            <li><a href="<%=websitePath%>about-sebi.html" title="Go to About SEBI Page">About SEBI</a> </li>
            <li>&raquo;</li>
            <li class="active_page">Public Holidays</li>
        </ol>
    </nav>
    <div id="member-wrapper" class="clearfix" style="background-color:#fff;">
        <section class="inner-box clearfix">
            <h1>Public Holidays </h1>
            <div class="social-share-btn">
                <script type="text/javascript" src="<%=websitePath%>js/sharenew.js"></script>
            </div>
            <div class="main_full" id="1">
                <div class="department_area">
                    <select name="officeIndex" class="f_control">
<%
                    int dcc = 0;
                    for(int i1 = 0; i1 < dtotal; i1++)
                    {
                        HolidayInfo dinfo = (HolidayInfo) dlist.get(i1);
                        if(dinfo != null)
                        {
                            if(dinfo.getFlag() == 0)
                            {
                                if(dcc == 0)
                                {
                                    dcc++;
%>
                                    <option disabled style="font-weight:bold;">Holidays list being uploaded</option>
<%
                                }
%>
                                <option disabled style="color:#b8b8b8;" value="<%= dinfo.getDdlValue() %>"><%= dinfo.getDdlLable() != null ? dinfo.getDdlLable() : "" %></option>
<%
                            }
                            else
                            {
%>
                                <option value="<%= dinfo.getDdlValue() %>" <% if(dinfo.getDdlValue() == -2) { %>selected<% } %>><%= dinfo.getDdlLable() != null ? dinfo.getDdlLable() : "" %></option>
<%
                            }
                        }
                    }
%>
                    </select>
                </div>
                <div class="select_section">
                    <html:select property="monthIndex" styleClass="f_control">
                        <html:option value="-1">-- Select Months --</html:option>
                        <html:option value="-2">All Months</html:option>
                        <html:option value="1">January</html:option>
                        <html:option value="2">Feburary</html:option>
                        <html:option value="3">March</html:option>
                        <html:option value="4">April</html:option>
                        <html:option value="5">May</html:option>
                        <html:option value="6">June</html:option>
                        <html:option value="7">July</html:option>
                        <html:option value="8">August</html:option>
                        <html:option value="9">September</html:option>
                        <html:option value="10">October</html:option>
                        <html:option value="11">November</html:option>
                        <html:option value="12">December</html:option>
                    </html:select>
                </div>
                <div class="select_sub_section">
                    <html:select property="yearIndex" styleId="selectElementId" styleClass="f_control" style="width:80px;">
                        <html:optionsCollection filter="true" property="years" label="ddlLable" value="ddlLable">
                        </html:optionsCollection>
                    </html:select>
                </div>
                <div class="go_area"><a href="javascript: searchForm('s','0');" class="go-search">GO</a></div>
            </div>
            <div id="ajax_cat">
                <div class="main_full">
                    <% if(ssize > 0) { %><h2>All Offices: Holidays list for <%=monthname%> <%=yearname%></h2>
                    <div class="table-scrollable holidays-t">
                        <table class="table table-striped table-bordered table-hover bordered fix_table">
                            <thead>
                                <tr>
                                    <th width="32%"><%=monthname%> <%=yearname%></th>
<%
                                  if(ssize > 0){
                                    for(int i = 0; i < ssize; i++){
                                        HolidayInfo dayinfo = (HolidayInfo) sortedDay.get(i);
                                        if(dayinfo != null){
%>
                                        <th><%= holiday.chageday(dayinfo.getDate())%></th>
                                    <%}}}%>
                                </tr>
                            </thead>
                        <tbody>
                <% if(sosize > 0)
                    {
                    ArrayList sortedList = new ArrayList();
                    for(int i = 0; i < sosize; i++)
                    {
                        HolidayInfo info = (HolidayInfo) sortedOffices.get(i);
                        if (info != null)
                        {
                            int officeid = info.getOfficeId();
                    %>
                <tr>
                  <td><%= info.getDdlLable() != null ? info.getDdlLable() : "" %></td>
<%
                    
                        for(int j = 0; j < ssize; j++)
                        {
                            HolidayInfo dayinfo = (HolidayInfo) sortedDay.get(j);
                            if(dayinfo != null)
                            {
                                 int holidayid = dayinfo.getDdlValue() ;
                                 int flag = holiday.getHolidayFlagById(officeList,officeid,dayinfo.getDate());
                                 if(flag == 1){
%>
                                <td><span class="lo-tick"><em class="fa fa-check"></em></span></td>
<%
                                }else if(flag == 2)
                                    { %>
                                    <td><a href="#" title="Second half"><span><img src="<%=websitePath%>images/icons/half-day.png" alt="half-day"></span></a></td>
                                   <% }
                                 else if(flag == 3)
                                    { %>
                                    <td><a href="#" title="First half"><span><img src="<%=websitePath%>images/icons/half-day.png" alt="half-day"></span></a></td>
                                   <% }
                                 else{
%>
                                <td><span class="no-tick"><em class="fa fa-remove"></em></span></td>
<%
                                }
                            }
                        }
                    
%>
                </tr>
            <% } } } %>
            </tbody>
            </table>
        </div>
        
       </div>
        <% } else { %>
        <% } %>
        <div class="clearfix"></div>
        <div class="main_full">
            <br/><h2>Holidays Legend</h2>
            <%if(ssize > 0) { %>
            <div class="table-scrollable holidays-t">
                <table class="table table-striped table-bordered table-hover bordered fix_table">
                    <thead>
                        <tr>
                            <th width="15%">Date</th>
                            <th width="85%">Holidays Name</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                            for(int i = 0; i < ssize; i++){
                                HolidayInfo dateinfo = (HolidayInfo) sortedDay.get(i);
                                if(dateinfo != null){

                            %>
                        <tr>
                            <td><%= dateinfo.getDateFormat()%></td>
                            <td><%= dateinfo.getName()%></td>
                        </tr>
                        <% } }  %>
                    </tbody>
                </table>
            </div>
            <% } else { %>
            <div class="">
            <td><%= holiday.getMainPath("record_not_found") %></td>
            </div>
            <% } %>
        </div>
    </div>
      </section>
    </div>
  </div>
  <div class="clearfix"></div>
  <div id="footer-aside">
    <script type="text/javascript" src="<%=websitePath%>js/footer.js"></script>
  </div>
  <!--end:footer-->
  <script type="text/javascript" src="<%=websitePath%>js/emailtofriend.js"></script>
  <script type="text/javascript" src="<%=websitePath%>js/logindiv.js"></script>  
  <script type='text/javascript' src="<%=websitePath%>js/common.js"></script>
  <script type='text/javascript' src="<%=websitePath%>js/commonsite.js"></script>
  <script type="text/javascript" src="<%=websitePath%>js/holiday.js"></script>
   <!-- BEGIN GLOBAL MANDATORY JS -->
   <script type="text/javascript" src="<%=websitePath%>js/jquery-2.2.4.min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/jquery.min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/b_min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/webslidemenu1.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/jquery-1.7.1.min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/sticky.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/custom.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/cufon-yui.js"></script>
    <!-- END GLOBAL MANDATORY JS -->
    <!-- BEGIN PAGE LEVEL PLUGINS -->
    <script type='text/javascript' src="<%=websitePath%>js/date_picker1.js"></script>
    <script type='text/javascript' src="<%=websitePath%>js/date_picker2.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/front-end.js"></script>
    <!-- END BEGIN PAGE LEVEL PLUGINS -->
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
        addLoadEvent(setmenu('1'));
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