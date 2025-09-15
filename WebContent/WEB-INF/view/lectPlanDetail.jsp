<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%
	//치환 변수 선언
	pageContext.setAttribute("cr", "\r"); //Space
	pageContext.setAttribute("cn", "\n"); //Enter
	pageContext.setAttribute("crcn", "\r\n"); //Space, Enter
	pageContext.setAttribute("br", "<br/>"); //br 태그
%>
<head>
<link href="css/lecturePlanDetail.css" rel="stylesheet" type="text/css">
</head>
<div class="modal-header" data-dismiss="modal" aria-hidden="true" >
	<button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
	<h4 class="modal-title text_bold text_gray" id="myModalLabel">강의 계획서</h4>
</div>
<div class="modal-body">
	<!--Content Start-->	
	<div class="clr_both margin_top10">
		<ul class="nav nav-tabs">
			<li class="active"><a href="#lecturePlanDetail_1p" data-toggle="tab">기본</a></li>
			<li><a href="#lecturePlanDetail_2p" data-toggle="tab">주별</a></li>
			<li><a href="#lecturePlanDetail_3p" data-toggle="tab">실습</a></li>
		</ul>
	</div>
	<c:if test="${empty lectPlanVO1}">
		<div class="tab-content">조회된 데이터가 없습니다.</div>
	</c:if>
	<c:if test="${(not empty lectPlanVO1)}">
		<div class="tab-content">
			<div class="tab-pane active" id="lecturePlanDetail_1p">
				<div class="content_wrap">
					<div class="clr_both margin_top10">
						<table width="100%" border="0" cellpadding="0" cellspacing="0" class="table table-bordered">
							<colgroup>
								<col width="120px" />
								<col />
							</colgroup>
							<thead>
								<tr>
									<td class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>강의유형</h5></td>
									<td class="txtalign_lf padding_ltrf5"><h5>${lectPlanVO1.lectTypeNm }</h5></td>
								</tr>
							</thead>
							<tbody>
								<tr>
									<td class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>연도</h5></td>
									<td class="txtalign_lf padding_ltrf5"><h5>
											<c:if test="${lectPlanForm.schYearRcd =='CA0062012'}">2012학년도</c:if>
											<c:if test="${lectPlanForm.schYearRcd =='CA0062013'}">2013학년도</c:if>
											<c:if test="${lectPlanForm.schYearRcd =='CA0062014'}">2014학년도</c:if>
											&nbsp;&nbsp;
											<c:if test="${lectPlanForm.smtRcd =='CA00390'}">1학기</c:if>
											<c:if test="${lectPlanForm.smtRcd =='CA00391'}">여름계절학기</c:if>
											<c:if test="${lectPlanForm.smtRcd =='CA00392'}">2학기</c:if>
											<c:if test="${lectPlanForm.smtRcd =='CA00393'}">겨울계절학기</c:if>
										</h5></td>
								</tr>
								<tr>
									<td class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>과목명</h5></td>
									<td class="txtalign_lf padding_ltrf5"><h5>${lectPlanVO1.sbNm }</h5></td>
								</tr>
								<tr>
									<td class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>부재</h5></td>
									<td class="txtalign_lf padding_ltrf5"><h5>${lectPlanVO1.titlOptNm }</h5></td>
								</tr>
								<tr>
									<td class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>담당교수</h5></td>
									<td class="txtalign_lf padding_ltrf5"><h5>${lectPlanVO1.profNm }</h5></td>
								</tr>
								<tr>
									<td class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>수강예정인원</h5></td>
									<td class="txtalign_lf padding_ltrf5"><h5>${lectPlanVO1.reqCapa }</h5></td>
								</tr>
								<tr>
									<th class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>학수구분</h5></th>
									<th class="txtalign_lf padding_ltrf5"><h5>${lectPlanVO1.cmpDivRcdNm }</h5></th>
								</tr>
								<tr>
									<td class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>강의시간</h5></td>
									<td class="txtalign_lf padding_ltrf5"><h5>${lectPlanVO1.hour }</h5></td>
							</tbody>
						</table>
					</div>
					<div class="clr_both">
						<h5 class="text_bold text_gray  float_lf">강의계획</h5>
						<div class="clr_both">
							<table width="100%" border="0" cellpadding="0" cellspacing="0" class="table table-bordered border1gray">
								<colgroup>
									<col width="120px" />
									<col />
								</colgroup>
								<thead>
									<tr>
										<td class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>교과목표</h5></td>
										<td class="txtalign_lf padding_ltrf5" colspan="3"><h5>${fn:replace(lectPlanVO1.lectEpsGoal,cn,br)}</h5></td>
									</tr>
								</thead>
								<tbody>
									<tr>
										<td class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>교재 및 참고문헌</h5></td>
										<td class="txtalign_lf padding_ltrf5" colspan="3"><h5>${fn:replace(lectPlanVO1.shbk,cn,br)}</h5></td>
									</tr>
									<tr>
										<td class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>수업방법</h5></td>
										<td class="txtalign_lf padding_ltrf5" colspan="3"><h5>${fn:replace(lectPlanVO1.firSub,cn,br)}</h5></td>
									</tr>
									<tr>
										<td class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>수업자료</h5></td>
										<td class="txtalign_lf padding_ltrf5" colspan="3"><h5>${fn:replace(lectPlanVO1.lsnEqpmnt,cn,br)}</h5></td>
									</tr>
									<tr>
										<td class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>과제물</h5></td>
										<td class="txtalign_lf padding_ltrf5" colspan="3"><h5>${fn:replace(lectPlanVO1.remark,cn,br)}</h5></td>
									</tr>
									<tr>
										<td class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>성적평가</h5></td>
										<td class="txtalign_lf padding_ltrf5" colspan="3"><h5>${fn:replace(lectPlanVO1.pracEquip,cn,br)}</h5></td>
									</tr>
									<tr>
										<td class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>장애학생 지원</h5></td>
										<td class="txtalign_lf padding_ltrf5" colspan="3"><h5>${fn:replace(lectPlanVO1.hdcStudSupt,cn,br)}</h5></td>
									</tr>
									<!--                       <tr>
                        <td class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>장애학생</h5>
                          <h5>지원내용</h5></td>
                        <td class="txtalign_lf padding_ltrf5" colspan="3"><h5></h5></td>   
                      </tr>            -->
									<tr>
										<td class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>개선사항</h5></td>
										<td class="txtalign_lf padding_ltrf5" colspan="3"><h5>${fn:replace(lectPlanVO1.impvMatt,cn,br)}</h5></td>
									</tr>
									<tr>
										<td class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>유의사항</h5></td>
										<td class="txtalign_lf padding_ltrf5" colspan="3"><h5>${fn:replace(lectPlanVO1.atnMatt,cn,br)}</h5></td>
									</tr>
									<tr>
										<td class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>e-Class</h5></td>
										<td class="txtalign_lf padding_ltrf5" colspan="3"><h5>${fn:replace(lectPlanVO1.eclassAppYn,cn,br)}</h5></td>
									</tr>
								</tbody>
							</table>
						</div>
					</div>
				</div>
				<!-- content_wrap -->
			</div>
			<!-- lecturePlanDetail_1p -->
			<div class="tab-pane" id="lecturePlanDetail_2p">
				<div class="content_wrap">
					<div class="clr_both">
						<h5 class="text_bold text_gray  float_lf">주차별 강의계획서</h5>
						<div class="clr_both">
							<table width="100%" border="0" cellpadding="0" cellspacing="0" class="table table-bordered table-striped border1gray">
								<colgroup>
									<col width="10%" />
									<col width="20%" />
									<col width="70%" />
								</colgroup>
								<thead>
									<tr>
										<td class="txtalign_ct padding_ltrf5 text_gray"><h5>주차</h5></td>
										<td class="txtalign_ct padding_ltrf5 text_gray"><h5>기간</h5></td>
										<td class="txtalign_ct padding_ltrf5 text_gray"><h5>내용</h5></td>
									</tr>
								</thead>
								<tbody>
									<c:forEach items="${lectPlanVO2}" var="lectPlanVO2" varStatus="cnt">
										<tr>
											<td class="txtalign_ct padding_ltrf5 "><h5>${cnt.count}주차</h5></td>
											<td class="txtalign_ct padding_ltrf5"><h5>
													${lectPlanVO2.begDt}<br />~<br />${lectPlanVO2.endDt}
												</h5></td>
											<td class="txtalign_lf padding_ltrf5 "><h5>${fn:replace(lectPlanVO2.lectSmry,cn,br)}</h5></td>
										</tr>
									</c:forEach>
								</tbody>
							</table>
						</div>
					</div>
					<!-- class="clr_both" -->
				</div>
				<!-- content wrap -->
			</div>
			<!-- lecturePlanDetail_2p -->
			<div class="tab-pane" id="lecturePlanDetail_3p">
				<div class="content_wrap">
					<div class="clr_both">
						<h5 class="text_bold text_gray  float_lf">주차별 실험실습 계획서</h5>
						<div class="clr_both">
							<table width="100%" border="0" cellpadding="0" cellspacing="0" class="table table-bordered table-striped border1gray">
								<colgroup>
									<col width="10%" />
									<col width="45%" />
									<col width="45%" />
								</colgroup>
								<thead>
									<tr>
										<td class="txtalign_ct padding_ltrf5 text_gray"><h5>주차</h5></td>
										<td class="txtalign_ct padding_ltrf5 text_gray"><h5>실험제목</h5></td>
										<td class="txtalign_ct padding_ltrf5 text_gray"><h5>기자재 및 시작</h5></td>
									</tr>
								</thead>
								<tbody>
									<c:forEach items="${lectPlanVO3}" var="lectPlanVO3">
										<tr>
											<td class="txtalign_ct padding_ltrf5 "><h5>${lectPlanVO3.weekSeq}주차</h5></td>
											<td class="txtalign_lf padding_ltrf5"><h5>${fn:replace(lectPlanVO3.experiTitle,cn,br)}</h5></td>
											<td class="txtalign_lf padding_ltrf5 "><h5>${fn:replace(lectPlanVO3.experiReFee,cn,br)}</h5></td>
										</tr>
									</c:forEach>
								</tbody>
							</table>
						</div>
						<!-- class="clr_both margin_top10" -->
					</div>
					<!-- clr_both -->
				</div>
				<!-- content wrap -->
			</div>
			<!-- lecturePlanDetail_3p -->
		</div>
		<!-- tab_content -->
</div>
<!-- modal body -->
</c:if>
<div class="modal-footer">
	<button type="button" class="btn btn-primary" data-dismiss="modal" aria-hidden="true">확인</button>
</div>