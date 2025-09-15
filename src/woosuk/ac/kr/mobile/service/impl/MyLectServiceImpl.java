package woosuk.ac.kr.mobile.service.impl;

import java.util.List;

import lombok.extern.slf4j.Slf4j;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import woosuk.ac.kr.mobile.service.MyLectService;
import woosuk.ac.kr.mobile.vo.MyLectForm;
import woosuk.ac.kr.mobile.vo.MyLectVO;

@Slf4j
@Service
public class MyLectServiceImpl implements MyLectService {

	@Autowired
	private MyLectDao myLectDao;

	@Override
	public List<MyLectVO> selectMyLectureListVO(MyLectForm myLectForm) throws Exception {
		List<MyLectVO> myLectVOList = myLectDao.selectMyLectureListVO(myLectForm);
		return myLectVOList;
	}

}