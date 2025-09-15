package woosuk.ac.kr.mobile.service.impl;

import java.sql.SQLException;

import lombok.extern.slf4j.Slf4j;

import org.apache.ibatis.session.SqlSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import woosuk.ac.kr.mobile.vo.MyInfoForm;
import woosuk.ac.kr.mobile.vo.MyInfoVO;

@Slf4j
@Repository
public class MyInfoDao {
	@Autowired
	private SqlSession sqlSession;

	public MyInfoVO selectMyStudInfoVO(MyInfoForm myInfoForm) throws SQLException {
		return sqlSession.selectOne("selectMyStudInfoVO", myInfoForm);
	}
	
	public MyInfoVO selectMyEmpInfoVO(MyInfoForm myInfoForm) throws SQLException {
		return sqlSession.selectOne("selectMyEmpInfoVO", myInfoForm);
	}
}