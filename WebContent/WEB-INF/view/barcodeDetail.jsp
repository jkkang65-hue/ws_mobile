<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<head>
<style>
.modal-header2 {
  padding: 15px 15px 5px 15px;
  /* border-bottom: 1px solid #e5e5e5; */
  min-height: 16.428571429px;
}
.modal-footer2 {
  padding: 15px 15px 5px 15px;
  /* border-bottom: 1px solid #e5e5e5; */
  min-height: 16.428571429px;
}
</style>
<script type="text/javascript">
	$(document).ready(function(e) 
	{
		var barcodetype = "";
		if($('#studType').val() == "type01")
		{
			barcodetype = "0";
		}
		else if($('#studType').val() == "type02")
		{
			barcodetype = "0";
		}
		else if($('#studType').val() == "type03")
		{
			barcodetype = "03";
		}
		
		var settings = {output : "css", barWidth: '2px', barHeight: "120px", fontSize : 40 };
		
		$("#bcTarget2").barcode(barcodetype + "${studNo}", "code39", settings);//자리수 맞추려고 0 넣었음 

		//$(".bar_wrap_detail").click();
	});
</script>
</head>
<div class="modal-header2" data-dismiss="modal" aria-hidden="true" >
	<button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
</div>
<div class="modal-body">
	<div class="content_wrap">
		<div class="bar_wrap_detail">
			<div class="bar_code2" id="bcTarget2"></div>
			<p/><p/>
		</div>
	</div>
</div>
<div class="modal-footer2">
	
</div>