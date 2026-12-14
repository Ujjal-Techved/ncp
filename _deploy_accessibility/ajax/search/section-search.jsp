<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="com.web.sebiweb.search.SearchInfo"%>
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
<jsp:useBean id="searchobj" class="com.web.sebiweb.search.SectionSearch" scope="page"/>
<%
try
{
    if(request.getMethod().equalsIgnoreCase("post"))
    {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");
        String nextValue = request.getParameter("next_value") != null ? searchobj.replacefordir(request.getParameter("next_value")) : "1";
        String searchval = request.getParameter("searchval") != null && !request.getParameter("searchval").equals("") ? searchobj.replaceforhtmlAll(request.getParameter("searchval").trim()) : "";
        String fval = request.getParameter("fval") != null && !request.getParameter("fval").equals("") ? searchobj.replacefordir(request.getParameter("fval")) : "";
        String dodirects = request.getParameter("doDirect") != null && !request.getParameter("doDirect").equals("") ? searchobj.replacefordir(request.getParameter("doDirect")) : "-1";
        String typeSearchs = request.getParameter("typeSearch") != null && !request.getParameter("typeSearch").equals("") ? searchobj.replacefordir(request.getParameter("typeSearch")) : "0";
        String fromDate = request.getParameter("fromDate") != null ? searchobj.replacefordir(request.getParameter("fromDate")) : "";
        String toDate = request.getParameter("toDate") != null ? searchobj.replacefordir(request.getParameter("toDate")) : "";
        String sortbys = request.getParameter("sortby") != null && !request.getParameter("sortby").equals("") ? searchobj.replacefordir(request.getParameter("sortby")) : "0";
        int sortby = Integer.parseInt(sortbys);
        if(sortby <= 0)
            sortby = 1;

        if(searchval.length() > 200)
            searchval = searchval.substring(0, 200);
        int typeSearch = Integer.parseInt(typeSearchs);
        int dodirect = Integer.parseInt(dodirects);
        int n = Integer.parseInt(nextValue);
        int m = n;
        int next_value = 0;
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
        int recordsperpage = 10;
        int showsizelist = 5;
        ArrayList list = new ArrayList();
        
        List<String> sectionList = new ArrayList<String>();
        sectionList.add("Orders");
        sectionList.add("Master-Circulars");
        sectionList.add("Circulars");
        sectionList.add("Regulations");
        String decodesearchval = new String(searchobj.decodeBase64(searchval));
        if(!decodesearchval.contains("*"))
            list = searchobj.fetchJsonData(decodesearchval, next_value, recordsperpage, fval, typeSearch, fromDate, toDate, sortby);
        int total = list.size();
        int count = 0;
        String fecetstr = "";
        if(total > 0)
        {
            SearchInfo binfo = (SearchInfo) list.get(0);
            if (binfo != null)
            {
                count = binfo.getTotalRecord();
                fecetstr = binfo.getFacet() != null ? binfo.getFacet() : "";
            }
        }
        int pageSize = count / recordsperpage;
        if(count % recordsperpage > 0)
            pageSize = pageSize + 1;

        int searchCount = count;
        String prev = "", prevclose = "", next = "";
        String nextclose = "";
        int last = 0;    
        StringBuilder str = new StringBuilder();    
        str.append("<input type='hidden' name='nextValue' value='"+ (next_value) +"'/>");
        if (n == 0 && searchCount > recordsperpage)
        {
            next = "<li><a href=\"javascript: getresult('n','-1', '"+xssJs(fval)+"', '0')\" title='Next' aria-label='Next page'><i class='fa'>";
            nextclose = "</i></a></li>";
        }
        else if (n > 0 && searchCount > ((n*recordsperpage) + recordsperpage))
        {
            next = "<li><a href=\"javascript: getresult('n','-1', '"+xssJs(fval)+"', '0')\" title='Next' aria-label='Next page'><i class='fa'>";
            nextclose = "</i></a></li>";
            prev = "<li><a href=\"javascript: getresult('p','-1', '"+xssJs(fval)+"', '0')\" title='Prev' aria-label='Previous page'><i class='fa fa-angle-left'>";
            prevclose = "</i></a></li>";
        }
        else if (n > 0 && searchCount <= ((n*recordsperpage) + recordsperpage))
        {
            prev = "<li><a href=\"javascript: getresult('p','-1', '"+xssJs(fval)+"', '0')\" title='Prev' aria-label='Previous page'><i class='fa fa-angle-left'>";
            prevclose = "</i></a></li>";
            last = searchCount;
        }
        else
        {
           recordsperpage = searchCount;
        }
        int value =  n*recordsperpage + 1;
        int value1 =  last > 0 ? last : n*recordsperpage + recordsperpage;
        int test = n;
        int noOfPages = 1;
        if (recordsperpage > 0)
        {
            noOfPages = searchCount / recordsperpage;
            if (searchCount % recordsperpage > 0)
                noOfPages += 1;
        }    
        if(total > 0)
        {
            int alltotal = 0;
            if(fecetstr != null && !fecetstr.equals(""))
            {
                str.append("<div class='main_full'>");
                str.append("<div class=\"tabbable tabbable-tabdrop search_tab\">");
                str.append("<ul class=\"nav nav-pills\">");
                String sarr[] = fecetstr.split("##");
                if(sarr != null && sarr.length > 0)
                {                
                    StringBuilder fsb = new StringBuilder();
                    for(int f = 0; f < sarr.length; f++)
                    {
                        String farr[] = sarr[f].split(":");
                        String label = farr[0] != null ? farr[0] : "";
                        String val = farr[1] != null ? farr[1] : "";
                        
//                        checking if label not required
                        if (!sectionList.contains(label)) {
                            continue;
                        }
                   
                        alltotal += Integer.parseInt(val);
                        if(fval.equals(label))
                            fsb.append("<li class='active'><a href=\"javascript: getresult('s', '-1', '"+label+"', '1');\">"+(label)+" <span>"+(val)+"</span></a></li>");
                        else
                            fsb.append("<li><a href=\"javascript: getresult('s', '-1', '"+label+"', '1');\">"+(label)+" <span>"+(val)+"</span></a></li>");
                    }
                    if(fval.equals(""))                    
                        str.append("<li class='active'><a href=\"javascript: getresult('s', '-1', '', '1');\">All <span>"+(alltotal)+"</span></a></li>");
                    else
                        str.append("<li><a href=\"javascript: getresult('s', '-1', '', '1');\">All <span>"+(alltotal)+"</span></a></li>");
                    str.append(fsb.toString());
                    fsb.setLength(0);
                }
                str.append("</div>");
            }

            str.append("<div class='pagination'>");
            str.append("<div class='pagination_inner'>");
            str.append("<p>&nbsp;"+(value)+" to "+(value1)+" of "+(searchCount)+" records</p>");
            str.append("</div>");
            str.append("<div class='pagination_outer' role='navigation' aria-label='Pagination'>");
            str.append("<ul>");
            if(noOfPages > 1 && next_value != 1)
                str.append("<li><a href=\"javascript: getresult('n', '0', '"+xssJs(fval)+"', '0');\" title='First' aria-label='First page'><i class='fa fa-angle-double-left'></i></a></li>");
            str.append(prev+prevclose);
            int a1 = test - showsizelist;
            int a2 = test + showsizelist;
            for(int ii = a1; ii <= a2; ii++)
            {
                if(ii >= 0 && ii < noOfPages)
                {
                    if(ii == test)
                        str.append ("<li><a class='active' href='#' aria-current='page' aria-label='Page "+(ii+1)+"'>"+(ii+1)+"</a></li>");
                    else
                        str.append ("<li><a href=\"javascript: getresult('n', '"+ii+"', '"+xssJs(fval)+"', '0');\" aria-label='Page "+(ii+1)+"'>"+(ii+1)+"</a></li>");
                }
            }
            str.append(next+nextclose);
            if (noOfPages > 1 && next_value != noOfPages)
                 str.append("<li><a href=\"javascript: getresult('n','"+(noOfPages  - 1)+"', '"+xssJs(fval)+"', '0');\" title='Last' aria-label='Last page'><i class='fa fa-angle-double-right'></i></a></li>");
            str.append("</ul>");
            str.append("</div>");
            str.append("</div>");
            SearchInfo info = null;
            String page_title, page_date, page_url, page_text, page_keyword;
            for (int i = 0; i < total; i++)
            {
                info = (SearchInfo) list.get(i);
                if (info != null)
                {
                    page_title = (info.getPage_title() != null ? info.getPage_title() : "").intern();
                    page_date = (info.getPage_date() != null ? info.getPage_date() : "").intern();
                    page_url = (info.getPage_url() != null && !info.getPage_url().equals("") ? info.getPage_url() : "#").intern();
                    page_text = (info.getPage_text() != null ? info.getPage_text() : "").intern();
                    page_keyword = (info.getPage_keyword() != null ? info.getPage_keyword() : "").intern();
                    str.append("<div class='fixed-table-body tab_bg'>");
                    if(i % 2 == 0)
                        str.append("<div class='card-table-left'>");
                    else
                        str.append("<div class='card-table-left serch-alt'>");
                    str.append("<div class='search-div'>");
                    if(!page_title.equals(""))
                        str.append("<h2><a href=\""+xssUrl(page_url)+"\" class='search-title' target='_blank'>"+xssHtml(page_title)+"</a></h2>");
                    if(!page_date.equals(""))
                        str.append("<h5>"+xssEnc(page_date)+"</h5>");
                    if(!page_text.equals(""))
                        str.append("<p>"+xssHtml(page_text)+"</p>");
                    if(!page_keyword.equals(""))
                        str.append("<p><b>Keywords: </b>"+xssHtml(page_keyword)+"</p>");
                    if(!page_url.equals("#"))
                        str.append("<p><a href=\""+xssUrl(page_url)+"\" target='_blank'>"+xssEnc(page_url)+"</a></p>");
                    str.append("</div>");
                    str.append("</div>");
                    str.append("</div>");
                    info = null;
                }
            }
            list.clear();
            list = null;

            str.append("<div class='pagination btm-pagination'>");
            str.append("<div class='pagination_inner'>");
            str.append("<p>&nbsp;"+(value)+" to "+(value1)+" of "+(searchCount)+" records</p>");
            str.append("</div>");
            str.append("<div class='pagination_outer' role='navigation' aria-label='Pagination'>");
            str.append("<ul>");
            if(noOfPages > 1 && next_value != 1)
                str.append("<li><a href=\"javascript: getresult('n', '0', '"+xssJs(fval)+"', '0');\" title='First' aria-label='First page'><i class='fa fa-angle-double-left'></i></a></li>");
            str.append(prev+prevclose);
            for(int ii = a1; ii <= a2; ii++)
            {
                if(ii >= 0 && ii < noOfPages)
                {
                    if(ii == test)
                        str.append ("<li><a class='active' href='#' aria-current='page' aria-label='Page "+(ii+1)+"'>"+(ii+1)+"</a></li>");
                    else
                        str.append ("<li><a href=\"javascript: getresult('n', '"+ii+"', '"+xssJs(fval)+"', '0');\" aria-label='Page "+(ii+1)+"'>"+(ii+1)+"</a></li>");
                }
            }
            str.append(next+nextclose);
            if (noOfPages > 1 && next_value != noOfPages)
                 str.append("<li class=''><a href=\"javascript: getresult('n','"+(noOfPages  - 1)+"', '"+xssJs(fval)+"', '0');\" title='Last' aria-label='Last page'><i class='fa fa-angle-double-right'></i></a></li>");
            str.append("</ul>");
            str.append("</div>");
            str.append("</div>");
        }
        else
            str.append("<div class='pagination'><div class='pagination_inner'><p>No Records Available</p></div></div>");
        String s1 = str.toString();
        str.setLength(0);
        response.getWriter().write(s1);
        s1 = null;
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