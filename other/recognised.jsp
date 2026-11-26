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
try
{
    String websitePath = other.getMainPath("website_path");
    int mtype = Integer.parseInt(request.getParameter("mtype"));
    String title = "", url = "";
        if(mtype == 1)
        {
            title = "KYC (Know Your Client) Registration Agency registered with SEBI as on April 08, 2015";
            url = "KYC.pdf";
        }
        else if(mtype == 2)
        {
            title = "List of Designated Depository Participants";
            url = "List-of-Designated-Depository-Participants.pdf";
        }
        else if(mtype == 3)
        {
            title = "List of Qualified Depository Participants";
            url = "List-of-Qualified-Depository-Participants.pdf";
        }
        else if(mtype == 4)
        {
            title = "List of Registered Alternative Investment Funds as on June 30, 2016";
            url = "List-of-Registered-Alternative-Investment-Funds-as-on-June-30-2016.pdf";
        }
        else if(mtype == 5)
        {
            title = "List of Registered Alternative Investment Funds as on November 15, 2016";
            url = "List-of-Registered-Alternative-Investment-Funds-as-on-November-15-2016.pdf";
        }
        else if(mtype == 6)
        {
            title = "Recognised Investors Associations";
            url = "Recognised-Investors-Associations.pdf";
        }
        else if(mtype == 7)
        {
            title = "Registered Credit Rating Agencies";
            url = "Registered-Credit-Rating-Agencies.pdf";
        }
        else if(mtype == 8)
        {
            title = "Registered Depository Participants - CDSL as on October 31, 2016 [PDF File]";
            url = "Registered-Depository-Participants-CDSL-as-on-October-31-2016.pdf";
        }
        else if(mtype == 9)
        {
            title = "Registered Depository Participants - NSDL as on October 31, 2016 [PDF File]";
            url = "Registered-Depository-Participants-NSDL-as-on-October-31-2016.pdf";
        }
        else if(mtype == 10)
        {
            title = "Registered Mutual Funds (As on June 03, 2016)";
            url = "Registered-Mutual-Funds.pdf";
        }
        else if(mtype == 11)
        {
            title = "Registered Venture Capital Funds (As on May 31, 2012)";
            url = "Registered-Venture-Capital-Funds.pdf";
        }
        else if(mtype == 12)
        {
            title = "Resource Persons empanelled by SEBI for Financial Education";
            url = "Resource-Persons-empanelled-by-SEBI-for-Financial-Education.pdf";
        }
        url = websitePath + "commondata/recognised/" + url;
%>
	<head>
		<meta charset="utf-8" />
        <meta name="lang" content="en" />
        <%@page pageEncoding="UTF-8" %>
		<title>SEBI | <%= title %></title>
        <meta name="title" content = "SEBI | <%= title %>" />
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
		<script type='text/javascript' src="<%=websitePath%>js/other.js"></script>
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
						<li> <a href="<%=websitePath%>index.html" title="Go to Home Page">Home</a> </li>
                        <li>&raquo;</li>
						<li><a href="<%=websitePath%>intermediaries.html" title="Intermediaries / Market Infrastructure Institutions">Intermediaries / Market Infrastructure Institutions</a> </li>
                        <li>&raquo;</li>
						<li><a href="/sebiweb/other/OtherAction.do?doRecognised=yes" title="Go to Recognised Intermediaries Page">Recognised Intermediaries</a></li>
						<li>&raquo;</li>
                        <li class="active_page"><%= title %></li>
					</ol>
				</nav>
				<div id="member-wrapper" class="clearfix" style="background-color:#fff;">
                    <section class="inner-box clearfix">
                        <h1><%=title%></h1>
                        <div class="social-share-btn">
                            <script type="text/javascript" src="<%=websitePath%>js/sharenew.js"></script>
                        </div>
                        <div class="member">
                            <iframe src="<%=websitePath%>web/?file=<%=url%>" width="100%" style="max-height:90%; height:600px;" allowfullscreen webkitallowfullscreen></iframe>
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
                            <!--<iframe src="http://docs.google.com/gview?url=http://www.pdf995.com/samples/pdf.pdf&amp;embedded=true" class="tender_pdf" frameborder="0"></iframe>-->
                            <iframe id="iframe" class="tender_pdf" frameborder="0"></iframe>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <%@include file ="../logindiv.jsp"%>
        <script type="text/javascript" src="<%=websitePath%>js/jquery-2.2.4.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/jquery.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/b_min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/webslidemenu1.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/jquery-1.7.1.min.js"></script>
        <script type='text/javascript' src="<%=websitePath%>js/sticky.js"></script>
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