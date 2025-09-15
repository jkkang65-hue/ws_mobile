package woosuk.ac.kr.mobile.filter;

import java.io.IOException;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import lombok.extern.slf4j.Slf4j;
import woosuk.ac.kr.mobile.vo.UserMasterVO;

@Slf4j
public class requestFilter implements Filter {

	/**
	 * Default constructor.
	 */
	public requestFilter() {
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see Filter#destroy()
	 */
	public void destroy() {
		// TODO Auto-generated method stub
	}

	/**
	 * @see Filter#doFilter(ServletRequest, ServletResponse, FilterChain)
	 */
	public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
		HttpServletRequest httpRequest = (HttpServletRequest) request;
		HttpSession httpSession = httpRequest.getSession();
		try {
			UserMasterVO userMasterVO = (UserMasterVO) httpSession.getAttribute("userMasterVO");
			log.debug("[requestUrl:	{}]	[requestUri:	{}]	[Client IP:	{}]	[Server IP:	{}]",httpRequest.getRequestURI(),httpRequest.getRequestURL(), httpRequest.getRemoteAddr(),httpRequest.getServerName());
			if (!httpRequest.getRequestURL().toString().contains("login.do")) {
				if (userMasterVO == null || userMasterVO.getLoginId() == null || "".equals(userMasterVO.getLoginId())) {
					((HttpServletResponse) response).sendRedirect(httpRequest.getContextPath() + "/goLogin.page");
				} else {
					chain.doFilter(request, response);
				}
			} else {
				chain.doFilter(request, response);
			}
		} catch (Exception e) {
			((HttpServletResponse) response).sendRedirect(httpRequest.getContextPath() + "/code404.jsp");
		}
	}

	/**
	 * @see Filter#init(FilterConfig)
	 */
	public void init(FilterConfig fConfig) throws ServletException {
		// TODO Auto-generated method stub
	}

}
