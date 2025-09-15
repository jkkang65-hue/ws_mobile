package woosuk.ac.kr.mobile.service.impl;



import lombok.extern.slf4j.Slf4j;

import org.apache.ibatis.session.SqlSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import woosuk.ac.kr.mobile.vo.CurrentDataVO;

@Slf4j
@Repository
public class CurrentDataDao {
	@Autowired
	private SqlSession sqlSession;
	
	public CurrentDataVO selectCurrentData() throws Exception {
		return sqlSession.selectOne("selectCurrentData");
	}
	
}