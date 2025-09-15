package woosuk.ac.kr.mobile.vo;

import lombok.Data;

@Data
public class MyLectVO {
	private String divclsCd;	//	분반
	private String sbNm;		//	수강 강좌명
	private int count;			//	수강신청수
	private String refKey;		//	강의실 Key
}

