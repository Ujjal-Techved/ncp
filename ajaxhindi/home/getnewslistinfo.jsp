<%@ page contentType="text/html; charset=UTF-8" %>
<%@page language="java" import="java.util.ArrayList"%>
<%@page import="java.io.File"%>
<%@page pageEncoding="UTF-8"%>
<%@page import="com.web.sebiweb.home.HomeInfo"%>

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
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");
        int showsizelist = home.getCountList("show_size_list");
        StringBuilder str = new StringBuilder();
        String websitePath = home.getMainPath("website_path");
        String search = request.getParameter("search") != null && !request.getParameter("search").equals("Search by Title") ? home.replacefordir(request.getParameter("search")) : "";
        String fromDate = request.getParameter("fromDate") != null && !request.getParameter("fromDate").equals("DD-MM-YYYY") && !request.getParameter("fromDate").equals("undefined") ? home.replacefordir(request.getParameter("fromDate")) : "";
        String toDate = request.getParameter("toDate") != null && !request.getParameter("toDate").equals("DD-MM-YYYY") && !request.getParameter("toDate").equals("undefined") ? home.replacefordir(request.getParameter("toDate")) : "";
        String fromYear = request.getParameter("fromYear") != null && !request.getParameter("fromYear").equals("") && !request.getParameter("fromYear").equals("undefined") ? home.replacefordir(request.getParameter("fromYear")) : "";
        String toYear = request.getParameter("toYear") != null && !request.getParameter("toYear").equals("") && !request.getParameter("toYear").equals("undefined") ? home.replacefordir(request.getParameter("toYear")) : "";
        String nextValue = request.getParameter("nextValue") != null && !request.getParameter("nextValue").equals("") ? home.replacefordir(request.getParameter("nextValue")) : "0";
        String page_value = request.getParameter("page") != null && !request.getParameter("page").equals("") && !request.getParameter("page").equals("Page No") ? home.replacefordir(request.getParameter("page")) : "0";
        String deptIds = request.getParameter("deptId") != null && !request.getParameter("deptId").equals("") ? home.replacefordir(request.getParameter("deptId")) : "-1";
        String sids = request.getParameter("sid") != null && !request.getParameter("sid").equals("") ? home.replacefordir(request.getParameter("sid")) : "-1";
        String ssids = request.getParameter("ssid") != null && !request.getParameter("ssid").equals("") ? home.replacefordir(request.getParameter("ssid")) : "-1";
        String smids = request.getParameter("smid") != null && !request.getParameter("smid").equals("") ? home.replacefordir(request.getParameter("smid")) : "-1";
        String cids = request.getParameter("cid") != null && !request.getParameter("cid").equals("") ? home.replacefordir(request.getParameter("cid")) : "-1";
        String ssidhiddens = request.getParameter("ssidhidden") != null && !request.getParameter("ssidhidden").equals("") && !request.getParameter("ssidhidden").equals("undefined") ? home.replacefordir(request.getParameter("ssidhidden")) : "-1";
        String intmids = request.getParameter("intmid") != null && !request.getParameter("intmid").equals("") ? home.replacefordir(request.getParameter("intmid")) : "-1";
        String dodirects = request.getParameter("doDirect") != null && !request.getParameter("doDirect").equals("") ? home.replacefordir(request.getParameter("doDirect")) : "-1";
        int n = Integer.parseInt(nextValue);
        int dodirect = Integer.parseInt(dodirects);
        int deptId = Integer.parseInt(deptIds);
        int sid = Integer.parseInt(sids);
        int ssid = Integer.parseInt(ssids);
        int smid = Integer.parseInt(smids);
        int cid = Integer.parseInt(cids);
        int ssidhidden = Integer.parseInt(ssidhiddens);
        int intmid = Integer.parseInt(intmids);
        if(!fromYear.equals(""))
        {
            fromDate = "01-04-"+fromYear;
        }
        if(!toYear.equals(""))
        {
            toDate = "31-03-"+toYear;
        }
        int m = n;
        int next_value = 0;
        int pg_val = Integer.parseInt(page_value);
        String next1 = home.replacefordir(request.getParameter("next"));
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
        int recordsperpage = home.getCount();
        ArrayList list = new ArrayList();
        int count = 0;
        if(next1.equals("p") || next1.equals("n"))
        {
            if(ssid == Integer.parseInt(home.getMainPath("ssid_actReg")))
                list = home.getEntryByNameHindi(search, fromDate, toDate, deptId, sid, ssid, -1, cid, smid, intmid, n, recordsperpage,"desc");
            else if(ssid == Integer.parseInt(home.getMainPath("ssid_rulesReg")))
                list = home.getEntryByNameHindi(search, fromDate, toDate, deptId, sid, ssid, -1, cid, smid, intmid, n, recordsperpage,"desc");
            else if(ssid == Integer.parseInt(home.getMainPath("ssid_regulation")))
                list = home.getEntryByNameHindi(search, fromDate, toDate, deptId, sid, ssid, -1, cid, smid, intmid, n, recordsperpage,"desc");
            else
                list = home.getEntryByNameHindi(search, fromDate, toDate, deptId, sid, ssid, smid, cid, 0, intmid, n, recordsperpage,"desc");
        }
        else
        {
            if(ssid == Integer.parseInt(home.getMainPath("ssid_actReg")))
                list = home.getEntryByNameHindi(search, fromDate, toDate, deptId, sid, ssid, -1, cid, smid, intmid, 0, recordsperpage,"desc");
            else if(ssid == Integer.parseInt(home.getMainPath("ssid_rulesReg")))
                list = home.getEntryByNameHindi(search, fromDate, toDate, deptId, sid, ssid, -1, cid, smid, intmid, 0, recordsperpage,"desc");
            else if(ssid == Integer.parseInt(home.getMainPath("ssid_regulation")))
                list = home.getEntryByNameHindi(search, fromDate, toDate, deptId, sid, ssid, -1, cid, smid, intmid, 0, recordsperpage,"desc");
            else
                list = home.getEntryByNameHindi(search, fromDate, toDate, deptId, sid, ssid, smid, cid, 0, intmid, 0, recordsperpage,"desc");
        }
        if(list.size() > 0)
        {
            HomeInfo cinfo = (HomeInfo) list.get(list.size() - 1);
            count = cinfo.getEntryId();
            list.remove(list.size() - 1);
        }
        session.setAttribute("COUNT_LIST", count+"");
        session.setAttribute("ENTRY_LIST_HINDI", list);
        int pageSize = count / recordsperpage;
        if(count % recordsperpage > 0)
            pageSize = pageSize + 1;

        int newsCount = count;
        String prev = "";
        String prevclose = "";
        String next = "";
        String nextclose = "";
        int last = 0;
        int total = list.size();
        str.append("<input type='hidden' name='totalpage' value="+ pageSize +" />");
        str.append("<input type='hidden' name='nextDel' value='"+ total +"'/>");
        str.append("<input type='hidden' name='nextValue' value='"+ (next_value) +"'/>");
        if (n == 0 && newsCount > recordsperpage)
        {
            next = "<li><a href=\"javascript: searchFormNewsList('n','-1')\" title='Next' aria-label='अगला पृष्ठ'><i class='fa'>";
            nextclose = "</i></a></li>";
        }
        else if (n > 0 && newsCount > ((n*recordsperpage) + recordsperpage))
        {
            next = "<li><a href=\"javascript: searchFormNewsList('n','-1')\" title='Next' aria-label='अगला पृष्ठ'><i class='fa'>";
            nextclose = "</i></a></li>";
            prev = "<li><a href=\"javascript: searchFormNewsList('p','-1')\" title='Prev' aria-label='पिछला पृष्ठ'><i class='fa fa-angle-left'>";
            prevclose = "</i></a></li>";
        }
        else if (n > 0 && newsCount <= ((n*recordsperpage) + recordsperpage))
        {
            prev = "<li><a href=\"javascript: searchFormNewsList('p','-1')\" title='Prev' aria-label='पिछला पृष्ठ'><i class='fa fa-angle-left'>";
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
            if(smid == 1)
            {
                str.append("<div class='main_full'>");
                str.append("<div class='alert-success'>");
                str.append("<strong>दावात्याग:</strong>");
                str.append("प्रतिभूति अपीलीय न्यायाधिकरण (सैट) द्वारा 6 जुलाई, 2015 के बाद पारित किए गए आदेशों को देखने के लिए कृपया&nbsp;<a href=\"http://sat.gov.in/scripts/search.asp\" style='color:blue' aria-label='सैट द्वारा 6 जुलाई, 2015 के बाद पारित आदेश sat.gov.in पर देखें'>यहाँ क्लिक करें &nbsp;<em class='fa fa-external-link'></em></a>");
                str.append("</div>");
                str.append("</div>");
            }
            else if(smid == 6)
            {
                str.append("<div class='pay_now alert-success' style='font-size: 12px;'>1 जून, 2019 से पारित किए जाने वाले आदेशों में लगाई गई न्यायनिर्णयन शास्तियों (अड्जूडिकेशन पेनल्टीज़) के ऑनलाइन भुगतान के लिए यहाँ क्लिक करें ");
                str.append("<a href='https://siportal.sebi.gov.in/intermediary/AOPaymentGateway.html' target='_blank'>भुगतान करें</a>");
                str.append("</div>");
            }
            else if(smid == 3)
            {
                str.append("<div class='pay_now alert-success' style='font-size: 12px;'>निपटारे की स्कीम (सेटलमेंट स्कीम), 2020 के संबंध में ऑनलाइन भुगतान हेतु यहाँ क्लिक करें ");
                str.append("<a href='https://siportal.sebi.gov.in/intermediary/AOPaymentGateway.html' target='_blank'>भुगतान करें</a>");
                str.append("</div>");
            }
            else if(smid == 2)
            {
                str.append("<div class='pay_now alert-success' style='font-size: 12px;'>भारतीय प्रतिभूति और विनिमय बोर्ड अधिनियम, 1992 (सेबी एक्ट, 1992) की धारा 11ख (2) [11बी (2)] के तहत 1 सितम्बर, 2020 को या उसके बाद पारित किए गए आदेशों के माध्यम से लगाई गई शास्तियों (पेनल्टी) के ऑनलाइन भुगतान के लिए यहाँ क्लिक करें  ");
                str.append("<a href='https://siportal.sebi.gov.in/intermediary/AOPaymentGateway.html' target='_blank'>भुगतान करें</a>");
                str.append("</div>");
            }
            if(smid == 0 && ssidhidden == 7){
                str.append("<div class='navcentre'> <ul> <li><a class='active' tabindex='212'><i class='fa fa-sitemap'></i> Active </a></li> <li><a href='javascript: showCircularArchive();' tabindex='213'><i class='fa  fa-table'></i> Archive </a></li> </ul> </div>");
            }
            if( ssidhidden == 39){
                str.append("<div class='navcentre'> <ul> <li><a class='active' tabindex='212'><i class='fa fa-sitemap'></i> Active </a></li> <li><a href='javascript: showMufunDraArchive();' tabindex='213'><i class='fa  fa-table'></i> Archive </a></li> </ul> </div>");
            }
            if( ssidhidden == 4){
                str.append("<div class='navcentre'> <ul> <li><a class='active' tabindex='212'><i class='fa fa-sitemap'></i> Updated List </a></li> <li><a href='javascript: showGeneralOrderArchive();' tabindex='213'><i class='fa  fa-table'></i>  Historical Data </a></li> </ul> </div>");
            }
            if( ssidhidden == 5){
                str.append("<div class='navcentre'> <ul> <li><a class='active' tabindex='212'><i class='fa fa-sitemap'></i> Updated List </a></li> <li><a href='javascript: showGuidelineArchive();' tabindex='213'><i class='fa  fa-table'></i>  Historical Data </a></li> </ul> </div>");
            }
            if( ssidhidden == 6){
                str.append("<div class='navcentre'> <ul> <li><a class='active' tabindex='212'><i class='fa fa-sitemap'></i> Updated List </a></li> <li><a href='javascript: showMastercirCularArchive();' tabindex='213'><i class='fa  fa-table'></i>  Historical Data </a></li> </ul> </div>");
            }
            if(smid == 0 && ssidhidden == 11){
                str.append("<div class='navcentre'> <ul> <li><a class='active' tabindex='212'><i class='fa fa-sitemap'></i> Active </a></li> <li><a href='javascript: showTradingArchive();' tabindex='213'><i class='fa  fa-table'></i> Archive </a></li> </ul> </div>");
            }
            str.append("<div class='pagination'>");
            str.append("<div class='pagination_inner'>");
            str.append("<p>&nbsp;"+(value)+" से "+(value1)+" (कुल "+(newsCount)+" रिकॉर्ड)</p>");
            str.append("</div>");
            str.append("<div class='pagination_outer' role='navigation' aria-label='पृष्ठ संख्या'>");
            str.append("<ul>");
            if(noOfPages > 1 && next_value != 1)
                str.append("<li><a href=\"javascript: searchFormNewsList('n', '0');\" title='First' aria-label='पहला पृष्ठ'><i class='fa fa-angle-double-left'></i></a></li>");
            str.append(prev+prevclose);
            int a1 = test - showsizelist;
            int a2 = test + showsizelist;
            for(int ii = a1; ii <= a2; ii++)
            {
                if(ii >= 0 && ii < noOfPages)
                {
                    if(ii == test)
                    {
                        str.append ("<li><a class='active' href='#' aria-current='page' aria-label='पृष्ठ "+(ii+1)+"'>"+(ii+1)+"</a></li>");
                    }
                    else
                    {
                        str.append ("<li><a href=\"javascript: searchFormNewsList('n', '"+ii+"');\" aria-label='पृष्ठ "+(ii+1)+"'>"+(ii+1)+"</a></li>");
                    }
                }
            }
            str.append(next+nextclose);
            if (noOfPages > 1 && next_value != noOfPages)
                str.append("<li class=''><a href=\"javascript: searchFormNewsList('n','"+(noOfPages  - 1)+"');\" title='Last' aria-label='अंतिम पृष्ठ'><i class='fa fa-angle-double-right'></i></a></li>");
            str.append("</ul>");
            str.append("</div>");
            str.append("</div>");

            str.append("<div class='main_full top_space'>");
            str.append("<div class='table-scrollable'>");
            str.append("<table class='table table-striped table-bordered table-hover bordered fix_table dataTable no-footer' id='sample_1' role='grid' aria-describedby='sample_1_info'>");
            str.append("<thead>");
            str.append("<tr role='row'>");
            str.append("<th style='width:18%'>तारीख</th>");
            if(ssid == 23)
                str.append("<th>PR No.</th>");
            str.append("<th>शीर्षक</th>");
            if(ssid == 24)
            {
                str.append("<th>हिन्दी</th>");
                str.append("<th>अंग्रेजी</th>");
            }
            str.append("</tr>");
            str.append("</thead>");
            HomeInfo info = null;
            String title, reportDate,urlHindi,prno,ext;
            for (int i = 0; i < total; i++)
            {
                info = (HomeInfo) list.get(i);
                if (info != null)
                {                    
                    title = xssHtml(info.getTitle());
                    reportDate = xssEnc(info.getEntryDate());
                    urlHindi = (info.getUrlHindi() != null ? info.getUrlHindi() : "").intern();
                    prno = xssEnc(info.getDdlValue());
                    ext = "";
                    if(info.getFolderName().lastIndexOf(".") != -1)
                        ext = info.getFolderName().substring(info.getFolderName().lastIndexOf("."));
                    if(ext.equals(".rar") || ext.equals(".zip"))
                        ext = "download";
                    else
                        ext="";
                    str.append("<tr role='row' class='odd'>");
                    str.append("<td>"+home.changeMonthShort(reportDate)+"</td>");
                    if(ssid == 23)
                        str.append("<th>"+prno+"</th>");
                    if(info.getSubsectionId() != 24)
                    {
                        str.append("<td><a href='"+xssUrl(websitePath+info.getFolderName())+"' "+ext+" title=\""+xssText(info.getTitle())+"\" target=\"_blank\" class='points'>"+title +"</a></td>");
                    }
                    else
                    {
                        str.append("<td>"+title+"</td>");
                        str.append("<td>");
                            if(!urlHindi.equals("")) 
                                str.append("<a href='"+xssUrl(websitePath+urlHindi)+"' title=\""+xssText(info.getTitle())+"\" target=\"_blank\" class='points'>हिन्दी</a>");
                            else
                                str.append("-");
                        str.append("</td>");
                        str.append("<td><a href='"+xssUrl(websitePath+info.getFolderName())+"' "+ext+" target=\"_blank\" class='points'>अंग्रेजी</a></td>");
                    }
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
                str.append("<p>&nbsp;"+(value)+" से "+(value1)+" (कुल "+(newsCount)+" रिकॉर्ड) </p>");
                str.append("</div>");
                str.append("<div class='pagination_outer' role='navigation' aria-label='पृष्ठ संख्या'>");
                str.append("<ul>");
                if(noOfPages > 1 && next_value != 1)
                    str.append("<li><a href=\"javascript: searchFormNewsList('n', '0');\" title='First' aria-label='पहला पृष्ठ'><i class='fa fa-angle-double-left'></i></a></li>");
                str.append(prev+prevclose);
                for(int ii = a1; ii <= a2; ii++)
                {
                    if(ii >= 0 && ii < noOfPages)
                    {
                        if(ii == test)
                        {
                            str.append ("<li><a class='active' href='#' aria-current='page' aria-label='पृष्ठ "+(ii+1)+"'>"+(ii+1)+"</a></li>");
                        }
                        else
                        {
                            str.append ("<li><a href=\"javascript: searchFormNewsList('n', '"+ii+"');\" aria-label='पृष्ठ "+(ii+1)+"'>"+(ii+1)+"</a></li>");
                        }
                    }
                }
                str.append(next+nextclose);
                if (noOfPages > 1 && next_value != noOfPages)
                     str.append("<li class=''><a href=\"javascript: searchFormNewsList('n','"+(noOfPages  - 1)+"');\" title='Last' aria-label='अंतिम पृष्ठ'><i class='fa fa-angle-double-right'></i></a></li>");
                str.append("</ul>");
                str.append("</div>");
            str.append("</div>");
        }
        else
        {
           str.append("<div class='pagination'>");
            str.append("<div class='pagination_inner'>");
            str.append("<p>"+home.getMainPath("record_not_found")+"</p>");
            str.append("</div>");
            str.append("</div>");
        }
        if(smid == 2)
        {
            str.append("<div class='main_full' style='margin-bottom:10px;'>");
            str.append("<div class='alert-success'>");
            str.append("<strong>11 B Order Summary</strong> <a href=\"javascript:void(0)\" onclick=\"document.getElementById('light').style.display='block';document.getElementById('fade').style.display='block'\">Click here</a>");
            str.append("<div id='light' class='white_content'><div class='contholder'><h4>11 B Order Summary</h4>");
            str.append("<a class='dclose' href=\"javascript:void(0)\" onclick=\"document.getElementById('light').style.display='none';document.getElementById('fade').style.display='none'\" title='close'><span aria-hidden='true'>×</span></a></div>");
            str.append("<div class='table-scrollable table-scrollable-borderless' style='overflow:auto;overflow-y:scroll;width: 275px;height:125px;margin-top: 19px;'>");
            str.append("<table class='table table-striped table-hover ordersum'>");
            str.append("<thead>");
            str.append("<tr style='line-height: 26px;'>");
            str.append("<th>Year</th>");
            str.append("<th>Download File</th>");
            str.append("</tr>");
            str.append("</thead>");
            str.append("<tbody>");
            str.append("<tr style='line-height: 26px;'>");
            str.append("<td>2020 </td>");
            str.append("<td class='dwnld-icon'><a href='https://www.sebi.gov.in/enforcement/orders/Order-11B-2020.xlsx' title='Download' style='cursor:pointer;'><i class='fa fa-download' aria-hidden='true'></i></a></td>");
            str.append("</tr>");
            str.append("<tr style='line-height: 26px;'>");
            str.append("<td>2019 </td>");
            str.append("<td class='dwnld-icon'><a href='https://www.sebi.gov.in/enforcement/orders/Order-11B-2019.xlsx' title='Download' style='cursor:pointer;'><i class='fa fa-download' aria-hidden='true'></i></a></td>");
            str.append("</tr>");
            str.append("<tr style='line-height: 26px;'>");
            str.append("<td>2018 </td>");
            str.append("<td class='dwnld-icon'><a href='https://www.sebi.gov.in/enforcement/orders/Order-11B-2018.xlsx' title='Download' style='cursor:pointer;'><i class='fa fa-download' aria-hidden='true'></i></a></td>");
            str.append("</tr>");
            str.append("<tr style='line-height: 26px;'>");
            str.append("<td>2017 </td>");
            str.append("<td class='dwnld-icon'><a href='https://www.sebi.gov.in/enforcement/orders/Order-11B-2017.xlsx' title='Download' style='cursor:pointer;'><i class='fa fa-download' aria-hidden='true'></i></a></td>");
            str.append("</tr>");
            str.append("<tr style='line-height: 26px;'>");
            str.append("<td>2016 </td>");
            str.append("<td class='dwnld-icon'><a href='https://www.sebi.gov.in/enforcement/orders/Order-11B-2016.xlsx' title='Download' style='cursor:pointer;'><i class='fa fa-download' aria-hidden='true'></i></a></td>");
            str.append("</tr>");
            str.append("<tr style='line-height: 26px;'>");
            str.append("<td>2015 </td>");
            str.append("<td class='dwnld-icon'><a href='https://www.sebi.gov.in/enforcement/orders/Order-11B-2015.xlsx' title='Download' style='cursor:pointer;'><i class='fa fa-download' aria-hidden='true'></i></a></td>");
            str.append("</tr>");
            str.append("<tr>");
            str.append("<td>2014 </td>");
            str.append("<td class='dwnld-icon'><a href='https://www.sebi.gov.in/enforcement/orders/Order-11B-2014.xlsx' title='Download' style='cursor:pointer;'><i class='fa fa-download' aria-hidden='true'></i></a></td>");
            str.append("</tr>");
            str.append("</tbody>");
            str.append("</table>");
            str.append("</div>");
            str.append("</div>");
            str.append("<div id='fade'></div>");
            str.append("</div>");
             str.append("<div style='margin-top: 10px;'>");
            str.append("<b>Disclaimer:</b> Data is provided for convenience. In case of any discrepancy, kindly refer to the original order on website.<br/>");
            str.append("\"Some of the orders may have been appealed in SAT/SC and directions may be stayed or set aside. Information regarding filing of appeal / status of appeal is not incorporated in the data.\"");
            str.append("</div>");
            str.append("</div>");
        }

        String sText = request.getParameter("sText") != null && !request.getParameter("sText").equals("") ? xssEnc(request.getParameter("sText")) : "";
        String ssText = request.getParameter("ssText") != null && !request.getParameter("ssText").equals("") ? xssEnc(request.getParameter("ssText")) : "";
        String smText = request.getParameter("smText") != null && !request.getParameter("smText").equals("") ? xssEnc(request.getParameter("smText")) : "";
        StringBuilder sb = new StringBuilder();
        sb.append("<li><a href='"+websitePath+"index.html'>  मुख पृष्ठ  </a> </li>");
        sb.append("<li role='none' aria-hidden='true'>&raquo;</li>");
        sb.append("<li><a href='"+websitePath+(sText.toLowerCase())+".html'>"+sText+"</a></li>");
        if(smid > 0 && smText != null && !smText.equals(""))
        {
            sb.append("<li role='none' aria-hidden='true'>&raquo;</li>");
            sb.append("<li><a href='/sebiweb/home/HomeAction.do?doListing=yes&sid="+sid+"&ssid="+ssid+"'>"+ssText+"</a></li>");
            sb.append("<li role='none' aria-hidden='true'>&raquo;</li>");
            sb.append("<li class='active_page'>"+smText+"</li>");
        }
        else if(smid <= 0 && ssid > 0)
        {
            sb.append("<li role='none' aria-hidden='true'>&raquo;</li>");
            sb.append("<li class='active_page'>"+ssText+"</li>");
        }
        String s1 = str.toString();
        s1 = s1 + "#@#" + sb.toString();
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