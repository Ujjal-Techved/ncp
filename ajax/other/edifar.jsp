<%@page contentType="text/html"%>
<%@page language="java" import="java.util.ArrayList"%>
<%@page import="com.web.sebiweb.other.EdifarInfo" %>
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
<jsp:useBean id="other" class="com.web.sebiweb.other.Other" scope="page"/>
<%
    try
    {
        if(request.getMethod().equalsIgnoreCase("post"))
        {
            if(request.getParameter("companyid") != null)
            {
                String companyid = other.replaceforhtmlAll(request.getParameter("companyid"));
                ArrayList list = other.getFillEDIFAR(companyid);
                response.setContentType("text/html");
                response.setHeader("Cache-Control", "no-cache");
                String str = "";
                StringBuilder sb = new StringBuilder();
                int listsize = list.size();
                sb.append("<table class='table table-striped table-bordered table-hover background statistics-table'>");
                sb.append("<thead>");
                sb.append("<tr>");
                sb.append("<th width='10%'>Sr. No.</th>");
                sb.append("<th width='20%'>Date</th>");
                sb.append("<th width='70%'>Repoprt Name</th>");
                sb.append("</tr>");
                sb.append("</thead>");
                sb.append("<tbody id='edifardatadiv'>");
                if(listsize > 0)
                { 
                    String date, url, report;
                    for(int i = 0; i < listsize; i++)
                    {
                        EdifarInfo info = (EdifarInfo) list.get(i);
                        if(info != null)
                        {
                            date = info.getDate() != null ? info.getDate() : "";
                            url = info.getUrl() != null ? info.getUrl() : "";
                            report = info.getReport() != null ? info.getReport() : "";
                            sb.append("<tr>");
                            sb.append("<td>"+(i+1)+"</td>");
                            sb.append("<td>"+(date)+"</td>");
                            sb.append("<td><a href='"+xssUrl(url)+"' target='_blank'>"+(report)+"</td>");
                            sb.append("</tr>");
                            info = null;
                        }
                    }            
                    list.clear();
                }
                else
                {
                    sb.append("<tr>");
                    sb.append("<td colspan='3'><b>No records available.</a></td>");
                    sb.append("</tr>"); 
                }
                sb.append("</tbody>");
                sb.append("</table>");   
                str = sb.toString();
                sb.setLength(0);
                response.getWriter().write(str);
            }
            else
            {
                response.setStatus(HttpServletResponse.SC_NO_CONTENT);
            }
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