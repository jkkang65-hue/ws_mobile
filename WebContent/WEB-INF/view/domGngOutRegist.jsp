<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<head>
<%--  자마스크립트 메세지 출력 --%>
${reusltScript}
<link type="text/css" rel="stylesheet" href="<c:url value='/css/domitoryGoingOutRegist.css' />">
<script type="text/javascript">
	var d = new Date();
	var today = d.getFullYear() + "-" + leadingZero(d.getMonth() + 1, 2) + "-" + leadingZero(d.getDate(), 2);
	//초기화
	function oninit() {
		// 	alert(nowTimeHHMM());

		$('#gnotBeginDe').val(today);
		$('#gnotEndDe').val(today);

		$('#gnotBgnTm').val(nowTimeHHMM());
		$('#gnotEndTm').val(nowTimeHHMM());
	}
	//신청버튼
	function gngOut_send() {
		//데이터 값이 제대로 들어갔는지 판단
		if ($('#smtRcd').val().length == 0 || $('#gnotBeginDe').val().length == 0 || $('#gnotBgnTm').val().length == 0 || $('#gnotEndDe').val().length == 0 || $('#gnotEndTm').val().length == 0) {
			alert('모든 데이터 값을 선택해주세요.');
		} else {
			//시작일이 요청이보다 빠르면 안된다.
			if ($('#gnotBeginDe').val() >= today) {
				//종료일이 시작일보다 빠르면 안된다.
				if ($('#gnotBeginDe').val() <= $('#gnotEndDe').val()) {
					if ($('#gnotBeginDe').val() == $('#gnotEndDe').val()
							&& $('#gnotBgnTm').val() > $('#gnotEndTm').val()) {
						alert('종료시간이 시작시간보다 빠릅니다.');
						return;
					}

					//서버에서 외출, 외박 신청가능 기간날짜로 체크 한다
					if ($('#gnotBeginDate').val() < replaceAll(
							$('#gnotBeginDe').val(), '-', '')
							&& replaceAll($('#gnotBeginDe').val(), '-', '') < $(
									'#gnotEndDete').val()
							&& ('#gnotBeginDate').val() < replaceAll($(
									'#gnotEndDe').val(), '-', '')
							&& replaceAll($('#gnotEndDe').val(), '-', '') < $(
									'#gnotEndDete').val()) {
					} else {
						alert('외출, 외박 신청 기간 범위가 아닙니다.');
						return;
					}

					//외출
					if ($('#smtRcd').val() == 'ADR017102') {
						if ($('#gnotBeginDe').val() == $('#gnotEndDe').val() && $('#gnotBgnTm').val() == $('#gnotEndTm').val()) {
							alert('시작시간과 종료시간이 같습니다.');
							return;
						}
						//외출는 종료시간이 21:59분보다 크면 안된다.
						if ($('#gnotEndTm').val() < "21:59") {
							//  						alert('good');
							gngOutSend();
						} else {
							alert('외출의 종료시간은 21:59분 이후로는 안됩니다.');
						}
					}
					//외박
					else {
						//외박신청할때 현재시간이 22:00 이후면 안된다.
						if (nowTimeHHMM() < "22:00") {
							//외박은 신청일, 종료일이 같은 날짜면 안된다.
							if ($('#gnotBeginDe').val() != $('#gnotEndDe').val()) {
								//외박은 1회에 1박만 신청가능함
								if (calDateRange($('#gnotBeginDe').val(), $('#gnotEndDe').val()) > 1) {
									alert('외박신청은 1회에 1박만 가능합니다.');
									return;
								}
								//외박시작 시간은 18:00 이후 종료시간은 22:00 이전
								if ($('#gnotBgnTm').val() > "18:00"
										&& $('#gnotEndTm').val() < "22:00") {
									// 								alert('good');
									gngOutSend();
								} else {
									alert('외박시작시간은 18:00 이후 종료시간은 22:00 이전입니다.');
								}
							} else {
								alert('외박의 신청일과 종료일이 같습니다.');
							}
						} else {
							alert('외박신청 마감시간은 22:00 까지 입니다.');
						}
					}
				} else {
					alert('종료일이 시작일보다 빠릅니다.');
				}
			} else {
				alert('시작일자가 요청일보다 빠릅니다.');
			}
		}
		return;
	}

	//외출, 외박을 신청한다.
	function gngOutSend() {
		var targetData = {
			gnotSe : $('#smtRcd').val(),
			reqstDe : today.substring(2, 4) + "/" + today.substring(5, 7) + "/"
					+ today.substring(8, 10),
			gnotBeginDe : replaceAll($('#gnotBeginDe').val(), '-', ''),
			gnotBgnTm : replaceAll($('#gnotBgnTm').val(), ':', ''),
			gnotEndDe : replaceAll($('#gnotEndDe').val(), '-', ''),
			gnotEndTm : replaceAll($('#gnotEndTm').val(), ':', ''),
		};

		// 	return;

		postSubmit("godomGngOutRegistInsert.do", targetData, "#myModal");
	}

	function goGngOutList() {
		search();
	}

	//외박, 외출 선택 이벤트
	function selectEvent(obj) {
		// 	alert(obj.value);
		//외출
		if (obj.value == 'ADR017101') {

		}
		//외박
		else {
		}
	}

	//현재시간 HH:MM으로 리턴
	function nowTimeHHMM() {
		var time = new Date();
		return leadingZero(time.getHours(), 2) + ":"
				+ leadingZero(time.getMinutes(), 2);
	}

	//0으로 자리 맞춰줌
	function leadingZero(n, digits) {
		var space = '';
		n = n.toString();

		if (n.length < digits) {
			for ( var i = 0; i < digits - n.length; i++)
				space += '0';
		}
		return space + n;
	}

	//몇박몇칠인지 계산
	function calDateRange(val1, val2) {
		var FORMAT = "-";
		// FORMAT을 포함한 길이 체크
		if (val1.length != 10 || val2.length != 10)
			return null;
		// FORMAT이 있는지 체크
		if (val1.indexOf(FORMAT) < 0 || val2.indexOf(FORMAT) < 0)
			return null;
		// 년도, 월, 일로 분리
		var start_dt = val1.split(FORMAT);
		var end_dt = val2.split(FORMAT);
		// 월 - 1(자바스크립트는 월이 0부터 시작하기 때문에...)
		// Number()를 이용하여 08, 09월을 10진수로 인식하게 함.
		start_dt[1] = (Number(start_dt[1]) - 1) + "";
		end_dt[1] = (Number(end_dt[1]) - 1) + "";
		var from_dt = new Date(start_dt[0], start_dt[1], start_dt[2]);
		var to_dt = new Date(end_dt[0], end_dt[1], end_dt[2]);
		return (to_dt.getTime() - from_dt.getTime()) / 1000 / 60 / 60 / 24;
	}

	function replaceAll(str, searchStr, replaceStr) {
		while (str.indexOf(searchStr) != -1) {
			str = str.replace(searchStr, replaceStr);
		}
		return str;
	}

	$(document).ready(function() {
		oninit();
	});
