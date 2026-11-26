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
    String websitePath = home.getMainPath("website_path");
    
    ArrayList emplist = home.getEmployeeList(conn, 1); 
    ArrayList officelist = home.getOfficeList(conn, 1);  
    ArrayList officecontact = home.getOfficeContact(conn, 1);
    conn.close();
    String date = "";    
    if(emplist.size() > 0)
    {
        EmployeeInfo binfo = (EmployeeInfo) emplist.get(0);
        if(binfo != null)
        {
            date = binfo.getDate() != null ? binfo.getDate() : "";
        }
    }
    System.out.println(date);
    int officecontacttotal = officecontact.size();
%>
<head>
    <%@page pageEncoding="UTF-8" %>
    <title>SEBI | SEBI Directory</title>
    <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="lang" content="en" />
    <meta name="title" content = "SEBI | SEBI Directory" />
    <meta name="description" content = "Securities and Exchange Board of India is made for protect the interests of investors in securities and to promote the development of, and to regulate the securities market and for matters connected therewith or incidental thereto" />
    <meta name="keywords" content = "Securities and Exchange Board of India, SEBI" />
    <link rel="shortcut icon" href="<%=websitePath%>images/icons/sebi-icon.png" type="text/css" media="all">
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
    <link rel="stylesheet" href="<%=websitePath%>fonts/fonts.css" type="text/css" />
    <link rel="stylesheet" href="<%=websitePath%>css/reset.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/style.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/modal.css" />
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
        <div class="cfc-main-header">
            <ul class="cfc-breadcrumb">
                <li><a href="<%=websitePath%>index.html" title="Go to Home Page">Home</a></li>
                <li>&raquo;</li>
                <li> <a href="<%=websitePath%>rti-act-2005.html">RTI Act, 2005</a> </li>
                <li>&raquo;</li>
                <li class="active_page">SEBI Directory</li>
            </ul>
        </div>
        <div class="main_full">
            <div id="member-wrapper" class="clearfix">						
                <section class="inner-box clearfix">
                    <h1>SEBI Directory<small>as on <%= date %></small>
                        <div class="social-share-btn">
                            <script type="text/javascript" src="<%=websitePath%>js/sharenew.js"></script>
                        </div>
                    </h1>							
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
                                            <th class="chairman_title"><h3>Telephone Number</h3></th>
                                            <th class="chairman_title"><h3>Fax Number</h3></th>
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
                                                            if(i < 7)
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
                                                <div class="portlet-title"><div class="caption" style="float: none; display: block;"><h2 style="text-align: center;">HEAD OFFICE, MUMBAI</h2></div></div>
                                                <div class="portlet-body">
                                                    <div class="table-scrollable1">
                                                        <table class="table1 table-striped1 table-hover  table-bordered1">
                                                            <thead>
                                                                <tr><th colspan="5" class="chairman_title"> <h3>Chairman</h3> </th></tr>
                                                                <tr>
                                                                    <th style="width:5%;"> Staff No </th>
                                                                    <th style="width:30%;"> Name</th>
                                                                    <th style="width:20%;"> Date of Joining  </th>
                                                                    <th style="width:30%;"> Email ID </th>
                                                                    <th style="width:15%;"> Telephone No </th>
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
                                                                <tr><th colspan="5" class="chairman_title"> <h3>Whole Time Member</h3> </th></tr>
                                                                <tr>
                                                                    <th style="width:5%;"> Staff No </th>
                                                                    <th style="width:30%;"> Name of the Staff Member</th>
                                                                    <th style="width:20%;"> Date of Joining  </th>
                                                                    <th style="width:30%;"> Email ID </th>
                                                                    <th style="width:15%;"> Telephone No </th>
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
                                                                <tr><th colspan="5" class="chairman_title"> <h3>Executive Director</h3> </th></tr> 
                                                                <tr>
                                                                    <th style="width:5%;"> Staff No </th>
                                                                    <th style="width:30%;"> Name of the Staff Member</th>
                                                                    <th style="width:20%;"> Date of Joining  </th>
                                                                    <th style="width:30%;"> Email ID </th>
                                                                    <th style="width:15%;"> Telephone No </th>                                                                    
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
                                                                <tr><th colspan="6" class="chairman_title"> <h3>Chief Vigilance Officer</h3> </th></tr>
                                                                <tr>
                                                                    <th style="width:5%;"> Staff No </th>
                                                                    <th style="width:20%;"> Name of the Staff Member</th>
                                                                    <th style="width:15%;"> Date of Joining </th>                                                                 
                                                                    <th style="width:30%;"> Department </th>
                                                                    <th style="width:20%;"> Email ID </th>
                                                                    <th style="width:10%;"> Telephone No </th>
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
                                                                    <td style="width:30%;"><%= einfo.getDeptNameDirectory() != null ? einfo.getDeptNameDirectory() : "" %></td>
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
                                                                <tr><th colspan="6" class="chairman_title"> <h3>Chief General Manager</h3> </th></tr>                                                                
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
                                                                    <td style="width:20%;"><%= einfo.getDeptNameDirectory() != null ? einfo.getDeptNameDirectory() : "" %></td>
                                                                    <td style="width:30%;"><%= einfo.getEmail() != null ? einfo.getEmail() : "" %></td>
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
                                                                <tr><th colspan="6" class="chairman_title"> <h3>General Manager</h3> </th></tr>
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
                                                                    <td style="width:20%;"><%= einfo.getDeptNameDirectory() != null ? einfo.getDeptNameDirectory() : "" %></td>
                                                                    <td style="width:30%;"><%= einfo.getEmail() != null ? einfo.getEmail() : "" %></td>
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
                                                                <tr><th colspan="6" class="chairman_title"> <h3>Deputy General Manager</h3> </th></tr>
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
                                                                    <td style="width:20%;"><%= einfo.getDeptNameDirectory() != null ? einfo.getDeptNameDirectory() : "" %></td>
                                                                    <td style="width:30%;"><%= einfo.getEmail() != null ? einfo.getEmail() : "" %></td>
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
                                                                <tr><th colspan="6" class="chairman_title"> <h3>Assistant General Manager</h3> </th></tr>                                                                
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
                                                                    <td style="width:20%;"><%= einfo.getDeptNameDirectory() != null ? einfo.getDeptNameDirectory() : "" %></td>
                                                                    <td style="width:30%;"><%= einfo.getEmail() != null ? einfo.getEmail() : "" %></td>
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
                                                                <tr><th colspan="6" class="chairman_title"> <h3>Manager</h3> </th></tr>                                                                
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
                                                                    <td style="width:20%;"><%= einfo.getDeptNameDirectory() != null ? einfo.getDeptNameDirectory() : "" %></td>
                                                                    <td style="width:30%;"><%= einfo.getEmail() != null ? einfo.getEmail() : "" %></td>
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
                                                                <tr><th colspan="6" class="chairman_title"><h3>Assistant Manager</h3> </th></tr>                                                                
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
                                                                    <td style="width:20%;"><%= einfo.getDeptNameDirectory() != null ? einfo.getDeptNameDirectory() : "" %></td>
                                                                    <td style="width:30%;"><%= einfo.getEmail() != null ? einfo.getEmail() : "" %></td>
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
                                                    elist = home.getEmployeeListFromList(oelist, "7,8,24,26,738,740,742");
                                                    etotal = elist.size();
                                                    if(etotal > 0)
                                                    {
%>
                                                    <div class="table-scrollable1">
                                                        <table class="table1 table-striped1 table-hover  table-bordered1">
                                                            <thead>
                                                                <tr><th colspan="7" class="chairman_title"> <h3>Secretary C, Secretary B, Secretary A</h3> </th></tr>
                                                                <tr>
                                                                    <th style="width:5%;"> Staff No </th>
                                                                    <th style="width:26%;"> Name of the Staff Member</th>
                                                                    <th style="width:13%;"> Date of Joining </th>  
                                                                    <th style="width:21%;"> Designation </th>  
                                                                    <th style="width:25%;"> Department </th>
                                                                    <th style="width:20%;"> Email ID </th>
                                                                    <th style="width:10%;"> Telephone No </th>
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
                                                                    <td style="width:26%;"><%= einfo.getName() != null ? einfo.getName() : "" %></td>
                                                                    <td style="width:13%;"><%= einfo.getJoiningDate() != null ? einfo.getJoiningDate() : "" %></td>
                                                                    <td style="width:21%;"><%= einfo.getPosition() != null ? einfo.getPosition() : "" %></td>
                                                                    <td style="width:25%;"><%= einfo.getDeptNameDirectory()!= null ? einfo.getDeptNameDirectory() : "" %></td>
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
                                                    elist = home.getEmployeeListFromList(oelist, "15,21,19,743");
                                                    etotal = elist.size();
                                                    if(etotal > 0)
                                                    {
%>
                                                    <div class="table-scrollable1">
                                                        <table class="table1 table-striped1 table-hover  table-bordered1">
                                                            <thead>
                                                                <tr><th colspan="7" class="chairman_title"> <h3>Account Assistant C, Account Assistant B, Account Assistant A, Jr. Assistant</h3> </th></tr>
                                                                <tr>
                                                                    <th style="width:5%;"> Staff No </th>
                                                                    <th style="width:26%;"> Name of the Staff Member</th>
                                                                    <th style="width:13%;"> Date of Joining </th>  
                                                                    <th style="width:21%;"> Designation </th>  
                                                                    <th style="width:35%;"> Department </th>
                                                                    <th style="width:10%;"> Email ID </th>
                                                                    <th style="width:10%;"> Telephone No </th>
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
                                                                    <td style="width:26%;"><%= einfo.getName() != null ? einfo.getName() : "" %></td>
                                                                    <td style="width:13%;"><%= einfo.getJoiningDate() != null ? einfo.getJoiningDate() : "" %></td>
                                                                    <td style="width:21%;"><%= einfo.getPosition() != null ? einfo.getPosition() : "" %></td>
                                                                    <td style="width:35%;"><%= einfo.getDeptNameDirectory() != null ? einfo.getDeptNameDirectory() : "" %></td>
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
                                                                <tr><th colspan="7" class="chairman_title"> <h3>Messenger</h3> </th></tr>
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
                                                                    <td style="width:26%;"><%= einfo.getName() != null ? einfo.getName() : "" %></td>
                                                                    <td style="width:13%;"><%= einfo.getJoiningDate() != null ? einfo.getJoiningDate() : "" %></td>
                                                                    <td style="width:21%;"><%= einfo.getPosition() != null ? einfo.getPosition() : "" %></td>
                                                                    <td style="width:35%;"><%= einfo.getDeptNameDirectory() != null ? einfo.getDeptNameDirectory() : "" %></td>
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
                                                                <tr><th colspan="7" class="chairman_title"> <h3>Cook</h3> </th></tr>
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
                                                                    <td style="width:26%;"><%= einfo.getName() != null ? einfo.getName() : "" %></td>
                                                                    <td style="width:13%;"><%= einfo.getJoiningDate() != null ? einfo.getJoiningDate() : "" %></td>
                                                                    <td style="width:21%;"><%= einfo.getPosition() != null ? einfo.getPosition() : "" %></td>
                                                                    <td style="width:35%;"><%= einfo.getDeptNameDirectory() != null ? einfo.getDeptNameDirectory() : "" %></td>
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
                                                                        <tr><th colspan="7" class="chairman_title"> <h3>NCL Office</h3> </th></tr>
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
                                                                                <td style="width:35%;"><%= einfo.getDeptNameDirectory() != null ? einfo.getDeptNameDirectory() : "" %></td>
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
                                                                        <tr><th colspan="7" class="chairman_title"> <h3>Nariman Point Office</h3> </th></tr>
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
                                                                                <td style="width:35%;"><%= einfo.getDeptNameDirectory() != null ? einfo.getDeptNameDirectory() : "" %></td>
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
                                                <div class="portlet-title"><div class="caption" style="float: none; display: block;"><h2 style="text-align: center;"><%= home.getZone(i)%></h2></div></div>
                                                <div class="portlet-body"><% } %>
                                                    <div class="table-scrollable1">
                                                        <table class="table1 table-striped1 table-hover table-bordered1">
<%
                                                            if(o == 0)
                                                            {
%>
                                                            <thead>
                                                                <tr><th colspan="7" class="chairman_title"> <h3><%= officeName%></h3> </th></tr>	
                                                                <tr>
                                                                    <th style="width:5%;"> Staff No </th>
                                                                    <th style="width:26%;"> Name of the Staff Member</th>
                                                                    <th style="width:13%;"> Date of Joining  </th>
                                                                    <th style="width:21%;"> Designation </th>
                                                                    <th style="width:35%;"> Department </th>
                                                                    <th style="width:10%;"> Email ID </th>
                                                                    <th style="width:10%;"> Telephone No </th>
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
                                                                    <td style="width:35%;"><%= einfo.getDeptNameDirectory() != null ? einfo.getDeptNameDirectory() : "" %></td>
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
                                <div class="portlet-title"><div class="caption" style="float: none; display: block;"><h2 style="text-align: center;">On Deputation</h2></div></div>
                                <div class="portlet-body">
                                    <div class="table-scrollable1">
                                        <table class="table1 table-striped1 table-hover table-bordered1">
                                            <thead>                                                
                                                <tr>
                                                    <th style="width:5%;"> Staff No </th>
                                                    <th style="width:26%;"> Name of the Staff Member</th>
                                                    <th style="width:13%;"> Date of Joining  </th>
                                                    <th style="width:21%;"> Designation </th>
                                                    <th style="width:35%;"> Department </th>
                                                    <th style="width:10%;"> Email ID </th>
                                                    <th style="width:10%;"> Telephone No </th>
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
                                                        <td style="width:30%;"><%= einfo.getDeptNameDirectory() != null ? einfo.getDeptNameDirectory() : "" %></td>
                                                        <td style="width:15%;"><%= einfo.getEmail() != null ? einfo.getEmail() : "" %></td>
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
</div>
<div id='footer-aside'>
    <script type="text/javascript" src="<%=websitePath%>js/footer.js"></script>
</div>
<%@include file ="../logindiv.jsp"%>
    <script type='text/javascript' src="<%=websitePath%>js/jquery-2.2.4.min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/jquery.min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/b_min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/webslidemenu1.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/jquery-1.7.1.min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/custom.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/sticky.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/jquery.flexslider.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/jquery.carouFredSel-5.6.1.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/emailtofriend.js"></script>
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