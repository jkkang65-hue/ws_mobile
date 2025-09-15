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

import woosuk.ac.kr.mobile.service.MyStudService;
import woosuk.ac.kr.mobile.vo.MyStudForm;
import woosuk.ac.kr.mobile.vo.MyStudVO;

@Slf4j
@SessionAttributes("userMasterVO")
@Controller
public class MyStudController {
	@Autowired
	private MyStudService myStudService;

	@RequestMapping(value = "myStud.do")
	public String goMyStud(HttpServletRequest request, ModelMap model, @ModelAttribute("myStudForm") MyStudForm myStudForm) {
		try {
			log.debug("myStudForm {} ", myStudForm);
			List<MyStudVO> myStudVO = myStudService.selectMyStudentListVO(myStudForm);
			log.debug("myStudVO {} ", myStudVO);
			model.addAttribute("myStudVO", myStudVO);
			model.addAttribute("myStudForm", myStudForm);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return "myStudentList";
	}
}