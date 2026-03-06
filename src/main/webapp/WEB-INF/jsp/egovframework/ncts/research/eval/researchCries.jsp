<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script>
$(function(){
	var baseInfo = {
			insertKey : "${common.baseType[0].key() }",
			updateKey : "${common.baseType[1].key() }",
			deleteKey : "${common.baseType[2].key() }",
	}
	
	$.fn.evalProc = function(){
		$(this).on("change", function(){
			var $this = $(this);
			var allTotal = 0;
			
			$(".cries input[type='radio']:checked").not(".evalCn").each(function(){
				var $element = $(this);
				var inputVal = $element.val();
				if(!isNaN(inputVal)) allTotal += parseInt($element.val());
			})
			
			$("#criesAllTotal").val(allTotal);
			$("#total").html(allTotal);
		})
	}	
	
	$.selectDetail = function(){
		$.ajax({
			type			: "POST",
			url				: "/ncts/research/selectResearchEvalData.do",
			data			: $("#sForm").serialize(),
			dataType		: 'json',
			success			: function(data) {
				if(data.success == "success"){
					var evalResult = data.evalResult;
					
					for(var key in evalResult){
						if($.isNullStr(evalResult[key])) continue; 
					
						if(!key.indexOf("SCORE")){
							var index = key.replace(/\D/g,'')-1+1;
							var tmpTarget = "score"+index;
							
							$("input[name='"+tmpTarget+"'][value='"+evalResult[key]+"']").attr("checked","checked");
							var selectText = $("input[name='"+tmpTarget+"']:checked").data("seq");
							$("input[name='"+tmpTarget+"']").closest("tr").find("input[type='text']").val(selectText); 
						}else{
							var tmpTarget = snakeToCamel(key);
							if($("input[name='"+tmpTarget+"']").prop("type") == "radio") $("input[name='"+tmpTarget+"'][value='"+evalResult[key]+"']").attr("checked","checked");
							else $("input[name='"+tmpTarget+"']").val(evalResult[key]);
							if(tmpTarget == "allTotal") $("#allTotal").html(evalResult["ALL_TOTAL"]);
						}
					}					
				}
			}
		});
	}		
	
	$.initView = function(){
		$(".cries input[type='radio']").evalProc();
		$.researchEvalPageSettings("${param.pageType}");
		$.selectDetail();
	}
	
	$.initView();
})
</script>

