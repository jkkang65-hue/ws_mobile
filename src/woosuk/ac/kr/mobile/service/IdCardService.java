package woosuk.ac.kr.mobile.service;

import woosuk.ac.kr.mobile.vo.IdCardForm;
import woosuk.ac.kr.mobile.vo.IdCardVO;

public interface IdCardService {
	public IdCardVO selectIdCardDetailVO(IdCardForm idCardForm) throws Exception;
	public IdCardVO selectIdCardEmpDetailVO(IdCardForm idCardForm) throws Exception;
}
