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

    // EMPLOYEE_LIST : ArrayList<OtherInfo>, one entry per matching employee.
    // NOTE: OtherAction currently sets this on the *request* when the search
    // finds multiple matches, but reads it back from the *session* on
    // doShowProperty. That mismatch needs fixing in OtherAction.java
    // (request.setAttribute -> request.getSession().setAttribute) or the
    // "select an employee" click below will NPE on submit. We read from
    // either scope here so the page still renders correctly either way.
    ArrayList<OtherInfo> employeeList = (ArrayList<OtherInfo>) request.getAttribute("EMPLOYEE_LIST");
    if (employeeList == null) {
        employeeList = (ArrayList<OtherInfo>) session.getAttribute("EMPLOYEE_LIST");
    }
    if (employeeList == null) {
        employeeList = new ArrayList<OtherInfo>();
    }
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
            <div class="sebi-check-card3">

                <img src="<%=websitePath%>img/sebi-logo-crop.png" alt="SEBI Logo" class="card-logo"/>
                
                <div class="badge-sub">Public Disclosure of Immovable Properties</div>
                <div class="badge-sub2">Chairman, Whole Time Members, Executive Directors and Chief General Managers</div>

                <button class="back-link" type="button" onclick="resetSearch(this.form)">
                    <i class="fa fa-arrow-left"></i> Search Again
                </button>

                <div class="result-title">Select an Employee</div>

                <div class="employee-list">
                    <%
                        for (int idx = 0; idx < employeeList.size(); idx++) {
                            OtherInfo emp = employeeList.get(idx);
                            String empName  = emp.getEmpName()  != null ? emp.getEmpName().trim()  : "\u2014";
                            String empGrade = emp.getEmpGrade() != null ? emp.getEmpGrade() : "";
                            boolean hasData = emp.getPropertyList() != null && !emp.getPropertyList().isEmpty();
                            String statusText = hasData ? "Available" : (emp.getMessage() != null ? emp.getMessage() : "Not submitted");
                    %>
                    <button type="button" class="employee-item" onclick="selectEmployee(this.form, <%=idx%>)">
                        <span>
                            <span class="emp-name"><%=org.apache.commons.lang.StringEscapeUtils.escapeHtml(empName)%></span>
                            <span class="emp-desig"><%=org.apache.commons.lang.StringEscapeUtils.escapeHtml(empGrade)%></span>
                        </span>
                        <span style="display:flex;align-items:center;">
                            <span class="emp-status <%=hasData ? "available" : "unavailable"%>"><%=org.apache.commons.lang.StringEscapeUtils.escapeHtml(statusText)%></span>
                            <i class="fa fa-chevron-right"></i>
                        </span>
                    </button>
                    <%
                        }
                        if (employeeList.isEmpty()) {
                    %>
                    <div class="no-disclosure-note">No matching employees found.</div>
                    <%
                        }
                    %>
                </div>

                <button class="back-link" type="button" onclick="resetSearch(this.form)" style="margin-top:16px;justify-content:center;width:100%;">
                    <i class="fa fa-arrow-left"></i> Search Again
                </button>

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
