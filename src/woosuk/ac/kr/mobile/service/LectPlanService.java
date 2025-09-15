package woosuk.ac.kr.mobile.service;

import java.util.List;

import woosuk.ac.kr.mobile.vo.LectPlanForm;
import woosuk.ac.kr.mobile.vo.LectPlanVO1;
import woosuk.ac.kr.mobile.vo.LectPlanVO2;
import woosuk.ac.kr.mobile.vo.LectPlanVO3;

public interface LectPlanService {
	public LectPlanVO1 selectLectPlanDetailVO1(LectPlanForm lectPlanForm) throws Exception;
	public List<LectPlanVO2> selectLectPlanDetailVO2(LectPlanForm lectPlanForm) throws Exception;
	public List<LectPlanVO3> selectLectPlanDetailVO3(LectPlanForm lectPlanForm) throws Exception;
	
	//public List<LectPlanVO1_0> selectLectPlanDetailVO1_0(LectPlanForm lectPlanForm) throws Exception;
	//public LectPlanVO1_01 selectLectPlanDetailVO1_1(LectPlanForm lectPlanForm) throws Exception;
}
