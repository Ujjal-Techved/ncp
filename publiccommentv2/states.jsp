<%-- 
    Document   : states
    Created on : Sep 5, 2023, 9:47:05 AM
    Author     : 2478
--%>

<%@ page language="java" 
contentType="application/json; charset=UTF-8" pageEncoding="UTF-8"%>

<%@page import="org.json.*"%>

<%
	JSONArray stateListJson = (JSONArray)request.getAttribute("STATE_LIST_JSON");
%>

<%=stateListJson%>