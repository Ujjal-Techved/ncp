<%-- 
    Document   : multilingual_entries
    Created on : Feb 16, 2026, 16:08 PM
    Author     : 2478
--%>

<%@ page language="java" 
contentType="application/json; charset=UTF-8" pageEncoding="UTF-8"%>

<%@page import="org.json.*"%>

<%
	JSONArray entryListJson = (JSONArray)request.getAttribute("ENTRY_LIST_JSON");
%>

<%=entryListJson%>