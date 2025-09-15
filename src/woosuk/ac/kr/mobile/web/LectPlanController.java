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
import org.springframework.web.bind.annotation.SessionAttributes;

import woosuk.ac.kr.mobile.service.LectPlanService;
import woosuk.ac.kr.mobile.vo.LectPlanForm;
import woosuk.ac.kr.mobile.vo.LectPlanVO1;
import woosuk.ac.kr.mobile.vo.LectPlanVO2;
import woosuk.ac.kr.mobile.vo.LectPlanVO3;

@Slf4j
@SessionAttributes("userMasterVO")
@Controller
public class LectPlanController {
	@Autowired
	private LectPlanService lectPlanService;

	@RequestMapping(value = "lectPlan.do")
	public String selecLectPlanDetailVO(HttpServletRequest request, ModelMap model, 
			@ModelAttribute("lectPlanForm") @Valid LectPlanForm lectPlanForm) {
		try {
/*			lectPlanForm.setRefKey("CCS_OPEN_DEV_20141000307103_01");
			lectPlanForm.setSchYearRcd("CA0062014");
			lectPlanForm.setSmtRcd("CA00390");*/
			LectPlanVO1 lectPlanVO1 = lectPlanService.selectLectPlanDetailVO1(lectPlanForm);
			
			List<LectPlanVO2> lectPlanVO2 = lectPlanService.selectLectPlanDetailVO2(lectPlanForm);
			List<LectPlanVO3> lectPlanVO3 = lectPlanService.selectLectPlanDetailVO3(lectPlanForm);
			//List<LectPlanVO1_0> lectPlanVO1_0 = lectPlanService.selectLectPlanDetailVO1_0(lectPlanForm);
			//model.addAttribute("lectPlanVO1_0", lectPlanVO1_0);
			model.addAttribute("lectPlanVO1", lectPlanVO1);
			model.addAttribute("lectPlanVO2", lectPlanVO2);
			model.addAttribute("lectPlanVO3", lectPlanVO3);
			
			
			log.debug("lectPlanVO1 {}",lectPlanVO1);
			//log.debug("lectPlanVO1_0 {}",lectPlanVO1_0);
			//log.debug("lectPlanVO1_1 {}",lectPlanVO1_1);
			log.debug("lectPlanVO2 {}",lectPlanVO2);
			log.debug("lectPlanVO3 {}",lectPlanVO3);
			log.debug("lectPlanForm {}",lectPlanForm);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return "lectPlanDetail";
	}
}