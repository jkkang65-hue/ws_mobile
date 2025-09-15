package woosuk.ac.kr.mobile.web;

import java.text.DecimalFormat;

import javax.servlet.http.HttpServletRequest;

import lombok.extern.slf4j.Slf4j;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.SessionAttributes;

import woosuk.ac.kr.mobile.service.CurrentDataService;
import woosuk.ac.kr.mobile.service.LoanService;
import woosuk.ac.kr.mobile.vo.CurrentDataVO;
import woosuk.ac.kr.mobile.vo.LoanForm;
import woosuk.ac.kr.mobile.vo.LoanVO;
import woosuk.ac.kr.mobile.vo.UserMasterVO;

@Slf4j
@SessionAttributes("loginVO")
@Controller
public class LoanController {
	@Autowired
	private LoanService LoanService;
	@Autowired
	private CurrentDataService currentDataService;

	@RequestMapping(value = "goLoan.do")
	public String loan(HttpServletRequest request, @ModelAttribute("LoanForm") LoanForm loanForm, ModelMap model) throws Exception {

		try {
			log.debug("Loan ");

			CurrentDataVO currentDataVO = currentDataService.selectCurrentData();
			String year = currentDataVO.getYear();
			String smt = currentDataVO.getSmt();

			UserMasterVO userMasterVO = (UserMasterVO) request.getSession().getAttribute("userMasterVO");
			String objNo = userMasterVO.getUserId();

			loanForm.setStudId(objNo);
			if (loanForm.getSchYearRcd() == null) {
				loanForm.setSchYearRcd(year);
				loanForm.setSmtRcd(smt);
			}

			log.debug("LoanForm : {}  ", loanForm);
			LoanVO loanVO = LoanService.selectLoanResult(loanForm);
			if(loanVO != null){
				DecimalFormat df = new DecimalFormat("#,##0");
				String loanAmt = df.format(Double.parseDouble(loanVO.getLoanAmt()));
				loanVO.setLoanAmt(loanAmt);				
			}			

			model.addAttribute("loanVO", loanVO);
			model.addAttribute("loanForm", loanForm);

		} catch (Exception e) {
			e.printStackTrace();
		}

		return "loanDetail";
	}
}