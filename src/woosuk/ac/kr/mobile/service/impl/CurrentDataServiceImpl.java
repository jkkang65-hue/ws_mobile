package woosuk.ac.kr.mobile.service.impl;

import lombok.extern.slf4j.Slf4j;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import woosuk.ac.kr.mobile.service.CurrentDataService;
import woosuk.ac.kr.mobile.vo.CurrentDataVO;

@Slf4j
@Service
public class CurrentDataServiceImpl implements CurrentDataService {

	@Autowired
	private CurrentDataDao currentDataDao;
	
	@Override
	public CurrentDataVO selectCurrentData() throws Exception {
		return currentDataDao.selectCurrentData();
	}
}