</script>
</head>
<input type="hidden" id="gnotBeginDate" name="gnotBeginDate" value="${gnotBeginDate}" />
<input type="hidden" id="gnotEndDete" name="gnotEndDete" value="${gnotEndDete}" />
<div class="modal-header" data-dismiss="modal" aria-hidden="true" >
	<button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
	<h4 class="modal-title text_bold text_gray" id="myModalLabel">기숙사 외출/외박 신청</h4>
</div>
<!-- modal-body start -->
<div class="modal-body">
	<!--Content Start-->
	<div class="content_wrap">
		<div class="clr_both margin_top10">
			<h5 class="text_bold text_gray  float_lf">구분</h5>
			<div class="btn-group-justified">
				<div class="btn-group margin5">
					<select class="form-control" style="width: 100%" onChange="javascript:selectEvent(this)" id="smtRcd">
						<option value="">외출,외박을 선택하세요</option>
						<option value="ADR017102">외출</option>
						<option value="ADR017101">외박</option>
					</select>
				</div>
			</div>
		</div>
		<div class="clr_both margin_top10">
			<h5 class="text_bold text_gray  float_lf">시작시간</h5>
			<div class="btn-group-justified">
				<div class="btn-group margin5">
					<input type="date" id="gnotBeginDe" class="form-control" style="min-width: 89%; line-height: 32px; height: 32px;" />
				</div>
				<div class="btn-group margin5">
					<input type="time" id="gnotBgnTm" class="form-control" style="min-width: 89%; line-height: 32px; height: 32px;" />
				</div>
			</div>
		</div>
		<div class="clr_both margin_top10">
			<h5 class="text_bold text_gray  float_lf">종료시간</h5>
			<div class="btn-group-justified">
				<div class="btn-group margin5">
					<input type="date" id="gnotEndDe" class="form-control" style="min-width: 89%; line-height: 32px; height: 32px;" />
				</div>
				<div class="btn-group margin5">
					<input type="time" id="gnotEndTm" class="form-control" style="min-width: 89%; line-height: 32px; height: 32px;" />
				</div>
			</div>
		</div>
	</div>
	<!-- content end -->
</div>
<!-- modal-body end -->
<div class="modal-footer">
		<div class="clr_both margin_top10">
			<div class="btn-group btn-group-justified">
				<div class="btn-group">
					<button type="button" class="btn btn-default btn-primary" onclick="javascript:gngOut_send()">신청</button>
				</div>
				<div class="btn-group">
					<button type="button" class="btn btn-default btn-danger" onclick="javascript:goGngOutList()">취소</button>
				</div>
			</div>
		</div>
	</div>