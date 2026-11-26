<%@page contentType="text/html"%>
<%@page language="java" %>
<%@page import="java.util.ArrayList"%>
<%@page import="com.web.sebiweb.home.ProposalInfo" %>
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
    
    ProposalInfo info = null;
    ArrayList list = new ArrayList();
    int commentId;
    String holder;
    int noOfProposal;
    if(request.getAttribute("PROPOSAL_LIST") != null)
        list = (ArrayList)request.getAttribute("PROPOSAL_LIST");
    int total = list.size();
    System.out.println("total - " + total );
%>
	<head>
		<%@page pageEncoding="UTF-8" %>
		<title>SEBI | Public Comments</title>
        <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1" />
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
        <meta name="lang" content="en" />
        <meta name="title" content = "SEBI | Public Comments" />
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
        <script src="<%=websitePath%>js/common.js" type="text/javascript"></script>
        <script src="<%=websitePath%>js/commonsite.js" type="text/javascript"></script>
        <script src="../js/publiccomments.js" type="text/javascript"></script>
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
                        .rationale_space{
                            width: 100%;
                            margin-top: 14em;
                        }
                        .lable_font1{
                            font-size: 11px;
                            width: 12.3% !important;
                            text-align: left;
                            line-height: 25px;
                            margin-top: 0px;
                            height: 30px;
                        }
                        .lable_font2{
                            font-size: 11px;
                            width: 25% !important;
                            text-align: left;
                            line-height: 25px;
                            margin-top: 0px;
                            height: 30px;
                        }
		</style>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
	<body id="mainContainer">
    <html:form action="/home/HomeAction.do" onsubmit="return false;" styleClass="form-horizontal">
    <html:hidden property="siteuserId"/>
    <html:hidden property="doSavePubliccomments"/>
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
                        <li class="active_page"><span id="TDIV">Public Comments</span></li>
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
                            <h1><span id="TDIV1">Public Comments</span>
                            </h1><br/>
                            <div class="social-share-btn"> 
                                <script type="text/javascript" src="<%=websitePath%>js/sharenew.js"></script> 
                            </div>
            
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
                                    <span class="kp-dropcap lable_font"><label for="readmore2">Name</label> <span class="mandatory">*</span></span>
                                    <span class="colan">:</span>
                                    <span class="lable_text"><html:text property="firstName" styleClass="form_control" maxlength="150" styleId="readmore2"/></span>
                                    <script type="text/javascript">
                                        document.getElementById('readmore2').setAttribute('autocomplete', 'off');
                                    </script>
                                </div>
                                <div class="two-column sm-two-column bottom_space2">
                                    <span class="kp-dropcap lable_font"><label for="readmore1">Email</label> <span class="mandatory">*</span></span>
                                    <span class="colan">:</span>
                                    <span class="lable_text"><html:text property="emailId" styleClass="form_control" maxlength="150" styleId="readmore1"/></span>
                                    <script type="text/javascript">
                                        document.getElementById('readmore1').setAttribute('autocomplete', 'off');
                                    </script>
                                </div>
                                
                            </div>
                                    
                             <div class="full bottom_space">
                                 <div class="two-column sm-two-column bottom_space2">
                                    <span class="kp-dropcap lable_font"><label for="mobileno">Mobile Number</label> <span class="mandatory">*</span></span>
                                    <span class="colan">:</span>
                                    <span class="lable_text"><input type="text" name="mobileno" maxlength="10" value="" onmousedown="DisableRightClick(event)" onkeydown="DisableRightClick(event)" onkeypress="return allowPositiveNumber(event);" onfocus="disablePaste('mobileno')" class="form_control" id="mobileno"></span>
                                    <script type="text/javascript">
                                        document.getElementById('mobileno').setAttribute('autocomplete', 'off');
                                    </script>
                                </div>
                                <div class="two-column sm-two-column bottom_space2">
                                    <span class="kp-dropcap lable_font"><label for="holder">Public Comments On</label> <span class="mandatory">*</span></span>
                                    <span class="colan">:</span>
                                    <span class="lable_text styled-select2">
                                        <select name="holder" class="select_control" id="holder" onchange="javascript: showPropRdBtn();">
                                            <option value="">--Select Public Comments On--</option>
                                            <%
                                                 for(int i=0; i<total; i++){
                                                    info = (ProposalInfo)list.get(i);                                                         
                                                    commentId = info.getCommentsId();
                                                    holder =  info.getHolder();
                                            %>
                                              
                                                <option value="<%= commentId %>"><%= holder %></option>
                                            
                                            <%
                                                 }
                                            %>
