package woosuk.ac.kr.mobile.service.impl;

import lombok.extern.slf4j.Slf4j;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import woosuk.ac.kr.mobile.service.LoginService;
import woosuk.ac.kr.mobile.vo.LoginForm;
import woosuk.ac.kr.mobile.vo.LoginVO;
import woosuk.ac.kr.mobile.vo.UserMasterVO;

@Slf4j
@Service
public class LoginServiceImpl implements LoginService {

	@Autowired
	private LoginDao loginDao;

	@Override
	public LoginVO selectLoginVO(LoginForm loginForm) throws Exception {
		LoginVO userMasterVO = loginDao.selectLoginVO(loginForm);
		return userMasterVO;
	}

	@Override
	public UserMasterVO selectUserMasterVO(LoginForm loginForm) throws Exception {
		UserMasterVO userMasterVO = loginDao.selectUserMasterVO(loginForm);
		return userMasterVO;
	}

	@Override
	public String selectUserPwd(LoginForm loginForm) throws Exception {
		String pwd  = loginDao.selectUserPwd(loginForm);

		return pwd;
	}
}