package woosuk.ac.kr.mobile.web;

import javax.servlet.http.HttpServletRequest;

import lombok.extern.slf4j.Slf4j;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.SessionAttributes;

import woosuk.ac.kr.mobile.service.MyInfoService;
import woosuk.ac.kr.mobile.vo.MyInfoForm;
import woosuk.ac.kr.mobile.vo.MyInfoVO;
import woosuk.ac.kr.mobile.vo.UserMasterVO;

@Slf4j
@SessionAttributes("userMasterVO")
@Controller
public class MyInfoController {
	@Autowired
	private MyInfoService myInfoService;

	@RequestMapping(value = "goMyInfo.do")
	public String selectMyInfoVO(HttpServletRequest request, ModelMap model, MyInfoForm myInfoForm) {
		try {
			UserMasterVO userMasterVO = (UserMasterVO) request.getSession().getAttribute("userMasterVO");
			myInfoForm.setUserId(userMasterVO.getUserId());
			log.debug("userMasterVO {} ", userMasterVO);

			MyInfoVO myInfoVO = null;
			if ("STD".equals(userMasterVO.getUserSe())) {
				myInfoVO = myInfoService.selectMyStudInfoVO(myInfoForm);
			} else {
				myInfoVO = myInfoService.selectMyEmpInfoVO(myInfoForm);
			}
			log.debug("myInfoVO {} ", myInfoVO);
			model.addAttribute("myInfoVO", myInfoVO);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return "myInfo";
	}
}