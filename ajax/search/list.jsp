<%@page contentType="text/html"%>
<%@page language="java" import="java.util.ArrayList"%>
<%@page import="com.web.sebiweb.search.SearchInfo" %>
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
<jsp:useBean id="search" class="com.web.sebiweb.search.Search" scope="page"/>
<%
    try
    {
        if(request.getMethod().equalsIgnoreCase("post"))
        {
            if(request.getParameter("val") != null)
            {
                String strval = search.replacefordir(request.getParameter("val").toLowerCase());
                if(strval.length() > 200)
                    strval = strval.substring(0, 200);

                String type = request.getParameter("type");
                ArrayList list = search.getSearchAutoFill(strval);
                response.setContentType("text/html");
                response.setHeader("Cache-Control", "no-cache");
                String str = "";
                StringBuilder sb = new StringBuilder();
                int listsize = list.size();
                if(listsize > 0)
                {
                    sb.append("<ul tabindex='501'>");
                    String name;
                    for(int i = 0; i < listsize; i++)
                    {
                        SearchInfo info = (SearchInfo) list.get(i);
                        if(info != null)
                        {
                            name = info.getPage_title() != null ? info.getPage_title() : "";
                            sb.append("<li tabindex='"+(500+i+2)+"' style='text-decoration: none; cursor:pointer;' onkeypress=\"javascript: setSearchNameKey(event, '"+xssJs(name)+"', '"+xssJs(type)+"');\" onclick=\"javascript: setSearchName('"+xssJs(name)+"', '"+xssJs(type)+"');\">"+xssEnc(name)+"</a></li>");
                            info = null;
                        }
                    }                
                    sb.append("</ul>");
                    list.clear();
                }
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
            String redirectURL = "https://www.sebi.gov.in/sebiweb/404.jsp";
//            response.getWriter().write("Invalid Method");
            response.sendRedirect(redirectURL);
        }
    }
    catch(Exception e)
    {
        e.printStackTrace();
    }
%>