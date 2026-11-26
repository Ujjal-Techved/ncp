<%@page contentType="text/html"%>
<%@page language="java" import="java.util.ArrayList"%>
<%@page pageEncoding="UTF-8"%>
<%@page import="java.io.File"%>
<%@page import="com.web.sebiweb.department.DepartmentInfo"%>

<%!
    /* ===== NCIIPC DAST-001 (CWE-79) output-encoding helpers ===== */
    private static final java.util.regex.Pattern XSS_ENTITY =
        java.util.regex.Pattern.compile("&(#[0-9]{1,7}|#[xX][0-9a-fA-F]{1,6}|[a-zA-Z][a-zA-Z0-9]{1,31});");
    /** HTML-encode for text and quoted attributes. Existing entities (&amp; &#39; ...) are kept, so DB text is not double-encoded. */
    private static String xssEnc(String s) {
        if (s == null) return "";
        int n = s.length();
        StringBuilder b = new StringBuilder(n + 16);
        for (int i = 0; i < n; i++) {
            char c = s.charAt(i);
            switch (c) {
                case '&': {
                    java.util.regex.Matcher m = XSS_ENTITY.matcher(s);
                    m.region(i, n);
                    if (m.lookingAt()) { b.append(m.group()); i = m.end() - 1; } else b.append("&amp;");
                    break;
                }
                case '<':  b.append("&lt;");   break;
                case '>':  b.append("&gt;");   break;
                case '"':  b.append("&quot;"); break;
                case '\'': b.append("&#39;");  break;
                case '`':  b.append("&#96;");  break;
                default:
                    if (c < 0x20 && c != '\t' && c != '\n' && c != '\r') b.append(' '); else b.append(c);
            }
        }
        return b.toString();
    }
    /** Encoded URL for href/src; javascript:, data:, vbscript: etc. become "#". */
    private static String xssUrl(String u) {
        if (u == null) return "#";
        String t = u.trim();
        String l = t.toLowerCase().replaceAll("[\\s\\u0000-\\u001f]", "");
        if (l.startsWith("http://") || l.startsWith("https://")) return xssEnc(t);
        int colon = l.indexOf(':'), slash = l.indexOf('/');
        if (colon == -1 || (slash != -1 && slash < colon)) return xssEnc(t);
        return "#";
    }
    /** For a value placed inside a JS string inside an HTML attribute, e.g. onclick="f('VALUE')". */
    private static String xssJs(String s) {
        if (s == null) return "";
        StringBuilder b = new StringBuilder(s.length() + 16);
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (Character.isLetterOrDigit(c) || c == ' ' || c == '-' || c == '_' || c == '.' || c == ',') b.append(c);
            else { String h = Integer.toHexString(c); b.append("\\u"); for (int k = h.length(); k < 4; k++) b.append('0'); b.append(h); }
        }
        return b.toString();
    }
%>
<jsp:useBean id="dept" class="com.web.sebiweb.department.Department" scope="page"/>
<%
try
{
    if(request.getMethod().equalsIgnoreCase("post"))
    {
        String deptIds = request.getParameter("deptId") != null && !request.getParameter("deptId").equals("") ? dept.replacefordir(request.getParameter("deptId")) : "-1";
        int deptId = Integer.parseInt(deptIds);
        ArrayList list = dept.getRecgIntmById(null, deptId);
        DepartmentInfo info = null;
        int count;
        String title;
        StringBuilder sb = new StringBuilder();
        if(list.size() > 0)
        {
            String link = request.getParameter("linkflag") != null && !request.getParameter("linkflag").equals("") ? dept.replacefordir(request.getParameter("linkflag")) : "0";
            int linkId = Integer.parseInt(link);
            sb.append("<div id='select-intesmediaries' class='selectDiv' style='display:block'><div class='table-scrollable table-scrollable-borderless'>");
			sb.append("<table class='table table-striped table-hover table-light fpi-table reco-table' id='sample_1'>");
			sb.append("<thead><tr>");
			sb.append("<th width='10%'>Sr. No.</th>");
			sb.append("<th width='76%'>Type of Intermediary</th>");
			sb.append("<th width='20%' style='text-align: right'>Count</th>");
			sb.append("</thead><tbody");
            String classname = "";
            for(int i=0; i < list.size(); i++)
            {
                info = (DepartmentInfo) list.get(i);
                if(info != null)
                {
                    if(i%2 == 0)
                        classname = "highlight-counter";
                    else
                        classname = "highlight-counter-1";
                    title = xssEnc(info.getTitle());
                    count = info.getCount();
                    sb.append("<tr>");
                    sb.append("<td> "+(i+1)+" </td>");//highlight-counter-1
                    sb.append("<td class='qu_desc-reco highlight-reco'><div class='"+classname+"'></div>");
                    if(linkId > 0)
                        sb.append("<a href=\"javascript: searchFormIntmAjax('"+info.getIntmId()+"');\" title='"+title+"' class='recognised-count'>"+title+"</a>");
                    else
                        sb.append(title);
                    sb.append("</td>");
                    sb.append("<td><div class='counter-up'><span data-counter='counterup' id='intm_"+(i+1)+"' data-value='"+count+"'>0</span></div></td>");
                    sb.append("</tr>");
                }
            }
            info = null;
            sb.append("</tbody></table>");
            sb.append("</div></div>");
        }
        String s1 = sb.toString();
        response.getWriter().write(s1);
    }
    else
    {
        response.getWriter().write("Invalid Method");
    }
}
catch(Exception e)
{    
    e.printStackTrace();
}
%>