package woosuk.ac.kr.mobile.web;

import javax.servlet.http.HttpServletRequest;

import lombok.extern.slf4j.Slf4j;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.SessionAttributes;

import woosuk.ac.kr.mobile.service.CurrentDataService;
import woosuk.ac.kr.mobile.service.DomApplyResultService;
import woosuk.ac.kr.mobile.vo.CurrentDataVO;
import woosuk.ac.kr.mobile.vo.DomApplyResultForm;
import woosuk.ac.kr.mobile.vo.DomApplyResultVO;
import woosuk.ac.kr.mobile.vo.UserMasterVO;

@Slf4j
@SessionAttributes("loginVO")
@Controller
public class DomApplyResultController {
	@Autowired
	private DomApplyResultService domApplyResultService;
	@Autowired
	private CurrentDataService currentDataService;

	@RequestMapping(value = "goDomApply.do")
	public String domApply(HttpServletRequest request, @ModelAttribute("domApplyResultForm") DomApplyResultForm domApplyResultForm, ModelMap model) throws Exception {

		try {
			CurrentDataVO currentDataVO = currentDataService.selectCurrentData();
			String year = currentDataVO.getYear();
			String smt = currentDataVO.getSmt();
			String endDt = currentDataVO.getEndDt();

			UserMasterVO userMasterVO = (UserMasterVO) request.getSession().getAttribute("userMasterVO");
			String campusSe = userMasterVO.getCampusSe();
			String nltySe = userMasterVO.getNltySe();
			String objNo = userMasterVO.getUserId();

			domApplyResultForm.setStrCampusDiv(campusSe);
			domApplyResultForm.setStrLanDivRcd(nltySe);
			domApplyResultForm.setStrKeyDate(endDt);
			domApplyResultForm.setStrObjNo(objNo);

			if (domApplyResultForm.getSchYearRcd() == null) {
				domApplyResultForm.setSchYearRcd(year);
				domApplyResultForm.setSmtRcd(smt);
			}
			log.debug("domApplyResultForm : {}  ", domApplyResultForm);
			DomApplyResultVO domApplyResultVO = domApplyResultService.selectDomApplyResult(domApplyResultForm);
			log.debug("domApplyResultVO : {}  ", domApplyResultVO);

			model.addAttribute("domApplyResultVO", domApplyResultVO);
			model.addAttribute("domApplyResultForm", domApplyResultForm);

		} catch (Exception e) {
			e.printStackTrace();
		}

		return "domApplyResultDetail";
	}
}