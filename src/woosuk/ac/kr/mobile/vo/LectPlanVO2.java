package woosuk.ac.kr.mobile.vo;

import lombok.Data;

@Data
public class LectPlanVO2{
	
	
	private String weekSeq;/*주차*/
	private String begDt;/*주 시작일*/
	private String endDt; /*주 종료일*/
	private String lectSmry;/*학습내용*/
	private String remark;/*비고*/
	
}
