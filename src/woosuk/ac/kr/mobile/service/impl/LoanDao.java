package woosuk.ac.kr.mobile.service.impl;



import lombok.extern.slf4j.Slf4j;

import org.apache.ibatis.session.SqlSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import woosuk.ac.kr.mobile.vo.LoanForm;
import woosuk.ac.kr.mobile.vo.LoanVO;

@Slf4j
@Repository
public class LoanDao {
	@Autowired
	private SqlSession sqlSession;
	
	public LoanVO selectLoanResult(LoanForm loanForm) throws Exception {
		return sqlSession.selectOne("selectLoanResult", loanForm);		
	}

	
}