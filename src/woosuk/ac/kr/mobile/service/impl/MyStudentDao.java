package woosuk.ac.kr.mobile.service.impl;

import java.sql.SQLException;
import java.util.List;

import lombok.extern.slf4j.Slf4j;

import org.apache.ibatis.session.SqlSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import woosuk.ac.kr.mobile.vo.MyStudForm;
import woosuk.ac.kr.mobile.vo.MyStudVO;

@Slf4j
@Repository
public class MyStudentDao {
	@Autowired
	private SqlSession sqlSession;

	public List<MyStudVO> selectMyStudentListVO(MyStudForm myStudForm) throws SQLException {
		return sqlSession.selectList("selectMyStudentListVO", myStudForm);
	}
}