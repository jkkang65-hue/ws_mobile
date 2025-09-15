package woosuk.ac.kr.mobile.service;

import java.util.List;

import woosuk.ac.kr.mobile.vo.DomGngOutRegistCheckVO;
import woosuk.ac.kr.mobile.vo.DomGngOutRegistVO;

public interface DomGngOutRegistService 
{
	public List<DomGngOutRegistVO> selectGngOutRegistList(DomGngOutRegistForm domGngOutRegistForm) throws Exception;
	public int insertGngOutRegistList(DomGngOutRegistForm domGngOutRegistForm) throws Exception;
	
	public boolean selectGngOutRegistCheck(DomGngOutRegistForm domGngOutRegistForm) throws Exception;
	public boolean selectGngOutEcnyPeriodCheck(DomGngOutRegistForm domGngOutRegistForm) throws Exception;
	
	public List<DomGngOutRegistVO> selectGngOutDate(DomGngOutRegistForm domGngOutRegistForm) throws Exception;
}
