<%@page contentType="text/html"%>
<%@page language="java" import="java.util.*"%>
<%@page pageEncoding="UTF-8"%>
<%@page import="com.web.sebiweb.home.*" %>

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
<jsp:useBean id="home" class="com.web.sebiweb.home.Home" scope="page"/>
<%
    try
    {
        if(request.getMethod().equalsIgnoreCase("post"))
        {
            String filePath = home.getMainPath("website_path");
            if(request.getParameter("entryList") != null && !request.getParameter("entryList").equals("") && request.getParameter("entryList").equals("Y"))
            {
                ArrayList list = home.getEntryListByDate();
                int size = list.size();
                StringBuilder sb = new StringBuilder();            
                if(size > 0)
                {                
                    String ext="";
                    for(int i=0;i<size;i++)
                    {
                        try
                        {
                            HomeInfo info = (HomeInfo)list.get(i);
                            int chk = 0;
                            if(size > (i+1))
                            {
                                HomeInfo info1 = (HomeInfo)list.get(i+1);
                                if(info1 != null && ((info1.getSname() != null && !info1.getSname().equals("")) || (info1.getEntryDate() != null && !info1.getEntryDate().equals(""))))
                                    chk = 1;
                                info1 = null;
                            }
                            if(i == (size-1))
                                chk = 1;

                            if(info != null)
                            {
                                String reportDate = xssEnc(info.getEntryDate());
                                String sname = (info.getSname() != null ? info.getSname() : "").intern();
                                if(reportDate != null && !reportDate.equals(""))
                                {
                                    //sb.append("<h5 class=\"new-head\">"+(reportDate)+"</h5>");
                                    sb.append("<h3 class=\"new-head\">"+xssEnc(reportDate)+"</h3>");
                                }
                                if(sname != null && !sname.equals(""))
                                {
                                    //sb.append("<h6 class=\"new-sub-head\">"+(sname)+"</h6>");
                                    sb.append("<h4 class=\"new-sub-head\">"+xssHtml(sname)+"</h4>");
                                    sb.append("<ul>");
                                }

                                String title = xssHtml(info.getTitle());
                                String link = info.getFolderName() != null ? info.getFolderName() : "";
                                String url = "#";
                                if(link != null && !link.equals("") && link.lastIndexOf(".") != -1)
                                    ext = link.substring(link.lastIndexOf("."));
                                if(ext.equals(".rar") || ext.equals(".zip"))
                                    ext = "download";
                                else
                                    ext="";
                                int exists = -1;
                                if(!link.equals(""))
                                {
                                    exists = link.indexOf("http");
                                    if(exists == 0)
                                        url = link;
                                    else
                                        url = filePath+link;
                                }
                                sb.append("<li><a href=\""+(url)+"\" target=\"_blank\" "+ext+" class='points'>"+(title)+"</a>");
                                sb.append("</li>");
                                if(chk == 1)
                                    sb.append("</ul>");
                                info = null;
                            }
                        }
                        catch(Exception e)
                        {
                        }
                    }
                    list.clear();
                }
                String str = sb.toString().intern();
                sb.setLength(0);
                response.getWriter().write(str);
                //System.out.println("StringForDisplay: "+str);
            }
            else if(request.getParameter("entryList") != null && !request.getParameter("entryList").equals("") && request.getParameter("entryList").equals("N"))
            {
                String entryIds = request.getParameter("entryId") != null && !request.getParameter("entryId").equals("") ? home.replacefordir(request.getParameter("entryId")) : "0";
                int entryId = Integer.parseInt(entryIds);
                HomeInfo info = home.getEntryById(entryId);
                String websitePath = home.getMainPath("website_path");
                StringBuilder sb = new StringBuilder();
                if(info != null)
                {
                    int sectionId = info.getSectionId();
                    int subsectionId = info.getSubsectionId();
                    String reportDate = info.getEntryDate() != null ? info.getEntryDate() : "";
                    String title = xssHtml(info.getTitle());
                    String subSection = info.getSubsectionName() != null ? info.getSubsectionName() : "";
                    entryId = info.getEntryId();
                    String keywords = info.getKeywords() != null ? info.getKeywords() : "";
                    String intmkeywords = info.getName() != null ? info.getName() : "";
                    String intmkeywordno = info.getDdlValue() != null ? info.getDdlValue() : "";
                    String synopsis = info.getSynopsis() != null ? info.getSynopsis() : "";
                    String url = info.getFolderName() != null ? info.getFolderName() : "";
                    String keys[] = home.parseCommaDelimStringForHash(keywords);
                    String intmkeys[] = home.parseCommaDelimStringForHash(intmkeywords);
                    String intmkeysno[] = home.parseCommaDelimStringForHash(intmkeywordno);
                    sb.append("<div class=\"modal-dialog modal-dialog2\">");
                    sb.append("<div class=\"modal-content mod_cont\">");
                                            sb.append("<div class=\"modal-header mod_head\">");
                                                    sb.append("<button type=\"button\" class=\"close\" data-dismiss=\"modal\">&times;</button>");
                                            sb.append("</div>");
                                            sb.append("<div class=\"modal-body mod_body\">");
                                                    sb.append("<div class=\"date_area\">");
                                                            sb.append("<div class=\"date_left new-head\">"+xssEnc(reportDate)+"</div>");
                                                            sb.append("<div class=\"order new-head\">"+xssEnc(subSection)+"</div>");
                                                    sb.append("</div>");
                                                    sb.append("<div class=\"head_title\"><h1>"+(title)+"</h1></div>");
                                                    sb.append("<div class=\"text_keyword\">");
                                                            sb.append("<table width=\"100%;\">");
                                    if(synopsis != null && !synopsis.equals(""))
                                    {
                                        sb.append("<tr>");
                                            sb.append("<td class='text_desc'>");
                                            sb.append(synopsis);
                                            sb.append("</td>");
                                        sb.append("</tr>");
                                    }
                                    int len = keys.length;
                                    int len1 = intmkeys.length;
                                    if(len > 0)
                                    {
                                        sb.append("<tr><td>&nbsp;</td></tr>");
                                        sb.append("<tr>");
                                        sb.append("<td class=\"text_desc\">");
                                        for(int i=0;i<len;i++)
                                        {
                                            String key = keys[i] != null ? keys[i] : "";
                                            sb.append("<a href='/sebiweb/home/HomeAction.do?doListingAll=yes&search="+key+"' class=\"keyword\">"+(key)+"</a>");
                                        }
                                        if(len1 > 0)
                                        {
                                            for(int i=0;i<len1;i++)
                                            {
                                                String key = intmkeys[i] != null ? intmkeys[i] : "";
                                                String intmno = intmkeysno[i] != null ? intmkeysno[i] : "";
                                                sb.append("<a href='/sebiweb/home/HomeAction.do?doListingAll=yes&sid="+sectionId+"&ssid="+subsectionId+"&intmid="+intmno+"' class=\"keyword\">"+(key)+"</a>");
                                            }
                                        }
                                        sb.append("</td>");
                                        sb.append("</tr>");
                                    }
                                                            sb.append("</table>");
                                                    sb.append("</div>");
                                                    sb.append("<div class=\"go_to\"><a href=\""+xssUrl(websitePath+url)+"\" class=\"click-link\"><strong>Go To Article</strong></a></div>");
                                            sb.append("</div>");
                                    sb.append("</div>");
                                    sb.append("</div>");
                }
                String str = sb.toString().intern();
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