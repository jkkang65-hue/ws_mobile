package woosuk.ac.kr.mobile.web;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import lombok.extern.slf4j.Slf4j;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.SessionAttributes;

import woosuk.ac.kr.mobile.service.DomGngOutRegistForm;
import woosuk.ac.kr.mobile.service.DomGngOutRegistService;
import woosuk.ac.kr.mobile.vo.CurrentDataVO;
import woosuk.ac.kr.mobile.vo.DomGngOutRegistCheckVO;
import woosuk.ac.kr.mobile.vo.DomGngOutRegistVO;
import woosuk.ac.kr.mobile.vo.UserMasterVO;

@Slf4j
@SessionAttributes("userMasterVO")
@Controller
public class DomGngOutRegistController 
{
	@Autowired
	private DomGngOutRegistService domGngOutRegistService;
	
	//처음 로딩되는 함수
	@RequestMapping(value = "godomGngOut.do")
	public String godomGngOut(HttpServletRequest request, ModelMap model, @ModelAttribute("domGngOutRegistForm") DomGngOutRegistForm domGngOutRegistForm) 
	{
		try 
		{
			UserMasterVO userMasterVO = (UserMasterVO) request.getSession().getAttribute("userMasterVO");
			
			domGngOutRegistForm.setObjNo(userMasterVO.getUserId());
			domGngOutRegistForm.setGnotBeginDe("");
			domGngOutRegistForm.setGnotEndDe("");
			
			List<DomGngOutRegistVO> domGngOutRegistList = domGngOutRegistService.selectGngOutRegistList(domGngOutRegistForm);
			
			model.addAttribute("domGngOutRegistList", domGngOutRegistList);
			model.addAttribute("userId", userMasterVO.getUserId());
		} 
		catch (Exception e) 
		{
			e.printStackTrace();
		}
		
		return "domGngOutRegistList";
	}
	
	//조회 버튼 함수
	@RequestMapping(value = "godomGngOutList.do")
	public String godomGngOutList(HttpServletRequest request, ModelMap model, @ModelAttribute("domGngOutRegistForm") DomGngOutRegistForm domGngOutRegistForm) 
	{
		try 
		{
			UserMasterVO userMasterVO = (UserMasterVO) request.getSession().getAttribute("userMasterVO");
			
			domGngOutRegistForm.setObjNo(userMasterVO.getUserId());
			
			List<DomGngOutRegistVO> domGngOutRegistList = domGngOutRegistService.selectGngOutRegistList(domGngOutRegistForm);
			
			model.addAttribute("domGngOutRegistList", domGngOutRegistList);
			model.addAttribute("userId", userMasterVO.getUserId());
			
			model.addAttribute("gnotBeginDe", domGngOutRegistForm.getGnotBgnTm());
			model.addAttribute("gnotEndDe", domGngOutRegistForm.getGnotEndTm());
		} 
		catch (Exception e) 
		{
			e.printStackTrace();
		}
		
		return "domGngOutRegistList";
	}
	
