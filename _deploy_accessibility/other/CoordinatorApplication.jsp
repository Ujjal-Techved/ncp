<%@page contentType="text/html"%>
<%@page language="java" %>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"%>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="java.util.ArrayList" %>
<%@page import="com.web.sebiweb.other.OtherInfo" %>
<%@page import="java.util.Date" %>
<%@page import="java.text.SimpleDateFormat" %>
<%@page import="java.util.Calendar" %>
<jsp:useBean id="home" class="com.web.sebiweb.home.Home" scope="page"/>
<%
try {
%>
<!DOCTYPE html>
<html lang="en">
<%
    String message = "";
    if (request.getAttribute("MESSAGE") != null) {
        message = (String) request.getAttribute("MESSAGE");
        request.removeAttribute("MESSAGE");
    }
    String appClosed = "";
    if (request.getAttribute("APPCLOSED") != null) {
        appClosed = (String) request.getAttribute("APPCLOSED");
        request.removeAttribute("APPCLOSED");
    }
    String websitePath = home.getMainPath("website_path");

    java.util.Date now = new java.util.Date();
    String pattern = "yyyy-MM-dd";
    SimpleDateFormat simpleDateFormat = new SimpleDateFormat(pattern);
    String date = simpleDateFormat.format(new Date());

    String startdate = "";
    String enddate   = "";
    String startD    = "";
    String endD      = "";

    if (request.getAttribute("COORD_START_DATE") != null)
        startdate = (String) request.getAttribute("COORD_START_DATE");
    if (request.getAttribute("COORD_END_DATE") != null)
        enddate   = (String) request.getAttribute("COORD_END_DATE");
    if (request.getAttribute("COORD_START_DAY") != null)
        startD    = (String) request.getAttribute("COORD_START_DAY");
    if (request.getAttribute("COORD_END_DAY") != null)
        endD      = (String) request.getAttribute("COORD_END_DAY");

    Date stDt = null, endDt = null, todayDt = null;
    todayDt = simpleDateFormat.parse(date);
    if (!startdate.isEmpty() && !enddate.isEmpty()) {
        stDt  = simpleDateFormat.parse(startdate);
        endDt = simpleDateFormat.parse(enddate);
    }
    int dd     = Calendar.getInstance().get(Calendar.DAY_OF_MONTH);
    int startDy = (!startD.isEmpty()) ? Integer.parseInt(startD) : 1;
    int endDy   = (!endD.isEmpty())   ? Integer.parseInt(endD)   : 31;
%>
<head>
    <%@page pageEncoding="UTF-8" %>
    <meta name="lang" content="en" />
    <title>Application Form – Security Coordinator (On Contract) – SEBI</title>
    <meta http-equiv="Content-Security-Policy" content="upgrade-insecure-requests" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge"/>
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="shortcut icon" href="<%=websitePath%>images/icons/sebi-icon.png" type="text/css" media="all">
    <link rel="stylesheet" href="<%=websitePath%>fonts/fonts.css"        type="text/css" media="all">
    <link rel="stylesheet" href="<%=websitePath%>css/reset.css"          type="text/css" media="all">
    <link rel="stylesheet" href="<%=websitePath%>css/style.css"          type="text/css" media="all">
    <link rel="stylesheet" href="<%=websitePath%>css/modal.css"          type="text/css" media="all">
    <link rel="stylesheet" href="<%=websitePath%>css/webslidemenu.css"   type="text/css" media="all">
    <link rel="stylesheet" href="<%=websitePath%>css/responsive.css"     type="text/css" media="all">

    <!-- No external date-picker library needed; DOB uses native dropdowns -->

    <style>
        /* ── General ── */
        body { font-family: Arial, Helvetica, sans-serif; font-size: 13px; }
        .sel_option { color: #2c2c2c; }
        .inner-box  { padding: 0 30px 20px 0; }
        .mandatory  { color: red; }

        /* ── Section label ── */
        .section-lbl {
            font-weight: bold; color: #255379; font-size: 13px;
            border-bottom: 2px solid #255379; margin: 18px 0 8px 0;
            padding-bottom: 3px; display: block; clear: both;
        }

        /* ── Top section wrapper: form fields LEFT, photo RIGHT ── */
        .top-section-wrap {
            display: flex; gap: 14px; align-items: flex-start; margin-bottom: 4px;
        }
        .top-section-fields { flex: 1 1 0; min-width: 0; }

        /* ── Passport photo box ── */
        .photo-box {
            flex: 0 0 130px; width: 130px;
            border: 2px dashed #888; background: #fafafa;
            text-align: center; padding: 6px; font-size: 11px; color: #666;
            box-sizing: border-box;
        }
        .photo-box img {
            width: 116px; height: 145px; object-fit: cover; display: none;
        }
        .photo-box .photo-placeholder {
            display: flex; flex-direction: column; align-items: center;
            justify-content: center; width: 116px; height: 145px;
            border: 1px solid #ccc; background: #f0f0f0; margin: 0 auto;
            font-size: 10px; color: #666; line-height: 1.5;
        }
        .photo-upload-btn {
            display: block; margin: 6px auto 0; font-size: 10px;
            background: #255379; color: #fff; border: none; padding: 4px 8px;
            border-radius: 3px; cursor: pointer; width: 100%; box-sizing: border-box;
        }
        #photoInput { display: none; }

        /* ── Form fields ── */
        .form_control {
            width: 100%; box-sizing: border-box; padding: 5px 7px;
            border: 1px solid #ccc; border-radius: 3px; font-size: 12px;
            height: 32px; vertical-align: middle;
        }
        select.form_control { height: 34px; }
        textarea.form_control { height: auto; min-height: 50px; resize: vertical; }

        /* ── Field rows ── */
        .field-row {
            display: flex; flex-wrap: wrap; gap: 10px; margin-bottom: 10px; align-items: flex-end;
        }
        .field-col-3 { flex: 1 1 200px; min-width: 180px; max-width: 33%; }
        .field-col-2 { flex: 1 1 280px; min-width: 200px; max-width: 49%; }
        .field-col-1 { flex: 1 1 200px; min-width: 160px; max-width: 25%; }
        .field-col-full { flex: 1 1 100%; }
        .field-label { font-size: 12px; font-weight: bold;  display: block; color: #333; }

        /* ── Tables ── */
        .coord-table           { width: 100%; border-collapse: collapse; margin-bottom: 10px; font-size: 12px; }
        .coord-table th        { background: #e8edf2; border: 1px solid #bbb; padding: 6px 8px;
                                 text-align: center; white-space: nowrap; }
        .coord-table td        { border: 1px solid #ccc; padding: 4px 6px; vertical-align: top; }
        /* Override form_control height inside table cells so textareas & inputs render properly */
        .coord-table td textarea {
            width: 100%; box-sizing: border-box; padding: 3px 5px; border: 1px solid #ccc;
            border-radius: 2px; font-size: 11px; font-family: Arial, sans-serif;
            height: 52px !important; min-height: 52px; resize: vertical;
            display: block;
        }
        .coord-table td input[type=text] {
            width: 100%; box-sizing: border-box; padding: 3px 5px; border: 1px solid #ccc;
            border-radius: 2px; font-size: 11px; font-family: Arial, sans-serif;
            height: 28px !important; display: block;
        }
        #expTbody tr { display: table-row !important; }
        #expTbody td { display: table-cell !important; }

        /* ── Buttons ── */
        .add-row-btn {
            background: #255379; color: #fff; border: none; padding: 6px 16px;
            border-radius: 3px; cursor: pointer; font-size: 12px; margin: 5px 0 12px 0;
        }
        .del-row-btn {
            background: #c0392b; color: #fff; border: none; padding: 4px 9px;
            border-radius: 3px; cursor: pointer; font-size: 11px;
        }
        .btn-submit {
            background: #255379; color: #fff; padding: 9px 28px; border: none;
            border-radius: 4px; cursor: pointer; font-size: 14px; margin-right: 10px;
        }
        .btn-reset {
            background: #777; color: #fff; padding: 9px 22px; border: none;
            border-radius: 4px; cursor: pointer; font-size: 14px;
        }

        /* ── Declaration ── */
        .declaration-box {
            border: 1px solid #ccc; padding: 12px 16px; margin-top: 16px;
            background: #fafafa; font-size: 12px; line-height: 1.9;
        }

        /* ── Error / info panels ── */
        .msg-error { color: red; font-weight: bold; padding: 8px 12px;margin: 20px 0;
                     background: #fff0f0; border: 1px solid #fcc; border-radius: 3px; margin-bottom: 10px; }
        .msg-info  { 
    color: #c00; 
    font-weight: bold; 
    font-size: 15px;
    text-align: center; 
    padding: 14px; 
    margin: 20px 0; /* Adds 15px space to the top and bottom, 0 to left/right */
}

        /* ── Responsive overflow for tables ── */
        .table-wrap { overflow-x: auto; }

        /* ── DOB dropdown picker ── */
        .dob-wrapper { display: flex; gap: 6px; align-items: center; flex-wrap: nowrap; }
        .dob-sel {
            padding: 5px 4px; border: 1px solid #ccc; border-radius: 3px;
            font-size: 12px; height: 32px; background: #fff; color: #333;
            box-sizing: border-box; cursor: pointer;
        }
        .dob-sel:focus { outline: 2px solid #255379; border-color: #255379; }
        .dob-sel.dob-day   { width: 62px; }
        .dob-sel.dob-month { width: 110px; }
        .dob-sel.dob-year  { width: 78px; }
        /* ── Notes / hints ── */
        .field-hint { font-size: 10px; color: #777; margin-top: 2px; }

        /* Eligibility notice */
        .elig-box {
            background: #fffbea; border: 1px solid #e2c100; border-radius: 4px;
            padding: 10px 14px; margin: 10px 0 14px 0; font-size: 12px; line-height: 1.7;
        }
        .elig-box b { color: #333; }

        /* ── Experience Modal Overlay ── */
        #expModal {
            display: none; position: fixed; z-index: 99999;
            inset: 0; background: rgba(0,0,0,0.55);
            align-items: center; justify-content: center;
        }
        #expModal.open { display: flex; }
        .exp-modal-box {
            background: #fff; border-radius: 6px;
            width: 96%; max-width: 680px; max-height: 92vh;
            overflow-y: auto; box-shadow: 0 8px 32px rgba(0,0,0,0.28);
            font-size: 13px;
        }
        .exp-modal-hdr {
            background: #255379; color: #fff; padding: 12px 18px;
            font-size: 14px; font-weight: bold; border-radius: 6px 6px 0 0;
            display: flex; justify-content: space-between; align-items: center;
        }
        .exp-modal-hdr .exp-modal-close {
            cursor: pointer; font-size: 20px; line-height: 1;
            background: none; border: none; color: #fff;
        }
        .exp-modal-body { padding: 18px 20px; }
        .exp-modal-row  { display: flex; flex-wrap: wrap; gap: 12px; margin-bottom: 14px; }
        .exp-modal-col  { flex: 1 1 200px; min-width: 160px; }
        .exp-modal-col label { font-size: 12px; font-weight: bold; display: block; margin-bottom: 4px; color: #333; }
        .exp-modal-col input,
        .exp-modal-col textarea,
        .exp-modal-col select {
            width: 100%; box-sizing: border-box; padding: 5px 7px;
            border: 1px solid #ccc; border-radius: 3px; font-size: 12px;
            font-family: Arial, sans-serif;
        }
        .exp-modal-col input  { height: 32px; }
        .exp-modal-col textarea { height: 60px; resize: vertical; }
        .exp-modal-ftr { padding: 12px 20px 16px; text-align: right; border-top: 1px solid #eee; }
        .exp-modal-save { background:#255379; color:#fff; border:none; padding:8px 24px;
                          border-radius:4px; cursor:pointer; font-size:13px; margin-right:8px; }
        .exp-modal-cancel { background:#888; color:#fff; border:none; padding:8px 18px;
                            border-radius:4px; cursor:pointer; font-size:13px; }
        /* ── Add Rows link (matches education section style) ── */
        .add_more {
            float: right; background: #255379; color: #fff; padding: 4px 12px;
            border-radius: 3px; font-size: 12px; text-decoration: none;margin-bottom: 10px;
        }
        .add_more:hover { background: #1a3d5c; color: #fff; text-decoration: none; }
        /* ── Total experience auto-display ── */
        #expTotalDisplay {
            background: #eaf2fb; border: 1px solid #b3d0e8; border-radius: 4px;
            padding: 8px 14px; margin: 8px 0; font-size: 13px; font-weight: bold;
            color: #255379; display: none;
        }
    </style>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
<body id="mainContainer">
<html:form action="/other/OtherAction.do" onsubmit="return false;"
           styleClass="form-horizontal" enctype="multipart/form-data">

    <input type="hidden" name="coordformid"           id="coordformid"           value=""/>
    <input type="hidden" name="doCoordinatorForm"     id="doCoordinatorForm"     value=""/>
    <input type="hidden" name="doSaveCoordinatorForm" id="doSaveCoordinatorForm" value=""/>
    <input type="hidden" name="hiddenFlag"            id="hiddenFlag"            value=""/>

    <%@include file="../header.jsp"%>

    <div class="wrapper clearfix" id="main-content" role="main">
      <div class="two-forth">
        <div class="cfc-main-header">
          <ul class="cfc-breadcrumb">
            <li><a href="<%=websitePath%>index.html" class="breadcrum-hover">Home</a></li>
            <li>&raquo;</li>
            <li><a href="<%=websitePath%>about-sebi.html" class="breadcrum-hover">About SEBI</a></li>
            <li>&raquo;</li>
            <li><a href="<%=websitePath%>alldepartment.html" class="breadcrum-hover">Functions Of Departments / Divisions</a></li>
            <li>&raquo;</li>
            <li><a href="<%=websitePath%>department/human-resources-department-37/overview.html"
                   class="breadcrum-hover">Human Resources Department (HRD)</a></li>
            <li>&raquo;</li>
            <li class="active_page">Careers</li>
          </ul>

          <div id="member-wrapper" class="clearfix">
            <section class="inner-box clearfix">
              <h1>Application for the Post of Security Coordinator (On Contract Basis) –
                  Securities and Exchange Board of India</h1><br/>

              <%-- ===== WINDOW CLOSED ===== --%>
              <%
                  SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
              boolean windowClosed = (stDt != null && endDt != null) && (todayDt.before(stDt) || todayDt.after(endDt));
              if (windowClosed) {
              %>
              <div class="msg-info" style="border:1px solid #fcc; padding:14px; border-radius:4px;">
        The application window for Security Coordinator is currently closed. 
        It will be open from <%= (stDt != null) ? sdf.format(stDt) : "" %> to <%= (endDt != null) ? sdf.format(endDt) : "" %>.
    </div>
              <%
              } else {
              %>

              <%-- ===== ERROR MESSAGES ===== --%>
              <% if (!message.isEmpty()) { %>
              <div class="msg-error"><%=message%></div>
              <% } %>
              <% if (!appClosed.isEmpty()) { %>
              <div class="msg-error"><%=appClosed%></div>
              <% } %>

              <span class="comments-form-note" style="margin:0 0 5px;display:block;">
                Fields marked with <span class="mandatory">*</span> are mandatory.
              </span>

              <!-- Eligibility notice -->
              <div class="elig-box">
                <b>Eligibility (as on 31/08/2026):</b><br/>
                &bull; Graduate from a recognised University / NDA / Open Universities recognised by Central/State Govt.<br/>
                &bull; Officer with minimum <b>20 years</b> of Commissioned service in Indian Army / Navy / Air Force,
                serving/decommissioned in rank not below Lieutenant Colonel (or equivalent); <b>OR</b><br/>
                &bull; Minimum <b>14 years</b> through Short Service Commission (SSC-NT) with <b>6 years</b> experience as Security Officer
                with Banks / Financial Institution / reputed organisation.<br/>
                &bull; Candidates are expected to be computer literate and conversant with <b>MS Office, Word and Excel Applications</b>.<br/>
                &bull; Age: <b>Not more than 60 years</b> as on 31/08/2026.<br/>
              </div>

              <%-- ============================================================
                   TOP SECTION: Name + Father's Name (LEFT)  |  Photo (RIGHT)
                   Matches doc layout: photo box sits flush right adjacent to
                   name rows, with upload button inside the box.
              ============================================================ --%>
              <div class="top-section-wrap">

                <!-- LEFT: Sections 1 & 2 -->
                <div class="top-section-fields">

                  <%-- SECTION 1 – NAME --%>
                  <span class="section-lbl">1. Name in Full (Capital Letters) <span class="mandatory">*</span></span>
                  <div class="field-row">
                    <div class="field-col-3">
                      <label class="field-label">First Name <span class="mandatory">*</span></label>
                      <html:text property="firstname" styleId="firstname" styleClass="form_control" maxlength="50"/>
                    </div>
                    <div class="field-col-3">
                      <label class="field-label">Middle Name</label>
                      <html:text property="middlename" styleId="middlename" styleClass="form_control" maxlength="50"/>
                    </div>
                    <div class="field-col-3">
                      <label class="field-label">Last Name<span class="mandatory">*</span></label>
                      <html:text property="surname" styleId="surname" styleClass="form_control" maxlength="50"/>
                    </div>
                  </div>

                  <%-- SECTION 2 – FATHER'S NAME --%>
                  <span class="section-lbl">2. Father's Name <span class="mandatory">*</span></span>
                  <div class="field-row">
                    <div class="field-col-3">
                      <label class="field-label">First Name <span class="mandatory">*</span></label>
                      <html:text property="firstnamef" styleId="firstnamef" styleClass="form_control" maxlength="50"/>
                    </div>
                    <div class="field-col-3">
                      <label class="field-label">Middle Name</label>
                      <html:text property="middlenamef" styleId="middlenamef" styleClass="form_control" maxlength="50"/>
                    </div>
                    <div class="field-col-3">
                      <label class="field-label">Last Name<span class="mandatory">*</span></label>
                      <html:text property="surnamef" styleId="surnamef" styleClass="form_control" maxlength="50"/>
                    </div>
                  </div>

                </div><!-- end top-section-fields -->

                <!-- RIGHT: Passport Photo Box -->
                <div class="photo-box">
                  <img id="photoPreview" src="" alt="Photo Preview"/>
                  <div class="photo-placeholder" id="photoPlaceholder">
                    <span>Affix passport</span>
                    <span>size photo</span>
                    
                  </div>
                  <input type="file" name="photo" id="photoInput"
                         accept=".jpg,.jpeg,.png"
                         onchange="previewPhoto(this)"/>
                  <button type="button" class="photo-upload-btn"
                          onclick="document.getElementById('photoInput').click()">
                    &#128247; Upload Photo
                  </button>
                  <div style="font-size:9px;color:#888;margin-top:3px;">.jpg/.jpeg/.png · Max <b>500 KB</b></div><%-- [Ptr-11] size limit 500 KB --%>
                </div><!-- end photo-box -->

              </div><!-- end top-section-wrap -->

              <%-- ============================================================
     COMBINED HORIZONTAL ROW (EQUAL 33% WIDTH)
============================================================ --%>
<div style="display: flex; flex-direction: row; justify-content: space-between; align-items: flex-start; flex-wrap: wrap; width: 100%;">

  <%-- SECTION 3 – SEX (33%) --%>
  <div style="width: calc(33.33% - 20px); min-width: 200px; box-sizing: border-box;">
    <span class="section-lbl" style="display: block; margin-bottom: 8px;">3. Sex <span class="mandatory">*</span></span>
    <div class="field-row" style="align-items:center;">
      <div>
        <label style="margin-right:18px;">
          <html:radio property="gender" styleId="genderM" value="M"/>
          &nbsp;Male
        </label>
        <label>
          <html:radio property="gender" styleId="genderF" value="F"/>
          &nbsp;Female
        </label>
      </div>
    </div>
  </div>

  <%-- SECTION 4 – CATEGORY (33%) --%>
  <div style="width: calc(33.33% - 20px); min-width: 200px; box-sizing: border-box;">
    <span class="section-lbl" style="display: block; margin-bottom: 8px;">4. Category <span class="mandatory">*</span></span>
    <div class="field-row">
     <div class="field-col-3" style="max-width: 70%;">
        <html:select property="category" styleId="category" styleClass="form_control sel_option" style="width: 100%;">
          <html:option value="">-- Select Category --</html:option>
          <html:option value="UR">UR (Unreserved)</html:option>
          <html:option value="OBC">OBC</html:option>
          <html:option value="SC">SC</html:option>
          <html:option value="ST">ST</html:option>
          <html:option value="PWD">PWD (Persons with Disability)</html:option>
        </html:select>
      </div>
    </div>
  </div>

  <%-- SECTION 5 – DATE OF BIRTH (33%) --%>
  <div style="width: calc(33.33% - 20px); min-width: 200px; box-sizing: border-box;">
    <span class="section-lbl" style="display: block; margin-bottom: 8px;">
      5. Date of Birth <span class="mandatory">*</span>
      <label class="field-hint" style=" font-size: 11px; margin-top: 4px; line-height: 1.3;">Must be born on or after 01/09/1966.</label>
    </span>
    <div class="field-row">
      <div style="max-width:100%;">
        <%-- DOB: 3 native dropdowns (Day / Month / Year) + hidden field for form submit --%>
        <input type="hidden" name="dob" id="dob" value="${actionForm.dob}" />
        <div class="dob-wrapper" id="dobDropdownWrap">
          <select id="dobDay"   class="dob-sel dob-day"   onchange="syncDobHidden()"><option value="">DD</option></select>
          <select id="dobMonth" class="dob-sel dob-month" onchange="dobMonthYearChange(); syncDobHidden()"><option value="">Month</option></select>
          <select id="dobYear"  class="dob-sel dob-year"  onchange="dobMonthYearChange(); syncDobHidden()"><option value="">YYYY</option></select>
        </div>
        <span id="dobError" style="font-size:10px;color:red;display:none;"></span>
      </div>
    </div>
  </div>

</div>

              <%-- ============================================================
                   SECTION 7 – EXPERIENCE DETAILS (modal popup flow)
              ============================================================ --%>
               <span class="section-lbl">6.Details of Experience in Armed Forces and any other institution
                            (as on 31/08/2026)</span>
             <input type="hidden" id="expRowList" name="expRowList" value=""/>
                        <div>
                            <thead>                     
    <th colspan="2">                           
      <div style="float:left;">                                 
        
        <label class="field-hint" style="margin-bottom:8px;">                            
          Minimum: <b>240 months (20 years)</b> for Commissioned service; or                 
          <b>168 months (14 years)</b> SSC-NT + 6 years as Security Officer.               
        </label>                             
      </div>                         
    </th>                   
<!--    <tr>                     
      <th>In Figures</th>                     
      <th>In Words</th>                   
    </tr>                 -->
  </thead>  
                            <a href="#" onclick="openExpModal(-1); return false;"
                               class="add_more" id="add_exp_row">+ Add Rows</a>
                          </div>
              <div class="f_width bottom_space2">
                <div class="table-scrollable ">
                  <table class="coord-table table_area" id="expTable">
                    <thead>
                    
                      <tr>
                        <th style="width:5%;">Sr.No</th>
                        <th style="min-width:160px;">Employer Name &amp; Address <span class="mandatory">*</span></th>
                        <th style="min-width:110px;">Designation</th>
                        <th style="min-width:150px;">Job Profile</th>
                        <th style="min-width:90px;">From<br/>(DD/MM/YYYY)</th>
                        <th style="min-width:100px;">To<br/>(DD/MM/YYYY or Till Date)</th>
                        <th style="min-width:50px;">Years</th>
                        <th style="min-width:55px;">Months</th>
                        <th style="min-width:60px;">Action</th>
                      </tr>
                    </thead>
                    <tbody id="expTbody">
                      <%-- rows inserted by JS --%>
                    </tbody>
                  </table>
                </div>
              </div>

              

              <%-- ============================================================
                   EXPERIENCE MODAL POPUP
              ============================================================ --%>
              
              <div id="expModal" role="dialog" aria-modal="true" aria-labelledby="expModalTitle">
                <div class="exp-modal-box">
                  <div class="exp-modal-hdr">
                    <span id="expModalTitle">Add Experience Details</span>
                    <button type="button" class="exp-modal-close" onclick="closeExpModal()" title="Close">&times;</button>
                  </div>
                  <div class="exp-modal-body">

                    <div class="exp-modal-row">
                      <div class="exp-modal-col" style="flex:1 1 100%;">
                        <label>Employer Name &amp; Address <span class="mandatory">*</span></label>
                        <textarea id="em_employer" maxlength="400"
                                  placeholder="Organisation name and full postal address"></textarea>
                      </div>
                    </div>

                    <div class="exp-modal-row">
                      <div class="exp-modal-col">
                        <label>Designation</label>
                        <input type="text" id="em_designation" maxlength="200"
                               placeholder="e.g. Lieutenant Colonel"/>
                      </div>
                      <div class="exp-modal-col">
                        <label>Job Profile / Nature of Duties</label>
                        <textarea id="em_jobprofile" maxlength="500"
                                  placeholder="Brief description of role and responsibilities"></textarea>
                      </div>
                    </div>

                   <%-- [Ptr-1] Experience From/To: Date+Month+Year dropdowns (no future dates [Ptr-4]) --%>
                   <div class="exp-modal-row" style="display: flex; gap: 20px; align-items: flex-end; flex-wrap: wrap;">      
  <!-- From Date Column -->   
  <div class="exp-modal-col" style="flex: 1; min-width: 150px;">     
    <label style="display: block; margin-bottom: 5px;">From Date <span class="mandatory">*</span></label>
    <div id="em_fromdate_wrap" style="display:flex;flex-wrap:wrap;gap:4px;align-items:center;"></div>
    <%-- hidden aggregator built by buildMonthYearDropdowns() --%>
  </div>    
  
  <!-- To Date Column -->   
  <div class="exp-modal-col" style="flex: 1; min-width: 200px;">     
    <label style="display: block; margin-bottom: 5px;">To Date <span class="mandatory">*</span></label>
    <div id="em_todate_wrap" style="display:flex;flex-wrap:wrap;gap:4px;align-items:center;"></div>
    <%-- Till Date checkbox injected by buildMonthYearDropdowns() --%>
  </div>  
</div>


                    <div class="exp-modal-row" >
                      <div class="exp-modal-col">
                        <label>Duration – Years</label>
                        <input type="text" id="em_years" maxlength="4" placeholder="Auto calculated"
                               disabled="disabled" style="width: 100%; max-width: 70%; background:#f3f3f3; cursor:not-allowed;"/>
                        <span style="font-size:10px;color:#777;">Auto-calculated from From Date and To Date</span>
                      </div>
                      <div class="exp-modal-col" >
                        <label>Duration – Months</label>
                        <input type="text" id="em_months" maxlength="4" placeholder="Auto calculated"
                               disabled="disabled" style="width: 100%; max-width: 70%; background:#f3f3f3; cursor:not-allowed;"/>
                        <span style="font-size:10px;color:#777;">Auto-calculated from From Date and To Date</span>
                      </div>
                    </div>
      
                    <div id="em_durationHint" style="font-size:11px;color:#255379;
                         background:#eaf2fb;border-radius:3px;padding:5px 10px;
                         margin-top:4px;display:none;"></div>

                  </div><%-- end modal-body --%>
                  <div class="exp-modal-ftr">
                    <button type="button" class="exp-modal-save" onclick="saveExpRecord()">
                      <i class="fa fa-check"></i>&nbsp; Save
                    </button>
                    <button type="button" class="exp-modal-cancel" onclick="closeExpModal()">
                      Cancel
                    </button>
                  </div>
                </div>
                 </div> 
              </div><%-- end #expModal --%>
              <%-- ============================================================
                   SECTION 6 – TOTAL EXPERIENCE IN ARMED FORCES
              ============================================================ --%>
              
              <%-- Hidden container for total experience data --%>
<table class="coord-table" style="max-width:600px; display: none;"> 
    <thead> 
        <th colspan="2"> 
            <div style="float:left;"> 
                <b style="font-weight: 600;">Total Experience in Armed Forces (in months)</b> 
                <label class="field-hint" style="margin-bottom:8px;"> 
                    Minimum: <b>240 months (20 years)</b> for Commissioned service; or <b>168 months (14 years)</b> SSC-NT + 6 years as Security Officer. 
                </label> 
            </div> 
        </th> 
        <tr> 
            <th>In Figures</th> 
            <th>In Words</th> 
        </tr> 
    </thead> 
    <tbody> 
        <tr> 
            <td style="width:200px;"> 
                <html:text property="totalExpMonthsFig" styleId="totalExpMonthsFig" styleClass="form_control" maxlength="10" readonly="true"/> 
            </td> 
            <td> 
                <html:text property="totalExpMonthsWord" styleId="totalExpMonthsWord" styleClass="form_control" maxlength="200" readonly="true"/> 
            </td> 
        </tr> 
    </tbody> 
</table> 

<%-- Hidden auto-calculated total display --%> 
<div id="expTotalDisplay" style="display: none;"> 
    <i class="fa fa-calculator"></i>&nbsp; Total Experience Calculated:&nbsp; 
    <span id="expTotalText">—</span> 
</div>

              <%-- ============================================================
                   SECTION 7 – ACADEMIC QUALIFICATIONS [Ptr-5] dynamic rows
              ============================================================ --%>
              <span class="section-lbl">
                7. Academic Qualifications (as on 31/08/2026) <span class="mandatory">*</span>
              </span>
              <%-- [Ptr-5] Add Row button ABOVE table --%>
              <div style="margin-bottom:8px;overflow:hidden;">
                <a href="#" onclick="addEduRow(); return false;" class="add_more" id="add_edu_row">+ Add Row</a>
              </div>

              <div class="table-wrap">
                  
              <table class="coord-table table_area" id="eduTable">
                <thead>
                  <tr>
                    <%-- [Ptr-7] * on mandatory columns --%>
                    <th style="min-width:130px;">Qualification <span class="mandatory">*</span></th>
                    <th style="min-width:150px;">Examination<br/>(Name of Exam / Degree) <span class="mandatory">*</span></th>
                    <th style="min-width:140px;">Main Subjects</th>
                    <%-- [Ptr-3] Year dropdown --%>
                    <th style="min-width:90px;">Year of<br/>Passing <span class="mandatory">*</span></th>
                    <th style="min-width:170px;">University / Institute <span class="mandatory">*</span></th>
                    <th style="min-width:90px;">Overall (%)<br/>of Marks <span class="mandatory">*</span></th>
                    <th style="min-width:90px;">Class /<br/>Division</th>
                    <th style="min-width:50px;">Action</th>
                  </tr>
                </thead>
                <tbody id="eduTbody">
                  <%-- rows inserted by JS addEduRow() --%>
                </tbody>
              </table>
              </div>

              <%-- ============================================================
                   SECTION 9 – POSTAL ADDRESS
              ============================================================ --%>
              <span class="section-lbl">
                8. Postal Address (Capital Letters) <span class="mandatory">*</span>
              </span>

              <div class="field-row">
                <div class="field-col-3">
                  <label class="field-label">Address Line 1 (House/Flat/Building) <span class="mandatory">*</span></label>
                  <html:text property="apartment" styleId="apartment" styleClass="form_control" maxlength="200"/>
            <%--      <span id="apartment_wc" style="font-size:10px;color:#777;">0 / 50 words</span><%-- [Ptr-10] --%>
                </div>
                <div class="field-col-3">
                  <label class="field-label">Address Line 2 (Road/Area)</label>
                  <html:text property="building" styleId="building" styleClass="form_control" maxlength="200"/>
            <%--      <span id="building_wc" style="font-size:10px;color:#777;">0 / 50 words</span><%-- [Ptr-10] --%>
                </div>
                <div class="field-col-3">
                  <label class="field-label">Locality / Street <span class="mandatory">*</span></label>
                  <html:text property="locality" styleId="locality" styleClass="form_control" maxlength="200"/>
            <%--      <span id="locality_wc" style="font-size:10px;color:#777;">0 / 50 words</span><%-- [Ptr-10] --%>
                </div>
              </div>

              <div class="field-row">
                <div class="field-col-3">
                  <label class="field-label">District <span class="mandatory">*</span></label>
                  <html:text property="district" styleId="district" styleClass="form_control" maxlength="100"/>
            <%--      <span id="district_wc" style="font-size:10px;color:#777;">0 / 20 words</span><%-- [Ptr-10] --%>
                </div>
                <div class="field-col-3">
                  <label class="field-label">State / Union Territory <span class="mandatory">*</span></label>
                  <html:select property="state" styleId="state" styleClass="form_control sel_option">
                    <html:option value="">Select State or UT *</html:option>
                    <html:option value="Andhra Pradesh">Andhra Pradesh</html:option>
                    <html:option value="Andaman and Nicobar Islands">Andaman and Nicobar Islands</html:option>
                    <html:option value="Arunachal Pradesh">Arunachal Pradesh</html:option>
                    <html:option value="Assam">Assam</html:option>
                    <html:option value="Bihar">Bihar</html:option>
                    <html:option value="Chandigarh">Chandigarh</html:option>
                    <html:option value="Chhattisgarh">Chhattisgarh</html:option>
                    <html:option value="Dadra and Nagar Haveli and Daman and Diu">Dadra &amp; Nagar Haveli and Daman &amp; Diu</html:option>
                    <html:option value="Delhi">Delhi</html:option>
                    <html:option value="Goa">Goa</html:option>
                    <html:option value="Gujarat">Gujarat</html:option>
                    <html:option value="Haryana">Haryana</html:option>
                    <html:option value="Himachal Pradesh">Himachal Pradesh</html:option>
                    <html:option value="Jammu and Kashmir">Jammu and Kashmir</html:option>
                    <html:option value="Jharkhand">Jharkhand</html:option>
                    <html:option value="Karnataka">Karnataka</html:option>
                    <html:option value="Kerala">Kerala</html:option>
                    <html:option value="Ladakh">Ladakh</html:option>
                    <html:option value="Lakshadweep">Lakshadweep</html:option>
                    <html:option value="Madhya Pradesh">Madhya Pradesh</html:option>
                    <html:option value="Maharashtra">Maharashtra</html:option>
                    <html:option value="Manipur">Manipur</html:option>
                    <html:option value="Meghalaya">Meghalaya</html:option>
                    <html:option value="Mizoram">Mizoram</html:option>
                    <html:option value="Nagaland">Nagaland</html:option>
                    <html:option value="Odisha">Odisha</html:option>
                    <html:option value="Puducherry">Puducherry</html:option>
                    <html:option value="Punjab">Punjab</html:option>
                    <html:option value="Rajasthan">Rajasthan</html:option>
                    <html:option value="Sikkim">Sikkim</html:option>
                    <html:option value="Tamil Nadu">Tamil Nadu</html:option>
                    <html:option value="Telangana">Telangana</html:option>
                    <html:option value="Tripura">Tripura</html:option>
                    <html:option value="Uttar Pradesh">Uttar Pradesh</html:option>
                    <html:option value="Uttarakhand">Uttarakhand</html:option>
                    <html:option value="West Bengal">West Bengal</html:option>
                  </html:select>
                </div>
                <div class="field-col-3">
                  <label class="field-label">Pincode <span class="mandatory">*</span><label class="field-hint">  6-digit numeric pincode</label></label>
                  <html:text property="pincode" styleId="pincode" styleClass="form_control"
                             maxlength="6" onblur="validatePincode(this)"/>
                  
                </div>
              </div>

              <%-- Contact --%>
              <span class="section-lbl" style="margin-top:14px;">9. Contact Details <span class="mandatory">*</span></span>
              <div class="field-row">
                <div class="field-col-3">
                  <label class="field-label">Email ID <span class="mandatory">*</span></label>
                  <html:text property="email" styleId="email" styleClass="form_control"
                             maxlength="200" onblur="validateEmail(this)"/>
                </div>
                <div class="field-col-3">
                  <label class="field-label">Mobile Number <span class="mandatory">*</span><label class="field-hint">   10-digit mobile number</lable></label>

                  <input type="text" name="mobile" id="mobile" class="form_control" maxlength="10" onblur="validateMobile(this)" oninput="this.value=this.value.replace(/[^\d]/g,'').slice(0,10);"/>
                  
                </div>
                <div class="field-col-3">
                  <label class="field-label">Telephone (with STD Code)</label>
                  <html:text property="telephone" styleId="telephone" styleClass="form_control" maxlength="20"/>
                </div>
              </div>

              <%-- Photo upload is inside the photo box above (Section 1/2 area) --%>

              <%-- ============================================================
                   DECLARATION
              ============================================================ --%>
              <div class="declaration-box">
                I declare that the information furnished above is true and correct to the
                best of my knowledge and belief. I understand that if at any stage it is
                found that any information given in this application is false / incorrect
                or that I do not satisfy the eligibility criteria, my candidature /
                appointment is liable to be cancelled / terminated without notice. I have
                read and understood the stipulations given in the advertisement and hereby
                undertake to abide by them.
              </div>

              <div class="field-row" style="margin-top:12px;align-items:center;">
                <label style="font-weight:normal;font-size:13px;">
                  <input type="checkbox" name="terms" id="terms" value="1"/>
                  &nbsp;I agree to the above declaration. <span class="mandatory">*</span>
                </label>
              </div>

              <%-- ============================================================
                   SUBMIT / RESET
              ============================================================ --%>
              <div style="margin-top:20px;">
                <button type="button" class="btn-submit" onclick="submitCoordForm()">
                  <i class="fa fa-check"></i>&nbsp; Submit Application
                </button>
                <button type="button" class="btn-reset" onclick="resetCoordForm()">
                  <i class="fa fa-refresh"></i>&nbsp; Reset Form
                </button>
              </div>

            <% } /* end windowOpen */ %>
            </section>
          </div>
        </div>
      </div>
    </div>

    <div id="footer-aside">
      <script type="text/javascript" src="<%=websitePath%>js/footer.js"></script>
    </div>
    <%@include file="../logindiv.jsp"%>

</html:form>

<script type="text/javascript" src="<%=websitePath%>js/jquery-2.2.4.min.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/jquery.min.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/common.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/commonsite.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/b_min.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/webslidemenu1.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/custom.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
<script type="text/javascript" src="<%=websitePath%>js/CoordinatorApplication.js"></script>



<script type="text/javascript">
// ================================================================
// Inline overrides / supplements for CoordinatorApplication.js
// ================================================================

// ================================================================
// DOB – 3-dropdown picker (Day / Month / Year)
// ================================================================

(function initDobDropdowns() {
    var MONTH_NAMES_DOB = ['January','February','March','April','May','June',
                           'July','August','September','October','November','December'];
    var curYear = new Date().getFullYear();
    var minYear = 1966;   /* oldest possible DOB */
    var maxYear = curYear - 18; /* must be at least 18 */

    /* ---- Populate Month ---- */
    var selM = document.getElementById('dobMonth');
    MONTH_NAMES_DOB.forEach(function(mn, idx) {
        var o = document.createElement('option');
        o.value = idx + 1; o.textContent = mn;
        selM.appendChild(o);
    });

    /* ---- Populate Year (newest first) ---- */
    var selY = document.getElementById('dobYear');
    for (var y = maxYear; y >= minYear; y--) {
        var oy = document.createElement('option');
        oy.value = y; oy.textContent = y;
        selY.appendChild(oy);
    }

    /* ---- Populate Day (default 1-31; trimmed by dobMonthYearChange) ---- */
    var selD = document.getElementById('dobDay');
    for (var d = 1; d <= 31; d++) {
        var od = document.createElement('option');
        od.value = (d < 10 ? '0' : '') + d;
        od.textContent = (d < 10 ? '0' : '') + d;
        selD.appendChild(od);
    }
})();

/** Called when month or year changes – trims day list to valid days for that month/year. */
function dobMonthYearChange() {
    var selD = document.getElementById('dobDay');
    var selM = document.getElementById('dobMonth');
    var selY = document.getElementById('dobYear');
    var mm   = parseInt(selM.value) || 0;
    var yy   = parseInt(selY.value) || 0;
    var prevDay = selD.value;

    var maxDay = 31;
    if (mm && yy) {
        maxDay = new Date(yy, mm, 0).getDate(); /* last day of month */
    } else if (mm) {
        /* Year not chosen yet – use a leap year to show max days */
        maxDay = new Date(2000, mm, 0).getDate();
    }

    /* Rebuild day options */
    var cur = selD.value;
    selD.innerHTML = '<option value="">DD</option>';
    for (var d = 1; d <= maxDay; d++) {
        var od = document.createElement('option');
        od.value = (d < 10 ? '0' : '') + d;
        od.textContent = (d < 10 ? '0' : '') + d;
        if (od.value === prevDay) od.selected = true;
        selD.appendChild(od);
    }
}

/** Syncs the three dropdowns into the hidden #dob field as DD-MM-YYYY. */

function syncDobHidden() {
    var dd = document.getElementById('dobDay').value;
    var mm = document.getElementById('dobMonth').value;
    var yy = document.getElementById('dobYear').value;
    var errEl = document.getElementById('dobError');

    // If any part of the date is missing, reset hidden input and clear errors
    if (!dd || !mm || !yy) {
        document.getElementById('dob').value = '';
        if (errEl) errEl.style.display = 'none';
        return;
    }

    // Pad month with leading zero if necessary and update the hidden input element
    var mmPad = (parseInt(mm) < 10 ? '0' : '') + parseInt(mm);
    var dobStr = dd + '-' + mmPad + '-' + yy;
    document.getElementById('dob').value = dobStr;

    // Instantiate Date object for the entered Date of Birth
    var dob   = new Date(parseInt(yy), parseInt(mm) - 1, parseInt(dd));
    var today = new Date();

    // 1. Initial Validation: Check if the provided date is in the future
    if (dob > today) {
        if (errEl) { 
            errEl.textContent = 'Date of Birth cannot be a future date.'; 
            errEl.style.display = 'block'; 
        }
        document.getElementById('dob').value = '';
        return;
    }

    // 2. Strict Date Boundary Validation for 18 to 60 years as of 31/08/2026
    // Oldest allowed date of birth: 01 September 1966 (inclusive)
    // Youngest allowed date of birth: 31 August 2008 (inclusive)
    var minDob = new Date(1966, 8, 1);  // JavaScript months are 0-indexed (8 = September)
    var maxDob = new Date(2008, 7, 31); // 7 = August

    // Check if the applicant exceeds 60 years of age (born on or before 31 August 1966)
    if (dob < minDob) {
        if (errEl) { 
            errEl.textContent = 'Age exceeds 60 years as on 31/08/2026.'; 
            errEl.style.display = 'block'; 
        }
        document.getElementById('dob').value = '';
        return;
    }
    
    // Check if the applicant is under 18 years of age (born after 31 August 2008)
    if (dob > maxDob) {
        if (errEl) { 
            errEl.textContent = 'Must be at least 18 years of age as on 31/08/2026.'; 
            errEl.style.display = 'block'; 
        }
        document.getElementById('dob').value = '';
        return;
    }

    // Clear error display if all conditions pass successfully
    if (errEl) errEl.style.display = 'none';
}


/** Clear DOB dropdowns (called from resetCoordForm). */
function clearDobDropdowns() {
    document.getElementById('dobDay').value   = '';
    document.getElementById('dobMonth').value = '';
    document.getElementById('dobYear').value  = '';
    document.getElementById('dob').value      = '';
    var errEl = document.getElementById('dobError');
    if (errEl) errEl.style.display = 'none';
    dobMonthYearChange(); /* reset day list */
}

document.addEventListener('DOMContentLoaded', function () {
    /* ---- [Ptr-1] Build month+year dropdowns when DOM is ready ---- */
    /* These must be built after DOM is ready so container divs exist */
    buildMonthYearDropdowns('em_fromdate_wrap', 'em_fromdate', false);
    buildMonthYearDropdowns('em_todate_wrap',   'em_todate',   true);

    /* Experience modal: close on Escape key */
    document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape') closeExpModal();
    });
});

/* ---- [Ptr-9][Ptr-11] Photo preview – URL.createObjectURL for reliable display ---- */
function previewPhoto(input) {
    var img = document.getElementById('photoPreview');
    var ph  = document.getElementById('photoPlaceholder');

    /* Revoke any previously created object URL to free memory */
    if (img && img._objectUrl) {
        URL.revokeObjectURL(img._objectUrl);
        img._objectUrl = null;
    }

    if (!input.files || !input.files[0]) return;
    var file = input.files[0];

    /* [Ptr-11] Max 500 KB */
    if (file.size > 500 * 1024) {
        alert('Photo file size must not exceed 500 KB. Please compress and re-upload.');
        input.value = ''; return;
    }

    /* Type check – also accept by extension in case browser sets wrong MIME */
    var allowed = ['image/jpeg', 'image/jpg', 'image/png'];
    var ext = file.name.split('.').pop().toLowerCase();
    if (allowed.indexOf(file.type) === -1 && ['jpg','jpeg','png'].indexOf(ext) === -1) {
        alert('Only .jpg, .jpeg or .png files are allowed for the photograph.');
        input.value = ''; return;
    }

    if (!img) { console.warn('previewPhoto: #photoPreview not found'); return; }

    /* Use createObjectURL – synchronous, no FileReader async issues */
    var reader = new FileReader();

    reader.onload = function (e) {
        img.src = e.target.result;
        if (ph) ph.style.display = 'none';
        img.style.display = 'block';
    };

    reader.onerror = function () {
        alert('Photo could not be loaded. The file may be corrupted. Please try another image.');
        input.value = '';
        img.src = '';
        img.style.display = 'none';
        if (ph) ph.style.display = 'block';
    };

    // Read the file as a data URL string
    reader.readAsDataURL(file);
}

/* ---- Inline field validators ---- */
/* NOTE: do NOT call field.focus() inside an onblur handler — focusing the
   same field that just blurred re-triggers onblur again on many browsers,
   creating an alert/focus loop that locks the user out of the page.
   These inline validators only warn; the authoritative check + focus
   happens once in submitCoordForm(). */
function validateEmail(field) {
    var re = /^[a-zA-Z0-9._%+\-]+@[a-zA-Z0-9.\-]+\.[a-zA-Z]{2,}$/;
    if (field.value.trim() !== '' && !re.test(field.value.trim())) {
        alert('Please enter a valid Email ID.');
        return false;
    }
    return true;
}
function validateMobile(field) {
    var v = (field.value || '').replace(/[^\d]/g, '');
    field.value = v; /* strip any non-digits that slipped through */
    if (v !== '' && v.length !== 10) {
        alert('Mobile number must be exactly 10 digits.');
        return false;
    }
    return true;
}
function validatePincode(field) {
    var v = field.value.trim();
    if (v !== '' && (!/^\d{6}$/.test(v))) {
        alert('Pincode must be exactly 6 digits.');
        return false;
    }
    return true;
}

/* ---- Utility ---- */
function trim(s) { return (s) ? s.replace(/^\s+|\s+$/g, '') : ''; }
function alphaWithApostr(v) { return /^[a-zA-Z' ]+$/.test(v); }
function checkContact(v) { return /^\d{10}$/.test(v); }
function checkEmailAddress(field) {
    var re = /^[a-zA-Z0-9._%+\-]+@[a-zA-Z0-9.\-]+\.[a-zA-Z]{2,}$/;
    return re.test(field.value.trim());
}
function checkpincode() { validatePincode(document.getElementById('pincode')); }
function checkmobile()  { validateMobile(document.getElementById('mobile')); }

/* [Experience Date] Read the hidden date value for a date dropdown set */
function getMonthYearValue(fieldId) {
    var hid = document.getElementById(fieldId);
    return hid ? hid.value : '';
}

/* [Experience Date] Set DD/MM/YYYY (or Till Date) into dropdowns */
function setMonthYearDropdowns(fieldId, dateValue) {
    var selD = document.getElementById(fieldId + '_dd');
    var selM = document.getElementById(fieldId + '_mm');
    var selY = document.getElementById(fieldId + '_yy');
    var hid  = document.getElementById(fieldId);

    if (selD) selD.value = '';
    if (selM) selM.value = '';
    if (selY) selY.value = '';
    if (hid)  hid.value  = '';

    if (!dateValue) return;

    if (/^till\s*date$/i.test(dateValue)) {
        var chk = document.getElementById('em_tilldate');
        if (chk) chk.checked = true;
        var now = new Date();
        if (selD) selD.value = String(now.getDate()).padStart(2,'0');
        if (selM) selM.value = String(now.getMonth()+1).padStart(2,'0');
        if (selY) selY.value = String(now.getFullYear());
        if (hid) {
    hid.value = String(now.getDate()).padStart(2, '0') + '/' +
                String(now.getMonth() + 1).padStart(2, '0') + '/' +
                now.getFullYear();
}
        if (selD) selD.disabled = true;
        if (selM) selM.disabled = true;
        if (selY) selY.disabled = true;
        return;
    }

    var parts = dateValue.split('/');
    if (parts.length === 3) {
        if (fieldId === 'em_todate') {
            var till = document.getElementById('em_tilldate');
            if (till) till.checked = false;
        }
        if (selD) { selD.disabled = false; selD.value = parts[0]; }
        if (selM) { selM.disabled = false; selM.value = parts[1]; }
        if (selY) { selY.disabled = false; selY.value = parts[2]; }
        if (hid) hid.value = dateValue;
    } else if (parts.length === 2) {
        /* Backward compatibility with existing MM/YYYY records */
        if (selM) selM.value = parts[0];
        if (selY) selY.value = parts[1];
        if (hid) hid.value = '01/' + parts[0] + '/' + parts[1];
    }
}

/* Parse DD/MM/YYYY to sortable YYYYMMDD integer */
function toYYYYMM(mmYYYY) {
    if (!mmYYYY) return null;
    if (/till\s*date/i.test(mmYYYY)) {
        var n = new Date();
        return n.getFullYear()*10000 + (n.getMonth()+1)*100 + n.getDate();
    }
    var p = mmYYYY.split('/');
    if (p.length === 3 && !isNaN(p[0]) && !isNaN(p[1]) && !isNaN(p[2])) {
        return parseInt(p[2],10)*10000 + parseInt(p[1],10)*100 + parseInt(p[0],10);
    }
    if (p.length === 2 && !isNaN(p[0]) && !isNaN(p[1])) {
        return parseInt(p[1],10)*10000 + parseInt(p[0],10)*100 + 1;
    }
    return null;
}

/* Convert a DD/MM/YYYY value into a Date object */
function parseExpDate(value) {
    if (!value) return null;
    if (/till\s*date/i.test(value)) return new Date();
    var p = value.split('/');
    if (p.length !== 3) return null;
    var d = parseInt(p[0],10), m = parseInt(p[1],10)-1, y = parseInt(p[2],10);
    if (isNaN(d) || isNaN(m) || isNaN(y)) return null;
    var dt = new Date(y,m,d);
    if (dt.getFullYear() !== y || dt.getMonth() !== m || dt.getDate() !== d) return null;
    return dt;
}

/* Calculate calendar duration as completed years + remaining months */
function calculateExpDuration(fromValue, toValue) {
    var from = parseExpDate(fromValue);
    var to   = parseExpDate(toValue);
    if (!from || !to || from > to) return null;

    var years  = to.getFullYear() - from.getFullYear();
    var months = to.getMonth() - from.getMonth();

    if (to.getDate() < from.getDate()) {
        months--;
    }
    if (months < 0) {
        years--;
        months += 12;
    }
    if (years < 0) return null;

    return { years: years, months: months, totalMonths: years*12 + months };
}

/* [Ptr-10] Live word count for address fields */
function addressWordCount(field, maxWords) {
    if (!field) return;
    var val   = (field.value || '').replace(/^\s+|\s+$/g, '');
    var words = val === '' ? [] : val.split(/\s+/);
    if (words.length > maxWords) {
        field.value = words.slice(0, maxWords).join(' ');
        words = words.slice(0, maxWords);
    }
    var ctr = document.getElementById(field.id + '_wc');
    if (ctr) {
        ctr.textContent = words.length + ' / ' + maxWords + ' words';
        ctr.style.color = (words.length >= maxWords) ? 'red' : '#777';
    }
}

/* [Experience Date] Check experience date overlap */
function checkExpOverlap() {
    var tbody = document.getElementById('expTbody');
    if (!tbody) return '';
    var rows = tbody.getElementsByTagName('tr');
    var ranges = [];

    for (var i = 0; i < rows.length; i++) {
        var rowId  = rows[i].id.replace('expRow', '');
        var fromEl = document.getElementById('expFromdate' + rowId);
        var toEl   = document.getElementById('expTodate'   + rowId);
        if (!fromEl || !toEl) continue;

        var fromDate = parseExpDate(fromEl.value);
        var toDate   = parseExpDate(toEl.value);
        if (!fromDate || !toDate) continue;

        if (fromDate > toDate) {
            return 'Experience row ' + (i+1) + ': From Date is after To Date.';
        }

        for (var j = 0; j < ranges.length; j++) {
            if (fromDate <= ranges[j].to && toDate >= ranges[j].from) {
                return 'Experience rows ' + ranges[j].idx + ' and ' + (i+1) + ' have overlapping date ranges.';
            }
        }
        ranges.push({ from: fromDate, to: toDate, idx: i+1 });
    }
    return '';
}

/* ================================================================
   EXPERIENCE – MODAL POPUP FLOW
   ================================================================ */
var expRowCounter  = 0;
var expEditingId   = -1;   // -1 = new record, N = editing row N

/* ---- Open modal ---- */
function openExpModal(editId) {
    expEditingId = (editId === undefined || editId === null) ? -1 : parseInt(editId, 10);
    var modal = document.getElementById('expModal');
    var title = document.getElementById('expModalTitle');

    if (expEditingId > 0) {
        /* Editing existing row – pre-fill fields */
        title.textContent = 'Edit Experience Details';
        document.getElementById('em_employer').value    = getExpField('expEmployer',   expEditingId);
        document.getElementById('em_designation').value = getExpField('expDesignation',expEditingId);
        document.getElementById('em_jobprofile').value  = getExpField('expJobprofile', expEditingId);
        /* [Ptr-1] Set month+year dropdowns for From/To */
        setMonthYearDropdowns('em_fromdate', getExpField('expFromdate', expEditingId));
        setMonthYearDropdowns('em_todate',   getExpField('expTodate',   expEditingId));
        document.getElementById('em_years').value       = getExpField('expDurYears',   expEditingId);
        document.getElementById('em_months').value      = getExpField('expDurMonths',  expEditingId);
        expAutoCalcDuration();
        refreshDurationHint();
    } else {
        /* New record – clear all fields */
        title.textContent = 'Add Experience Details';
        document.getElementById('em_employer').value    = '';
        document.getElementById('em_designation').value = '';
        document.getElementById('em_jobprofile').value  = '';
        /* [Ptr-1] Reset dropdowns */
        setMonthYearDropdowns('em_fromdate', '');
        setMonthYearDropdowns('em_todate',   '');
        var tillChk = document.getElementById('em_tilldate');
        if (tillChk) { tillChk.checked = false; }
        var selDF = document.getElementById('em_fromdate_dd'); if(selDF){selDF.disabled=false; selDF.value='';}
        var selMF = document.getElementById('em_fromdate_mm'); if(selMF){selMF.disabled=false; selMF.value='';}
        var selYF = document.getElementById('em_fromdate_yy'); if(selYF){selYF.disabled=false; selYF.value='';}
        var selDT = document.getElementById('em_todate_dd'); if(selDT){selDT.disabled=false; selDT.value='';}
        var selMT = document.getElementById('em_todate_mm');   if(selMT){selMT.disabled=false; selMT.value='';}
        var selYT = document.getElementById('em_todate_yy');   if(selYT){selYT.disabled=false; selYT.value='';}
        document.getElementById('em_years').value       = '';
        document.getElementById('em_months').value      = '';
        document.getElementById('em_durationHint').style.display = 'none';
    }
    modal.classList.add('open');
    document.getElementById('em_employer').focus();
}

/* ---- Close modal ---- */
function closeExpModal() {
    document.getElementById('expModal').classList.remove('open');
    expEditingId = -1;
}

/* ---- Close on backdrop click ---- */
document.addEventListener('DOMContentLoaded', function () {
    document.getElementById('expModal').addEventListener('click', function(e) {
        if (e.target === this) closeExpModal();
    });
});

/* ---- Helper: get field value from existing hidden inputs in a row ---- */
function getExpField(name, id) {
    var el = document.getElementById(name + id);
    return el ? el.value : '';
}

/* ---- Auto-calculate duration from exact From/To dates ---- */
function expAutoCalcDuration() {
    var fromVal = getMonthYearValue('em_fromdate');
    var toVal   = getMonthYearValue('em_todate');

    var yearsEl  = document.getElementById('em_years');
    var monthsEl = document.getElementById('em_months');

    if (!yearsEl || !monthsEl) return;

    if (!fromVal || !toVal) {
        yearsEl.value = '';
        monthsEl.value = '';
        refreshDurationHint();
        return;
    }

    var duration = calculateExpDuration(fromVal, toVal);
    if (!duration) {
        yearsEl.value = '';
        monthsEl.value = '';
        refreshDurationHint();
        return;
    }

    yearsEl.value  = duration.years;
    monthsEl.value = duration.months;
    refreshDurationHint();
}

function refreshDurationHint() {
    var y = parseInt(document.getElementById('em_years').value  || 0, 10);
    var m = parseInt(document.getElementById('em_months').value || 0, 10);
    var hint = document.getElementById('em_durationHint');

    if (!isNaN(y) && !isNaN(m) && (y > 0 || m > 0)) {
        hint.textContent = 'Duration: ' + y + ' year(s) and ' + m +
                           ' month(s) = ' + ((y*12)+m) + ' months';
        hint.style.display = 'block';
    } else {
        hint.style.display = 'none';
    }
}

/* Duration is date-driven and cannot be manually edited. */
function syncExpTotal() {
    expAutoCalcDuration();
}

/* ---- [Ptr-6] Validate & Save modal – all fields mandatory ---- */
function saveExpRecord() {
    var employer    = document.getElementById('em_employer').value.trim();
    /* [Ptr-1] Read from hidden aggregator */
    var fromdate    = getMonthYearValue('em_fromdate');
    var todate      = getMonthYearValue('em_todate');
    var designation = document.getElementById('em_designation').value.trim();
    var jobprofile  = document.getElementById('em_jobprofile').value.trim();
    var years       = document.getElementById('em_years').value.trim();
    var months      = document.getElementById('em_months').value.trim();

    /* [Ptr-6] All fields mandatory */
    if (!employer)    { alert('Please enter Employer Name & Address.');          document.getElementById('em_employer').focus();    return; }
    if (!designation) { alert('Please enter Designation.');                       document.getElementById('em_designation').focus(); return; }
    if (!jobprofile)  { alert('Please enter Job Profile / Nature of Duties.');    document.getElementById('em_jobprofile').focus();  return; }
    if (!fromdate)    { alert('Please select a From Date (Month and Year).');     document.getElementById('em_fromdate_mm') && document.getElementById('em_fromdate_mm').focus(); return; }
    if (!todate)      { alert('Please select a To Date (Month and Year) or check Till Date.'); document.getElementById('em_todate_mm') && document.getElementById('em_todate_mm').focus(); return; }
    /* Duration is always calculated from the selected dates. */
    var calculatedDuration = calculateExpDuration(fromdate, todate);
    if (!calculatedDuration) {
        alert('Unable to calculate duration. Please verify the From Date and To Date.');
        return;
    }
    years  = String(calculatedDuration.years);
    months = String(calculatedDuration.months);

    /* From/To must not be in the future and From cannot be after To. */
    var nowDate = new Date();
    var fromDateObj = parseExpDate(fromdate);
    var toDateObj   = parseExpDate(todate);
    if (!fromDateObj || !toDateObj) {
        alert('Please select valid From Date and To Date.'); return;
    }
    if (fromDateObj > nowDate) {
        alert('From Date cannot be a future date.'); return;
    }
    if (toDateObj > nowDate) {
        alert('To Date cannot be a future date.'); return;
    }
    if (fromDateObj > toDateObj) {
        alert('From Date cannot be after To Date. Please correct.'); return;
    }

    if (expEditingId > 0) {
        updateExpRowData(expEditingId, employer, designation, jobprofile, fromdate, todate, years, months);
    } else {
        insertExpRow(employer, designation, jobprofile, fromdate, todate, years, months);
    }

    updateExpRowList();
    calcTotalExp();
    closeExpModal();
}

/* ---- Insert a brand-new row into the table ---- */
function insertExpRow(employer, designation, jobprofile, fromdate, todate, years, months) {
    expRowCounter++;
    var n     = expRowCounter;
    var tbody = document.getElementById('expTbody');
    var rowCount = tbody.getElementsByTagName('tr').length + 1;

    var tr  = document.createElement('tr');
    tr.id   = 'expRow' + n;

    /* Serial No */
    var tdNo = document.createElement('td');
    tdNo.style.textAlign = 'center'; tdNo.style.fontWeight = 'bold';
    tdNo.id = 'expSerial' + n;
    tdNo.textContent = rowCount;
    tr.appendChild(tdNo);

    /* Hidden data inputs + visible text per column */
    function makeCell(fieldName, val, isArea) {
        var td = document.createElement('td');
        var hidden = document.createElement('input');
        hidden.type = 'hidden';
        hidden.name = fieldName + n;
        hidden.id   = fieldName + n;
        hidden.value = val;
        td.appendChild(hidden);
        var disp = document.createElement('div');
        disp.id  = fieldName + n + '_disp';
        disp.style.fontSize    = '11px';
        disp.style.lineHeight  = '1.5';
        disp.style.whiteSpace  = 'pre-wrap';
        disp.style.wordBreak   = 'break-word';
        disp.textContent       = val || '—';
        td.appendChild(disp);
        return td;
    }

    tr.appendChild(makeCell('expEmployer',    employer));
    tr.appendChild(makeCell('expDesignation', designation));
    tr.appendChild(makeCell('expJobprofile',  jobprofile));
    tr.appendChild(makeCell('expFromdate',    fromdate));
    tr.appendChild(makeCell('expTodate',      todate));
    tr.appendChild(makeCell('expDurYears',    years));
    tr.appendChild(makeCell('expDurMonths',   months));

    /* Action cell */
    var tdAct = document.createElement('td');
    tdAct.style.textAlign    = 'center';
    tdAct.style.verticalAlign = 'middle';
    tdAct.style.whiteSpace   = 'nowrap';

    var editBtn = document.createElement('a');
    editBtn.href = '#';
    editBtn.className = 'edit';
    editBtn.title = 'Edit';
    editBtn.setAttribute('data-id', n);
    editBtn.innerHTML = '<i class="fa fa-edit fa-lg" aria-hidden="true"></i>';
    editBtn.addEventListener('click', function(e) {
        e.preventDefault();
        openExpModal(parseInt(this.getAttribute('data-id'), 10));
    });

    var delBtn = document.createElement('a');
    delBtn.href = '#';
    delBtn.className = 'cl_icon';
    delBtn.title = 'Delete';
    delBtn.setAttribute('data-rowid', 'expRow' + n);
    delBtn.innerHTML = '<i class="fa fa-close fa-lg" aria-hidden="true"></i>';
    delBtn.addEventListener('click', function(e) {
        e.preventDefault();
        deleteExpRow(this.getAttribute('data-rowid'));
    });

    tdAct.appendChild(editBtn);
    tdAct.appendChild(document.createTextNode('\u00a0'));
    tdAct.appendChild(delBtn);
    tr.appendChild(tdAct);

    tbody.appendChild(tr);
    refreshSerialNumbers();
}

/* ---- Update existing row data ---- */
function updateExpRowData(n, employer, designation, jobprofile, fromdate, todate, years, months) {
    function setField(fieldName, val) {
        var hidden = document.getElementById(fieldName + n);
        if (hidden) hidden.value = val;
        var disp = document.getElementById(fieldName + n + '_disp');
        if (disp) disp.textContent = val || '—';
    }
    setField('expEmployer',    employer);
    setField('expDesignation', designation);
    setField('expJobprofile',  jobprofile);
    setField('expFromdate',    fromdate);
    setField('expTodate',      todate);
    setField('expDurYears',    years);
    setField('expDurMonths',   months);
}

/* ---- Delete a row ---- */
function deleteExpRow(rowId) {
    if (confirm('This will delete the experience record.\nDo you wish to continue?')) {
        var row = document.getElementById(rowId);
        if (row) row.parentNode.removeChild(row);
        updateExpRowList();
        calcTotalExp();
        refreshSerialNumbers();
    }
}

/* ---- Re-number serial column after insert/delete ---- */
function refreshSerialNumbers() {
    var tbody = document.getElementById('expTbody');
    var rows  = tbody.getElementsByTagName('tr');
    for (var i = 0; i < rows.length; i++) {
        var rowId = rows[i].id.replace('expRow', '');
        var serial = document.getElementById('expSerial' + rowId);
        if (serial) serial.textContent = (i + 1);
    }
}

/* ---- Keep hidden expRowList in sync ---- */
function updateExpRowList() {
    var tbody = document.getElementById('expTbody');
    var rows  = tbody.getElementsByTagName('tr');
    var ids   = [];
    for (var i = 0; i < rows.length; i++) {
        ids.push(rows[i].id.replace('expRow', ''));
    }
    document.getElementById('expRowList').value = ids.join(',');
}

/* ---- Auto-calculate total experience ---- */
function monthsToWords(n) {
    if (n === 0) return 'Zero';
    var ones = ['','One','Two','Three','Four','Five','Six','Seven','Eight','Nine',
                'Ten','Eleven','Twelve','Thirteen','Fourteen','Fifteen','Sixteen',
                'Seventeen','Eighteen','Nineteen'];
    var tens = ['','','Twenty','Thirty','Forty','Fifty','Sixty','Seventy','Eighty','Ninety'];
    var result = '';
    if (n >= 100) {
        result += ones[Math.floor(n/100)] + ' Hundred';
        n = n % 100;
        if (n > 0) result += ' and ';
    }
    if (n >= 20) {
        result += tens[Math.floor(n/10)];
        if (n % 10 > 0) result += ' ' + ones[n % 10];
    } else if (n > 0) {
        result += ones[n];
    }
    return result + ' Months';
}

function calcTotalExp() {
    var tbody  = document.getElementById('expTbody');
    var rows   = tbody.getElementsByTagName('tr');
    var totalM = 0;
    for (var i = 0; i < rows.length; i++) {
        var rowId = rows[i].id.replace('expRow', '');
        var yEl   = document.getElementById('expDurYears'  + rowId);
        var mEl   = document.getElementById('expDurMonths' + rowId);
        var y = (yEl && yEl.value !== '' && !isNaN(yEl.value)) ? parseInt(yEl.value, 10) : 0;
        var m = (mEl && mEl.value !== '' && !isNaN(mEl.value)) ? parseInt(mEl.value, 10) : 0;
        totalM += (y * 12) + m;
    }
    /* Update Section 6 fields */
    var figEl  = document.getElementById('totalExpMonthsFig');
    var wordEl = document.getElementById('totalExpMonthsWord');
    if (figEl)  figEl.value  = totalM > 0 ? String(totalM) : '';
    if (wordEl) wordEl.value = totalM > 0 ? monthsToWords(totalM) : '';
    /* Update inline display panel */
    var panel = document.getElementById('expTotalDisplay');
    var span  = document.getElementById('expTotalText');
    if (panel && span) {
        if (totalM > 0) {
            var dispYrs  = Math.floor(totalM / 12);
            var dispMths = totalM % 12;
            span.textContent = dispYrs + ' year(s) ' + dispMths + ' month(s)  =  ' + totalM + ' months  (' + monthsToWords(totalM) + ')';
            panel.style.display = 'block';
        } else {
            panel.style.display = 'none';
        }
    }
}

/* ---- Reset Form ---- */
function resetCoordForm() {
    if (confirm('This will clear all entered data. Continue?')) {
        document.otherForm.reset();
        // clear experience rows
        document.getElementById('expTbody').innerHTML = '';
        document.getElementById('expRowList').value   = '';
        expRowCounter = 0;
        var panel = document.getElementById('expTotalDisplay');
        if (panel) panel.style.display = 'none';
        // reset photo preview
        var img = document.getElementById('photoPreview');
        if (img) { img.src = ''; img.style.display = 'none'; }
        var ph = document.getElementById('photoPlaceholder');
        if (ph) ph.style.display = 'block';
        // reset DOB dropdowns
        clearDobDropdowns();
    }
}

/* ================================================================
   [Ptr-5] ACADEMIC QUALIFICATIONS – DYNAMIC ROWS
   ================================================================ */
var eduRowCounter = 0;
var eduQualUsed   = {};
var EDU_QUALIFICATIONS = ['Graduation', 'Post Graduation', 'Any Other'];
var MONTH_NAMES_EDU = ['January','February','March','April','May','June',
                       'July','August','September','October','November','December'];

function addEduRow() {
    eduRowCounter++;
    var n      = eduRowCounter;
    var tbody  = document.getElementById('eduTbody');
    if (!tbody) return;

    var tr = document.createElement('tr');
    tr.id  = 'eduRow' + n;

    /* Qualification dropdown */
    var tdQ = document.createElement('td');
    tdQ.style.cssText = 'font-weight:bold;text-align:center;background:#f5f5f5;color:#255379;';
    var selQ = document.createElement('select');
    selQ.id = 'eduQual' + n;
    selQ.name = 'eduQualification';
    selQ.className = 'form_control';
    selQ.style.fontWeight = 'bold';
    var bO = document.createElement('option'); bO.value=''; bO.textContent='-- Select --';
    selQ.appendChild(bO);
    EDU_QUALIFICATIONS.forEach(function(q) {
        var opt = document.createElement('option');
        opt.value = q; opt.textContent = q;
        if ((q==='Graduation'||q==='Post Graduation') && eduQualUsed[q]) opt.disabled = true;
        selQ.appendChild(opt);
    });
    selQ.addEventListener('change', function() {
        var prev = selQ.getAttribute('data-prev') || '';
        var next = selQ.value;
        if (prev && prev !== 'Any Other') delete eduQualUsed[prev];
        if (next && next !== 'Any Other') eduQualUsed[next] = true;
        selQ.setAttribute('data-prev', next);
        refreshEduQualDropdowns();
    });
    tdQ.appendChild(selQ);
    tr.appendChild(tdQ);

    /* Examination * */
    tr.appendChild(makeEduCellInline('eduExamination', n, 200, true));
    /* Subjects */
    tr.appendChild(makeEduCellInline('eduSubjects', n, 200, false));

    /* [Ptr-3] Year of Passing dropdown */
    var tdY = document.createElement('td');
    var selY = document.createElement('select');
    selY.name = 'eduPassyear';
    selY.id   = 'eduPassyear' + n;
    selY.className = 'form_control';
    selY.style.cssText = 'width:100%;box-sizing:border-box;padding:3px 5px;border:1px solid #ccc;border-radius:2px;font-size:11px;height:28px;';
    var byY = document.createElement('option'); byY.value=''; byY.textContent='-- Year --'; selY.appendChild(byY);
    var curYr = new Date().getFullYear();  /* [Ptr-4] */
    for (var yy = curYr; yy >= 1950; yy--) {
        var oy = document.createElement('option'); oy.value=yy; oy.textContent=yy; selY.appendChild(oy);
    }
    tdY.appendChild(selY);
    tr.appendChild(tdY);

    /* University * */
    tr.appendChild(makeEduCellInline('eduUniversity', n, 300, true));
    /* Percentage * */
    tr.appendChild(makeEduCellInline('eduPercentage', n, 10, true));
    /* Division */
    tr.appendChild(makeEduCellInline('eduDivision', n, 50, false));

    /* Delete */
    var tdD = document.createElement('td');
    tdD.style.cssText = 'text-align:center;vertical-align:middle;';
    var da = document.createElement('a');
    da.href = '#'; da.className = 'cl_icon'; da.title = 'Delete';
    da.innerHTML = '<i class="fa fa-close fa-lg"></i>';
    da.addEventListener('click', function(e) {
        e.preventDefault();
        deleteEduRow('eduRow' + n, selQ.value);
    });
    tdD.appendChild(da);
    tr.appendChild(tdD);
    tbody.appendChild(tr);
}

function makeEduCellInline(name, n, maxlen, mandatory) {
    var td = document.createElement('td');
    var inp = document.createElement('input');
    inp.type = 'text'; inp.name = name; inp.id = name + n;
    inp.maxLength = maxlen; inp.className = 'form_control';
    inp.style.cssText = 'width:100%;box-sizing:border-box;padding:3px 5px;border:1px solid '+(mandatory?'#c00':'#ccc')+';border-radius:2px;font-size:11px;height:28px;';
    /* Fix 4: reset red border to normal when user types a value */
    if (mandatory) {
        inp.addEventListener('input', function () {
            inp.style.borderColor = inp.value.trim() !== '' ? '#ccc' : '#c00';
        });
    }
    /* Fix 3: percentage field – accept numbers and dot only */
    if (name === 'eduPercentage') {
        inp.setAttribute('inputmode', 'decimal');
        inp.addEventListener('keypress', function (e) {
            var ch = String.fromCharCode(e.which || e.keyCode);
            if (!/[\d.]/.test(ch)) { e.preventDefault(); }
        });
        inp.addEventListener('input', function () {
            inp.value = inp.value.replace(/[^\d.]/g, '');
        });
    }
    td.appendChild(inp);
    if (mandatory) {
        var sp = document.createElement('span');
        sp.style.cssText = 'font-size:9px;color:red;'; sp.textContent = ' *'; td.appendChild(sp);
    }
    return td;
}

function deleteEduRow(rowId, qual) {
    if (confirm('Delete this qualification row?')) {
        var row = document.getElementById(rowId);
        if (row) row.parentNode.removeChild(row);
        if (qual && qual !== 'Any Other') delete eduQualUsed[qual];
        refreshEduQualDropdowns();
    }
}

function refreshEduQualDropdowns() {
    var tbody = document.getElementById('eduTbody');
    if (!tbody) return;
    var rows = tbody.getElementsByTagName('tr');
    for (var i = 0; i < rows.length; i++) {
        var rId = rows[i].id.replace('eduRow','');
        var sel = document.getElementById('eduQual' + rId);
        if (!sel) continue;
        var cur = sel.value;
        for (var j = 0; j < sel.options.length; j++) {
            var op = sel.options[j];
            if (!op.value || op.value==='Any Other') { op.disabled=false; }
            else { op.disabled = (eduQualUsed[op.value] && op.value !== cur); }
        }
    }
}

/* ================================================================
   [Ptr-1] MONTH+YEAR DROPDOWN BUILDERS (also in external JS; JSP
   inline version needed because DOMContentLoaded fires here first)
   ================================================================ */
function buildMonthYearDropdowns(containerId, fieldId, allowTillDate) {
    var wrap = document.getElementById(containerId);
    if (!wrap) return;

    var now = new Date();
    var curDD = now.getDate();
    var curMM = now.getMonth() + 1;
    var curYYYY = now.getFullYear();

    /* Day dropdown */
    var selD = document.createElement('select');
    selD.id = fieldId + '_dd';
    selD.className = 'exp-date-sel';
    selD.style.cssText = 'width:30%;padding:5px;border:1px solid #ccc;border-radius:3px;font-size:12px;height:32px;';
    var bd = document.createElement('option');
    bd.value = ''; bd.textContent = '-- Date --';
    selD.appendChild(bd);
    for (var d=1; d<=31; d++) {
        var od = document.createElement('option');
        od.value = (d<10 ? '0' : '') + d;
        od.textContent = d;
        selD.appendChild(od);
    }

    /* Month dropdown */
    var selM = document.createElement('select');
    selM.id = fieldId + '_mm';
    selM.className = 'exp-date-sel';
    selM.style.cssText = 'width:32%;padding:5px;border:1px solid #ccc;border-radius:3px;font-size:12px;height:32px;';
    var bm = document.createElement('option');
    bm.value=''; bm.textContent='-- Month --';
    selM.appendChild(bm);
    var MN = ['January','February','March','April','May','June',
              'July','August','September','October','November','December'];
    for (var m=1; m<=12; m++) {
        var om=document.createElement('option');
        om.value=(m<10?'0':'')+m;
        om.textContent=MN[m-1];
        selM.appendChild(om);
    }

    /* Year dropdown */
    var selY = document.createElement('select');
    selY.id = fieldId + '_yy';
    selY.className = 'exp-date-sel';
    selY.style.cssText = 'width:30%;padding:5px;border:1px solid #ccc;border-radius:3px;font-size:12px;height:32px;';
    var by = document.createElement('option');
    by.value=''; by.textContent='-- Year --';
    selY.appendChild(by);
    for (var y=curYYYY; y>=1950; y--) {
        var oy=document.createElement('option');
        oy.value=y; oy.textContent=y;
        selY.appendChild(oy);
    }

    var hidden = document.createElement('input');
    hidden.type='hidden';
    hidden.id=fieldId;

    function syncH() {
        var dd=selD.value, mm=selM.value, yy=selY.value;

        if (dd && mm && yy) {
            var selected = new Date(parseInt(yy,10), parseInt(mm,10)-1, parseInt(dd,10));

            /* Reject impossible dates such as 31/02/2026. */
            if (selected.getFullYear() !== parseInt(yy,10) ||
                selected.getMonth() !== parseInt(mm,10)-1 ||
                selected.getDate() !== parseInt(dd,10)) {
                alert('Please select a valid date.');
                selD.value='';
                hidden.value='';
                expAutoCalcDuration();
                return;
            }

            /* No future dates. */
            var today = new Date();
            today.setHours(23,59,59,999);
            if (selected > today) {
                alert('Future dates are not allowed.');
                selD.value='';
                selM.value='';
                selY.value='';
                hidden.value='';
                expAutoCalcDuration();
                return;
            }

            hidden.value = dd + '/' + mm + '/' + yy;
        } else {
            hidden.value = '';
        }

        if (typeof expAutoCalcDuration === 'function') expAutoCalcDuration();
    }

    selD.addEventListener('change',syncH);
    selM.addEventListener('change',syncH);
    selY.addEventListener('change',syncH);

    wrap.innerHTML='';
    var row=document.createElement('div');
    row.style.cssText='display:flex;flex-wrap:wrap;align-items:center;gap:4px;';
    row.appendChild(selD);
    row.appendChild(selM);
    row.appendChild(selY);
    wrap.appendChild(row);
    wrap.appendChild(hidden);

    if (allowTillDate) {
        var lbl=document.createElement('label');
        lbl.style.cssText='font-size:12px;margin-top:4px;display:inline-flex;align-items:center;gap:4px;cursor:pointer;';
        var chk=document.createElement('input');
        chk.type='checkbox';
        chk.id='em_tilldate';

        chk.addEventListener('change',function(){
            if (chk.checked) {
                selD.value=(curDD<10?'0':'')+curDD;
                selM.value=(curMM<10?'0':'')+curMM;
                selY.value=curYYYY;
                selD.disabled=true;
                selM.disabled=true;
                selY.disabled=true;
                hidden.value = (curDD<10?'0':'') + curDD + '/' +
                   (curMM<10?'0':'') + curMM + '/' +
                   curYYYY;
            } else {
                selD.disabled=false;
                selM.disabled=false;
                selY.disabled=false;
                selD.value='';
                selM.value='';
                selY.value='';
                hidden.value='';
            }
            if (typeof expAutoCalcDuration === 'function') expAutoCalcDuration();
        });

        lbl.appendChild(chk);
        lbl.appendChild(document.createTextNode(' Till Date'));
        wrap.appendChild(lbl);
    }
}


/* ================================================================
   Main Submit Validation
   ================================================================ */
var _coordFormSubmitting = false; /* re-entrancy guard: blocks double-click / double-call */

function submitCoordForm() {
    /* Prevent a second invocation (e.g. rapid double-click on Submit) from
       running validation again while the first alert is still on screen –
       that is what produces the "alert keeps coming back / page stuck" effect. */
    if (_coordFormSubmitting) { return false; }
    _coordFormSubmitting = true;

    var result;
    try {
        result = _doSubmitCoordForm();
    } catch (err) {
        console.error('submitCoordForm error:', err);
        alert('An unexpected error occurred while validating the form. Please try again.');
        result = false;
    }

    /* Only keep the guard up if we're genuinely submitting (result === true).
       On any validation failure, release the guard immediately so the user
       can fix the field and click Submit again right away. */
    if (result !== true) {
        _coordFormSubmitting = false;
    }
    return result;
}

function _doSubmitCoordForm() {
    var frm = document.otherForm;

    /* Section 1: First Name */
    if (trim(frm.firstname.value) === '') {
        alert('Please enter your First Name.'); frm.firstname.focus(); return false;
    }
    if (!alphaWithApostr(frm.firstname.value)) {
        alert('First Name must contain only alphabets and apostrophe.'); frm.firstname.focus(); return false;
    }
    if (frm.middlename.value !== '' && !alphaWithApostr(frm.middlename.value)) {
        alert('Middle Name must contain only alphabets and apostrophe.'); frm.middlename.focus(); return false;
    }
    if (trim(frm.surname.value) === '') {
        alert('Please enter your Last Name.'); frm.surname.focus(); return false;
    }
    if (!alphaWithApostr(frm.surname.value)) {
        alert('Surname must contain only alphabets and apostrophe.'); frm.surname.focus(); return false;
    }

    /* Section 2: Father's Name */
    if (trim(frm.firstnamef.value) === '') {
        alert("Please enter your Father's First Name."); frm.firstnamef.focus(); return false;
    }
    if (!alphaWithApostr(frm.firstnamef.value)) {
        alert("Father's First Name must contain only alphabets and apostrophe."); frm.firstnamef.focus(); return false;
    }
    if (frm.middlenamef.value !== '' && !alphaWithApostr(frm.middlenamef.value)) {
        alert("Father's Middle Name must contain only alphabets and apostrophe."); frm.middlenamef.focus(); return false;
    }

    /* Section 3: Sex */
    var genderOK = false;
    var gRadios  = document.getElementsByName('gender');
    for (var i = 0; i < gRadios.length; i++) { if (gRadios[i].checked) { genderOK = true; break; } }
    if (!genderOK) { alert('Please select Sex.'); return false; }

    /* Section 4: Category */
    if (frm.category.value === '') {
        alert('Please select Category.'); frm.category.focus(); return false;
    }

    /* Section 5: DOB [Ptr-8][Ptr-4] */
    var dobVal = trim(frm.dob.value);
    var dobFocusEl = document.getElementById('dobDay'); /* visible element to focus, not the hidden field */
    if (dobVal === '') {
        alert('Please select Date of Birth.'); if (dobFocusEl) dobFocusEl.focus(); return false;
    }
    if (!/^\d{2}-\d{2}-\d{4}$/.test(dobVal)) {
        alert('Date of Birth must be in DD-MM-YYYY format.'); if (dobFocusEl) dobFocusEl.focus(); return false;
    }
    var dobParts = dobVal.split('-');
    var dob      = new Date(parseInt(dobParts[2]), parseInt(dobParts[1]) - 1, parseInt(dobParts[0]));
    /* [Ptr-4] no future DOB */
    if (dob > new Date()) {
        alert('Date of Birth cannot be a future date.'); if (dobFocusEl) dobFocusEl.focus(); return false;
    }
    var cutoff   = new Date(2026, 5, 30);
    var ageYears = (cutoff - dob) / (1000 * 60 * 60 * 24 * 365.25);
    if (ageYears > 60) {
        alert('Candidate must not be more than 60 years of age as on 31/08/2026.');
        if (dobFocusEl) dobFocusEl.focus(); return false;
    }
    if (ageYears < 18) {
        alert('Candidate must be at least 18 years of age.');
        if (dobFocusEl) dobFocusEl.focus(); return false;
    }

    /* Section 6: Experience */
    var expFig = trim(frm.totalExpMonthsFig.value); 

if (expFig !== '' && isNaN(expFig)) { 
    alert('Total Experience (in figures) must be a numeric value.'); 
    return false; 
} 

if (expFig !== '') { 
    var expNum = parseInt(expFig, 10); 
    if (expNum < 168) { 
        alert('Your total calculated experience is less than the minimum required 168 months (14 years).\nPlease verify the individual experience entries you filled above.'); 
        return false; 
    } 
}


    /* Section 7: Experience rows – all mandatory [Ptr-6] */
    var expRows = document.getElementById('expTbody').getElementsByTagName('tr');
    if (expRows.length === 0) {
        alert('Please add at least one Experience record in Section 6.'); return false;
    }
    var expListVal = document.getElementById('expRowList').value;
    if (expListVal !== '') {
        var expIds = expListVal.split(',');
        for (var ei = 0; ei < expIds.length; ei++) {
            var eid = expIds[ei];
            var empEl   = document.getElementById('expEmployer'    + eid);
            var desigEl = document.getElementById('expDesignation' + eid);
            var jobEl   = document.getElementById('expJobprofile'  + eid);
            var fromEl2 = document.getElementById('expFromdate'    + eid);
            var toEl2   = document.getElementById('expTodate'      + eid);
            var yrsEl   = document.getElementById('expDurYears'    + eid);
            var mthsEl  = document.getElementById('expDurMonths'   + eid);
            var rn = ei + 1;
            if (!empEl   || trim(empEl.value)   === '') { alert('Experience row ' + rn + ': Employer Name & Address is required.');  return false; }
            if (!desigEl || trim(desigEl.value) === '') { alert('Experience row ' + rn + ': Designation is required.');              return false; }
            if (!jobEl   || trim(jobEl.value)   === '') { alert('Experience row ' + rn + ': Job Profile is required.');              return false; }
            if (!fromEl2 || trim(fromEl2.value) === '') { alert('Experience row ' + rn + ': From Date is required.');                return false; }
            if (!toEl2   || trim(toEl2.value)   === '') { alert('Experience row ' + rn + ': To Date is required.');                  return false; }
            if (!yrsEl   || trim(yrsEl.value)   === '') { alert('Experience row ' + rn + ': Duration Years is required.');           return false; }
            if (!mthsEl  || trim(mthsEl.value)  === '') { alert('Experience row ' + rn + ': Duration Months is required.');          return false; }
        }
    }

    /* [Ptr-8] Experience date overlap check */
    var expOverlapErr = checkExpOverlap();
    if (expOverlapErr) { alert(expOverlapErr); return false; }

    /* Section 8: Education [Ptr-7] */
    var eduTbodyEl = document.getElementById('eduTbody');
    if (!eduTbodyEl || eduTbodyEl.getElementsByTagName('tr').length === 0) {
        alert('Please add at least one Academic Qualification in Section 7.'); return false;
    }
    var eduRows2 = eduTbodyEl.getElementsByTagName('tr');
    var hasGrad2 = false;
    for (var ri = 0; ri < eduRows2.length; ri++) {
        var rId2  = eduRows2[ri].id.replace('eduRow', '');
        var qSel2 = document.getElementById('eduQual' + rId2);
        if (!qSel2 || !qSel2.value) { alert('Education row ' + (ri+1) + ': Please select the Qualification.'); return false; }
        if (qSel2.value === 'Graduation') hasGrad2 = true;
        /* [Ptr-7] Graduation mandatory fields */
        if (qSel2.value === 'Graduation') {
            var examEl2 = document.getElementById('eduExamination' + rId2);
            var univEl2 = document.getElementById('eduUniversity'  + rId2);
            var pctEl2  = document.getElementById('eduPercentage'  + rId2);
            var yrEl2   = document.getElementById('eduPassyear'    + rId2);
            if (!examEl2 || trim(examEl2.value) === '') { alert('Graduation row: Examination / Degree Name is required.'); examEl2 && examEl2.focus(); return false; }
            if (!univEl2 || trim(univEl2.value) === '') { alert('Graduation row: University / Institute is required.');    univEl2 && univEl2.focus(); return false; }
            if (!pctEl2  || trim(pctEl2.value)  === '') { alert('Graduation row: Percentage of Marks is required.');      pctEl2  && pctEl2.focus();  return false; }
            if (!yrEl2   || trim(yrEl2.value)   === '') { alert('Graduation row: Year of Passing is required.');          yrEl2   && yrEl2.focus();   return false; }
        }
        /* [Ptr-4] Passing year must not be future */
        var pyEl = document.getElementById('eduPassyear' + rId2);
        if (pyEl && pyEl.value && parseInt(pyEl.value) > new Date().getFullYear()) {
            alert('Education row ' + (ri+1) + ': Year of Passing cannot be a future year.'); return false;
        }
    }
    if (!hasGrad2) { alert('Please add a Graduation qualification in Section 7.'); return false; }

    /* Section 9a: Postal Address [Ptr-8][Ptr-10] */
    if (trim(frm.apartment.value) === '') {
        alert('Please enter Address Line 1.'); frm.apartment.focus(); return false;
    }
    if (trim(frm.locality.value) === '') {
        alert('Please enter Locality / Street.'); frm.locality.focus(); return false;
    }
    if (trim(frm.district.value) === '') {
        alert('Please enter District.'); frm.district.focus(); return false;
    }
    if (frm.state.value === '') {
        alert('Please select State or Union Territory.'); frm.state.focus(); return false;
    }
    var pc = trim(frm.pincode.value);
    if (pc === '' || pc.length !== 6 || isNaN(pc)) {
        alert('Please enter a valid 6-digit Pincode.'); frm.pincode.focus(); return false;
    }

    /* Section 9b: Contact [Ptr-8] */
    if (trim(frm.email.value) === '') {
        alert('Please enter your Email ID.'); frm.email.focus(); return false;
    }
    if (!checkEmailAddress(frm.email)) {
        alert('Please enter a valid Email ID.'); frm.email.focus(); return false;
    }
    var mob = trim(frm.mobile.value);
    if (mob === '') {
        alert('Please enter your Mobile Number.'); frm.mobile.focus(); return false;
    }
    if (!checkContact(mob) || mob.length !== 10) {
        alert('Please enter a valid 10-digit Mobile Number.');
        frm.mobile.focus(); return false;
    }

    /* [Ptr-11] Photo */
    var photoInput = document.getElementById('photoInput');
    if (!photoInput || trim(photoInput.value) === '') {
        alert('Please upload your Passport Size Photograph (max 500 KB).'); return false;
    }

    /* Declaration */
    if (!document.getElementById('terms').checked) {
        alert('Please check the Declaration checkbox.'); return false;
    }

    /* Trim all text inputs */
    var inputElements = document.getElementsByTagName('input');
    for (var j = 0; j < inputElements.length; j++) {
        if (inputElements[j].type === 'text') {
            inputElements[j].value = trim(inputElements[j].value);
        }
    }

    /* Sync expRowList and submit */
    updateExpRowList();
    document.getElementById('doSaveCoordinatorForm').value = 'yes';
    document.otherForm.action = '../other/OtherAction.do';
    document.otherForm.submit();
    return true;
}

/* ---- Page-load event helpers ---- */
function addLoadEvent(func) {
    var oldonload = window.onload;
    if (typeof window.onload !== 'function') {
        window.onload = func;
    } else {
        window.onload = function() { if (oldonload) { oldonload(); } func(); };
    }
}
if (typeof chcklogin  === 'function') { addLoadEvent(chcklogin); }
if (typeof getmarquee === 'function') { addLoadEvent(getmarquee); }
</script>

</body>
</html>
<%
} catch (Exception e) {
    e.printStackTrace();
%>
<!DOCTYPE html><html><body><pre style="color:red;font-size:13px;">JSP ERROR: <%= e %></pre></body></html>
<%
}
%>
