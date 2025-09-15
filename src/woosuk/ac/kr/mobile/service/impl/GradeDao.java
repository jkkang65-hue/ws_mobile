package woosuk.ac.kr.mobile.service.impl;

import java.sql.SQLException;
import java.util.List;

import lombok.extern.slf4j.Slf4j;

import org.apache.ibatis.session.SqlSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import woosuk.ac.kr.mobile.vo.GradeForm;
import woosuk.ac.kr.mobile.vo.GradeVO;

@Slf4j
@Repository
public class GradeDao {
	@Autowired
	private SqlSession sqlSession;

	public  List<GradeVO> selectGradeVO(GradeForm gradeForm)  throws SQLException {
		return sqlSession.selectList("selectGradeResult", gradeForm);
	}
}