package woosuk.ac.kr.mobile.service.impl;

import lombok.extern.slf4j.Slf4j;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import woosuk.ac.kr.mobile.service.LoanService;
import woosuk.ac.kr.mobile.vo.LoanForm;
import woosuk.ac.kr.mobile.vo.LoanVO;

@Slf4j
@Service
public class LoanServiceImpl implements LoanService {

	@Autowired
	private LoanDao LoanDao;
	
	@Override
	public LoanVO selectLoanResult(LoanForm loanForm) throws Exception {
		return LoanDao.selectLoanResult(loanForm);
	}

}