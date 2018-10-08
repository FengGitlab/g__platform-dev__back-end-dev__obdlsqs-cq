<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
</head>
<body>
<form:form class="form-horizontal form-bordered form-label-stripped form-validation"
           action="${ctx}/admin/lsqs/stored-image/edit" method="post" modelAttribute="entity"
           data-editrulesurl="${ctx}/admin/util/validate?clazz=${clazz}">
    <form:hidden path="id"/>
    <form:hidden path="version"/>
    <div class="form-actions">

        <button class="btn blue" type="submit" data-grid-reload="#grid-lsqs-stored-image-index">
            <i class="fa fa-check"></i>
            保存
        </button>
        <button class="btn green" type="submit" data-grid-reload="#grid-lsqs-stored-image-index"
                data-post-dismiss="modal">保存并关闭
        </button>
        <button class="btn default" type="button" data-dismiss="modal">取消</button>
    </div>
    <div class="form-body">
        <div class="row">
            <div class="col-md-6">
                <div class="form-group">
                    <label class="control-label">图层分类</label>
                    <div class="controls">
                        <form:input type="hidden" id="layerCategoryId" path="layerCategoryId" class="form-control"/>
                        <div class="dropdown">
                            <button id="dLabel" data-toggle="dropdown" class="form-control" href="javascript:;"
                                    style="padding: 0 10px;">
                                <label id="layerCategoryProject"
                                       style="float: left; margin-top: 4px;">${layerCategoryProject}</label>
                                <label class="caret" style="float: right; margin-top: 12px;"></label>
                            </button>
                            <ul class="dropdown-menu multi-level" role="menu" aria-labelledby="dropdownMenu">
                                <c:forEach items="${layerCategories}" var="item">
                                    <li class="dropdown-submenu">
                                        <a tabindex="-1" href="javascript:;" style="padding-right: 20px">${item.key}</a>
                                        <ul class="dropdown-menu">
                                            <c:forEach items="${item.value}" var="item">
                                                <li>
                                                    <a tabindex="-1"
                                                       href="javascript: $('#layerCategoryId').val('${item.id}');$('#layerCategoryProject').html('${item.project}');"
                                                       onclick="" style="padding-right: 20px">${item.project}</a>
                                                </li>
                                            </c:forEach>
                                        </ul>
                                    </li>
                                </c:forEach>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="form-group">
                    <label class="control-label">存储名</label>
                    <div class="controls">
                        <form:input path="dataName" class="form-control"/>
                    </div>
                </div>
            </div>
        </div>
        <div class="row">
            <div class="col-md-6">
                <div class="form-group">
                    <label class="control-label">覆盖位置</label>
                    <div class="controls">
                        <form:input path="position" class="form-control"/>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="form-group">
                    <label class="control-label">报告文件</label>
                    <div class="controls">
                        <form:input path="reportFile" class="form-control" data-upload="single-file"/>
                    </div>
                </div>
            </div>
        </div>
        <div class="row">
            <div class="col-md-6">
                <div class="form-group">
                    <label class="control-label">期数</label>
                    <div class="controls">
                        <form:input path="phase" class="form-control"/>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="form-group">
                    <label class="control-label">图例</label>
                    <div class="controls">
                        <form:input path="legendFile" class="form-control" data-upload="single-file"/>
                    </div>
                </div>
            </div>
        </div>
        <div class="row">
            <div class="col-md-6">
                <div class="form-group">
                    <label class="control-label">期数排序</label>
                    <div class="controls">
                        <form:input path="phaseSort" class="form-control"/>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="form-group">
                    <label class="control-label">禁用标识</label>
                    <div class="controls">
                        <form:radiobuttons path="disabled" items="${applicationScope.cons.booleanLabelMap}"/>
                    </div>
                </div>
            </div>
        </div>
        <hr style="margin: 0"/>
        <div class="row" style="text-align: center;font-size: 18px;line-height: 48px">GeoServer图层</div>
        <div class="row">
            <div class="col-md-6">
                <div class="form-group">
                    <label class="control-label">工作区:图层</label>
                    <div class="controls">
                        <form:input path="geoserverLayer" class="form-control"/>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="form-group">
                    <label class="control-label">中心点</label>
                    <div class="controls">
                        <form:input path="center" class="form-control"/>
                    </div>
                </div>
            </div>
        </div>
        <div class="row">
            <div class="col-md-6">
                <div class="form-group">
                    <label class="control-label">SRS</label>
                    <div class="controls">
                        <form:input path="layer.srs" class="form-control"/>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="form-group">
                    <label class="control-label">文件类型</label>
                    <div class="controls">
                            <%--<form:input path="layer.fileType" class="form-control" />--%>
                        <form:select path="layer.fileType" items="${fileTypes}"/>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="form-actions right">
        <button class="btn blue" type="submit" data-grid-reload="#grid-lsqs-stored-image-index">
            <i class="fa fa-check"></i>
            保存
        </button>
        <button class="btn green" type="submit" data-grid-reload="#grid-lsqs-stored-image-index"
                data-post-dismiss="modal">保存并关闭
        </button>
        <button class="btn default" type="button" data-dismiss="modal">取消</button>
    </div>
</form:form>
</body>
</html>