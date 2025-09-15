package woosuk.ac.kr.mobile.service;

import java.util.List;

import woosuk.ac.kr.mobile.vo.MyStudForm;
import woosuk.ac.kr.mobile.vo.MyStudVO;


public interface MyStudService {
	public List<MyStudVO> selectMyStudentListVO(MyStudForm myStudForm) throws Exception;
}
