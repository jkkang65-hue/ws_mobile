package woosuk.ac.kr.mobile.service.impl;



import java.util.List;

import lombok.extern.slf4j.Slf4j;

import org.apache.ibatis.session.SqlSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import woosuk.ac.kr.mobile.vo.LectPlanForm;
import woosuk.ac.kr.mobile.vo.LectPlanVO1;
import woosuk.ac.kr.mobile.vo.LectPlanVO1_0;
import woosuk.ac.kr.mobile.vo.LectPlanVO2;
import woosuk.ac.kr.mobile.vo.LectPlanVO3;

@Slf4j
@Repository
public class LectPlanDao {
	@Autowired
	private SqlSession sqlSession;
	
	public LectPlanVO1 selectLectPlanDetailVO1(LectPlanForm lectPlanForm) throws Exception {
		return sqlSession.selectOne("selectLectPlanDetailVO1", lectPlanForm);		
	}
	public List<LectPlanVO2> selectLectPlanDetailVO2(LectPlanForm lectPlanForm) throws Exception {
		return sqlSession.selectList("selectLectPlanDetailVO2", lectPlanForm);		
	}
	public List<LectPlanVO3> selectLectPlanDetailVO3(LectPlanForm lectPlanForm) throws Exception {
		return sqlSession.selectList("selectLectPlanDetailVO3", lectPlanForm);		
	}
/*
 * 
 * public List<LectPlanVO1_0> selectLectPlanDetailVO1_0(LectPlanForm lectPlanForm) throws Exception {
		return sqlSession.selectList("selectLectPlanDetailVO1_0", lectPlanForm);		
	}	
	public LectPlanVO1_1 selectLectPlanDetailVO1_1(LectPlanForm lectPlanForm) throws Exception {
		return sqlSession.selectOne("selectLectPlanDetailVO1_1", lectPlanForm);		
	}
*/	
}