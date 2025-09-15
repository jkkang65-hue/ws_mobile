package woosuk.ac.kr.mobile.service;

import java.util.List;

import woosuk.ac.kr.mobile.vo.RegFeeForm;
import woosuk.ac.kr.mobile.vo.RegFeeVO;


public interface RegFeeService {
	
	public List<RegFeeVO> selectRegFeeResult(RegFeeForm regFeeForm) throws Exception;
}
