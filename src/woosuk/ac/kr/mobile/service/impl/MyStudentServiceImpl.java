package woosuk.ac.kr.mobile.service.impl;

import java.util.List;

import lombok.extern.slf4j.Slf4j;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import woosuk.ac.kr.mobile.service.MyStudService;
import woosuk.ac.kr.mobile.vo.MyStudForm;
import woosuk.ac.kr.mobile.vo.MyStudVO;

@Slf4j
@Service
public class MyStudentServiceImpl implements MyStudService {

	@Autowired
	private MyStudentDao myStudentDao;

	@Override
	public List<MyStudVO> selectMyStudentListVO(MyStudForm myStudForm) throws Exception {
		return myStudentDao.selectMyStudentListVO(myStudForm);
	}

}