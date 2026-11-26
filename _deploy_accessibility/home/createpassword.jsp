<%@page contentType="text/html"%>
<%@page language="java" %>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="com.web.sebiweb.home.*" %>
<jsp:useBean id="home" class="com.web.sebiweb.home.Home" scope="page"/>
<!DOCTYPE html>
<html lang="en">
<%
try
{
    String message = "", siteuserIds = "", email = "", randomp = "", clname = "red";
    int pflag = 0, siteuserId = 0, showinput = 1;
    if (request.getAttribute("MESSAGECP") != null)
    {
        message = (String)request.getAttribute("MESSAGECP");
        request.removeAttribute("MESSAGECP");
        if(message.equals("Password updated successfully."))
        {
            showinput = 0;
            clname = "green";
        }
        else
        {
            showinput = 1;
            clname = "red";
        }
    }
    else
    {
        siteuserIds = request.getParameter("val1") != null && !request.getParameter("val1").equals("") ? home.decipher(request.getParameter("val1")) : "0";
        email = request.getParameter("val2") != null ? home.decipher(request.getParameter("val2")) : "";
        randomp = request.getParameter("randomp") != null ? home.decipher(request.getParameter("randomp")) : "";
        siteuserId = Integer.parseInt(siteuserIds);
        if(siteuserId > 0 && !email.equals("") && !randomp.equals(""))
        {
            HomeInfo info = home.getLoginDetailWithFlag(siteuserId, email, randomp);
            if(info != null)
            {
                pflag = info.getPflag();
            }
        }
        else
        {
            message = "Incorrect Link";
            showinput = 0;
        }        
        if(pflag == 0 || pflag == 3)
        {
            message = "You already created your password once by using this link.";
            showinput = 0;
        }
    }
    String websitePath = home.getMainPath("website_path");
%>
	<head>
		<%@page pageEncoding="UTF-8" %>
		<title>SEBI | Create Password</title>
        <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1" />
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
        <meta name="lang" content="en" />
        <meta name="title" content = "SEBI | Create Password" />
        <meta name="description" content = "Securities and Exchange Board of India is made for protect the interests of investors in securities and to promote the development of, and to regulate the securities market and for matters connected therewith or incidental thereto" />
        <meta name="keywords" content = "Securities and Exchange Board of India, SEBI" />
		<link rel="shortcut icon" href="<%=websitePath%>images/icons/sebi-icon.png" type="text/css" media="all">
		<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
		<link rel="stylesheet" href="<%=websitePath%>fonts/fonts.css" type="text/css" media="all">
		<link rel="stylesheet" href="<%=websitePath%>css/reset.css" type="text/css" media="all">
		<link rel="stylesheet" href="<%=websitePath%>css/style.css" type="text/css" media="all">
		<link rel="stylesheet" href="<%=websitePath%>css/modal.css" type="text/css" media="all">
		<link rel="stylesheet" href="<%=websitePath%>css/webslidemenu.css" type="text/css" media="all" />
		<link rel="stylesheet" href="<%=websitePath%>css/prettyPhoto.css" type="text/css" media="screen" />
		<link rel="stylesheet" href="<%=websitePath%>css/flexslider.css" type="text/css" media="screen" />
		<link rel="stylesheet" href="<%=websitePath%>css/responsive.css" type="text/css" media="all">        
        <!--[if IE 7]><link rel="stylesheet" href="<%=websitePath%>css/ie7.css" type="text/css" media="all" /><![endif]-->
        <!-- Javascript	================================================== -->
        <!--[if lt IE 9]>
        <script src="<%=websitePath%>js/html5.js"></script>
        <script src="<%=websitePath%>js/css3-mediaqueries.js"></script>
        <link rel="stylesheet" href="<%=websitePath%>css/ie.css" type="text/css" media="all" />
        <![endif]-->
        <script src="<%=websitePath%>js/common.js" type="text/javascript"></script>
        <script src="<%=websitePath%>js/commonsite.js" type="text/javascript"></script>
        <script src="<%=websitePath%>js/createpassword.js" type="text/javascript"></script>
		<style>
			body{ font-family:Arial, Helvetica, sans-serif;}
			.res-box {
			float: left;
			margin: 5px;
			padding: 5px;
			width: 300px;
			height: 300px;
			border: 1px solid black;
			}
		</style>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
<body id="mainContainer">
<html:form action="/home/HomeAction.do" onsubmit="return false;" styleClass="form-horizontal">
<input type="hidden" name="val1" value="<%=siteuserId%>"/>
<input type="hidden" name="val2" value="<%=email%>"/>
<input type="hidden" name="randomp" value="<%=randomp%>"/>
<html:hidden property="doUpdatePassword"/>
        <%@include file ="../header.jsp"%>
        <!--header-->
        <div class="wrapper clearfix" id="main-content" role="main">
            <div class="two-forth">
                <div class="cfc-main-header">
                    <ul class="cfc-breadcrumb">
                        <li><a href="<%=websitePath%>index.html" title="Go to Home Page">Home</a></li>
                        <li>&raquo;</li>                        
                        <li class="active_page">Create Password</li>
                    </ul>
                    <div id="member-wrapper" class="clearfix">
                        <section class="inner-box clearfix">
                            <h1>Create Password</h1><br/>
                            <% if(!message.equals("")) { %>
                            <div class="panel panel-danger">
                                <div class="panel-heading">
                                    <b><font color="<%=clname%>"><%=message%></font></b>
                                </div>
                            </div>
                             <% } if(showinput == 1){ %>
                            <span class="comments-form-note">Field mark with <span class="mandatory">*</span> are mandatory.</span>
                            <div class="full bottom_space">
                                <div class="two-column sm-two-column bottom_space2">
                                    <span class="kp-dropcap lable_font">New Password <span class="mandatory">*</span></span>
                                    <span class="colan">:</span>
                                    <span class="lable_text"><html:password property="fpassword" styleClass="form_control" maxlength="20" styleId="fpassword"/></span>
                                    <script type="text/javascript">
                                        document.getElementById('fpassword').setAttribute('autocomplete', 'off');
                                    </script>
                                </div>
                            </div>
                            <div class="full bottom_space">
                                <div class="two-column sm-two-column bottom_space2">
                                    <span class="kp-dropcap lable_font">Confirm Password <span class="mandatory">*</span></span>
                                    <span class="colan">:</span>
                                    <span class="lable_text"><html:password property="cfpassword" styleClass="form_control" maxlength="150" styleId="cfpassword"/></span>
                                    <script type="text/javascript">
                                        document.getElementById('cfpassword').setAttribute('autocomplete', 'off');
                                    </script>
                                </div>
                            </div>                            
                            <div class='full bottom_space2'>
                                <div class='two-column-1 sm-two-column-1 bottom_space2'>
                                    <span class='kp-dropcap lable_font-1'>Please fill the captcha code without space</span>
                                    <input type='text' id='txtCaptcha_reg' readonly class='captcha_text contact-captcha' maxlength='20' onfocus="javascript: disableCopy('txtCaptcha_reg');" onmousedown='javascript: DisableRightClick(event)' onkeydown="DisableRightClick(event)"/>
                                    <input type='button' id='btnrefresh' class='refreshcaptcha' onClick='DrawCaptchaReg();'/>
                                    <div id='audio'></div><a href="javascript: speakcaptcha('txtCaptcha_reg');" title='Text to Speech' style='float: left;'><em class='fa fa-volume-up'></em></a>
                                    <div class='cl'>
                                        <input type='text' class='captcha_input' name='cap_reg' id='txtInputreg' maxlength='20' onfocus="javascript: disablePaste('txtInputreg');" onmousedown='javascript: DisableRightClick(event)' onkeydown="DisableRightClick(event)" autocomplete="off"/>
                                    </div>
                                </div>
                            </div>
                            <div class="full bottom_space submit_reset main_submit">
                                <span id="suDiv">
                                    <a href="javascript: submitNewPassword();" type="submit" class="submit submit_reset">Submit</a>
                                    <a href="javascript: resetNewPassword();" class="reset submit_reset">Reset</a>
                                </span>
                            </div>
                            <% } %>
                        </section>
                    </div>
                </div>
            </div>
        </div>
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
            addLoadEvent(DrawCaptchaReg());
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