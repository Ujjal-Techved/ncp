<%@page contentType="text/html"%>
<%@page language="java" %>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.HashMap"%>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="com.web.sebiweb.publiccomment.*" %>
<%@page import="com.web.sebiweb.publiccommentv2.*" %>
<jsp:useBean id="pcDao" class="com.web.sebiweb.publiccommentv2.PublicCommentDao" scope="page"/>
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
    
        CountryDO countryObj = null;
        OrganizationTypeDO orgTypeDO = null;
        ConsultationPaperDO consPaperDO = null;
        ProposalDO proposalDO = null;
        ArrayList countryList = null;
        ArrayList orgTypeList = null;
        ArrayList consPaperList = null;
        ArrayList<ProposalDO> proposalList = null;
        Map<Integer, List<ProposalDO>> cpProposalMap = null;
        int countryId;
        String countryName;
        int id;
        String type;
        int regulationId;
        String regulationName;        
        String name;
        String description;
        countryList = (ArrayList)request.getAttribute("COUNTRY_LIST");
        orgTypeList = (ArrayList)request.getAttribute("ORG_TYPE_LIST");
        consPaperList = (ArrayList)request.getAttribute("CONS_PAPER_LIST");
        cpProposalMap = (HashMap)request.getAttribute("CP_PROPOSAL_MAP");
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
        <link rel="stylesheet" href="../fonts/fonts.css" type="text/css" media="all">
        <link rel="stylesheet" href="<%=websitePath%>css/reset.css" type="text/css" media="all">
        <link rel="stylesheet" href="../fonts/style.css" type="text/css" media="all">
        <link rel="stylesheet" href="../css/publiccommentv2.css" type="text/css" media="all">
        <link rel="stylesheet" href="../css/modal.css" type="text/css" media="all">
        <link rel="stylesheet" href="../css/webslidemenu.css" type="text/css" media="all" />
        <link rel="stylesheet" href="../css/prettyPhoto.css" type="text/css" media="screen" />
        <link rel="stylesheet" href="../css/flexslider.css" type="text/css" media="screen" />
        <link rel="stylesheet" href="../css/responsive.css" type="text/css" media="all">
        <script src="<%=websitePath%>js/common.js" type="text/javascript"></script>
        <script src="<%=websitePath%>js/commonsite.js" type="text/javascript"></script>
        <script src="../js/jquery-3.6.0.min.js" type="text/javascript"></script>
        <script src="../js/html2canvas.min.js" type="text/javascript"></script>
        <script src="../js/purify.min.js" type="text/javascript"></script>
        <script src="../js/jspdf.min.js" type="text/javascript"></script>
        <script src="../js/publiccommentv2.js" type="text/javascript"></script>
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
            .pop-outer{
                background-color: rgba(0,0,0,0.5);
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
            }
            .pop-inner{
                background-color: #fff;
                width: 90%;
                max-width: 800px;
                max-height: 85vh;
                overflow-y: auto;
                padding: 20px;
                margin: 5% auto;
                box-sizing: border-box;
            }
        </style>
        <script>
            $(document).ready(function(){
               $("#instructions").click(function(){
                   $('.pop-outer').fadeIn('slow');
               }) ;
               $('.close').click(function(){
                   $('.pop-outer').fadeOut('slow');
               })
            });
        </script>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
    <body id="mainContainer">
        <html:form action="/publiccommentv2/PublicCommentAction.do" onsubmit="return false;" styleClass="form-horizontal">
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
                                <span class="comments-form-note"><span class="mandatory">*</span> <a href="#" id="instructions" style="font-size: 16px; font-weight: 600;"> Instructions </a> </span>
                                <div style="display: none;" class="pop-outer">
                                    <div class="pop-inner">
                                        <button class="close">X</button>
                                        <h2 style="margin-bottom: 5px; "><u>GENERAL INSTRUCTIONS:</u></h2>
                                        <ul style="list-style: square; margin-left: 12px; font-size: 13px;text-align: justify;">
                                            <li>Please read and understand the proposal in the consultation paper you are commenting on. Please be concise but support your rationale in the comments;</li>
                                            <li>Clearly identify the issues on which you are commenting. If you are commenting on a particular word phrase or sentence, provide the page number, column and paragraph citation from the consultation paper.</li>
                                            <li>The comment process is not a vote. The Board is attempting to formulate the best policy, so when crafting a comment, it is important that you adequately explain the reasoning behind your position.</li>
                                            <li>If you choose to disagree with any of the proposal, kindly provide your comments and rationale for your disagreement. Please note that the disagreement without any comments/ rationale may not be considered.</li>
                                        </ul>
                                        <h2 style="margin-bottom: 5px; "><u>PROCEDURAL INSTRUCTIONS:</u></h2>
                                        <ul style="list-style: square; margin-left: 12px; font-size: 13px;text-align: justify;">
                                            <li>There will be a dropdown of multiple proposals in the form after selection of the relevant consultation paper. Select the proposals one-by-one beginning with the first proposal and moving on to 2nd, 3rd and so on. For each of the proposal, please record your level of agreement and provide your comments, if any, followed by clicking on the "Submit" button.</li>
                                            <li>If you want to skip any particular proposal(s) in between, you may do so by selecting the "Skip this proposal" option and clicking on the "Submit" button. With each click on “Submit” button, the system saves your response and prompt you to respond to the next proposal.</li>
                                            <li>The updated list of saved responses/ proposal numbers may be seen on the top of the screen which gets updated with every click on the "Submit" button.</li>
                                            <li><u>Please note that the comments shall be submitted to SEBI only after saving your response on all of the proposals. Post submission of comments, a message as "Thank you for submitting your comments" shall appear on the screen indicating the successful submission.</u></li>
                                            <li>Please do not click the "back" button or do not "refresh" your screen during the process as it may lead to loss of saved comments;</li>
                                            <li style="font-weight:600;"><u>Please note that the e-form shall not accept any type of special characters such as ( ) { } [ ] ~ ! @ # $ % ^ & * etc. in comments/ rationale section. It shall also not allow to paste the comments/ rationale copied from any other source.</u></li>
                                            <li style="font-weight:600;">Please download the pdf file, link of which is given at the bottom of the form, just before finally submitting the comments to last and final proposal. This pdf file will help as back-up in case technical issue is faced while final submission of comments.</li>
                                        </ul>
                                    </div>
                                </div>
