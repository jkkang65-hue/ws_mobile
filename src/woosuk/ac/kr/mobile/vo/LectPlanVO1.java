package woosuk.ac.kr.mobile.vo;

import lombok.Data;

@Data
public class LectPlanVO1{
	
	private String cuCd;
	private String cuObjDivRcd;
	private String divclsCd;
	private String lanDivRcd;
	private String saCd;
	private String saNm;//학사부서명
	private String saObjDivRcd;
	private String sbCd;
	private String sbNm;//교과목명
	private String sbObjDivRcd;
	private String schYearRcd;
	private String schYeaRcdNm;//학년도
	private String smtRcd;
	private String smtRcdNm;//학기
	private String refKey;
	private String item1;
	private String item2;
	private String item3;
	private String item4;
	private String item5;
	private String theme1;
	private String theme2;
	private String theme3;
	private String theme4;
	private String theme5;
	private String itvwTime;
	private String lectType;
	private String sbSmry;
	private String lectEpsGoal;//교과목표
	private String firSub;//수업방법
	private String shbk;//교재 및 참고문헌
	private String pracEquip;//성적평가
	private String refShbk;
	private String remark;//과제물
	private String email;
	private String telNo1;
	private String telNo2;
	private String titlOptNm;//부재
	private String lsnEqpmnt;//수업자료
	private String hdcStudSupt; /*장애학생지원*/
	private String impvMatt;/*개선사항*/
	private String atnMatt;/*유의사항*/
	private String eclassAppYn;
	private String lectTypeNm;
	private String profNm;//담당교수
	private String sbLvlNm;//교과목수준
	private String reqCapa;//수강예정인원
	private String hour;//주당수업시간
	private String cmpDivRcdNm;//학수구분
}
