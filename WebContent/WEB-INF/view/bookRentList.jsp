<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<head>
<link type="text/css" rel="stylesheet" href="<c:url value='/css/payDetail.css' />">
<script src="<c:url value='/js/xml2json.js' />"></script>
<script src="<c:url value='/js/jquery.xdomainajax.js' />"></script>
<script type=text/JavaScript>
	$(document).ready(function(e) 
	{				
		
		var barcodetype = "";
		if($('#studType').val() == "type01")
		{
			barcodetype = "0";
		}
		else if($('#studType').val() == "type02")
		{
			barcodetype = "0";
		}
		else if($('#studType').val() == "type03")
		{
			barcodetype = "03";
		}
		
		// 위의 xml2json.js 과 jquery.xdomainajax.js 를 사용해야 Cross Domain 문제 해결
		$.ajax({
			//url: "http://library.woosuk.ac.kr/WebWSUL/aspx/portal.aspx?uid=${userMasterVO.userId}",	// uid : 신분+사번 (공통계정에 있는 user_id)
					
			url: "http://library.woosuk.ac.kr/WebWSUL/aspx/portal.aspx?uid=" + barcodetype + "${userMasterVO.empNo}",						
					
			type: 'GET',
			success: function(res) 
			{
			 	var myXML = $( $.parseXML(res.responseText) );
				$("#lent").html($(myXML.find('lent')).text());
				$("#delay").html($(myXML.find('delay')).text());
				$("#request").html($(myXML.find('request')).text());				
			},
			error : function(error) {
				$("#lent").html("오류가 발생하였습니다.");
			}
		});
	});
</script>
</head>
<input type="hidden" id="studType" name="studType" value="${studType}" />
<div class="modal-header" data-dismiss="modal" aria-hidden="true" >
	<button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
	<h4 class="modal-title text_bold text_gray" id="myModalLabel">대여도서 조회</h4>
</div>
<!--modal-body Start-->
<div class="modal-body">
	<!-- content start -->
	<div class="content_wrap">
		<div class="clr_both">
			<table width="100%" border="0" cellpadding="0" cellspacing="0" class="table table-bordered border1gray">
				<colgroup>
					<col width="34%" />
					<col width="33%" />
					<col width="33%" />
				</colgroup>
				<thead>
				</thead>
				<tbody>
					<tr>
						<th class="txtalign_ct"><h5>대여도서</h5></th>
						<td class="txtalign_ct"><h5 id="lent"></h5></td>
					</tr>
					<tr>
						<th class="txtalign_ct"><h5>연체도서</h5></th>
						<td class="txtalign_ct"><h5 id="delay"></h5></td>
					</tr>
					<tr>
						<th class="txtalign_ct"><h5>희망도서</h5></th>
						<td class="txtalign_ct"><h5 id="request"></h5></td>
					</tr>
				</tbody>
			</table>
		</div>
	</div>
	<!-- content end -->
</div>
<div class="modal-footer">
	<button type="button" class="btn btn-primary" data-dismiss="modal" aria-hidden="true">확인</button>
</div>