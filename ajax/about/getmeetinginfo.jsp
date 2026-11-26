<%@page contentType="text/html"%>
<%@page language="java" import="java.util.ArrayList"%>
<%@page import="java.io.File"%>
<%@page pageEncoding="UTF-8"%>
<%@page import="com.web.sebiweb.about.AboutInfo"%>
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
<jsp:useBean id="about" class="com.web.sebiweb.about.About" scope="page"/>
<%
try
{
    if(request.getMethod().equalsIgnoreCase("post"))
    {
        if(request.getParameter("year") != null)
        {
            String year = request.getParameter("year") != null && !request.getParameter("year").equals("") ? about.replacefordir(request.getParameter("year")) : "";
            ArrayList meetingDates = about.getMeetingDateListByYear(year, 0);
            int total = meetingDates.size();
            int meetingId = 0, ch1 = 0, ch2 = 0;
            AboutInfo info = null;
            String file1 = "", file2 = "",meetName="";
            String viewPath = about.getMainPath("view_meeting_file");
            String addPath = about.getMainPath("add_meeting_file");
            StringBuilder sb1 = new StringBuilder();
            StringBuilder sb2 = new StringBuilder();
            for(int i=0; i < total; i++)
            {
                info = (AboutInfo) meetingDates.get(i);
                if(info != null)
                {
                    if(i == (total-1))
                    {
                        meetingId = info.getMeetingId();
                        sb1.append("<li class='dp-item dp-selected' id='li"+info.getMeetingId()+"'><a href=\"javascript: fillTableDiv('"+ info.getMeetingId() +"','"+ info.getSubject() +"');\" title='"+info.getSubject()+"'>"+ info.getReportDate() +"</a></li>");
                        sb1.append("<input type='hidden' id='meetingId' value='"+info.getMeetingId()+"'/>");
                        meetName = info.getSubject();
                    }
                    else
                    {
                        sb1.append("<li class='dp-item' id='li"+info.getMeetingId()+"'><a href=\"javascript: fillTableDiv('"+ info.getMeetingId() +"','"+ info.getSubject() +"');\" title='"+info.getSubject()+"'>"+ info.getReportDate() +"</a></li>");
                    }
                }
            }
            total = 0;
            ArrayList meetingList = new ArrayList();
            if(meetingId > 0)
            {
                meetingList = about.getMeetingListById(meetingId, 0);
            }
            total = meetingList.size();
            if(total > 0)
            {
                sb2.append("<h2>"+xssEnc(meetName)+"</h2>");
                sb2.append("<div class='table-scrollable'>");
                sb2.append("<table class='table table-striped table-bordered table-hover bordered'>");
                sb2.append("<thead>");
                sb2.append("<tr>");
                sb2.append("<th width='7%' style='text-align:center;'>Sr. No.</th>");
                sb2.append("<th width='83%' style='text-align:center;'>Subject</th>");
                sb2.append("<th width='5%' style='text-align:center;'>Agenda</th>");
                sb2.append("<th width='5%' style='text-align:center;'>Decision</th>");
                sb2.append("</tr>");
                sb2.append("</thead>");
                sb2.append("<tbody>");
                info = null;
                String subject;
                for(int i=0; i < total; i++)
                {
                    ch1 = 0;
                    ch2 = 0;
                    info = (AboutInfo) meetingList.get(i);
                    if (info != null)
                    {
                        subject = info.getSubject() != null ? info.getSubject() : "";
                        file1 = info.getFile1();
                        file2 = info.getFile2();
                        if(file1 != null && !file1.equals(""))
                        {
                            File f1 = new File(addPath+file1);
                            if(f1.exists())
                                ch1 = 1;
                        }
                        if(file2 != null && !file2.equals(""))
                        {
                            File f2 = new File(addPath+file2);
                            if(f2.exists())
                                ch2 = 1;
                        }
                        sb2.append("<tr>");
                        sb2.append("<td style='text-align:center;'> "+ (i+1) +" </td>");
                        sb2.append("<td><ul><li><a href='#' title='"+subject+"'>"+ subject +"</a></li></ul></td>");
                        sb2.append("<td style='text-align:center;'>");
                        if(ch1 == 1)
                        {
                            sb2.append("<a onclick=\"javascript: setIframe('"+ viewPath+file1 +"');\" href=\"javascript:void(0);\" target='_blank' class='btn btn-info btn-lg' data-toggle=\"modal\" data-target=\"#pdfModal\"><i class='fa fa-file-pdf-o'></i></a>");
                        }
                        sb2.append("</td>");
                        sb2.append("<td style='text-align:center;'>");
                        if(ch2 == 1)
                        {
                            sb2.append("<a onclick=\"javascript: setIframe('"+ viewPath+file2 +"');\" href=\"javascript:void(0);\" target='_blank' class='btn btn-info btn-lg' data-toggle=\"modal\" data-target=\"#pdfModal\"><i class='fa fa-file-pdf-o'></i></a>");
                        }
                        sb2.append("</td>");
                        sb2.append("</tr>");
                    }
                }
                sb2.append("</tbody>");
                sb2.append("</table>");
                sb2.append("</div>");
            }
            else
            {
                sb2.append("<div class='pagination'>");
                sb2.append("<div class='pagination_inner'>");
                sb2.append("<p>"+ about.getMainPath("record_not_found")+"</p>");
                sb2.append("</div>");
                sb2.append("</div>");
            }
            response.getWriter().write(sb1+"#@#"+sb2);
        }
        else if(request.getParameter("meetingId") != null)
        {
            String meetingIds = request.getParameter("meetingId") != null && !request.getParameter("meetingId").equals("") ? about.replacefordir(request.getParameter("meetingId")) : "0";
//            String meetName = request.getParameter("meetingName") != null && !request.getParameter("meetingName").equals("") ? about.replaceforimg(about.replacefordir(request.getParameter("meetingName"))) : "";
            String meetName = request.getParameter("meetingName") != null && !request.getParameter("meetingName").equals("") ? request.getParameter("meetingName") : "";
            int meetingId = Integer.parseInt(meetingIds);
            ArrayList meetingList = new ArrayList();
            if(meetingId != 0)
            {
                meetingList = about.getMeetingListById(meetingId, 0);
            }
            int total = meetingList.size();
            int ch1 = 0, ch2 = 0;
            AboutInfo info = null;
            String subject = "", file1 = "", file2 = "";
            String viewPath = about.getMainPath("view_meeting_file");
            String addPath = about.getMainPath("add_meeting_file");
            StringBuilder sb1 = new StringBuilder();
            if(total > 0)
            {
                sb1.append("<h2>"+xssEnc(meetName)+"</h2>");
                sb1.append("<div class='table-scrollable'>");
                sb1.append("<table class='table table-striped table-bordered table-hover bordered'>");
                sb1.append("<thead>");
                sb1.append("<tr>");
                sb1.append("<th width='7%' style='text-align:center;'>Sr. No.</th>");
                sb1.append("<th width='83%' style='text-align:center;'>Subject "+ subject + "</th>");
                sb1.append("<th width='5%' style='text-align:center;'>Agenda</th>");
                sb1.append("<th width='5%' style='text-align:center;'>Decision</th>");
                sb1.append("</tr>");
                sb1.append("</thead>");
                sb1.append("<tbody>");
                for(int i=0; i < total; i++)
                {
                    ch1 = 0;
                    ch2 = 0;
                    info = (AboutInfo) meetingList.get(i);
                    if (info != null)
                    {
                        file1 = info.getFile1();
                        file2 = info.getFile2();
                        if(file1 != null && !file1.equals(""))
                        {
                            File f1 = new File(addPath+file1);
                            if(f1.exists())
                                ch1 = 1;
                        }
                        if(file2 != null && !file2.equals(""))
                        {
                            File f2 = new File(addPath+file2);
                            if(f2.exists())
                                ch2 = 1;
                        }
                        sb1.append("<tr>");
                        sb1.append("<td style='text-align:center;'> "+ (i+1) +" </td>");
                        sb1.append("<td><ul><li><a href='#' title='"+ info.getSubject() +"'>"+ info.getSubject() +"</a></li></ul></td>");
                        sb1.append("<td style='text-align:center;'>");
                        if(ch1 == 1)
                            sb1.append("<a href='"+ viewPath+file1 +"' target='_blank'><i class='fa fa-file-pdf-o'></i></a>");
                        sb1.append("</td>");
                        sb1.append("<td style='text-align:center;'>");
                        if(ch2 == 1)
                            sb1.append("<a href='"+ viewPath+file2 +"' target='_blank'><i class='fa fa-file-pdf-o'></i></a>");
                        sb1.append("</td>");
                        sb1.append("</tr>");
                    }
                }
                sb1.append("</tbody>");
                sb1.append("</table>");
                sb1.append("</div>");
            }
            else
            {
                sb1.append("<div class='pagination'>");
                sb1.append("<div class='pagination_inner'>");
                sb1.append("<p>"+ about.getMainPath("record_not_found")+"</p>");
                sb1.append("</div>");
                sb1.append("</div>");
            }
            response.getWriter().write(sb1.toString());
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