package woosuk.ac.kr.mobile.service.impl;

import java.util.List;

import lombok.extern.slf4j.Slf4j;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import woosuk.ac.kr.mobile.service.TimeTableService;
import woosuk.ac.kr.mobile.vo.RawTimeTableVO;
import woosuk.ac.kr.mobile.vo.TimeTableForm;
import woosuk.ac.kr.mobile.vo.TimeTableVO;

@Slf4j
@Service
public class TimeTableServiceImpl implements TimeTableService {

	@Autowired
	private TimeTableDao timeTableDao;

	@Override
	public List<TimeTableVO>  selectTimeTableVO(TimeTableForm timeTableForm)  throws Exception {
		return timeTableDao.selectTimeTableVO(timeTableForm);
	}

	@Override
	public List<RawTimeTableVO> selectRawTimeTableVO(TimeTableForm timeTableForm) throws Exception {
		return timeTableDao.selectRawTimeTableVO(timeTableForm);
	}
	@Override
	public List<RawTimeTableVO> selectRawTimeTableVO2(TimeTableForm timeTableForm) throws Exception {
		return timeTableDao.selectRawTimeTableVO2(timeTableForm);
	}
}