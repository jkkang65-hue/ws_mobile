package woosuk.ac.kr.mobile.service.impl;
import java.sql.SQLException;
import java.util.List;
import lombok.extern.slf4j.Slf4j;
import org.apache.ibatis.session.SqlSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import woosuk.ac.kr.mobile.vo.PayForm;
import woosuk.ac.kr.mobile.vo.PayVO;


@Slf4j
@Repository
public class PayDao 
{
	@Autowired
	private SqlSession sqlSession;

	public List<PayVO> selectPay(PayForm payForm) throws SQLException 
	{
		return sqlSession.selectList("selectPay", payForm);
	}
}