<!--                                            <option value="E-Voting Facility by Listed Entities">E-Voting Facility by Listed Entities</option>
                                            <option value="Relaxation with respect to QIP Issues">Relaxation with respect to QIP Issues</option>
                                            <option value="Amendment to SEBI (Delisting of Equity Shares) Regulations, 2009">Amendment to SEBI (Delisting of Equity Shares) Regulations, 2009</option>
                                            <option value="Review of Regulatory Framework for Corporate Bonds and Debenture Trustees">Review of Regulatory Framework for Corporate Bonds and Debenture Trustees</option>-->
                                        </select>
                                    </span>
                                </div>
                            </div>
                             
                            <%
                                for(int i=0; i<total; i++){
                                    info = (ProposalInfo)list.get(i);                                                         
                                    commentId = info.getCommentsId();
                                    noOfProposal = info.getNoOfProposals();
                            %>

                            <input id="<%= commentId %>id" value="<%= noOfProposal %>" type="hidden"></input>

                            <%
                                 }
                            %>
                            <input name="proposalCount" id="proposalCount" value="" type="hidden"/> 
                            <input name="proposalId" id="proposalId" value="" type="hidden"/> 
                                    
                            <div class="full bottom_space">
                                <div class="two-column sm-two-column bottom_space2">
                                    <span class="kp-dropcap lable_font"><label for="regluations">Select Regluations</label> <span class="mandatory">*</span></span>
                                    <span class="colan">:</span>
                                    <span class="lable_text styled-select2">
                                        <select name="regluations" class="select_control" id="regluations"><option value="">--Select Regluations--</option>
                                            <option value="SEBI (Issue and Listing of Non-convertible Securities) Regulations">SEBI (Issue and Listing of Non-convertible Securities) Regulations</option>
                                            <option value="SEBI (Underwriters) Regulations">SEBI (Underwriters) Regulations</option>
                                            <option value="SEBI (Portfolio Managers) Regulations">SEBI (Portfolio Managers) Regulations</option>
                                            <option value="SEBI (Buy-back of Securities) Regulations">SEBI (Buy-back of Securities) Regulations</option>
                                        </select>
                                    </span>
                                </div>
                            </div>
                                   
                        <!--for Proposal radio button-->
                        
                        <div class="full bottom_space">
                                <div class="col-12 sm-two-column bottom_space2" id = "proposal_list_id">
                                    
                                </div>                                
                            </div>
                        
<!--                            <div class="full bottom_space" id="proposal1" style="display: none;">
                                <div class="col-12 sm-two-column bottom_space2" id = "proposal_list_id">
                                    <span class="kp-dropcap lable_font1">
                                        <label for="Proposal 1">Proposal 1</label> <span class="mandatory">*</span>
                                    </span>
                                    <span class="colan">:</span>
                                    <span class="kp-dropcap lable_font2">
                                        <input type="radio" id="agree1" name="proposal1" value="agree1">
                                        <label for="Agree">Agree</label>
                                    </span>
                                    <span class="kp-dropcap lable_font2">
                                        <input type="radio" id="par_agree1" name="proposal1" value="par_agree1">
                                        <label for="partially agree">partially agree</label>
                                    </span>
                                    <span class="kp-dropcap lable_font2">
                                        <input type="radio" id="disagree1" name="proposal1" value="disagree1">
                                        <label for="disagree">disagree</label>
                                    </span>
                                </div>                                
                            </div>-->
                                    
                            <div class="full bottom_space">
                                <div class="two-column sm-two-column bottom_space2">
                                    <span class="kp-dropcap lable_font"><label for="Comments">Suggested changes / comments</label></span>
                                    <span class="colan">:</span>
                                    <div class="lable_text styled-select2">
                                        <textarea name="message" id="message" cols="115" rows="10" style="border:#b9b9b9 1px solid;" onkeydown="limitText(this.form.message,this.form.countdown,1000);" onkeyup="limitText(this.form.message,this.form.countdown,1000);"></textarea>
                                        <font size="1">(Maximum characters: 1000)<br>
                                            <span>You have <input readonly type="text" name="countdown" size="3" value="1000" style="display:inline-block"> characters left.</span></font>
                                    </div>
                                </div>
                            </div>
                                    
                           
                            <div class="full bottom_space rationale_space">
                                <div class="two-column sm-two-column bottom_space2">
                                    <span class="kp-dropcap lable_font"><label for="Rationale">Rationale</label></span>
                                    <span class="colan">:</span>
                                    <div class="lable_text styled-select2">
                                        <textarea name="rationale" id="rationale" cols="115" rows="10" style="border:#b9b9b9 1px solid;" onkeydown="limitText2(this.form.rationale,this.form.countdown2,1000);" onkeyup="limitText2(this.form.rati1onale,this.form.countdown2,1000);"></textarea>
                                        <font size="1">(Maximum characters: 1000)<br>
                                            <span>You have <input readonly type="text" name="countdown2" size="3" value="1000" style="display:inline-block"> characters left.</span></font>
                                    </div>
                                </div>
                            </div>
                                    
                            <div class="full bottom_space submit_reset main_submit" style="margin-top: 10em;">
                                <span id="suDiv">
                                    <a href="javascript:submitpubliccomments();" type="submit" class="submit submit_reset">Submit</a>
                                    <a href="javascript:resetpubliccomments();" class="reset submit_reset">Reset</a>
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
%>
</html>