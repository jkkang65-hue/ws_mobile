package woosuk.ac.kr.mobile.service.impl;

import java.util.List;

import lombok.extern.slf4j.Slf4j;

import org.apache.ibatis.session.SqlSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import woosuk.ac.kr.mobile.vo.RegFeeForm;
import woosuk.ac.kr.mobile.vo.RegFeeVO;

@Slf4j
@Repository
public class RegFeeDao {
	@Autowired
	private SqlSession sqlSession;
	
	public List<RegFeeVO> selectRegFeeResult(RegFeeForm regFeeForm) throws Exception {
		return sqlSession.selectList("selectRegFeeResult", regFeeForm);		
	}

	
}