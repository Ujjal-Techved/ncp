<%-- 
    Document   : cities
    Created on : Sep 5, 2023, 11:15:21 AM
    Author     : 2478
--%>

<%@ page language="java" 
contentType="application/json; charset=UTF-8" pageEncoding="UTF-8"%>

<%@page import="org.json.*"%>

<%
	JSONArray cityListJson = (JSONArray)request.getAttribute("CITY_LIST_JSON");
%>

<%=cityListJson%>
