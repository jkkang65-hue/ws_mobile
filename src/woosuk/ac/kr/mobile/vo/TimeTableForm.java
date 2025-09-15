package woosuk.ac.kr.mobile.vo;

import lombok.Data;

@Data
public class TimeTableForm {
	private String schYearRcd;	// 학년도 - ex) CA0062013
	private String smtRcd;		// 학기 - ex) CA00392
	private String userId;		// 사용자 ID - ex) X019881139
}

