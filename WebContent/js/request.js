function postSubmit(targetUrl, targetData, targetModal){
	$(targetModal).find(".modal-content").empty();
	$.ajax({
		type	:	"post",
		url		:	targetUrl,
		data	:	targetData,
		success	:	function(data, status) {
			$(targetModal).find(".modal-content").html(data);
			$('#myModal').modal('show');
		},
		error	:	function(data, status) {
			$(targetModal).find(".modal-content")
							.html('<div class="modal-header">'+
									'<button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>'+
									'<h4 class="modal-title text_bold text_gray" id="myModalLabel">ERROR</h4>'+
									'</div>'+
									'<div class="modal-body">'+
									'<div class="content_wrap">'+
									'    	<div class="img_layout margin5"><div class="self_photo"></div></div>'+
									'    	<div class="margin_top100">'+
									'			<h3>죄송합니다.</h3>'+
									'			<h4>페이지를 찾을 수 없습니다.</h4>'+
									'    </div>'+
									'</div></div>');
			$('#myModal').modal('show');
		}
	});
}

$(document).ready(function(e) {
	
	  // add a hash to the URL when the user clicks on a tab
	  $('a[data-toggle="modal"]').on('click', function(e) {
		history.pushState(null, null, $(this).attr('#'));
	  });
	  
	  
	  
	  // navigate to a tab when the history changes
	  window.addEventListener("popstate", function(e) {
		var activeTab = $('[href=' + location.hash + ']');
		if (activeTab.length) {
			//
		} else {
			//alert($('#myModal2').find('.modal-content').html());
			console.log($('#myModal2').find('.modal-content'));
			if($('#myModal2').hasClass('in') == true){
				$('#myModal2').modal('hide');
				history.pushState(null, null, $(this).attr('##'));

			}else{
				$('#myModal').modal('hide');
			}
		}		
	  });
	  


	
	
	$('#myModal').on('hidden', function() {
		$(this).removeData();
	});
	
	$("a[data-class='mainBtn']").each(function() {
		$(this).click(function() {
			$('body').modalmanager('loading');
			var id = $(this).attr("data-id");
			var url = undefined;
			var data = undefined;
			var modal = "#myModal"; //default "#myModal"
			switch (id) {
				case "idCard"			:	url = "goidCard.do";				break;
				case "myInfo"			:	url = "goMyInfo.do";				break;
				case "timeTable"		:	url = "goRawTimeTable.do";			break;
				case "lectPlan"			:	url = "lectPlan.do";				break;//"goLectPlan.do";
				case "grade"			:	url = "goGrade.do";					break;//"goGrade.do";
				case "regFee"			:	url = "goRegFee.do";				break;//"goRegFee.do";
				case "loan"				:	url = "goLoan.do";					break;//"goLoan.do";
				case "myLect"			:	url = "goMyLect.do";				break;
				case "domApplyResult"	:	url = "goDomApply.do";				break;
				case "domGngOut"		:	url = "godomGngOut.do";				break;//"goDomGngOut.do";
				case "bookRent"			:	url = "goBookRent.do";				break;//"goBookRent.do";
				case "pay"				:	url = "goPay.do";	data = {	};	break;
				case "logout"			:	location.href = "logout.do";		return;
				default					:	alert("잘못된 명령입니다.");				break;
			}
		postSubmit(url, data, modal);
		});
		
		
		
	});
});