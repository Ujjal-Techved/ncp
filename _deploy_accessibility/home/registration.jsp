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
    String message = "",message1 = "",marquee="";
    if (request.getAttribute("MESSAGE") != null)
    {
        message = (String)request.getAttribute("MESSAGE");
        request.removeAttribute("MESSAGE");
    }
    if (request.getAttribute("MESSAGE1") != null)
    {
        message1 = (String)request.getAttribute("MESSAGE1");
        request.removeAttribute("MESSAGE1");
    }
    if(request.getAttribute("NOTIFICATION") != null)
        marquee = (String) request.getAttribute("NOTIFICATION");
    String websitePath = home.getMainPath("website_path");
%>
	<head>
		<%@page pageEncoding="UTF-8" %>
		<title>SEBI | Registration for email updates from SEBI</title>
        <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1" />
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
        <meta name="lang" content="en" />
        <meta name="title" content = "SEBI | Registration" />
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
        <script src="../js/profile.js" type="text/javascript"></script>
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
	<body id="mainContainer" onload="javascript: loadMethod();">
    <html:form action="/home/HomeAction.do" onsubmit="return false;" styleClass="form-horizontal">
    <html:hidden property="siteuserId"/>
    <html:hidden property="doSaveRegister"/>
    <html:hidden property="currdate"/>
        <%@include file ="../header.jsp"%>
        <!--header-->
        <div class="wrapper clearfix" id="main-content" role="main">
            <div class="two-forth">
                <nav class="cfc-main-header" aria-label="Breadcrumb">
                    <ol class="cfc-breadcrumb">
                        <li><a href="<%=websitePath%>index.html" title="Go to Home Page">Home</a></li>
                        <li>&raquo;</li>
                        <% if (!message1.equals("")) {  %>
                        <li class="active_page">Thank You</li>
                        <% } else { %>
                        <li class="active_page"><span id="TDIV">Registration for email updates from SEBI</span></li>
                        <% } %>
                    </ol>
                    </nav>
                    <div id="member-wrapper" class="clearfix">
                        <section class="inner-box clearfix">
                            <% if (!message1.equals("")) {  %>
                            <h1>Thank You</h1>
								<h4>
									<%= message1 %>
								</h4>
                             <% } else { %>
                            <h1><span id="TDIV1">Registration for email updates from SEBI</span></h1><br/>
                            <h4>If you are interested in receiving information on updates from the SEBI directly to your email inbox, please register below:<br/>
                                <b>Note:</b> Upon successful registration, the password would be generated by the system and emailed to your specified Email-Id.</h4>
                            <% if (!message.equals("")) {  %>
                            <div class="panel panel-danger">
                                <div class="panel-heading">
                                    <b><font color="red"><%=message%></font></b>
                                </div>
                            </div>
                             <% } %>
                            <span class="comments-form-note"><span class="mandatory">*</span> Mandatory Fields</span>
                            <div id="errorid" style="font-weight: bold; color: #ed0000; margin-bottom: 5px; float: left;width: 100%;"></div>
                            <div class="full bottom_space">
                                <div class="two-column sm-two-column bottom_space2">
                                    <span class="kp-dropcap lable_font"><label for="readmore1">Email (Login Id)</label> <span class="mandatory">*</span></span>
                                    <span class="colan">:</span>
                                    <span class="lable_text"><html:text property="emailId" styleClass="form_control" maxlength="150" styleId="readmore1"/></span>
                                    <script type="text/javascript">
                                        document.getElementById('readmore1').setAttribute('autocomplete', 'off');
                                    </script>
                                </div>
                                <div class="two-column sm-two-column bottom_space2">
                                    <span class="kp-dropcap lable_font"><label for="readmore2">First Name</label> <span class="mandatory">*</span></span>
                                    <span class="colan">:</span>
                                    <span class="lable_text"><html:text property="firstName" styleClass="form_control" maxlength="150" styleId="readmore2"/></span>
                                    <script type="text/javascript">
                                        document.getElementById('readmore2').setAttribute('autocomplete', 'off');
                                    </script>
                                </div>
                            </div>
                            <div class="full bottom_space">
                                <div class="two-column sm-two-column bottom_space2">
                                    <span class="kp-dropcap lable_font"><label for="readmore3">Middle Name</label> </span>
                                    <span class="colan">:</span>
                                    <span class="lable_text"><html:text property="middleName" styleClass="form_control" maxlength="150" styleId="readmore3"/></span>
                                    <script type="text/javascript">
                                        document.getElementById('readmore3').setAttribute('autocomplete', 'off');
                                    </script>
                                </div>
                                <div class="two-column sm-two-column bottom_space2">
                                    <span class="kp-dropcap lable_font"><label for="readmore4">Last Name</label> <span class="mandatory">*</span></span>
                                    <span class="colan">:</span>
                                    <span class="lable_text"><html:text property="lastName" styleClass="form_control" maxlength="150" styleId="readmore4"/></span>
                                    <script type="text/javascript">
                                        document.getElementById('readmore4').setAttribute('autocomplete', 'off');
                                    </script>
                                </div>
                            </div>
                            <div class="full bottom_space">
                                <div class="two-column sm-two-column bottom_space2">
                                    <span class="kp-dropcap lable_font"><label for="add1">Address Line 1</label> <span class="mandatory">*</span></span>
                                    <span class="colan">:</span>
                                    <span class="lable_text"><html:text property="add1" styleId="add1" styleClass="form_control" maxlength="200"/></span>
                                    <script type="text/javascript">
                                        document.getElementById('add1').setAttribute('autocomplete', 'off');
                                    </script>
                                </div>
                                <div class="two-column sm-two-column bottom_space2">
                                    <span class="kp-dropcap lable_font"><label for="add2">Address Line 2</label> </span>
                                    <span class="colan">:</span>
                                    <span class="lable_text"><html:text property="add2" styleId="add2" styleClass="form_control" maxlength="200"/></span>
                                    <script type="text/javascript">
                                        document.getElementById('add2').setAttribute('autocomplete', 'off');
                                    </script>
                                </div>
                            </div>
                            <div class="full bottom_space">
                                <div class="two-column sm-two-column bottom_space2">
                                    <span class="kp-dropcap lable_font"><label for="city">City</label> <span class="mandatory">*</span></span>
                                    <span class="colan">:</span>
                                    <span class="lable_text"><html:text property="city" styleId="city" styleClass="form_control" maxlength="50"/></span>
                                    <script type="text/javascript">
                                        document.getElementById('city').setAttribute('autocomplete', 'off');
                                    </script>
                                </div>
                                <div class="two-column sm-two-column bottom_space2">
                                    <span class="kp-dropcap lable_font"><label for="state">State</label> <span class="mandatory">*</span></span>
                                    <span class="colan">:</span>
                                    <span class="lable_text"><html:text property="state" styleId="state" styleClass="form_control" maxlength="50" onkeypress="return allowAlphabets(event);"/></span>
                                    <script type="text/javascript">
                                        document.getElementById('state').setAttribute('autocomplete', 'off');
                                    </script>
                                </div>
                            </div>
                            <div class="full bottom_space">
                                <div class="two-column sm-two-column bottom_space2">
                                    <span class="kp-dropcap lable_font"><label for="pincode">Pin/Zip code</label> </span>
                                    <span class="colan">:</span>
                                    <span class="lable_text"><html:text property="pincode" styleClass="form_control" maxlength="10" styleId="pincode" onfocus="disablePaste('pincode')" onkeypress="return allowPositiveNumber(event);" onmousedown="DisableRightClick(event);"  onkeydown="DisableRightClick(event)"/></span>
                                    <script type="text/javascript">
                                        document.getElementById('pincode').setAttribute('autocomplete', 'off');
                                    </script>
                                </div>
                                <div class="two-column sm-two-column bottom_space2">
                                    <span class="kp-dropcap lable_font"><label for="country">Country</label> <span class="mandatory">*</span></span>
                                    <span class="colan">:</span>
                                    <span class="lable_text"><html:text property="country" styleId="country" styleClass="form_control" maxlength="50"/></span>
                                    <script type="text/javascript">
                                        document.getElementById('country').setAttribute('autocomplete', 'off');
                                    </script>
                                </div>
                            </div>
                            <div class="full bottom_space">
                                <div class="two-column sm-two-column bottom_space2">
                                    <span class="kp-dropcap lable_font"><label for="teleno">Telephone Number</label> </span>
                                    <span class="colan">:</span>
                                    <span class="lable_text"><html:text property="teleno" styleClass="form_control" maxlength="20" styleId="teleno" onfocus="disablePaste('teleno')" onkeypress="return allowPositiveNumber(event);" onmousedown="DisableRightClick(event)" onkeydown="DisableRightClick(event)"/></span>
                                    <script type="text/javascript">
                                        document.getElementById('telno').setAttribute('autocomplete', 'off');
                                    </script>
                                </div>
                                <div class="two-column sm-two-column bottom_space2">
                                    <span class="kp-dropcap lable_font"><label for="mobileno">Mobile Number</label></span>
                                    <span class="colan">:</span>
                                    <span class="lable_text"><html:text property="mobileno" styleClass="form_control" maxlength="20" styleId="mobileno" onfocus="disablePaste('mobileno')" onkeypress="return allowPositiveNumber(event);" onmousedown="DisableRightClick(event)" onkeydown="DisableRightClick(event)"/></span>
                                    <script type="text/javascript">
                                        document.getElementById('mobileno').setAttribute('autocomplete', 'off');
                                    </script>
                                </div>
                            </div>
                            <div class="full bottom_space">
                                <div class="two-column sm-two-column bottom_space2">
                                    <span class="kp-dropcap lable_font"><label for="faxno">Fax</label></span>
                                    <span class="colan">:</span>
                                    <span class="lable_text"><html:text property="faxno" styleClass="form_control" maxlength="20" styleId="faxno" onfocus="disablePaste('faxno')" onkeypress="return allowPositiveNumber(event);" onmousedown="DisableRightClick(event)" onkeydown="DisableRightClick(event)"/></span>
                                    <script type="text/javascript">
                                        document.getElementById('faxno').setAttribute('autocomplete', 'off');
                                    </script>
                                </div>
                                <div class="two-column sm-two-column bottom_space2">
                                    <span class="kp-dropcap lable_font"><label for="gender">Gender</label></span>
                                    <span class="colan">:</span>
                                    <span class="lable_text styled-select2">
                                        <html:select property="gender" styleId="gender" styleClass="select_control">
                                            <html:option value="">--Select Gender--</html:option>
                                            <html:option value="Male">Male</html:option>
                                            <html:option value="Female">Female</html:option>
                                            <html:option value="Other">Other</html:option>                                            
                                        </html:select>
                                    </span>
                                </div>
                            </div>
                            <div class="full bottom_space">
                                <div class="two-column sm-two-column bottom_space2">
                                    <span class="kp-dropcap lable_font"><label for="qualification">Qualification</label></span>
                                    <span class="colan">:</span>
                                    <span class="lable_text styled-select2">
                                        <html:select property="qualification" styleId="qualification" styleClass="select_control" onchange="javascript: checkQualification();">
                                            <html:option value="">--Select Qualification--</html:option>
                                            <html:option value="Graduate">Graduate</html:option>
                                            <html:option value="Post Graduate">Post Graduate</html:option>
                                            <html:option value="Professional Qualification">Professional Qualification</html:option>
                                            <html:option value="Any Other">Any Other</html:option>
                                        </html:select>
                                    </span>
                                </div>
                                <div class="two-column sm-two-column bottom_space2" id="Qualification_div" style="display:none;">
                                    <span class="kp-dropcap lable_font"><label for="other">Specify Qualification</label> <span class="mandatory">*</span></span>
                                    <span class="colan">:</span>
                                    <span class="lable_text"><html:text property="other" styleId="other" styleClass="form_control" maxlength="50"/></span>
                                    <script type="text/javascript">
                                        document.getElementById('other').setAttribute('autocomplete', 'off');
                                    </script>
                                </div>                                
                            </div>
                            <div class="full bottom_space">
                                <div class="two-column sm-two-column bottom_space2">
                                    <span class="kp-dropcap lable_font"><label for="occupation">Occupation</label> <span class="mandatory">*</span></span>
                                    <span class="colan">:</span>
                                    <span class="lable_text styled-select2">
                                        <html:select property="occupation" styleId="occupation" styleClass="select_control" onchange="javascript: checkOccupation();">
                                            <html:option value="">--Select Occupation--</html:option>
                                            <html:option value="Business">Business</html:option>
                                            <html:option value="Student">Student</html:option>
                                            <html:option value="Professional">Professional</html:option>
                                            <html:option value="Researcher">Researcher</html:option>
                                            <html:option value="Others">Others</html:option>
                                        </html:select>
                                    </span>
                                </div>
                                <div class="two-column sm-two-column bottom_space2" id="Occupation_div" style="display:none;">
                                    <span class="kp-dropcap lable_font"><label for="other">Specify Occupation</label> <span class="mandatory">*</span></span>
                                    <span class="colan">:</span>
                                    <span class="lable_text"><html:text property="otherOccupation" styleId="otherOccupation" styleClass="form_control" maxlength="50"/></span>
                                    <script type="text/javascript">
                                        document.getElementById('otherOccupation').setAttribute('autocomplete', 'off');
                                    </script>
                                </div>
                            </div>
                            <div class="full bottom_space">
                                <div class="full bottom_space">
                                    <div class="two-column sm-two-column bottom_space2">
                                        <span class="kp-dropcap lable_font"><label for="day">Date of Birth</label></span>
                                        <span class="colan">:</span>
                                        <span class="lable_text styled-select2">
                                            <html:select property="day" styleId="day" styleClass="select_control dd">
                                                <html:option value="-1">DD</html:option>
                                                <html:option value="01">01</html:option>
                                                <html:option value="02">02</html:option>
                                                <html:option value="03">03</html:option>
                                                <html:option value="04">04</html:option>
                                                <html:option value="05">05</html:option>
                                                <html:option value="06">06</html:option>
                                                <html:option value="07">07</html:option>
                                                <html:option value="08">08</html:option>
                                                <html:option value="09">09</html:option>
                                                <html:option value="10">10</html:option>
                                                <html:option value="11">11</html:option>
                                                <html:option value="12">12</html:option>
                                                <html:option value="13">13</html:option>
                                                <html:option value="14">14</html:option>
                                                <html:option value="15">15</html:option>
                                                <html:option value="16">16</html:option>
                                                <html:option value="17">17</html:option>
                                                <html:option value="18">18</html:option>
                                                <html:option value="19">19</html:option>
                                                <html:option value="20">20</html:option>
                                                <html:option value="21">21</html:option>
                                                <html:option value="22">22</html:option>
                                                <html:option value="23">23</html:option>
                                                <html:option value="24">24</html:option>
                                                <html:option value="25">25</html:option>
                                                <html:option value="26">26</html:option>
                                                <html:option value="27">27</html:option>
                                                <html:option value="28">28</html:option>
                                                <html:option value="29">29</html:option>
                                                <html:option value="30">30</html:option>
                                                <html:option value="31">31</html:option>
                                            </html:select>
                                            <html:select property="month" styleClass="select_control mm">
                                                <html:option value="-1">MM</html:option>
                                                <html:option value="01">Jan</html:option>
                                                <html:option value="02">Feb</html:option>
                                                <html:option value="03">Mar</html:option>
                                                <html:option value="04">Apr</html:option>
                                                <html:option value="05">May</html:option>
                                                <html:option value="06">Jun</html:option>
                                                <html:option value="07">Jul</html:option>
                                                <html:option value="08">Aug</html:option>
                                                <html:option value="09">Sep</html:option>
                                                <html:option value="10">Oct</html:option>
                                                <html:option value="11">Nov</html:option>
                                                <html:option value="12">Dec</html:option>
                                            </html:select>
                                            <html:text property="year" styleClass="yyyy" maxlength="4" styleId="year" onfocus="disablePaste('year')" onkeypress="return allowPositiveNumber(event);" onmousedown="DisableRightClick(event)" onkeydown="DisableRightClick(event)"/>
                                            <script type="text/javascript">
                                                 document.getElementById('year').setAttribute('placeholder', 'YYYY');
                                            </script>
                                        </span>
                                    </div>
                                </div>
                            </div>
                            <div class="full bottom_space bottom_space2">
                                <span class="kp-dropcap lable_font2">To receive updates via email, please check the following:</span>
                                <div class="checkbox_area">
                                    <label><span><html:checkbox property="press" value="Y"/></span><span class="check_content">Press Releases</span></label>
                                    <label><span><html:checkbox property="circular" value="Y"/></span><span class="check_content">Circulars</span></label>
                                    <label><span><html:checkbox property="orders" value="Y"/></span><span class="check_content">Orders of Chairman/Members</span></label>
                                    <label><span><html:checkbox property="research" value="Y"/></span><span class="check_content">Research</span></label>
                                    <label><span><html:checkbox property="publications" value="Y"/></span><span class="check_content">Publications</span></label>
                                </div>
                            </div>
                            <div class='full bottom_space2'>
                                <div class='two-column-1 sm-two-column-1 bottom_space2'>
                                    <span class='kp-dropcap lable_font-1'><label for="txtInputreg">Please fill the captcha code without space</label></span>
                                    <input type='text' id='txtCaptcha_reg' readonly class='captcha_text contact-captcha' maxlength='20' onfocus="javascript: disableCopy('txtCaptcha_reg');" onmousedown='javascript: DisableRightClick(event)' onkeydown='javascript: DisableRightClick(event)'/>
                                    <a class="refreshcaptcha" href="javascript: DrawCaptchaReg();" title="Refresh Captcha"><img src="https://www.sebi.gov.in/images/icons/refresh-icon.jpg" alt="Refresh Captcha"/></a>
                                    <div id='audio'></div><a href="javascript: speakcaptcha('txtCaptcha_reg');" title='Text to Speech' style='float: left;'><em class='fa fa-volume-up'></em></a>
                                    <div class='cl'>
                                        <input type='text' class='captcha_input' name='cap_reg' id='txtInputreg' maxlength='20' onfocus="javascript: disablePaste('txtInputreg');" onmousedown='javascript: DisableRightClick(event)' onkeydown='javascript: DisableRightClick(event)' autocomplete="off"/>
                                    </div>
                                </div>
                            </div>
                            <div class="full bottom_space submit_reset main_submit">
                                <span id="suDiv">
                                    <a href="javascript:submitregisterForm();" type="submit" class="submit submit_reset">Submit</a>
                                    <a href="javascript:resetregisterForm();" class="reset submit_reset">Reset</a>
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
        <script type="text/javascript" src="https://www.sebi.gov.in/js/emailtofriend.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/jquery-2.2.4.min.js"></script>
		<script type="text/javascript" src="<%=websitePath%>js/jquery.min.js"></script>
		<script type="text/javascript" src="<%=websitePath%>js/b_min.js"></script>
		<script type="text/javascript" src="<%=websitePath%>js/webslidemenu1.js"></script>
		<script type="text/javascript" src="<%=websitePath%>js/jquery-1.7.1.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/sticky.js"></script>
		<script type="text/javascript" src="<%=websitePath%>js/jquery.flexslider.js"></script>
		<script type="text/javascript" src="<%=websitePath%>js/cufon-yui.js"></script>		
        <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/custom.js"></script>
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
            addLoadEvent(readmore());
            addLoadEvent(showT());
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