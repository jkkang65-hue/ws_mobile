package woosuk.ac.kr.mobile.web;

import javax.servlet.http.HttpServletRequest;
import javax.validation.Valid;

import lombok.extern.slf4j.Slf4j;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.SessionAttributes;
import org.springframework.web.bind.support.SessionStatus;

import woosuk.ac.kr.mobile.service.CurrentDataService;
import woosuk.ac.kr.mobile.service.LoginService;
import woosuk.ac.kr.mobile.vo.LoginForm;
import woosuk.ac.kr.mobile.vo.UserMasterVO;

@Slf4j
@SessionAttributes("userMasterVO")
@Controller
public class LoginController {
	@Autowired
	private LoginService loginService;
	@Autowired
	private CurrentDataService currentDataService;

	@RequestMapping(value = "/login.do", method = RequestMethod.GET)
	public String gologin(ModelMap model) {
		return "forward:/goLogin.page";
	}
	
	@RequestMapping(value = "/login.do", method = RequestMethod.POST)
	public String login(HttpServletRequest request, @ModelAttribute("loginForm") @Valid LoginForm loginForm, BindingResult bindingResult, ModelMap model, SessionStatus sessionStatus) {
		String returnPage = null;
		try {
			log.debug("loginForm {} ", loginForm);
			String id = loginForm.getId();
			String password = loginForm.getPassword();
			if (bindingResult.hasErrors()) {
				log.debug("bindingResult {} ", bindingResult);
				if ("".equals(id.trim()) || id == null) {
					model.addAttribute("message", "ID를 입력해 주세요");
				} else if ("".equals(password.trim()) || password == null) {
					model.addAttribute("message", "비밀번호를 입력해 주세요");
				} else {
					model.addAttribute("message", "ID 또는 비밀번호를 정상적으로 다시 입력해 주세요");
				}
				model.addAttribute("isAlerted", true);
				model.addAttribute("loginForm", loginForm);
				returnPage = "forward:/goLogin.page";
			} else {
				UserMasterVO userMasterVO = loginService.selectUserMasterVO(loginForm);
				log.debug("userMasterVO {} ", userMasterVO);
				if (userMasterVO != null && id.equals(userMasterVO.getLoginId())) {
					// 비밀번호  ID로 조회하는 로직 추가( 기존 로직 안건드리려고 이렇게 했음 since 140318) 
					String pwd=loginService.selectUserPwd(loginForm);
					userMasterVO.setPwd(pwd);
					//
					if (password.equals(userMasterVO.getPwd())) {
						clearSession(request,model);
						request.getSession().setAttribute("userMasterVO", userMasterVO);
						request.getSession().setAttribute("currentDataVO", currentDataService.selectCurrentData());
						returnPage = "redirect:/goMain.do";
					} else {
						model.addAttribute("isAlerted", true);
						model.addAttribute("message", "password가 일치하지 않습니다.다시 확인후 입력해 주세요");
						model.addAttribute("loginForm", loginForm);
						returnPage = "forward:/goLogin.page";
					}
				} else {
					model.addAttribute("isAlerted", true);
					model.addAttribute("message", "ID가 존재하지 않습니다.다시 확인후 입력해 주세요");
					model.addAttribute("loginForm", loginForm);
					returnPage = "forward:/goLogin.page";
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return returnPage;
	}

	@RequestMapping(value = "/logout.do", method = RequestMethod.GET)
	public String logoutT(HttpServletRequest request, ModelMap model, SessionStatus sessionStatus) throws Exception {
		clearSession(request,model);
		sessionStatus.setComplete();
		return "forward:/goLogin.page";
	}

	@RequestMapping(value = "/goLogin.page")
	public String gologinPage(ModelMap model) {
		return "login";
	}

	@RequestMapping(value = "/goMain.do")
	public String goMain(ModelMap model) {
		return "main";
	}
	
	@RequestMapping(value = "/dev_login.page")
	public String goDevMain(ModelMap model) {
		return "dev_login";
	}
		
	@RequestMapping(value = "/goError.do")
	public String goError(ModelMap model) {
		return "error";
	}
	
	private void clearSession(HttpServletRequest request, ModelMap model){
		request.getSession().removeAttribute("userMasterVO");
		request.getSession().setAttribute("userMasterVO", null);
		model.addAttribute("userMasterVO", null);
		model.remove("userMasterVO");
		
		request.getSession().removeAttribute("currentDataVO");
		request.getSession().setAttribute("currentDataVO", null);
		model.addAttribute("currentDataVO", null);
		model.remove("currentDataVO");
	}
}