<!--                                <span class="comments-form-note"><span class="mandatory"><a href="#"> Instructions </a> </span>-->
                                <div id="errorid" style="font-weight: bold; color: #ed0000; margin-bottom: 5px; float: left;width: 100%;"></div>
                                <div class="full bottom_space">
                                    <div class="two-column sm-two-column bottom_space2">
                                        <span class="kp-dropcap lable_font"><label for="name">Name</label> <span class="mandatory">*</span></span>
                                        <span class="colan">:</span>
                                        <span class="lable_text"><input type="text" name="name" id="name" value="" class="form_control" maxlength="150"></span>
                                        <script type="text/javascript">
                                            document.getElementById('name').setAttribute('autocomplete', 'off');
                                        </script>
                                    </div>
                                    <div class="two-column sm-two-column bottom_space2">
                                        <span class="kp-dropcap lable_font"><label for="emailId">Email</label> <span class="mandatory">*</span></span>
                                        <span class="colan">:</span>
                                        <span class="lable_text"><input type="email" name="emailId" id="emailId" value="" class="form_control" maxlength="150"></span>
                                        <script type="text/javascript">
                                            document.getElementById('emailId').setAttribute('autocomplete', 'off');
                                        </script>
                                    </div>
                                </div>
                                        
                                <div class="full bottom_space">
                                    <div class="two-column sm-two-column bottom_space2">
                                        <span class="kp-dropcap lable_font"><label for="mobileNo">Mobile Number</label> <span class="mandatory">*</span></span>
                                        <span class="colan">:</span>
                                        <span class="lable_text"><input type="text" name="mobileNo" id="mobileNo" maxlength="10" value="" onmousedown="DisableRightClick(event)" onkeydown="DisableRightClick(event)" onkeypress="return allowPositiveNumber(event);" onfocus="disablePaste('mobileNo')" class="form_control"></span>
                                        <script type="text/javascript">
                                            document.getElementById('mobileNo').setAttribute('autocomplete', 'off');
                                        </script>
                                    </div>
                                </div>
                                
                                <!-- country, state & city -->
                                        
                                <div class="full bottom_space">
                                    <div class="two-column sm-two-column bottom_space2">
                                        <span class="kp-dropcap lable_font"><label for="country">Country</label> <span class="mandatory">*</span></span>
                                        <span class="colan">:</span>
                                        <span class="lable_text styled-select2">
                                            <select name="country" class="select_control" id="country">
                                                <option value="" disabled selected>--Select Country--</option>
                                                <%                                                     
                                                     for(int i=0; i<countryList.size(); i++){
                                                        countryObj = (CountryDO)countryList.get(i);                                                         
                                                        countryId = countryObj.getId();
                                                        countryName =  countryObj.getName();
                                                %>

                                                <option value="<%= countryId %>"><%= countryName %></option>

                                                <%
                                                     }
                                                %>                                                
                                            </select>
                                        </span>
                                    </div>
                                    <div class="two-column sm-two-column bottom_space2">
                                        <span class="kp-dropcap lable_font"><label for="state">State</label> <span class="mandatory">*</span></span>
                                        <span class="colan">:</span>
                                        <span class="lable_text styled-select2">
                                            <select name="state" class="select_control" id="state">
                                                <option value="" disabled selected>--Select State--</option>                                                
                                            </select>
                                        </span>
                                    </div>
                                </div>
                                
                                <div class="full bottom_space">
                                    <div class="two-column sm-two-column bottom_space2">
                                        <span class="kp-dropcap lable_font"><label for="city">City</label> <span class="mandatory">*</span></span>
                                        <span class="colan">:</span>
                                        <span class="lable_text styled-select2">
                                            <select name="city" class="select_control" id="city">
                                                <option value="" disabled selected>--Select City--</option>                                                
                                            </select>
                                        </span>
                                    </div>
                                </div>
                                
                                <!-- org type and org name -->
                                
                                <div class="full bottom_space">
                                    <div class="two-column sm-two-column bottom_space2">
                                        <span class="kp-dropcap lable_font"><label for="orgType">Organization Type</label> <span class="mandatory">*</span></span>
                                        <span class="colan">:</span>
                                        <span class="lable_text styled-select2">
                                            <select name="orgType" class="select_control" id="orgType">
                                                <option value="">--Select Organization Type--</option>
                                                <%                                                     
                                                     for(int i=0; i<orgTypeList.size(); i++){
                                                        orgTypeDO = (OrganizationTypeDO)orgTypeList.get(i);
                                                        id = orgTypeDO.getId();
                                                        type =  orgTypeDO.getType();
                                                %>

                                                <option value="<%= id %>"><%= type %></option>

                                                <%
                                                     }
                                                %>                                                  
                                            </select>
                                        </span>
                                    </div>
                                    <div class="two-column sm-two-column bottom_space2" id="orgTypeTextId" style=" display: none; ">
                                        <span class="kp-dropcap lable_font"><label for="orgTypeText">Specify Organization Type</label> <span class="mandatory">*</span></span>
                                        <span class="colan">:</span>
                                        <span class="lable_text"><input class="form_control" type="text" name="orgTypeText" id="orgTypeText" maxlength="150" value=""></span>
                                        <script type="text/javascript">
                                            document.getElementById('orgTypeText').setAttribute('autocomplete', 'off');
                                        </script>
                                    </div>
                                </div>
                                
                                <div class="full bottom_space">
                                    <div class="two-column sm-two-column bottom_space2">
                                        <span class="kp-dropcap lable_font"><label for="orgName">Organization Name</label> <span class="mandatory">*</span></span>
                                        <span class="colan">:</span>
                                        <span class="lable_text"><input class="form_control" type="text" name="orgName" id="orgName" maxlength="150" value=""></span>
                                        <script type="text/javascript">
                                            document.getElementById('orgName').setAttribute('autocomplete', 'off');
                                        </script>
                                    </div>
                                </div>

                                <!-- Choose Consultation Paper -->
                                
                                <div class="full bottom_space">
                                    <div class="two-column sm-two-column bottom_space2">
                                        <span class="kp-dropcap lable_font"><label for="consPaper">Consultation Paper</label> <span class="mandatory">*</span></span>
                                        <span class="colan">:</span>
                                        <span class="lable_text styled-select2">
                                            <select name="consPaper" class="select_control" id="consPaper">
                                                <option value="">--Select Consultation Paper--</option>
                                                <%                                                     
                                                     for(int i=0; i<consPaperList.size(); i++){
                                                        consPaperDO = (ConsultationPaperDO)consPaperList.get(i);
                                                        id = consPaperDO.getId();
                                                        name =  consPaperDO.getName();
                                                %>

                                                <option value="<%= id %>"><%= name %></option>

                                                <%
                                                     }
                                                %>                                                  
                                            </select>
                                        </span>
                                    </div>
                                    
                                    <div class="two-column sm-two-column bottom_space2">                                            
                                            <%                                                     
                                                 for(int i=0; i<consPaperList.size(); i++){
                                                    consPaperDO = (ConsultationPaperDO)consPaperList.get(i);
                                                    id = consPaperDO.getId();
                                                    description = consPaperDO.getDescription();
                                            %>

                                            <div class="cpDescription " id="cpDesc<%= id %>"  style="display: none;font-weight: 600;"><%= description %></div>

                                            <%
                                                 }
                                            %>     
                                    </div>
                                </div>
                                
                                <!-- Choose Regulation -->    
                                    
                                <div class="full bottom_space">
                                    <div class="two-column sm-two-column bottom_space2">
                                        <span class="kp-dropcap lable_font"><label for="regulation">Regulation</label> <span class="mandatory">*</span></span>
                                        <span class="colan">:</span>
                                        <span class="lable_text styled-select2">
                                            <select name="regulation" class="select_control" id="regulation">
                                                <option value="" disabled selected>--Select Regulation--</option>                                                
                                            </select>
                                        </span>
                                    </div>
                                </div>
                                
                                <!-- Choose Proposal -->
                                <%--
                                <section class="proposalNote" style="margin-bottom: 10px; display: none;">
                                    <span style="color: red; font-weight: 600;">Note:</span>
                                    <i>
                                        Below is a list of proposals with respect to the selected consultation paper. You are kindly requested to select each proposal one-by-one from the dropdown and record your view against that proposal by filling relevant input fields that appear (Please, do not click on submit now). Kindly submit the form only after recording your view against all the proposals with respect to the chosen consultation paper. You may choose to not comment on any proposal by selecting <strong>'No'</strong> in the dropdown.
                                    </i>
                                </section>
                                --%>
                                
                                <div class="full bottom_space">
                                    <div class="two-column sm-two-column bottom_space2" id="proposalDiv" style="display: none;">
                                        <span class="kp-dropcap lable_font"><label>Proposals</label> <span class="mandatory">*</span></span>
                                        <span class="colan">:</span>
                                        <span class="lable_text styled-select2">
                                            <%                                                     
                                                for(Map.Entry<Integer,List<ProposalDO>> entry : cpProposalMap.entrySet()){
                                                   id = entry.getKey();
                                                   proposalList = (ArrayList<ProposalDO>)entry.getValue();                                                   
                                            %>
                                                <div id="cp<%= id %>PropList" class="cpProposalLists" style="display: none;">
                                                    <select name="cp_<%= id %>_Proposals" class="select_control proposalelement" id="cp_<%= id %>_Proposals">
                                                        <option value="" selected disabled>--Select Proposal--</option>
                                                    <%
                                                        for(ProposalDO prop : proposalList){
                                                    %>
                                                            <option value="<%= prop.getId() %>"><%= prop.getName() %></option>
                                                    <%
                                                        }
                                                    %>
                                                    </select>
                                                </div>
                                            <%
                                                }
                                            %>                                                  
                                        </span>
                                    </div>
                                    
                                    <div class="two-column sm-two-column bottom_space2">                                            
                                            <%                                                     
                                                for(Map.Entry<Integer,List<ProposalDO>> entry : cpProposalMap.entrySet()){
                                                   id = entry.getKey();
                                                   proposalList = (ArrayList<ProposalDO>)entry.getValue();                                                   
                                                   for(ProposalDO prop : proposalList){
                                            %>
                                                        <div class="proposalDescription" id="cp_<%= id %>_<%= prop.getId()%>_desc"  style="display: none;font-weight: 600;"><%= prop.getDescription() %></div>
                                            <%
                                                   }
                                                }
                                            %>     
                                    </div>
                                </div>
                                    
                                <div class="full bottom_space">
                                    <div class="two-column sm-two-column bottom_space2" id="skipOuterDiv" style="display: none;">
                                        <%                                                     
                                            for(Map.Entry<Integer,List<ProposalDO>> entry : cpProposalMap.entrySet()){
                                               id = entry.getKey();
                                               proposalList = (ArrayList<ProposalDO>)entry.getValue();                                                   
                                               for(ProposalDO prop : proposalList){
                                        %>
                                                <div class="skip_fields" id="skip_<%= id %>_<%= prop.getId() %>_div" style="display: none; margin-left: 175px;">
                                                    <input type="checkbox" name="skip_<%= id %>_<%= prop.getId() %>" class="skip_element" id="skip_<%= id %>_<%= prop.getId() %>"><label for="skip_<%= id %>_<%= prop.getId() %>" style="color: rgba(0,0,0,0.7);"> Skip this proposal </label><br>
                                                </div>    
                                        <%
                                               }
                                            }
                                        %>
                                    </div>
                                </div>
                                    
                                <div class="full bottom_space">
                                    
                                    <div class="two-column sm-two-column bottom_space2" id="lsOuterDiv" style="display: none; margin-bottom: 100px;">
                                        <span class="kp-dropcap lable_font"><label for="holder">Level of Agreement</label> <span class="mandatory">*</span></span>
                                        <span class="colan">:</span>
                                        <span class="lable_text styled-select2">
                                            <%                                                     
                                                for(Map.Entry<Integer,List<ProposalDO>> entry : cpProposalMap.entrySet()){
                                                   id = entry.getKey();
                                                   proposalList = (ArrayList<ProposalDO>)entry.getValue();                                                   
                                                   for(ProposalDO prop : proposalList){
                                            %>
                                                    <div class="likertscales" id="ls_<%= id +"_"+ prop.getId() %>_div" style="display: none;">
                                                        <input type="radio" name="ls_<%= id %>_<%= prop.getId() %>" value="1" id="ls_<%= id %>_<%= prop.getId() %>_1"><label for="ls_<%= id %>_<%= prop.getId() %>_1" style="color: rgba(0,240,0,0.8);"> Strongly Agree </label><br>
                                                        <input type="radio" name="ls_<%= id %>_<%= prop.getId() %>" value="2" id="ls_<%= id %>_<%= prop.getId() %>_2"><label for="ls_<%= id %>_<%= prop.getId() %>_2" style="color: rgba(0,255,0,0.7);"> Agree </label><br>
                                                        <input type="radio" name="ls_<%= id %>_<%= prop.getId() %>" value="3" id="ls_<%= id %>_<%= prop.getId() %>_3"><label for="ls_<%= id %>_<%= prop.getId() %>_3" style="color: rgba(230,200,0,0.5);"> Partially Agree </label><br>
                                                        <input type="radio" name="ls_<%= id %>_<%= prop.getId() %>" value="4" id="ls_<%= id %>_<%= prop.getId() %>_4"><label for="ls_<%= id %>_<%= prop.getId() %>_4" style="color: rgba(200,0,0,0.6);"> Disagree </label><br>
                                                        <input type="radio" name="ls_<%= id %>_<%= prop.getId() %>" value="5" id="ls_<%= id %>_<%= prop.getId() %>_5"><label for="ls_<%= id %>_<%= prop.getId() %>_5" style="color: rgba(249,0,0,0.8);"> Strongly Disagree </label><br>
                                                    </div>
                                            <%
                                                   }
                                                }
                                            %>
                                        </span>
                                    </div>
                                    <div class="two-column sm-two-column bottom_space2" id="askCommentDiv" style="display: none;">
                                        <span class="kp-dropcap lable_font"><label for="holder">Do you want to comment on the proposal </label> <span class="mandatory">*</span></span>
                                        <span class="colan">:</span>
                                        <span class="lable_text styled-select2">                                                
                                            <%                                                     
                                                for(Map.Entry<Integer,List<ProposalDO>> entry : cpProposalMap.entrySet()){
                                                   id = entry.getKey();
                                                   proposalList = (ArrayList<ProposalDO>)entry.getValue();                                                   
                                                   for(ProposalDO prop : proposalList){
                                            %>
                                                        <select name="sel_<%= id %>_<%= prop.getId() %>" class="select_control askCommentList" id="sel_<%= id %>_<%= prop.getId() %>" style="display:none;">                                                            
                                                            <option value="0" selected disabled>Choose Option</option>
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
                                    
                                <div id = "commentRationaleDivId">
                                    <%
                                        for(Map.Entry<Integer,List<ProposalDO>> entry : cpProposalMap.entrySet()){
                                            id = entry.getKey();
                                            proposalList = (ArrayList<ProposalDO>)entry.getValue();                                                   
                                            for(ProposalDO prop : proposalList){                        
                                    %>
                                    <div id="comR_<%= id %>_<%= prop.getId() %>" class="commentRationaleClass" style="display:none;">
                                        <div class="full bottom_space">
                                            <div class="two-column sm-two-column bottom_space2">
                                                <span class="kp-dropcap lable_font"><label for="Comments">Comments</label><span class="mandatory">*</span></span>
                                                <span class="colan">:</span>
                                                <div class="lable_text styled-select2">
                                                    <textarea class="specialCharacterValidator" name="com_<%= id %>_<%= prop.getId() %>" id="com_<%= id %>_<%= prop.getId() %>" cols="115" rows="10" style="border:#b9b9b9 1px solid;" onkeydown="limitText(this.form.com_<%= id %>_<%= prop.getId() %>, this.form.countdown_<%= id %>_<%= prop.getId() %>, 3000);" onkeyup="limitText(this.form.com_<%= id %>_<%= prop.getId() %>, this.form.countdown_<%= id %>_<%= prop.getId() %>, 3000);"></textarea>
                                                    <font size="1">(Maximum characters: 3000)<br>
                                                    <span>You have <input readonly type="text" name="countdown_<%= id %>_<%= prop.getId() %>" size="3" value="3000" style="display:inline-block"> characters left.</span></font>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="full bottom_space rationale_space" style="margin-bottom: 13em;">
                                            <div class="two-column sm-two-column bottom_space2">
                                                <span class="kp-dropcap lable_font"><label for="Rationale">Rationale</label><span class="mandatory">*</span></span>
                                                <span class="colan">:</span>
                                                <div class="lable_text styled-select2">
                                                    <textarea class="specialCharacterValidator" name="rat_<%= id %>_<%= prop.getId() %>" id="rat_<%= id %>_<%= prop.getId() %>" cols="115" rows="10" style="border:#b9b9b9 1px solid;" onkeydown="limitText2(this.form.rat_<%= id %>_<%= prop.getId() %>, this.form.countdown2_<%= id %>_<%= prop.getId() %>, 3000);" onkeyup="limitText2(this.form.rat_<%= id %>_<%= prop.getId() %>, this.form.countdown2_<%= id %>_<%= prop.getId() %>, 3000);"></textarea>
                                                    <font size="1">(Maximum characters: 3000)<br>
                                                    <span>You have <input readonly type="text" name="countdown2_<%= id %>_<%= prop.getId() %>" size="3" value="3000" style="display:inline-block"> characters left.</span></font>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <%
                                            }
                                        }
                                    %>
                                </div>

                                
                                <div class="full bottom_space" >
                                    <div class="">
                                        <span class="kp-dropcap lable_font"><label for="Rationale">Please fill the captcha code without spaces</label></span>
                                        <span class="colan">:</span>
                                        <div class="lable_text styled-select2">
                                            <input id="txtCaptcha_result" onmousedown="return false" readonly class="captcha_text contact-captcha" maxlength="20" onfocus="javascript: disableCopy('txtCaptcha_result');" style="width: 110px;float: left;" type="text" />
                                            <a class="refreshcaptcha" href="javascript: DrawCaptchaResult();" title="Refresh Captcha"><img src="https://www.sebi.gov.in/images/icons/refresh-icon.jpg" alt="Refresh Captcha"/></a>
                                    <div id='audio'></div><a href="javascript: speakcaptcha('txtCaptcha_result');" title='Text to Speech' style='float: left;'><em class='fa fa-volume-up'></em></a>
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
                                
                                <!-- Agreegate User Response & Download option -->
                                
                                <div class="full bottom_space" style="margin-top: 10px;">
                                    <hr style="margin-bottom: 10px;">
                                    <div>
                                        <div>
                                            <span>
                                                <a href="javascript:generateResponse();" class="response_check">Check your Response before Submitting !</a>
                                                <a href="javascript:downloadResponse();" class="download">Download as PDF</a>
                                            </span>
                                        </div>
                                        <div id="summary" style="margin-top: 15px; display: none;">
                                            <div class="full bottom_space">
                                                <div class="two-column sm-two-column bottom_space2">
                                                    <span class="sm_label">Name : </span><span id="smy_name"></span>
                                                </div>
                                                <div class="two-column sm-two-column bottom_space2">
                                                    <span class="sm_label">Email : </span><span id="smy_email"></span>
                                                </div>
                                            </div>
                                            <div class="full bottom_space">
                                                <div class="two-column sm-two-column bottom_space2">
                                                    <span class="sm_label">Mobile No. : </span><span id="smy_mobile"></span>
                                                </div>
                                            </div>

                                            <!-- country, state & city -->

                                            <div class="full bottom_space">
                                                <div class="two-column sm-two-column bottom_space2">
                                                    <span class="sm_label">Country : </span><span id="smy_country"></span>
                                                </div>
                                                <div class="two-column sm-two-column bottom_space2">
                                                    <span class="sm_label">State : </span><span id="smy_state"></span>
                                                </div>
                                            </div>
                                            <div class="full bottom_space">
                                                <div class="two-column sm-two-column bottom_space2">
                                                    <span class="sm_label">City : </span><span id="smy_city"></span>
                                                </div>
                                            </div>
                                            
                                            <!-- organization type & name -->
                                            
                                            <div class="full bottom_space">
                                                <div class="two-column sm-two-column bottom_space2">
                                                    <span class="sm_label">Organization Type : </span><span id="smy_otype"></span>
                                                </div>
                                                <div class="two-column sm-two-column bottom_space2">
                                                    <span class="sm_label">Specify Organization Type : </span><span id="smy_sotype"></span>
                                                </div>
                                            </div>
                                            <div class="full bottom_space">
                                                <div class="two-column sm-two-column bottom_space2">
                                                    <span class="sm_label">Organization Name : </span><span id="smy_oname"></span>
                                                </div>
                                            </div>
                                            
                                            <!-- consultation paper & regulation -->
                                            
                                            <div class="full bottom_space">
                                                <div class="two-column sm-two-column bottom_space2">
                                                    <span class="sm_label">Consultation Paper : </span><span id="smy_cp"></span>
                                                </div>
                                                <div class="two-column sm-two-column bottom_space2">
                                                    <span class="sm_label">Description : </span><span id="smy_cp_desc"></span>
                                                </div>
                                            </div>
                                            <div class="full bottom_space">
                                                <div class="two-column sm-two-column bottom_space2">
                                                    <span class="sm_label">Regulation : </span><span id="smy_regulation"></span>
                                                </div>
                                            </div>
                                            
                                            <!-- Proposals -->
                                            
                                            <div id="sm_proposal">
                                                
                                            </div>
                                            
                                            <%--
                                            <!-- hidden section start -->

                                            <div id="hiddenPublicCommentContentDiv">
                                                <%
                                                    for(Map.Entry<Integer,List<ProposalDO>> entry : cpProposalMap.entrySet()){
                                                        id = entry.getKey();
                                                        proposalList = (ArrayList<ProposalDO>)entry.getValue();
                                                %>
                                                <input name="cnt_<%= id %>" value="<%= proposalList.size() %>" type="hidden"/>
                                                <%
                                                    }
                                                %>
                                            </div>

                                            <!-- hidden section end -->
                                            --%>
                                        </div>
                                    </div>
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
            <script type="text/javascript" src="<%=websitePath%>js/jquery-3.6.0.min.js"></script>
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
            <script>
                $(window).load(function(){
                    $('.pop-outer').show();
                 });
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