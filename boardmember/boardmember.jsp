<%@page language="java" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"  %>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"  %>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt" %>
<%@page import="java.util.ArrayList" %>
<%@page import="java.io.File"%>
<%@page import="com.web.sebiweb.boardmember.*" %>
<jsp:useBean id="member" class="com.web.sebiweb.boardmember.BoardMember" scope="page"/>
<!DOCTYPE html>
<html lang="en">
<%
        try
        {
            BoardMemberInfo info = null;
            ArrayList memberList = new ArrayList();
            ArrayList list1 = new ArrayList();
            ArrayList list2 = new ArrayList();
            ArrayList list3 = new ArrayList();
            if (request.getAttribute("MEMBER_LIST") != null) {
                memberList = (ArrayList) request.getAttribute("MEMBER_LIST");
            }
            int total = memberList.size();
            if (memberList != null && total > 0) {
                for (int i = 0; i < total; i++) {
                    info = (BoardMemberInfo) memberList.get(i);
                    if (info != null) {
                        if (info.getMemberType() == 1) {
                            list1.add(info);
                        } else if (info.getMemberType() == 2) {
                            list2.add(info);
                        } else if (info.getMemberType() == 3) {
                            list3.add(info);
                        }
                    }
                    info = null;
                }
            }
            String viewPath = member.getMainPath("view_member_image");
            String addPath = member.getMainPath("add_member_image");
            int ch1 = 0, ch2 = 0, memberId = 0;
            String img = "", profile = "";
            String websitePath = member.getMainPath("website_path");
%>
<head>
    <meta charset="utf-8"/>
    <title>SEBI | Board Members</title>
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="lang" content="en" />
    <meta name="title" content = "SEBI | Board Members" />
    <meta name="description" content = "Securities and Exchange Board of India is made for protect the interests of investors in securities and to promote the development of, and to regulate the securities market and for matters connected therewith or incidental thereto" />
    <meta name="keywords" content = "Securities and Exchange Board of India, SEBI" />
    <link rel="shortcut icon" href="<%=websitePath%>images/icons/sebi-icon.png" type="text/css" media="all"/>
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1"/>
    <meta content="text/html; charset=utf-8" />
    <meta content="width=device-width, initial-scale=1" name="viewport" />
    <link rel="stylesheet" href="<%=websitePath%>fonts/fonts.css" type="text/css">
    <link rel="stylesheet" href="<%=websitePath%>css/reset.css" type="text/css" media="all"/>
    <link rel="stylesheet" href="<%=websitePath%>css/style.css" type="text/css" media="all"/>
    <link rel="stylesheet" href="<%=websitePath%>css/modal.css"/>
    <link rel="stylesheet" href="<%=websitePath%>css/webslidemenu.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/prettyPhoto.css" type="text/css" media="screen" />
    <link rel="stylesheet" href="<%=websitePath%>css/flexslider.css" type="text/css" media="screen" />
    <link rel="stylesheet" href="<%=websitePath%>css/responsive.css" type="text/css" media="all"/>    
    <!--[if IE 7]><link rel="stylesheet" href="<%=websitePath%>css/ie7.css" type="text/css" media="all" /><![endif]-->
    <!-- Javascript	================================================== -->
    <!--[if lt IE 9]>
    <script src="<%=websitePath%>js/html5.js"></script>
    <script src="<%=websitePath%>js/css3-mediaqueries.js"></script>
    <link rel="stylesheet" href="<%=websitePath%>css/ie.css" type="text/css" media="all" />
    <![endif]-->
    <script src="<%=websitePath%>js/common.js" type="text/javascript"></script>
    <script src="<%=websitePath%>js/commonsite.js" type="text/javascript"></script>
    <script src="<%=websitePath%>js/boardmember.js" type="text/javascript"></script>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
<body id="mainContainer">
    <html:form action="/boardmember/BoardMemberAction.do" onsubmit="return false;" styleClass="form-horizontal">
    <%@include file ="../header.jsp"%>
    <div class="wrapper clearfix" id="main-content" role="main">
        <nav class="cfc-main-header" aria-label="Breadcrumb">
            <ol class="cfc-breadcrumb">
                <li> <a href="<%=websitePath%>index.html" title="Go to Home Page">Home</a> </li>
                <li>&raquo;</li>
                <li> <a href="<%=websitePath%>about-sebi.html" title="Go to About SEBI Page">About SEBI</a> </li>
                <li>&raquo;</li>
                <li class="active_page">Board Members</li>
            </ol>
        </nav>
        <div id="member-wrapper" class="clearfix">
            <section class="inner-box clearfix">
                <h1>Board Members</h1>
                <div class="social-share-btn">
                    <script type="text/javascript" src="<%=websitePath%>js/sharenew.js"></script>
                </div>
<%
    total = list1.size();
    for (int j = 0; j < total; j++) {
        info = (BoardMemberInfo) list1.get(j);
        if (info != null) {
            memberId = info.getMemberId();
            img = info.getMemberImg();
            profile = info.getProfile();
            if(img != null && !img.equals(""))
            {
                ch1 = 0;
                img = img.replaceAll ("\\.", "_1.");
                File f = new File(addPath+img);
                if(f.exists())
                    ch1 = 1;
            }
            if(profile != null && !profile.equals(""))
            {
                ch2 = 0;
                File f = new File(addPath+profile);
                if(f.exists())
                    ch2 = 1;
            }
%>
                <div class="member-first">
                    <div class="member-pic member-left">
                        <span>
                            <%if(ch1 == 1) { %>
                                <input type="hidden" id="imgId<%= memberId %>" value="<%= img %>">
                                <figure><img src="<%= viewPath+img %>" alt="<%=info.getName()%>"/></figure>
                            <% } %>
                        </span>
                    </div>
                    <div class="member-info member-right">
                        <h3 id="nameId<%= memberId %>"><%= info.getName()%></h3>
                        <h4 id="typeId<%= memberId %>"><%= member.getMemberTypeById(info.getMemberType())%>, SEBI</h4>
                        <%if(ch2 == 1) { %>
                            <input type="hidden" id="profileId<%= memberId %>" value="<%= profile %>">
                            <p><a onclick="javascript: openModel('<%= info.getMemberId() %>');" class="pro-link" data-toggle="modal" data-target="#memberModel">
                                <strong style="cursor: pointer;">Profile</strong>
                            </a></p>
                        <% } %>
                    </div>
                    <div class="clearfix"> </div>
<%
        }
        info = null;
    }
%>
                </div>
            
<div style="margin-top:10px; margin-bottom:10px; margin-left:0px; margin-right:0px;" class="kp-divider"></div>
            <div class="four-round-wrapper">
                <div class="member-list">
                    <ul>
                        <h2>Whole-Time Members</h2>
<%
    total = list2.size();
    for (int j = 0; j < total; j++) {
        info = (BoardMemberInfo) list2.get(j);
        if (info != null) {
            memberId = info.getMemberId();
            img = info.getMemberImg();
            profile = info.getProfile();
            if(img != null && !img.equals(""))
            {
                ch1 = 0;
                img = img.replaceAll ("\\.", "_1.");
                File f = new File(addPath+img);
                if(f.exists())
                    ch1 = 1;
            }
            if(profile != null && !profile.equals(""))
            {
                ch2 = 0;
                File f = new File(addPath+profile);
                if(f.exists())
                    ch2 = 1;
            }            
%>
                        <li>
                            
                                <span><%if(ch1==1) { %>
                                    <input type="hidden" id="imgId<%= memberId %>" value="<%= img %>">
                                    <figure><img src="<%= viewPath+img %>" alt="<%=info.getName()%>"/></figure>
                                <% } %></span>
                            
                            <h3 id="nameId<%= memberId %>"><%= info.getName()%></h3>
                            <h4 id="typeId<%= memberId %>"><%= member.getMemberTypeById(info.getMemberType())%>, SEBI</h4>
                            <p style="padding-bottom:0px; margin-bottom:0px;"><em><%= info.getSection() != null ? info.getSection() : "" %>,</em></p>
                            <%if(ch2 == 1) { %>
                                <input type="hidden" id="profileId<%= memberId %>" value="<%= profile %>">
                                <p><a onclick="javascript: openModel('<%= info.getMemberId() %>');" class="pro-link" data-toggle="modal" data-target="#memberModel">
                                    <strong style="cursor: pointer;">Profile</strong>
                                </a></p>
                            <% } %>
                        </li>
<%
        }
        info = null;
    }
%>
</ul>
            </div>
        </div><div class="clear"></div>
        <div class="four-round-wrapper">
                <div class="member-list">
                    <ul>
                        <h2>Part-Time Members</h2>
<%
    total = list3.size();
    for (int j = 0; j < total; j++) {
        info = (BoardMemberInfo) list3.get(j);
        if (info != null) {
            img = info.getMemberImg();
            if(img != null && !img.equals(""))
            {
                ch1 = 0;
                img = img.replaceAll ("\\.", "_1.");
                File f = new File(addPath+img);
                if(f.exists())
                    ch1 = 1;
            }
%>
                        <li>
                            <span><%if(ch1==1) { %><figure><img src="<%= viewPath+img %>" alt="<%= info.getName()%>"/></figure><% } %></span>
                            <h3><%= info.getName()%></h3>
                            <h4><%= member.getMemberTypeById(info.getMemberType())%>, SEBI</h4>
                            <p style="padding-bottom:0px; margin-bottom:0px;"><em><%= info.getSection() != null ? info.getSection() : "" %>,</em></p>
                            <% if(info.getOther() != null && !info.getOther().equals("")) { %>
                            <h5><%= info.getOther() %></h5>
                            <% } %>
                        </li>
<%
        }
        info = null;
    }
%>
                    </ul>
                </div>
            </div>
           </section>
        </div>
    </div><div class="clearfix"></div>
    <div id='footer-aside'>
        <script type="text/javascript" src="<%=websitePath%>js/footer.js"></script>
    </div>
    <div id="memberModel" class="modal fade" role="dialog"></div>
    <script type="text/javascript" src="<%=websitePath%>js/emailtofriend.js"></script>
    <%@include file ="../logindiv.jsp"%>
    <script type='text/javascript' src="<%=websitePath%>js/jquery-2.2.4.min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/jquery.min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/b_min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/webslidemenu1.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/jquery-1.7.1.min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/sticky.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/custom.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/jquery.flexslider.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/jquery.prettyPhoto.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/cufon-yui.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script>
    
    <script type="text/javascript">
    function addLoadEvent(func) {
        var oldonload = window.onload;
        if (typeof window.onload != 'function') {
            window.onload = func;
        } else {
            window.onload = function() {
                if (oldonload) {
                    oldonload();
                }
            }
        }
    }
    addLoadEvent(setmenu('1'));
    addLoadEvent(chcklogin());
    addLoadEvent(getmarquee());
    addLoadEvent(function() {
    })
    </script>
    <script type="text/javascript">
        $("form").attr('autocomplete', 'off');
    </script>
    </html:form>
    </body>
<%
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            request.removeAttribute("MEMBER_LIST");
        }
%>
</html>