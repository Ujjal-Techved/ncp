<%@page contentType="text/html"%>
<%@page language="java" import="java.util.ArrayList"%>
<%@page import="java.io.File"%>
<%@page pageEncoding="UTF-8"%>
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
<jsp:useBean id="department" class="com.web.sebiweb.department.Department" scope="page"/>
<%
try
{
    if(request.getMethod().equalsIgnoreCase("post"))
    {
        int showsizelist = department.getCountList("show_size_list");
        StringBuilder str = new StringBuilder();
        String websitePath = department.getMainPath("website_path");
        String search = request.getParameter("search") != null && !request.getParameter("search").equals("Search by Title") ? department.replacefordir(request.getParameter("search")) : "";
        String fromDate = request.getParameter("fromDate") != null && !request.getParameter("fromDate").equals("DD-MM-YYYY") ? department.replacefordir(request.getParameter("fromDate")) : "";
        String toDate = request.getParameter("toDate") != null && !request.getParameter("toDate").equals("DD-MM-YYYY") ? department.replacefordir(request.getParameter("toDate")) : "";
        String nextValue = request.getParameter("nextValue") != null && !request.getParameter("nextValue").equals("") ? department.replacefordir(request.getParameter("nextValue")) : "1";
        String deptIds = request.getParameter("deptId") != null && !request.getParameter("deptId").equals("") ? department.replacefordir(request.getParameter("deptId")) : "-1";
        String divIds = request.getParameter("divId") != null && !request.getParameter("divId").equals("") ? department.replacefordir(request.getParameter("divId")) : "-1";
        String intmIds = request.getParameter("intmId") != null && !request.getParameter("intmId").equals("") ? department.replacefordir(request.getParameter("intmId")) : "-1";
        String ssIds = request.getParameter("ssId") != null && !request.getParameter("ssId").equals("") ? department.replacefordir(request.getParameter("ssId")) : "-1";
        String page_value = request.getParameter("page") != null && !request.getParameter("page").equals("") && !request.getParameter("page").equals("Page No") ? department.replacefordir(request.getParameter("page")) : "0";
        String dodirects = request.getParameter("doDirect") != null && !request.getParameter("doDirect").equals("") ? department.replacefordir(request.getParameter("doDirect")) : "-1";
        int n = Integer.parseInt(nextValue);
        int intmId = Integer.parseInt(intmIds);
        int ssId = Integer.parseInt(ssIds);
        int dodirect = Integer.parseInt(dodirects);
        int deptId = Integer.parseInt(deptIds);
        int divId = Integer.parseInt(divIds);
        int m = n;
        int next_value = 0;
        int pg_val = Integer.parseInt(page_value);
        String next1 = request.getParameter("next");
        if(next1 != null && next1.equals("n"))
        {
            if (dodirect >= 0)
            {
                n = dodirect;
                next_value = dodirect + 1;
            }
            else
            {
                n = n;
                next_value = m+1;
            }
        }
        else if(next1!= null && next1.equals("p"))
        {
            n = n-2;
            next_value = m - 1;
        }
        else if(next1 != null && next1.equals("s"))
        {
            n = 0;
            next_value = 1;
        }
        if(pg_val > 0)
        {
            n = pg_val - 1;
            next_value = pg_val;
        }
        session.setAttribute("NEXTVALUE", next_value+"");
        int recordsperpage = department.getCount();
        ArrayList list = new ArrayList();
        int count = 0;
        if(next1.equals("p") || next1.equals("n"))
            list = department.getDeptArticlesByName(deptId, divId, search, fromDate, toDate, intmId, ssId, n, recordsperpage);
        else
            list = department.getDeptArticlesByName(deptId, divId, search, fromDate, toDate, intmId, ssId, 0, recordsperpage);
        int total = 0;
        if(list != null && list.size() > 0)
        {
            DepartmentInfo cinfo = (DepartmentInfo) list.get(list.size() - 1);
            if(cinfo != null)
            {
                count = cinfo.getId();
                list.remove(list.size() - 1);
            }
            total = list.size();
        }
        session.setAttribute("COUNT_LIST", count+"");
        session.setAttribute("ENTRY_LIST", list);
        int pageSize = count / recordsperpage;
        if(count % recordsperpage > 0)
            pageSize = pageSize + 1;

        int newsCount = count;
        String prev = "";
        String prevclose = "";
        String next = "";
        String nextclose = "";
        int last = 0;    
        str.append("<input type='hidden' name='totalpage' value="+ pageSize +" />");
        str.append("<input type='hidden' name='nextDel' value='"+ total +"'/>");
        str.append("<input type='hidden' name='nextValue' value='"+ (next_value) +"'/>");
        if (n == 0 && newsCount > recordsperpage)
        {
            next = "<li><a href=\"javascript: searchFormDeptArticle('n','-1','1')\" title='Next' aria-label='Next page'><i class='fa'>";
            nextclose = "</i></a></li>";
        }
        else if (n > 0 && newsCount > ((n*recordsperpage) + recordsperpage))
        {
            next = "<li><a href=\"javascript: searchFormDeptArticle('n','-1','1')\" title='Next' aria-label='Next page'><i class='fa'>";
            nextclose = "</i></a></li>";
            prev = "<li><a href=\"javascript: searchFormDeptArticle('p','-1','1')\" title='Prev' aria-label='Previous page'><i class='fa fa-angle-left'>";
            prevclose = "</i></a></li>";
        }
        else if (n > 0 && newsCount <= ((n*recordsperpage) + recordsperpage))
        {
            prev = "<li><a href=\"javascript: searchFormDeptArticle('p','-1','1')\" title='Prev' aria-label='Previous page'><i class='fa fa-angle-left'>";
            prevclose = "</i></a></li>";
            last = newsCount;
        }
        else
        {
           recordsperpage = newsCount;
        }
        int value =  n*recordsperpage + 1;
        int value1 =  last > 0 ? last : n*recordsperpage + recordsperpage;
        int test = n;
        int noOfPages = 1;
        if (recordsperpage > 0)
        {
            noOfPages = newsCount / recordsperpage;
            if (newsCount % recordsperpage > 0)
                noOfPages += 1;
        }
        if(total > 0)
        {
            str.append("<div class='pagination'>");
                str.append("<div class='pagination_inner'>");
                str.append("<p>&nbsp;"+(value)+" to "+(value1)+" of "+(newsCount)+" records</p>");
                str.append("</div>");
                str.append("<div class='pagination_outer' role='navigation' aria-label='Pagination'>");
                str.append("<ul>");
                if(noOfPages > 1 && next_value != 1)
                    str.append("<li><a href=\"javascript: searchFormDeptArticle('n', '0','1');\" title='First' aria-label='First page'><i class='fa fa-angle-double-left'></i></a></li>");
                str.append(prev+prevclose);
                int a1 = test - showsizelist;
                int a2 = test + showsizelist;
                for(int ii = a1; ii <= a2; ii++)
                {
                    if(ii >= 0 && ii < noOfPages)
                    {
                        if(ii == test)
                        {
                            str.append ("<li><a class='active' aria-current='page' aria-label='Page "+(ii+1)+"'>"+(ii+1)+"</a></li>");
                        }
                        else
                        {
                            str.append ("<li><a href=\"javascript: searchFormDeptArticle('n', '"+ii+"','1');\" aria-label='Page "+(ii+1)+"'>"+(ii+1)+"</a></li>");
                        }
                    }
                }
                str.append(next+nextclose);
                if (noOfPages > 1 && next_value != noOfPages)
                     str.append("<li class=''><a href=\"javascript: searchFormDeptArticle('n','"+(noOfPages  - 1)+"','1');\" title='Last' aria-label='Last page'><i class='fa fa-angle-double-right'></i></a></li>");
                str.append("</ul>");
                str.append("</div>");
            str.append("</div>"); 

            DepartmentInfo info = null;
            String name, title, reportDate,url;
            str.append("<div class='main_full top_space'>");
            str.append("<div class='table-scrollable'>");
            str.append("<table class='table table-striped table-bordered table-hover bordered fix_table dataTable no-footer' id='sample_1' role='grid' aria-describedby='sample_1_info'>");
            str.append("<thead>");
            str.append("<tr role='row'>");
            str.append("<th style='width:18%'>Date</th>");
            str.append("<th style='width:18%'>Type</th>");
            str.append("<th>Title</th>");
            str.append("</tr>");
            str.append("</thead>");
            str.append("<tbody>");        
            for (int i = 0; i < total; i++)
            {
                info = (DepartmentInfo) list.get(i);
                int chk = 0;
                if(total > (i+1))
                {
                    DepartmentInfo info1 = (DepartmentInfo)list.get(i+1);
                    if(info1 != null && ((info1.getName() != null && !info1.getName().equals("")) || (info1.getReportDate() != null && !info1.getReportDate().equals(""))))
                        chk = 1;
                    info1 = null;
                }
                if(i == (total-1))
                    chk = 1;
                if (info != null)
                {
                    name = info.getName() != null ? info.getName() : "";
                    title = xssHtml(info.getTitle());
                    reportDate = (info.getReportDate() != null ? info.getReportDate() : "").intern();
                    int exists = -1;
                    if(info.getUrl().indexOf("http") != -1)
                        exists = info.getUrl().indexOf("http");
                    if(exists == 0)
                        url = info.getUrl();
                    else
                        url = websitePath+info.getUrl();
                    str.append("<tr role='row' class='odd'>");
                    str.append("<td>"+reportDate+"</td>");
                    str.append("<td>"+ name +"</td>");
                    str.append("<td><a href='"+ (url) +"' title='"+xssText(info.getTitle())+"' class='points' target='_blank'>"+title+"</a></td>");
                    str.append("</tr>");
                }
                info = null;
            }
            str.append("</tbody>");
            str.append("</table>");
            str.append("</div>");
            str.append("</div>");
            str.append("<div class='pagination'>");
                str.append("<div class='pagination_inner'>");
                str.append("<p>&nbsp;"+(value)+" to "+(value1)+" of "+(newsCount)+" records</p>");
                str.append("</div>");
                str.append("<div class='pagination_outer' role='navigation' aria-label='Pagination'>");
                str.append("<ul>");
                if(noOfPages > 1 && next_value != 1)
                    str.append("<li><a href=\"javascript: searchFormDeptArticle('n', '0','1');\" title='First' aria-label='First page'><i class='fa fa-angle-double-left'></i></a></li>");
                str.append(prev+prevclose);
                for(int ii = a1; ii <= a2; ii++)
                {
                    if(ii >= 0 && ii < noOfPages)
                    {
                        if(ii == test)
                        {
                            str.append ("<li><a class='active' aria-current='page' aria-label='Page "+(ii+1)+"'>"+(ii+1)+"</a></li>");
                        }
                        else
                        {
                            str.append ("<li><a href=\"javascript: searchFormDeptArticle('n', '"+ii+"','1');\" aria-label='Page "+(ii+1)+"'>"+(ii+1)+"</a></li>");
                        }
                    }
                }
                str.append(next+nextclose);
                if (noOfPages > 1 && next_value != noOfPages)
                     str.append("<li class=''><a href=\"javascript: searchFormDeptArticle('n','"+(noOfPages  - 1)+"','1');\" title='Last' aria-label='Last page'><i class='fa fa-angle-double-right'></i></a></li>");
                str.append("</ul>");
                str.append("</div>");
            str.append("</div>"); 
        }
        else
        {
           str.append("<div class='pagination'>");
            str.append("<div class='pagination_inner'>");
            str.append("<p>"+department.getMainPath("record_not_found")+"</p>");
            str.append("</div>");
            str.append("</div>");
        }
        String s1 = str.toString();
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