	//등록 화면이동 함수
	@RequestMapping(value = "godomGngOutRegist.do")
	public String godomGngOutRegist(HttpServletRequest request, ModelMap model, @ModelAttribute("domGngOutRegistForm") DomGngOutRegistForm domGngOutRegistForm) 
	{
		try 
		{
			UserMasterVO userMasterVO = (UserMasterVO) request.getSession().getAttribute("userMasterVO");
			CurrentDataVO currentDataVO = (CurrentDataVO) request.getSession().getAttribute("currentDataVO");
			
			//현재날짜의 학년도, 학기 세팅
			domGngOutRegistForm.setSchYearRcd(currentDataVO.getYear());
			domGngOutRegistForm.setSmtRcd(currentDataVO.getSmt());
			//캠퍼스 정보 세팅
			domGngOutRegistForm.setConfmAt(userMasterVO.getCampusSe());
			//기본정보세팅
			domGngOutRegistForm.setObjNo(userMasterVO.getUserId());
			
			//테스트를 위해 데이터가 있는 값을 세팅함
//			domGngOutRegistForm.setSchYearRcd("CA0062013");
//			domGngOutRegistForm.setSmtRcd("CA00390");
//			//캠퍼스 정보 세팅
//			domGngOutRegistForm.setConfmAt("CA02401");
			
			boolean bcheck = domGngOutRegistService.selectGngOutRegistCheck(domGngOutRegistForm);
			
			//기숙사생인지 퇴사여부인지를 체크한다.
			if(!bcheck)
			{
				//등록메세지 설정
				String ReusltScript = "";
				
				ReusltScript += "<script type='text/javaScript' language='javascript'>";
				ReusltScript += "alert('기숙사생만 신청 가능합니다..');";
				ReusltScript += "</script>";
				
				model.addAttribute("reusltScript", ReusltScript);
				
				return "domGngOutRegistList";
			}
			
			//테스트를 위해 주석 처리
			bcheck = domGngOutRegistService.selectGngOutEcnyPeriodCheck(domGngOutRegistForm);
			//신청가능기간인지를 체크한다.
			if(!bcheck)
			{
				//등록메세지 설정
				String ReusltScript = "";
				
				ReusltScript += "<script type='text/javaScript' language='javascript'>";
				ReusltScript += "alert('외출, 외박 신청기간이 아닙니다.');";
				ReusltScript += "</script>";
				
				model.addAttribute("reusltScript", ReusltScript);
				
				return "domGngOutRegistList";
			}
			
			List<DomGngOutRegistVO> temp = domGngOutRegistService.selectGngOutDate(domGngOutRegistForm);
			
			model.addAttribute("gnotBeginDate", temp.get(0).getGnotBeginDe());
			model.addAttribute("gnotEndDete", temp.get(0).getGnotEndDe());
		} 
		catch (Exception e) 
		{
			e.printStackTrace();
		}
		
		return "domGngOutRegist";
	}
	
	//외출, 외박 신청하는 함수
	@RequestMapping(value = "godomGngOutRegistInsert.do")
	public String godomGngOutRegistInsert(HttpServletRequest request, ModelMap model, @ModelAttribute("domGngOutRegistForm") DomGngOutRegistForm domGngOutRegistForm) 
	{
		try 
		{
			UserMasterVO userMasterVO = (UserMasterVO) request.getSession().getAttribute("userMasterVO");
			
			CurrentDataVO currentDataVO = (CurrentDataVO) request.getSession().getAttribute("currentDataVO");
			
			//현재날짜의 학년도, 학기 세팅
			domGngOutRegistForm.setSchYearRcd(currentDataVO.getYear());
			domGngOutRegistForm.setSmtRcd(currentDataVO.getSmt());
			//캠퍼스 정보 세팅
			domGngOutRegistForm.setConfmAt(userMasterVO.getCampusSe());
			
			//테스트를 위해 데이터가 있는 값을 세팅함
//			domGngOutRegistForm.setSchYearRcd("CA0062013");
//			domGngOutRegistForm.setSmtRcd("CA00390");
//			//캠퍼스 정보 세팅
//			domGngOutRegistForm.setConfmAt("CA02401");

			//기본정보세팅
			domGngOutRegistForm.setObjNo(userMasterVO.getUserId());
			
			int nResult = domGngOutRegistService.insertGngOutRegistList(domGngOutRegistForm);
			
			if(nResult == 1)
			{
				//등록메세지 설정
				String ReusltScript = "";
				
				ReusltScript += "<script type='text/javaScript' language='javascript'>";
				ReusltScript += "alert('신청 완료되었습니다.');";
				ReusltScript += "</script>";
				
				model.addAttribute("reusltScript", ReusltScript);
			}
			else
			{
				String ReusltScript = "";
				
				ReusltScript += "<script type='text/javaScript' language='javascript'>";
				ReusltScript += "alert('정상적으로 신청되지 않았습니다.');";
				ReusltScript += "</script>";
				
				model.addAttribute("reusltScript", ReusltScript);
				
				return "domGngOutRegist";
			}
			
		} 
		catch (Exception e) 
		{
			e.printStackTrace();
		}
		
		return "domGngOutRegistList";
	}
	
	//상세화면 -> 삭제
	@RequestMapping(value = "godomGngOutDetail.do")
	public String godomGngOutDetail(HttpServletRequest request, ModelMap model, @ModelAttribute("domGngOutRegistForm") DomGngOutRegistForm domGngOutRegistForm) 
	{
		try 
		{
			UserMasterVO userMasterVO = (UserMasterVO) request.getSession().getAttribute("userMasterVO");
			
			domGngOutRegistForm.setObjNo(userMasterVO.getUserId());
		} 
		catch (Exception e) 
		{
			e.printStackTrace();
		}
		
		return "domGngOutRegistDetail";
	}

}

























