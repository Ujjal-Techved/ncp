<%-- 
    Document   : view_ajax_data_json
    Created on : Dec 8, 2023, 10:09:30 AM
    Author     : 2478
--%>

<%@ page language="java" 
contentType="application/json; charset=UTF-8" pageEncoding="UTF-8"%>

<%@page import="org.json.*"%>

<%
	JSONArray jsonData = (JSONArray)request.getAttribute("JSON_DATA");
%>

<%=jsonData%>
