package woosuk.ac.kr.mobile.service;

import java.util.List;

import woosuk.ac.kr.mobile.vo.GradeForm;
import woosuk.ac.kr.mobile.vo.GradeVO;




public interface GradeService {
	public List<GradeVO> selectGradeVO(GradeForm gradeForm) throws Exception;
}
