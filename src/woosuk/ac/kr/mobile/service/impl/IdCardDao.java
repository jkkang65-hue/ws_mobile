package woosuk.ac.kr.mobile.service.impl;

import java.sql.SQLException;

import lombok.extern.slf4j.Slf4j;

import org.apache.ibatis.session.SqlSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import woosuk.ac.kr.mobile.vo.IdCardForm;
import woosuk.ac.kr.mobile.vo.IdCardVO;

@Slf4j
@Repository
public class IdCardDao {
	@Autowired
	private SqlSession sqlSession;
	
	public IdCardVO selectIdCardStdDetailVO(IdCardForm idCardForm) throws SQLException {
		return sqlSession.selectOne("selectIdCardStdDetailVO", idCardForm);
	}
	
	public IdCardVO selectIdCardEmpDetailVO(IdCardForm idCardForm) throws SQLException {
		return sqlSession.selectOne("selectIdCardEmpDetailVO", idCardForm);
	}
}