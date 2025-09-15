package woosuk.ac.kr.mobile.web;

import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.validation.Valid;

import lombok.extern.slf4j.Slf4j;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.SessionAttributes;

import woosuk.ac.kr.mobile.service.MyLectService;
import woosuk.ac.kr.mobile.vo.CurrentDataVO;
import woosuk.ac.kr.mobile.vo.MyLectForm;
import woosuk.ac.kr.mobile.vo.MyLectVO;
import woosuk.ac.kr.mobile.vo.UserMasterVO;

@Slf4j
@SessionAttributes("userMasterVO")
@Controller
public class MyLectController {
	@Autowired
	private MyLectService myLectService;

	@RequestMapping(value = "/myLect.do", method = RequestMethod.POST)
	public String selectMyLectureListVO(HttpServletRequest request, @ModelAttribute("myLectForm") MyLectForm myLectForm, ModelMap model) {
		try {
			log.debug("myLectForm {} ", myLectForm);
			List<MyLectVO> myLectVOList = myLectService.selectMyLectureListVO(myLectForm);
			log.debug("myLectVOList {} ", myLectVOList);
			model.addAttribute("myLectVOList", myLectVOList);
			model.addAttribute("myLectForm", myLectForm);
		} catch (Exception e) {
			e.printStackTrace();
			model.addAttribute("myLectVOList", null);
			model.addAttribute("myLectForm", myLectForm);
		}
		return "myLectureList";
	}

	@RequestMapping(value = "/goMyLect.do")
	public String goMyLectureList(HttpServletRequest request, @ModelAttribute("myLectForm") MyLectForm myLectForm, ModelMap model) throws Exception {
		try {
			UserMasterVO userMasterVO = (UserMasterVO) request.getSession().getAttribute("userMasterVO");
			CurrentDataVO currentDataVO = (CurrentDataVO) request.getSession().getAttribute("currentDataVO");
			myLectForm.setProfNo(userMasterVO.getUserId());
			myLectForm.setSchYearRcd(currentDataVO.getYear());
			myLectForm.setSmtRcd(currentDataVO.getSmt());
		} catch (Exception e) {
			e.printStackTrace();			
		}
		return selectMyLectureListVO(request,myLectForm, model);
	}
}