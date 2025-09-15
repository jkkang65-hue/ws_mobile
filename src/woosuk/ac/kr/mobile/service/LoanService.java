package woosuk.ac.kr.mobile.service;

import woosuk.ac.kr.mobile.vo.LoanForm;
import woosuk.ac.kr.mobile.vo.LoanVO;


public interface LoanService {
	
	public LoanVO selectLoanResult(LoanForm loanForm) throws Exception;
}
