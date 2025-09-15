package woosuk.ac.kr.mobile.vo;

import lombok.Data;

@Data
public class MyLectForm {
	private String schYearRcd;	// 학년도 - ex) CA0062013
	private String smtRcd;		// 학기 - ex) CA00392
	private String profNo;		// 교수OBJ_NO - ex) X019881139
}
/**
	CA00390		1학기 
	CA00391		여름계절학기 
	CA00392		2학기 
	CA00393		겨울계절학기 
	
	학년 CA006 + 년도 (예) 
	CA0062013 : 2013년도 
*/