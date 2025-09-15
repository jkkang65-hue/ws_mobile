package woosuk.ac.kr.mobile.service.impl;



import lombok.extern.slf4j.Slf4j;

import org.apache.ibatis.session.SqlSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import woosuk.ac.kr.mobile.vo.DomApplyResultForm;
import woosuk.ac.kr.mobile.vo.DomApplyResultVO;

@Slf4j
@Repository
public class DomApplyResultDao {
	@Autowired
	private SqlSession sqlSession;
	
	public DomApplyResultVO selectDomApplyResult(DomApplyResultForm domApplyResultForm) throws Exception {
		return sqlSession.selectOne("selectDomApplyResult", domApplyResultForm);		
	}

	
}