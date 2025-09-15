package woosuk.ac.kr.mobile.vo;

import lombok.Data;

@Data
public class UserMasterVO {
	private String esntlId;			// unique key
	private String userId;			// X0  + 학번/사번/교번
	private String userSeOri;		// EXCAMPUS에서 제공해주는 사용자 타입	:	STD/PRO/EMP
	private String userSe;			// ECLASS에서 사용하는 사용자 타임	:	STD/PRO/EMP/ADM
	private String adminAt;			// Y/N
	private String empNo;
	private String sclpstSttusSe;
	private String multiSclipst;
	private String cprSe;
	private String campusSe;
	private String campusNm;
	private String ofcpsSe;
	private String univgdhlNo;
	private String deptNo;
	private String deptNm;			// 부서 정보/ 학과 정보
	private String jblnSe;
	private String jbgpSe;
	private String clsfSe;
	private String gradeSe;
	private String appntSe;
	private String appntGroupSe;
	private String userNmK;
	private String userNmE;
	private String userNmC;
	private String sexdstnSe;
	private String frgnrAt;
	private String nltySe;
	private String zip;
	private String adres1;
	private String adres2;
	private String email;
	private String ownhomTelno;
	private String offmTelno;
	private String mbtlNum;
	private String inOut;
	private String majorNo;
	private String pid;
	private String loginId;			// 학번/사번/교번
	private String objNo;			// 학번/사번/교번
	private String pwd;				// 비번
	private String inpId;
	private String inpDt;
	private String inpIp;
	private String updId;
	private String updDt;
	private String updIp;
}
