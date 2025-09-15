package woosuk.ac.kr.mobile.service;

import java.util.List;

import woosuk.ac.kr.mobile.vo.RawTimeTableVO;
import woosuk.ac.kr.mobile.vo.TimeTableForm;
import woosuk.ac.kr.mobile.vo.TimeTableVO;

public interface TimeTableService {
	public List<TimeTableVO>  selectTimeTableVO(TimeTableForm timeTableForm) throws Exception;
	public List<RawTimeTableVO>  selectRawTimeTableVO(TimeTableForm timeTableForm) throws Exception;
	public List<RawTimeTableVO>  selectRawTimeTableVO2(TimeTableForm timeTableForm) throws Exception;
}