<!-- MAIN CONTENT -->
<div id="content" class="popPage evalPage cries">
	<!-- widget grid start -->
	<section id="widget-grid" class="">
	    <div class="search" style="display:none;">
			<form name="sForm" id="sForm" method="post">
	        	<input type="hidden" name="respondSeq" id="respondSeq" value="${param.respondSeq }">
	        	<input type="hidden" name="researchRegistSeq" id="researchRegistSeq" value="${param.researchRegistSeq }">
	        	<input type="hidden" name="researchRegistSet" id="researchRegistSet" value="${param.researchRegistSet }">
	        	<input type="hidden" name="evalGubun" id="evalGubun" value="${param.evalGubun }">
	        	<input type="hidden" name="pageType" id="pageType" value="${param.pageType }">
		        <input type="hidden" name="cstiSeq" id="cstiSeq" value="${param.cstiSeq }">
		        <input type="hidden" name="importSn" id="importSn" value="${param.importSn }">
		        <input type="hidden" name="registerSeq" id="registerSeq" value="${param.registerSeq }">	        	
		        <input type="hidden" name="progrmSeq" id="progrmSeq" value="${param.progrmSeq }">
		        <input type="hidden" name="progrmGubun" id="progrmGubun" value="${param.progrmGubun }">
		        <input type="hidden" name="centerCd" id="centerCd" value="${param.centerCd }">
	            
	            <jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
	        </form>
	    </div>	
	    	
		<div class="content" style="border-top:1.5px solid #243655;">
	    	<!-- row 메뉴조회 시작 -->
	        <div class="row">
	        	<article class="col-md-12 col-lg-12">
					<form name="iForm" id="iForm" method="post" class="smart-form">
		                <input type="hidden" id="criesAllTotal" name="allTotal">
		                <input type="hidden" name="researchRegistSeq">
		                <input type="hidden" name="researchRegistSet">
		                <input type="hidden" name="respondSeq">
		                <input type="hidden" name="evalGubun">
		                <input type="hidden" name="pageType">
		                <input type="hidden" name="cstiSeq">
		                <input type="hidden" name="importSn">
		                <input type="hidden" name="registerSeq">		                
		                <input type="hidden" name="progrmSeq">		                
		                <jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
		                
	                    <table class="table table-bordered tb_type03 ev_table">
                            <colgroup>
                                <col width="3%">
                                <col width="*">
                                <col width="8%">
                                <col width="8%">
                                <col width="8%">
                                <col width="8%">
                            </colgroup>
                            <tbody>
			                    <tr>
									<th colspan="2">
										아래 문항은 스트레스를 주는 사건을 경험한 후 사람들이 겪는 어려움에 관한 것입니다. 
										<span class="under">최근의 충격적인 사건</span>과 관련하여 <span class="under">지난 7일 동안</span> 얼마나 많이 경험하였는지 각각의 문항에 표시해주세요.
									</th>
									<th>전혀 <span>그렇지</span> 않다(0)</th>
									<th>거의 <span>그렇지</span> 않다(1)</th>
									<th>가끔 <span>그렇다</span>(3)</th>
									<th>자주 <span>그렇다</span>(5)</th>
			                    </tr>
	                            <tr>
	                                <td>1</td>
	                                <td>그 사건을 생각하지 않으려고 해도 생각날 때가 있습니까?</td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score1" value="0" ${result.SCORE1 eq '0' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score1" value="1" ${result.SCORE1 eq '1' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score1" value="3" ${result.SCORE1 eq '3' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score1" value="5" ${result.SCORE1 eq '5' ? 'checked' : ''}><i></i></label></div></td>
	                            </tr>
	                            <tr>
	                                <td>2</td>
	                                <td>그 사건을 기억에서 지워버리려고 노력합니까?</td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score2" value="0" ${result.SCORE2 eq '0' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score2" value="1" ${result.SCORE2 eq '1' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score2" value="3" ${result.SCORE2 eq '3' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score2" value="5" ${result.SCORE2 eq '5' ? 'checked' : ''}><i></i></label></div></td>
	                            </tr>
	                            <tr>
	                                <td>3</td>
	                                <td>주의를 기울이거나 집중하는데 어려움이 있습니까?</td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score3" value="0" ${result.SCORE3 eq '0' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score3" value="1" ${result.SCORE3 eq '1' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score3" value="3" ${result.SCORE3 eq '3' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score3" value="5" ${result.SCORE3 eq '5' ? 'checked' : ''}><i></i></label></div></td>
	                            </tr>                                                                                                                                          
	                            <tr>                                                                                                                                           
	                                <td>4</td>                                                                                                                                 
	                                <td>그 사건에 대한 감정이 세게 밀려오는 것을 느낍니까?</td>                                                                                                                       
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score4" value="0" ${result.SCORE4 eq '0' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score4" value="1" ${result.SCORE4 eq '1' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score4" value="3" ${result.SCORE4 eq '3' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score4" value="5" ${result.SCORE4 eq '5' ? 'checked' : ''}><i></i></label></div></td>
	                            </tr>
	                            <tr>
	                                <td>5</td>
	                                <td>그 사건이 일어나기 전보다 더 쉽게 놀라거나 예민해졌습니까?</td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score5" value="0" ${result.SCORE5 eq '0' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score5" value="1" ${result.SCORE5 eq '1' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score5" value="3" ${result.SCORE5 eq '3' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score5" value="5" ${result.SCORE5 eq '5' ? 'checked' : ''}><i></i></label></div></td>
	                            </tr>                                                                                                                                          
	                            <tr>                                                                                                                                           
	                                <td>6</td>                                                                                                                                 
	                                <td>그 사건을 생각나게 하는 것들을 피하며 지내고 있습니까?</td>                                                                                                            
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score6" value="0" ${result.SCORE6 eq '0' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score6" value="1" ${result.SCORE6 eq '1' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score6" value="3" ${result.SCORE6 eq '3' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score6" value="5" ${result.SCORE6 eq '5' ? 'checked' : ''}><i></i></label></div></td>
	                            </tr>
	                            <tr>
	                                <td>7</td>
	                                <td>그 사건에 대해 이야기 하지 않으려고 노력합니까?</td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score7" value="0" ${result.SCORE7 eq '0' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score7" value="1" ${result.SCORE7 eq '1' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score7" value="3" ${result.SCORE7 eq '3' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score7" value="5" ${result.SCORE7 eq '5' ? 'checked' : ''}><i></i></label></div></td>
	                            </tr>
	                            <tr>
	                                <td>8</td>
	                                <td>그 사건의 장면이 마음속에 갑자기 떠오릅니까?</td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score8" value="0" ${result.SCORE8 eq '0' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score8" value="1" ${result.SCORE8 eq '1' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score8" value="3" ${result.SCORE8 eq '3' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score8" value="5" ${result.SCORE8 eq '5' ? 'checked' : ''}><i></i></label></div></td>
	                            </tr>
	                            <tr>
	                                <td>9</td>
	                                <td>다른 일들이 그 사건을 생각나게 합니까?</td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score9" value="0" ${result.SCORE9 eq '0' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score9" value="1" ${result.SCORE9 eq '1' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score9" value="3" ${result.SCORE9 eq '3' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score9" value="5" ${result.SCORE9 eq '5' ? 'checked' : ''}><i></i></label></div></td>
	                            </tr>
	                            <tr>
	                                <td>10</td>
	                                <td>그 사건에 대해 생각하지 않으려고 노력합니까?</td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score10" value="0" ${result.SCORE10 eq '0' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score10" value="1" ${result.SCORE10 eq '1' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score10" value="3" ${result.SCORE10 eq '3' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score10" value="5" ${result.SCORE10 eq '5' ? 'checked' : ''}><i></i></label></div></td>
	                            </tr>
	                            <tr>
	                                <td>11</td>
                        			<td>쉽게 짜증이 납니까?</td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score11" value="0" ${result.SCORE11 eq '0' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score11" value="1" ${result.SCORE11 eq '1' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score11" value="3" ${result.SCORE11 eq '3' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score11" value="5" ${result.SCORE11 eq '5' ? 'checked' : ''}><i></i></label></div></td>
	                            </tr>
	                            <tr>
	                                <td>12</td>
	                                <td>뚜렷한 이유가 없는데도 주위를 경계하고 조심합니까?</td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score12" value="0" ${result.SCORE12 eq '0' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score12" value="1" ${result.SCORE12 eq '1' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score12" value="3" ${result.SCORE12 eq '3' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score12" value="5" ${result.SCORE12 eq '5' ? 'checked' : ''}><i></i></label></div></td>
	                            </tr>
	                            <tr>
	                                <td>13</td>
	                                <td>잠을 자는데 어려움이 있습니까?</td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score13" value="0" ${result.SCORE13 eq '0' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score13" value="1" ${result.SCORE13 eq '1' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score13" value="3" ${result.SCORE13 eq '3' ? 'checked' : ''}><i></i></label></div></td>
	                                <td><div class="ev_radio"><label class="radio"><input type="radio" name="score13" value="5" ${result.SCORE13 eq '5' ? 'checked' : ''}><i></i></label></div></td>
	                            </tr>
                            </tbody>
                            <tfoot>
                                <tr>
                                    <td colspan="2">총점</td>
                                    <td colspan="4"><span id="allTotal">${result.ALL_TOTAL }</span></td>
                                </tr>
                            </tfoot>
                        </table>
					</form>
				</article>
			</div>
			<!-- row 메뉴조회 끝 -->
	    </div>
	</section>
	<!-- widget grid end -->
</div>
<!-- END MAIN CONTENT -->
