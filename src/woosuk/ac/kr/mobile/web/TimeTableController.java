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

import woosuk.ac.kr.mobile.service.TimeTableService;
import woosuk.ac.kr.mobile.vo.CurrentDataVO;
import woosuk.ac.kr.mobile.vo.RawTimeTableVO;
import woosuk.ac.kr.mobile.vo.TimeTableForm;
import woosuk.ac.kr.mobile.vo.TimeTableVO;
import woosuk.ac.kr.mobile.vo.UserMasterVO;

@Slf4j
@SessionAttributes("userMasterVO")
@Controller
public class TimeTableController {
	@Autowired
	private TimeTableService timeTableService;

	@RequestMapping(value = "rawTimeTable.do")
	public String selectRawTimeTable(HttpServletRequest request, ModelMap model, @ModelAttribute("timeTableForm") @Valid TimeTableForm timeTableForm) {
		try {
			List<RawTimeTableVO> timeTableVOList = null;
			RawTimeTableVO[][] rawTimeTable = new RawTimeTableVO[16][6];

			UserMasterVO userMasterVO = (UserMasterVO) request.getSession().getAttribute("userMasterVO");
			String userSe = userMasterVO.getUserSe();
			if ("STD".equals(userSe)) {// 학생
				timeTableVOList = timeTableService.selectRawTimeTableVO(timeTableForm);
			} else if ("PRO".equals(userSe)) {// 교수
				timeTableVOList = timeTableService.selectRawTimeTableVO2(timeTableForm);
			}
			for (RawTimeTableVO rawTimeTableVO : timeTableVOList) {
				int col = rawTimeTableVO.getTimeIdx();
				int row = rawTimeTableVO.getWeekIdx();
				if (row >= 6 || col >= 16)// 시간표 영역을 벗어나는 경우면
					continue;
				else{
					rawTimeTable[col][row] = rawTimeTableVO;
				}
			}
			model.addAttribute("timeTableVOList", timeTableVOList);
			model.addAttribute("timeTableForm", timeTableForm);
			
			model.addAttribute("rawTimeTable", rawTimeTable);
			model.addAttribute("isEmptyVO", timeTableVOList.size()==0 ? true : false);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return "timeTableDetail";
	}

	@RequestMapping(value = "goRawTimeTable.do")
	public String goRawTimeTable(HttpServletRequest request, ModelMap model, @ModelAttribute("timeTableForm") @Valid TimeTableForm timeTableForm) {
		try {
			CurrentDataVO currentDataVO = (CurrentDataVO) request.getSession().getAttribute("currentDataVO");
			UserMasterVO userMasterVO = (UserMasterVO) request.getSession().getAttribute("userMasterVO");
			timeTableForm.setUserId(userMasterVO.getUserId());
			timeTableForm.setSchYearRcd(currentDataVO.getYear());
			timeTableForm.setSmtRcd(currentDataVO.getSmt());
		} catch (Exception e) {
			e.printStackTrace();
		}
		return selectRawTimeTable(request, model, timeTableForm);
	}
}