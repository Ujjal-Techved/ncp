<%@ page contentType="text/html; charset=UTF-8" %>
<%@page language="java" import="java.util.ArrayList"%>
<%@page import="java.io.File"%>
<%@page pageEncoding="UTF-8"%>
<%@page import="com.web.sebiweb.other.OtherInfo"%>

<%!
    /* Accessibility: plain-text, attribute-safe label from a title (tags removed, encoded). */
    private static String a11yLabel(String s) {
        if (s == null) return "";
        s = s.replaceAll("<[^>]*>", " ").replaceAll("\\s+", " ").trim();
        return s.replaceAll("&(?![a-zA-Z][a-zA-Z0-9]*;|#[0-9]+;|#[xX][0-9a-fA-F]+;)", "&amp;").replace("\"", "&quot;").replace("'", "&#39;").replace("<", "&lt;").replace(">", "&gt;");
    }
%>
<jsp:useBean id="other" class="com.web.sebiweb.other.Other" scope="page"/>
<%
try
{
    if(request.getMethod().equalsIgnoreCase("post"))
    {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");
        if(request.getParameter("intermediaryid") != null && !request.getParameter("intermediaryid").equals(""))
        {
            String intermediaryIds = request.getParameter("intermediaryid") != null && !request.getParameter("intermediaryid").equals("") ? other.replacefordir(request.getParameter("intermediaryid")) : "0";
            String heading = request.getParameter("heading") != null && !request.getParameter("heading").equals("") ? other.replacefordir(request.getParameter("heading")) : "";
            int intermediaryId = Integer.parseInt(intermediaryIds);
            String fees = other.getFees(intermediaryId);
            String str = fees+ "##" + heading;
            response.getWriter().write(str);
        }
        else
        {
            int showsizelist = other.getCountList("show_size_list");
            StringBuilder str = new StringBuilder();
            String search = request.getParameter("search") != null && !request.getParameter("search").equals("शीर्षक का नाम डालकर खोजें") ? other.replacefordir(request.getParameter("search")) : "";
            String mediaryTypes = request.getParameter("type") != null && !request.getParameter("type").equals("") ? other.replacefordir(request.getParameter("type")) : "0";
            String nextValue = request.getParameter("nextValue") != null && !request.getParameter("nextValue").equals("") ? other.replacefordir(request.getParameter("nextValue")) : "0";
            String page_value = request.getParameter("page") != null && !request.getParameter("page").equals("") && !request.getParameter("page").equals("Page No") ? other.replacefordir(request.getParameter("page")) : "0";
            String dodirects = request.getParameter("doDirect") != null && !request.getParameter("doDirect").equals("") ? other.replacefordir(request.getParameter("doDirect")) : "-1";
            int n = Integer.parseInt(nextValue);
            int mediaryType = Integer.parseInt(mediaryTypes);
            int dodirect = Integer.parseInt(dodirects);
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
            int recordsperpage = other.getCount();
            ArrayList list = new ArrayList();
            int count = 0;
            if(next1.equals("p") || next1.equals("n"))
                list = other.getIntermediaryListByNameHindi(mediaryType, search, n, recordsperpage, 2);
            else
                list = other.getIntermediaryListByNameHindi(mediaryType, search, 0, recordsperpage, 2);
            if(list.size() > 0)
            {
                OtherInfo cinfo = (OtherInfo) list.get(list.size() - 1);
                count = cinfo.getId();
                list.remove(list.size() - 1);
            }
            session.setAttribute("COUNT_LIST", count+"");
            session.setAttribute("INTERMEDIARY_TYPE", list);
            int pageSize = count / recordsperpage;
            if(count % recordsperpage > 0)
                pageSize = pageSize + 1;

            int intermediaryCount = count;
            String prev = "";
            String prevclose = "";
            String next = "";
            String nextclose = "";
            int last = 0;
            int total = list.size();
            str.append("<input type='hidden' name='totalpage' value="+ pageSize +" />");
            str.append("<input type='hidden' name='nextDel' value='"+ total +"'/>");
            str.append("<input type='hidden' name='nextValue' value='"+ (next_value) +"'/>");
            if (n == 0 && intermediaryCount > recordsperpage)
            {
                next = "<li><a href=\"javascript: searchFormIntermediary('n','-1')\" title='Next'><i class='fa'>";
                nextclose = "</i></a></li>";
            }
            else if (n > 0 && intermediaryCount > ((n*recordsperpage) + recordsperpage))
            {
                next = "<li><a href=\"javascript: searchFormIntermediary('n','-1')\" title='Next'><i class='fa'>";
                nextclose = "</i></a></li>";
                prev = "<li><a href=\"javascript: searchFormIntermediary('p','-1')\" title='Prev'><i class='fa fa-angle-left'>";
                prevclose = "</i></a></li>";
            }
            else if (n > 0 && intermediaryCount <= ((n*recordsperpage) + recordsperpage))
            {
                prev = "<li><a href=\"javascript: searchFormIntermediary('p','-1')\" title='Prev'><i class='fa fa-angle-left'>";
                prevclose = "</i></a></li>";
                last = intermediaryCount;
            }
            else
            {
               recordsperpage = intermediaryCount;
            }
            int value =  n*recordsperpage + 1;
            int value1 =  last > 0 ? last : n*recordsperpage + recordsperpage;
            int test = n;
            int noOfPages = 1;
            if (recordsperpage > 0)
            {
                noOfPages = intermediaryCount / recordsperpage;
                if (intermediaryCount % recordsperpage > 0)
                    noOfPages += 1;
            }

            if(total > 0)
            {
                str.append("<div class='pagination'>");
                    str.append("<div class='pagination_inner'>");
                    str.append("<p>&nbsp;"+(value)+" से "+(value1)+" (कुल "+(intermediaryCount)+" रिकॉर्ड)</p>");
                    str.append("</div>");
                    str.append("<div class='pagination_outer'>");
                    str.append("<ul>");
                    if(noOfPages > 1 && next_value != 1)
                        str.append("<li><a href=\"javascript: searchFormIntermediary('n', '0');\" title='First'><i class='fa fa-angle-double-left'></i></a></li>");
                    str.append(prev+prevclose);
                    int a1 = test - showsizelist;
                    int a2 = test + showsizelist;
                    for(int ii = a1; ii <= a2; ii++)
                    {
                        if(ii >= 0 && ii < noOfPages)
                        {
                            if(ii == test)
                            {
                                str.append ("<li><a class='active' href='#'>"+(ii+1)+"</a></li>");
                            }
                            else
                            {
                                str.append ("<li><a href=\"javascript: searchFormIntermediary('n', '"+ii+"');\">"+(ii+1)+"</a></li>");
                            }
                        }
                    }
                    str.append(next+nextclose);
                    if (noOfPages > 1 && next_value != noOfPages)
                         str.append("<li class=''><a href=\"javascript: searchFormIntermediary('n','"+(noOfPages  - 1)+"');\" title='Last'><i class='fa fa-angle-double-right'></i></a></li>");
                    str.append("</ul>");
                    str.append("</div>");
                str.append("</div>");

                str.append("<div class='main_full cause_detail'  style='margin-top:1%'>");
                str.append("<div class='table-scrollable'>");
                str.append("<table class='table table-striped table-bordered table-hover bordered fix_table'>");
                str.append("<thead>");
                str.append("<tr>");
                str.append("<th width='2%'>#</th>");
                if(mediaryType == 3)
                {
                    str.append("<th width='83%'>ब्यौरे</th>");
                    str.append("<th width='7%'>Fees</th>");
                }
                else
                {
                    str.append("<th width='90%'>ब्यौरे</th>");
                }
                str.append("<th width='8%'>Email</th>");
                str.append("</tr>");
                str.append("</thead>");
                str.append("<tbody>");
                OtherInfo info = null;
                int ch = 0;
                String file = "";
                String addPath = other.getMainPath("add_intermediary");
                String viewPath = other.getMainPath("view_intermediary");
                for (int i = 0; i < total; i++)
                {
                    ch = 0;
                    info = (OtherInfo) list.get(i);
                    if (info != null)
                    {
                        file = info.getFile();
                        if(file != null && !file.equals(""))
                        {
                            File f = new File(addPath+file);
                            if(f.exists())
                                ch = 1;
                        }
                        if(ch == 1)
                        {
                                str.append("<tr>");
                                str.append("<td>"+(((next_value - 1) * recordsperpage)+(i+1))+"</td>");
                                str.append("<td>");
                                    str.append("<ul class='tender-info'><li>");
                                        str.append("<a onclick=\"javascript: setIframe('"+ viewPath+file +"');\" href=\"javascript:void(0);\" title='"+ info.getTitle() +"' target='_blank' class='btn btn-info btn-lg' data-toggle='modal' data-target='#pdfModal'>"+ info.getTitle() +"</a>");
                                    str.append("</li></ul>");
                                str.append("</td>");
                                if(mediaryType == 3)
                                {
                                    if(info.getFees() != null && !info.getFees().equals(""))
                                    {
                                        str.append("<td class='email-icon'>");
                                        str.append("<a role='button' tabindex='0' aria-label='शुल्क - "+a11yLabel(info.getTitle())+"' onclick=\"javascript: showfees('"+info.getId()+"')\" style='cursor: pointer;' title='fees'>");
                                        str.append("<i class='fa fa-rupee' aria-hidden='true'></i>");
                                        str.append("</a>");
                                        str.append("</td>");
                                        //str.append("<td>"+(info.getFees() != null ? info.getFees() : "")+"</td>");
                                    }
                                    else
                                    {
                                        str.append("<td class='email-icon'>NA</td>");
                                    }
                                }
                                str.append("<td class='email-icon'>");
                                str.append("<a role='button' tabindex='0' aria-label='ईमेल - "+a11yLabel(info.getTitle())+"' onclick=\"javascript: sharemethod('4', '', '', '23', '"+ info.getId() +"'))\" data-toggle='modal' data-target='#mailModal'>");
                                str.append("<i class='fa fa-envelope-o' aria-hidden='true'></i></a>");
                                str.append("</td>");
                                str.append("</tr>");
                            }
                        }
                    }
                    str.append("</tbody>");
                    str.append("</table>");
                    str.append("</div>");
                    str.append("<br>");
                    str.append("</div>");
                    str.append("<br>");
                    str.append("<div class='pagination'>");
                    str.append("<div class='pagination_inner'>");
                    str.append("<p>&nbsp;"+(value)+" से "+(value1)+" (कुल "+(intermediaryCount)+" रिकॉर्ड)</p>");
                    str.append("</div>");
                    str.append("<div class='pagination_outer'>");
                    str.append("<ul>");
                    if(noOfPages > 1 && next_value != 1)
                        str.append("<li><a href=\"javascript: searchFormIntermediary('n', '0');\" title='First'><i class='fa fa-angle-double-left'></i></a></li>");
                    str.append(prev+prevclose);
                    for(int ii = a1; ii <= a2; ii++)
                    {
                        if(ii >= 0 && ii < noOfPages)
                        {
                            if(ii == test)
                            {
                                str.append ("<li><a class='active' href='#'>"+(ii+1)+"</a></li>");
                            }
                            else
                            {
                                str.append ("<li><a href='#'>"+(ii+1)+"</a></li>");
                            }
                        }
                    }
                    str.append(next+nextclose);
                    if (noOfPages > 1 && next_value != noOfPages)
                         str.append("<li class=''><a href=\"javascript: searchFormIntermediary('n','"+(noOfPages  - 1)+"');\" title='Last'><i class='fa fa-angle-double-right'></i></a></li>");
                    str.append("</ul>");
                    str.append("</div>");
                str.append("</div>");
            }
            else
            {
                str.append("<div class='pagination'>");
                str.append("<div class='pagination_inner'>");
                str.append("<p>"+ other.getMainPath("record_not_found")+"</p>");
                str.append("</div>");
                str.append("</div>");
            }
            String s1 = str.toString();
            response.getWriter().write(s1);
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