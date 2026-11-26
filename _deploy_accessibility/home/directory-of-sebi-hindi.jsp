<%@page contentType="text/html"%>
<%@page language="java" %>
<%@page import="java.sql.Connection"%>
<%@page import="java.util.ArrayList"%>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"%>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"%>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt"%>
<%@page import="com.web.sebiweb.home.EmployeeInfo" %>
<jsp:useBean id="home" class="com.web.sebiweb.home.Home" scope="page"/>
<!DOCTYPE html>
<html lang="en">
<%
Connection conn = null;
try
{
    conn = home.getConnection();
    ArrayList emplist = home.getEmployeeList(conn, 2); 
    ArrayList officelist = home.getOfficeList(conn, 2); 
    ArrayList officecontact = home.getOfficeContact(conn, 2);
    conn.close();
    String date = "";
    String websitePath = home.getMainPath("hindi_website_add_path");
    String websitePathcommon = home.getMainPath("website_path");
    if(emplist.size() > 0)
    {
        EmployeeInfo binfo = (EmployeeInfo) emplist.get(0);
        if(binfo != null)
        {
            date = binfo.getDate() != null ? binfo.getDate() : "";
        }
    }
    int officecontacttotal = officecontact.size();
%>
<head>
    <%@page pageEncoding="UTF-8" %>
    <title>सेबी | सेबी के कर्मचारियों की डायरेक्टरी</title>
    <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="lang" content="hi" />
    <meta name="title" content = "सेबी | सेबी के कर्मचारियों की डायरेक्टरी" />
    <meta name="description" content = "भारतीय प्रतिभूति और विनिमय बोर्ड (सेबी) की उद्देशिका में सेबी के मूल कार्यों का उल्लेख इस प्रकार है - प्रतिभूतियों (सिक्यूरिटीज़) में निवेश करने वाले निवेशकों के हितों का संरक्षण करना, प्रतिभूति बाजार (सिक्यूरिटीज़ मार्केट) के विकास का उन्नयन करना तथा उसे विनियमित करना और उससे संबंधित या उसके आनुषंगिक विषयों का प्रावधान करना ।" />
    <meta name="keywords" content = "भारतीय प्रतिभूति और विनिमय बोर्ड, सेबी " />
    <link rel="shortcut icon" href="<%=websitePathcommon%>images/icons/sebi-icon.png" type="text/css" media="all">
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
    <link rel="stylesheet" href="<%=websitePathcommon%>fonts/fonts.css" type="text/css" />
    <link rel="stylesheet" href="<%=websitePathcommon%>css/reset.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePathcommon%>css/style.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePathcommon%>css/modal.css" />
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
    <style>
        .table-scrollable1 .table1.tel_fax_main{margin-bottom: 15px !important;}
        .tel_fax tr td{font-size:12px;font-family: 'robotoregular';}
        .box_shadow .table-scrollable1{box-shadow: inherit;}
    </style>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
<body id="mainContainer">
<html:form action="/home/HomeAction.do" onsubmit="return false;" styleClass="form-horizontal">
<%@include file ="../header.jsp"%>
<div class="wrapper clearfix" id="main-content" role="main">
    <div class="two-forth">
        <nav class="cfc-main-header" aria-label="Breadcrumb">
            <ol class="cfc-breadcrumb">
                <li><a href="<%=websitePath%>index.html" title="मुख पृष्ठ">मुख पृष्ठ</a></li>
                <li>&raquo;</li>
                <li> <a href="<%=websitePath%>rti-act-2005.html" title='सूचना का अधिकार अधिनियम, 2005'>सूचना का अधिकार अधिनियम, 2005</a> </li>
                <li>&raquo;</li>
                <li class="active_page">सेबी के कर्मचारियों की डायरेक्टरी</li>
            </ol>
        </nav>
        <div id="member-wrapper" class="clearfix" style="background-color:#fff;">
            <section class="inner-box clearfix">
                <h1>सेबी के कर्मचारियों की डायरेक्टरी <small><%= date %> तक की स्थिति के अनुसार</small>
                </h1>
                <div class="social-share-btn">
                    <script type="text/javascript" src="<%=websitePathcommon%>js/sharenew.js"></script>
                </div>
                <div class="main_full clearfix">
                    <section class="main_section">  
                        <div class="box_shadow">                                
                            <div class="table-scrollable1">
<%
                            if(officecontacttotal > 0)
                            {
%>
                                <table class="table1 table-striped1 table-hover table-bordered1 tel_fax_main">
                                    <thead>
                                        <tr>
                                            <th class="chairman_title"><h3>दूरभाष संख्या</h3></th>
                                            <th class="chairman_title"><h3>फैक्स संख्या</h3></th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td width="70%" style="padding:0px;">
                                                <table class="table1 table-striped1 table-hover table-bordered1 tel_fax" style="width: 100%">
<%
                                                    for(int  i = 0; i < officecontacttotal; i++)
                                                    {
                                                        EmployeeInfo info = (EmployeeInfo) officecontact.get(i);
                                                        if(info != null)
                                                        {
                                                            if(i <= 5)
                                                            {
%>
                                                                <tr>
                                                                    <td colspan="2"> <b><%= info.getName() != null ? info.getName() : "" %>:</b> <%= info.getPhone() != null ? info.getPhone() : "" %></td>                                                        
                                                                </tr>
<%
                                                            }
                                                            else
                                                            {
                                                                EmployeeInfo info1 = null;
                                                                if(i+1 < officecontacttotal)
                                                                {
                                                                    info1 = (EmployeeInfo) officecontact.get(i+1);
                                                                    i++;
                                                                }
%>
                                                                <tr>
                                                                    <td> <b><%= info.getName() != null ? info.getName() : "" %>:</b> <%= info.getPhone() != null ? info.getPhone() : "" %></td>
                                                                    <td> <% if(info1 != null) {%><b><%= info1.getName() != null ? info1.getName() : "" %>:</b> <%= info1.getPhone() != null ? info1.getPhone() : "" %><% } %></td>
                                                                </tr>
<%
                                                            }
                                                        }
                                                    }
%>                                                                                             	
                                                </table>
                                            </td> 
                                            <td width="30%" style="padding:0px;">
                                                <table width="100%" class="table1 table-striped1 table-hover table-bordered1 tel_fax">
<%
                                                    for(int i = 0; i < officecontacttotal; i++)
                                                    {
                                                        EmployeeInfo info = (EmployeeInfo) officecontact.get(i);
                                                        if(info != null && info.getFax() != null && !info.getFax().equals(""))
                                                        {
%>
                                                            <tr>                                                        
                                                                <td style="border-left: 0px;"><b><%= info.getName() != null ? info.getName() : "" %>:</b><br/> <%= info.getFax() != null ? info.getFax() : "" %></td>
                                                            </tr>
<%
                                                        }
                                                    }
%>
                                                </table>
                                            </td>
                                        </tr>							
                                    </tbody>
                                </table>
<%
                            }
%>
                            </div>
                            </div>
<%
                            for(int i = 1; i <= 5; i++)
                            {
                                ArrayList olist = home.getOfficeListFromList(officelist, i);
                                int total = olist.size(); 
                                if(total > 0)
                                {
                                    if(i == 1)
                                    {
                                        int officeId = 1;
                                        ArrayList oelist = home.getOfficeEmployeeListFromList(emplist, 1);
                                        int oetotal = oelist.size();                                            
                                        if(oetotal > 0)
                                        {  
%>
                                            <div class="portlet1 box1 green">
                                                <div class="portlet-title"><div class="caption" style="float: none; display: block;"><h2 style="text-align: center;">सेबी भवन बीकेसी</h2></div></div>
                                                <div class="portlet-body">
                                                    <div class="table-scrollable1">
                                                        <table class="table1 table-striped1 table-hover  table-bordered1">
                                                            <thead>
                                                                <tr>
                                                                    <th colspan="5" class="chairman_title"><h3>अध्यक्ष</h3></th>  
                                                                </tr>
                                                                <tr>
                                                                    <th style="width:5%;"> स्टाफ सं. </th>
                                                                    <th style="width:30%;"> नाम</th>
                                                                    <th style="width:20%;"> कार्यग्रहण की तारीख </th>
                                                                    <th style="width:30%;"> ईमेल </th>
                                                                    <th style="width:15%;"> टेलीफ़ोन सं. </th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
<%
                                                            ArrayList elist = home.getEmployeeListFromList(oelist, "22");
                                                            int etotal = elist.size();
                                                            if(etotal > 0)
                                                            {
                                                                for(int  j = 0; j < etotal; j++)
                                                                {
                                                                    EmployeeInfo einfo = (EmployeeInfo) elist.get(j);
                                                                    if(einfo != null)
                                                                    {
%>
                                                                        <tr>
                                                                            <td style="width:5%;"><%= einfo.getEmpno() != null ? einfo.getEmpno() : "" %></td>
                                                                            <td style="width:30%;"><%= einfo.getName() != null ? einfo.getName() : "" %></td>
                                                                            <td style="width:20%;"><%= einfo.getJoiningDate() != null ? einfo.getJoiningDate() : "" %></td>                                                                    
                                                                            <td style="width:30%;"><%= einfo.getEmail() != null ? einfo.getEmail() : "" %></td>
                                                                            <td style="width:15%;"><%= einfo.getPhone() != null ? einfo.getPhone() : "" %></td>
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
                                                    elist = home.getEmployeeListFromList(oelist, "20");
                                                    etotal = elist.size();
                                                    if(etotal > 0)
                                                    {
%>
                                                    <div class="table-scrollable1">
                                                        <table class="table1 table-striped1 table-hover  table-bordered1">
                                                            <thead>
                                                                <tr><th colspan="5" class="chairman_title"> <h3>पूर्णकालिक सदस्य</h3> </th></tr>
                                                                <tr>
                                                                    <th style="width:5%;"> स्टाफ सं. </th>
                                                                    <th style="width:30%;"> स्टाफ सदस्यों के नाम</th>
                                                                    <th style="width:20%;"> कार्यग्रहण की तारीख </th>
                                                                    <th style="width:30%;"> ईमेल </th>
                                                                    <th style="width:15%;"> टेलीफ़ोन सं. </th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
<%
                                                            for(int  j = 0; j < etotal; j++)
                                                            {
                                                                EmployeeInfo einfo = (EmployeeInfo) elist.get(j);
                                                                if(einfo != null)
                                                                {
%>
                                                                <tr>
                                                                    <td style="width:5%;"><%= einfo.getEmpno() != null ? einfo.getEmpno() : "" %></td>
                                                                    <td style="width:30%;"><%= einfo.getName() != null ? einfo.getName() : "" %></td>
                                                                    <td style="width:20%;"><%= einfo.getJoiningDate() != null ? einfo.getJoiningDate() : "" %></td>                                                                    
                                                                    <td style="width:30%;"><%= einfo.getEmail() != null ? einfo.getEmail() : "" %></td>
                                                                    <td style="width:15%;"><%= einfo.getPhone() != null ? einfo.getPhone() : "" %></td>
                                                                </tr>
<%  
                                                                }
                                                            }
%>
                                                            </tbody>
                                                        </table>
                                                    </div>
<%
                                                    elist = home.getEmployeeListFromList(oelist, "3");
                                                    etotal = elist.size();
                                                    if(etotal > 0)
                                                    {
%>
                                                    <div class="table-scrollable1">
                                                        <table class="table1 table-striped1 table-hover  table-bordered1">
                                                            <thead>
                                                                <tr><th colspan="5" class="chairman_title"> <h3>कार्यपालक निदेशक</h3> </th></tr>
                                                                <tr>
                                                                    <th style="width:5%;"> स्टाफ सं. </th>
                                                                    <th style="width:30%;"> स्टाफ सदस्यों के नाम</th>                                                                    
                                                                    <th style="width:20%;"> कार्यग्रहण की तारीख </th>
                                                                    <th style="width:30%;"> ईमेल </th>
                                                                    <th style="width:15%;"> टेलीफ़ोन सं. </th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
<%
                                                            for(int  j = 0; j < etotal; j++)
                                                            {
                                                                EmployeeInfo einfo = (EmployeeInfo) elist.get(j);
                                                                if(einfo != null)
                                                                {
%>
                                                                <tr>
                                                                    <td style="width:5%;"><%= einfo.getEmpno() != null ? einfo.getEmpno() : "" %></td>
                                                                    <td style="width:30%;"><%= einfo.getName() != null ? einfo.getName() : "" %></td>
                                                                    <td style="width:20%;"><%= einfo.getJoiningDate() != null ? einfo.getJoiningDate() : "" %></td>                                                                    
                                                                    <td style="width:30%;"><%= einfo.getEmail() != null ? einfo.getEmail() : "" %></td>
                                                                    <td style="width:15%;"><%= einfo.getPhone() != null ? einfo.getPhone() : "" %></td>
                                                                </tr>
<%  
                                                                }
                                                            }
%>
                                                            </tbody>
                                                        </table>
                                                    </div>
<%
                                                    }
                                                    elist = home.getEmployeeListFromList(oelist, "23");
                                                    etotal = elist.size();
                                                    if(etotal > 0)
                                                    {
%>
                                                    <div class="table-scrollable1">
                                                        <table class="table1 table-striped1 table-hover  table-bordered1">
                                                            <thead>
                                                                <tr><th colspan="6" class="chairman_title"> <h3>मुख्य सतर्कता अधिकारी</h3> </th></tr>
                                                                <tr>
                                                                    <th style="width:5%;"> स्टाफ सं.</th>
                                                                    <th style="width:20%;"> स्टाफ सदस्यों के नाम</th>
                                                                    <th style="width:15%;"> कार्यग्रहण की तारीख </th>                                                              
                                                                    <th style="width:30%;"> विभाग </th>
                                                                    <th style="width:20%;"> ईमेल </th>
                                                                    <th style="width:10%;"> टेलीफ़ोन सं. </th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
<%
                                                            for(int  j = 0; j < etotal; j++)
                                                            {
                                                                EmployeeInfo einfo = (EmployeeInfo) elist.get(j);
                                                                if(einfo != null)
                                                                {
%>
                                                                <tr>
                                                                    <td style="width:5%;"><%= einfo.getEmpno() != null ? einfo.getEmpno() : "" %></td>
                                                                    <td style="width:20%;"><%= einfo.getName() != null ? einfo.getName() : "" %></td>
                                                                    <td style="width:15%;"><%= einfo.getJoiningDate() != null ? einfo.getJoiningDate() : "" %></td>
                                                                    <td style="width:30%;"><%= einfo.getDeptNameHindi() != null ? einfo.getDeptNameHindi() : "" %></td>
                                                                    <td style="width:20%;"><%= einfo.getEmail() != null ? einfo.getEmail() : "" %></td>
                                                                    <td style="width:10%;"><%= einfo.getPhone() != null ? einfo.getPhone() : "" %></td>
                                                                </tr>
<%  
                                                                }
                                                            }
%>
                                                            </tbody>
                                                        </table>
                                                    </div>
<%
                                                    }
                                                    elist = home.getEmployeeListFromList(oelist, "4");
                                                    etotal = elist.size();
                                                    if(etotal > 0)
                                                    {
%>
                                                    <div class="table-scrollable1">
                                                        <table class="table1 table-striped1 table-hover  table-bordered1">
                                                            <thead>
                                                                <tr><th colspan="6" class="chairman_title"> <h3>मुख्य महाप्रबंधक</h3> </th></tr>                                                                
                                                            </thead>
                                                            <tbody>
<%
                                                            for(int  j = 0; j < etotal; j++)
                                                            {
                                                                EmployeeInfo einfo = (EmployeeInfo) elist.get(j);
                                                                if(einfo != null)
                                                                {
%>
                                                                <tr>
                                                                    <td style="width:5%;"><%= einfo.getEmpno() != null ? einfo.getEmpno() : "" %></td>
                                                                    <td style="width:20%;"><%= einfo.getName() != null ? einfo.getName() : "" %></td>
                                                                    <td style="width:15%;"><%= einfo.getJoiningDate() != null ? einfo.getJoiningDate() : "" %></td>                                                                    
                                                                    <td style="width:30%;"><%= einfo.getDeptName() != null ? einfo.getDeptName() : "" %></td>
                                                                    <td style="width:20%;"><%= einfo.getEmail() != null ? einfo.getEmail() : "" %></td>
                                                                    <td style="width:10%;"><%= einfo.getPhone() != null ? einfo.getPhone() : "" %></td>
                                                                </tr>
<%  
                                                                }
                                                            }
%>
                                                            </tbody>
                                                        </table>
                                                    </div>
<%
                                                    }
                                                    elist = home.getEmployeeListFromList(oelist, "5");
                                                    etotal = elist.size();
                                                    if(etotal > 0)
                                                    {
%>
                                                    <div class="table-scrollable1">
                                                        <table class="table1 table-striped1 table-hover  table-bordered1">
                                                            <thead>
                                                                <tr><th colspan="6" class="chairman_title"> <h3>महा प्रबंधक</h3> </th></tr>
                                                            </thead>
                                                            <tbody>
<%
                                                            for(int  j = 0; j < etotal; j++)
                                                            {
                                                                EmployeeInfo einfo = (EmployeeInfo) elist.get(j);
                                                                if(einfo != null)
                                                                {
%>
                                                                <tr>
                                                                    <td style="width:5%;"><%= einfo.getEmpno() != null ? einfo.getEmpno() : "" %></td>
                                                                    <td style="width:20%;"><%= einfo.getName() != null ? einfo.getName() : "" %></td>
                                                                    <td style="width:15%;"><%= einfo.getJoiningDate() != null ? einfo.getJoiningDate() : "" %></td>                                                                    
                                                                    <td style="width:30%;"><%= einfo.getDeptName() != null ? einfo.getDeptName() : "" %></td>
                                                                    <td style="width:20%;"><%= einfo.getEmail() != null ? einfo.getEmail() : "" %></td>
                                                                    <td style="width:10%;"><%= einfo.getPhone() != null ? einfo.getPhone() : "" %></td>
                                                                </tr>
<%  
                                                                }
                                                            }
%>
                                                            </tbody>
                                                        </table>
                                                    </div>
<%
                                                    }
                                                    elist = home.getEmployeeListFromList(oelist, "13");
                                                    etotal = elist.size();
                                                    if(etotal > 0)
                                                    {
%>
                                                    <div class="table-scrollable1">
                                                        <table class="table1 table-striped1 table-hover  table-bordered1">
                                                            <thead>
                                                                <tr><th colspan="6" class="chairman_title"> <h3>उप महाप्रबंधक</h3> </th></tr>
                                                            </thead>
                                                            <tbody>
<%
                                                            for(int  j = 0; j < etotal; j++)
                                                            {
                                                                EmployeeInfo einfo = (EmployeeInfo) elist.get(j);
                                                                if(einfo != null)
                                                                {
%>
                                                                <tr>
                                                                    <td style="width:5%;"><%= einfo.getEmpno() != null ? einfo.getEmpno() : "" %></td>
                                                                    <td style="width:20%;"><%= einfo.getName() != null ? einfo.getName() : "" %></td>
                                                                    <td style="width:15%;"><%= einfo.getJoiningDate() != null ? einfo.getJoiningDate() : "" %></td>                                                                    
                                                                    <td style="width:30%;"><%= einfo.getDeptName() != null ? einfo.getDeptName() : "" %></td>
                                                                    <td style="width:20%;"><%= einfo.getEmail() != null ? einfo.getEmail() : "" %></td>
                                                                    <td style="width:10%;"><%= einfo.getPhone() != null ? einfo.getPhone() : "" %></td>
                                                                </tr>
<%  
                                                                }
                                                            }
%>
                                                            </tbody>
                                                        </table>
                                                    </div>
<%
                                                    }
                                                    elist = home.getEmployeeListFromList(oelist, "2");
                                                    etotal = elist.size();
                                                    if(etotal > 0)
                                                    {
%>
                                                    <div class="table-scrollable1">
                                                        <table class="table1 table-striped1 table-hover  table-bordered1">
                                                            <thead>
                                                                <tr><th colspan="6" class="chairman_title"> <h3>सहायक महाप्रबंधक</h3> </th></tr>
                                                            </thead>
                                                            <tbody>
<%
                                                            for(int  j = 0; j < etotal; j++)
                                                            {
                                                                EmployeeInfo einfo = (EmployeeInfo) elist.get(j);
                                                                if(einfo != null)
                                                                {
%>
                                                                <tr>
                                                                    <td style="width:5%;"><%= einfo.getEmpno() != null ? einfo.getEmpno() : "" %></td>
                                                                    <td style="width:20%;"><%= einfo.getName() != null ? einfo.getName() : "" %></td>
                                                                    <td style="width:15%;"><%= einfo.getJoiningDate() != null ? einfo.getJoiningDate() : "" %></td>
                                                                    <td style="width:30%;"><%= einfo.getDeptName() != null ? einfo.getDeptName() : "" %></td>
                                                                    <td style="width:20%;"><%= einfo.getEmail() != null ? einfo.getEmail() : "" %></td>
                                                                    <td style="width:10%;"><%= einfo.getPhone() != null ? einfo.getPhone() : "" %></td>
                                                                </tr>
<%  
                                                                }
                                                            }
%>
                                                            </tbody>
                                                        </table>
                                                    </div>
<%
                                                    }
                                                    elist = home.getEmployeeListFromList(oelist, "9");
                                                    etotal = elist.size();
                                                    if(etotal > 0)
                                                    {
%>
                                                    <div class="table-scrollable1">
                                                        <table class="table1 table-striped1 table-hover  table-bordered1">
                                                            <thead>
                                                                <tr><th colspan="6" class="chairman_title"> <h3>प्रबंधक</h3> </th></tr>
                                                            </thead>
                                                            <tbody>
<%
                                                            for(int  j = 0; j < etotal; j++)
                                                            {
                                                                EmployeeInfo einfo = (EmployeeInfo) elist.get(j);
                                                                if(einfo != null)
                                                                {
%>
                                                                <tr>
                                                                    <td style="width:5%;"><%= einfo.getEmpno() != null ? einfo.getEmpno() : "" %></td>
                                                                    <td style="width:20%;"><%= einfo.getName() != null ? einfo.getName() : "" %></td>
                                                                    <td style="width:15%;"><%= einfo.getJoiningDate() != null ? einfo.getJoiningDate() : "" %></td>
                                                                    <td style="width:30%;"><%= einfo.getDeptName() != null ? einfo.getDeptName() : "" %></td>
                                                                    <td style="width:20%;"><%= einfo.getEmail() != null ? einfo.getEmail() : "" %></td>
                                                                    <td style="width:10%;"><%= einfo.getPhone() != null ? einfo.getPhone() : "" %></td>
                                                                </tr>
<%  
                                                                }
                                                            }
%>
                                                            </tbody>
                                                        </table>
                                                    </div>
<%
                                                    }
                                                    elist = home.getEmployeeListFromList(oelist, "18");
                                                    etotal = elist.size();
                                                    if(etotal > 0)
                                                    {
%>
                                                    <div class="table-scrollable1">
                                                        <table class="table1 table-striped1 table-hover  table-bordered1">
                                                            <thead>
                                                                <tr><th colspan="6" class="chairman_title"> <h3>सहायक प्रबंधक</h3> </th></tr>
                                                            </thead>
                                                            <tbody>
<%
                                                            for(int  j = 0; j < etotal; j++)
                                                            {
                                                                EmployeeInfo einfo = (EmployeeInfo) elist.get(j);
                                                                if(einfo != null)
                                                                {
%>
                                                                <tr>
                                                                    <td style="width:5%;"><%= einfo.getEmpno() != null ? einfo.getEmpno() : "" %></td>
                                                                    <td style="width:20%;"><%= einfo.getName() != null ? einfo.getName() : "" %></td>
                                                                    <td style="width:15%;"><%= einfo.getJoiningDate() != null ? einfo.getJoiningDate() : "" %></td>
                                                                    <td style="width:30%;"><%= einfo.getDeptName() != null ? einfo.getDeptName() : "" %></td>
                                                                    <td style="width:20%;"><%= einfo.getEmail() != null ? einfo.getEmail() : "" %></td>
                                                                    <td style="width:10%;"><%= einfo.getPhone() != null ? einfo.getPhone() : "" %></td>
                                                                </tr>
<%  
                                                                }
                                                            }
%>
                                                            </tbody>
                                                        </table>
                                                    </div>
<%
                                                    }
                                                    elist = home.getEmployeeListFromList(oelist, "24,8,7");
                                                    etotal = elist.size();
                                                    if(etotal > 0)
                                                    {
%>
                                                    <div class="table-scrollable1">
                                                        <table class="table1 table-striped1 table-hover  table-bordered1">
                                                            <thead>
                                                                <tr><th colspan="7" class="chairman_title"> <h3>सेक्रेटरी "सी", सेक्रेटरी "बी", सेक्रेटरी "ए"</h3> </th></tr>                                                                
                                                                <tr>
                                                                    <th style="width:5%;"> स्टाफ सं. </th>
                                                                    <th style="width:26%;"> स्टाफ सदस्यों के नाम</th>
                                                                    <th style="width:13%;"> कार्यग्रहण की तारीख </th>  
                                                                    <th style="width:21%;"> पद </th>  
                                                                    <th style="width:35%;"> विभाग </th>
                                                                    <th style="width:10%;"> ईमेल </th>
                                                                    <th style="width:10%;"> टेलीफ़ोन सं. </th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
<%
                                                            for(int  j = 0; j < etotal; j++)
                                                            {
                                                                EmployeeInfo einfo = (EmployeeInfo) elist.get(j);
                                                                if(einfo != null)
                                                                {
%>
                                                                <tr>
                                                                    <td style="width:5%;"><%= einfo.getEmpno() != null ? einfo.getEmpno() : "" %></td>
                                                                    <td style="width:24%;"><%= einfo.getName() != null ? einfo.getName() : "" %></td>
                                                                    <td style="width:15%;"><%= einfo.getJoiningDate() != null ? einfo.getJoiningDate() : "" %></td>
                                                                    <td style="width:21%;"><%= einfo.getPosition() != null ? einfo.getPosition() : "" %></td>
                                                                    <td style="width:35%;"><%= einfo.getDeptName() != null ? einfo.getDeptName() : "" %></td>
                                                                    <td style="width:10%;"><%= einfo.getEmail() != null ? einfo.getEmail() : "" %></td>
                                                                    <td style="width:10%;"><%= einfo.getPhone() != null ? einfo.getPhone() : "" %></td>
                                                                </tr>
<%  
                                                                }
                                                            }
%>
                                                            </tbody>
                                                        </table>
                                                    </div>
<%
                                                    }
                                                    elist = home.getEmployeeListFromList(oelist, "15,21,19,743");
                                                    etotal = elist.size();
                                                    if(etotal > 0)
                                                    {
%>
                                                    <div class="table-scrollable1">
                                                        <table class="table1 table-striped1 table-hover  table-bordered1">
                                                            <thead>
                                                                <tr><th colspan="7" class="chairman_title"> <h3>लेखा सहायक ग्रेड "सी", लेखा सहायक ग्रेड "बी", लेखा सहायक ग्रेड "ए", कनिष्ठ सहायक</h3> </th></tr>                                                                
                                                                <tr>
                                                                    <th style="width:5%;"> स्टाफ सं. </th>
                                                                    <th style="width:26%;"> स्टाफ सदस्यों के नाम</th>
                                                                    <th style="width:13%;"> कार्यग्रहण की तारीख </th>  
                                                                    <th style="width:21%;"> पद </th>  
                                                                    <th style="width:35%;"> विभाग </th>
                                                                    <th style="width:10%;"> ईमेल </th>
                                                                    <th style="width:10%;"> टेलीफ़ोन सं. </th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
<%
                                                            for(int  j = 0; j < etotal; j++)
                                                            {
                                                                EmployeeInfo einfo = (EmployeeInfo) elist.get(j);
                                                                if(einfo != null)
                                                                {
%>
                                                                <tr>
                                                                    <td style="width:5%;"><%= einfo.getEmpno() != null ? einfo.getEmpno() : "" %></td>
                                                                    <td style="width:24%;"><%= einfo.getName() != null ? einfo.getName() : "" %></td>
                                                                    <td style="width:15%;"><%= einfo.getJoiningDate() != null ? einfo.getJoiningDate() : "" %></td>
                                                                    <td style="width:21%;"><%= einfo.getPosition() != null ? einfo.getPosition() : "" %></td>
                                                                    <td style="width:35%;"><%= einfo.getDeptName() != null ? einfo.getDeptName() : "" %></td>
                                                                    <td style="width:10%;"><%= einfo.getEmail() != null ? einfo.getEmail() : "" %></td>
                                                                    <td style="width:10%;"><%= einfo.getPhone() != null ? einfo.getPhone() : "" %></td>
                                                                </tr>
<%  
                                                                }
                                                            }
%>
                                                            </tbody>
                                                        </table>
                                                    </div>
<%
                                                    }
                                                    elist = home.getEmployeeListFromList(oelist, "16");
                                                    etotal = elist.size();
                                                    if(etotal > 0)
                                                    {
%>
                                                    <div class="table-scrollable1">
                                                        <table class="table1 table-striped1 table-hover  table-bordered1">
                                                            <thead>
                                                                <tr><th colspan="7" class="chairman_title"> <h3>संदेशवाहक</h3> </th></tr>
                                                            </thead>
                                                            <tbody>
<%
                                                            for(int  j = 0; j < etotal; j++)
                                                            {
                                                                EmployeeInfo einfo = (EmployeeInfo) elist.get(j);
                                                                if(einfo != null)
                                                                {
%>
                                                                <tr>
                                                                    <td style="width:5%;"><%= einfo.getEmpno() != null ? einfo.getEmpno() : "" %></td>
                                                                    <td style="width:24%;"><%= einfo.getName() != null ? einfo.getName() : "" %></td>
                                                                    <td style="width:15%;"><%= einfo.getJoiningDate() != null ? einfo.getJoiningDate() : "" %></td>
                                                                    <td style="width:21%;"><%= einfo.getPosition() != null ? einfo.getPosition() : "" %></td>
                                                                    <td style="width:35%;"><%= einfo.getDeptName() != null ? einfo.getDeptName() : "" %></td>
                                                                    <td style="width:10%;"><%= einfo.getEmail() != null ? einfo.getEmail() : "" %></td>
                                                                    <td style="width:10%;"><%= einfo.getPhone() != null ? einfo.getPhone() : "" %></td>
                                                                </tr>
<%  
                                                                }
                                                            }
%>                                                            
                                                            </tbody>
                                                        </table>
                                                    </div>
<%
                                                    }
                                                    elist = home.getEmployeeListFromList(oelist, "14");
                                                    etotal = elist.size();
                                                    if(etotal > 0)
                                                    {
%>
                                                    <div class="table-scrollable1">
                                                        <table class="table1 table-striped1 table-hover  table-bordered1">
                                                            <thead>
                                                                <tr><th colspan="7" class="chairman_title"> <h3>रसोइया</h3> </th></tr>
                                                            </thead>
                                                            <tbody>
<%
                                                            for(int  j = 0; j < etotal; j++)
                                                            {
                                                                EmployeeInfo einfo = (EmployeeInfo) elist.get(j);
                                                                if(einfo != null)
                                                                {
%>
                                                                <tr>
                                                                    <td style="width:5%;"><%= einfo.getEmpno() != null ? einfo.getEmpno() : "" %></td>
                                                                    <td style="width:24%;"><%= einfo.getName() != null ? einfo.getName() : "" %></td>
                                                                    <td style="width:15%;"><%= einfo.getJoiningDate() != null ? einfo.getJoiningDate() : "" %></td>
                                                                    <td style="width:21%;"><%= einfo.getPosition() != null ? einfo.getPosition() : "" %></td>
                                                                    <td style="width:35%;"><%= einfo.getDeptName() != null ? einfo.getDeptName() : "" %></td>
                                                                    <td style="width:10%;"><%= einfo.getEmail() != null ? einfo.getEmail() : "" %></td>
                                                                    <td style="width:10%;"><%= einfo.getPhone() != null ? einfo.getPhone() : "" %></td>
                                                                </tr>
<%  
                                                                }
                                                            }
%>
                                                            </tbody>
                                                        </table>
                                                    </div>
<%
                                                        }
                                                    }
                                                    oelist = home.getOfficeEmployeeListFromList(emplist, 2);
                                                    int ntotal = oelist.size();
                                                    if(ntotal > 0)
                                                    {
%>
                                                            <div class="table-scrollable1">
                                                                <table class="table1 table-striped1 table-hover  table-bordered1">
                                                                    <thead>
                                                                        <tr><th colspan="7" class="chairman_title"> <h3>एनसीएल कार्यालय</h3> </th></tr>
                                                                    </thead>
                                                                    <tbody>
<%
                                                                    for(int  j = 0; j < ntotal; j++)
                                                                    {
                                                                        EmployeeInfo einfo = (EmployeeInfo) oelist.get(j);
                                                                        if(einfo != null)
                                                                        {
%>
                                                                            <tr>
                                                                                <td style="width:5%;"><%= einfo.getEmpno() != null ? einfo.getEmpno() : "" %></td>
                                                                                <td style="width:24%;"><%= einfo.getName() != null ? einfo.getName() : "" %></td>
                                                                                <td style="width:15%;"><%= einfo.getJoiningDate() != null ? einfo.getJoiningDate() : "" %></td>
                                                                                <td style="width:21%;"><%= einfo.getPosition() != null ? einfo.getPosition() : "" %></td>
                                                                                <td style="width:35%;"><%= einfo.getDeptName() != null ? einfo.getDeptName() : "" %></td>
                                                                                <td style="width:10%;"><%= einfo.getEmail() != null ? einfo.getEmail() : "" %></td>
                                                                                <td style="width:10%;"><%= einfo.getPhone() != null ? einfo.getPhone() : "" %></td>
                                                                            </tr>
<%  
                                                                        }
                                                                    }
%>
                                                                    </tbody>
                                                                </table>
                                                            </div>
<%
                                                            }                                                            
                                                            oelist = home.getOfficeEmployeeListFromList(emplist, 2);
                                                            ntotal = oelist.size();
                                                            if(ntotal > 0)
                                                            {
%>
                                                            <div class="table-scrollable1">
                                                                <table class="table1 table-striped1 table-hover  table-bordered1">
                                                                    <thead>
                                                                        <tr><th colspan="7" class="chairman_title"> <h3>नरिमन पॉइंट कार्यालय</h3> </th></tr>
                                                                    </thead>
                                                                    <tbody>
<%
                                                                    for(int  j = 0; j < ntotal; j++)
                                                                    {
                                                                        EmployeeInfo einfo = (EmployeeInfo) oelist.get(j);
                                                                        if(einfo != null)
                                                                        {
%>
                                                                            <tr>
                                                                                <td style="width:5%;"><%= einfo.getEmpno() != null ? einfo.getEmpno() : "" %></td>
                                                                                <td style="width:26%;"><%= einfo.getName() != null ? einfo.getName() : "" %></td>
                                                                                <td style="width:13%;"><%= einfo.getJoiningDate() != null ? einfo.getJoiningDate() : "" %></td>
                                                                                <td style="width:21%;"><%= einfo.getPosition() != null ? einfo.getPosition() : "" %></td>
                                                                                <td style="width:35%;"><%= einfo.getDeptName() != null ? einfo.getDeptName() : "" %></td>
                                                                                <td style="width:10%;"><%= einfo.getEmail() != null ? einfo.getEmail() : "" %></td>
                                                                                <td style="width:10%;"><%= einfo.getPhone() != null ? einfo.getPhone() : "" %></td>
                                                                            </tr>
<%  
                                                                        }
                                                                    }
%>
                                                                    </tbody>
                                                                </table>
                                                            </div>
<%
                                                            }
%>
                                                </div>
                                            </div>
<%
                                    }
                                }   
                                else
                                {
                                    for(int o = 0; o < total; o++)
                                    {
                                        EmployeeInfo oinfo = (EmployeeInfo) olist.get(o);
                                        int officeId = oinfo.getDdlId();
                                        String officeName = oinfo.getDdlValue();
                                        ArrayList oelist = home.getOfficeEmployeeListFromList(emplist, officeId);
                                        int oetotal = oelist.size();
                                        if(oetotal > 0)
                                        {   
%>
                                            <% if(o == 0) {%><div class="portlet1 box1 green">
                                                <div class="portlet-title"><div class="caption" style="float: none; display: block;"><h2 style="text-align: center;"><%= home.getZoneHindi(i)%></h2></div></div>
                                                <div class="portlet-body"><% } %>
                                                    <div class="table-scrollable1">
                                                        <table class="table1 table-striped1 table-hover  table-bordered1">
<%
                                                            if(o == 0)
                                                            {
%>
                                                            <thead>
                                                                <tr><th colspan="7" class="chairman_title"> <h3><%= officeName%></h3> </th></tr>	
                                                                <tr>
                                                                    <th style="width:5%;"> स्टाफ सं. </th>
                                                                    <th style="width:26%;"> स्टाफ सदस्यों के नाम</th>
                                                                    <th style="width:13%;"> कार्यग्रहण की तारीख  </th>
                                                                    <th style="width:21%;"> पदनाम </th>
                                                                    <th style="width:35%;"> विभाग </th>
                                                                    <th style="width:15%;"> ईमेल </th>
                                                                    <th style="width:10%;"> टेलीफ़ोन सं. </th>
                                                                </tr>
                                                            </thead>
<%
                                                            }
                                                            else
                                                            {
%>
                                                            <thead>
                                                                <tr><th colspan="7" class="chairman_title"> <h3><%= officeName%></h3> </th></tr>
                                                            </thead>
<%
                                                            }
%>
                                                            <tbody>
<%
                                                            for(int  j = 0; j < oetotal; j++)
                                                            {
                                                                EmployeeInfo einfo = (EmployeeInfo) oelist.get(j);
                                                                if(einfo != null)
                                                                {
%>
                                                                <tr>
                                                                    <td style="width:5%;"><%= einfo.getEmpno() != null ? einfo.getEmpno() : "" %></td>
                                                                    <td style="width:26%;"><%= einfo.getName() != null ? einfo.getName() : "" %></td>
                                                                    <td style="width:13%;"><%= einfo.getJoiningDate() != null ? einfo.getJoiningDate() : "" %></td>
                                                                    <td style="width:21%;"><%= einfo.getPosition() != null ? einfo.getPosition() : "" %></td>
                                                                    <td style="width:35%;"><%= einfo.getDeptName() != null ? einfo.getDeptName() : "" %></td>
                                                                    <td style="width:10%;"><%= einfo.getEmail() != null ? einfo.getEmail() : "" %></td>
                                                                    <td style="width:10%;"><%= einfo.getPhone() != null ? einfo.getPhone() : "" %></td>
                                                                </tr>
<%  
                                                                }
                                                            }
%>  
                                                             </tbody>
                                                        </table>
                                                    </div> 
<%
                                            }
                                        }
%>
                                        </div>
                                        </div>
<%
                                    }
                                }
                            }
                            ArrayList otherlist = home.getOfficeEmployeeListFromList(emplist, 0);
                            int othertotal = otherlist.size();
                            if(othertotal > 0)
                            {
%>  
                            <div class="portlet1 box1 green">
                                <div class="portlet-title"><div class="caption" style="float: none; display: block;"><h2 style="text-align: center;">प्रतिनियुक्ति पर</h2></div></div>
                                <div class="portlet-body">
                                    <div class="table-scrollable1">
                                        <table class="table1 table-striped1 table-hover table-bordered1">
                                            <thead>                                                
                                                <tr>
                                                    <th style="width:5%;"> स्टाफ सं. </th>
                                                    <th style="width:26%;"> स्टाफ सदस्यों के नाम</th>
                                                    <th style="width:13%;"> कार्यग्रहण की तारीख  </th>
                                                    <th style="width:21%;"> पदनाम </th>
                                                    <th style="width:35%;"> विभाग </th>
                                                    <th style="width:15%;"> ईमेल </th>
                                                    <th style="width:10%;"> टेलीफ़ोन सं. </th>
                                                </tr>
                                            </thead>
                                            <tbody>
<%
                                            for(int  j = 0; j < othertotal; j++)
                                            {
                                                EmployeeInfo einfo = (EmployeeInfo) otherlist.get(j);
                                                if(einfo != null)
                                                {
%>
                                                    <tr>
                                                        <td style="width:5%;"><%= einfo.getEmpno() != null ? einfo.getEmpno() : "" %></td>
                                                        <td style="width:26%;"><%= einfo.getName() != null ? einfo.getName() : "" %></td>
                                                        <td style="width:13%;"><%= einfo.getJoiningDate() != null ? einfo.getJoiningDate() : "" %></td>
                                                        <td style="width:21%;"><%= einfo.getPosition() != null ? einfo.getPosition() : "" %></td>
                                                        <td style="width:35%;"><%= einfo.getDeptName() != null ? einfo.getDeptName() : "" %></td>
                                                        <td style="width:10%;"><%= einfo.getEmail() != null ? einfo.getEmail() : "" %></td>
                                                        <td style="width:10%;"><%= einfo.getPhone() != null ? einfo.getPhone() : "" %></td>
                                                    </tr>
<%  
                                                }
                                            }
%>  
                                            </tbody>
                                        </table>
                                    </div> 
                                </div>
<%
                                }
%>
                            </div>
                        </section>
                    </div>
            </section>
        </div>
    </div>
</div>
<div id='footer-aside'>
    <script type="text/javascript" src="<%=websitePath%>js/footer.js"></script>
</div>
<%@include file ="../logindiv.jsp"%>
    <script type="text/javascript" src="<%=websitePathcommon%>js/jquery-2.2.4.min.js"></script>
    <script type="text/javascript" src="<%=websitePathcommon%>js/jquery.min.js"></script>
    <script type="text/javascript" src="<%=websitePathcommon%>js/b_min.js"></script>
    <script type="text/javascript" src="<%=websitePathcommon%>js/webslidemenu1.js"></script>
    <script type="text/javascript" src="<%=websitePathcommon%>js/jquery-1.7.1.min.js"></script>
    <script type="text/javascript" src="<%=websitePathcommon%>js/custom.js"></script>
    <script type="text/javascript" src="<%=websitePathcommon%>js/sticky.js"></script>
    <script type="text/javascript" src="<%=websitePathcommon%>js/jquery.flexslider.js"></script>
    <script type="text/javascript" src="<%=websitePathcommon%>js/jquery.carouFredSel-5.6.1.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
    <script type="text/javascript" src="<%=websitePathcommon%>js/emailtofriend.js"></script>
        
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
finally
{
    try
    {
        if(conn != null)
            conn.close();
    }
    catch(Exception e)
    {
        e.printStackTrace();
    }
}
%>
</html>