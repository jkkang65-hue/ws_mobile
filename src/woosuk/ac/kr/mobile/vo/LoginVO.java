package woosuk.ac.kr.mobile.vo;

import lombok.Data;

@Data
public class LoginVO {
	private String id;			//	고유 아이디(esntlId)
	private String userId;		//	학번/교번/사번
	private String password;
	private String name;
	private String userZip;
	private String userAdres;
	private String userEmail;
	private String groupId;
	private String userSe;
	private String orgnztId;
	private String telNum;
	private String deptNm;		
	private String empNo;
	private String gradeSe;
	private String offmTelNo;
	private String adminAt;		// 관리자여부
}
