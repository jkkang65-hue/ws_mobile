package woosuk.ac.kr.mobile.vo;

import lombok.Data;

@Data
public class LectPlanVO1_1{
	
	private String lanDivRcd;
	private String schYearRcd;
	private String smtRcd;
	private String saCd;
	private String saObjDivRcd;
	private String cuCd;
	private String cuObjDivRcd;
	private String sbCd;
	private String sbObjDivRcd;
	private String divclsCd;//분반코드
	private String divclsNmOrigin;
	private String divclsNm;//분반명
	private String pnt;//학점
	private String cmpDivRcdNm;//학수구분코드
	private String lectRoomNm;//강의실 명
	private String lectTime;//강의시간
	private String refKey;
	private String schYearRcdNm;
	private String smtRcdNm;
	private String sbNm;//교과목명
	private String lecEvalYn;//강의평가여부
	private String lecEvalSumYn;//강의평가집계여부
	private String lecEvalType;
	private String theoTc;
	private String epacTc;
	private String totTc;//주당수업시간
	
}
