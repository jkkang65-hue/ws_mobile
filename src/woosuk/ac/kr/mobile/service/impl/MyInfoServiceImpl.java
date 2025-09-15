package woosuk.ac.kr.mobile.service.impl;

import lombok.extern.slf4j.Slf4j;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import woosuk.ac.kr.mobile.service.MyInfoService;
import woosuk.ac.kr.mobile.vo.MyInfoForm;
import woosuk.ac.kr.mobile.vo.MyInfoVO;

@Slf4j
@Service
public class MyInfoServiceImpl implements MyInfoService {

	@Autowired
	private MyInfoDao myInfoDao;

	@Override
	public MyInfoVO selectMyStudInfoVO(MyInfoForm myInfoForm)  throws Exception {
		return myInfoDao.selectMyStudInfoVO(myInfoForm);
	}

	@Override
	public MyInfoVO selectMyEmpInfoVO(MyInfoForm myInfoForm) throws Exception {
		return myInfoDao.selectMyEmpInfoVO(myInfoForm);
	}
}