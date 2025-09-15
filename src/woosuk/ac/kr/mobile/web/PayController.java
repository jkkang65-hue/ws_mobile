package woosuk.ac.kr.mobile.web;

import java.util.Calendar;
import java.util.List;

import javax.servlet.http.HttpServletRequest;

import lombok.extern.slf4j.Slf4j;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.SessionAttributes;

import woosuk.ac.kr.mobile.service.PayService;
import woosuk.ac.kr.mobile.vo.PayForm;
import woosuk.ac.kr.mobile.vo.PayVO;
import woosuk.ac.kr.mobile.vo.UserMasterVO;

@Slf4j
@SessionAttributes("userMasterVO")
@Controller
public class PayController {
	@Autowired
	private PayService payService;

	@RequestMapping(value = "goPay.do")
	public String goPay(HttpServletRequest request, ModelMap model, @ModelAttribute("payForm") PayForm payForm) {
		try {
			UserMasterVO userMasterVO = (UserMasterVO) request.getSession().getAttribute("userMasterVO");
			// 현제 년도와 달 알아오기
			String[] str = weekCalendar("");
			String st_dt = str[0].substring(0, 4) + str[0].substring(4, 6);
			// 세팅후
			payForm.setPayDate(st_dt);
			payForm.setUserId(userMasterVO.getUserId());

			List<PayVO> payVO = payService.selectPay(payForm);

			model.addAttribute("payVO", payVO);
			model.addAttribute("year", str[0].substring(0, 4));
			model.addAttribute("month", str[0].substring(4, 6));
			model.addAttribute("userId", userMasterVO.getUserId());
		} catch (Exception e) {
			e.printStackTrace();
		}
		return "payDetail";
	}

	@RequestMapping(value = "selectGoPay.do")
	public String selectGoPay(HttpServletRequest request, ModelMap model, @ModelAttribute("payForm") PayForm payForm) throws Exception {
		try {
			UserMasterVO userMasterVO = (UserMasterVO) request.getSession().getAttribute("userMasterVO");

			List<PayVO> payVO = payService.selectPay(payForm);

			model.addAttribute("payVO", payVO);
			model.addAttribute("year", payForm.getPayDate().substring(0, 4));
			model.addAttribute("month", payForm.getPayDate().substring(4, 6));
			model.addAttribute("userId", userMasterVO.getUserId());
		} catch (Exception e) {
			e.printStackTrace();
		}
		return "payDetail";
	}

	public String[] weekCalendar(String yyyymmdd) {
		String[] arrYMD = null;
		try {
			Calendar cal = Calendar.getInstance();
			int toYear = 0;
			int toMonth = 0;
			int toDay = 0;

			if (yyyymmdd == null || yyyymmdd.equals("")) { // 파라메타값이 없을경우 오늘날짜
				toYear = cal.get(cal.YEAR);
				toMonth = cal.get(cal.MONTH) + 1;
				toDay = cal.get(cal.DAY_OF_MONTH);
				int yoil = cal.get(cal.DAY_OF_WEEK); // 요일나오게하기(숫자로)
				if (yoil != 1) { // 해당요일이 일요일이 아닌경우
					yoil = yoil - 2;
				} else { // 해당요일이 일요일인경우
					yoil = 7;
				}
				cal.set(toYear, toMonth - 1, toDay - yoil); // 해당주월요일로 세팅
			} else {
				int yy = Integer.parseInt(yyyymmdd.substring(0, 4));
				int mm = Integer.parseInt(yyyymmdd.substring(4, 6)) - 1;
				int dd = Integer.parseInt(yyyymmdd.substring(6, 8));
				cal.set(yy, mm, dd);
			}
			arrYMD = new String[7];

			int inYear = cal.get(cal.YEAR);
			int inMonth = cal.get(cal.MONTH);
			int inDay = cal.get(cal.DAY_OF_MONTH);

			for (int i = 0; i < 7; i++) {
				cal.set(inYear, inMonth, inDay + i); //
				String y = Integer.toString(cal.get(cal.YEAR));
				String m = Integer.toString(cal.get(cal.MONTH) + 1);
				String d = Integer.toString(cal.get(cal.DAY_OF_MONTH));
				if (m.length() == 1)
					m = "0" + m;
				if (d.length() == 1)
					d = "0" + d;
				arrYMD[i] = y + m + d;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return arrYMD;
	}
}
