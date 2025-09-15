package woosuk.ac.kr.mobile.service.impl;

import java.util.List;

import lombok.extern.slf4j.Slf4j;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import woosuk.ac.kr.mobile.service.GradeService;
import woosuk.ac.kr.mobile.vo.GradeForm;
import woosuk.ac.kr.mobile.vo.GradeVO;

@Slf4j
@Service
public class GradeServiceImpl implements GradeService {

	@Autowired
	private GradeDao gradeDao;

	@Override
	public List<GradeVO> selectGradeVO(GradeForm gradeForm) throws Exception {
		return gradeDao.selectGradeVO(gradeForm);
	}


}