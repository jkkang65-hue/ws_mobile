package woosuk.ac.kr.mobile.service.impl;

import java.sql.SQLException;

import lombok.extern.slf4j.Slf4j;

import org.apache.ibatis.session.SqlSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import woosuk.ac.kr.mobile.vo.LoginForm;
import woosuk.ac.kr.mobile.vo.LoginVO;
import woosuk.ac.kr.mobile.vo.UserMasterVO;

@Slf4j
@Repository
public class LoginDao {
	@Autowired
	private SqlSession sqlSession;

	public LoginVO selectLoginVO(LoginForm loginForm) throws SQLException {
		return sqlSession.selectOne("selectLoginVO", loginForm);
	}

	public UserMasterVO selectUserMasterVO(LoginForm loginForm) {
		return sqlSession.selectOne("selectUserMasterVO", loginForm);
	}
	
	public String selectUserPwd(LoginForm loginForm) {
		return sqlSession.selectOne("selectUserPwd", loginForm);
	}
}