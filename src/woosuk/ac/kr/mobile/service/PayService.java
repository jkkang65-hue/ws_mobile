package woosuk.ac.kr.mobile.service;

import java.util.List;

import woosuk.ac.kr.mobile.vo.PayForm;
import woosuk.ac.kr.mobile.vo.PayVO;


public interface PayService 
{
	public List<PayVO> selectPay(PayForm payForm) throws Exception;
}
