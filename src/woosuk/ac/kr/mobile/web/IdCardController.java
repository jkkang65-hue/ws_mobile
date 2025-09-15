package woosuk.ac.kr.mobile.web;

import javax.servlet.http.HttpServletRequest;

import lombok.extern.slf4j.Slf4j;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.SessionAttributes;

import woosuk.ac.kr.mobile.service.IdCardService;
import woosuk.ac.kr.mobile.vo.CurrentDataVO;
import woosuk.ac.kr.mobile.vo.IdCardForm;
import woosuk.ac.kr.mobile.vo.IdCardVO;
import woosuk.ac.kr.mobile.vo.UserMasterVO;

@Slf4j
@SessionAttributes("userMasterVO")
@Controller
public class IdCardController {
	@Autowired
	private IdCardService idCardService;

	@RequestMapping(value = "goidCard.do")
	public String selectIdCardDetailVO(HttpServletRequest request, ModelMap model, IdCardForm idCardForm) {
		try 
		{
			UserMasterVO userMasterVO = (UserMasterVO) request.getSession().getAttribute("userMasterVO");
			idCardForm.setUserId(userMasterVO.getUserId());
			log.debug("userMasterVO {} ", userMasterVO);

			IdCardVO idCardVO = null;
			if ("STD".equals(userMasterVO.getUserSe())) 
			{
				idCardVO = idCardService.selectIdCardDetailVO(idCardForm);
			} 
			else 
			{
				idCardVO = idCardService.selectIdCardEmpDetailVO(idCardForm);
			}
			
			log.debug("idCardVO {} ", idCardVO);
			model.addAttribute("idCardVO", idCardVO);
			
			
			//대학, 대학원생이 아니면 직원이나 교수는 type03
			String strTemp = "type03";
			//학생일때 대학, 대학원으로 나눠서 보낸다.
			if(userMasterVO.getUserSe() != null)
			{
				//학생
				if(userMasterVO.getUserSe().toString().equals("STD"))
				{
					if(userMasterVO.getOfcpsSe() != null)
					{
						//대학
						if (userMasterVO.getOfcpsSe().toString().equals("CT503COLL")) 
						{
							strTemp = "type01";
						}
						// 대학원
						else if (userMasterVO.getOfcpsSe().toString().equals("CT503GRAD")) 
						{
							strTemp = "type02";
						}
					}
				}
			}
			model.addAttribute("studType", strTemp);
			
		} 
		catch (Exception e) 
		{
			e.printStackTrace();
		}
		return "idCardDetail";
	}
	
	@RequestMapping(value = "goBarcode.do")
	public String goBarcode(HttpServletRequest request, ModelMap model, @RequestParam("studNo") String studNo ) 
	{
		model.addAttribute("studNo", studNo);
		return "barcodeDetail";
	}
}









