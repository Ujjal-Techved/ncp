<%@page contentType="text/html"%>
<%@page language="java" %>
<%@page import="com.web.sebiweb.boardmember.BoardMemberInfo" %>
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
<jsp:useBean id="member" class="com.web.sebiweb.boardmember.BoardMember" scope="page"/>
<%
if(request.getMethod().equalsIgnoreCase("post"))
{
    response.setContentType("text/plain");
    response.setHeader("Cache-Control", "no-cache");
    if(request.getParameter("memberId") != null)
    {        
        String img = request.getParameter("imgId") != null && !request.getParameter("imgId").equals("") ? member.replaceforimg(member.replacefordir(request.getParameter("imgId"))) : "";
        String name = request.getParameter("nameId") != null && !request.getParameter("nameId").equals("") ? member.replaceforname (member.replacefordir(request.getParameter("nameId"))) : "";
        String type = request.getParameter("typeId") != null && !request.getParameter("typeId").equals("") ? member.replacefordir(request.getParameter("typeId")) : "";
        String profile = request.getParameter("profileId") != null && !request.getParameter("profileId").equals("") ? member.replacefordir(request.getParameter("profileId")) : "";

        if (profile != null && (profile.indexOf("..") != -1 || profile.indexOf('\\') != -1 || profile.indexOf(':') != -1)) profile = ""; // block path traversal
        StringBuilder sb = new StringBuilder();
        String addPath = member.getMainPath("add_member_image");
        String viewPath = member.getMainPath("view_member_image");
        sb.append("<div class='modal-dialog modal-dialog2'>");
        sb.append("<div class='modal-content mod_cont'>");
            sb.append("<div class='modal-header mod_head'>");
                sb.append("<button type='button' class='close' data-dismiss='modal'>&times;</button>");
            sb.append("</div>");
            sb.append("<div class='modal-body mod_body' id='memberPrint'>");
                sb.append("<div class='memberdiv-h'>");
                        sb.append("<div class='memberdiv-c'>");
                            sb.append("<div class='memberdiv-pic'><span>");
                            sb.append("<figure><img src='"+xssUrl(viewPath+img)+"'></figure>");
                            sb.append("</span></div>");
                            sb.append("<div class='memberdiv-info'><h3>"+xssEnc(name)+"</h3>");
                            sb.append("<h4>"+xssEnc(type)+"</h4></div>");
                        sb.append("</div>");
                        sb.append("<div class='kp-divider' style='margin-top:10px; margin-bottom:10px; margin-left:0px; margin-right:0px;'></div>");
                        if(profile != null && !profile.equals(""))
                        {
                            sb.append("<div class='board_member_des'>");
                            sb.append(member.readHTMLFile(profile, addPath));
                            sb.append("</div>");
                        }
                        sb.append("<div class='go_to' id='memberPrint_non'><a href=\"javascript: printPageBoard('memberPrint');\" class='print-link'> <i class='fa fa-print'></i> <strong>Print</strong></a></div>");
                sb.append("</div>");
            sb.append("</div>");
        sb.append("</div>");
        sb.append("</div>");
        response.getWriter().write(sb.toString().intern());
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
%>