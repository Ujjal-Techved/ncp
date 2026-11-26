<%@page contentType="text/html"%>
<%@page language="java" %>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"%>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@page import="java.util.ArrayList" %>
<%@page import="com.web.sebiweb.other.OtherInfo" %>
<jsp:useBean id="home" class="com.web.sebiweb.home.Home" scope="page"/>
<%!
    // Blank-safe cell value: renders an em dash for missing/empty fields
    // so the Annexure table doesn't show ragged blank cells.
    private String cell(String value) {
        if (value == null || value.trim().isEmpty()) return "&mdash;";
        return org.apache.commons.lang.StringEscapeUtils.escapeHtml(value);
    }
%>
<!DOCTYPE html>
<html lang="en">
<%
try {
    String websitePath = home.getMainPath("website_path");

    OtherInfo details = (OtherInfo) request.getAttribute("PROPERTY_DETAILS");
    if (details == null) {
        details = new OtherInfo();
    }

    String empName  = details.getEmpName()  != null ? details.getEmpName().trim() : "\u2014";
    String empGrade = details.getEmpGrade() != null ? details.getEmpGrade() : "\u2014";

    // asOnDate isn't populated by Other.searchProperty() today (see
    // OtherInfo.asOnDate / disclosureYear) -- fall back to the yearId the
    // user searched with, posted on the previous request, so "As On" isn't
    // blank. Wire asOnDate server-side once available for a cleaner fix.
    //String asOnYear = request.getParameter("disclosureYear");
    /*
 * Disclosure "As On" date
 *
 * The API response currently does not populate asOnDate.
 * Therefore use the disclosure year selected by the user.
 */
String asOnYear = (String) request.getAttribute("DISCLOSURE_YEAR");

// Backward-compatible fallback
if (asOnYear == null || asOnYear.trim().isEmpty()) {
    asOnYear = (String) request.getAttribute("disclosureYear");
}

// Additional fallback from session
if (asOnYear == null || asOnYear.trim().isEmpty()) {
    asOnYear = (String) session.getAttribute("DISCLOSURE_YEAR");
}

String asOnDisplay = details.getAsOnDate();

if (asOnDisplay == null || asOnDisplay.trim().isEmpty()) {

    if (asOnYear != null && !asOnYear.trim().isEmpty()) {
        asOnDisplay = "31-Mar-" + asOnYear.trim();
    } else {
        asOnDisplay = "\u2014";
    }
}

    ArrayList<OtherInfo.PropertyInfo> propertyList = details.getPropertyList();
    if (propertyList == null) {
        propertyList = new ArrayList<OtherInfo.PropertyInfo>();
    }

    // Did we arrive here from the multi-employee list, or straight from a
    // single-match search? EMPLOYEE_LIST being present (request or
    // session) means "Back" should return to the selection list instead
    // of the search form.
    boolean cameFromList = request.getAttribute("EMPLOYEE_LIST") != null
                         || session.getAttribute("EMPLOYEE_LIST") != null;
%>
<head>
    <%@page pageEncoding="UTF-8" %>
    <meta name="lang" content="en" />
    <title>SEBI &ndash; Property Details Verification</title>
    <meta http-equiv="Content-Security-Policy" content="upgrade-insecure-requests" />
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
</head>
<body id="mainContainer">
    <html:form action="/other/OtherAction.do" onsubmit="return false;" styleClass="form-horizontal">
        <html:hidden property="doPropertyVerification" value="no"/>
        <html:hidden property="doSearchProperty" value="no"/>
        <html:hidden property="doShowProperty" value="no"/>
        <html:hidden property="selectedEmployee" value=""/>

        <%@include file="../header.jsp"%>

        <div class="wrapper clearfix pc-main" id="main-content">
            <div class="sebi-check-card2">

                <img src="<%=websitePath%>img/sebi-logo-crop.png" alt="SEBI Logo" class="card-logo"/>
               
                <div class="badge-sub">Public Disclosure of Immovable Properties</div>
                <div class="badge-sub2">Chairman, Whole Time Members, Executive Directors and Chief General Managers</div>

                <% if (cameFromList) { %>
                <!--<button class="back-link" type="button" onclick="this.form.doShowProperty.value='no'; window.history.back();">-->
                <button class="back-link" type="button" onclick="window.location.href='https://www.sebi.gov.in/sebiweb/other/OtherAction.do?doSearchProperty=yes&type=2';">
                    <i class="fa fa-arrow-left"></i> Back to List
                </button>
                <% } else { %>
                <button class="back-link" type="button" onclick="resetSearch(this.form)">
                    <i class="fa fa-arrow-left"></i> Search Again
                </button>
                <% } %>

                

                <div class="annexure-meta">
                    <div class="meta-item"><span class="lbl">Employee Name :</span><span class="val"><%=org.apache.commons.lang.StringEscapeUtils.escapeHtml(empName)%></span></div>
                    <div class="meta-item"><span class="lbl">Designation :</span><span class="val"><%=org.apache.commons.lang.StringEscapeUtils.escapeHtml(empGrade)%></span></div>
                    <div class="meta-item"><span class="lbl">As on :</span><span class="val"><%=org.apache.commons.lang.StringEscapeUtils.escapeHtml(asOnDisplay)%></span></div>
                </div>

                <%
                    if (propertyList.isEmpty()) {
                        String note = details.getMessage() != null && !details.getMessage().isEmpty()
                                ? details.getMessage() : "No property disclosure available for this employee.";
                %>
                <div class="no-disclosure-note"><%=org.apache.commons.lang.StringEscapeUtils.escapeHtml(note)%></div>
                <%
                    } else {
                %>
                <div class="annexure-table-wrap">
                    <table class="annexure-table">
                        <colgroup>
                            <col style="width:50px">
                            <col style="width:100px">
                            <col style="width:90px">
                            <col style="width:70px">
                            <col style="width:90px">
                            <col style="width:110px">
                            <col style="width:110px">
                            <col style="width:90px">
                            <col style="width:90px">
                            <col style="width:100px">
                            <col style="width:90px">
                            <col style="width:120px">
                        </colgroup>
                        <thead>
                            <tr>
                                <th>Sl. No.</th>
                                <th>Description of the Property</th>
                                <th>Location</th>
                                <th>Size / Area</th>
                                <th>Leasehold / Freehold</th>
                                <th>Name(s) in which held</th>
                                <th>Percentage Share of Employee</th>
                                <th>Date of Acquisition</th>
                                <th>Mode of acquisition</th>
                                <th>Acquisition cost (in Rs.)</th>
                                <th>Source of funds</th>
                                <th>Additional information</th>
                            </tr>
                        </thead>
                        <tbody>
                        <%
                            for (int i = 0; i < propertyList.size(); i++) {
                                OtherInfo.PropertyInfo p = propertyList.get(i);
                        %>
                            <tr>
                                <td class="sl-no"><%=(i + 1)%></td>
                                <td><%=cell(p.getPropertyDesc())%></td>
                                <td><%=cell(p.getPropertyLocation())%></td>
                                <td><%=cell(p.getPropertySize())%></td>
                                <td><%=cell(p.getPropertyType())%></td>
                                <td><%=cell(p.getPropertyOwner())%></td>
                                <td><%=cell(p.getPropertyShare())%> %</td>
                                <td><%=cell(p.getPropertyAcquisitionDate())%></td>
                                <td><%=cell(p.getPropertyAcquisitionMode())%></td>
                                <td><%=cell(p.getPropertyAcquisitionCost())%></td>
                                <td><%=cell(p.getSourceOfFund())%></td>
                                <td><%=cell(p.getAdditionalInfo())%></td>
                            </tr>
                        <%
                            }
                        %>
                        </tbody>
                    </table>
                </div>
                <%
                    }
                %>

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
            function addLoadEvent(func) {
                var oldonload = window.onload;
                if (typeof window.onload !== 'function') {
                    window.onload = func;
                } else {
                    window.onload = function () { if (oldonload) { oldonload(); } };
                }
            }
            addLoadEvent(chcklogin());
            addLoadEvent(getmarquee());
        </script>
    </html:form>
</body>
<%
} catch (Exception e) {
    e.printStackTrace();
}
%>
</html>
