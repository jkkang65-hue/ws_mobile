package woosuk.ac.kr.mobile.vo;

import lombok.Data;

@Data
public class RawTimeTableVO {
	private int lttm;
	private int timeIdx;
	private String wdayRcd;
	private String divclsNm;
	private String shortNm;
	private String refKey;
	private String week;
	private int weekIdx;
}