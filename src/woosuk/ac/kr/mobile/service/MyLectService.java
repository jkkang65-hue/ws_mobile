package woosuk.ac.kr.mobile.service;

import java.util.List;

import org.springframework.transaction.annotation.Transactional;

import woosuk.ac.kr.mobile.vo.MyLectForm;
import woosuk.ac.kr.mobile.vo.MyLectVO;

public interface MyLectService {
	public List<MyLectVO> selectMyLectureListVO(MyLectForm myLectForm) throws Exception;
}
