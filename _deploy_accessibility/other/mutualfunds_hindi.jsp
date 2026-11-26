<%@ page contentType="text/html; charset=UTF-8" %>
<%@page language="java" %>
<%@page import="java.util.ArrayList"%>
<%@taglib uri="/WEB-INF/struts-html-el.tld" prefix="html"%>
<%@taglib uri="/WEB-INF/c.tld" prefix="c"%>
<%@taglib uri="/WEB-INF/fmt.tld" prefix="fmt"%>
<%@page import="com.web.sebiweb.other.OtherInfo" %>
<jsp:useBean id="other" class="com.web.sebiweb.other.Other" scope="page"/>
<!DOCTYPE html>
<html lang="hi">
<%
try
{
    String fromDate = request.getParameter("fromDate") != null && !request.getParameter("fromDate").equals("DD-MM-YYYY") ? other.changeDateSearch(request.getParameter("fromDate")) : "";
    String toDate = request.getParameter("toDate") != null && !request.getParameter("toDate").equals("DD-MM-YYYY") ? other.changeDateSearch(request.getParameter("toDate")) : "";
    ArrayList list = other.getMfdGraph(fromDate, toDate);
    int total = list.size();
    String dates = "", line1 = "", line2 = "";
    if(fromDate.equals("") || toDate.equals(""))
    {
        for (int i = (total-1); i >= 0; i--)
        {
            OtherInfo info = (OtherInfo) list.get(i);
            if(info != null)
            {
                if(dates.equals(""))
                {
                    dates = "\""+(info.getDate() != null ? info.getDate() : "")+"\"";
                    line1 = ""+info.getEquitynet();
                    line2 = ""+info.getDebtnet();
                }
                else
                {
                    dates += ", \""+(info.getDate() != null ? info.getDate() : "")+"\"";
                    line1 += ", "+info.getEquitynet();
                    line2 += ", " + info.getDebtnet();
                }                
            }
            if(fromDate.equals("") && i == total-1)
                fromDate = info.getDatecal() != null ? info.getDatecal() : "";
            if(toDate.equals("") && i == 0)
                toDate = info.getDatecal() != null ? info.getDatecal() : "";
        }
    }
    else
    {
        for (int i = 0; i < total; i++)
        {
            OtherInfo info = (OtherInfo) list.get(i);
            if(info != null)
            {
                if(dates.equals(""))
                {
                    dates = "\""+(info.getDate() != null ? info.getDate() : "")+"\"";
                    line1 = ""+info.getEquitynet();
                    line2 = ""+info.getDebtnet();
                }
                else
                {
                    dates += ", \""+(info.getDate() != null ? info.getDate() : "")+"\"";
                    line1 += ", "+info.getEquitynet();
                    line2 += ", " + info.getDebtnet();
                }
            }            
        }
    }
    String websitePath = other.getMainPath("hindi_website_add_path");
    String websitePathcommon = other.getMainPath("website_path");
%>
<head>
    <meta charset="utf-8" />
    <meta name="lang" content="hi" />
    <title>सेबी | Mutual Fund Investments</title>
    <meta name="title" content = "सेबी | Mutual Fund Investments" />
    <meta name="description" content = "भारतीय प्रतिभूति और विनिमय बोर्ड (सेबी) की उद्देशिका में सेबी के मूल कार्यों का उल्लेख इस प्रकार है - प्रतिभूतियों (सिक्यूरिटीज़) में निवेश करने वाले निवेशकों के हितों का संरक्षण करना, प्रतिभूति बाजार (सिक्यूरिटीज़ मार्केट) के विकास का उन्नयन करना तथा उसे विनियमित करना और उससे संबंधित या उसके आनुषंगिक विषयों का प्रावधान करना ।" />
    <meta name="keywords" content = "भारतीय प्रतिभूति और विनिमय बोर्ड, सेबी " />
    <link rel="shortcut icon" href="/images/icons/sebi-icon.png" type="text/css" media="all" />
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
    <link rel="stylesheet" href="<%=websitePathcommon%>css/date_picker2.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePathcommon%>css/reset.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePath%>css/style.css" type="text/css" media="all" />
    <link rel="stylesheet" href="/css/modal.css" type="text/css" />
    <link rel="stylesheet" href="<%=websitePathcommon%>css/webslidemenu.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePathcommon%>css/responsive.css" type="text/css" media="all" />
    <link rel="stylesheet" href="<%=websitePathcommon%>fonts/fonts.css" type="text/css" />
    
    <!--[if IE 7]><link rel="stylesheet" href="<%=websitePathcommon%>css/ie7.css" type="text/css" media="all" /><![endif]-->
    <!-- Javascript
    ================================================== -->
    <!--[if lt IE 9]>
        <script src="<%=websitePathcommon%>js/html5.js"></script>
        <script src="<%=websitePathcommon%>js/css3-mediaqueries.js"></script>
        <link rel="stylesheet" href="<%=websitePathcommon%>css/ie.css" type="text/css" media="all" />
    <![endif]-->
    <script src="<%=websitePathcommon%>js/common.js" type="text/javascript"></script>
    <script src="<%=websitePath%>js/commonsite.js" type="text/javascript"></script>
    <script type="text/javascript">
        function searchGraph()
        {
            if(checkSearch(document.otherForm.fromDate, document.otherForm.toDate))
            {
                document.otherForm.action = "mutualfunds.jsp";
                document.otherForm.submit();
            }
        }
    </script>
        <link rel="stylesheet" href="<%=websitePath%>css/a11y-fixes.css" type="text/css" media="all" />
        <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
    </head>
<body id="mainContainer">
<form name="otherForm" method="post" onsubmit="return false;">
    <%@include file ="../header.jsp"%>
    <div class="wrapper clearfix" id="main-content" role="main">
        <nav class="cfc-main-header" aria-label="Breadcrumb">
            <ol class="cfc-breadcrumb">
                <li> <a href="<%=websitePath%>index.html" class="breadcrum-action"> मुख पृष्ठ </a></li>
                <li>&raquo;</li>
                <li> <a href="<%=websitePath%>statistics/statistics.html"> सांख्यिकी </a></li>
                <li>&raquo;</li>
                <li class="active_page"> पारस्परिक निधियों (म्यूचुअल फंड्स) के निवेश </li>
            </ol>
        </nav>
        <div id="member-wrapper" class="clearfix">
            <section class="inner-box clearfix">
                <h1>Mutual Fund Investments
                </h1>                
                <div class="social-share-btn">
                    <script type="text/javascript" src="<%=websitePathcommon%>js/sharenew.js"></script>
                </div>
                <div class="about-l statistics">                    
                    <div class="table-sec table-sec-statistics">
                        <ul>
                            <li><a href="/sebiweb/other/OtherAction.do?doMfdHindi=yes&type=1" title="Latest">Latest</a></li>
                            <li><a href="#" title="Funds mobilised and total assets- according to investment objectives">Funds mobilised and total assets- according to investment objectives</a></li>
                        </ul>
                    </div>
                    <div class="table-sec table-sec-statistics">
                        <ul>
                            <li><a href="/sebiweb/other/OtherAction.do?doMfdHindi=yes&type=2" title="Current Month">Current Month</a></li>
                            <li><a href="#" title="Unit Holding Pattern of Mutual Funds as on March 31, 2010">Unit Holding Pattern of Mutual Funds as on March 31, 2010</a></li>
                        </ul>
                    </div>
                    <div class="table-sec table-sec-statistics">
                        <ul>
                            <li><a href="/sebiweb/other/OtherAction.do?doMfdTrendsHindi=yes" title="Archive">Archive</a></li>
                            <li><a href="#" title="Deployment of Funds by all Mutual Funds">Deployment of Funds by all Mutual Funds</a></li>
                        </ul>
                    </div>
                    <div class="table-sec table-sec-statistics  table-sec-statistics-1">
                        <ul>
                            <li><a href="#" title="Funds Mobilised and Total Assets- Private, Public & UTI">Funds Mobilised and Total Assets- Private, Public & UTI</a></li>
                        </ul>
                    </div>
                    <section class="main_section">
                        <div class="main_full search_main t_graph">
                            <a class="arrows font-green accordion_up user_module search-btn">
                                <span class="font-green panel-title">Trend Graph</span>
                            </a>
                            <div class="title_name t_name">
                                <div class="date_picker_area">
                                    <span class="fr_date">From</span>
                                    <div class="input-group date from_date">
                                        <input type="text" name="fromDate" value="<%=fromDate%>" class="form-control input_date input-group-addon" placeholder="DD-MM-YYYY" style="width:100% !important;" />
                                    </div>
                                    <span class="to_date">To</span>
                                    <div class="input-group date from_date">
                                        <input type="text" name="toDate" value="<%=toDate%>" class="form-control input_date input-group-addon" placeholder="DD-MM-YYYY" style="width:100% !important;"/>
                                    </div>
                                </div>
                                <a class="go-search" href="javascript: searchGraph();">GO</a>
                                <div class="chart">
                                    <div id="echarts_bar" class="echart_width" style="height:500px;margin-bottom:0px;"></div>
                                </div>
                                </div>
                            </div>
                            <hr/>
                            <div class="about-l statistics">
                                <h2><a href="<%=websitePath%>statistics/1392982252002.html" target="_blank">Data relating to activities of Alternative Investment Funds (AIFs)</a></h2>
                            </div>
                        </section>
                    </div>
                </section>
            </div>
        </div>
    <div class="clearfix"></div>
    <div id='footer-aside'>
        <script type="text/javascript" src="<%=websitePath%>js/footer.js"></script>
    </div>
    <script type="text/javascript" src="<%=websitePathcommon%>js/emailtofriend.js"></script>
    <%@include file ="../logindiv.jsp"%>
    <script type="text/javascript" src="<%=websitePathcommon%>js/jquery.min.js"></script>
    <script type="text/javascript" src="<%=websitePathcommon%>js/b_min.js"></script>
    <script type="text/javascript" src="<%=websitePath%>js/go-to-top.js"></script> 
    <script type="text/javascript" src="<%=websitePathcommon%>js/webslidemenu1.js"></script>
    <script type="text/javascript" src="<%=websitePathcommon%>js/jquery-1.7.1.min.js"></script>
    <script type="text/javascript" src="<%=websitePathcommon%>js/jquery.flexslider.js"></script>
    <script type="text/javascript" src="<%=websitePathcommon%>js/sticky.js"></script>
    <script type="text/javascript" src="<%=websitePathcommon%>js/custom.js"></script>
    <script type='text/javascript' src="<%=websitePathcommon%>js/date_picker1.js"></script>
    <script type='text/javascript' src="<%=websitePathcommon%>js/date_picker2.js"></script>
    <script type="text/javascript" src="<%=websitePathcommon%>js/front-end.js"></script>
    <script src="<%=websitePathcommon%>assets/global/plugins/echarts/echarts.js" type="text/javascript"></script>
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
        addLoadEvent(chcklogin());
        addLoadEvent(getmarquee());
        addLoadEvent(function() {
        })
    </script>
    <script>
        jQuery(document).ready(function() {
        require.config({
        paths: {
            echarts: "<%=websitePathcommon%>assets/global/plugins/echarts/"
        }
        }), require(["echarts", "echarts/chart/bar", "echarts/chart/chord", "echarts/chart/eventRiver", "echarts/chart/force", "echarts/chart/funnel", "echarts/chart/gauge", "echarts/chart/heatmap", "echarts/chart/k", "echarts/chart/line", "echarts/chart/map", "echarts/chart/pie", "echarts/chart/radar", "echarts/chart/scatter", "echarts/chart/tree", "echarts/chart/treemap", "echarts/chart/venn", "echarts/chart/wordCloud"], function(e) {
        var a = e.init(document.getElementById("echarts_bar"));
        a.setOption({
        tooltip: {
            trigger: "axis"
        },
        legend: {
            data: ["Equity", "Debt"]
        },
        toolbox: {
            show: !0,
            feature: {
                mark: {
                    show: !0
                },
                dataView: {
                    show: !0,
                    readOnly: !0
                },
                magicType: {
                    show: !0,
                    type: ["bar", "line"]
                },
                restore: {
                    show: !0
                },
                saveAsImage: {
                    show: !0
                }
            }
        },
        calculable: !0,
        xAxis: [{
            type: "category",
            data: [<%=dates%>]
        }],
        yAxis: [{
            type: "value",
            splitArea: {
                show: !0
            }
        }],
        series: [{
            name: "Equity",
            type: "line",
            data: [<%= line1 %>]
        }, {
            name: "Debt",
            type: "line",
            data: [<%= line2 %>]
        }]
        });
        })
    });
    </script>
    <script type="text/javascript">
        $("form").attr('autocomplete', 'off');
    </script>
</form>
<%
}
catch(Exception e)
{
    e.printStackTrace();
}
%>
</body>
</html>
