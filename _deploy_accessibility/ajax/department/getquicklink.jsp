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
    /** Titles stored with HTML (e.g. "DRHP <br><a href='...pdf' style=color:#000000>Abridged Prospectus</a>"):
        keep <br>, <b>, <strong>, <i>, <em>, <u>, <sup>, <sub>, <p>, <span> and safe <a href>; encode everything else. */
    private static final java.util.regex.Pattern XSS_TAG =
        java.util.regex.Pattern.compile("<(/?)([a-zA-Z][a-zA-Z0-9]*)([^<>]*)>");
    private static final java.util.regex.Pattern XSS_HREF =
        java.util.regex.Pattern.compile("\\bhref\\s*=\\s*(?:\"([^\"]*)\"|'([^']*)'|([^\\s>]+))", java.util.regex.Pattern.CASE_INSENSITIVE);
    private static final java.util.regex.Pattern XSS_STYLE =
        java.util.regex.Pattern.compile("\\bstyle\\s*=\\s*(?:\"([^\"]*)\"|'([^']*)'|([^\\s>]+))", java.util.regex.Pattern.CASE_INSENSITIVE);
    private static final java.util.regex.Pattern XSS_SAFE_STYLE =
        java.util.regex.Pattern.compile("^\\s*color\\s*:\\s*(#[0-9a-fA-F]{3,6}|[a-zA-Z]{3,20})\\s*;?\\s*$");
    private static String xssAttrVal(java.util.regex.Pattern p, String attrs) {
        java.util.regex.Matcher m = p.matcher(attrs);
        if (!m.find()) return null;
        return m.group(1) != null ? m.group(1) : (m.group(2) != null ? m.group(2) : m.group(3));
    }
    private static String xssHtml(String s) {
        if (s == null) return "";
        StringBuilder b = new StringBuilder(s.length() + 32);
        java.util.regex.Matcher m = XSS_TAG.matcher(s);
        int last = 0, openA = 0;
        while (m.find()) {
            b.append(xssEnc(s.substring(last, m.start())));
            boolean close = m.group(1).length() > 0;
            String name = m.group(2).toLowerCase();
            String attrs = m.group(3);
            if (name.equals("br")) {
                b.append("<br/>");
            } else if (name.equals("b") || name.equals("strong") || name.equals("i") || name.equals("em") || name.equals("u")
                    || name.equals("sup") || name.equals("sub") || name.equals("p") || name.equals("span")) {
                b.append(close ? "</" + name + ">" : "<" + name + ">");
            } else if (name.equals("a")) {
                if (close) {
                    if (openA > 0) { b.append("</a>"); openA--; }
                } else {
                    String href = xssAttrVal(XSS_HREF, attrs);
                    String style = xssAttrVal(XSS_STYLE, attrs);
                    b.append("<a href='").append(xssUrl(href)).append("'");
                    if (style != null && XSS_SAFE_STYLE.matcher(style).matches()) b.append(" style='").append(xssEnc(style.trim())).append("'");
                    if (attrs.toLowerCase().indexOf("_blank") != -1) b.append(" target='_blank' rel='noopener'");
                    b.append(">");
                    openA++;
                }
            } else {
                b.append(xssEnc(m.group(0)));
            }
            last = m.end();
        }
        b.append(xssEnc(s.substring(last)));
        while (openA-- > 0) b.append("</a>");
        return b.toString();
    }
    /** Plain text of a title (tags removed), encoded, for title="..." attributes. */
    private static String xssText(String s) {
        if (s == null) return "";
        return xssEnc(s.replaceAll("<[^>]*>", " ").replaceAll("\\s+", " ").trim());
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
        StringBuilder sb = new StringBuilder();
        if(deptId == 12)
        {
            ArrayList list = dept.getQuickLinkById(deptId);
            DepartmentInfo info = null;
            String title, targetUrl, websitePath = dept.getMainPath("website_path");
            if(list.size() > 0)
            {
                sb.append("<header class='dept-box-header clearfix'><h6>Quick Links</h6></header>");
                sb.append("<ul>");
                for(int i=0; i < list.size(); i++)
                {
                    info = (DepartmentInfo) list.get(i);
                    if(info != null)
                    {
                        title = xssHtml(info.getTitle());
                        targetUrl = info.getFile() != null ? info.getFile() : "";
                        if(!targetUrl.equals(""))
                            sb.append("<li><a href='"+xssUrl(websitePath+targetUrl)+"' title='"+xssText(info.getTitle())+"' target='_blank'>"+ title +"</a></li>");
                    }
                    info = null;
                }
                info = null;
                sb.append("</ul>");
            }
        }
        else if(deptId == 14 || deptId == 66)
        {
            ArrayList list = dept.getRecgIntmById(null, deptId);
            DepartmentInfo info = null;
            int count;
            String title;
            if(list.size() > 0)
            {
                sb.append("<header class='dept-box-header clearfix'><h6>Recognised Intermediaries</h6></header>");
                sb.append("<div class='table-scrollable table-scrollable-borderless'>");
                            sb.append("<table class='table table-hover table-light'>");
                for(int i=0; i < list.size(); i++)
                {
                    info = (DepartmentInfo) list.get(i);
                    if(info != null)
                    {
                        title = xssHtml(info.getTitle());
                        count = info.getCount();
                        sb.append("<tr>");
                        sb.append("<td class='qu_desc'> "+title+" </td>");
                        sb.append("<td class='qu_value'> <span data-counter='counterup' id='intm_"+(i+1)+"' data-value='"+count+"'>0</span></td>");
                        sb.append("</tr>");
                    }
                    info = null;
                }
                info = null;
                sb.append("</table>");
                sb.append("</div>");
            }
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