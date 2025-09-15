package woosuk.ac.kr.mobile.vo;

import lombok.Data;

@Data
public class DomApplyResultForm {
	private String strCampusDiv;	//캠퍼스 구분
	private String strLanDivRcd;	//언어구분
	private String strKeyDate;		//학기 마지막날
	private String schYearRcd;		//학년도
	private String smtRcd;			//학기	
	private String strObjNo;		//수험번호
}
