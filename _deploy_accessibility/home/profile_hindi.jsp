<%@page contentType="text/html"%>
<%@page language="java" %>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="com.web.sebiweb.home.*" %>
<jsp:useBean id="home" class="com.web.sebiweb.home.Home" scope="page"/>
<!DOCTYPE html>
<html lang="hi">
<%
try
{
    String websitePath = home.getMainPath("hindi_website_add_path");
    String websitePathcommon = home.getMainPath("website_path");
    if (session.getAttribute("SEBIUSERLOGIN") == null)
    {
%>
       <jsp:forward page="/defaultsite.jsp"/>
<%
    }
    HomeInfo info = null;
    String fname="",mname="",lname="",fullname="", dailyUpdate = "", press = "", circular = "", order = "", research = "", publications = "";
    if(session.getAttribute("PROFILEINFO") != null)
        info = (HomeInfo) session.getAttribute("PROFILEINFO");
    if(info != null)
    {
        fname = info.getFirstName() != null ? info.getFirstName() : "";
        mname = info.getMiddleName() != null ? info.getMiddleName() : "";
        lname = info.getLastName() != null ? info.getLastName() : "";
        press = info.getPress() != null ? info.getPress() : "";
        circular = info.getCircular() != null ? info.getCircular() : "";
        order = info.getOrder() != null ? info.getOrder() : "";
        research = info.getResearch() != null ? info.getResearch() : "";
        publications = info.getPublications() != null ? info.getPublications() : "";
    }
    if(mname != null && !mname.equals(""))
        fullname = fname+" "+mname+" "+lname;
    else
        fullname = fname+" "+lname;
    if(press.equals("Y"))
    {
        if(dailyUpdate.equals(""))
            dailyUpdate = "Press Releases";
    }
    if(circular.equals("Y"))
    {
        if(dailyUpdate.equals(""))
            dailyUpdate = "Circulars";
        else
            dailyUpdate += ", Circulars";
    }
    if(order.equals("Y"))
    {
        if(dailyUpdate.equals(""))
            dailyUpdate = "Orders of Chairman/Members";
        else
            dailyUpdate += ", Orders of Chairman/Members";
    }
    if(research.equals("Y"))
    {
        if(dailyUpdate.equals(""))
            dailyUpdate = "Research";
        else
            dailyUpdate += ", Research";
    }
    if(publications.equals("Y"))
    {
        if(dailyUpdate.equals(""))
            dailyUpdate = "Publications";
        else
            dailyUpdate += ", Publications";
    }
    if(dailyUpdate.equals(""))
        dailyUpdate = "NA";
    String websitePath = home.getMainPath("website_path");
    String mess = "", cls = "";
    if(request.getAttribute("PCHANGED") != null)
    {
        mess = (String) request.getAttribute("PCHANGED");
        request.removeAttribute("PCHANGED");
        if(mess.contains("successfully"))
            cls = "panel-danger";
    }
    String tokenno = home.getAlphaNumbericRandom(10);
    session.setAttribute("TOKENNOFE", tokenno);
%>
	<head>
		<%@page pageEncoding="UTF-8" %>
		<title>सेबी | Member's Profile</title>
        <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
        <meta name="lang" content="hi" />
        <meta name="title" content = "सेबी | Member's Profile" />
        <meta name="description" content = "भारतीय प्रतिभूति और विनिमय बोर्ड (सेबी) की उद्देशिका में सेबी के मूल कार्यों का उल्लेख इस प्रकार है - प्रतिभूतियों (सिक्यूरिटीज़) में निवेश करने वाले निवेशकों के हितों का संरक्षण करना, प्रतिभूति बाजार (सिक्यूरिटीज़ मार्केट) के विकास का उन्नयन करना तथा उसे विनियमित करना और उससे संबंधित या उसके आनुषंगिक विषयों का प्रावधान करना ।" />
        <meta name="keywords" content = "भारतीय प्रतिभूति और विनिमय बोर्ड, सेबी " />
		<link rel="shortcut icon" href="<%=websitePathcommon%>images/icons/sebi-icon.png" type="text/css" media="all" />
		<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
		<link rel="stylesheet" href="<%=websitePathcommon%>fonts/fonts.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePathcommon%>css/reset.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePathcommon%>css/style.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePathcommon%>css/modal.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePathcommon%>css/webslidemenu.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePathcommon%>css/flexslider.css" type="text/css" media="screen" />
		<link rel="stylesheet" href="<%=websitePathcommon%>css/responsive.css" type="text/css" media="all" />		
        <!--[if IE 7]><link rel="stylesheet" href="<%=websitePath%>css/ie7.css" type="text/css" media="all" /><![endif]-->
        <!-- Javascript	================================================== -->
        <!--[if lt IE 9]>
        <script src="<%=websitePath%>js/html5.js"></script>
        <script src="<%=websitePath%>js/css3-mediaqueries.js"></script>
        <link rel="stylesheet" href="<%=websitePath%>css/ie.css" type="text/css" media="all" />
        <![endif]-->
        <script src="<%=websitePathcommon%>js/common.js" type="text/javascript"></script>
        <script src="<%=websitePath%>js/commonsite.js" type="text/javascript"></script>
        <script src="<%=websitePath%>js/profile.js" type="text/javascript"></script>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
<body id="mainContainer">
<html:form action="/home/HomeAction.do" onsubmit="return false;" styleClass="form-horizontal">
    <input type="hidden" name="tokenno" value="<%=tokenno%>"/>
    <%@include file ="../header.jsp"%>
    <!--header-->
    <div class="wrapper clearfix" id="main-content" role="main">
        <div class="two-forth">
            <nav class="cfc-main-header" aria-label="Breadcrumb">
                <ol class="cfc-breadcrumb">
                    <li><a href="<%=websitePath%>index.html" title="Go to Home Page">Home</a></li>
                    <li>&raquo;</li>
                    <li class="active_page">My Profile</li>
                </ol>
            </nav>
<%
            if(info != null)
            {
                String qualification = info.getQualification() != null ? info.getQualification() : "";
                if(qualification.equals("Any Other"))
                   qualification = info.getOther() != null ? info.getOther() : "";
                String occupation = info.getOccupation() != null ? info.getOccupation() : "";
                if(occupation.equals("Others"))
                    occupation = info.getOccupationOther() != null ? info.getOccupationOther() : "";
%>
					<div id="member-wrapper" class="clearfix">
						<section class="inner-box clearfix">
                            <h1>Profile</h1><br/>
							<div class="main_full">
								<div class="add_edit"><a href="/sebiweb/home/HomeAction.do?doModify=yes" class="edit_button">Edit</a> </div>
								<div class="change_passowrd"><a href="#" class="password_button" data-toggle="modal" data-target="#myModal3" onClick='javascript: DrawCaptchaCommon();'>Change Password</a></div>
							</div>
                            <% if (!mess.equals("")) { %>
                            <div class="panel panel-danger">
                                <div class="panel-heading">
                                    <b><font color="<%=cls%>"><%= mess %></font></b>
                                </div>
                            </div>
                             <% } %>
							<div class="main_full full_width">
								<div class="two-column sm-two-column bottom_space2">
									<span class="kp-dropcap lable_font">Email (Login Id) </span>
									<span class="colan">:</span>
									<span class="lable_text"><%= info.getEmailId() != null ? info.getEmailId() : "NA" %></span>
								</div>
							</div>
							<div class="main_full full_width">
								<div class="two-column sm-two-column bottom_space2">
									<span class="kp-dropcap lable_font">Name </span>
									<span class="colan">:</span>
									<span class="lable_text"><%= fullname != null && !fullname.equals("") ? fullname : "NA"  %></span>
								</div>
							</div>
                             <div class="main_full full_width">
								<div class="two-column sm-two-column bottom_space2">
									<span class="kp-dropcap lable_font">Address Line 1</span>
									<span class="colan">:</span>
									<span class="lable_text">
										<%= info.getAddress1() != null ? info.getAddress1() : "NA" %>
									</span>
								</div>
							</div>
                            <%if(info.getAddress2() != null && !info.getAddress2().equals("")){%>
                            <div class="main_full full_width">
								<div class="two-column  sm-two-column bottom_space2">
									<span class="kp-dropcap lable_font">Address Line 2</span>
									<span class="colan">:</span>
									<span class="lable_text">
										<%= info.getAddress2() != null ? info.getAddress2() : "NA" %>
									</span>
								</div>
							</div>
                            <%}%>
							<div class="main_full full_width">
								<div class="two-column sm-two-column bottom_space2">
									<span class="kp-dropcap lable_font">City </span>
									<span class="colan">:</span>
									<span class="lable_text"><%= info.getCity() != null ? info.getCity() : "NA" %></span>
								</div>
								<div class="two-column sm-two-column bottom_space2">
									<span class="kp-dropcap lable_font">State</span>
									<span class="colan">:</span>
									<span class="lable_text">
										<%= info.getState() != null && !info.getState().equals("") ? info.getState() : "NA" %>
									</span>
								</div>
							</div>
							<div class="main_full full_width">
								<div class="two-column sm-two-column bottom_space2">
									<span class="kp-dropcap lable_font">Pin/Zip code </span>
									<span class="colan">:</span>
									<span class="lable_text"><%= info.getPincode() != null && !info.getPincode().equals("") ? info.getPincode() : "NA" %></span>
								</div>
								<div class="two-column sm-two-column bottom_space2">
									<span class="kp-dropcap lable_font">Country</span>
									<span class="colan">:</span>
									<span class="lable_text">
										<%= info.getCountry() != null && !info.getCountry().equals("") ? info.getCountry() : "NA" %>
									</span>
								</div>
							</div>
							<div class="main_full full_width">
								<div class="two-column sm-two-column bottom_space2">
									<span class="kp-dropcap lable_font">Telephone Number </span>
									<span class="colan">:</span>
									<span class="lable_text"><%= info.getTelephone() != null && !info.getTelephone().equals("") ? info.getTelephone() : "NA" %></span>
								</div>
								<div class="two-column sm-two-column bottom_space2">
									<span class="kp-dropcap lable_font">Mobile Number</span>
									<span class="colan">:</span>
									<span class="lable_text">
										<%= info.getMobileno() != null && !info.getMobileno().equals("") ? info.getMobileno() : "NA" %>
									</span>
								</div>
							</div>
							<div class="main_full full_width">
								<div class="two-column sm-two-column bottom_space2">
									<span class="kp-dropcap lable_font">Fax </span>
									<span class="colan">:</span>
									<span class="lable_text"><%= info.getFaxno() != null && !info.getFaxno().equals("") ? info.getFaxno() : "NA" %></span>
								</div>
								<div class="two-column sm-two-column bottom_space2">
									<span class="kp-dropcap lable_font">Gender</span>
									<span class="colan">:</span>
									<span class="lable_text">
										<%= info.getGender() != null && !info.getGender().equals("") ? info.getGender() : "NA" %>
									</span>
								</div>
							</div>
							<div class="main_full full_width">
								<div class="two-column sm-two-column bottom_space2">
									<span class="kp-dropcap lable_font">Qualification </span>
									<span class="colan">:</span>
									<span class="lable_text"><%= (!qualification.equals("")) ? qualification : "NA" %></span>
								</div>
								<div class="two-column sm-two-column bottom_space2">
									<span class="kp-dropcap lable_font">Occupation</span>
									<span class="colan">:</span>
									<span class="lable_text">
										<%= !occupation.equals("") ? occupation : "NA" %>
									</span>
								</div>
							</div>
							<div class="main_full full_width">
								<div class="two-column sm-two-column bottom_space2">
									<span class="kp-dropcap lable_font">Date of Birth </span>
									<span class="colan">:</span>
									<span class="lable_text"><%= (info.getDobShow() != null && !info.getDobShow().equals("00-00-0000") && !info.getDobShow().equals("")) ? info.getDobShow() : "NA" %></span>
								</div>
							</div>
							<div class="main_full full_width">
								<div class="two-column sm-two-column bottom_space2">
									<span class="kp-dropcap lable_font">Daily Update </span>
									<span class="colan">:</span>
									<span class="lable_text"><%= dailyUpdate %></span>
								</div>
							</div>
						</section>
					</div>
                    <%}%>
				</div>
			</div>
            <div id='footer-aside'>
              <script type="text/javascript" src="<%=websitePath%>js/footer.js"></script>
            </div>
            <%@include file ="../logindiv.jsp"%>
                <div class="modal fade" id="myModal3" tabindex="-1" role="dialog" aria-labelledby="myModalLabel" aria-hidden="true">
                    <div class="modal-dialog login_div" role="document">
                        <div class="modal-content">
                            <div class="modal-header">
                                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                                    <span aria-hidden="true">&times;</span>
                                </button>
                                <h4 class="modal-title" id="myModalLabel">Change Password</h4>
                            </div>
                            <div class="modal-body">
                                <fieldset class="fieldset_area">
                                    <div class="form-group">
                                        <div class="input-group">
                                            <div class="input-group-addon"><i class="fa fa-key" aria-hidden="true"></i></div>
                                        <input name="chpassword" class="form-control" placeholder="Enter Current Password" type="password" maxlength="100" autocomplete="off"></div>
                                    </div>
                                    <div class="form-group">
                                        <div class="input-group">
                                            <div class="input-group-addon"><i class="fa fa-key" aria-hidden="true"></i></div>
                                        <input name="chnewpassword" class="form-control" placeholder="Enter New Password" type="password" maxlength="100" autocomplete="off"></div>
                                    </div>
                                    <div class="form-group">
                                        <div class="input-group">
                                            <div class="input-group-addon"><i class="fa fa-key" aria-hidden="true"></i></div>
                                        <input name="chnewpasswordconfirm" class="form-control" placeholder="Confirm New Password" type="password" maxlength="20" value="" autocomplete="off"></div>
                                    </div>
                                    <div class='form-group'>
                                        <div class='two-column-1 sm-two-column-1 bottom_space2'>
                                            <span class='kp-dropcap lable_font-1'>Please fill the captcha code</span>
                                            <input type='text' id='txtCaptcha_common' readonly class='captcha_text contact-captcha' maxlength='20' onfocus="javascript: disableCopy('txtCaptcha_common');" onmousedown='javascript: DisableRightClick(event)' onkeydown="DisableRightClick(event)"/>
                                            <input type='button' id='btnrefresh' class='refreshcaptcha' onClick='javascript: DrawCaptchaCommon();'/>
                                            <div id='audio'></div><a href="javascript: speakcaptcha('txtCaptcha_common');" title='Text to Speech' style='float: left;'><em class='fa fa-volume-up'></em></a>
                                            <div class='cl'>
                                                <input type='text' class='captcha_input' name='cap_common' id='txtInputcommon' maxlength='20' onfocus="javascript: disablePaste('txtInputcommon');" onmousedown='javascript: DisableRightClick(event)' onkeydown="DisableRightClick(event)"/>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="sign_button">
                                        <div class="col-md-12">
                                            <a title="Submit to change password" href="javascript: submitChangePassword();" class="btn btn-default btn-bigger sign_main_but">Submit</a>
                                            <a title="close" href="javascript: closeChangePassword();" class="btn btn-default btn-bigger close-btn" style="margin-left: 9px;">Close</a>
                                        </div>
                                    </div>
                                </fieldset>
                            </div>
                        </div>
                    </div>
                </div>
        <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/jquery-2.2.4.min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/jquery.min.js"></script>
		<script type="text/javascript" src="<%=websitePathcommon%>js/b_min.js"></script>
		<script type="text/javascript" src="<%=websitePathcommon%>js/webslidemenu1.js"></script>
		<script type="text/javascript" src="<%=websitePathcommon%>js/jquery-1.7.1.min.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/sticky.js"></script>
        <script type="text/javascript" src="<%=websitePathcommon%>js/custom.js"></script>
		<script type="text/javascript" src="<%=websitePathcommon%>js/jquery.flexslider.js"></script>
		<script type="text/javascript" src="<%=websitePathcommon%>js/cufon-yui.js"></script>
        <script type="text/javascript">
            $("form").attr('autocomplete', 'off');
        </script>
			</html:form>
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
            //addLoadEvent(setmenu('1'));
            addLoadEvent(chcklogin());
            addLoadEvent(getmarquee());
            addLoadEvent(function() {
            })
        </script>
		</body>
<%
}
catch(Exception e)
{
    e.printStackTrace();
}
%>
	</html>