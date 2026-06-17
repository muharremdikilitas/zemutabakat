var oldreccount = 0;

function escape(str) {
    return str
      .replace(/[\"]/g, ' ')
      .replace(/[\\]/g, ' ')
      .replace(/[\/]/g, ' ')
      .replace(/[\b]/g, ' ')
      .replace(/[\f]/g, ' ')
      .replace(/[\n]/g, ' ')
      .replace(/[\r]/g, ' ')
      .replace(/[\t]/g, ' '); 
}

	$( document ).ready(function() {
		
		$('.small-menu-open').hide();
		
		$('.small-header-menu').click(function(){
			$('.small-menu-open').slideToggle('fast');
			
		});
		
		$('.oldperiodrec, #oldperrec').click(function(){
			$('.small-menu-open').slideToggle('fast');
			$('#oldrecsModal').modal('show');
			angular.element($(".wrapper")).scope().oldPeriodRec();
			
		});
		

	
	$('#auForm').hide();
	

	$('#loadinggif').hide();
	$('.wrapper').show();
	
	$( document ).on( "mousemove", function( event ) {
		mouseXVAL = event.pageX+15;
		mouseYVAL = event.pageY-55;
		$('[data-toggle="reconciliationpopover"]').css("left",mouseXVAL);
		$('[data-toggle="reconciliationpopover"]').css("top",mouseYVAL);
	});
	
	 $('[data-toggle="popover"]').popover({html: true});   
	 $('[data-toggle="babsmailwarning"]').popover({html: true});   
	 $('[data-toggle="babsmailwarning2"]').popover({html: true});  
	 $('[data-toggle="babsmailwarning3"]').popover({html: true});  
	 $('[data-toggle="babsmailwarning4"]').popover({html: true});  
	 $('[data-toggle="babsmailsuccess"]').popover({html: true});  
	 
	function setNewSize(element1,size1,element2,size2,size3){
		
		$(element1).css('max-height',$( window ).height()-size1+"px");
		$(element1).css('height',$( window ).height()-size2+"px");	
		$(element2).css('height',$(element1).height()-size3+"px");
		
	}
	if($(window).height()>550){	
		
		setNewSize('.big-table-container',300,'.babs-response-table tbody',300,65);
		setNewSize('.full-table-container',350,'.babs-response-detail-table tbody',350,65);
		setNewSize('.full-report-table-container',350,'.babs-report-table tbody',350,65);



	}
	
	$('#muskod-response-container').hide();
	$('#satkod-response-container').hide();
	$('#sirkod-response-container').hide();
	$('#babs-multiple-select').css("display","none");
	
	if($(window).width()>1150){
		
		$('#babsloadinggif').css('left',($( window ).width()/2)-($('#babsloadinggif').width()*2)+"px");
		$('#babsloadinggif').css('top',($( window ).height()/2)-($('#babsloadinggif').height())+"px");
	}
	else{
		
		$('#babsloadinggif').css('left',($( window ).width()/2)-($('#babsloadinggif').width()/2)+"px");
		$('#babsloadinggif').css('top',($( window ).height()/2)-($('#babsloadinggif').height())+"px");
	}

	var searchparam="";
	var backparam="home";
	var multipletype ="";
	
	if($( window ).width()>768){
			$('.menu').css('display','block');
			$('.menu-small').css('display','none');
			$('.content').css('margin-left','220px');
		}
		else{
			$('.menu').css('display','none');
			$('.menu-small').css('display','block');
			$('.content').css('margin-left','60px');
		}
	if($( window ).height()>500){
		$('.menu-small').css('position','fixed');
	}
	else{
		$('.menu-small').css('position','relative');
	}
	
	$('.content-body-text h2').each(function () {
    $(this).prop('Counter',0).animate({
        Counter: $(this).text()
    }, {
        duration: 1000,
        easing: 'swing',
        step: function (now) {
            $(this).text(Math.ceil(now));
        }
    });
	});
	
	$('.menu-content-top').click(function(){
		if($( window ).width()>768){
			closemenu();
		}
		
	});
	
	$('.menu-small-content-top').click(function(){
		if($( window ).width()>768){
			openmenu();
		}
	});
	
	$('#babs-run').click(function(){
		
		$('#babs .modal-body').css('overflow','hidden');
		muskod = $('#muskod').val();
		satkod = $('#satkod').val();
		muskodlast = $('#muskodlast').val();
		satkodlast = $('#satkodlast').val();
		sirkod = $('#sirkod').val();
		maliay = getMonthNumber($('#maliay').text());
		maliyil = $('#maliyil').text();
		
		if($('#autype').is(":checked")){ alldoc = 'X';}
		else{ alldoc = ''; }
		
			
		$('#gjahrtext').text(" "+maliyil+" - "+maliay);
			
		if(sirkod=="" || maliay=="" || maliyil==""){
			
			$('#babs-warning').hide("fast");
			$('#babs-warning').show("fast");
			$('#babs-hata1').show("fast");
			$('#babs-hata2').hide("fast");
		
		}
		else if(parseInt(muskod,10) > parseInt(muskodlast,10)){
			$('#babs-warning').hide("fast");
			$('#babs-warning').show("fast");
			$('#babs-hata1').hide("fast");
			$('#babs-hata2').show("fast");
						
		}
		else if(parseInt(satkod,10) > parseInt(satkodlast,10)){
			$('#babs-warning').hide("fast");
			$('#babs-warning').show("fast");
			$('#babs-hata1').hide("fast");
			$('#babs-hata2').show("fast");
						
		}
		else{
			
			$('.babs-response-table tbody').css('background-color','#fff');
			$('.babs-report-table tbody').css('background-color','#fff');
			$('#babsloadinggif').css('display','block');
			
			$('#babs-warning').hide("fast");
			$('#babs-hata1').hide("fast");
			$('#babs-hata2').hide("fast");
			$('#babs-back-btn').css("display","block");	
			$('#babs-form').css("display","none");
			$('#babs-detail-review').css("display","none");
			$('#babs-modal').addClass("modal-large");	
			$('#sirkettext').css("display","block");
			
			if(!isbabsreport){
				
				modalanimate('#babs-response');
				angular.element($("#babs")).scope().babsGetRequest();
			}
			else{
				modalanimate('#babs-report');
				angular.element($("#babs")).scope().babsGetRequest();
			}
	
		}
	});
	
	$('.babs-btn').click(function(){	
	
		$('#babs .modal-body').css('overflow','hidden');
		$('#gjahrtext').text("");
	
		if($(this).hasClass('ba')){
			baorbs='ba';
			isbabsreport=false;
			$('#babstext').text('BA MUTABAKATI');
			angular.element($("#babs")).scope().statuSearchRequest();
		}
		else if($(this).hasClass('bs')){
			baorbs='bs';
			isbabsreport=false;
			$('#babstext').text('BS MUTABAKATI');
			angular.element($("#babs")).scope().statuSearchRequest();
		}
		else if($(this).hasClass('ba-rp')){
			baorbs='ba';
			isbabsreport=true;
			$('#babstext').text('BA MUTABAKAT DURUM RAPORU');
			angular.element($("#babs")).scope().statuSearchReportRequest();
		}
		else if($(this).hasClass('bs-rp')){
			baorbs='bs';
			isbabsreport=true;
			$('#babstext').text('BS MUTABAKAT DURUM RAPORU');
			angular.element($("#babs")).scope().statuSearchReportRequest();
		}
	
		$('#babs-form').show("fast");
		$('#babs-response').css('display','none');
		$('#babs-report').css('display','none');
		$('#babs-modal').removeClass("modal-large");
		$('#babs-back-btn').css("display","none");
		$('#babs-form').trigger("reset");
		$('#babs-search').css("display","none");
		$('#babs-multiple-select').css("display","none");
		$('#babs-detail-review').css("display","none");
		$('#sirkettext').css("display","none");
		$('#babsloadinggif').css('display','none');	
	});
	
	
	$('#babs-back-btn').click(function(){	
	 muskodMultipleBuffer = [];
	 satkodMultipleBuffer = [];
	 $('#babsloadinggif').css("display","none");
	 $('#searchloadinggif').css("display","none");
	 $('.babs-response-table tbody').css('background-color','#eee');
	 
		$('#excelContainer #babs-response-excel tbody').html('');
		$('#excelContainer #babs-report-excel tbody').html('');
		$('#excelContainer #babs-response-detail-excel tbody').html('');
	
	if(backparam=="home")
	{
		modalanimate('#babs-form');
		$('#babs-response').css('display','none');
		$('#babs-report').css('display','none');
		$('#babs-modal').removeClass("modal-large");
		$('#babs-back-btn').css("display","none");
		$('#babs-search').css("display","none");
		$('#babs-multiple-select').css("display","none");
		$('#sirkettext').css("display","none");
		$('#gjahrtext').text("");
		
		openfield = [];
		openfieldcount = 0;
		angular.element($("#babs")).scope().openFields();
		
		angular.element($("#babs")).scope().RefreshAllJson();
		angular.element($("#babs")).scope().CancelAjaxRequest();
		
	}
	else if(backparam=="multiple"){
		modalanimate('#babs-multiple-select');
		$('#babs-response').css('display','none');
		$('#babs-report').css('display','none');
		$('#babs-modal').removeClass("modal-large");
		$('#babs-back-btn').css("display","block");
		backparam="home";
		$('#babs-search').css("display","none");
		
	}
	else if(backparam=="response"){
		modalanimate('#babs-response');
		$('#babs-detail-review').css('display','none');
		backparam="home";
	}
	
	
	if(muskodMultiple.length>0){
			$('#babs-muskod-multiple-select span').addClass("multiple-selected");
		}
		else{
			$('#babs-muskod-multiple-select span').removeClass("multiple-selected");
		}
	if(satkodMultiple.length>0){
			$('#babs-satkod-multiple-select span').addClass("multiple-selected");
		}
		else{
			$('#babs-satkod-multiple-select span').removeClass("multiple-selected");
		}
	
	});
	
	$("#BabsSendMail").click(function(){
		
		var mStcd1 = "";
		var mStcd2 = "";
		var mName1 = "";
		var mLand1 = "";
		var mWaers = "";
		var mDcoun = "";
	
		var checkedCount = $(".babs-response-table tbody .babs-response-main input[type='checkbox']:checked").length;
		
		if(checkedCount>0){		
			checkedfields=0;
			fbcheckedFields=0;
			$('#searchloadinggif2').css('display','block');
			$('#MailFeedBacks').modal({show:true, keyboard:false, backdrop: 'static'});	
		}
		else{
			
			angular.element($("#babs")).scope().mailWarningShowingFunc('#babsmailwarning2');
			$('#searchloadinggif2').css('display','none');
			mailsendible = true;
		}
		
	if(mailsendible && !babswaitingrequest){
		
		mailsendible = false;
		$('.babs-response-table tbody .babs-response-main').each(function(){
	
			if($(this).find('input[type=checkbox]').prop("checked")==true){
				
				$(this).find('input[type=checkbox]').prop("checked",false);
				checkedfields+=1;
				
				if($(this).find('td:nth-child(2) span').hasClass('glyphicon-warning-sign')){
					angular.element($("#babs")).scope().BabsCantSendMail($(this).find('td:nth-child(3)').text());
				}
				else if($(this).find('td:nth-child(2) span').hasClass('glyphicon-ok-sign')){				
					angular.element($("#babs")).scope().BabsCantSendMail($(this).find('td:nth-child(3)').text());
				}
				else if($(this).find('td:nth-child(2) span').hasClass('glyphicon-flag') && $(this).find('td:nth-child(2) span').hasClass('green')){
					angular.element($("#babs")).scope().BabsCantSendMail($(this).find('td:nth-child(3)').text());
				}
				else{
								
					mStcd1=$(this).find('td:nth-child(6)').text();
					mStcd2=$(this).find('td:nth-child(3)').text();
					mName1=$(this).find('td:nth-child(5)').text();
					mLand1=$(this).find('td:nth-child(7)').text();
					//mNetwr=$(this).find('td:nth-child(8)').text();
					mWaers=$(this).find('td:nth-child(9)').text();
					mDcoun=$(this).find('td:nth-child(10)').text();
	
					
					var mNetwr = angular.element($("#babs")).scope().GetBstutsort(mStcd2);
					
					angular.element($("#babs")).scope().BabsSendMailAjax(mStcd1,mStcd2,mName1,mLand1,mNetwr,mWaers,mDcoun);
				}
	
			}
			
		});

				
	}
	});
	
	$('#babs-search table tbody').click(function(event){	
		
		if($(event.target).parent().hasClass('muskod-response-tr')){
			$(searchparam).val($(event.target).parent().find('td:first-child').text());
		}
		else if($(event.target).parent().hasClass('satkod-response-tr')){
			$(searchparam).val($(event.target).parent().find('td:first-child').text());
		}
		
		$('#babs-search').css('display','none');
		if(backparam=="home"){
			$('#babs-form').css('display','block');
			$('#babs-back-btn').css("display","none");
		}
		else if(backparam=="multiple"){
			$('#babs-multiple-select').css('display','block');
			$('#babs-back-btn').css("display","block");
			backparam="home";
		}
		
		$('#babs-search').css("display","none");
	
	});
	
	$('#babs-form-muskod-search-btn').click(function(){
		
		$('#muskod-response-container').hide();
		
		$('.nav-tabs a[href="#babs-search-response"]').tab('show');
		
		angular.element($("#babs")).scope().muskodSearchRequest();
		
	});
	
	$('#babs-form-satkod-search-btn').click(function(){
		
		$('#satkod-response-container').hide();
		
		$('.nav-tabs a[href="#babs-search-response"]').tab('show');
		
		angular.element($("#babs")).scope().satkodSearchRequest();
		
	});
	
	$('#babs-form-sirkod-search-btn').click(function(){
		
		$('#sirkod-response-container').hide();
		
		$('.nav-tabs a[href="#babs-search-response"]').tab('show');
		
		angular.element($("#babs")).scope().sirkodSearchRequest();
		
	});
	
	
	$('#muskod-search').click(function(){
		
		searchparam = '#muskod';
		backparam = 'home';
		gotosearchpage();
		
		$('#muskod-search-form').css("display","block");	
		$('.nav-tabs a[href="#babs-search-detail"]').show().tab('show');
		
		$('#satkod-response-container').css("display","none");	
		$('#satkod-search-form').css("display","none");	
		
		$('#sirkod-response-container').css("display","none");
		
	});
	
	$('#satkod-search').click(function(){
		searchparam = '#satkod';
		backparam = 'home';
		gotosearchpage();
		
		$('#satkod-search-form').css("display","block");	
		$('.nav-tabs a[href="#babs-search-detail"]').show().tab('show');
		
		$('#muskod-response-container').css("display","none");	
		$('#muskod-search-form').css("display","none");	
		
		$('#sirkod-response-container').css("display","none");	
	});
	
	$('#muskod-search-last').click(function(){
		
		searchparam = '#muskodlast';
		backparam = 'home';
		gotosearchpage();
		
		$('#muskod-search-form').css("display","block");	
		$('.nav-tabs a[href="#babs-search-detail"]').show().tab('show');
		
		$('#satkod-response-container').css("display","none");	
		$('#satkod-search-form').css("display","none");
		
		$('#sirkod-response-container').css("display","none");	
		
	});
	
	$('#satkod-search-last').click(function(){
		searchparam = '#satkodlast';
		backparam = 'home';
		gotosearchpage();

		$('#satkod-search-form').css("display","block");	
		$('.nav-tabs a[href="#babs-search-detail"]').show().tab('show');
		
		$('#muskod-response-container').css("display","none");	
		$('#muskod-search-form').css("display","none");
		
		$('#sirkod-response-container').css("display","none");	
		
	});
	
	$('#sirkod-search').click(function(){
		searchparam = '#sirkod';
		backparam = 'home';
		gotosearchpage();
		$('#sirkod-response-container').css("display","block");	

		$('.nav-tabs a[href="#babs-search-response"]').tab('show');
		$('.nav-tabs a[href="#babs-search-detail"]').hide();
		
		$('#muskod-response-container').css("display","none");	
		$('#muskod-search-form').css("display","none");	
		
		$('#satkod-response-container').css("display","none");	
		$('#satkod-search-form').css("display","none");	
		
		angular.element($("#babs")).scope().sirkodSearchRequest();

	});
		
	$('#babs-muskod-multiple-select').click(function(){
		multipletype="muskod";
		babsMultipleSelect();	
	});
	
	$('#babs-satkod-multiple-select').click(function(){
		multipletype="satkod";
		babsMultipleSelect();	
	});
	
	function babsMultipleSelect(){
		if(multipletype=="muskod")
		{
			muskodMultipleBuffer = [];
			for(var i in muskodMultiple)
			{
				muskodMultipleBuffer[i] = muskodMultiple[i];
			}
		}
		else if(multipletype=="satkod")
		{
			satkodMultipleBuffer = [];
			for(var i in satkodMultiple)
			{
				satkodMultipleBuffer[i] = satkodMultiple[i];
			}
		}
		
		removeMultipleAreas();
		$('#babs-form').css("display","none");
		$('#babs-back-btn').css("display","block");		
		modalanimate('#babs-multiple-select');
		if(multipletype=="muskod")
		{
			for(var i in muskodMultipleBuffer){
				$('#babs-multiple-selected-area').append('<span class="babs-multiple-selected-area-span noselect" id="selected-remove-span">'+muskodMultipleBuffer[i]+'<span class="glyphicon glyphicon-remove selected-remove-span" aria-hidden="true" ></span></span>');
			}
		}
		else if(multipletype=="satkod")
		{
			for(var i in satkodMultipleBuffer){
				$('#babs-multiple-selected-area').append('<span class="babs-multiple-selected-area-span noselect" id="selected-remove-span">'+satkodMultipleBuffer[i]+'<span class="glyphicon glyphicon-remove selected-remove-span" aria-hidden="true" ></span></span>');
			}
		}
	}
	
	function babsDetailReview(){
		modalanimate('#babs-detail-review');
		$('#babs-response').css("display","none");
		backparam="response";
	}
	
	
	$('#select-multiple-search').click(function(){
		searchparam = '#multiple-input';
		backparam = 'multiple';
		gotosearchpage();
		
		if(multipletype=="muskod")
		{	
			$('#muskod-search-form').css("display","block");	
			
			$('#babs-multiple-select').css("display","none")
			
			$('#satkod-response-container').hide();	
			$('#satkod-search-form').css("display","none");	
			$('#sirkod-response-container').css("display","none");	
	
			$('.nav-tabs a[href="#babs-search-detail"]').show().tab('show');

		}	
		else if(multipletype=="satkod")
		{
			$('#satkod-search-form').css("display","block");	
			
			$('#babs-multiple-select').css("display","none")
			
			$('#muskod-response-container').hide();	
			$('#muskod-search-form').css("display","none");	
			$('#sirkod-response-container').css("display","none");	
			$('.nav-tabs a[href="#babs-search-detail"]').show().tab('show');
			

		}
	});
	
	$('#select-multiple-ok').click(function(){
		MultipleAdd($('#multiple-input').val());
		$('#multiple-input').focus();
	});
	
	$('#multiple-input').keyup(function(e){
    if(e.keyCode == 13)
    {
       MultipleAdd($('#multiple-input').val());
    }
	});
	
	function MultipleAdd(inputval){
		
		if($.trim(inputval)!="")
		{
			var str = $.trim($('#multiple-input').val());
			var res = str.split(" ");
			for (var j in res)
			{
				if(multipletype=="muskod")
				{
					var i = muskodMultipleBuffer.indexOf(res[j]);
					if(i == -1) {
						$('#babs-multiple-selected-area').append('<span class="babs-multiple-selected-area-span noselect" id="selected-remove-span">'+res[j].substring(0,10)+'<span class="glyphicon glyphicon-remove selected-remove-span" aria-hidden="true" ></span></span>');
						muskodMultipleBuffer.push(res[j].substring(0,10));
						
					}
				}
				if(multipletype=="satkod")
				{
					var i = satkodMultipleBuffer.indexOf(res[j]);
					if(i == -1) {
						$('#babs-multiple-selected-area').append('<span class="babs-multiple-selected-area-span noselect" id="selected-remove-span">'+res[j].substring(0,10)+'<span class="glyphicon glyphicon-remove selected-remove-span" aria-hidden="true" ></span></span>');
						satkodMultipleBuffer.push(res[j].substring(0,10));
						
					}
				}
			}
		}
		$('#multiple-input').val("");
	}
	
	
	$('body').on('click', '#selected-remove-span', function() {
		
		if(multipletype=="muskod"){
			var j = muskodMultipleBuffer.indexOf($(this).text());
			
			if(j != -1){
				muskodMultipleBuffer.splice(j, 1);
			}
		}
		else if(multipletype=="satkod"){
			var j = satkodMultipleBuffer.indexOf($(this).text());
			
			if(j != -1){
				satkodMultipleBuffer.splice(j, 1);
			}
		}
		$($(this)).remove();
	});
	
	$('#babs-multiple-ok-btn').click(function(){
	
		if(multipletype=="muskod")
		{
			muskodMultiple = [];
			for(var i in muskodMultipleBuffer)
			{
				muskodMultiple[i] = muskodMultipleBuffer[i];
			}
			
			muskodMultipleBuffer = [];
					
			if(muskodMultiple.length>0){
				$('#babs-muskod-multiple-select span').addClass("multiple-selected");
			}
			else{
				$('#babs-muskod-multiple-select span').removeClass("multiple-selected");
			}		
		}
		else if(multipletype=="satkod")
		{
			satkodMultiple = [];
			for(var i in satkodMultipleBuffer)
			{
				satkodMultiple[i] = satkodMultipleBuffer[i];
			}
			
			satkodMultipleBuffer = [];
					
			if(satkodMultiple.length>0){
				$('#babs-satkod-multiple-select span').addClass("multiple-selected");
			}
			else{
				$('#babs-satkod-multiple-select span').removeClass("multiple-selected");
			}		
		}
		
		$('#babs-form').css('display','block');
		$('#babs-response').css('display','none');
		$('#babs-report').css('display','none');
		$('#babs-modal').removeClass("modal-large");
		$('#babs-back-btn').css("display","none");
		
		$('#babs-search').css("display","none");
		$('#babs-multiple-select').css("display","none");
		
	});
	
	$('#babs-multiple-selected-remove').click(function(){
		removeMultipleAreas();
		if(multipletype=="muskod"){
			muskodMultipleBuffer = [];
		}
		else if(multipletype=="satkod"){
			satkodMultipleBuffer = [];
		}			
	});	
	
	function removeMultipleAreas(){
		$('.babs-multiple-selected-area-span').remove();
	}
	
	
	function gotosearchpage(){
		$('#babs-back-btn').css("display","block");	
		$('.progress-div').css("display","none");
		$('#babs-form').css("display","none");
		modalanimate('#babs-search');
	}
	
	function modalanimate(element){
		
		$(element).css("display","block");
		$(element).css("margin-top","-100px");
		$(element).css("opacity","0");	
		$(element).animate({
				"margin-top": "0",
				"opacity" : "1",
			}, 250, function() {
				$(element).css("opacity","1");
				
			});
	}
	
	$('#drpdwnStatu').click(function(){
		$('#babs .modal-body').css('overflow','visible');
	})
	
	$('#drpdwnStatu1').click(function(){
		$('#babs .modal-body').css('overflow','hidden');
	})
	
	
	$('#babs-form-clear').click(function(){
		
		$('#babs-form').trigger("reset");
		removeMultipleAreas();
		
			muskodMultipleBuffer = [];
			muskodMultiple = [];
			satkodMultipleBuffer = [];
			satkodMultiple = [];

			$('#babs-muskod-multiple-select span').removeClass("multiple-selected");
			$('#babs-satkod-multiple-select span').removeClass("multiple-selected");
			$('#babs-warning').hide("fast");
			$('#babs-hata1').hide("fast");
			$('#babs-hata2').hide("fast");
	
	});

	$( window ).resize(function() {
			
			if($(window).height()>550){
				
				setNewSize('.big-table-container',300,'.babs-response-table tbody',300,65);
				setNewSize('.full-table-container',350,'.babs-response-detail-table tbody',350,65);
				setNewSize('.full-report-table-container',350,'.babs-report-table tbody',350,65);
				if(oldreccount > 5){
					setNewSize('.oldrecModalBody',200,'.oldrec-table tbody',200,65);
				}

				
			}
			if($(window).width()>1150)
			{
				$('#babsloadinggif').css('left',($( window ).width()/2)-($('#babsloadinggif').width()*2)+"px");
				$('#babsloadinggif').css('top',($( window ).height()/2)-($('#babsloadinggif').height())+"px");
			}
			else
			{
				$('#babsloadinggif').css('left',($( window ).width()/2)-($('#babsloadinggif').width()/2)+"px");
				$('#babsloadinggif').css('top',($( window ).height()/2)-($('#babsloadinggif').height())+"px");
			}
	
		if($( window ).width()>768){
			$('.menu').css('display','block');
			$('.menu').css('opacity','1');
			$('.menu').css('margin-left','0');
			$('.menu-small').css('display','none');
			$('.content').css('margin-left','220px');
		}
		else if($(window ).width()<=768){
			$('.menu').css('display','none');
			$('.menu-small').css('display','block');
			$('.menu-small').css('opacity','1');
			$('.menu-small').css('margin-left','0');
			$('.content').css('margin-left','60px');
		}
		
		if($( window ).height()>500){
			$('.menu-small').css('position','fixed');
		}
		else{
			$('.menu-small').css('position','relative');
		}});
		
		function closemenu()
		{	
			$('.menu').animate({
				"margin-left": "-260",
				"opacity" : "0",
			}, 150, function() {
				$('.menu').css('display','none');
				$('.menu-small').css('margin-left','-60');
				$('.menu-small').css('opacity','0');
				$('.menu-small').css('display','block');
				$('.menu-small').animate({
				"margin-left": "0",
				"opacity" : "1",
				}, 150, function() {
			
			});
			});
			
			$('.content').animate({
				"margin-left": "60",
			}, 150, function() {

			});
		}
		
		function openmenu()
		{
			$('.menu').css('display','block');
			$('.content').animate({
				"margin-left": "220",
			}, 150, function() {

			});
			$('.menu').animate({
				"margin-left": "0",
				"opacity" : "1",
			},150, function() {
					
			});
			
			$('.menu-small').css('display','none');
			
		}
		
		function babsResponseAjax(element,vkno){
			
				angular.element($("#babs")).scope().babsResponseRequest(element,vkno);
			
		}
		
		function babsResponseDetailAjax(element,accno,btype,vkno){
			
				angular.element($("#babs")).scope().babsResponseDetailRequest(element,accno,btype,vkno);
			
		}
		
		function babsDetailReviewAjax(accno,vkno){
				
				angular.element($("#babs")).scope().babsDetailReviewRequest(accno,vkno);

				babsDetailReview();
			
		}
		
		function tablefields(){
			
					$('#drpdwn1 li input[type=checkbox]').each(function(){
					var indexofel = $('#drpdwn1 li input[type=checkbox]').index($(this));
					indexofel+=2;
				
					if($(this).prop("checked")==false){
						
						$('.babs-response-table tbody .babs-response td:nth-child('+indexofel+')').css("display","none");		
					}
				});		
			
		}

		
		
		$('.babs-response-table tbody').click(function(event){
		
			if($(event.target).parent().parent().parent().hasClass('babs-response-table') && !$(event.target).parent().hasClass('babs-response') && !$(event.target).hasClass('babs-cbx') && !$(event.target).parent().hasClass('babs-response-detail')){
			
				if($(event.target).parent().nextUntil(".babs-response-main").html()!=undefined){
					
					$(event.target).parent().nextUntil(".babs-response-main").remove();	
							
				}
				else{
					
					
					babsResponseAjax($(event.target).parent(),$(event.target).parent().find('td:nth-child(3)').text());
					
					
					$('#drpdwn1 li input[type=checkbox]').each(function(){
						var indexofel = $('#drpdwn1 li input[type=checkbox]').index($(this));
						indexofel+=2;
		
						if($(this).prop("checked")==false){
						
							$('.babs-response-table tbody .babs-response td:nth-child('+indexofel+')').css("display","none");	
						}
					});
				
				}
			}else if($(event.target).parent().parent().parent().parent().hasClass('babs-response-table') && !$(event.target).parent().parent().hasClass('babs-response') && !$(event.target).parent().hasClass('babs-cbx') && !$(event.target).parent().parent().hasClass('babs-response-detail'))
			{
				
				if($(event.target).parent().parent().nextUntil(".babs-response-main").html()!=undefined){
					$(event.target).parent().parent().nextUntil(".babs-response-main").remove();
							
				}
				else{
					
					babsResponseAjax($(event.target).parent().parent(),$(event.target).parent().parent().find('td:nth-child(3)').text());
						
					$('#drpdwn1 li input[type=checkbox]').each(function(){
						var indexofel = $('#drpdwn1 li input[type=checkbox]').index($(this));
						indexofel+=2;
							
						if($(this).prop("checked")==false){
							
							$('.babs-response-table tbody .babs-response td:nth-child('+indexofel+')').css("display","none");

						}						
					});
				}
			}
			else if($(event.target).parent().parent().hasClass('babs-response') && !$(event.target).parent().parent().hasClass('babs-response-detail') && !$(event.target).parent().hasClass('babs-review-icon')){
							
				$(event.target).parent().parent().find('td:first span').removeClass("glyphicon-chevron-right").addClass("glyphicon-chevron-down");
				
						
				if($(event.target).parent().parent().nextUntil(".babs-response").html()!=undefined && $(event.target).parent().parent().nextUntil(".babs-response-main").html()!=undefined){
					
					$(event.target).parent().parent().find('td:first span').removeClass("glyphicon-chevron-down").addClass("glyphicon-chevron-right");
					$(event.target).parent().parent().nextUntil(".babs-response").remove();
				
				}
				else{
					babsResponseDetailAjax($(event.target).parent().parent(),$(event.target).parent().parent().find('td:nth-child(4)').text(),$(event.target).parent().parent().find('td:last-child').text(),$(event.target).parent().parent().find('td:nth-child(3)').text());
				
					$('#drpdwn1 li input[type=checkbox]').each(function(){
						var indexofel = $('#drpdwn1 li input[type=checkbox]').index($(this));
						indexofel+=2;
							
						if($(this).prop("checked")==false){
							
							$('.babs-response-table tbody .babs-response-detail td:nth-child('+indexofel+')').css("display","none");
				
						}
						
					});
				
				}
				
			}
			else if($(event.target).parent().hasClass('babs-response') && !$(event.target).parent().hasClass('babs-response-detail') && !$(event.target).hasClass('babs-review-icon')){
							
					$(event.target).parent().find('td:first span').removeClass("glyphicon-chevron-right").addClass("glyphicon-chevron-down");
				
							
				if($(event.target).parent().nextUntil(".babs-response").html()!=undefined && $(event.target).parent().nextUntil(".babs-response-main").html()!=undefined){
					
					$(event.target).parent().find('td:first span').removeClass("glyphicon-chevron-down").addClass("glyphicon-chevron-right");	
					$(event.target).parent().nextUntil(".babs-response").remove();
	
				}
				else{
					babsResponseDetailAjax($(event.target).parent(),$(event.target).parent().find('td:nth-child(4)').text(),$(event.target).parent().find('td:last-child').text(),$(event.target).parent().find('td:nth-child(3)').text());
				
					$('#drpdwn1 li input[type=checkbox]').each(function(){
						var indexofel = $('#drpdwn1 li input[type=checkbox]').index($(this));
						indexofel+=2;
							
						if($(this).prop("checked")==false){
						
							$('.babs-response-table tbody .babs-response-detail td:nth-child('+indexofel+')').css("display","none");		
						}
						
					});
				
				}
				
			}
			else if($(event.target).hasClass('babs-review-icon') || $(event.target).parent().hasClass('babs-review-icon')){
				
				
				if($(event.target).hasClass('babs-review-icon')){
					accnoName1 = $(event.target).parent().find('td:nth-child(4)').text()+' - '+$(event.target).parent().find('td:nth-child(5)').text();
					stcd1Stcd2 = $(event.target).parent().find('td:nth-child(6)').text()+' - '+$(event.target).parent().find('td:nth-child(3)').text();
					$('#accnoName1').text(accnoName1);
					$('#stcd1Stcd2').text(stcd1Stcd2);
					babsDetailReviewAjax($(event.target).parent().find('td:nth-child(4)').text(),$(event.target).parent().find('td:nth-child(3)').text());
				}
				else if($(event.target).parent().hasClass('babs-review-icon')){
					accnoName1 = $(event.target).parent().parent().find('td:nth-child(4)').text()+' - '+$(event.target).parent().parent().find('td:nth-child(5)').text();
					stcd1Stcd2 = $(event.target).parent().parent().find('td:nth-child(6)').text()+' - '+$(event.target).parent().parent().find('td:nth-child(3)').text();
					$('#accnoName1').text(accnoName1);
					$('#stcd1Stcd2').text(stcd1Stcd2);
					babsDetailReviewAjax($(event.target).parent().parent().find('td:nth-child(4)').text(),$(event.target).parent().parent().find('td:nth-child(3)').text());
				}
				
			}
			
				
		});
		
		
		$('#drpdwn1 li input[type=checkbox]').change(function(){
			$(this).each(function(){
						var indexofel = $('#drpdwn1 li input[type=checkbox]').index($(this));
						indexofel+=2;
							
						if($(this).prop("checked")==false){
					
							$('.babs-response-table tbody .babs-response td:nth-child('+indexofel+')').css("display","none");
							$('.babs-response-table tbody .babs-response-detail td:nth-child('+indexofel+')').css("display","none");
						}
						else{
							$('.babs-response-table tbody .babs-response td:nth-child('+indexofel+')').show();
							$('.babs-response-table tbody .babs-response-detail td:nth-child('+indexofel+')').show();
						}
						
					});
		});
		

		
		$('#drpdwn1 li input[type=checkbox]').click(function(){
			
			if($(this).parent().find('span:first').attr('id')=="CariNochbx")
			{
				ifCariNoChbx = true;
			}
			else if($(this).parent().find('span:first').attr('id')=="Detaychbx")
			{
				ifDetayChbx = true;
			}
		});
		
		$(".babs-response-table tbody").click(function(){
			
			if($('#babsloadinggif').css('display')=='none')
			{
				var chckedcount=0;
				$(".babs-ch").each(function(){
					if($(this).prop("checked")==false){
						chckedcount+=1;
					}
				});
			
				if(chckedcount==0){
					
					$("#babs-ch-selectall").prop('checked', true);
				}
				else{
					$("#babs-ch-selectall").prop('checked', false);
				}
			}
		});


		$("#babs-ch-selectall").change(function(){
			$(".babs-ch").prop('checked', $(this).prop("checked"));
		});
		
		
		$("#report-excel-export").click(function(){
			$('#excelContainer table tbody').html("");	
			angular.element($("#babs")).scope().createBabsReportExcel();		
		});
		
		$("#excel-export").click(function(){
			$('#excelContainer table tbody').html("");	
			angular.element($("#babs")).scope().createBabsExcel();		
		});
		
		$("#detail-excel-export").click(function(){
			$('#excelContainer table tbody').html("");	
			angular.element($("#babs")).scope().createBabsDetailExcel();
		});	
		
		$('#closeMailFeedBacks').click(function(){
			$('#MailFeedBacks').modal('hide');
			angular.element($("#babs")).scope().MailStatRefresh();
			
		});
		
		$('.babsclose').click(function(){
			angular.element($("#babs")).scope().RefreshAllJson();
			angular.element($("#babs")).scope().CancelAjaxRequest();
			
			$('#excelContainer #babs-response-excel tbody').html('');
			$('#excelContainer #babs-report-excel tbody').html('');
			$('#excelContainer #babs-response-detail-excel tbody').html('');
		});
	
	/***************
		RECONCILIATION SCREEN
	***************/

		var isMailSend = false;
		
		$('#denyAmount').priceFormat({
			prefix: ' ',
			centsSeparator: ',',
			thousandsSeparator: '.',
			suffix: ' TRY'
		});
	
	
		$('#reconciliation-ok-btn').click(function(){
			
			var formn = $('#reconciliation-formn').val();
			var guid  = $('#reconciliation-guid').val();
			var parnr = $('#reconciliation-parnr').val();
			var seqno = $('#reconciliation-seqno').val();
		
			$.ajax({
				url: "a005.htm?request=confirm",
				type: "post",
				data: {formn: formn, guid: guid, parnr:parnr, seqno:seqno, statu: '2' ,reasn: '', netwr: ''},
				success: function (response) {
					response = response.replace(/\s/g, '');
					
					if(response=='0'){
						$('#AcceptModal').modal('show');
						$('.reconciliation-response-close-btn').hide();
						
						$.ajax({
						url: "a005.htm?request=confirmMail",
						type: "post",
						data: {formn: formn, guid: guid, parnr:parnr, seqno:seqno },
						success: function (response) {
						response = response.replace(/\s/g, '');
						if(response=='0'){
							isMailSend = true;
							
							$('#reconciliationMailSending').removeClass('fa').removeClass('fa-spinner').removeClass('fa-pulse').addClass('glyphicon-ok');
							$('#reconciliationMailSending').css('color','#7FBF19');
							$('#reconciliationMailSendingText').text('İlgili kişilere başarıyla mail gönderilmiştir. Teşekkürler!');
							
							$('.reconciliation-response-close-btn').show();
						}	
						},
						error: function(jqXHR, textStatus, errorThrown) {
								
						}});
					}	
				},
				error: function(jqXHR, textStatus, errorThrown) {
						
				}			
			});
		});
		
		$('#reconciliation-no-btn').click(function(){
			
			var formn = $('#reconciliation-formn').val();
			var guid  = $('#reconciliation-guid').val();
			var parnr = $('#reconciliation-parnr').val();
			var seqno = $('#reconciliation-seqno').val();
			var reasn = $('#denyReason').val();
			var netwr = $('#denyAmount').val();
			var dcoun = $('#denyDcoun').val();
			var waers = netwr.split(" ");
			
			if(isNaN(dcoun)){
				dcoun = "";
			}
			
			netwr = waers[1];
			waers = waers[2];
			
			reasn = escape(reasn);
		
			$.ajax({
				url: "a005.htm?request=confirm",
				type: "post",
				data: {formn: formn, guid: guid, parnr:parnr, seqno:seqno, statu: '3', reasn: reasn, netwr: netwr, waers: waers, dcoun:dcoun },
				success: function (response) {
					response = response.replace(/\s/g, '');
					if(response=='0'){
						$('#DenyModal').modal('hide');
						$('#AcceptModal').modal('show');
						
						$('.reconciliation-response-close-btn').hide();
						
						
						$.ajax({
						url: "a005.htm?request=confirmMail",
						type: "post",
						data: {formn: formn, guid: guid, parnr:parnr, seqno:seqno },
						success: function (response) {
						response = response.replace(/\s/g, '');
						if(response=='0'){
							isMailSend = true;
							
							$('#reconciliationMailSending').removeClass('fa').removeClass('fa-spinner').removeClass('fa-pulse').addClass('glyphicon-ok');
							$('#reconciliationMailSending').css('color','#7FBF19');
							$('#reconciliationMailSendingText').text('İlgili kişilere başarıyla mail gönderilmiştir. Teşekkürler!');
							
							$('.reconciliation-response-close-btn').show();
						}	
						},
						error: function(jqXHR, textStatus, errorThrown) {
								
						}});

					}	
				},
				error: function(jqXHR, textStatus, errorThrown) {
						
				}			
			});
		});
		
		$('.reconciliation-response-close-btn').click(function(){
				
			
				$('#reconciliation-not-btn').hide('fast');
				$('#reconciliation-ok-btn').hide('fast');
				$('#reconciliation-status').show('fast');
				setInterval(function(){ 
					if(isMailSend){
						window.location.reload(true);
					}	
				}, 1000);
				
			
		});
		
		$('#reconciliation-status-btn').click(function(){
				$('#reconciliation-status').hide('fast');
				$('#reconciliation-not-btn').show('fast');
				$('#reconciliation-ok-btn').show('fast');	
				
		});

		$('#contact-mail-send').click(function(){
			
			var contactMail = $('#ContactMail').val();
			var contactMessage = $('#ContactMessage').val();
			var contactTel = $('#ContactTel').val();

			if(contactMail!='' && contactTel!='' && contactMessage!=''){
				$('#ContactError').hide('fast');
				
				$.ajax({
				url: "a005.htm?request=errorcontact",
				type: "post",
				data: {contactmail: contactMail, contacttel: contactTel, contactmessage:contactMessage},
				success: function (response) {
					response = response.replace(/\s/g, '');
					$('#reconciliationContact').modal('hide');
					if(response=='0'){
						$('#ContactSuccessModal').modal('show');
					}	
					else{
						$('#ContactUnsuccessModal').modal('show');
					}
				},
				error: function(jqXHR, textStatus, errorThrown) {
						$('#reconciliationContact').hide('show');
						$('#ContactUnsuccessModal').modal('show');
						
				}			
				});
			
			}
			else{
				$('#ContactError').show('fast');
			}
			
		});
		
		
		
			
});

