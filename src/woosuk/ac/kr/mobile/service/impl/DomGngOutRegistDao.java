package woosuk.ac.kr.mobile.service.impl;
import java.sql.SQLException;
import java.util.List;

import lombok.extern.slf4j.Slf4j;

import org.apache.ibatis.session.SqlSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import woosuk.ac.kr.mobile.service.DomGngOutRegistForm;
import woosuk.ac.kr.mobile.vo.DomGngOutRegistCheckVO;
import woosuk.ac.kr.mobile.vo.DomGngOutRegistVO;


@Slf4j
@Repository
public class DomGngOutRegistDao 
{
	@Autowired
	private SqlSession sqlSession;

	public List<DomGngOutRegistVO> selectGngOutRegistList(DomGngOutRegistForm domGngOutRegistForm) throws SQLException 
	{
		return sqlSession.selectList("selectGngOutRegistList", domGngOutRegistForm);
	}
	
	public List<DomGngOutRegistCheckVO> getExtAdrMasterCheck(DomGngOutRegistForm domGngOutRegistForm) throws SQLException 
	{
		return sqlSession.selectList("getExtAdrMasterCheck", domGngOutRegistForm);
	}
	
	public List<DomGngOutRegistCheckVO> getExtAdrRtrmCheck(DomGngOutRegistForm domGngOutRegistForm) throws SQLException 
	{
		return sqlSession.selectList("getExtAdrRtrmCheck", domGngOutRegistForm);
	}
	
	public List<DomGngOutRegistCheckVO> getExtAdrEcnyPeriodCheck(DomGngOutRegistForm domGngOutRegistForm) throws SQLException 
	{
		return sqlSession.selectList("getExtAdrEcnyPeriodCheck", domGngOutRegistForm);
	}
	
	public List<DomGngOutRegistVO> selectGngOutDate(DomGngOutRegistForm domGngOutRegistForm) throws SQLException 
	{
		return sqlSession.selectList("selectGngOutDate", domGngOutRegistForm);
	}
	
	@Transactional
	public int insertGngOutRegistList(DomGngOutRegistForm domGngOutRegistForm) throws SQLException 
	{
		return sqlSession.insert("insertGngOutRegist", domGngOutRegistForm);
	}
}