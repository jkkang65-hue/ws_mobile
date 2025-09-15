package woosuk.ac.kr.mobile.service.impl;

import java.sql.SQLException;
import java.util.List;

import lombok.extern.slf4j.Slf4j;

import org.apache.ibatis.session.SqlSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import woosuk.ac.kr.mobile.vo.MyLectForm;
import woosuk.ac.kr.mobile.vo.MyLectVO;

@Slf4j
@Repository
public class MyLectDao{
	@Autowired
	private SqlSession sqlSession;
	public List<MyLectVO> selectMyLectureListVO(MyLectForm myLectForm) throws Exception {
		return sqlSession.selectList("selectMyLectureListVO", myLectForm);
	}
}