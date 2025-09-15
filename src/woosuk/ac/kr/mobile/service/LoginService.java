package woosuk.ac.kr.mobile.service;

import woosuk.ac.kr.mobile.vo.LoginForm;
import woosuk.ac.kr.mobile.vo.LoginVO;
import woosuk.ac.kr.mobile.vo.UserMasterVO;

public interface LoginService {
	public LoginVO selectLoginVO(LoginForm loginForm) throws Exception;

	public UserMasterVO selectUserMasterVO(LoginForm loginForm) throws Exception;
	
	
	public String selectUserPwd(LoginForm loginForm) throws Exception;
}
