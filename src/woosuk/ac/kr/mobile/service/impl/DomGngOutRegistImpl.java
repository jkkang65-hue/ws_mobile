package woosuk.ac.kr.mobile.service.impl;

import java.util.List;

import lombok.extern.slf4j.Slf4j;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import woosuk.ac.kr.mobile.service.DomGngOutRegistForm;
import woosuk.ac.kr.mobile.service.DomGngOutRegistService;
import woosuk.ac.kr.mobile.vo.DomGngOutRegistCheckVO;
import woosuk.ac.kr.mobile.vo.DomGngOutRegistVO;

@Slf4j
@Service
public class DomGngOutRegistImpl implements DomGngOutRegistService 
{
	@Autowired
	private DomGngOutRegistDao domGngOutRegistDao;

	@Override
	public List<DomGngOutRegistVO> selectGngOutRegistList(DomGngOutRegistForm domGngOutRegistForm) throws Exception 
	{
		return domGngOutRegistDao.selectGngOutRegistList(domGngOutRegistForm);
	}

	public boolean selectGngOutRegistCheck(DomGngOutRegistForm domGngOutRegistForm) throws Exception 
	{
		//기숙사생인지 여부 체크
		List<DomGngOutRegistCheckVO> masterCheck = domGngOutRegistDao.getExtAdrMasterCheck(domGngOutRegistForm);
		//기숙사 퇴사한 학생인지 여부
		List<DomGngOutRegistCheckVO> rtrmCheck = domGngOutRegistDao.getExtAdrRtrmCheck(domGngOutRegistForm);
		
		//기숙사생이 아니면 외출, 외박 신청 불가
		if(masterCheck.get(0).getChk().equals("Y"))
		{
			//기숙사 퇴사여부가 'Y' 퇴사한 학생인 외출, 외박 신청 불가
			if(rtrmCheck.get(0).getChk().equals("Y"))
			{
				return false;
			}
			else
			{
			}
		}
		else
		{
			return false;
		}
		
		return true;
	}
	
	public boolean selectGngOutEcnyPeriodCheck(DomGngOutRegistForm domGngOutRegistForm) throws Exception
	{
		List<DomGngOutRegistCheckVO> ecnyPeriod = domGngOutRegistDao.getExtAdrEcnyPeriodCheck(domGngOutRegistForm);
		
		//테스트를 위해 임시로 주석 처리함.
		if(Integer.parseInt(ecnyPeriod.get(0).getChk()) > 0)
		{
		}
		else
		{
			return false;
		}
		
		return true;
	}
	
	public List<DomGngOutRegistVO> selectGngOutDate(DomGngOutRegistForm domGngOutRegistForm) throws Exception 
	{
		return domGngOutRegistDao.selectGngOutDate(domGngOutRegistForm);
	}
	
	public int insertGngOutRegistList(DomGngOutRegistForm domGngOutRegistForm) throws Exception 
	{
		return domGngOutRegistDao.insertGngOutRegistList(domGngOutRegistForm);
	}
}