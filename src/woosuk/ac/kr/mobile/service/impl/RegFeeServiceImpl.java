package woosuk.ac.kr.mobile.service.impl;

import java.util.List;

import lombok.extern.slf4j.Slf4j;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import woosuk.ac.kr.mobile.service.RegFeeService;
import woosuk.ac.kr.mobile.vo.RegFeeForm;
import woosuk.ac.kr.mobile.vo.RegFeeVO;

@Slf4j
@Service
public class RegFeeServiceImpl implements RegFeeService {

	@Autowired
	private RegFeeDao regFeeDao;

	@Override
	public List<RegFeeVO> selectRegFeeResult(RegFeeForm regFeeForm) throws Exception {
		return regFeeDao.selectRegFeeResult(regFeeForm);
	}
	

}