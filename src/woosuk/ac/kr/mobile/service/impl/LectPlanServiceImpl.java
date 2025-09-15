package woosuk.ac.kr.mobile.service.impl;

import java.util.List;

import lombok.extern.slf4j.Slf4j;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import woosuk.ac.kr.mobile.service.LectPlanService;
import woosuk.ac.kr.mobile.vo.LectPlanForm;
import woosuk.ac.kr.mobile.vo.LectPlanVO1;
import woosuk.ac.kr.mobile.vo.LectPlanVO2;
import woosuk.ac.kr.mobile.vo.LectPlanVO3;

@Slf4j
@Service
public class LectPlanServiceImpl implements LectPlanService {

	@Autowired
	private LectPlanDao lectPlanDao;
	
	
	@Override
	public LectPlanVO1 selectLectPlanDetailVO1(LectPlanForm lectPlanForm) throws Exception {
		LectPlanVO1 lectPlanVO1 = lectPlanDao.selectLectPlanDetailVO1(lectPlanForm);
		return lectPlanVO1;
	}
	@Override
	public List<LectPlanVO2> selectLectPlanDetailVO2(LectPlanForm lectPlanForm) throws Exception {
		List<LectPlanVO2> lectPlanVO2 = lectPlanDao.selectLectPlanDetailVO2(lectPlanForm);
		return lectPlanVO2;
	}
	@Override
	public List<LectPlanVO3> selectLectPlanDetailVO3(LectPlanForm lectPlanForm) throws Exception {
		List<LectPlanVO3> lectPlanVO3 = lectPlanDao.selectLectPlanDetailVO3(lectPlanForm);
		return lectPlanVO3;
	}
	
	/*
	@Override
	public List<LectPlanVO1_0> selectLectPlanDetailVO1_0(LectPlanForm lectPlanForm) throws Exception {
		List<LectPlanVO1_0> lectPlanVO1_0 = lectPlanDao.selectLectPlanDetailVO1_0(lectPlanForm);
		return lectPlanVO1_0;
	}
	@Override
	public LectPlanVO1_1 selectLectPlanDetailVO1_1(LectPlanForm lectPlanForm) throws Exception {
		LectPlanVO1_1 lectPlanVO1_1 = lectPlanDao.selectLectPlanDetailVO1_1(lectPlanForm);
		return lectPlanVO1_1;
	}
	*/

}