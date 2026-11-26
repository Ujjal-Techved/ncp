<%@page contentType="text/html"%>
<%@page language="java" %>
<%@page import="java.util.ArrayList"%>
<%@page import="com.web.sebiweb.publiccomment.ProposalInfo" %>
<%@page import="com.web.sebiweb.publiccomment.SubProposalInfo" %>
<%@page import="com.web.sebiweb.publiccomment.ProposalRule" %>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="com.web.sebiweb.publiccomment.*" %>
<jsp:useBean id="pcDao" class="com.web.sebiweb.publiccomment.PublicCommentDao" scope="page"/>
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
        String websitePath = pcDao.getMainPath("website_path");
    
        PublicRegulation prinfo = null;
        ProposalInfo info = null;
        SubProposalInfo spInfo = null;
        ProposalRule pRule = null;
        ArrayList regulationList = new ArrayList();
        ArrayList list = new ArrayList();
        ArrayList subProposalList = new ArrayList();
        ArrayList proposalRuleList = new ArrayList();  
        int regulationId;
        String regulationName;
        int consPaperId;
        String consPaperName;
        int noOfProposal;
        int proposalNo;
        int noOfSubProposal;
        String uniqueId;
        int ruleAgree;
        int ruleParAgree;
        int ruleDisagree;
        int ruleRationale;
        int ruleComment;
        if(request.getAttribute("PROPOSAL_LIST") != null)
        regulationList = (ArrayList)request.getAttribute("REGULATION_LIST");
        list = (ArrayList)request.getAttribute("PROPOSAL_LIST");
        subProposalList = (ArrayList)request.getAttribute("SUB_PROPOSAL_LIST");
        proposalRuleList = (ArrayList)request.getAttribute("PROPOSAL_RULE_LIST");
        int total = list.size();
        int total2 = subProposalList.size();
        int total3 = proposalRuleList.size();
        int total4 = regulationList.size();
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
            .two-column {
                width: 480px !important;
                float: left;
                margin-right: 15px;
            }
        </style>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
    <body id="mainContainer">
        <html:form action="/publiccomment/PublicCommentAction.do" onsubmit="return false;" styleClass="form-horizontal">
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
                                <span class="comments-form-note"><span class="mandatory">Note: </span> The form shall be enabled as and when the consultation papers are released for Public Comments. 
                                    Users may note that the form will only be submitted if all the proposals and sub-proposals (if any) present in the consultation paper are appropriately commented. 
                                    Users choosing not to comment on any proposal shall select <u>no comment</u> under <u>Do you want to comment on the proposal</u>.</span>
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
                                        <span class="kp-dropcap lable_font"><label for="regluations">Select Regulations</label> <span class="mandatory">*</span></span>
                                        <span class="colan">:</span>
                                        <span class="lable_text styled-select2">
                                            <select name="regluations" class="select_control" id="regluations">
                                                <option value="">--Select Regulations--</option>
                                                <%
                                                     for(int i=0; i<total4; i++){
                                                        prinfo = (PublicRegulation)regulationList.get(i);                                                         
                                                        regulationId = prinfo.getId();
                                                        regulationName =  prinfo.getRegulationName();
                                                %>

                                                <option value="<%= regulationName %>"><%= regulationName %></option>

                                                <%
                                                     }
                                                %>
                                            </select>
                                        </span>
                                    </div>
                                </div>



                                <div class="full bottom_space">

                                    <div class="two-column sm-two-column bottom_space2">
                                        <span class="kp-dropcap lable_font"><label for="holder">Consultation Paper</label> <span class="mandatory">*</span></span>
                                        <span class="colan">:</span>
                                        <span class="lable_text styled-select2">
                                            <select name="holder" class="select_control" id="holder" onchange="javascript: showPropRdBtn();">
                                                <option value="">--Select Public Comments On--</option>
                                                <%
                                                     for(int i=0; i<total; i++){
                                                        info = (ProposalInfo)list.get(i);                                                         
                                                        consPaperId = info.getId();
                                                        consPaperName =  info.getConsPaperName();
                                                %>

                                                <option value="<%= consPaperId %>"><%= consPaperName %></option>

                                                <%
                                                     }
                                                %>
                                               
                                            </select>
                                        </span>
                                    </div>

                                </div>

                                <div class="full bottom_space">

                                    <div id="proposalListDivId" class="two-column sm-two-column bottom_space2" style="display:none;">
                                        <span class="kp-dropcap lable_font"><label for="proposalSelectListId">Public Comments On</label> <span class="mandatory">*</span></span>
                                        <span class="colan">:</span>
                                        <span class="lable_text styled-select2">
                                            <select name="proposalSelectList" class="select_control" id="proposalSelectListId" onchange="javascript: showPropAgreeRdBtn();">
                                                <option value=""> Select Proposal to Comment On </option>                                                
                                            </select>
                                        </span>
                                    </div>

                                    <div class="two-column sm-two-column bottom_space2" id = "propAgreeDivId" style="display:none;">
                                        <span class="kp-dropcap lable_font"><label for="holder">Do you want to comment on the proposal </label> <span class="mandatory">*</span></span>
                                        <span class="colan">:</span>
                                        <span class="lable_text styled-select2">                                                
                                            <%
                                                 for(int i=0; i<total; i++){
                                                    info = (ProposalInfo)list.get(i);                                                         
                                                    consPaperId = info.getId();                                                        
                                                    noOfProposal = info.getNoOfProposals();
                                                    for(int j=1; j<=noOfProposal; j++){
                                            %>

                                            <select name="sel_<%= consPaperId %>_<%= j %>" class="select_control propAgreeList" id="sel_<%= consPaperId %>_<%= j %>" onchange="javascript: showSubPropListSection('sel_<%= consPaperId %>_<%= j %>');" style="display:none;">
                                                <!--<option value="" selected disabled ></option>-->
                                                <option value="0">No Comment</option>
                                                <option value="1">Yes</option>
                                                <option value="2">No</option>                                                            
                                            </select>

                                            <%
                                                    }
                                                 }
                                            %>                                                
                                        </span>
                                    </div>

                                </div>
                                        
                                <div class="full bottom_space">

                                    <div id="proposalCheckBoxDivId" class="six-column sm-six-column bottom_space2" style="display:none;">
                                        
                                    </div>

                                    <!--<div class="two-column sm-two-column bottom_space2" id = "propAgreeDivId" style="display:none;">
                                        
                                    </div>-->

                                </div>

                                <div class="full bottom_space">

                                    <div id="subProposalListDivId" class="two-column sm-two-column bottom_space2" style="display:none;">
                                        <span class="kp-dropcap lable_font"><label for="subProposalSelectListId">Sub Proposals</label> <span class="mandatory">*</span></span>
                                        <span class="colan">:</span>
                                        <span class="lable_text styled-select2">

                                        </span>
                                    </div>

                                    <div class="two-column sm-two-column bottom_space2" id = "subPropAgreeDivId" style="display:none;">
                                        <span class="kp-dropcap lable_font"><label for="">Sub proposal agree level</label> <span class="mandatory">*</span></span>
                                        <span class="colan">:</span>
                                        <span class="lable_text styled-select2">                                                
                                            <%
                                                for(int i=0; i<total3; i++){
                                                    pRule = (ProposalRule)proposalRuleList.get(i);                                                         
                                                    uniqueId = pRule.getUniqueId();
                                                    ruleAgree = pRule.getRuleAgree();
                                                    ruleParAgree = pRule.getRuleParAgree();
                                                    ruleDisagree = pRule.getRuleDisagree();                                                                              
                                            %>
                                            <select name="sp_sel_<%= uniqueId %>" class="select_control subPropAgreeList" id="sp_sel_<%= uniqueId %>" onchange="javascript: showCommRatSection('<%= uniqueId %>');" style="display:none;">
                                                <option value="" selected disabled >Do you agree ?</option>
                                                <% if(ruleAgree == 1){ %> <option value="agree" >Agree</option> <% } %>
                                                <% if(ruleParAgree == 1){ %> <option value="par_agree" >Partially Agree</option> <% } %>
                                                <% if(ruleDisagree == 1){ %> <option value="disagree" >Disagree</option> <% } %>
                                            </select>                                                            
                                            <%
                                                }
                                            %>
                                        </span>
                                    </div>

                                </div>

                                <div id = "commentRationaleDivId">
                                    <%
                                        for(int i=0; i<total3; i++){
                                            pRule = (ProposalRule)proposalRuleList.get(i);                                                         
                                            uniqueId = pRule.getUniqueId();                                        
                                            ruleRationale = pRule.getRuleRationale();
                                            ruleComment = pRule.getRuleComment();                        
                                    %>
                                    <div id="comR_<%= uniqueId %>" class="commentRationaleClass" style="display:none;">    
                                        <% if(ruleComment == 1){ %>
                                        <div class="full bottom_space">
                                            <div class="two-column sm-two-column bottom_space2">
                                                <span class="kp-dropcap lable_font"><label for="Comments">Suggested changes / comments</label><span class="mandatory">*</span></span>
                                                <span class="colan">:</span>
                                                <div class="lable_text styled-select2">
                                                    <textarea name="com_<%= uniqueId %>" id="com_<%= uniqueId %>" cols="115" rows="10" style="border:#b9b9b9 1px solid;" onkeydown="limitText(this.form.com_<%= uniqueId %>, this.form.countdown, 1000);" onkeyup="limitText(this.form.com_<%= uniqueId %>, this.form.countdown, 1000);"></textarea>
                                                    <font size="1">(Maximum characters: 1000)<br>
                                                    <span>You have <input readonly type="text" name="countdown" size="3" value="1000" style="display:inline-block"> characters left.</span></font>
                                                </div>
                                            </div>
                                        </div>
                                        <% } %>

                                        <% if(ruleRationale == 1){ %>
                                        <div class="full bottom_space rationale_space" style="margin-bottom: 13em;">
                                            <div class="two-column sm-two-column bottom_space2">
                                                <span class="kp-dropcap lable_font"><label for="Rationale">Rationale</label><span class="mandatory">*</span></span>
                                                <span class="colan">:</span>
                                                <div class="lable_text styled-select2">
                                                    <textarea name="rat_<%= uniqueId %>" id="rat_<%= uniqueId %>" cols="115" rows="10" style="border:#b9b9b9 1px solid;" onkeydown="limitText2(this.form.rat_<%= uniqueId %>, this.form.countdown2, 1000);" onkeyup="limitText2(this.form.rat_<%= uniqueId %>, this.form.countdown2, 1000);"></textarea>
                                                    <font size="1">(Maximum characters: 1000)<br>
                                                    <span>You have <input readonly type="text" name="countdown2" size="3" value="1000" style="display:inline-block"> characters left.</span></font>
                                                </div>
                                            </div>
                                        </div>
                                        <% } %>

                                    </div>
                                    <%
                                        }
                                    %>
                                </div>
                                
                                <div class="full bottom_space" >
                                    <div class="">
                                        <span class="kp-dropcap lable_font"><label for="Rationale">Please fill the captcha code without spaces</label></span>
                                        <span class="colan">:</span>
                                        <div class="lable_text styled-select2">
                                            <input id="txtCaptcha_result" onmousedown="return false" readonly class="captcha_text contact-captcha" maxlength="20" onfocus="javascript: disableCopy('txtCaptcha_result');" style="width: 110px;float: left;" type="text" />
                                            <input id="btnrefreshreg" class="refreshcaptcha" onclick="javascript: DrawCaptchaResult();" type="button" /><br>
                                        </div>
                                    </div>
                                </div>
                                <div class="full bottom_space">
                                    <div class="lable_text" style="float: right;margin-right: 3.6em;">
                                        <input class="captcha_input" style="width: 110px;float: left;" name="cap_result" id="txtInputresult" maxlength="20" onfocus="javascript: disablePaste('txtInputresult');" onmousedown="DisableRightClick(event)" autocomplete="off" type="text" />
                                    </div>
                                </div>
                                <div class="full bottom_space submit_reset main_submit">
                                    <span id="suDiv">
                                        <a href="javascript:submitpubliccomments();" class="submit submit_reset">Submit</a>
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
                                                    window.onload = function () {
                                                        if (oldonload) {
                                                            oldonload();
                                                        }
                                                    }
                                                }
                                            }
                                            addLoadEvent(chcklogin());
                                            addLoadEvent(DrawCaptchaResult());
                                            addLoadEvent(readmore());
                                            addLoadEvent(getmarquee());
                                            addLoadEvent(function () {
                                            })
            </script>
            <script type="text/javascript">
                $("form").attr('autocomplete', 'off');
            </script>
        </html:form>

        <!-- hidden section start -->

        <div id="hiddenPublicCommentContentDiv"> 

            <div id="miscellaneousDivId">
                <input name="proposalCount" id="proposalCount" value="" type="hidden"/> 
                <input name="proposalId" id="proposalId" value="" type="hidden"/>                 
            </div>

            <div id="hiddenProposalInfoDivId">
                <%
                    for(int i=0; i<total; i++){
                        info = (ProposalInfo)list.get(i);                                                         
                        consPaperId = info.getId();
                        noOfProposal =  info.getNoOfProposals();
                %>
                <input id="<%= consPaperId %>" value="<%= noOfProposal %>" type="hidden"/>
                <%
                    }
                %>
            </div>

            <div id="hiddenSubProposalInfoDivId">
                <%
                   for(int i=0; i<total2; i++){
                       spInfo = (SubProposalInfo)subProposalList.get(i);                                                         
                       consPaperId = spInfo.getConsPaperId();
                       proposalNo =  spInfo.getProposalNo();
                       noOfSubProposal =  spInfo.getNoOfSubProposal();
                %>
                <input id="<%= consPaperId + "_" + proposalNo %>" value="<%= noOfSubProposal %>" type="hidden"/>
                <%
                    }
                %>
            </div>

            <div id="hiddenProposalRuleDivId">
                <%
                   for(int i=0; i<total3; i++){
                       pRule = (ProposalRule)proposalRuleList.get(i);                                                         
                       uniqueId = pRule.getUniqueId();
                       ruleAgree = pRule.getRuleAgree();
                       ruleParAgree = pRule.getRuleParAgree();
                       ruleDisagree = pRule.getRuleDisagree();
                       ruleRationale = pRule.getRuleRationale();
                       ruleComment = pRule.getRuleComment();                        
                %>
                <input id="<%= uniqueId %>" value="<%= ruleAgree + "_" + ruleParAgree + "_" + ruleDisagree + "_" + ruleRationale + "_" + ruleComment %>" type="hidden"/>
                <%
                    }
                %>
            </div>

        </div>

        <!-- hidden section end -->

    </body>
    <%
    }
    catch(Exception e)
    {
        e.printStackTrace();
    }
    %>
</html>