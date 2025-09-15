package woosuk.ac.kr.mobile.service.impl;

import java.util.List;

import lombok.extern.slf4j.Slf4j;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import woosuk.ac.kr.mobile.service.PayService;
import woosuk.ac.kr.mobile.vo.PayForm;
import woosuk.ac.kr.mobile.vo.PayVO;

@Slf4j
@Service
public class PayServiceImpl implements PayService 
{
	@Autowired
	private PayDao payDao;

	@Override
	public List<PayVO> selectPay(PayForm payForm) throws Exception 
	{
		return payDao.selectPay(payForm);
	}

}