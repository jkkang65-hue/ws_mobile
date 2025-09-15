package woosuk.ac.kr.mobile.service;

import woosuk.ac.kr.mobile.vo.MyInfoForm;
import woosuk.ac.kr.mobile.vo.MyInfoVO;

public interface MyInfoService {
	public MyInfoVO selectMyStudInfoVO(MyInfoForm myInfoForm) throws Exception;
	public MyInfoVO selectMyEmpInfoVO(MyInfoForm myInfoForm) throws Exception;
}