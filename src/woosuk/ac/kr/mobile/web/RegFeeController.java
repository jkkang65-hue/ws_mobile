package woosuk.ac.kr.mobile.web;

import java.text.DecimalFormat;
import java.util.List;

import javax.servlet.http.HttpServletRequest;

import lombok.extern.slf4j.Slf4j;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.SessionAttributes;

import woosuk.ac.kr.mobile.service.RegFeeService;
import woosuk.ac.kr.mobile.vo.RegFeeForm;
import woosuk.ac.kr.mobile.vo.RegFeeVO;
import woosuk.ac.kr.mobile.vo.UserMasterVO;

@Slf4j
@SessionAttributes("loginVO")
@Controller
public class RegFeeController {
	@Autowired
	private RegFeeService RegFeeService;

	@RequestMapping(value = "goRegFee.do")
	public String domApply(HttpServletRequest request, @ModelAttribute("RegFeeForm") RegFeeForm regFeeForm, ModelMap model) throws Exception {
		try {
			log.debug("RegFee ");
			UserMasterVO userMasterVO = (UserMasterVO) request.getSession().getAttribute("userMasterVO");
			String objNo = userMasterVO.getUserId();
			regFeeForm.setUserId(objNo);
			List<RegFeeVO> regFeeVO = RegFeeService.selectRegFeeResult(regFeeForm);
			model.addAttribute("regFeeVO", regFeeVO);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return "regFeeDetail";
	}
}