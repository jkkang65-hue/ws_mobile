package woosuk.ac.kr.mobile.service.impl;

import lombok.extern.slf4j.Slf4j;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import woosuk.ac.kr.mobile.service.DomApplyResultService;
import woosuk.ac.kr.mobile.vo.DomApplyResultForm;
import woosuk.ac.kr.mobile.vo.DomApplyResultVO;

@Slf4j
@Service
public class DomApplyResultServiceImpl implements DomApplyResultService {

	@Autowired
	private DomApplyResultDao domApplyResultDao;
	
	@Override
	public DomApplyResultVO selectDomApplyResult(DomApplyResultForm domApplyResultForm) throws Exception {
		return domApplyResultDao.selectDomApplyResult(domApplyResultForm);
	}

}