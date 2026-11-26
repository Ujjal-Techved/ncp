<%@page contentType="text/html"%>
<%@page language="java" %>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"%>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@page import="java.util.ArrayList" %>
<%@page import="com.web.sebiweb.other.OtherInfo" %>
<jsp:useBean id="home" class="com.web.sebiweb.home.Home" scope="page"/>
<!DOCTYPE html>
<html lang="en">
<%
try {
    String websitePath = home.getMainPath("website_path");

    // YEAR_LIST : ArrayList<OtherInfo> set by OtherAction on the
    // doPropertyVerification branch. Per Other.getDisclosureYears():
    //   info.getMessage()        -> yearId          (e.g. "2025")
    //   info.getDisclosureYear() -> financialYear    (e.g. "2024-25")
    ArrayList<OtherInfo> yearList = (ArrayList<OtherInfo>) request.getAttribute("YEAR_LIST");
    if (yearList == null) {
        yearList = new ArrayList<OtherInfo>();
    }

    String errorMessage = (String) request.getAttribute("ERROR_MESSAGE");
    String infoMessage   = (String) request.getAttribute("MESSAGE");

    // Repopulate the last-submitted values if we bounced back here
    // (e.g. "No Records Found").
    String prevName = request.getParameter("employeeName");
    String prevYear = request.getParameter("disclosureYear");
    if (prevName == null) prevName = "";
    if (prevYear == null) prevYear = "";
%>
<head>
    <%@page pageEncoding="UTF-8" %>
    <meta name="lang" content="en" />
    <title>SEBI &ndash; Property Details Verification</title>
    <meta name="title" content="SEBI | Disclosure of Immovable Property" />
    <meta http-equiv="Content-Security-Policy" content="upgrade-insecure-requests" />
    <meta name="description" content="Verify disclosure of immovable property details of SEBI employees." />
    <meta http-equiv="X-UA-Compatible" content="IE=11,chrome=1">
    <meta http-equiv="X-UA-Compatible" content="IE=edge"/>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link href="https://fonts.googleapis.com/css2?family=DM+Mono:wght@400;500&family=Sora:wght@400;600;700;800;900&display=swap" rel="stylesheet">
    <link rel="shortcut icon" href="<%=websitePath%>images/icons/sebi-icon.png" type="text/css" media="all">
    <meta http-equiv="content-type" content="text/html; charset=UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
    <link rel="stylesheet" href="<%=websitePath%>fonts/fonts.css" type="text/css">
    <link rel="stylesheet" href="<%=websitePath%>css/reset.css" type="text/css" media="all">
    <link rel="stylesheet" href="<%=websitePath%>css/style.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/modal.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/webslidemenu.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/responsive.css" type="text/css" media="all" />
    <link rel="stylesheet" href="../css/property.css" type="text/css" media="all" />
<style>
/* CAPTCHA UI — matches UPI Verification */
#captcha-section {
    display: block !important;
    margin-bottom: 20px;
    padding: 18px;
    border: 1.5px dashed rgba(8,49,124,0.18);
    border-radius: 10px;
    background: rgba(8,49,124,0.08);
}
.captcha-top {
    display: flex;
    align-items: center;
    gap: 10px;
    margin-bottom: 14px;
    flex-wrap: wrap;
}
.captcha-img-wrap {
    position: relative;
    display: inline-flex;
}
#captcha-img {
    width: 206px;
    height: 64px;
    border-radius: 6px;
    border: 1.5px solid #c0cde0;
    background: #fff;
    display: block;
    object-fit: contain;
}
.captcha-img-overlay {
    position: absolute;
    inset: 0;
    background: rgba(255,255,255,0.65);
    border-radius: 6px;
    display: none;
    align-items: center;
    justify-content: center;
}
.captcha-img-overlay.show { display: flex; }
.captcha-btns { display: flex; gap: 6px; }
.icon-btn {
    background: #fff;
    border: 1.5px solid #d0d8e8;
    border-radius: 8px;
    width: 38px;
    height: 38px;
    display: flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    color: #08317C;
    font-size: 16px;
    transition: background 0.15s, border 0.15s;
}
.icon-btn:hover { background: #f0f4ff; border-color: #08317C; }
.icon-btn:disabled { opacity: 0.5; cursor: not-allowed; }
.refresh-icon { display: inline-block; transition: transform 0.5s cubic-bezier(.4,2,.55,.8); }
.refresh-icon.spin { transform: rotate(360deg); }
.mini-spin {
    width: 22px; height: 22px;
    border: 2.5px solid rgba(8,49,124,0.2);
    border-top-color: #08317C;
    border-radius: 50%;
    animation: propertyCaptchaSpin 0.7s linear infinite;
}
@keyframes propertyCaptchaSpin { to { transform: rotate(360deg); } }
</style>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
<body id="mainContainer">
    <html:form action="/other/OtherAction.do" onsubmit="return false;" styleClass="form-horizontal">
        <html:hidden property="doPropertyVerification" value="no"/>
        <html:hidden property="doSearchProperty" value="no"/>
        <html:hidden property="doShowProperty" value="no"/>
        <html:hidden property="selectedEmployee"/>
        <html:hidden property="captchaId"/>

        <%@include file="../header.jsp"%>

        <div class="wrapper clearfix pc-main" id="main-content">
            <div class="sebi-check-card">

                <img src="<%=websitePath%>img/sebi-logo-crop.png" alt="SEBI Logo" class="card-logo"/>
                
                <div class="badge-sub">Disclosure of Immovable Property</div>

                <% if (errorMessage != null && !errorMessage.isEmpty()) { %>
                <div class="result-banner error"><%= org.apache.commons.lang.StringEscapeUtils.escapeHtml(errorMessage) %></div>
                <% } %>
                

                <div class="field-row">
                    <div class="field-group">
                        <div class="field-label">
                            <span class="req">*</span> Employee Name <span class="req-tag">(required)</span>
                        </div>
                        <input type="text" id="name-input" name="employeeName" value=""
                               placeholder="Enter employee name" autocomplete="new-password" spellcheck="false"
                               oninput="validateName()" onkeydown="if(event.key==='Enter'){submitPropertySearchWithCaptcha(this.form);}">
                        <div class="error-msg" id="name-err">Please enter the employee name</div>
                    </div>

                    <div class="field-group">
                        <div class="field-label">
                            <span class="req">*</span> Select Statement As On Date <span class="req-tag">(required)</span>
                        </div>
                        <!-- Hidden fields preserve data-fy and the onchange trigger if your backend/scripts still need them -->
<select id="year-input" name="disclosureYear" onchange="onYearChange()">
                            <option value="">Select statement as on date</option>
                            <%
                                for (OtherInfo y : yearList) {
                                    String yearId = y.getMessage();
                                    String fy     = y.getDisclosureYear();
                                    boolean sel   = yearId != null && yearId.equals(prevYear);
                            %>
                            <option value="<%=yearId%>" data-fy="<%=fy%>" <%=sel ? "selected" : ""%>>31/03/<%=yearId%></option>
                            <%
                                }
                            %>
                        </select>


                        <div class="error-msg" id="year-err">Please select a disclosure year</div>
                        <div id="year-fy-note" style="display:none;font-size:12px;color:#558b2f;font-weight:600;margin-top:6px;"></div>
                    </div>
                </div>


<!-- CAPTCHA -->
<div id="captcha-section">
    <div class="field-label" style="margin-bottom:10px;">
        <span class="req">*</span> Captcha
        <span class="req-tag">(required)</span>
    </div>
    <div class="captcha-top">
        <div class="captcha-img-wrap">
            <img id="captcha-img" aria-label="CAPTCHA" alt="CAPTCHA"
                 src="<%=request.getContextPath()%>/other/OtherAction.do?generatePropertyCaptcha=yes"
                 style="width:206px;height:64px;border-radius:6px;border:1.5px solid #c0cde0;background:#fff;display:block;object-fit:contain;" />
            <div class="captcha-img-overlay" id="captcha-overlay">
                <div class="mini-spin"></div>
            </div>
        </div>
        <div class="captcha-btns">
            <button class="icon-btn" id="refresh-btn" title="Refresh Captcha" type="button" onclick="fetchCaptcha()">
                <span class="refresh-icon" id="refresh-icon"><i class="fa fa-refresh"></i></span>
            </button>
        </div>
    </div>
    <input type="text" id="captcha-input" name="captcha" placeholder="Enter Captcha"
           autocomplete="off" maxlength="6" oninput="onCapInput()">
    <div class="error-msg" id="captcha-err"></div>
</div>

                <button class="submit-btn"
        id="submit-btn"
        type="button"
        onclick="submitPropertySearchWithCaptcha(this.form)"
        disabled>

    <i class="fa fa-search"></i> Search

</button>

<div style="display: flex; justify-content: center; align-items: center; width: 100%;">
    <% if (infoMessage != null && !infoMessage.isEmpty()) { %> 
        <div class="result-banner info property-no-record" style="width: fit-content; text-align: center;"> 
            <i class="fa fa-info-circle" aria-hidden="true"></i> 
            <span> <%= org.apache.commons.lang.StringEscapeUtils.escapeHtml(infoMessage) %> </span> 
        </div> 
    <% } %>
</div>

<div class="info-box">

    Enter the employee name and select a disclosure year
    to search property records.

</div>

            </div>
        </div>

        <div class="clearfix"></div>
        <div id="footer-aside">
            <script type="text/javascript" src="<%=websitePath%>js/footer.js"></script>
        </div>
        <%@include file="../logindiv.jsp"%>

        <script type='text/javascript' src="<%=websitePath%>js/jquery-2.2.4.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/jquery.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/b_min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/webslidemenu1.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/jquery-1.7.1.min.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/sticky.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/custom.js"></script>
        <script type='text/javascript' src="<%=websitePath%>js/commonsite.js"></script>
        <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
        <script type="text/javascript" src="../js/property.js"></script>
        <script type="text/javascript">

/*
 * ============================================================
 * PROPERTY VERIFICATION CAPTCHA
 *
 * The CAPTCHA image is generated directly by OtherAction.java.
 * The browser receives a real PNG response, so there is no
 * JSON/Base64 parsing and no canvas conversion involved.
 * ============================================================
 */

var propertyCaptchaRefreshing = false;

function onCapInput() {
    var input = document.getElementById("captcha-input");
    hideCaptchaErr();

    if (input) {
        input.value = input.value.replace(/\s/g, "");
    }

    updatePropertySearchButtonWithCaptcha();
}

function fetchCaptcha() {
    if (propertyCaptchaRefreshing) return;

    var captchaImg = document.getElementById("captcha-img");
    var captchaInput = document.getElementById("captcha-input");
    var captchaSection = document.getElementById("captcha-section");
    var overlay = document.getElementById("captcha-overlay");
    var refreshIcon = document.getElementById("refresh-icon");
    var refreshBtn = document.getElementById("refresh-btn");

    if (!captchaImg || !captchaSection) return;

    propertyCaptchaRefreshing = true;

    captchaSection.style.setProperty("display", "block", "important");

    if (overlay) overlay.classList.add("show");
    if (refreshIcon) refreshIcon.classList.add("spin");
    if (refreshBtn) refreshBtn.disabled = true;
    if (captchaInput) captchaInput.value = "";
    hideCaptchaErr();

    /*
     * IMPORTANT:
     * Do NOT use AJAX/JSON here.
     * The Struts action returns image/png directly.
     */
    var baseUrl = "<%=request.getContextPath()%>/other/OtherAction.do?generatePropertyCaptcha=yes";
    var newUrl = baseUrl + "&t=" + new Date().getTime();

    var finished = false;

    function finish(success) {
        if (finished) return;
        finished = true;

        if (!success) {
            showCaptchaErr("Unable to load captcha. Please refresh.");
        }

        if (overlay) overlay.classList.remove("show");
        if (refreshIcon) refreshIcon.classList.remove("spin");
        if (refreshBtn) refreshBtn.disabled = false;

        captchaSection.style.setProperty("display", "block", "important");
        propertyCaptchaRefreshing = false;
        updatePropertySearchButtonWithCaptcha();
    }

    captchaImg.onload = function () {
        finish(true);
    };

    captchaImg.onerror = function () {
        finish(false);
    };

    captchaImg.src = newUrl;
}

function updatePropertySearchButtonWithCaptcha() {
    var nameInput = document.getElementById("name-input");
    var yearInput = document.getElementById("year-input");
    var captchaInput = document.getElementById("captcha-input");
    var submitButton = document.getElementById("submit-btn");

    if (!submitButton) return;

    var nameValid = nameInput && nameInput.value && nameInput.value.trim() !== "";
    var yearValid = yearInput && yearInput.value && yearInput.value !== "";
    var captchaValid = captchaInput && captchaInput.value && captchaInput.value.trim() !== "";

    submitButton.disabled = !(nameValid && yearValid && captchaValid);
}

function validatePropertyCaptchaBeforeSubmit() {
    var captchaInput = document.getElementById("captcha-input");

    if (!captchaInput || !captchaInput.value || captchaInput.value.trim() === "") {
        showCaptchaErr("Please enter the captcha.");
        if (captchaInput) captchaInput.focus();
        return false;
    }

    return true;
}

function showCaptchaErr(msg) {
    var el = document.getElementById("captcha-err");
    if (!el) return;
    el.textContent = msg;
    el.classList.add("show");
}

function hideCaptchaErr() {
    var el = document.getElementById("captcha-err");
    if (el) el.classList.remove("show");
}

function submitPropertySearchWithCaptcha(form) {
    if (!validatePropertyCaptchaBeforeSubmit()) return false;

    if (typeof submitPropertySearch === "function") {
        submitPropertySearch(form);
        return true;
    }

    return false;
}

function initialisePropertyCaptcha() {
    var captchaSection = document.getElementById("captcha-section");

    if (captchaSection) {
        captchaSection.style.setProperty("display", "block", "important");
    }

    /*
     * The initial <img> src already requests a fresh CAPTCHA.
     * Do not request it again here; doing so would immediately
     * replace the session CAPTCHA with another value.
     */
    updatePropertySearchButtonWithCaptcha();
}

function addLoadEvent(func) {
    var oldonload = window.onload;

    if (typeof window.onload !== "function") {
        window.onload = func;
    } else {
        window.onload = function () {
            if (oldonload) oldonload();
            func();
        };
    }
}

addLoadEvent(chcklogin);
addLoadEvent(getmarquee);
addLoadEvent(initialisePropertyCaptcha);

</script>
    </html:form>
</body>
<%
} catch (Exception e) {
    e.printStackTrace();
}
%>
</html>
