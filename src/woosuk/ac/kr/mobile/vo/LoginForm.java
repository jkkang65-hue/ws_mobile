package woosuk.ac.kr.mobile.vo;

import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;

import lombok.Data;

@Data
public class LoginForm {
	@Size(min=6, max=10, message="학번 또는 사번을 정확히 입력해 주십시오.")
	private String id;
	@NotNull
	private String password;
}
