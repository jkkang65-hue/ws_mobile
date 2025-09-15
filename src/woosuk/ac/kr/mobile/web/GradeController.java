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

import woosuk.ac.kr.mobile.service.CurrentDataService;
import woosuk.ac.kr.mobile.service.GradeService;
import woosuk.ac.kr.mobile.vo.CurrentDataVO;
import woosuk.ac.kr.mobile.vo.GradeForm;
import woosuk.ac.kr.mobile.vo.GradeVO;
import woosuk.ac.kr.mobile.vo.UserMasterVO;

@Slf4j
@SessionAttributes("userMasterVO")
@Controller
public class GradeController {
	@Autowired
	private GradeService gradeService;
	@Autowired
	private CurrentDataService currentDataService;

	@RequestMapping(value = "goGrade.do")
	public String goGradeVO(HttpServletRequest request, ModelMap model, @ModelAttribute("gradeForm") @Valid GradeForm gradeForm) throws Exception {
		model.addAttribute("gradeForm", null);
		model.addAttribute("gradeVO", null);
		return "gradeDetail";
	}

	@RequestMapping(value = "grade.do")
	public String selectGradeVO(HttpServletRequest request, ModelMap model, @ModelAttribute("gradeForm") @Valid GradeForm gradeForm) throws Exception {
		try {
			UserMasterVO userMasterVO = (UserMasterVO) request.getSession().getAttribute("userMasterVO");

			CurrentDataVO currentDataVO = currentDataService.selectCurrentData();
			String year = currentDataVO.getYear();
			String smt = currentDataVO.getSmt();
			String endDt = currentDataVO.getEndDt();

			gradeForm.setStudId(userMasterVO.getUserId());
			gradeForm.setLanDivRcd(userMasterVO.getNltySe());
			gradeForm.setKeyDate(endDt);

			if (gradeForm.getSchYearRcd() == null) {
				gradeForm.setSchYearRcd(year);
				gradeForm.setSmtRcd(smt);
			}

			List<GradeVO> gradeVO = gradeService.selectGradeVO(gradeForm);

			model.addAttribute("gradeForm", gradeForm);
			model.addAttribute("gradeVO", gradeVO);

		} catch (Exception e) {
			e.printStackTrace();
		}
		return "gradeDetail";
	}
	/*
	 * @RequestMapping(value = "goGrade.do") public String goSelectGradeVO(HttpServletRequest request, ModelMap model,
	 * 
	 * @ModelAttribute("gradeForm") @Valid GradeForm gradeForm) throws Exception { model.addAttribute("gradeForm", gradeForm); return "gradeDetail"; }
	 */
}