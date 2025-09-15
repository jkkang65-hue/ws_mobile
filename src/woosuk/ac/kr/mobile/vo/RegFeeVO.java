package woosuk.ac.kr.mobile.vo;

import lombok.Data;

@Data
public class RegFeeVO {
	private String schYearNm;
	private String SmtNm;
	private String payAmt;			//금액
	private String amtAdmPay;		//입학금
	private String amtSchPay;		//수업료
	private String scalAmt;		//장학금
}
