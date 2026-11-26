<%@page language="java"%>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@page import="java.util.ArrayList"%>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="com.web.sebiweb.holiday.HolidayInfo" %>
<jsp:useBean id="holiday" class="com.web.sebiweb.holiday.Holiday" scope="page"/>
<!DOCTYPE html>
<html lang="hi">
<%
try
{
    String websitePath = holiday.getMainPath("hindi_website_add_path");
    String websitePathcommon = holiday.getMainPath("website_path");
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
        monthname = holiday.changeMonth(holiday.getDateName(monthin));
        yearname = holiday.extractYear(monthinfo.getDdate());
    } }
    ArrayList dlist = holiday.getOfficeList(-1, 2);
    int dtotal = dlist.size();
%>
<head>
<meta charset="utf-8" />
<title>सेबी | सार्वजनिक अवकाश</title>
<meta http-equiv="X-UA-Compatible" content="IE=edge" />
<meta name="lang" content="en" />
<meta name="title" content = "सेबी | सार्वजनिक अवकाश" />
<meta name="description" content = "भारतीय प्रतिभूति और विनिमय बोर्ड (सेबी) की उद्देशिका में सेबी के मूल कार्यों का उल्लेख इस प्रकार है - प्रतिभूतियों (सिक्यूरिटीज़) में निवेश करने वाले निवेशकों के हितों का संरक्षण करना, प्रतिभूति बाजार (सिक्यूरिटीज़ मार्केट) के विकास का उन्नयन करना तथा उसे विनियमित करना और उससे संबंधित या उसके आनुषंगिक विषयों का प्रावधान करना ।" />
<meta name="keywords" content = "भारतीय प्रतिभूति और विनिमय बोर्ड, सेबी " />

<link rel="shortcut icon" href="<%=websitePathcommon%>images/icons/sebi-icon.png" type="text/css" media="all" />
<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
<meta content="width=device-width, initial-scale=1" name="viewport" />
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<link rel="stylesheet" href="<%=websitePathcommon%>fonts/fonts.css" type="text/css" />
<link rel="stylesheet" href="<%=websitePathcommon%>css/date_picker2.css" type="text/css" media="all" />
<link rel="stylesheet" href="<%=websitePathcommon%>css/reset.css" type="text/css" media="all" />
<link rel="stylesheet" href="<%=websitePathcommon%>css/style.css" type="text/css" media="all" />
<link rel="stylesheet" href="<%=websitePathcommon%>css/boardmeetings.css" type="text/css" media="all" />
<link rel="stylesheet" href="<%=websitePathcommon%>css/modal.css" type="text/css" media="all" />
<link rel="stylesheet" href="<%=websitePath%>css/webslidemenu.css" type="text/css" media="all" />
<link rel="stylesheet" href="<%=websitePathcommon%>css/responsive.css" type="text/css" media="all" />
<link rel="stylesheet" href="<%=websitePathcommon%>css/bootstrap.min1.css" type="text/css" media="all" />
<link rel="stylesheet" href="<%=websitePathcommon%>css/components.min1.css" type="text/css" media="all" />
<link rel="stylesheet" href="<%=websitePathcommon%>css/layout.min.css" type="text/css" media="all" />
<!--[if IE 7]><link rel="stylesheet" href="css/ie7.css" type="text/css" media="all" /><![endif]-->
<!-- Javascript
		================================================== -->
<!--[if IE 7]><link rel="stylesheet" href="<%=websitePathcommon%>css/ie7.css" type="text/css" media="all" /><![endif]-->
<!-- Javascript
		================================================== -->
<!--[if lt IE 9]>
			<script src="<%=websitePathcommon%>js/html5.js"></script>
			<script src="<%=websitePathcommon%>js/css3-mediaqueries.js"></script>
			<link rel="stylesheet" href="<%=websitePathcommon%>css/ie.css" type="text/css" media="all" />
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
        <li><a href="<%=websitePath%>index.html" class="breadcrum-action" title=" मुख पृष्ठ पर जाने के लिए यहां क्लिक करे ">मुख पृष्ठ</a> </li>
        <li>&raquo;</li>
        <li><a href="<%=websitePath%>about-sebi.html" title="सेबी के बारे में">सेबी के बारे में</a> </li>
        <li>&raquo;</li>
        <li class="active_page">सार्वजनिक अवकाश</li>
      </ol>
    </nav>
    <div id="member-wrapper" class="clearfix" style="background-color:#fff;">
      <section class="inner-box clearfix">
        <h1>सार्वजनिक अवकाश </h1>
        <div class="social-share-btn">
            <script type="text/javascript" src="<%=websitePathcommon%>js/sharenew.js"></script>
        </div>
        <div class="main_full" id="1">
          <div class="department_area">
            <select name="officeIndex" aria-label="officeIndex" class="f_control">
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
                    }}
