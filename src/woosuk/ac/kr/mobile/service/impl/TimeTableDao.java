package woosuk.ac.kr.mobile.service.impl;

import java.sql.SQLException;
import java.util.List;

import lombok.extern.slf4j.Slf4j;

import org.apache.ibatis.session.SqlSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import woosuk.ac.kr.mobile.vo.RawTimeTableVO;
import woosuk.ac.kr.mobile.vo.TimeTableForm;
import woosuk.ac.kr.mobile.vo.TimeTableVO;

@Slf4j
@Repository
public class TimeTableDao {
	@Autowired
	private SqlSession sqlSession;

	public  List<TimeTableVO>  selectTimeTableVO(TimeTableForm timeTableForm) throws SQLException {
		return sqlSession.selectList("selectTimeTable", timeTableForm);
	}
	
	public  List<RawTimeTableVO>  selectRawTimeTableVO(TimeTableForm timeTableForm) throws SQLException {
		return sqlSession.selectList("selectRawTimeTable", timeTableForm);
	}
	
	public  List<RawTimeTableVO>  selectRawTimeTableVO2(TimeTableForm timeTableForm) throws SQLException {
		return sqlSession.selectList("selectRawTimeTableForProf", timeTableForm);
	}
}