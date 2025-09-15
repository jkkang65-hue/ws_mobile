package woosuk.ac.kr.mobile.service.impl;

import lombok.extern.slf4j.Slf4j;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import woosuk.ac.kr.mobile.service.IdCardService;
import woosuk.ac.kr.mobile.vo.IdCardForm;
import woosuk.ac.kr.mobile.vo.IdCardVO;

@Slf4j
@Service
public class IdCardServiceImpl implements IdCardService {

	@Autowired
	private IdCardDao idCardDao;

	@Override
	public IdCardVO selectIdCardDetailVO(IdCardForm idCardForm) throws Exception {
		return idCardDao.selectIdCardStdDetailVO(idCardForm);
	}

	@Override
	public IdCardVO selectIdCardEmpDetailVO(IdCardForm idCardForm) throws Exception {
		return idCardDao.selectIdCardEmpDetailVO(idCardForm);
	}

}