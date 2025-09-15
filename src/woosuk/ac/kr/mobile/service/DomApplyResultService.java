package woosuk.ac.kr.mobile.service;

import woosuk.ac.kr.mobile.vo.DomApplyResultForm;
import woosuk.ac.kr.mobile.vo.DomApplyResultVO;


public interface DomApplyResultService {
	
	public DomApplyResultVO selectDomApplyResult(DomApplyResultForm domApplyResultForm) throws Exception;
}
