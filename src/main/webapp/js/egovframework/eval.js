$.evalScoreDetail = function(obj){
	$.ajax({
		type			: "POST",
		url				: "/ncts/eval/result/selectEvalResultDetail.do",
		data			: { "evalCd": obj.evalCd,"evalSeq":  obj.evalSeq, "_csrf" : obj._csrf },
		dataType		: 'json',
		success			: function(data) {
			if(data.success == "success"){
				console.log(data.rs)
				
			}
		}
	});
}