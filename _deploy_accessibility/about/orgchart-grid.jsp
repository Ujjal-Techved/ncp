<%@page language="java"%>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@page import="java.util.ArrayList"%>
<%@page import="java.io.File"%>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="com.web.sebiweb.about.AboutInfo" %>
<jsp:useBean id="orgchart" class="com.web.sebiweb.about.About" scope="page"/>
<!DOCTYPE html>
<html lang="en">
<%
try
{
//    ArrayList meetingDates = new ArrayList();
//    ArrayList meetingList = new ArrayList();
//    AboutInfo info = null;
//    String file1 = "", file2 = "", year = "";
//    int ch1 = 0, ch2 = 0;
//    if(request.getAttribute("MEETING_DATES") != null)
//        meetingDates = (ArrayList) request.getAttribute("MEETING_DATES");
    String websitePath = orgchart.getMainPath("website_path");
%>
<head>
    <meta charset="utf-8" />
    <title>SEBI | Organisation Structure</title>
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="lang" content="en" />
    <meta name="title" content = "SEBI | Organisation Structure" />
    <meta name="description" content = "Securities and Exchange Board of India is made for protect the interests of investors in securities and to promote the development of, and to regulate the securities market and for matters connected therewith or incidental thereto" />
    <meta name="keywords" content = "Securities and Exchange Board of India, SEBI" />
    <link rel="shortcut icon" href="<%=websitePath%>images/icons/sebi-icon.png" type="text/css" media="all" />
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
    <meta content="width=device-width, initial-scale=1" name="viewport" />
    <link rel="stylesheet" href="<%=websitePath%>fonts/fonts.css" type="text/css" />
    <link rel="stylesheet" href="<%=websitePath%>css/reset.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/style.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/modal.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/webslidemenu.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/responsive.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/bootstrap.min1.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/components.min1.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/layout.min.css" type="text/css" media="all" />      
    <link rel="stylesheet" href="<%=websitePath%>css/jquery.orgchart.css" type="text/css" media="all" />
    <script type="text/javascript" src="<%=websitePath%>js/jquery.min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/b_min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/webslidemenu1.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/jquery-1.7.1.min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/jquery.flexslider.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/jquery.carouFredSel-5.6.1.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/jquery.prettyPhoto.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/jflickrfeed.min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/kendo.web.min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/cufon-yui.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/custom.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/sticky.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/commonsite.js"></script>
    <style type="text/css">
        .text-center
        {
            text-align: center;
        }
    </style>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
<body id="mainContainer">
<%--<html:form action="" onsubmit="return false;" styleClass="form-horizontal">--%>
    <%@include file ="../header.jsp"%>
    <div class="wrapper clearfix" id="main-content" role="main">
        <nav class="cfc-main-header" aria-label="Breadcrumb">
            <ol class="cfc-breadcrumb">
                <li><a href="<%=websitePath%>index.html" title="Go to Home Page">Home</a></li>
                <li>&raquo;</li>
                <li> <a href="<%=websitePath%>about-sebi.html" title="Go to About SEBI Page">About SEBI</a></li>
                <li>&raquo;</li>
                <li class="active_page">Organisation Structure</li>
            </ol>
        </nav>
        <div id="member-wrapper" class="clearfix">
            <section class="inner-box clearfix">
            <h1>Organisation Structure
            </h1>
            <div class="social-share-btn"> 
                <script type="text/javascript" src="<%=websitePath%>js/sharenew.js"></script> 
            </div>
            <div class="org-main">
                <div class="navcentre">
                    <ul>
                        <li><a href="orgchart.html"><em class="fa fa-sitemap"></em> Tree View</a></li>
                        <li><a href="orgchart-grid.jsp" class="active"><em class="fa fa-table"></em> Table View</a></li>
                    </ul>
                </div>
                <div class="clear"></div>
                <div id="chartholder">
                    <div class="orgchart">
                        <table>
                            <tbody>
                                <tr>
                                    <td colspan="8"><div class="node">
                                            <div class="content">
                                                <div class="tree-m-info tree-m-right">
                                                    <h3>Shri. Tuhin Kanta Pandey</h3>
                                                    <h4>Chairman, SEBI</h4>
                                                    <h5>chairperson&#64;sebi&#46;gov&#46;in</h5>
                                                </div>
                                            </div>
                                        </div>
                                    </td>
                                </tr>
                                <tr class="lines">
                                    <td colspan="8"><div class="down"></div></td>
                                </tr>
                                
                                <tr class="lines">
                                    <td class="right">&nbsp;</td>
                                    <td class="left top">&nbsp;</td>
                                    <td class="right top">&nbsp;</td>
                                    <td class="left top">&nbsp;</td>
                                    <td class="right top">&nbsp;</td>
                                    <td class="left">&nbsp;</td>
                                </tr>
                                <tr class="nodes org_four_chart">
                                    

                                    <td colspan="2">
                                        <table>
                                            <tbody>
                                                <tr>
                                                    <td>
                                                        <div class="node2">
                                                            <div class="content">
                                                                <div class="tree-m-info">
                                                                    <h3>Shri S. K. Mohanty</h3>
                                                                    <h4>Whole-Time Member, SEBI</h4>
                                                                    <h5>skmohanty&#64;sebi&#46;gov&#46;in</h5>
                                                                    <em>Section 4(1)(d) of the SEBI Act, 1992</em>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </td>
                                                </tr>
                                            </tbody>
                                        </table>
                                    </td>
                                    <td colspan="2">
                                        <table>
                                            <tbody>
                                                <tr>
                                                    <td>
                                                        <div class="node2">
                                                            <div class="content">
                                                                <div class="tree-m-info">
                                                                    <h3>Shri Ananta Barua</h3>
                                                                    <h4>Whole-Time Member, SEBI</h4>
                                                                    <h5>anantab&#64;sebi&#46;gov&#46;in</h5>
                                                                    <em>Section 4(1)(d) of the SEBI Act, 1992</em>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </td>
                                                </tr>
                                            </tbody>
                                        </table>
                                    </td>

                                    <td colspan="2">
                                        <table>
                                            <tbody>
                                                <tr>
                                                    <td>
                                                        <div class="node2">
                                                            <div class="content">
                                                                <div class="tree-m-info">
                                                                    <h3>Shri Ashwani Bhatia</h3>
                                                                    <h4>Whole-Time Member, SEBI</h4>
                                                                    <h5>ashwanib&#64;sebi&#46;gov&#46;in</h5>
                                                                    <em>Section 4(1)(d) of the SEBI Act, 1992</em>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </td>
                                                </tr>
                                            </tbody>
                                        </table>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
            <!-- Whole Time Member -->
            <div class="details_1" id="rwtm">
                <h2 style="text-align:center;">Shri. Tuhin Kanta Pandey, Chairman</h2>
                <div class="table-scrollable scroll-table" style="width:290px;float:inherit;margin:0 auto !important;">
                    <table width="50px" class="table table-striped table-bordered table-hover bordered fix_table">
                        <tbody>
                            <tr>
                                <td class="text-center"><a href="#" id="cdcm">Communications Division</a></td>

                            </tr>
                            <tr>
                                <td class="text-center"><a href="#" id="cvoed">Vigilance Department</a></td>
                            </tr>
                            <tr>
                                <td class="text-center"><a href="#" id="iid">Internal Inspection Department</a></td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
            <!-- Shri S. K. Mohanty, Whole Time Member -->
                            <div class="clearfix"></div>
                            <div class="details_1" id="mpwtm">
                                <h2>Shri S. K. Mohanty, Whole Time Member</h2>
                                <div class="table-scrollable scroll-table">
                                    <table width="91%" class="table table-striped table-bordered table-hover bordered fix_table">
                                        <thead>
                                            <tr>
                                                <th>Department / Division</th>
                                                <th> Executive Director  </th>
                                                <th>Phone No. (+91) 022 / E-mail ID</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr>
                                                <td><p><a href="#13" id="13"><strong>Corporation Finance Department (CFD)</strong></a></p></td>
                                                <td class="text-middle" >Shri S V Murali Dhar Rao</td>
                                                <td class="text-middle" ><p>26449992<br/>mdrao&#64;sebi&#46;gov&#46;in</p></td>
                                            </tr>
                                            <tr>
                                                <td><p><a href="#" id=""><strong>Department of Economic & Policy Analysis-2        (DEPA-2) </strong></a></p></td>
                                                <td rowspan="2" class="text-middle">Shri Amarjeet Singh</td>
                                                <td rowspan="2"  class="text-middle"><p>26449991<br/>amarjeets&#64;sebi&#46;gov&#46;in</p></td>
                                            </tr>
                                            <tr>
                                                <td><p><a href="#12" id="12"><strong>Office of International Affairs (OIA) </strong></a></p></td>
                                            </tr>
                                           
                                           <!-- ---- Sujit Prasad ------ -->
                                           <tr>
                                                <td><p><a href="#" id=""><strong>Investigation Department (IVD) </strong></a></p></td>
                                                <td rowspan="2" class="text-middle">Shri Sujit Prasad</td>
                                                <td rowspan="2"  class="text-middle"><p>26449817<br/>sujitp&#64;sebi&#46;gov&#46;in</p></td>
                                            </tr>
                                            <tr>
                                                <td><p><a href="#" id=""><strong>Department of Economic and Policy Analysis-1 (DEPA-1)  </strong></a></p></td>
                                            </tr>
                                           
                                           
                                           
                                            <tr>
                                                <td><a href="#3" id="3"><strong>PACL Committee</strong></a></td>
                                                <td class="text-middle"> Shri Anand R. Baiwar</td>
                                                <td class="text-middle">26449994<br>anandrb&#64;sebi&#46;gov&#46;in
                                                </td>
                                            </tr>
                                              
                                            <tr>
                                                <td><p><a href="#16" id="16"><strong>Integrated Surveillance Department (ISD)</strong></p></td>
                                                <td class="text-middle" rowspan="2">Shri V S Sundaresan</td>
                                                <td class="text-middle" rowspan="2"><p>26449200<br/>sundaresanvs&#64;sebi&#46;gov&#46;in</p></td>
                                            </tr>
                                            <tr>
                                                <td><p><a href="#16" id="16"><strong>Regional Offices (ROs) and Local Offices (LOs)</strong></p></td>                                                                                    
                                            </tr>
                                            <tr>
                                                <td><p><a href="#16" id="16"><strong>Facilities Management Division (FMD); Protocol & Security (P&S) and Official Language Division (OLD) </strong></p></td>
                                                <td class="text-middle" rowspan="3">Shri G. P. Garg</td>
                                                <td class="text-middle" rowspan="3"><p>26449400<br/>gpg&#64;sebi&#46;gov&#46;in</p></td>
                                            </tr>
                                           
                                            <tr>
                                                <td><p><a href="#16" id="16"><strong>Information Technology Department (ITD)</strong></p></td>
                                            </tr>
                                             <tr>
                                                <td><p><a href="#16" id="16"><strong>National Institute of Securities Markets (NISM)</strong></a></p></td>

                                            <tr>

                                                <tr>
                                                <td><p><a href="#" id=""><strong>Human Resources Department (HRD) </strong></p></td>
                                                <td class="text-middle" rowspan="2">Shri A Sunil Kumar</td>
                                                <td class="text-middle" rowspan="2"><p>26449559<br/>sunilkumara&#64;sebi&#46;gov&#46;in</p></td>
                                            </tr>
                                           
                                            <tr>
                                                <td><p><a href="#" id=""><strong>Establishment Division (ESTB.) and Treasury & Accounts Division (T&A)</strong></p></td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                            </div>

                            <!-- Shri Ananta Barua, Whole Time Member -->
                            <div class="clearfix"></div>
                            <div class="details_1" id="mpwtm">
                                <h2>Shri Ananta Barua, Whole Time Member</h2>
                                <div class="table-scrollable scroll-table">
                                    <table width="91%" class="table table-striped table-bordered table-hover bordered fix_table">
                                        <thead>
                                            <tr>
                                                <th>Department / Division</th>
                                                <th> Executive Director  </th>
                                                <th>Phone No. (+91) 022 / E-mail ID</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr>
                                                <td><p><a href="#" id=""><strong>Market Regulation Department (MRD) </strong></a></p></td>
                                                <td class="text-middle">Shri Amarjeet Singh</td>
                                                <td class="text-middle"><p>26449991<br/>amarjeets&#64;sebi&#46;gov&#46;in</p></td>
                                            </tr>
                                            <tr>
                                                <td><p><a href="#"><strong>Recovery and Refund Department (RRD)</strong></a></p></td>
                                                <td class="text-middle">Shri Anand R. Baiwar</td>
                                                <td class="text-middle" ><p>26449994<br/>anandrb&#64;sebi&#46;gov&#46;in</p></td>
                                            </tr>
                                            
                                            <tr>
                                                <td><p><a href="#" id="lad"><strong>Legal Affairs Department (LAD1 & LAD2)</strong></a></p></td>
                                                <td  rowspan="2" class="text-middle">Ms. G Babita Rayudu</td>
                                                <td  rowspan="2" class="text-middle"><p>26449332<br/>babitar&#64;sebi&#46;gov&#46;in</p></td>
                                            </tr>
                                            <tr>
                                                <td><p><a href="#" id=""><strong>Enforcement Department-2 (EFD2)</strong></a></p></td>
                                            </tr>
                                            <tr>
                                                <td><p><a href="#" id="efd"><strong>Enforcement Department-1 (EFD1)</strong></a></p></td>
                                                <td rowspan="3" class="text-middle">Shri G P Garg</td>
                                                <td rowspan="3" class="text-middle"><p>26449400<br/>gpg&#64;sebi&#46;gov&#46;in</p>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td><p><a href="#" id="sec"><strong>Special Enforcement Cell (SEC)</strong></a> </p></td>                   
                                            </tr>
                                            <tr>
                                                <td><p><a href="#" id=""><strong>Board Cell, PQ Cell & RTI Cell</strong></a> </p></td>                  
                                            </tr>
                                            <tr>
                                                <td><p><a href="#" id="imd"><strong> Investment Management Department (IMD)</strong></a></p></td>
                                                <td class="text-middle">Shri Manoj Kumar</td>
                                                <td>26449260<br>manojk&#64;sebi&#46;gov&#46;in
                                                </td>
                                            </tr>
                                            <tr>
                                                <td><p><a href="#" id=""><strong>Enquiries and Adjudication Department (EAD)</strong></a></p></td>
                                                <td class="text-middle">Shri Pramod Rao</td>
                                                <td class="text-middle"><p>26449270<br/>pramodr&#64;sebi&#46;gov&#46;in</p></td>
                                            </tr>                                                                                
                                            

                                        </tbody>
                                    </table>
                                </div>          
                            </div>

                        <!-- Shri Ashwani Bhatia, Whole Time Member -->
                            <div class="clearfix"></div>
                            <div class="details_1" id="mpwtm">
                                <h2>Shri Ashwani Bhatia, Whole Time Member</h2>
                                <div class="table-scrollable scroll-table">
                                    <table width="91%" class="table table-striped table-bordered table-hover bordered fix_table">
                                        <thead>
                                            <tr>
                                                <th>Department / Division</th>
                                                <th> Executive Director  </th>
                                                <th>Phone No. (+91) 022 / E-mail ID</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            
                                            <tr>
                                                <td><p><a href="#" id=""><strong>Corporation Finance Investigation Department (CFID)</strong></a></p></td>
                                                <td rowspan="2" class="text-middle">Shri Nagendraa Parakh</td>
                                                <td rowspan="2" class="text-middle"><p>26449990<br/>nparakh&#64;sebi&#46;gov&#46;in</p></td>
                                            </tr>
                                            <tr>
                                                <td><p><a href="#"><strong>Alternative Investment Fund and Foreign Portfolio Investors Department (AFD)</strong></a></p></td>
                                            </tr>
                                            
                                            <tr>
                                                <td><p><a href="#mirsd" id=""><strong>Market Intermediaries Regulation and Supervision Department (MIRSD)</strong></a></p></td>
                                                <td class="text-middle">Shri Anand R Baiwar</td>
                                                <td class="text-middle"><p>26449994<br/>anandrb&#64;sebi&#46;gov&#46;in</p></td>
                                            </tr>                                    <tr>
                                                <td><p><a href="#" id=""><strong>Office of Investor Assistance & Education (OIAE)</strong></a></p></td>
                                                <td class="text-middle">Shri G.P. Garg</td>
                                                <td class="text-middle"><p>26449400<br/>gpg&#64;sebi&#46;gov&#46;in</p></td>
                                            </tr>  
                                            <tr>
                                                <td><p><a href="#ddhs" id=""><strong>Department of Debt and Hybrid Securities (DDHS)</strong></a></p></td>
                                                <td class="text-middle">Shri Pramod Rao</td>
                                                <td class="text-middle"><p>26449270<br/>pramodr&#64;sebi&#46;gov&#46;in</p></td>
                                            </tr>
                                                                                       
                                              

                                        </tbody>
                                    </table>
                                </div>          
                            </div>

                             <!-- ====================== -->

                            <div class="clearfix"></div>
                            <div class="details_1" id="mpwtm">
                                <h2>Chairman - Direct</h2>
                                <div class="table-scrollable scroll-table">
                                    <table width="91%" class="table table-striped table-bordered table-hover bordered fix_table">
                                        <thead>
                                            <tr>
                                                <th>Department / Division</th>
                                                <th> Department / Division Head </th>
                                                <th>Phone No. (+91 022 for Mumbai Office) & E-mail ID</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            
                                            <tr id="cvoed">
                                                <td><p><a href="#" ><strong>Vigilance Department (VD)</strong></a></p></td>
                                                <td  class="text-middle">Shri A Sunil Kumar, Chief Vigilance Officer (CVO)</td>
                                                <td class="text-middle"><p>cvo&#64;sebi&#46;gov&#46;in</p></td>

                                            </tr>
                                            <tr>
                                                <td><p><a href="#" id=""><strong>Internal Inspection Department (IID)</strong></a></p></td>
                                                <td  class="text-middle">Shri A Sunil Kumar, ED</td>
                                                <td class="text-middle"><p>iid&#64;sebi&#46;gov&#46;in</p></td>
                                            </tr>
                                            
                                            <tr>
                                                <td><p><a href="#" id=""><strong>Communications Division </strong></a></p></td>
                                                <td class="text-middle">Shri N Hariharan, CGM</td>
                                                <td class="text-middle"><p>26449880<br/>hariharan&#64;sebi&#46;gov&#46;in</p></td>
                                            </tr>                                
                                        </tbody>
                                    </table>
                                </div>          
                            </div>
<!-- ================================================================= -->


                            <div class="clearfix"></div>
                            <div class="portlet purple" style="margin-top: 10px;">
                                <div class="table-scrollable scroll-table">
                                    <div align="left">
                                        <table class="table table-striped table-bordered table-hover background" id="cdcm">
                                            <thead>
                                                <tr>
                                                    <th width="339" class="background-1" id="cvo" scope="col">Department/ Division</th>
                                                    <th width="391" class="background-1" scope="col"> Division </th>
                                                    <th width="392" class="background-1" scope="col">Department / Division Head</th>
                                                    <th width="149" class="background-1" scope="col">Phone No.(+91 022 for Mumbai Office) &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th>
                                                    <th width="250" class="background-1" id="" scope="col"> Email ID </th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <tr>
                                                    <td id="iid" rowspan="2"><strong>RTI Appellate Authority </strong></td>
                                                    <td>For matters related to MIRSD, PACL,  Recovery and Refund Department  </td>
                                                    <td>Shri A Sunil Kumar, ED</td>
                                                    
                                                    <td class="text-middle"><p>26449559</td>
                                                    <td>sunilkumara&#64;sebi&#46;gov&#46;in</p></td>
                                                </tr>
                                                <tr>
                                                     
                                                    <td>For all other matters  </td>
                                                    <td>Shri Anand R. Baiwar, ED</td>
                                                    <td class="text-middle"><p>26449994</td>
                                                    <td>anandrb&#64;sebi&#46;gov&#46;in</p></td>
                                                </tr>
                                                <tr>
                                                    <td  colspan="5" >&nbsp;</td>
                                                </tr>
                                                <tr>
                                                    <td id="rtied"><strong>Central Public Information Officer (CPIO)</strong></td>
                                                    <td>&nbsp;</td>
                                                    <td>Shri Santosh Kumar Sharma, CGM  </td>
                                                    <td class="text-middle"><p>26449330</td>
                                                    <td>santoshks&#64;sebi&#46;gov&#46;in</p></td>
                                                </tr>
                                                <tr>
                                                    <td colspan="5">&nbsp;</td>
                                                </tr>

                                                <tr>
                                                    <td id="cdcm"><strong>Chief Financial Officer (CFO) </strong></td>
                                                    <td >&nbsp;</td>
                                                    <td >Shri Parag Basu, CGM</td>
                                                    <td class="text-middle"><p>26449360</td>
                                                    <td>paragb&#64;sebi&#46;gov&#46;in</p></td>
                                                </tr>
                                                <tr>
                                                    <td colspan="5">&nbsp;</td>
                                                </tr>

                                                <tr>
                                                    <td id="cdcm"><strong>Chief Information Security Officer (CISO) </strong></td>
                                                    <td >&nbsp;</td>
                                                    <td >Shri Avneesh Pandey, CGM</td>
                                                    <td class="text-middle"><p>26449640</td>
                                                    <td>avneesh&#64;sebi&#46;gov&#46;in</p></td>
                                                </tr>

                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                            </div>
<!-- ======================================================================================= -->
<!-- ====================================================================================== -->
<div class="clearfix"></div>
                            <div class="portlet purple" style="margin-top: 10px;">
                                <div class="table-scrollable scroll-table">
                                    <div align="left">
                                        <table class="table table-striped table-bordered table-hover background" id="cdcm">
                                            <thead>
                                                <tr>
                                                    <th width="389" class="background-1" id="cvo" scope="col">Department/ Division</th>
                                                    <th width="391" class="background-1" scope="col"> Division / Vertical </th>
                                                    <th width="392" class="background-1" scope="col">Deapartment / Vertical Head / Division Chief</th>
                                                    <th width="393" class="background-1" scope="col">Phone No.(+91 022 for Mumbai Office) &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th>
                                                    <th width="394" class="background-1" id="cvoed" scope="col"> Email ID </th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <tr>
                                                    <td width="389" rowspan="10" class="text-middle"  id="cdmrdwtm"><strong>Market Regulation Department (MRD) </strong></td>
                                                    <td width="391">MRD</td>
                                                    <td width="392">Shri B Rajendran, CGM </td>
                                                    <td width="393">26449276</td>
                                                    <td width="394"> rajendranb&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td width="391">MRD</td>
                                                    <td width="392">Shri Debashis Bandyopadhyay, CGM</td>
                                                    <td>26449243</td>
                                                    <td>debashisb&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td width="391">MRD_RAC1 (Commodities)</td>
                                                    <td width="392">Shri Sandeep Kriplani, GM</td>
                                                    <td>26449265</td>
                                                    <td>sandeepk&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td width="391">MRD_RAC2 </td>
                                                    <td width="392">Shri Susanta Kumar Sahoo, DGM</td>
                                                    <td>26449585</td>
                                                    <td>sksahoo&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td>MRD_SEC1</td>
                                                    <td>Shri Lamber Singh, DGM</td>
                                                    <td>26449667</td>
                                                    <td>lambers&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td width="391">MRD_SEC2</td>
                                                    <td width="392">Shri Nirdosh Rajan Minz, DGM</td>
                                                    <td>26449520</td>
                                                    <td>nirdoshrm&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td width="391">MRD_SEC3</td>
                                                    <td>Ms. Richa Goel Agarwal, GM</td>
                                                    <td>26449596</td>
                                                    <td><a href="mailto:chhavim&#64;sebi&#46;gov&#46;in">richag&#64;sebi&#46;gov&#46;in</a></td>
                                                </tr>
                                                
                                                 <tr>
                                                    <td width="391">MRD_PoD1 (Commodities)</td>
                                                    <td width="392">Shri Naveen Sharma, GM</td>
                                                    <td>26449709</td>
                                                    <td>naveens&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td width="391">MRD_PoD2 (Regulatory)</td>
                                                    <td width="392">Shri Vishal Shukla, GM</td>
                                                    <td>2644-9959</td>
                                                    <td>vishals&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td width="293">MRD_PoD3 (Developmental)</td>
                                                    <td width="178">Shri Hruda Ranjan Sahoo, DGM</td>
                                                    <td>26449586</td>
                                                    <td>hrsahoo&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                

                                                <!-- ======================= -->
                                                <tr>
                                                    <td colspan="6" class="text-middle" >&nbsp;</td>
                                                </tr>
                                                <!-- ======================= -->
                                                <tr>
                                                    <td rowspan="13" class="text-middle" id="cfd"><strong>Corporation Finance Department(CFD)</strong></td>
                                                    <td width="293">CFD -  Division of Issues and Listing (DIL) - RAC and PoD</td>
                                                    <td width="178">Shri Jeevan Sonparote, CGM</td>
                                                    <td width="149">26449110</td>
                                                    <td width="250">jeevans&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td width="293">CFD - Division of Corporation Restructuring (DCR) RAC and SEC</td>
                                                    <td width="178">Shri K Saravanan, CGM</td>
                                                    <td>26449220</td>
                                                    <td>saravanank&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td width="293">CFD_RAC_DIL1</td>
                                                    <td width="178">Shri E Balasubramanian, DGM</td>
                                                    <td>26449195</td>
                                                    <td>ebala&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td width="293">CFD_RAC_DIL2 </td>
                                                    <td width="178" rowspan="2" class="text-middle">Ms. Vandana Joglekar, DGM</td>
                                                    <td rowspan="2" class="text-middle">26449639</td>
                                                    <td rowspan="2" class="text-middle">vandanaj&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td width="293">CFD_RAC_DIL3</td>
                                                </tr>
                                                <tr>
                                                    <td width="293">CFD_PoD1</td>
                                                    <td width="178" rowspan="2" class="text-middle">Ms. Yogita Shrikant Jadhav, GM</td>
                                                    <td rowspan="2" class="text-middle">26449583</td>
                                                    <td rowspan="2" class="text-middle">yogitag&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td width="293">CFD_PoD2</td>
                                                </tr>
                                                <tr>
                                                    <td width="293">CFD_SEC1 (Compliance monitoring)</td>
                                                    <td width="178">Shri Achal Singh, GM</td>
                                                    <td>26449619</td>
                                                    <td>achals&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td width="293">CFD_SEC2 (Compliance monitoring & Reg-Tech)</td>
                                                    <td width="178">Ms Surabhi Gupta, GM</td>
                                                    <td>26449315</td>
                                                    <td>surabhig&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td width="293">CFD_SEC3 (Complaince monitoring & Merchant Banker & Banker to Issue)</td>
                                                    <td width="178">Shri Atul Agarwal, DGM</td>
                                                    <td>26449725</td>
                                                    <td>atula&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td width="293">CFD_SEC4 (Compliance monitoring)</td>
                                                    <td width="178">Shri Dipanjan Mitra, DGM</td>
                                                    <td>26449204</td>
                                                    <td>dipanjanm&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td width="293">CFD_RAC_DCR1</td>
                                                    <td width="178">Ms. Kranti Sardesai, DGM</td>
                                                    <td>26449115</td>
                                                    <td>krantip&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td width="293">CFD_RAC_DCR2</td>
                                                    <td width="178">Shri Venkateshwarlu Tutturu, DGM</td>
                                                    <td>26449223</td>
                                                    <td>venkateshwarlut&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <!-- ==================== -->
                                                <tr>
                                                    <td colspan="12" class="text-middle">&nbsp;</td>
                                                </tr>
                                                <!-- ========= -->

                                                 <tr>
                                                    <td rowspan="7" id="cfid" class="text-middle"><strong>Corporation Finance Investigation Department (CFID)</strong></td>
                                                    <td >CFID</td>
                                                    <td width="178">Shri Sanjay C Purao, CGM</td>
                                                    <td width="149">26449343</td>
                                                    <td width="250">sanjayp&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td width="178">CFID_SEC1</td>
                                                    <td width="178">Ms. Sareena P U, DGM</td>
                                                    <td>26449214</td>
                                                    <td>sareenap&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td width="178">CFID_SEC2</td>
                                                    <td width="178">M A Shinod, DGM</td>
                                                    <td>26449635</td>
                                                    <td>shinod&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td width="178">CFID_SEC3</td>
                                                    <td width="178">Shri Deepesh M U, DGM</td>
                                                    <td>26449486</td>
                                                    <td>deepeshmu&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td width="178">CFID_SEC4</td>
                                                    <td width="178">Shri Parma Nand, DGM</td>
                                                    <td>26449134</td>
                                                    <td>parmanand&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td width="178">CFID_TPD</td>
                                                    <td width="178">Ms. Prachi Amit Nadkar, DGM</td>
                                                    <td>26449656</td>
                                                    <td>prachin&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td width="178">CFID Co-ordination</td>
                                                    <td width="178">Shri Sivaram P Krishnan, DGM</td>
                                                    <td>26449423</td>
                                                    <td>sivarampk&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                
                                                
                                                
                                                
                                                <!-- ===================== -->
                                                <tr>
                                                    <td colspan="5" >&nbsp;</td>
                                                </tr>

                                                <!-- ====================== -->
                                                <tr>
                                                    <td rowspan="11" id="dept_imd" class="text-middle"><strong>Investment Management Department (IMD)</strong></td>
                                                    <td width="293">IMD (MF/PMS/CIS)</td>
                                                    <td width="178">Dr. Ruchi Chojer, CGM</td>
                                                    <td width="149">26449310             </td>
                                                    <td width="250">ruchic&#64;sebi&#46;gov&#46;in</td>

                                                </tr>
                                                <tr>
                                                    <td width="293">IMD</td>
                                                    <td>Shri Bithin Mahanta, GM</td>
                                                    <td>26449634</td>
                                                    <td>bithinm&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td width="293">IMD_RAC1</td>
                                                    <td width="178">Ms. Anupma Chadha, DGM</td>
                                                    <td>26449319</td>
                                                    <td>anupmac&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td width="293">IMD_RAC2</td>
                                                    <td width="178">Ms. Vishakha More, DGM</td>
                                                    <td>26449206</td>
                                                    <td>vishakham&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td width="293">IMD_PoD1</td>
                                                    <td width="178">Ms. Manaswini Mahapatra, GM</td>
                                                    <td>26449375</td>
                                                    <td>manaswinim&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td>IMD_PoD2</td>
                                                    <td>Ms. Chhavi Kapoor, GM</td>
                                                    <td>26449112</td>
                                                    <td>chhavim&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td>IMD_SEC1</td>
                                                    <td>Shri Chetan Babulal Fumakiya, DGM</td>
                                                    <td>26449823</td>
                                                    <td>chetanf&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td>IMD_SEC2</td>
                                                    <td>Ms Rajani R Agadi-Kori, DGM</td>
                                                    <td>26449898</td>
                                                    <td>rajaniu&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td>IMD_SEC3</td>
                                                    <td>Ms. Priyanka Mahapatra, DGM</td>
                                                    <td>26449274</td>
                                                    <td>priyankam&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td>IMD_SEC4</td>
                                                    <td>Shri R Anand, DGM</td>
                                                    <td>26449237</td>
                                                    <td>anandr&#64;sebi&#46;gov&#46;in</td>
                                                </tr>
                                                <tr>
                                                    <td></td>
                                                    <td></td>
                                                    <td></td>
                                                    <td></td>
                                                </tr>

                                                 <!-- ====== -->
                                                 <tr>
                                                    <td colspan="5" id="depawtm">&nbsp;</td>
                                                </tr>

                                            <tr>
                                                <td class="text-middle" id="afd" rowspan="4"><strong>Alternative Investment Fund and Foreign Portfolio Investors Department -I</strong></td>
                                                <td class="text-middle">AFD-I (AIF/VCF/FVCI)</td>
                                                <td>Shri Shashikumar Valsakumar, CGM</td>
                                                <td>26449203</td>
                                                <td>shashikumarv&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td class="text-middle">AFD-I_SEC</td>
                                                <td>Shri Rajesh Anand Gujjar, GM</td>
                                                <td>26449232</td>
                                                <td>rajeshg&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td class="text-middle">AFD-I_RAC</td>
                                                <td>Ms Deepti Agarwal, GM</td>
                                                <td>26449616</td>
                                                <td>deeptiv&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td class="text-middle">AFD-I_PoD</td>
                                                <td>Shri Sanjay Singh Bhati, DGM</td>
                                                <td>26449222</td>
                                                <td>ssbhati&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td class="text-middle" id="afd2" rowspan="2"><strong>Alternative Investment Fund and Foreign Portfolio Investors Department -II </strong></td>
                                                <td class="text-middle">AFD-II (FPI, Custodian & DDPs)</td>
                                                <td>Shri Amit Tandon, GM</td>
                                                <td>26449373</td>
                                                <td>amitt&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td class="text-middle">AFD-II_RAC_POD_SEC</td>
                                                <td>Shri Chandrakanta Mitra, DGM</td>
                                                <td>26449548</td>
                                                <td>cmitra&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                             <tr>
                                                    <td colspan="5" id="depawtm">&nbsp;</td>
                                                </tr>


                                            <tr>
                                                <td class="text-middle" rowspan="4" id="ddhs"><strong>Department of Debt and Hybrid Securities (DDHS) </strong></td>
                                                <td>Department of Debt and Hybrid Securities (DDHS)</td>
                                                <td>Ms. Harini Balaji, CGM</td>
                                                <td>26449372</td>
                                                <td>harinib&#64;sebi&#46;gov&#46;in </td>
                                            </tr>
                                            <tr>
                                                <td>DDHS_RAC1_PoD1 (Non-convertible securities and Debenture Trustees)</td>
                                                <td>Shri Pradeep Ramakrishnan, GM</td>
                                                <td>26449246</td>
                                                <td>pradeepr&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>DDHS_RAC2_PoD2 (REITs, INVITs and CRAs)</td>
                                                <td>Ms Deena Venu Sarangadharan,DGM</td>
                                                <td>26449266</td>
                                                <td>deenar&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>DDHS_SEC</td>
                                                <td>Shri Ashok Nimbekar, DGM</td>
                                                <td>26449837</td>
                                                <td>ashokn&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <!-- ================= -->
                                            <tr>
                                                <td colspan="5" id="depawtm">&nbsp;</td>
                                            </tr>

                                            <tr>
                                                <td rowspan="9" id ="dep_ep" class="text-middle" id="depa"><strong>Department of Economic & Policy Analysis (DEPA)</strong></td>
                                            </tr>
                                            <tr>
                                                <td>Department of Economic and Policy Analysis-I (DEPA-I)</td>
                                                <td>Shri Prabhas Kumar Rath, GM</td>
                                                <td>26449772</td>
                                                <td>prabhasr&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td> Regulatory Research Division-1 (DEPA-I_RRD1)</td>
                                                <td>Ms. Deepthi L.S, GM</td>
                                                <td>26449286</td>
                                                <td>deeptil&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td> Regulatory Research Division-2 (DEPA-I_RRD2)</td>
                                                <td>Ms. Jeny John, GM</td>
                                                <td>26449715</td>
                                                <td>jenyj&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Financial Sector and Economic Analysis Cell (DEPA I_FSEAC)</td>
                                                <td>Shri Venkateswaran Ramakrishnan, DGM</td>
                                                <td>26449215</td>
                                                <td>venkateswaran&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Commodity Research Division (DEPA-I_CRD 1)</td>
                                                <td>Dr. Deepali Dixit, DGM </td>
                                                <td>26449558</td>
                                                <td>deepalid&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Commodity Research Division (DEPA-I_CRD 2)</td>
                                                <td>Shri Sudhakar B Khairnar, DGM</td>
                                                <td>26449209</td>
                                                <td>sudhakark&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Department of Economic and Policy Analysis-II (DEPA-II)</td>
                                                <td rowspan="2" class="text-middle">Shri Prabhas Kumar Rath, GM</td>
                                                <td rowspan="2" class="text-middle">26449772</td>
                                                <td rowspan="2" class="text-middle">prabhasr&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Systemic Stability Unit and Market Data Advisory Committee (DEPA-II_SSU_MDAC)</td>
                                                
                                            </tr>
                                            <!-- =================== -->
                                            <tr>
                                                <td colspan="5" id="eadwtm">&nbsp;</td>
                                            </tr>

                                            <tr>
                                                <td rowspan="11" class="text-middle" id="ead"><strong>Enquiries and Adjudication Department (EAD)</strong></td>
                                                <td class="text-middle">EAD-1</td> 
                                                <td width="178">Shri Sahil Malik, GM</td>
                                                <td width="149">26449230</td>
                                                <td>sahilm&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>EAD-2</td>
                                                <td>Shri N Hariharan, CGM</td>
                                                <td>26449880</td>
                                                <td>hariharan&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>EAD-3</td>
                                                <td>Ms Barnali Mukherjee, CGM</td>
                                                <td>26449660</td>
                                                <td>barnalim&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>EAD-4</td>
                                                <td>Shri G Ramar, CGM</td>
                                                <td>26449189</td>
                                                <td>ramarg&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            
                                            <tr>
                                                <td>EAD-5</td>
                                                <td>Ms. Anitha Anoop, CGM</td>
                                                <td>26449416</td>
                                                <td>anithal&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>EAD-6</td>
                                                <td>Ms. Geetha G, CGM</td>
                                                <td>26449540 </td>
                                                <td>geethag&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>EAD-7</td>
                                                <td></td>
                                                <td></td>
                                                <td></td>
                                            </tr>
                                            <tr>
                                                <td>EAD-8</td>
                                                <td>Ms. Asha Shetty, CGM</td>
                                                <td>26449258</td>
                                                <td>ashas&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>EAD-9</td>
                                                <td>Shri Vijayant Kumar Verma, GM</td>
                                                <td>26449036</td>
                                                <td>vijayantkv&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>EAD-10</td>
                                                <td>Ms Soma Majumder, GM</td>
                                                <td>26449440</td>
                                                <td>somam&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>EAD - Co-ordination</td>
                                                <td>Shri Arvind Kumar, DGM</td>
                                                <td>26449524</td>
                                                <td>arvindk&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td colspan="5" id="mirsdwtm">&nbsp;</td>
                                            </tr>

                                            <tr>
                                                <td rowspan="13" class="text-middle" id="mirsd"><strong>Market Intermediaries Regulation and Supervision Department (MIRSD)</strong></td>
                                                <td width="293">MIRSD - RAC & PoD</td>
                                                <td width="178">Shri Deepak A Trivedi, CGM</td>
                                                <td width="149">26449753</td>
                                                <td width="250">dtrivedi&#64;sebi&#46;gov&#46;in</td>
                                            </tr>

                                            <tr>
                                                <td>MIRSD - SEC</td>
                                                <td>Shri Sharad K Sharma, CGM</td>
                                                <td>26449443</td>
                                                <td>sharads&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>MIRSD_RAC1- Division of Registration-1 (Trading Member, Clearing Member, DP)</td>
                                                <td>Shri N. Murali Krishnan, GM</td>
                                                <td>26449172</td>
                                                <td>muralikn&#64;sebi&#46;gov&#46;in </td>
                                            </tr>
                                            <tr>
                                                <td>MIRSD_RAC2 - Division of Registration-2 (MB, RTA, BTI, RA, IA)</td>
                                                <td>Ms. Amrita Shukla, DGM</td>
                                                <td>26449882</td>
                                                <td>amrita&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>MIRSD_PoD 1- Division of Policy - Regulatory</td>
                                                <td>Ms Aradhana Verma, DGM</td>
                                                <td>26449633</td>
                                                <td>aradhanad&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>MIRSD_PoD 2- Divison of Policy - Development</td>
                                                <td>Shri Amit Kapoor, GM</td>
                                                <td>26449374</td>
                                                <td>amitk&#64;sebi&#46;gov&#46;in</td>
                                                
                                            </tr>
                                           
                                            <tr>
                                                <td>MIRSD-SEC1 - Division of Supervision 1</td>
                                                <td>Shri Pranjal Jayaswal, GM</td>
                                                <td>26449402</td>
                                                <td>pranjal&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>MIRSD-SEC2 - Division of Supervision 2</td>
                                                <td>Shri Aman Jain, GM</td>
                                                <td>26449968</td>
                                                <td>amanj&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>MIRSD-SEC3 - Division of Supervision 3 & Complaints</td>
                                                <td>Ms. Rachna Anand, GM</td>
                                                <td>26449582</td>
                                                <td>rachnaa&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>MIRSD_SEC4 - Division of Post Inspection Enforcement Action</td>
                                                <td>Shri Narendra Rawat, GM</td>
                                                <td>26449383</td>
                                                <td>narendrar&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>MIRSD_SEC5 - Division of FATF</td>
                                                <td>Ms. Sapna Sinha, DGM</td>
                                                <td>26449748</td>
                                                <td>
                                                    sapnas&#64;sebi&#46;gov&#46;in
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>MIRSD_TPD</td>
                                                <td>Shri Vishal Mahadev Padole, DGM</td>
                                                <td>26449247</td>
                                                <td>vishalp&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td></td>
                                                <td></td>
                                                <td></td>
                                                <td></td>
                                            </tr>
                                            <tr>
                                                <td colspan="5" class="text-middle" id="efdwtm">&nbsp;</td>
                                            </tr>
                                            <tr>
                                                <td rowspan="6" class="text-middle"><strong>Legal Affairs Department1 (LAD1)</strong></td>
                                            </tr>
                                            <tr>
                                                <td width="293">Legal Affairs Department1 (LAD1)</td>
                                                <td>Shri    Vijayakrishnan G., CGM</td>
                                                <td>26449824</td>
                                                <td>vijayakrishnang&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Division of Policy-I (LAD1_DoP1)</td>
                                                <td>Durgesh Kumar Thakur, DGM</td>
                                                <td>26449144</td>
                                                <td>
                                                    durgeshkt&#64;sebi&#46;gov&#46;in
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>Division of Policy-II (LAD1_DoP2)</td>
                                                <td>Ms. Sakkeena P.V, GM</td>
                                                <td>26449552</td>
                                                <td>sakkeenapv&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Division of Policy-III (LAD1_DoP3)</td>
                                                <td>Shri Mohamed Rahaz P.M., DGM</td>
                                                <td>26449863</td>
                                                <td>mohamedr&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Division of Policy-IV (LAD1_DoP4)</td>
                                                <td>Ms. Sudha Rani Thirukonda, DGM</td>
                                                <td>26449659</td>
                                                <td>sudharrt&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td colspan="5" class="text-middle" id="efdwtm">&nbsp;</td>
                                            </tr>
                    
                                            <tr>
                                                <td rowspan="5" class="text-middle"><strong>Legal Affairs Department2 (LAD2)</strong></td>
                                                <td width="293">Legal Affairs Department2 (LAD2)</td>
                                                <td width="178">Shri D.V. Sekhar,  CGM</td>
                                                <td width="149">26449570</td>
                                                <td width="250">dvsekhar&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            
                                            <tr>
                                                <td width="293">Divisions of Regulatory Assistance-1 (LAD2_DRA1)</td>
                                                <td>Shri Sharika K. G. , DGM</td>
                                                <td>26449142</td>
                                                <td>sharikakg&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="293">Divisions of Regulatory Assistance-II (LAD2_DRA2)</td>
                                                <td>Shri Amitesh Kumar, DGM</td>
                                                <td>26449574</td>
                                                <td>amiteshk&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="293">Divisions of Regulatory Assistance-III (LAD2_DRA3)</td>
                                                <td>Ms. Kshama Prashant Wagherkar, DGM</td>
                                                <td>26449842</td>
                                                <td>kshamac&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="293">Divisions of Regulatory Assistance-IV (LAD2_DRA4)</td>
                                                <td>Shri Benoy Melshiyar, DGM</td>
                                                <td>26449573</td>
                                                <td>benoym&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                           <tr>
                                                <td colspan="5" class="text-middle" id="efdwtm">&nbsp;</td>
                                            </tr>


                                            <tr>
                                                <td rowspan="3" class="text-middle"><strong>Office of WTM</strong></td>
                                                <td width="293">OWTM (Shri S. K. Mohanty)</td>
                                                <td>Shri Rakesh Kumar Singh, GM</td>
                                                <td>26449614</td>
                                                <td>rakeshs&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="293">OWTM (Shri Ananta Barua)</td>
                                                <td>Shri Anubhav Roy, DGM</td>
                                                <td>26449790</td>
                                                <td>anubhavr&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                             <tr>
                                                <td width="293">OWTM (Shri Ashwani Bhatia)</td>
                                                <td>Shri Alvine Ethan Lyngwa, DGM</td>
                                                <td>26449539</td>
                                                <td>alvinel&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td colspan="5" class="text-middle" id="efdwtm">&nbsp;</td>
                                            </tr>
                                            <tr>
                                                <td rowspan="11" class="text-middle"><strong>Enforcement Department- 1 (EFD-1)</strong></td>
                                                <td width="293">EFD1</td>
                                                <td width="178">Shri Jayanta Jash, CGM</td>
                                                <td width="149">26449430</td>
                                                <td width="250">jayantaj&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>EFD1-Division of Regulatory Action-1 (DRA-1)</td>
                                                <td>Shri Robin Joseph Baby, DGM</td>
                                                <td>26449566</td>
                                                <td>rjbaby&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>EFD1-Division of Regulatory Action-2 (DRA-2)</td>
                                                <td>Shri Binod Kumar Sharma, DGM</td>
                                                <td>26449870</td>
                                                <td>binodks&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>EFD1-Division of Regulatory Action-3 (DRA-3)</td>
                                                <td>Ms Bhavana Ravi Kumar, GM</td>
                                                <td>26449822</td>
                                                <td>bhavanaravi&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>EFD1-Division of Regulatory Action-4 (DRA-4)</td>
                                                <td>Shri Ashutosh Arun, DGM</td>
                                                <td>26449517</td>
                                                <td>ashutosha&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>EFD1-Division of Regulatory Action-5 (DRA-5)</td>
                                                <td>Shri Sandeep Deore, GM</td>
                                                <td>26449530</td>
                                                <td>sandeepd&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>EFD1-Division of Regulatory Action-5 (DRA-6)</td>
                                                <td>Ms. Rajeshwari Rath, DGM</td>
                                                <td>26449326</td>
                                                <td>rajeswarir&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            
                                            <tr>
                                                <td>EFD1-File and Database Management Division-1(FDM1)</td>
                                                <td>Shri Chakravarti T V V P S Tummalapalli, GM</td>
                                                <td>26449279</td>
                                                <td>chakravartit&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>EFD1-File and Database Management Division-2(FDM2)</td>
                                                <td>Shri Ram Rudra Murari, DGM</td>
                                                <td>26449714</td>
                                                <td>ramrudram&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>EFD-1 Co-ordination</td>
                                                <td>Shri S Dhakshinamurthy, DGM</td>
                                                <td>26449779</td>
                                                <td>dhakshinamurthys&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Special Enforcement Cell (EFD1_SEC)</td>
                                                <td>Shri Chakravarti T V V P S Tummalapalli, GM</td>
                                                <td>26449279</td>
                                                <td>chakravartit&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                             <tr>
                                                <td colspan="5" id="oiaewtm2">&nbsp;</td>
                                            </tr>

                                                                                                                <tr>
                                                <td rowspan="8" class="text-middle"><strong>Enforcement Department-2 (EFD-2)</strong></td>
                                                <td width="293">EFD2</td>
                                                <td width="178">Shri Biju S, CGM</td>
                                                <td width="149">26449350</td>
                                                <td width="250">bijus&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td rowspan="2" width="293">Settlement Division (EFD2_SD)</td>
                                                <td width="178">Ms. Medha Sonparote, GM </td>
                                                <td width="149">26449312</td>
                                                <td width="250">medhad&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="178">Ms. Jayamanju, DGM</td>
                                                <td width="149">26449239</td>
                                                <td width="250">jayamanjus&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="293">SAT Litigation Division (EFD2 SATLIT)</td>
                                                <td>Shri Pradeep Kumar, DGM</td>
                                                <td>26449844</td>
                                                <td>pradeepkr&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>  
                                            <tr>
                                                <td width="293">SAT Litigation Division (EFD2_SLD-2)</td>
                                                <td>Ms Anju Mahendra, DGM</td>
                                                <td>26449533</td>
                                                <td>anjum&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="293">Division of Prosecution (EFD2_PROS)</td>
                                                <td>Shri Ratan Lal Jat, DGM</td>
                                                <td>26449016</td>
                                                <td>rljat&#64;sebi&#46;gov&#46;in</td>
                                            </tr>

                                            <tr>
                                                <td width="293">Division of Prosecution (EFD2_PROS-2)</td>
                                                <td width="178">Shri Parag Kumar Sinha, DGM</td>
                                                <td>26449442</td>
                                                <td>pksinha&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td colspan="5" id="oiaewtm">&nbsp;</td>
                                            </tr>

                                            <tr>
                                                <td rowspan="5" class="text-middle" id="rrd"><strong>Recovery and Refund Department (RRD)</strong></td>
                                                <td width="293">RRD</td>
                                                <td width="178">Shri D    Sura Reddy, CGM</td>
                                                <td width="149">26449140</td>
                                                <td width="250">dsr&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="293">Division-I (RRD_D-I)</td>
                                                <td>Shri Jai Parkash, DGM</td>
                                                <td>26449513</td>
                                                <td>jais&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="293">Division-II (RRD_D-II)</td>
                                                <td>Ms. Suchismita sahoo, DGM</td>
                                                <td>26449385</td>
                                                <td>suchismitas&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="293">Division-III (RRD_D-III)</td>
                                                <td width="178">Ms. Srishti Sushant Ambokar, DGM</td>
                                                <td>26449354</td>
                                                <td>srishtijc&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="293">RRD_PoD_TPD</td>
                                                <td>Shri Jai Sebastian, GM</td>
                                                <td>26449542</td>
                                                <td>jaip&#64;sebi&#46;gov&#46;in</td>
                                            </tr>

                                            <tr>
                                                <td colspan="5" id="oiaewtm">&nbsp;</td>
                                            </tr>

                                            <tr>
                                                <td rowspan="7" class="text-middle" id="oiae"><strong>Office of Investor Assistance and Education(OIAE)</strong></td>
                                                <td class="text-middle" rowspan="2">Investor Awareness Division-1 (OIAE_IAD-1)</td>
                                                <td>Shri Santosh Kumar Sharma, CGM</td>
                                                <td>26449330</td>
                                                <td>santoshks&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Shri Manjesh Roy Stephen, GM</td>
                                                <td>26449710</td>
                                                <td>manjeshsr&#64;sebi&#46;gov&#46;in</td>
                                            </tr>

                                             <tr>
                                                <td rowspan="2">Investor Awareness Division-2 (OIAE_IAD-2)</td>
                                                <td>Shri Krishnanand Raghavan, CGM</td>
                                                <td>26449632</td>
                                                <td>krishnanandr&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Shri Prasad Jagadale, GM</td>
                                                <td>26449692</td>
                                                <td>prasadj&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td rowspan="2">Investor Grievance  Redressal Division (OIAE_IGRD)</td>
                                                <td>Shri Santosh Kumar Sharma, CGM</td>
                                                <td>26449330</td>
                                                <td>santoshks&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Ms Vandana Rajesh Kumar, DGM</td>
                                                <td>26449646</td>
                                                <td>vandanak&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Technology, Process Re-engineering, Data Analytics (OIAE_TPD)</td>
                                                <td>Shri Bhartendra Kumar Gupta, DGM</td>
                                                <td>26449218</td>
                                                <td>bhartendrakg&#64;sebi&#46;gov&#46;in
                                                </td>
                                            </tr>

                                            <tr>
                                                <td colspan="5" id="gsdwtm">&nbsp;</td>
                                            </tr>
                                            <tr>
                                                <td rowspan="13" class="text-middle"><strong>General Services Department (GSD)</strong></td>
                                            </tr>
                                            <tr>
                                                <td width="293" id="treasury">  Treasury and Accounts (T&amp;A)</td>
                                                <td>Shri Amol R Hogade, DGM</td>
                                                <td>26449652</td>
                                                <td>amolrh&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <td colspan="4">&nbsp;</td>
                                            <tr>
                                                <td width="293">Establishment Division-I (ESTB-I)</td>
                                                <td>Ms. Uma Rani    Patil, GM</td>
                                                <td>26449163</td>
                                                <td>umaranip&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="293">Establishment Division-II (ESTB-II)</td>
                                                <td>Shri Ashok Kumar J, GM</td>
                                                <td>26449352</td>
                                                <td>ashokkj&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <td colspan="5">&nbsp;</td>
                                            <tr>
                                                <td width="293" id="fmd">Facilities    Management Division (FMD)</td>
                                                <td width="178">Shri M    Suresh Kumar, CGM </td>
                                                <td width="149">26449435</td>
                                                <td>sureshk&#64;sebi&#46;gov&#46;in </td>
                                            </tr>
                                            <tr>
                                                <td width="293">Facilities Management Division- 1 (FMD-1)</td>
                                                <td>Shri M.V.N. Surya Kumar, GM</td>
                                                <td>26449406</td>
                                                <td>suryakumar&#64;sebi&#46;gov&#46;in</td>
                                            </tr>

                                            <tr>
                                                <td width="293">Facilities Management Division- 2 (FMD-2)</td>
                                                <td>Shri    Lakshmisha K, GM </td>
                                                <td>26449405</td>
                                                <td>lakshmishak&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="293">Facilities Management Division- 3 (FMD-3)</td>
                                                <td>Shri Clifford Gilbert Almeida, DGM</td>
                                                <td>26449746</td>
                                                <td>clifford&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="293">Facilities Management Division- 4 (FMD-4)</td>
                                                <td>Shri Niraj Gupta, DGM</td>
                                                <td>26449408</td>
                                                <td>nirajg&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="293">Facilities Management Division- 5 (FMD-5)</td>
                                                <td>Shri Kishor Shivaji Nikam, DGM</td>
                                                <td>26449409</td>
                                                <td>kishorn&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="293">Protocol and Security (P&amp;S)</td>
                                                <td>Col. Sunil Kumar Sharma, Security Coordinator</td>
                                                <td>26449890</td>
                                                <td>sksharma&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td colspan="5" id="itdwtm">&nbsp;</td>
                                            </tr>

                                            <tr>
                                                <td rowspan="2" class="text-middle"><strong>Official Language Division (OLD)</strong></td>
                                                <td rowspan="2" class="text-middle">GSD - OLD</td>
                                                <td >Ms. Vineeta R Sinha, GM</td>
                                                <td >26449193</td>
                                                <td >vineetas&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td >Shri Naveen Khanna, DGM</td>
                                                <td >26449194</td>
                                                <td >naveenk&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td colspan="5" id="boardwtm">&nbsp;</td>
                                            </tr>
                                            <tr>
                                                <td rowspan="10" id="itd_dep" class="text-middle"><strong>Information Technology Department (ITD)</strong></td>
                                                <td class="text-middle">ITD</td>
                                                <td >Shri Avneesh Pandey, CGM</td>
                                                <td >26449640</td>
                                                <td >avneesh&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>ITD</td>
                                                <td>Shri Manojan Karayi, CGM</td>
                                                <td>26449642</td>
                                                <td>manojank&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>ITD_END</td>
                                                <td>Shri Jitendra Maurya, GM</td>
                                                <td>26449503</td>
                                                <td>jitendram&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>ITD_APPSOFT</td>
                                                <td>Shri Mihir Kumar Sahoo, GM</td>
                                                <td>26449502</td>
                                                <td>mihir&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>ITD_A_DV_DIV</td>
                                                <td>Ms. Mridusmita Goswami, GM</td>
                                                <td>26449504</td>
                                                <td>mridusmitag&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>ITD_EPMD</td>
                                                <td>Shri Amol D More, DGM</td>
                                                <td>26449505</td>
                                                <td>amolm&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>ITD_CSC</td>
                                                <td>Shri Shiva Kumar, DGM</td>
                                                <td>26449508</td>
                                                <td>shiva&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>ITD_GSD_IN_D</td>
                                                <td>Shri D Karunakaran, DGM</td>
                                                <td>26449507</td>
                                                <td>karun&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>ITD_INSADT_D</td>
                                                <td>Ms Shweta Banerjee, DGM</td>
                                                <td>26449509</td>
                                                <td>shwetas&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>ITD_COAPPINF</td>
                                                <td>Shri Deepankar Chatterjee, DGM</td>
                                                <td>26449643</td>
                                                <td>
                                                    deepankarc&#64;sebi&#46;gov&#46;in
                                                </td>
                                            </tr>
                                            <tr>
                                                <td colspan="5" id="boardwtm">&nbsp;</td>
                                            </tr>
                                            <tr>
                                                <td ><strong>Board Cell</strong></td>
                                                <td >&nbsp;</td>
                                                <td >Shri N Hariharan, CGM</td>
                                                <td >26449880</td>
                                                <td >hariharan&#64;sebi&#46;gov&#46;in</td>
                                            </tr>

                                            <tr>
                                                <td colspan="5" id="pqwtm">&nbsp;</td>
                                            </tr>
                                            <tr>
                                                <td class="text-middle"><strong>Parliament Questions (PQ) Cell</strong></td>
                                                <td class="text-middle">(PQ) Cell</td>
                                                <td>Ms. Pramila Sridhar, DGM</td>
                                                <td>26449152</td>
                                                <td>pramilas&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            
                                            <tr>
                                                <td  colspan="5">&nbsp;</td>
                                            </tr>
                                            <tr>
                                                <td rowspan="22" class="text-middle" id="ivd"><strong>Investigations Department (IVD)</strong></td>
                                                <td  >IVD</td>
                                                <td width="178">Shri Biranchi Narayan Sahoo, CGM</td>
                                                <td width="149">26449250</td>
                                                <td width="250">biranchins&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            
                                            <tr>

                                            <tr>
                                            <td>IVD</td>
                                            <td>Ms. Maninder Cheema, CGM</td>
                                            <td>26449754</td>
                                            <td>maninderc&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                            <td>IVD</td>
                                            <td>Shri Prasanta Mahapatra, CGM</td>
                                            <td>26449313</td>
                                            <td>prasantam&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>ID1</td>
                                                <td>Shri Samrat Dutta, GM</td>
                                                <td>26449129</td>
                                                <td>samratd&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>ID2</td>
                                                <td>Shri Mohammad Atif Alvi, GM</td>
                                                <td>26449654</td>
                                                <td>mohammada&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
    
                                            <tr>
                                                <td>ID3</td>
                                                <td>Shri B. Shyam Rao, DGM</td>
                                                <td>26449355</td>
                                                <td>bsrao&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>ID4</td>
                                                <td>Ms. Divya Kulshrestha, DGM</td>
                                                <td>26449357</td>
                                                <td>divyam&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>ID5</td>
                                                <td>Shri Mukul Shukla, DGM</td>
                                                <td>26449316</td>
                                                <td>mukuls&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>ID6</td>
                                                <td>Shr Ashish Kumar, DGM</td>
                                                <td>26449677</td>
                                                <td>ashishkr&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>ID7</td>
                                                <td>Shri Prasenjit Dey, DGM</td>
                                                <td>26449314</td>
                                                <td>prasenjitd&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>ID8</td>
                                                <td>Shri&nbsp;Sanjay G Sarwade, GM</td>
                                                <td>26449664</td>
                                                <td>sanjayg&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>ID9</td>
                                                <td>Shri Laxman Datt Swami, DGM</td>
                                                <td>26449181</td>
                                                <td>laxmands&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>ID10</td>
                                                <td>Shri Subash Chandra Sethy, DGM</td>
                                                <td>26449693</td>
                                                <td>scsethy&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>ID11</td>
                                                <td>Shri Jitendra Kumar, DGM</td>
                                                <td>26449720</td>
                                                <td>jitendrak&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>ID12</td>
                                                <td>Shri Srinivasan T, DGM</td>
                                                <td>26449470</td>
                                                <td>srinivasant&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>ID13</td>
                                                <td>Shri Dinesh Joshi, DGM</td>
                                                <td>26449847</td>
                                                <td>dineshj&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>ID14</td>
                                                <td>Shri Suraj Mohan M, GM</td>
                                                <td>26449429</td>
                                                <td>surajmohanm&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>ID15</td>
                                                <td>Shri Vikash Narnoli, DGM</td>
                                                <td>26449161</td>
                                                <td>vikashn&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>ID16</td>
                                                <td>Shri Vikas Sukhwal, GM</td>
                                                <td>26449234</td>
                                                <td>vikass&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>ID17</td>
                                                <td>Shri Sachin Yadav, DGM</td>
                                                <td>26449462</td>
                                                <td>sachiny&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>ID18</td>
                                                <td>Shri Manish Bundel, DGM</td>
                                                <td>26449813</td>
                                                <td>manishbl&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td colspan="5" >&nbsp;</td>
                                            </tr>

                                            <tr>
                                                <td rowspan="14" id="dept_isd" class="text-middle"><strong>Integrated Surveillance Department (ISD)</strong></td>
                                                <td width="293">ISD</td>
                                                <td width="178">Shri Aliasgar S Mithwani, CGM</td>
                                                <td width="149">26449613</td>
                                                <td width="250">aliasgarm&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="293">ISD_SEC1</td>
                                                <td width="178">Shri Amar Navlani, GM</td>
                                                <td>26449421</td>
                                                <td>amarn&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="293">ISD_SEC2</td>
                                                <td width="178">Ms Amy Durga Menon, DGM</td>
                                                <td>26449584</td>
                                                <td>amydurga&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            
                                            <tr>
                                                <td width="293">ISD_SEC3</td>
                                                <td width="178">Shri N Sunil, DGM</td>
                                                <td width="149">26449317</td>
                                                <td>nsunil&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="293">ISD_SEC4</td>
                                                <td width="178">Shri S Prabhakar, DGM</td>
                                                <td width="149">26449620</td>
                                                <td>sprabhakar&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="293">ISD_SEC5</td>
                                                <td width="178">Shri Siva Govindo Patra, DGM</td>
                                                <td width="149">26449810</td>
                                                <td >sgpatra&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="293">ISD_SEC6</td>
                                                <td width="178">Shri Sudeep Mishra, GM</td>
                                                <td width="149">26449365</td>
                                                <td>sudeepm&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="293">ISD_SEC7</td>
                                                <td width="178">Shri Siva Govindo Patra, DGM</td>
                                                <td width="149">26449810</td>
                                                <td >sgpatra&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            
                                            <tr>
                                                <td width="293">ISD_PoD1</td>
                                                <td>Ms Versha Agarwal, GM</td>
                                                <td>26449728</td>
                                                <td>vershaa&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="293">ISD_PoD2</td>
                                                <td width="178">Shri Nitin Singh, DGM</td>
                                                <td width="149">26449254</td>
                                                <td >nitins&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            
                                            <tr>
                                                <td width="293">ISD_TPD1</td>
                                                <td width="178" rowspan="2">Shri Nitesh Bhati, DGM</td>
                                                <td width="149" rowspan="2">26449860</td>
                                                <td rowspan="2">niteshb&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="293">ISD_TPD2</td>
                                            </tr>
                                            <tr>
                                                <td width="293">Search and Seizure Cell (ISD_SSC1)</td>
                                                <td width="178" rowspan="2">Shri A Vijayan, DGM</td>
                                                <td width="149" rowspan="2">26449631</td>
                                                <td rowspan="2">vijayan&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="293">Search and Seizure Cell (ISD_SSC2)</td>
                                            </tr>
                                            <tr>
                                                <td colspan="5" >&nbsp;</td>
                                            </tr>
                                            
                                            <tr>
                                                <td rowspan="1"><strong>Vigilance Department (VD)</strong></td>
                                                <td rowspan="1" >VD</td>
                                                <td width="178">Shri S Madhusudhanan, GM</td>
                                                <td width="149">26449170</td>
                                                <td width="250">smadhu&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td colspan="5" id="oiawtm">&nbsp;</td>
                                            </tr>
                                            
                                            <tr>
                                                 <td rowspan="4"><strong>Office of Chairman (OCH)</strong></td>
                                                <td>OCH_COMM</td>
                                                <td>Shri N Hariharan, CGM</td>
                                                <td>26449880</td>
                                                <td>hariharan&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                                <tr>
                                               
                                                <td>OCH_OCH</td>
                                                <td width="178">Shri N Murugan, GM</td>
                                                <td width="149">26449543</td>
                                                <td width="250">murugann&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            
                                            <tr>
                                                <td>OCH_COMM</td>
                                                <td>Ms Sangeeta Surendrasinh Rathod, GM</td>
                                                <td>26449362</td>
                                                <td>sangeetar&#64;sebi&#46;gov&#46;in</td>
                                            </tr>

                                            <tr>
                                                <td>OCH_OCH</td>
                                                <td>Shri Bibhudutta Samal, DGM</td>
                                                <td>26449212</td>
                                                <td>bibhuduttas&#64;sebi&#46;gov&#46;in</td>
                                            </tr>


                                            <tr>
                                                <td colspan="5" id="hrdwtm">&nbsp;</td>
                                            </tr>
                                            <tr>
                                            <td rowspan="2" class="text-middle" id="oia"><strong >Office of International Affairs (OIA)</strong></td>
                                            <td rowspan="2" class="text-middle">OIA</td>
                                            <td>Shri Shashi Kumar Valsakumar, CGM</td>
                                            <td>26449203</td>
                                            <td>shashikumarv&#64;sebi&#46;gov&#46;in</td>
                                        </tr>
                                        <tr>
                                            <td>Shri Pradip Bhowmick, DGM</td>
                                            <td>26449685</td>
                                            <td>pradipb&#64;sebi&#46;gov&#46;in</td>
                                        </tr>
                                            <tr>
                                                <td height="22" colspan="5" id="hrdwtm">&nbsp;</td>
                                            </tr>
                                            <tr>
                                                <td rowspan="3" class="text-middle" id="hrd"><strong>Human Resources Department (HRD)</strong></td>
                                                <td rowspan="3" class="text-middle">HRD</td>
                                                <td width="178">Shri Parag Basu, CGM,</td>
                                                <td width="149">26449360</td>
                                                <td width="250">paragb&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="178">Ms. Preeti Maheshwari, GM</td>
                                                <td width="149">26449122</td>
                                                <td>preetim&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="178">Shri Siddhesh Lotlikar, DGM</td>
                                                <td width="149">26449769</td>
                                                <td>siddheshl&#64;sebi&#46;gov&#46;in</td>
                                            </tr>

                                            <tr>
                                                <td height="22" colspan="5" >&nbsp;</td>
                                            </tr>
                                           <tr>
                                                <td colspan="2"><strong>NISM Cell</strong></td>
                                                <td>Shri Rajesh Anand Gujjar, GM</td>
                                                <td>26449232</td>
                                                <td>rajeshg&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <!-- <tr>
                                                
                                            </tr> -->

                                            <tr>
                                                <td colspan="5" id="rtiwtm">&nbsp;</td>
                                            </tr>

                                            <tr>
                                                <td rowspan="2"><strong>Internal Inspection Department</strong></td>
                                                <td rowspan="2">IID</td>
                                            </tr>
                                            <tr>
                                                <td>Ms. Aparna Thyagarajan, GM</td>
                                                <td>26449024</td>
                                                <td>aparnat&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td colspan="5" >&nbsp;</td>
                                            </tr>
                                            <tr>
                                                <td><strong>RTI Cell</strong></td>
                                                <td>&nbsp;</td>
                                                <td width="178">Ms. Pramila Sridhar, DGM</td>
                                                <td width="149">26449152</td>
                                                <td>pramilas&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <!-- <tr>
                                                <td width="178">Ms. Pramila Sridhar, DGM</td>
                                                <td width="149">26449152</td>
                                                <td>pramilas&#64;sebi&#46;gov&#46;in</td>
                                            </tr> -->
                                            <tr>
                                                <td colspan="5">&nbsp;</td>
                                            </tr>

                                            <tr>
                                                <td id="pacl"><strong>PACL Committtee</strong></td>
                                                <td>PACL</td>
                                                <td>Shri Anindya Kumar Das, GM<br>(Nodal Officer cum Secretary)</td>
                                                <td>26449859</td>
                                                <td>anindyakd&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td colspan="5" >&nbsp;</td>
                                            </tr>

                                            <tr>
                                                <td rowspan="3" class="text-middle" id="nism"><strong>National Institute of Securities Markets (NISM)</strong></td>
                                                <td  rowspan="3" class="text-middle">NISM</td>
                                                <td width="178">Shri Sunil Jaywant Kadam, CGM (Registrar)</td>
                                                <td width="149"></td>
                                                <td width="250">sunilk&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="178">Shri Deep Mani Shah, GM</td>
                                                <td></td>
                                                <td>deepmanis&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="178">Shri Susanta Kumar Das, GM</td>
                                                <td></td>
                                                <td>susantad&#64;sebi&#46;gov&#46;in</td>
                                            </tr>                 
                                            <tr>
                                                <td colspan="5" >&nbsp;</td>
                                            </tr>
                                            <tr>
                                                <td id="roswtm" rowspan="44" class="text-middle"><strong>Regional and Local Offices</strong> </td>
                                            </tr>
                                            <tr>
                                                <td rowspan="6" class="text-middle"><strong>North Regional Office (NRO), <br>New Delhi</strong></td>
                                                <td width="178">Shri Rajesh Kumar Dangeti, Regional Director</td>
                                                <td width="149">011-69012930</td>
                                                <td width="250">rajeshkd&#64;sebi&#46;gov&#46;in</td>
                                            </tr>

                                            <tr>
                                                <td>Ms. Jyoti Sharma, GM</td>
                                                <td>011-69012970</td>
                                                <td>jyotis&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Shri Gyanendra Niraj, DGM</td>
                                                <td>011-69012927</td>
                                                <td>
                                                    gyanendran&#64;sebi&#46;gov&#46;in
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>Shri Rajeev Rastogi, DGM</td>
                                                <td>011-69012958</td>
                                                <td>rajeevr&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Shri Rakesh Kumar, DGM</td>
                                                <td>011-69012970</td>
                                                <td>
                                                    rakeshk&#64;sebi&#46;gov&#46;in
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>Shri Vir Sahab Singh, DGM</td>
                                                <td>011-69012944</td>
                                                <td>virsahabs&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td width="293">Lucknow Local Office</td>
                                                <td width="178"></td>
                                                <td width="149"></td>
                                                <td><a href=""></a></td>
                                            </tr>
                                            <tr>
                                                <td width="293">Dehradun Local Office</td>
                                                <td width="178"></td>
                                                <td></td>
                                                <td><a href=""></a></td>
                                            </tr>
                                            <tr>
                                                <td width="293">Chandigarh Local Office</td>
                                                <td width="178"></td>
                                                <td width="149"></td>
                                                <td width="250"><a href=""></a></td>
                                            </tr>
                                            <tr>
                                                <td width="293">Shimla Local Office</td>
                                                <td width="178"></td>
                                                <td></td>
                                                <td><a href=""></a></td>
                                            </tr>
                                            <tr>
                                                <td width="293">Jammu Local Office</td>
                                                <td width="178"></td>
                                                <td></td>
                                                <td><a href=""></a></td>
                                            </tr>
                                            <tr>
                                                <td colspan="5" class="text-middle">&nbsp;</td>
                                            </tr>

                                            <tr>
                                                <td rowspan="6" class="text-middle" ><strong>South Regional Office (SRO), <br>Chennai</strong></td>
                                                <td width="178">Ms. Anita Kenkare, Regional Director</td>
                                                <td width="149">044-28880300</td>
                                                <td width="250">anitak&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Ms. Rakkammal Ravi, DGM</td>
                                                <td>044-28880132</td>
                                                <td>
                                                    svrakkammal&#64;sebi&#46;gov&#46;in
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>Shri Sugadev C, DGM</td>
                                                <td>044-28880238</td>
                                                <td>sugadevc&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Shri T.Vinay Rajneesh, DGM</td>
                                                <td>044-28880164</td>
                                                <td>tvrajneesh&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Shri M K Srikanth, DGM</td>
                                                <td>044-28880141</td>
                                                <td>srikanth&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Ms. S. Gomathi, DGM</td>
                                                <td>044-28880118</td>
                                                <td>gomathis&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Hyderabad Local Office</td>
                                                <td>Shri Sabir Vasant Sawant, DGM</td>
                                                <td>040-23384476</td>
                                                <td>sabirvs&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Vijayawada Local Office</td>
                                                <td>Shri Sanjay Shamrao Dhakite, DGM</td>
                                                <td>0866-2495400</td>
                                                <td>
                                                    sanjayd&#64;sebi&#46;gov&#46;in
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>Bengaluru Local Office</td>
                                                <td>Shri Edward Hillary Marandi, DGM</td>
                                                <td>080-22222262</td>
                                                <td>
                                                    ehmarandi&#64;sebi&#46;gov&#46;in
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>Kochi Local Office</td>
                                                <td>&nbsp;</td>
                                                <td>&nbsp;</td>
                                                <td>&nbsp;</td>
                                            </tr>
                                            <tr>
                                                <td height="23" colspan="4" class="text-middle">&nbsp;</td>
                                            </tr>
                                            <tr>
                                                <td rowspan="5"  class="text-middle"><strong>Eastern Regionnal Office (ERO),<br> Kolkata</strong></td>
                                                <td width="178">Shri Govindayapalli Ram Mohan Rao, Regional Director</td>
                                                <td width="149">033 23023111</td>
                                                <td width="250">rammohang&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Shri Atanu Pan, GM</td>
                                                <td>033 23023159</td>
                                                <td>atanup&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Shri Vikas SS, DGM</td>
                                                <td>033 23023153</td>
                                                <td>vikas&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Shri Mitrajeet Dey, DGM</td>
                                                <td>033 23023135</td>
                                                <td>mitrajeetd&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Shri Raj Kumar Kaluri, DGM</td>
                                                <td>033-23023117</td>
                                                <td>
                                                    rkkaluri&#64;sebi&#46;gov&#46;in
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>Bhubaneswar Local Office</td>
                                                <td>Shri Anshuman Das, DGM</td>
                                                <td>0674-2535319</td>
                                                <td>
                                                    anshumand&#64;sebi&#46;gov&#46;in
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>Guwahati Local Office</td>
                                                <td>Shri Jangchon Lhouvum, DGM</td>
                                                <td>0361-2232825</td>
                                                <td>jangchonl&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Ranchi Local Office</td>
                                                <td>Ms Bala Kumari, DGM</td>
                                                <td>0651-2223371</td>
                                                <td>
                                                    balak&#64;sebi&#46;gov&#46;in
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>Patna Local Office</td>
                                                <td>Ms Preeti Pathak, DGM</td>
                                                <td>061-22675922</td>
                                                <td>
                                                    preetip&#64;sebi&#46;gov&#46;in
                                                </td>
                                            </tr>
                                            <tr>
                                                <td colspan="4" class="text-middle">&nbsp;</td>
                                            </tr>
                                            <tr>
                                                <td rowspan= "5"class="text-middle"><strong>Western Regional Office (WRO), <br>Ahmedabad</strong></td>
                                                <td width="178">Shri B J Dilip, Regional Director</td>
                                                <td width="149">079 26587122</td>
                                                <td width="250">dilipbj&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Shri Kirtikumar Prakash Jadhav, DGM</td>
                                                <td>079-26587121</td>
                                                <td>kpjadhav&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Shri N Umamaheswara Raju, DGM</td>
                                                <td>079-26587101</td>
                                                <td>rajunu&#64;sebi&#46;gov&#46;in</td>
                                            </tr>
                                            <tr>
                                                <td>Shri Rishi Barua, DGM</td>
                                                <td>079-26587115</td>
                                                <td>
                                                    rishib&#64;sebi&#46;gov&#46;in
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>Shri Bhagwandas Samariya, DGM</td>
                                                <td>079-26587102</td>
                                                <td>
                                                    bhagwand&#64;sebi&#46;gov&#46;in
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>Indore Local Office</td>
                                                <td>Shri Nirmal Mehrotra, DGM</td>
                                                <td>0731-2557003</td>
                                                <td>
                                                    nirmalm&#64;sebi&#46;gov&#46;in
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>Jaipur Local Office</td>
                                                <td>Shri Sunil Kumar Singh, DGM</td>
                                                <td>0141-2744212</td>
                                                <td>
                                                    sksingh&#64;sebi&#46;gov&#46;in
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>Panaji Local Office</td>
                                                <td>&nbsp;</td>
                                                <td>&nbsp;</td>
                                                <td>&nbsp;</td>
                                            </tr>
                                            <tr>
                                                <td>Raipur local Office</td>
                                                <td>Shri Rohit Dubey, DGM</td>
                                                <td>0771-2583991</td>
                                                <td>
                                                    rohitd&#64;sebi&#46;gov&#46;in
                                                </td>
                                            </tr>
                                            </tbody>
                                        </table>

                                    </div>

                                </div>
                            </div>
                            <p style="line-height: 2">RAC - Registration, Approvals, Correspondences<br>
                                SEC - Supervision, Enforcement and Complaints<br> 
                                PoD - Policy and Development<br>
                                TPD - Technology, Process Re-engineering, Data Analytics
                            </p>
<!-- ============================================================================= -->
        </section>
    </div>
</div>
<div id="footer-aside">
    <script type="text/javascript" src="<%=websitePath%>js/footer.js"></script>
</div>
<%@include file ="../logindiv.jsp"%>        
<script type="text/javascript" src="<%=websitePath%>js/emailtofriend.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/logindiv.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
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
    addLoadEvent(setmenu('1'));
    addLoadEvent(chcklogin());
    addLoadEvent(getmarquee());
    addLoadEvent(function() {
    })
</script>
<%--</html:form>--%>
</body>
<%
}
catch(Exception e)
{
    e.printStackTrace();
}
%>
</html>