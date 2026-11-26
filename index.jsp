<%
    response.setStatus(301);
    response.setHeader("Location", "https://www.sebi.gov.in");
//      response.setHeader("Location", "/sebiweb/index.html");
    response.setHeader("Connection", "close");
%>