%>
                </select>
            </div>
            <div class="select_section">
                <html:select property="monthIndex" styleClass="f_control">
                    <html:option value="-1">-- Select Months --</html:option>
                    <html:option value="-2">All Months</html:option>
                    <html:option value="1">जनवरी</html:option>
                    <html:option value="2">फरवरी</html:option>
                    <html:option value="3">मार्च</html:option>
                    <html:option value="4">अप्रैल</html:option>
                    <html:option value="5">मई</html:option>
                    <html:option value="6">जून</html:option>
                    <html:option value="7">जुलाई</html:option>
                    <html:option value="8">अगस्त</html:option>
                    <html:option value="9">सितम्बर</html:option>
                    <html:option value="10">अक्तूबर</html:option>
                    <html:option value="11">नवम्बर</html:option>
                    <html:option value="12">दिसम्बर</html:option>
                </html:select>
            </div>
            <div class="select_sub_section">
                    <html:select property="yearIndex" styleId="selectElementId" styleClass="f_control" style="width:80px;"></html:select>
            </div>
          <div class="go_area"><a href="javascript: searchForm('s','0');" class="go-search">देखें</a></div>
        </div>
        <div id="ajax_cat">
        <div class="main_full">
        <% if(ssize > 0) { %>
        <h2>सभी कार्यालय : <%=monthname%> <%=yearname%> की अवकाश सूची </h2>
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
                                    <td><a href="#" title="Second half"><span><img src="<%=websitePathcommon%>images/icons/half-day.png" alt="half-day"></span></a></td>
                                   <% }
                                 else if(flag == 3)
                                    { %>
                                    <td><a href="#" title="First half"><span><img src="<%=websitePathcommon%>images/icons/half-day.png" alt="half-day"></span></a></td>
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
            <br/><h2>अवकाश के विवरण</h2>
            <%if(ssize > 0) { %>
            <div class="table-scrollable holidays-t">
                <table class="table table-striped table-bordered table-hover bordered fix_table">
                    <thead>
                        <tr>
                            <th width="15%">तारीख</th>
                            <th width="85%">अवकाश</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                            for(int i = 0; i < ssize; i++){
                                HolidayInfo dateinfo = (HolidayInfo) sortedDay.get(i);
                                if(dateinfo != null){

                            %>
                        <tr>
                            <td><%= holiday.changeMonthShort(dateinfo.getDateFormat())%></td>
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
  <script type="text/javascript" src="<%=websitePathcommon%>js/emailtofriend.js"></script>
  <script type="text/javascript" src="<%=websitePath%>js/logindiv.js"></script>
  <script type='text/javascript' src="<%=websitePathcommon%>js/common.js"></script>
  <script type='text/javascript' src="<%=websitePath%>js/commonsite.js"></script>
  <script type="text/javascript" src="<%=websitePath%>js/holiday.js"></script>


   <!-- BEGIN GLOBAL MANDATORY JS -->
   <script type='text/javascript' src="<%=websitePathcommon%>js/jquery-2.2.4.min.js"></script>
    <script type="text/javascript" src="<%=websitePathcommon%>js/jquery.min.js"></script>
    <script type="text/javascript" src="<%=websitePathcommon%>js/b_min.js"></script>
    <script type="text/javascript" src="<%=websitePathcommon%>js/webslidemenu1.js"></script>
    <script type="text/javascript" src="<%=websitePathcommon%>js/jquery-1.7.1.min.js"></script>
    <script type="text/javascript" src="<%=websitePathcommon%>js/sticky.js"></script>
    <script type="text/javascript" src="<%=websitePathcommon%>js/custom.js"></script>
    <script type="text/javascript" src="<%=websitePathcommon%>js/cufon-yui.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>    
    <!-- END GLOBAL MANDATORY JS -->

    <!-- BEGIN PAGE LEVEL PLUGINS -->
    <script type='text/javascript' src="<%=websitePathcommon%>js/date_picker1.js"></script>
    <script type='text/javascript' src="<%=websitePathcommon%>js/date_picker2.js"></script>
    <script type="text/javascript" src="<%=websitePathcommon%>js/front-end.js"></script>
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
<script>
    var min = 2010,
    max = document.holidayForm.currYear.value,
    select = document.getElementById('selectElementId');
    for (var i = max; i>=min; i--){
    var opt = document.createElement('option');
    opt.value = i;
    opt.innerHTML = i;
    select.appendChild(opt);
    }
    select.value = new Date().getFullYear();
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