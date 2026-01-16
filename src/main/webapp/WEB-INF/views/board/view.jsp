<%--
  Created by IntelliJ IDEA.
  User: mldev
  Date: 26. 1. 15.
  Time: 오후 4:52
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
  <title>게시글 보기</title>
  <meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
  <style>
    .container {
      width: 500px;
      margin: 40px auto;
      border: 1px solid #ccc;
      padding: 20px;
      background-color: #fefefe;
    }
    .field {
      margin-bottom: 15px;
    }
    .label {
      font-weight: bold;
    }
    .value {
      margin-left: 10px;
    }
    .buttons {
      text-align: right;
    }
  </style>
</head>
<body>
<div class="container">
  <h2>게시글 상세 보기</h2>

  <div class="field">
    <span class="label">번호:</span>
    <span class="value"><c:out value="${board.id}" /></span>
  </div>

  <div class="field">
    <span class="label">제목:</span>
    <span class="value"><c:out value="${board.title}" /></span>
  </div>

  <div class="field">
    <span class="label">작성자:</span>
    <span class="value"><c:out value="${board.writer}" /></span>
  </div>

  <div class="field">
    <span class="label">작성일:</span>
    <span class="value">
                <fmt:formatDate value="${board.createdAt}" pattern="yyyy-MM-dd HH:mm" />
            </span>
  </div>

  <div class="field">
    <span class="label">내용:</span>
    <div class="value" style="white-space: pre-line;">
      <c:out value="${board.content}" />
    </div>
  </div>

  <div class="buttons">
    <a href="list">목록</a>
    |
    <a href="edit?id=${board.id}">수정</a>
    |
    <a href="delete?id=${board.id}" onclick="return confirm('정말 삭제하시겠습니까?');">삭제</a>
  </div>
</div>
</body>
</html>