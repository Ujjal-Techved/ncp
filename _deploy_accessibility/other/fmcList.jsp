<%@page contentType="text/html"%>
<%@page language="java" %>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="java.util.ArrayList" %>
<%@page import="java.io.File"%>
<%@page import="com.web.sebiweb.other.*" %>
<jsp:useBean id="other" class="com.web.sebiweb.other.Other" scope="page"/>
<!DOCTYPE html>
<html lang="en">
<%
        try
        {
            OtherInfo info = null;
            ArrayList list = new ArrayList();
            int ch = 0, total = 0, fmcType = 0;
            String file = "";
            if (request.getAttribute("FMC_TYPE") != null)
                fmcType = (Integer) request.getAttribute("FMC_TYPE");
            if (request.getAttribute("FMC_LIST") != null)
                list = (ArrayList) request.getAttribute("FMC_LIST");
            else if (request.getAttribute("FMC_INFO") != null)
                info = (OtherInfo) request.getAttribute("FMC_INFO");
            total = list.size();
            String viewPath = other.getMainPath("view_fmc_file");
            String addPath = other.getMainPath("add_fmc_file");
            String websitePath = other.getMainPath("website_path");
%>
<head>
    <meta charset="utf-8"/>
    <meta name="lang" content="en" />
    <title>SEBI | FMC</title>
    <meta name="title" content = "SEBI | FMC" />
    <meta name="description" content = "Securities and Exchange Board of India is made for protect the interests of investors in securities and to promote the development of, and to regulate the securities market and for matters connected therewith or incidental thereto" />
    <meta name="keywords" content = "Securities and Exchange Board of India, SEBI" />
    <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <link rel="shortcut icon" href="<%=websitePath%>images/icons/sebi-icon.png" type="text/css" media="all"/>
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1"/>
    <link rel="stylesheet" href="<%=websitePath%>fonts/fonts.css" type="text/css">
    <link rel="stylesheet" href="<%=websitePath%>css/reset.css" type="text/css" media="all"/>
    <link rel="stylesheet" href="<%=websitePath%>css/style.css" type="text/css" media="all"/>
    <link rel="stylesheet" href="<%=websitePath%>css/modal.css"/>
    <link rel="stylesheet" href="<%=websitePath%>css/webslidemenu.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/flexslider.css" type="text/css" media="screen" />
    <link rel="stylesheet" href="<%=websitePath%>css/responsive.css" type="text/css" media="all"/>
    <link rel="stylesheet" href="<%=websitePath%>css/bootstrap.min1.css" type="text/css" media="all"/>    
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
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
<body id="mainContainer">
    <html:form action="/other/OtherAction.do" onsubmit="return false;" styleClass="form-horizontal">
    <%@include file ="../header.jsp"%>
    <div class="wrapper clearfix" id="main-content" role="main">
        <nav class="cfc-main-header" aria-label="Breadcrumb">
            <ol class="cfc-breadcrumb">
                <li> <a href="<%=websitePath%>index.html" title="Go to Home Page">Home</a> </li>
                <li>&raquo;</li>
                <li><a href="<%=websitePath%>commodities.html" title="Go to FMC Page">FMC</a></li>
                <li>&raquo;</li>
                <li class="active_page"><%= other.getFmcTypeById(fmcType) %></li>
            </ol>
        </nav>
        <div id="member-wrapper" class="clearfix" style="background-color:#fff;">
			<section class="inner-box clearfix">
				<h1><%= other.getFmcTypeById(fmcType) %>
                </h1>
                <div class="social-share-btn" id="nonprintableArea">
                    <script type="text/javascript" src="<%=websitePath%>js/sharenew.js"></script>
                </div>
<%
                if(total > 0)
                {
%>
                    <div class="main_full cause_detail">
							<div class="table-scrollable" style="overflow-x:scroll;overflow-y:hidden;">
								<table class="table table-striped table-bordered table-hover bordered fix_table">
									<thead>
										<tr>
											<th width="100%">Details</th>
										</tr>
									</thead>
									<tbody>
<%
                                    OtherInfo oInfo= null;
                                    for(int i=0; i< total; i++)
                                    {
                                        oInfo = (OtherInfo) list.get(i);
                                        if(oInfo != null)
                                        {
                                            file = oInfo.getFile();
                                            if(file != null && !file.equals(""))
                                            {
                                                ch = 0;
                                                File f = new File(addPath+file);
                                                if(f.exists())
                                                    ch = 1;
                                            }
                                            if(ch == 1)
                                            {
%>
										<tr>
                                            <td>
                                                <ul class="tender-info">
                                                    <li>
                                                        <a onclick="javascript: setIframe('<%= viewPath+file %>');" href="javascript:void(0);" title="<%= oInfo.getTitle() %>" target="_blank" class="btn btn-info btn-lg" data-toggle="modal" data-target="#pdfModal"><%= oInfo.getTitle() %></a>
                                                    </li>
                                                </ul>
                                            </td>
										</tr>
<%
                                            }
                                        }
                                    }
%>
									</tbody>
								</table>
					    </div><br>
						</div>
<%
                }
                else if(info != null)
                {
                    file = info.getFile();
                    if(file != null && !file.equals(""))
                    {
                        ch = 0;
                        File f = new File(addPath+file);
                        if(f.exists())
                            ch = 1;
                    }
                    if(ch == 1)
                    {
%>
                        <object data="<%= viewPath+file %>" type="application/pdf" width="100%" style="max-height:90%; height:600px;">
                            <embed src="<%= viewPath+file %>" type="application/pdf" />
                            <p>It appears you don't have Adobe Reader or PDF support in this web browser.
                            <a href="<%= viewPath+file %>" style="text-decoration:underline;">Click here to download the PDF</a>. OR
                            <a href="http://get.adobe.com/reader/" target="_blank" style="text-decoration:underline;">Click here to install Adobe Reader</a>.</p>
                        </object>
<%
                    }
                }
%>
            </section>
				<br/><br/>
			</div>
		</div>
        <div class="modal fade" id="pdfModal" role="dialog">
                <div class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header">
                            <button type="button" class="close" data-dismiss="modal">&times;</button>
                            <h4 class="modal-title">FMC Details</h4>
                        </div>
                        <div class="modal-body">
                            <div style="text-align: center;">
                                <!--<iframe src="http://docs.google.com/gview?url=http://www.pdf995.com/samples/pdf.pdf&amp;embedded=true" class="tender_pdf" frameborder="0"></iframe>-->
                                <iframe id="iframe" class="tender_pdf" frameborder="0"></iframe>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
    <div class="clearfix"></div>
    <div id='footer-aside'>
        <script type="text/javascript" src="<%=websitePath%>js/footer.js"></script>
    </div>
    <%@include file ="../logindiv.jsp"%>
    <script type="text/javascript" src="<%=websitePath%>js/jquery-2.2.4.min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/jquery.min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/b_min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/webslidemenu1.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/jquery-1.7.1.min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/sticky.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/custom.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/jquery.flexslider.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/cufon-yui.js"></script>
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
    addLoadEvent(function() {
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
            request.removeAttribute("FMC_LIST");
            request.removeAttribute("FMC_INFO");
            request.removeAttribute("FMC_TYPE");
        }
%>
</html>