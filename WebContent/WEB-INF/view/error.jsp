<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<div class="modal-header" data-dismiss="modal" aria-hidden="true" >
	<button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
	<h4 class="modal-title text_bold text_gray" id="myModalLabel">준비중입니다...</h4>
</div>
<div class="modal-body">
	<div class="content_wrap">
		<div>
			<table width="100%" border="0" cellpadding="0" cellspacing="0" class="table table-striped">
				<thead>
					<tr>
						<th colspan="2" align="center">
							<div style="width: 100%; text-align: center; vertical-align: middle;">
								<img src="<c:url value='/img/error.jpg' />"></img>
								<h5>더 나은 서비스로 찾아뵙겠습니다.</h5>
							</div>
						</th>
					</tr>
				</thead>
			</table>
		</div>
	</div>
</div>
<div class="modal-footer">
	<button type="button" class="btn btn-primary" data-dismiss="modal" aria-hidden="true">확인</button>
</div>