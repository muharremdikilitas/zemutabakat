$(document).on('click', '#sectorList', function(e) {
    e.stopPropagation();
});
$(document).on('click', '#subscriberitemsList', function(e) {
    e.stopPropagation();
});
var color1 = color2 = color3 = "";
var grafik_turu = "";
var grafikitem_new_mutabik = {
    adet: 0,
    adetoran: 0,
    tutar: 0,
    tutaroran: 0,
    ay: ""
}
var grafikitem_new_ilgilisi = {
    adet: 0,
    adetoran: 0,
    tutar: 0,
    tutaroran: 0,
    ay: ""
}
var grafikitem_new_mutabik_degil = {
    adet: 0,
    adetoran: 0,
    tutar: 0,
    tutaroran: 0,
    ay: ""
}

var grafikitem_new_mutabik_bekliyor = {
    adet: 0,
    adetoran: 0,
    tutar: 0,
    tutaroran: 0,
    ay: ""
}
var yillik_grafikitem_new_mutabik = {
    adet: 0,
    adetoran: 0,
    tutar: 0,
    tutaroran: 0,
    ay: ""
}
var listeyillik_grafikitem_new_mutabik = [];
var listeyillik_grafikitem_new_mutabik_oran = [];
var yillik_grafikitem_new_mutabik_degil = {
    adet: 0,
    adetoran: 0,
    tutar: 0,
    tutaroran: 0,
    ay: ""
}
var listeyillik_grafikitem_new_mutabik_degil = [];
var listeyillik_grafikitem_new_mutabik_degil_oran = [];
var yillik_grafikitem_new_mutabik_bekliyor = {
    adet: 0,
    adetoran: 0,
    tutar: 0,
    tutaroran: 0,
    ay: ""
}
var listeyillik_grafikitem_new_mutabik_bekliyor = [];
var listeyillik_grafikitem_new_mutabik_bekliyor_oran = [];

var yillik_grafikitem_new_ilgilisi = {
    adet: 0,
    adetoran: 0,
    tutar: 0,
    tutaroran: 0,
    ay: ""
}
var listeyillik_grafikitem_new_ilgilisi = [];
var listeyillik_grafikitem_new_ilgilisi_oran = [];
var yillikoranListe = "";
var mutabakat_rapor_liste = [];
var extreMailList = [];
var extreMailListStart = [];
function MultipleAddMail(inputval) {
    if ($.trim(inputval) != "") {
        var str = $.trim(inputval);
        str = str.replace(/\t/g, ' ');
        var res = str.split(" ");
        for (var i = 0; i < res.length; i++) {
            var islem = mail_okey(res[i]);
            if (islem == 1) {
                var k = extreMailList.indexOf(res[i]);
                if (k == -1) {
                    $('#mail_extre_list').append('<span class="babs-multiple-selected-area-span noselect" id="selected-remove-span" style="width: 250px !important;">' + res[i] + '<span class="glyphicon glyphicon-remove selected-remove-span" aria-hidden="true" ></span></span>');

                    extreMailList.push(res[i]);
                }
            }
        }
    }
    $('#multiple-input').val("");
}
function paraFormat(para, format) {
    if (format == ',') {
        para = para.replace(/\./g, "#");
        para = para.replace(/\,/g, ".");
        para = para.replace(/\#/g, ",");
    } else if (format == '.') {
        para = para.replace(/\,/g, "#");
        para = para.replace(/\./g, ",");
        para = para.replace(/\#/g, ".");
    }
    return para;

}
function paraFormatIslem(para, format) {
    if (format == '.') {
        para = para.replace(/\,/g, "");
    } else if (format == ',') {
        para = para.replace(/\./g, "");
        para = para.replace(/\,/g, ".");
    }
    return para;
}
var gv_muafd = extrePaylasimIzni = faturaPaylasimIzni = denetimdas = "";
var tableToExcel = (function() {
    var uri = 'data:application/vnd.ms-excel;base64,';
    var template = '<html xmlns:o="urn:schemas-microsoft-com:office:office" xmlns:x="urn:schemas-microsoft-com:office:excel" xmlns="http://www.w3.org/TR/REC-html40"><head><!--[if gte mso 9]><xml><x:ExcelWorkbook><x:ExcelWorksheets><x:ExcelWorksheet><x:Name>Sayfa 1</x:Name><x:WorksheetOptions><x:DisplayGridlines/></x:WorksheetOptions></x:ExcelWorksheet></x:ExcelWorksheets></x:ExcelWorkbook></xml><![endif]--><meta http-equiv="content-type" content="text/plain; charset=UTF-8"/></head><body><table>{table}</table></body></html>',
        base64 = function(s) {
            return window.btoa(unescape(encodeURIComponent(s)))
        },
        format = function(s, c) {
            return s.replace(/{(\w+)}/g, function(m, p) {
                return c[p];
            })
        }
    return function(table, name) {
        if (name != "") {
            carinameforexcel = name;
        }
        if (!isNotEmpty(carinameforexcel)) {
            carinameforexcel = name;
        }
        if (!table.nodeType) {
            table = document.getElementById(table);
        }
        var ctx = {
            worksheet: carinameforexcel || 'Worksheet',
            table: table.innerHTML
        }
        var downloadName = carinameforexcel;
        var link = document.createElement("a");
        link.download = downloadName + ".xls";
        link.href = uri + base64(format(template, ctx));
        link.click();
    }
})()

function toCSV(elem) {
    var data = document.getElementById(elem);
    var csvData = [];
    var tmpArr = [];
    var tmpStr = '';
    for (var i = 0; i < data.rows[0].cells.length; i++) {
        tmpArr.push((data.rows[0].cells[i].innerText || data.rows[0].cells[i].textContent));
    }
    csvData.push(tmpArr.join('\t'));
    for (var i = 1; i < data.rows.length; i++) {
        tmpArr = [];
        for (var j = 0; j < data.rows[0].cells.length; j++) {
            if (isNotEmpty(data.rows[i].cells[j])) {
                tmpArr.push(data.rows[i].cells[j].innerHTML);
            }
        }
        csvData.push(tmpArr.join('\t'));
    }
    var output = csvData.join('\n');
    SaveContents(output);
}
function toTextCSV(elem) {
    var data = document.getElementById(elem);
    var csvData = [];
    var tmpArr = [];
    var tmpStr = '';
    for (var i = 0; i < data.rows[0].cells.length; i++) {
        tmpArr.push((data.rows[0].cells[i].innerText || data.rows[0].cells[i].textContent));
    }
    csvData.push(tmpArr.join('\t'));
    for (var i = 1; i < data.rows.length; i++) {
        tmpArr = [];
        for (var j = 0; j < data.rows[0].cells.length; j++) {
            tmpArr.push(data.rows[i].cells[j].innerHTML);
        }
        csvData.push(tmpArr.join('\t'));
    }
    var output = csvData.join('\n');
    SaveTextContents(output);
}
function SaveTextContents(element) {
    if (document.execCommand) {
        var oWin = window.open("about:blank", "_blank");
        oWin.document.write(element);
        oWin.document.close();
        var success = oWin.document.execCommand('SaveAs', false, "MutabakatRaporu.txt");
        oWin.close();
    }
}
function SaveContents(element) {
    if (!isNotEmpty(carinameforexcel)) {
        carinameforexcel = 'download';
    }
    if (document.execCommand) {
        var oWin = window.open("about:blank", "_blank");
        oWin.document.write(element);
        oWin.document.close();
        carinameforexcel = carinameforexcel + '.xls';
        var success = oWin.document.execCommand('SaveAs', false, carinameforexcel);
        oWin.close();
    }
    carinameforexcel = carinameforexcel.split('.xls');
    carinameforexcel = carinameforexcel[0];
}
function downloadFile(fileName, urlData) {
    var aLink = document.createElement('a');
    var evt = document.createEvent("HTMLEvents");
    evt.initEvent("click");
    aLink.download = fileName;
    aLink.href = urlData;
    aLink.dispatchEvent(evt);
}
function downloadInnerHtml(filename, text, mimeType) {
    var elHtml = text;
    var link = document.createElement('a');
    mimeType = mimeType || 'application/octet-stream';
    link.setAttribute('download', filename);
    link.setAttribute('href', 'data:' + mimeType + ';charset=utf-8,' + encodeURIComponent(elHtml));
    link.style.cssText = "position: aboslute !important; left: -9999px; visibility: hidden;"; //hide element
    link.innerHTML = "text";
    document.body.appendChild(link);
    link.click();
    setTimeout(function() {
        document.body.removeChild(link); //remove element
    }, 1);
}
function ColorLuminance(hex, lum) {
    hex = String(hex).replace(/[^0-9a-f]/gi, '');
    if (hex.length < 6) {
        hex = hex[0] + hex[0] + hex[1] + hex[1] + hex[2] + hex[2];
    }
    lum = lum || 0;
    // convert to decimal and change luminosity
    var rgb = "#",
        c, i;
    for (i = 0; i < 3; i++) {
        c = parseInt(hex.substr(i * 2, 2), 16);
        c = Math.round(Math.min(Math.max(0, c + (c * lum)), 255)).toString(16);
        rgb += ("00" + c).substr(c.length);
    }
    return rgb;
}
function convertCharCode(str) {
    return str.replace(/\İ/g, '&#304;').replace(/\ı/g, '&#305;').replace(/\Ö/g, '&#214;').replace(/\ö/g, '&#246;').replace(/\Ü/g, '&#220;').replace(/\ü/g, '&#252;').replace(/\Ç/g, '&#199;').replace(/\ç/g, '&#231;').replace(/\Ğ/g, '&#286;').replace(/\ğ/g, '&#287;').replace(/\Ş/g, '&#350;').replace(/\ş/g, '&#351;').replace(/\₤/g, '&#8356;');
}
function getMonthName(n) {
    if (n == "0" || n == 0) {
        return angular.element($("#babs")).scope().sdil[65];
    } else if (n == "1" || n == 1) {
        return angular.element($("#babs")).scope().sdil[66];
    } else if (n == "2" || n == 2) {
        return angular.element($("#babs")).scope().sdil[67];
    } else if (n == "3" || n == 3) {
        return angular.element($("#babs")).scope().sdil[68];
    } else if (n == "4" || n == 4) {
        return angular.element($("#babs")).scope().sdil[69];
    } else if (n == "5" || n == 5) {
        return angular.element($("#babs")).scope().sdil[70];
    } else if (n == "6" || n == 6) {
        return angular.element($("#babs")).scope().sdil[71];
    } else if (n == "7" || n == 7) {
        return angular.element($("#babs")).scope().sdil[72];
    } else if (n == "8" || n == 8) {
        return angular.element($("#babs")).scope().sdil[73];
    } else if (n == "9" || n == 9) {
        return angular.element($("#babs")).scope().sdil[74];
    } else if (n == "10" || n == 10) {
        return angular.element($("#babs")).scope().sdil[75];
    } else if (n == "11" || n == 11) {
        return angular.element($("#babs")).scope().sdil[76];
    }
}
function getMonthNumber(n) {
    if (n == angular.element($("#babs")).scope().sdil[65]) {
        return "01";
    } else if (n == angular.element($("#babs")).scope().sdil[66]) {
        return "02";
    } else if (n == angular.element($("#babs")).scope().sdil[67]) {
        return "03";
    } else if (n == angular.element($("#babs")).scope().sdil[68]) {
        return "04";
    } else if (n == angular.element($("#babs")).scope().sdil[69]) {
        return "05";
    } else if (n == angular.element($("#babs")).scope().sdil[70]) {
        return "06";
    } else if (n == angular.element($("#babs")).scope().sdil[71]) {
        return "07";
    } else if (n == angular.element($("#babs")).scope().sdil[72]) {
        return "08";
    } else if (n == angular.element($("#babs")).scope().sdil[73]) {
        return "09";
    } else if (n == angular.element($("#babs")).scope().sdil[74]) {
        return "10";
    } else if (n == angular.element($("#babs")).scope().sdil[75]) {
        return "11";
    } else if (n == angular.element($("#babs")).scope().sdil[76]) {
        return "12";
    }
}
function getBabsNumber(n) {
    if (n == "BA") {
        return "03";
    } else if (n == "BS") {
        return "04";
    } else if (n == "MC") {
        return "01";
    } else if (n == "SC") {
        return "02";
    } else if (n == "MD") {
        return "06";
    } else if (n == "SD") {
        return "07";
    } else if (n == "BP") {
        return "08";
    }
}
function getLastDay(y, m) {
    return 30 + (m <= 7 ? ((m % 2) ? 1 : 0) : (!(m % 2) ? 1 : 0)) - (m == 2) - (m == 2 && y % 4 != 0 || !(y % 100 == 0 && y % 400 == 0));
}
Date.prototype.isValid = function() {
    return this.getTime() === this.getTime();
};
function paracevirimi(cr, typ) {
    var para = cr.toString();
    if (para.indexOf('.') < 0) {
        para = para + '.00';
    }
    var anapara = para.split('.');
    var oncekiparam = "";
    var tur = -1;
    for (var i = (anapara[0].length - 1); i >= 0; i--) {
        tur++;
        if (tur == 3) {
            oncekiparam = anapara[0][i] + ',' + oncekiparam;
            tur = 0;
        } else {
            oncekiparam = anapara[0][i] + oncekiparam;
        }
    }
    return '<p><font size="3" >' + oncekiparam + '.' + anapara[1] + '</font><strong>' + " " + typ + '</strong></p>';
}
function BabsSendMail() {
    var mStcd1 = mStcd2 = mName1 = mLand1 = mWaers = mDcoun = mNetwr = "";
    var checkedCount = $(".babs-response-table tbody .babs-response-main input[type='checkbox']:checked").length;
    if (checkedCount > 0) {
        checkedfields = 0;
        fbcheckedFields = 0;
        $('#searchloadinggif2').show();
        $('#MailFeedBacks').modal({
            show: true,
            keyboard: false,
            backdrop: 'static'
        });
    } else {
        angular.element($("#babs")).scope().mailWarningShowingFunc('#babsmailwarning2');
        $('#searchloadinggif2').hide();
    }
    if (mailsendible && !babswaitingrequest) {
        mailsendible = false;
        checkedfields = checkedCount;
        $('.babs-response-table tbody .babs-response-main').each(function() {

            if ($(this).find('input[type=checkbox]').prop("checked") == true) {

                $(this).find('input[type=checkbox]').prop("checked", false);
                if ($(this).find('td:nth-child(2) span').hasClass('glyphicon-warning-sign')) {
                    angular.element($("#babs")).scope().BabsCantSendMail($(this).find('td:nth-child(3)').text());
                } else if ($(this).find('td:nth-child(2) span').hasClass('glyphicon-flag') && $(this).find('td:nth-child(2) span').hasClass('green')) {
                    angular.element($("#babs")).scope().BabsCantSendMail($(this).find('td:nth-child(3)').text());
                } else {
                    mStcd1 = $(this).find('td:nth-child(7)').text();
                    mStcd2 = $(this).find('td:nth-child(3)').text();
                    mName1 = $(this).find('td:nth-child(5)').text();
                    mLand1 = $(this).find('td:nth-child(8)').text();
                    mWaers = $(this).find('td:nth-child(10)').text();
                    mDcoun = $(this).find('td:nth-child(11)').text();
                    mNetwr = angular.element($("#babs")).scope().GetBstutsort(mStcd2);
                    if (isbabsrefusedreport) {
                        mDcoun = angular.element($("#babs")).scope().GetmDcoun(mStcd2);
                        mNetwr = angular.element($("#babs")).scope().GetmNetwr(mStcd2);
                        mNetwr = mNetwr.replace(/\./g, '');
                        mNetwr = mNetwr.replace(/\,/g, '.');
                    }
                    angular.element($("#babs")).scope().BabsSendMailAjax(mStcd1, mStcd2, mName1, mLand1, mNetwr, mWaers, mDcoun);
                }
            }
        });
        mailsendible = true;
    }
};
function ParaformatCeviri(i_webtr, i_frmt) {
    var v_len = satir = satir2 = test_string = ls_s1 = ls_s2 = ls_s3 = E_SONUC = E_SONUC_ = "";
    i_webtr = i_webtr.toString().replace(/ /g, '');
    if (i_webtr.length > 4) {
        test_string = i_webtr;
        var array = test_string.split('.');
        ls_s1 = array[0];
        ls_s2 = array[1];
	if(ls_s2  == undefined ){
		ls_s2 = "00";
	}
        v_len = satir = ls_s1.length;
        satir2 = 0;
        if ((v_len / 3) >= 0) {
            var sonuc = "";
            do {
                if ((satir2 % 3 == 0) && (satir2 > 0)) {
                    if (i_frmt == '2') {
                        ls_s3 = ls_s1.substring(satir, satir - 1) + ',' + ls_s3;
                    } else if (i_frmt == '1' || i_frmt == undefined) {
                        ls_s3 = ls_s1.substring(satir, satir - 1) + '.' + ls_s3;
                    }
                } else {
                    ls_s3 = ls_s1.substring(satir, satir - 1) + ls_s3;
                }
                satir = satir - 1;
                satir2 = satir2 + 1;
                if (satir == 0) {
                    sonuc = 'X';
                }
            }
            while (sonuc == "");
            if (i_frmt == '2') {
                e_sonuc = ls_s3 + '.' + ls_s2;
            } else if (i_frmt == '1' || i_frmt == undefined) {
                e_sonuc = ls_s3 + ',' + ls_s2;
            }
        } else {
            e_sonuc = test_string;
        }

        return e_sonuc_ = e_sonuc;
    }
}
var options = '';
var options2 = '';
var options3 = '';
var options4 = '';
var chart = '';
var data = '';
var data2 = '';
var data3 = '';
var data4 = '';
var acprcnt = 0;
var exprcnt = 0;
var refrcnt = 0;
var unsrcnt = 0;
var prfd = [];
var muskodMultiple = [];
var muskodMultipleBuffer = [];
var muskodMultipleJson = "";
var satkodMultiple = [];
var satkodMultipleBuffer = [];
var satkodMultipleJson = "";
var vknkodMultiple = [];
var vknkodMultipleBuffer = [];
var vknkodMultipleJson = "";
var odkkodMultiple = [];
var odkkodMultipleBuffer = [];
var odkkodMultipleJson = "";
var blartMultiple = [];
var blartMultipleBuffer = [];
var blartMultipleJson = "";
var bpidMultiple = [];
var bpidMultipleBuffer = [];
var bpidMultipleJson = "";
var muskod = "",
    muskodlast = "",
    satkod = "",
    satkodlast = "",
    vknkod = "",
    vknkodlast = "",
    bpid = "",
    bpidlast = "",
    sirkod = "0000",
    maliay = "",
    maliyil = "",
    odkkod = "",
    odkkodlast = "",
    blart = "",
    tcknvkn = "",
    blartlast = "";
var openfield = [];
var openfieldcount = 0;
var ifDetayChbx = false;
var ifCariNoChbx = false;
var baorbs = '';
var dork = '';
var isbabsreport = false;
var isbabsbeyanreport = false;
var isyillikreport = false;
var isbabsrefusedreport = false;
var iscarireport = false;
var iscaristatureport = false;
var isbpidstatureport = false;
var CARIBUSINESSAREA = false;
var cariBusinessArea_views = false;
var subitem_views = false;
var CARISECTOR = false;
var cariSector_views = false;
var iscariextre = false;
var isbpidextre = false;
var isdenetimcari = false;
var isbpidcari = false;
var isbpidcarireport = false;
var isdenetimrapor = false;
var isbabsrec = false;
var lv_mtype = '';
var accnoName1 = '';
var stcd1Stcd2 = '';
var wrongRecords = false;
var mailWarningShowing = false;
var checkedfields = 0;
var fbcheckedfields = 0;
var mailsendible = true;
var babswaitingrequest = false;
var alldoc = '';
var oitems = '';
var sitems = '';
var sparamType = '';
var aretherewrongrec = false;
var isonfocus = true;
var contentclass = '';
var cBabschbx = true;
var cMonthschbx = true;
var cWearschbx = true;
var cYearschbx = true;
var auformStatu = false;
var hbgclr = "";
var cbgclr = "";
var brdrclr = "";
var clrstat = "1";
var mailscs = false;
var dbgjahr = "";
var dbperio = "";
var dbbabs = "";
var lv_ischanged = "";
var isresend = "";
var carimailcount = 0;
var sendedmlcount = 0;
var backparam = "home";
var itemstatu = "openitems";
var carinameforexcel = "";
window.onblur = function() {
    isonfocus = false;
}
window.onfocus = function() {
    isonfocus = true;
}
function getBaorBs() {
    if (baorbs == "bs")
        lv_mtype = '04';
    else if (baorbs == "ba")
        lv_mtype = '03';
}
function isNotEmpty(val) {
    return (val === undefined || val == null || val.length <= 0) ? false : true;
}
function isValidDate(val) {
    var lv_return = (val.substring(0, 5) == '30.02' || val.substring(0, 5) == '31.02' || val.substring(0, 5) == '31.04' || val.substring(0, 5) == '31.06' || val.substring(0, 5) == '31.09' || val.substring(0, 5) == '31.09' || val.substring(0, 5) == '31.11') ? false : true;
    return lv_return;
}
angular.module('MutabakatApp', ['angularUtils.directives.dirPagination']).controller('babsController', ['$scope', '$http', '$q', '$filter', '$sce', function($scope, $http, $q, $filter, $sce) {

    $scope.ekranDasboardType = "";
    $scope.ekran = {};
    $scope.ekranDasboardDenetim = "";
    $scope.ekranDasboardBPID = "";
    $scope.ekranDasboardBABS = "";
    $scope.extreMailAdresleri = [];
    $scope.extrePaylasimIzni = "";
    $scope.faturaPaylasimIzni = "";
    $scope.faturaPaylasimIzniSend = "";
    $scope.crpFormn = false;
    $scope.crpSeqno = false;
    $scope.selectedChangeList = [];
    $scope.mailProcessTitle = "";
    $scope.trustAsHtml = function(txt) {
        return $sce.trustAsHtml(txt);
    }
    $scope.file_list = [];
    $scope.isNotEmpty = function(val) {
        return (val === undefined || val == null || val.length <= 0) ? false : true;
    }
    $scope.cariBusinessArea_views = true;
    $scope.subitem_views = true;
    $scope.cariSector_views = true;
    $scope.sortType = 'vkn';
    $scope.sortReverse = false;
    $scope.searchFish = '';
    $scope.lastChecked = $scope.sortType;
    $scope.selecdSubitem2 = {
        "ddtext": '',
        "ddvalue": '',
        "show": ''
    };
    $scope.selecdSubitem = {
        "text": '',
        "value": ''
    };
    $scope.SubitemListe = [];
    $scope.SubitemReq = [];
    $scope.SubitemLis = "";
    $scope.setSubitem = function(txt, val) {
        $scope.selecdSector.text = txt;
        $scope.selecdSector.value = val;
    }
    $scope.selecdSector2 = {
        "ddtext": '',
        "ddvalue": '',
        "show": ''
    };
    $scope.selecdSector = {
        "text": '',
        "value": ''
    };
    $scope.sectorListe = [];
    $scope.sectorLis = "";
    $scope.setSector = function(txt, val) {
        $scope.selecdSubitem.text = txt;
        $scope.selecdSubitem.value = val;
    }
    $scope.emailList = {
        'list': []
    };
    $scope.selecdContact = {
        "text": '',
        "value": ''
    };
    $scope.contactList = [];
    $scope.setContact = function(txt, val) {
        $scope.selecdContact.text = txt;
        $scope.selecdContact.value = val;
    }
    $scope.babsresponsedetail = '';
    $scope.dtsortType = 'wntam';
    $scope.dtsortReverse = false;
    $scope.dtsearchFish = '';
    $scope.dtlastChecked = $scope.dtsortType;
    $scope.babsreport = '';
    $scope.rpsortType = 'formn';
    $scope.rpsortReverse = false;
    $scope.rpsearchFish = '';
    $scope.rplastChecked = $scope.rpsortType;
    $scope.babsdecreport = '';
    $scope.decrpsortType = 'stcd2';
    $scope.decrpsortReverse = false;
    $scope.decrpsearchFish = '';
    $scope.decrplastChecked = $scope.rpsortType;
    $scope.cariresponse = '';
    $scope.formn_num = "";
    $scope.accno_num = "";
    $scope.carisortType = 'accno';
    $scope.carisortReverse = false;
    $scope.carisearchFish = '';
    $scope.carilastChecked = $scope.carisortType;
    $scope.cariSearchCurrPage = 1;
    $scope.cariresponsePageSize = 100;
    $scope.selectedBukrs = '';
    $scope.searchkodPageSize = 100;
    $scope.carireport = '';
    $scope.selectedChangeStatuCompanyCode = '';
    $scope.carirpsortType = 'accno';
    $scope.carirpsortReverse = false;
    $scope.carireportsearchFish = '';
    $scope.carireportlastChecked = $scope.carisortType;
    $scope.carireportSearchCurrPage = 1;
    $scope.carireportPageSize = 100;
    $scope.crdtsortType = 'netwr';
    $scope.crdtsortReverse = false;
    $scope.crdtsearchFish = '';
    $scope.crdtlastChecked = $scope.crdtsortType;
    $scope.crdtresponsePageSize = 100;
    $scope.crdtSearchCurrPage = 1;
    $scope.crexsortType = 'index';
    $scope.crexsortReverse = false;
    $scope.crexsearchFish = '';
    $scope.crexlastChecked = $scope.crexsortType;
    $scope.crexresponsePageSize = 100;
    $scope.crexSearchCurrPage = 1;
    $scope.selectedChangeStatuType = "";
    $scope.ltIndex = 10;
    $scope.gtIndex = 0;
    $scope.babsSearchCurrPage = 1;
    $scope.dtbabsSearchCurrPage = 1;
    $scope.rpbabsSearchCurrPage = 1;
    $scope.decrpbabsSearchCurrPage = 1;
    $scope.responsePageSize = 100;
    $scope.dtresponsePageSize = 100;
    $scope.rpresponsePageSize = 100;
    $scope.decrpresponsePageSize = 100;
    $scope.selectedStatu = '';
    $scope.selectedStatuVal = '';
    $scope.PopContent = "Mutabakat Gönderilmek İçin Hazır!";
    $scope.mailSuccessCount = 0;
    $scope.mailUnsuccessCount = 0;
    $scope.selectedSParam = 'VKN';
    $scope.selectedSParamText = 'VKN';
    $scope.babswrongresponse = '';
    $scope.dboardresponse = '';
    $scope.babstabletext = '';
    $scope.sirkod = "0000";
    $scope.userspras = "";
    $scope.blogo = "";
    $scope.slogo = "";
    $scope.MShbgclr = "";
    $scope.MScbgclr = "";
    $scope.MSbrdclr = "";
    $scope.MSmctext = "";
    $scope.MSmctext_recall = "";
    $scope.MSemlogo = "";
    $scope.MSfblogo = "";
    $scope.MStwlogo = "";
    $scope.MSlnlogo = "";
    $scope.MSfblink = "";
    $scope.MStwlink = "";
    $scope.MSlnlink = "";
    $scope.SThbgclr = "";
    $scope.STcbgclr = "";
    $scope.STbrdclr = "";
    $scope.umButxt = false;
    $scope.selectedOdkRange = "in";
    $scope.selectedBlartRange = "out";
    $scope.selectedItemRange = "openitems";
    $scope.selectedChangedNetwr = "";
    $scope.StatuDenyReason = "";
    $scope.selectedChangeStatuReason = "";
    $scope.selectedChangedDcoun = "";
    $scope.selectedChangedEmail = "";
    $scope.babsstcd2mirrors = "";
    $scope.crexnetwrcase = true;
    $scope.selectedUser = "";
    $scope.selectedUserText = "";
    $scope.seqnoNumChange = "";
    $scope.selectedNumUser = "";
    $scope.selectedNumUserText = "";
    $scope.printArr = [];
    $scope.dil = $scope.sdil = [];
    $scope.printText = "";
    $scope.printLineBuffer = "";
    $scope.printLine = "";
    $scope.currentYearForJan = false;
    $scope.syear = "";
    $scope.caricektoplam = "";
    $scope.selectedMoveStatus = "";
    $scope.selectedMoveStatusVal = "";
    $scope.rpSelectedErdat = "";
    $scope.rpSelectedErdat2 = "";
    $scope.caridates = "";
    $scope.cariReqNetbk = [];
    $scope.cariReqNetbkType = "";
    $scope.selectedWears1val = "TRY";
    $scope.selectedWears2val = "TRY";
    $scope.selectedChangeStatuDetailsData = [];
    $scope.cariname1 = "";
    $scope.caristcd1 = "";
    $scope.cariland1 = "";
    $scope.grafik = "";
    $scope.ekstreCust = "";
    $scope.ekstreVend = "";
    $scope.CariEkranParaCust = "";
    $scope.CariEkranParaVend = "";
    $scope.cariCUST = "";
    $scope.cariVEND = "";
    $scope.raporturu = "";
    $scope.ekstremailyollamatip = "";
    $scope.workarea = [];
    $scope.CUSTODK = [];
    $scope.VENDODK = [];
    $scope.movestatus = [{
        'ddtext': 'Tüm Cariler',
        'ddvalue': '01'
    }, {
        'ddtext': 'Bakiye Olan Cariler',
        'ddvalue': '02'
    }];
    $scope.cariCode = "1";

    $scope.changeStatu = function(statu) {
        $('#muafd-warning').hide();
        if (statu != '6') {
            $('#statuChangeModal').modal({
                show: true,
                keyboard: false,
                backdrop: 'static'
            });
        }
    };
    $scope.mailControl = function(e) {
        var x = this.accemailAI;
        var atpos = x.indexOf("@");
        var dotpos = x.lastIndexOf(".");
        if (atpos < 1 || dotpos < atpos + 2 || dotpos + 2 >= x.length) {
            if (x.length > 1) {
                $("#accemailAI").css("border-bottom", "3px groove RED");
            } else {
                $("#accemailAI").css("border-bottom", "");
            }
            $('#addnewAIBtnSave').attr("disabled", true);
            $('#addnewAIBtnUpdate').attr("disabled", true);
        } else {
            $("#accemailAI").css("border-bottom", "");
            $('#addnewAIBtnSave').attr("disabled", false);
            $('#addnewAIBtnUpdate').attr("disabled", false);
        }
    }
    $scope.grafik_mutabik = {
        adet: '',
        adetoran: '',
        tutar: '',
        tutaroran: '',
    };
    $scope.grafik_mutabikbekliyor = {
        adet: '',
        adetoran: '',
        tutar: '',
        tutaroran: '',
    };
    $scope.grafik_mutabikdegilim = {
        adet: '',
        adetoran: '',
        tutar: '',
        tutaroran: '',
    };
    $scope.grafik_mutabik_toplam_tutar = "";
    $scope.setSectorItem = function(item) {
        $scope.sectorLis = "";
        if (item == '00') {
            for (x in $scope.sectorListe) {
                if ($scope.sectorListe[x].ddvalue == '00') {
                    if ($scope.sectorListe[x].show == 0) {
                        $scope.sectorListe[x].show = 1;
                    } else {
                        $scope.sectorListe[x].show = 0;
                    }
                } else {
                    $scope.sectorListe[x].show = 0;
                }
            }
        } else {
            $scope.sectorListe[0].show = 0;
            for (x in $scope.sectorListe) {
                if ($scope.sectorListe[x].ddvalue == item) {
                    if ($scope.sectorListe[x].show == 0) {
                        $scope.sectorListe[x].show = 1;
                    } else {
                        $scope.sectorListe[x].show = 0;
                    }
                }
            }
            var txt = "";
            for (k in $scope.sectorListe) {
                if ($scope.sectorListe[k].show == 1) {
                    $scope.sectorLis = $scope.sectorLis + "," + $scope.sectorListe[k].ddvalue;
                }
            }
        }
    }
    $scope.setSubitem = function(item) {
        $scope.SubitemLis = "";
        for (x in $scope.SubitemListe) {
            if ($scope.SubitemListe[x].ddvalue == item) {
                if ($scope.SubitemListe[x].show == 0) {
                    $scope.SubitemListe[x].show = 1;
                } else {
                    $scope.SubitemListe[x].show = 0;
                }
                break;
            }
        }
        var txt = "";
        $scope.SubitemReq = [];
        for (k in $scope.SubitemListe) {
            if ($scope.SubitemListe[k].show == 1) {
                var item = {
                    "val": $scope.SubitemListe[k].ddvalue
                }
                $scope.SubitemReq.push(item);
            }
        }
    }
    $scope.setWears1 = function(val) {
        $scope.selectedWears1val = val; 
    }
    $scope.setWears2 = function(val) {
        $scope.selectedWears2val = val;
    }
    $scope.setSelectedChangeStatu = function(scindex, scformn, scstcd2, scname1, scnetwr, scwaers, sdcoun, type, accno, seqno, detailsData) {
        $("#file_list").val('');
        $scope.file_list = [];
        $scope.selectedChangeStatuDetailsData = [];
        $scope.selectedChangeStatuType = type;
        if (type == 'cari') {
            $scope.seqnoNumChange = seqno;
            $("#cahngeStatuGüncellemeSebebi").addClass("col-sm-4 col-xs-4");
            $("#cahngeStatuMutabikOlmamaSebebi").addClass("col-sm-4 col-xs-4");
            $("#statuChangeModalDiyalog").css("width", "1300px");
            var toplamSatiri = 0;
            var tur = 0;
            for (x in $scope.carireport) {
                if ($scope.carireport[x].formn == scformn) {
                    tur = $scope.carireport[x].ndkunnr.length;
                    tur = tur - 1;
                    for (k in $scope.carireport[x].ndkunnr) {
                        if (tur > k || tur == 0) {
                            var element = $scope.carireport[x].ndkunnr[k];
                            toplamSatiri = parseFloat(toplamSatiri) + parseFloat(element.nettr);
                            var netbk = "";
                            if (element.rowtr != "") {
                                netbk = 'X';
                            }
                            var item = {
                                'shtxt': element.shtxt,
                                'seqtr': element.rowtr,
                                'seqen': element.rowen,
                                'ctype': element.ctype,
                                'odktp': element.odk,
                                'netwr': element.netwr,
                                'waers': element.waers,
                                'nettr': element.nettr,
                                'netwr2': element.netwr,
                                'nettr2': element.nettr,
                                'netbk': netbk
                            }
                            $scope.selectedChangeStatuDetailsData.push(item);
                        }
                    }
                }
            }
        } else {
            $("#statuChangeModalDiyalog").removeClass("modal-lg");
        }
        $scope.selectedChangeStatuCompanyCode = accno;
        $scope.selectedChangeStatuIndex = scindex;
        $scope.selectedChangeStatuFormn = scformn;
        $scope.selectedChangeStatuVKN = scstcd2;
        $scope.selectedChangeStatuName1 = scname1;
        $scope.selectedChangeStatuNetwr = scnetwr;
        $scope.selectedChangeStatuWaers = scwaers;
        $scope.selectedChangeStatuDcoun = sdcoun;
        $scope.setChangeStatu("2");
    }
    $scope.setChangeStatu = function(scstatu) {
        if (scstatu == "2") {
            $scope.changeStatuStatText = angular.element($("#babs")).scope().sdil[23];
        } else {
            $scope.changeStatuStatText = angular.element($("#babs")).scope().sdil[24];
        }
        $scope.changeStatuStat = scstatu;
    }
    $scope.closeStatuFunc = function() {
        $scope.selectedChangeStatuReason = "";
        $scope.StatuDenyReason = "";
        $scope.selectedChangedNetwr = "";
        $scope.selectedChangedDcoun = "";
    }
    $scope.setWorkArea = function(valtext, val) {
        $scope.selectedWorkArea = valtext;
        $scope.selectedBusinessArea = valtext;
        $scope.selectedWorkAreaVal = val;
    }
    $scope.setMoveStatus = function(valtext, val) {
        $scope.selectedMoveStatus = valtext;
        $scope.selectedMoveStatusVal = val;
    }
    $scope.setMoveStatus('Tüm Cariler', '01');
    $scope.updateStatuFunc = function() {
        if (gv_muafd == 'X' && $scope.file_list.length < 1) {
            $('#muafd-warning').show();
        } else {
            $('#transparantloadinggifdiv').show();
            $('#muafd-warning').hide();
            $('#transparantloadinggif').css("display", "block");
            if ($scope.selectedChangeStatuType == 'babs') {
                $scope.updateStatuBabsFunc();
            } else {
                $scope.updateStatuCariFunc();
            }
            $('#muafd-warning').hide();
        }
    }
    $scope.updateStatuCariFunc = function() {
        if ($scope.selectedChangedNetwr.length > 0);
        {
            var netwr = $('#changeNetwr').val().split('TRY');
            netwr = netwr[0];
            netwr = netwr.replace(/\s/g, '');
        }
        $http({
            url: 'a002.htm?request=updateCariStatu&dork=' + dork,
            method: "POST",
            data: $.param({
                'formn': $scope.selectedChangeStatuFormn,
                'accno': $scope.selectedChangeStatuCompanyCode,
                'seqno': $scope.seqnoNumChange,
                'statu': $scope.changeStatuStat,
                'creasn': convertCharCode($scope.selectedChangeStatuReason),
                'dreasn': convertCharCode($scope.StatuDenyReason),
                'email': $scope.usersettings[0].email,
                'uname': $scope.usersettings[0].uname,
                'contact': $scope.selecdContact.value,
                'data': $scope.selectedChangeStatuDetailsData
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            response = response.data.replace(/\s/g, '')
            if (response == '0') {
                for (x in $scope.carireport) {
                    if ($scope.carireport[x].formn == $scope.selectedChangeStatuFormn) {
                        for (k in $scope.carireport[x].ndkunnr) {
                            if (k == '0') {
                                $scope.carireport[x].ndkunnr[k].statu = $scope.changeStatuStat;
                                $scope.carireport[x].ndkunnr[k].stext = "flag green";
                                if ($scope.changeStatuStat == '3') {
                                    $scope.carireport[x].ndkunnr[k].stext = "flag red";
                                }
                            }
                            for (t in $scope.selectedChangeStatuDetailsData) {
                                if ($scope.selectedChangeStatuDetailsData[t].waers == $scope.carireport[x].ndkunnr[k].waers) {
                                    var nettr = $scope.selectedChangeStatuDetailsData[t].nettr2;
                                    var netwr = $scope.selectedChangeStatuDetailsData[t].netwr2;
                                    $scope.carireport[x].ndkunnr[k].nettr = nettr;
                                    $scope.carireport[x].ndkunnr[k].netwr = netwr;
                                    break;
                                }
                            }
                            $scope.carireport[x].ndkunnr[0].uresn = $scope.selectedChangeStatuReason;
                            $scope.carireport[x].ndkunnr[0].apprs = $scope.StatuDenyReason;
                            $scope.carireport[x].ndkunnr[0].appnt = netwr;
                            $scope.carireport[x].ndkunnr[0].appdc = $scope.selectedChangedDcoun;
                            $scope.carireport[x].ndkunnr[0].uname = $scope.usersettings[0].uname;
                            $scope.carireport[x].ndkunnr[0].appem = $scope.usersettings[0].email;
                        }
                        break;
                    }
                }
                $scope.closeStatuFunc();
            }
            $('#statuChangeModal').modal('hide');
            if ($scope.file_list.length > 0) {
                $scope.updateStatuAttc(0);
            } else {
                $('#transparantloadinggif').css("display", "none");
                $('#transparantloadinggifdiv').hide();
            }
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }
    $scope.updateStatuBabsFunc = function() {
        if ($scope.selectedChangedNetwr.length > 0);
        {
            var netwr = $('#changeNetwr').val().split('TRY');
            netwr = netwr[0];
            netwr = netwr.replace(/\s/g, '');
        }
        $http({
            url: 'a002.htm?request=updateBabsStatu&baorbs=' + lv_mtype,
            method: "POST",
            data: $.param({
                'formn': $scope.selectedChangeStatuFormn,
                'statu': $scope.changeStatuStat,
                'creasn': convertCharCode($scope.selectedChangeStatuReason),
                'dreasn': convertCharCode($scope.StatuDenyReason),
                'netwr': netwr,
                'dcoun': $scope.selectedChangedDcoun,
                'email': $scope.usersettings[0].email,
                'uname': $scope.usersettings[0].uname,
                'contact': $scope.selecdContact.value,
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            if (response.data.replace(/\s/g, '') == '0') {
                var responsedata = JSON.parse(JSON.stringify($scope.babsreport));
                $('#statuChangeModal').modal('hide');
                for (var i in responsedata) {
                    if (i == $scope.selectedChangeStatuIndex) {
                        if ($scope.changeStatuStat == "2") {
                            $scope.babsreport[i].mstat = $scope.changeStatuStat;
                            $scope.babsreport[i].mstxt = 'Mutabık';
                            $scope.babsreport[i].statuicon = 'flag green';
                        }
                        if ($scope.changeStatuStat == "3") {
                            $scope.babsreport[i].mstat = $scope.changeStatuStat;
                            $scope.babsreport[i].mstxt = 'Mutabık Değil';
                            $scope.babsreport[i].statuicon = 'flag red';
                        }
                        $scope.babsreport[i].uresn = $scope.selectedChangeStatuReason;
                        $scope.babsreport[i].apprs = $scope.StatuDenyReason;
                        $scope.babsreport[i].appnt = netwr;
                        $scope.babsreport[i].appdc = $scope.selectedChangedDcoun;
                        $scope.babsreport[i].uname = $scope.usersettings[0].uname;
                        $scope.babsreport[i].appem = $scope.usersettings[0].email;
                        $scope.closeStatuFunc();
                        break;
                    }
                }
            }
            if ($scope.file_list.length > 0) {
                $scope.updateStatuAttc(0);
            } else {
                $('#transparantloadinggif').css("display", "none");
                $('#transparantloadinggifdiv').hide();
            }
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }
    $scope.updateStatuAttc = function(i) {
        if ($scope.file_list.length > i) {
            $http({
                url: 'a002.htm?request=updateStatuAttc',
                method: "POST",
                data: $.param({
                    'formn': $scope.selectedChangeStatuFormn,
                    'seqno': $scope.seqnoNumChange,
                    'name': $scope.file_list[i].name,
                    'size': $scope.file_list[i].boyut,
                    'type': $scope.file_list[i].type,
                    'base': $scope.file_list[i].base64
                }),
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                },
                timeout: canceller.promise
            }).then(function(response) {
                if (response.data.replace(/\s/g, '') == '0') {
                    i = i + 1;
                    if ($scope.file_list.length > i) {
                        $scope.updateStatuAttc(i);
                    } else {
                        $('#transparantloadinggif').css("display", "none");
                        $('#transparantloadinggifdiv').hide();
                    }
                }
            }, function(response) {}).catch(function(response) {
                console.error('Error :', response.status, response.data);
            });
        }
    }
    $scope.changeOdkRangeCase = function(odkcase) {
        $scope.selectedOdkRange = odkcase;
    }
    $scope.changeBlartRangeCase = function(blartcase) {
        $scope.selectedBlartRange = blartcase;
    }
    $scope.changeItemRange = function(itemcase) {
        if (itemcase == 'openitems') {
            $('#cariRaptar').show();
            $('#cariRaptarSub2').hide();
            $('#cariAntar2Check').hide();
        } else if (itemcase == 'allitems') {
            $('#cariRaptar').hide();
            $('#cariRaptarSub2').show();
            $('#cariAntar2Check').show();
        }
        itemstatu = itemcase;
        $scope.selectedItemRange = itemcase;
    }
    $scope.setbabstabletext = function(text) {
        $scope.babstabletext = text;
    }
    $scope.selectedPafkt = '99';
    $scope.selectedPaftx = 'Genel Mtb. Sorumlusu';
    $scope.cari_ekran_para = function(typ) {
        switch (typ) {
            case 'MUS':
                $scope.ekran = $scope.CariEkranParaCust;
                if ($scope.CariEkranParaCust.SUBSCRIBERITEMS == 'X') $('#SUBSCRIBERITEMS').hide();
                if ($scope.CariEkranParaCust.STANDARTITEMS == 'X') $('#STANDARTITEMS').hide();
                if ($scope.CariEkranParaCust.SPERR == 'X') $('#SPERR').hide();
                if ($scope.CariEkranParaCust.STANDART_KALEM == 'X') $('#STANDART_KALEM').hide();
                if ($scope.CariEkranParaCust.SATITEMS == 'X') $('#SATITEMS').hide();
                if ($scope.CariEkranParaCust.MUSITEMS == 'X') $('#MUSITEMS').hide();
                if ($scope.CariEkranParaCust.LOEVM == 'X') $('#LOEVM').hide();
                if ($scope.CariEkranParaCust.CARISECTOR == 'X') $('#CARISECTOR').hide();
                if ($scope.CariEkranParaCust.CARIMOVESTATUS == 'X') $('#CARIMOVESTATUS').hide();
                if ($scope.CariEkranParaCust.CARIBUSINESSAREA == 'X') $('#CARIBUSINESSAREA').hide();
                if ($scope.CariEkranParaCust.BABSSTATU == 'X') $('#BABSSTATU').hide();
                if ($scope.CariEkranParaCust.AUFORM == 'X') $('#AUFORM').hide();
                if ($scope.CariEkranParaCust.ADD_VKN == 'X') $('#ADD_VKN').hide();
                if ($scope.CariEkranParaCust.ADD_CHO == 'X') $('#ADD_CHO').hide();
                if ($scope.CariEkranParaCust.ALACAK == 'X') $('#alacak_field').hide();
                if ($scope.CariEkranParaCust.BORC == 'X') $('#borc_field').hide();
                break;
            case 'SAT':
                $scope.ekran = $scope.CariEkranParaVend;
                if ($scope.CariEkranParaVend.SUBSCRIBERITEMS == 'X') $('#SUBSCRIBERITEMS').hide();
                if ($scope.CariEkranParaVend.STANDARTITEMS == 'X') $('#STANDARTITEMS').hide();
                if ($scope.CariEkranParaVend.SPERR == 'X') $('#SPERR').hide();
                if ($scope.CariEkranParaCust.STANDART_KALEM == 'X') $('#STANDART_KALEM').hide();
                if ($scope.CariEkranParaVend.SATITEMS == 'X') $('#SATITEMS').hide();
                if ($scope.CariEkranParaVend.MUSITEMS == 'X') $('#MUSITEMS').hide();
                if ($scope.CariEkranParaVend.LOEVM == 'X') $('#LOEVM').hide();
                if ($scope.CariEkranParaVend.CARISECTOR == 'X') $('#CARISECTOR').hide();
                if ($scope.CariEkranParaVend.CARIMOVESTATUS == 'X') $('#CARIMOVESTATUS').hide();
                if ($scope.CariEkranParaVend.CARIBUSINESSAREA == 'X') $('#CARIBUSINESSAREA').hide();
                if ($scope.CariEkranParaVend.BABSSTATU == 'X') $('#BABSSTATU').hide();
                if ($scope.CariEkranParaVend.AUFORM == 'X') $('#AUFORM').hide();
                if ($scope.CariEkranParaVend.ADD_VKN == 'X') $('#ADD_VKN').hide();
                if ($scope.CariEkranParaVend.ADD_CHO == 'X') $('#ADD_CHO').hide();
                if ($scope.CariEkranParaCust.ALACAK == 'X') $('#alacak_field').hide();
                if ($scope.CariEkranParaCust.BORC == 'X') $('#borc_field').hide();
                break;
            default:
        }
    }
    $scope.cari_alanlari = function(setsparam, typ) {

        if (typ == 'cari') {
            switch (setsparam) {
                case 'MUS':
                    $scope.caritcurr = $scope.cariCUST.TCURR;
                    break;
                case 'SAT':
                    $scope.caritcurr = $scope.cariVEND.TCURR;
                    break;
                default:
            }
        }
    }
    $scope.ekstre_alanlari = function(setsparam, typ) {
        if (typ == 'cari') {
            switch (setsparam) {
                case 'MUS':
                    if ($scope.ekstreCust != undefined) {
                        $scope.ekstre_zterm = $scope.ekstreCust.zterm;
                    }
                    break;
                case 'SAT':
                    if ($scope.ekstreVend != undefined) {
                        $scope.ekstre_zterm = $scope.ekstreVend.zterm;
                    }
                    break;
                default:
            }
        }
        $scope.crezterm = false;
        if ($scope.ekstre_zterm == 'X') {
            $scope.crezterm = true;
        }
    }
    $scope.setSelectedSParam = function(setsparam, setsparamtext, denetim) {
        $scope.selectedSParam = setsparam;
        $scope.selectedSParamText = setsparamtext;
        sparamType = setsparam;
        denetimdas = 'X';
        if (denetim == undefined || denetim == null) {
            denetimdas = '';
        }
    }
    $scope.CopyToClipboard = function(text) {
        window.open(text, "_blank");
    }
    $scope.OpenToClipboard = function(text) {
        prompt(angular.element($("#babs")).scope().sdil[25], text);
    }
    sparamType = $scope.selectedSParam;
    $scope.setSSParam = function(id, text) {
        if (id != undefined) {
            $scope.selectedSParam = id;
            $scope.selectedSParamText = text;
            sparamType = id;
        }
        $("#accgrpRI").hide("fast");
        $("#accgrpAI").hide("fast");
        $("#vknsubRI").hide("fast");
        $("#vknsubAI").hide("fast");
        $("#newaccaddAI").hide("fast");
        if (sparamType != $scope.selectedSParam) {
            switch (sparamType) {
                case 'MUS':
                    muskod = $scope.sparam;
                    muskodlast = $scope.sparamlast;
                    break;
                case 'SAT':
                    satkod = $scope.sparam;
                    satkodlast = $scope.sparamlast;
                    break;
                case 'VKN':
                    vknkod = $scope.sparam;
                    vknkodlast = $scope.sparamlast;
                    break;
                case 'ABN':
                    vknkod = $scope.sparam;
                    vknkodlast = $scope.sparamlast;
                    break;
                case 'BPID':
                    bpid = $scope.sparam;
                    bpidlast = $scope.sparamlast;
                    break;
                default:
                    // code block
            }
            $scope.sparam = '';
            $scope.sparamlast = '';
            switch ($scope.selectedSParam) {
                case 'MUS':
                    if (muskodMultiple.length > 0) {
                        $('#babs-sparam-multiple-select span').addClass("multiple-selected");
                    } else {
                        $('#babs-sparam-multiple-select span').removeClass("multiple-selected");
                    }
                    $scope.sparam = muskod;
                    $scope.sparamlast = muskodlast;
                    break;
                case 'SAT':
                    if (satkodMultiple.length > 0) {
                        $('#babs-sparam-multiple-select span').addClass("multiple-selected");
                    } else {
                        $('#babs-sparam-multiple-select span').removeClass("multiple-selected");
                    }
                    $scope.sparam = satkod;
                    $scope.sparamlast = satkodlast;
                    break;
                case 'VKN':
                    if (vknkodMultiple.length > 0) {
                        $('#babs-sparam-multiple-select span').addClass("multiple-selected");
                    } else {
                        $('#babs-sparam-multiple-select span').removeClass("multiple-selected");
                    }
                    $scope.sparam = vknkod;
                    $scope.sparamlast = vknkodlast;
                    break;
                case 'ABN':
                    if (vknkodMultiple.length > 0) {
                        $('#babs-sparam-multiple-select span').addClass("multiple-selected");
                    } else {
                        $('#babs-sparam-multiple-select span').removeClass("multiple-selected");
                    }
                    $scope.sparam = vknkod;
                    $scope.sparamlast = vknkodlast;
                    break;
                case 'BPID':
                    if (satkodMultiple.length > 0) {
                        $('#babs-sparam-multiple-select span').addClass("multiple-selected");
                    } else {
                        $('#babs-sparam-multiple-select span').removeClass("multiple-selected");
                    }
                    $scope.sparam = bpid;
                    $scope.sparamlast = bpidlast;
                    break;
                default:
                    // code block
            }
            sparamType = $scope.selectedSParam;
        }
    }
    $scope.resfreshReportDetail = function() {
        $scope.rptn1 = "";
        $scope.apptx = "";
        $scope.mumsk = "";
        $scope.appnm = "";
        $scope.appem = "";
        $scope.appnw = "";
        $scope.appwr = "";
        $scope.new_bky = [];
        $scope.new_bky_item = {};
        $scope.appdc = "";
        $scope.isdenetimrapor = "";
        $scope.apprn = "";
        $scope.appdt = "";
        $scope.appuz = "";
        $scope.appst = "";
        $scope.appacnt = "";
        $scope.appsrc = "";
        $scope.appurl = "";
        $scope.appunm = "";
        $scope.appurn = "";
        $scope.contc = "";
        $scope.rplyn = "";
    }
    $scope.resfreshReportDetail();
    $('#mailSuccessCount').text($scope.mailSuccessCount);
    $('#mailUnsuccessCount').text($scope.mailUnsuccessCount);

    $scope.muskodresponse = "";
    $scope.satkodresponse = "";
    $scope.bpidkodresponse = "";
    $scope.sirkodresponse = "";
    $scope.staturesponse = "";
    $scope.usersettings = [];
    $scope.accintjson = "";
    var canceller = $q.defer();
    var d = new Date();
    var m = d.getMonth();
    var y = d.getFullYear();
    if (m == 0) {
        m = 11;
        y -= 1;
        $scope.currentYearForJan = true;
    } else {
        m -= 1;
        $scope.currentYearForJan = false;
    }
    m = getMonthName(m);
    $scope.selectedmonth = m;
    $scope.smonth = m;
    $scope.currentyear = y;
    $scope.selectedyear = y;
    $scope.setSelectedYear = function(cyear) {
        $scope.syear = parseInt($scope.syear) + 1;
    }
    $scope.checking = function() {

        if ($scope.lastChecked == $scope.sortType) {
            $scope.sortReverse = !$scope.sortReverse;
        } else {
            $scope.sortReverse = false;
        }
        $scope.lastChecked = $scope.sortType;
    }
    $scope.carichecking = function() {
        if ($scope.carilastChecked == $scope.carisortType) {
            $scope.carisortReverse = !$scope.carisortReverse;
        } else {
            $scope.carisortReverse = false;
        }
        $scope.carilastChecked = $scope.carisortType;
    }
    $scope.carirpchecking = function() {
        if ($scope.carirplastChecked == $scope.carirpsortType) {
            $scope.carirpsortReverse = !$scope.carirpsortReverse;
        } else {
            $scope.carirpsortReverse = false;
        }
        $scope.carirplastChecked = $scope.carirpsortType;
    }
    $scope.dtchecking = function() {
        if ($scope.dtlastChecked == $scope.dtsortType) {
            $scope.dtsortReverse = !$scope.dtsortReverse;
        } else {
            $scope.dtsortReverse = false;
        }
        $scope.dtlastChecked = $scope.dtsortType;
    }
    $scope.crdtchecking = function() {
        if ($scope.crdtlastChecked == $scope.crdtsortType) {
            $scope.crdtsortReverse = !$scope.crdtsortReverse;
        } else {
            $scope.crdtsortReverse = false;
        }
        $scope.crdtlastChecked = $scope.crdtsortType;
    }
    $scope.crexchecking = function() {
        if ($scope.crexlastChecked == $scope.crexsortType) {
            $scope.crexsortReverse = !$scope.crexsortReverse;
        } else {
            $scope.crexsortReverse = false;
        }
        $scope.crexlastChecked = $scope.crexsortType;
    }
    $scope.rpchecking = function() {

        if ($scope.rplastChecked == $scope.rpsortType) {
            $scope.rpsortReverse = !$scope.rpsortReverse;
        } else {
            $scope.rpsortReverse = false;
        }
        $scope.rplastChecked = $scope.rpsortType;
    }
    $scope.decrpchecking = function() {

        if ($scope.decrplastChecked == $scope.decrpsortType) {
            $scope.decrpsortReverse = !$scope.decrpsortReverse;
        } else {
            $scope.decrpsortReverse = false;
        }
        $scope.decrplastChecked = $scope.decrpsortType;
    }
    $scope.hoverInnn = function(casee) {
        if (casee == 1) {
            $scope.PopContent = angular.element($("#babs")).scope().sdil[77] + " " + angular.element($("#babs")).scope().sdil[78];
        } else if (casee == 2) {
            $scope.PopContent = angular.element($("#babs")).scope().sdil[79] + " " + angular.element($("#babs")).scope().sdil[80];
        } else if (casee == 3) {
            $scope.PopContent = angular.element($("#babs")).scope().sdil[81] + " " + angular.element($("#babs")).scope().sdil[82];
        } else if (casee == 4) {
            $scope.PopContent = angular.element($("#babs")).scope().sdil[83];
        } else if (casee == 5) {
            $scope.PopContent = angular.element($("#babs")).scope().sdil[84] + " " + $angular.element($("#babs")).scope().sdil[85];
        } else if (casee == 6) {
            $scope.PopContent = angular.element($("#babs")).scope().sdil[86];
        } else if (casee == 7) {
            $scope.PopContent = angular.element($("#babs")).scope().sdil[27];
        } else if (casee == 8) {
            $scope.PopContent = angular.element($("#babs")).scope().sdil[28];
        } else if (casee == 9) {
            $scope.PopContent = angular.element($("#babs")).scope().sdil[29];
        }
    }
    $scope.hoverInn = function(casee) {
        switch (casee) {
            case "1":
                $scope.PopContent = angular.element($("#babs")).scope().sdil[30];
                break;
            case "2":
                $scope.PopContent = angular.element($("#babs")).scope().sdil[31];
                break;
            case "3":
                $scope.PopContent = angular.element($("#babs")).scope().sdil[32];
                break;
            case "4":
                $scope.PopContent = angular.element($("#babs")).scope().sdil[33];
                break;
            case "5":
                $scope.PopContent = angular.element($("#babs")).scope().sdil[84] + " " + angular.element($("#babs")).scope().sdil[85];
                break;
            case "6":
                $scope.PopContent = angular.element($("#babs")).scope().sdil[34];
                break;
            case "7":
                $scope.PopContent = angular.element($("#babs")).scope().sdil[35];
                break;
            case "8":
                $scope.PopContent = angular.element($("#babs")).scope().sdil[36];
                break;
            case "9":
                $scope.PopContent = angular.element($("#babs")).scope().sdil[37];
                break;
        }
    }
    $scope.hoverIn = function(casee) {
        if (casee == 1) {
            $scope.PopContent = angular.element($("#babs")).scope().sdil[30];
        } else if (casee == 2) {
            $scope.PopContent = angular.element($("#babs")).scope().sdil[31];
        } else if (casee == 3) {
            $scope.PopContent = angular.element($("#babs")).scope().sdil[32];
        } else if (casee == 4) {
            $scope.PopContent = angular.element($("#babs")).scope().sdil[102];
        } else if (casee == 5) {
            $scope.PopContent = angular.element($("#babs")).scope().sdil[86];
        } else if (casee == 6) {
            $scope.PopContent = angular.element($("#babs")).scope().sdil[26];
        } else if (casee == 7) {
            $scope.PopContent = $angular.element($("#babs")).scope().sdil[35];
        } else if (casee == 8) {
            $scope.PopContent = angular.element($("#babs")).scope().sdil[36];
        } else if (casee == 9) {
            $scope.PopContent = angular.element($("#babs")).scope().sdil[37];
        }
        $('#reconciliationpopover').popover('show');
    }
    $scope.hoverOut = function() {
        $('#reconciliationpopover').popover('hide');
    }
    $scope.pageChangeHandler = function(num) {};
    $scope.dtpageChangeHandler = function(num) {};
    $scope.decrppageChangeHandler = function(num) {};
    $scope.cancelStatu = 0;
    $scope.CancelAjaxRequest = function() {
        canceller.resolve();
        canceller = $q.defer();
        $scope.cancelStatu = 1;
    }
    $scope.refreshSParam = function() {
        $('#RISaveSuccess').hide();
        $('#RISaveWarning').hide();
        $('#RISaveSuccessMulti').hide();
        $('#RISaveWarningMulti').hide();
        $('#updatemultirec').hide();
        $('#CMSaveSuccess').hide();
        $('#CMSaveWarning').hide();
        $('#MSSaveSuccess').hide();
        $('#MSSaveWarning').hide();
        $('#xlf').val('');
        $('#xlfMAI').val('');
        $("#vknsubRI").hide("fast");
        $("#accgrpRI").hide();
        $("#vknsubAI").hide("fast");
        $("#accgrpAI").hide();
        $("#newaccaddAI").hide();
        $scope.sparam = "";
        $scope.sparamlast = "";
        $scope.SelectedSParam = "";
        $scope.sparamType = "";
        $scope.muskodresponse = "";
        $scope.satkodresponse = "";
        $scope.bpidkodresponse = "";
        $scope.printArr = [];
        $scope.printLine = [];
        $scope.printLineBuffer = [];
        $scope.printText = [];
        $scope.printTextBuffer = [];
        $scope.rpselectedAntar = "";
        $scope.rpselectedAntar2 = "";
        $scope.rpselectedErdat = "";
        $scope.rpselectedErdat2 = "";
        $scope.exselectedBudat = "";
        $scope.exselectedBudat2 = "";
        $scope.caricektoplam = "";
    }
    $scope.refreshAIDetail = function() {
        $scope.accnameAI = "";
        $scope.accsurnameAI = "";
        $scope.acctelAI = "";
        $scope.accfaxAI = "";
        $scope.accemailAI = "";
        $scope.selectedPafkt = "99";
        $scope.selectedPaftx = angular.element($("#babs")).scope().dil[349]
    }
    $scope.setbyamo = function(mstcd2, byamo) {
        var responsedata = JSON.parse(JSON.stringify($scope.babsdecreport));
        for (var i in responsedata) {
            if (responsedata[i].stcd2 == mstcd2) {
                byamo = byamo.replace(/\./g, '');
                byamo = byamo.replace(/\,/g, '.');
                byamo = $filter('currency')(byamo);
                byamo = byamo.replace('TL', '');
                byamo = byamo.replace(/\s/g, '');
                $scope.babsdecreport[i].byamo = byamo;
                $scope.babsdecreport[i].amost = true;
                break;
            }
        }
    }
    $scope.setbydcn = function(mstcd2, bydcn) {
        var responsedata = JSON.parse(JSON.stringify($scope.babsdecreport));
        for (var i in responsedata) {
            if (responsedata[i].stcd2 == mstcd2) {
                $scope.babsdecreport[i].bydcn = bydcn;
                $scope.babsdecreport[i].amost = true;
                break;
            }
        }
    }
    $scope.setansnt = function(ansnt) {

        ansnt = ansnt.replace(/\./g, '');
        ansnt = ansnt.replace(/\,/g, '.');
        ansnt = $filter('currency')(ansnt);
        ansnt = ansnt.replace('TL', '');
        ansnt = ansnt.replace(/\s/g, '');
        return ansnt;
    }
    $scope.createdecreport = function(cdrstat) {
        $scope.beyanmodaltext = angular.element($("#babs")).scope().sdil[38];
        $scope.beyanmodalclass = "fa fa-spinner fa-pulse";
        var dcrline = "";
        var responsedata = JSON.parse(JSON.stringify($scope.babsdecreport));
        var lv_byamo = ""
        for (var i in responsedata) {
            lv_byamo = String(responsedata[i].byamo);
            if ($scope.babsdecreport[i].amost) {
                $scope.babsdecreport[i].amost = false;
                dcrline += responsedata[i].stcd2 + "*-*" + responsedata[i].statu + "*-*" + responsedata[i].name1 + "*-*" + responsedata[i].stcd1 + "*-*" + responsedata[i].land1 + "*-*" + responsedata[i].waers + "*-*" + responsedata[i].mtamo + "*-*" + responsedata[i].mtdcn + "*-*" + responsedata[i].mramo + "*-*" + responsedata[i].mrdcn + "*-*" + responsedata[i].beamo + "*-*" + responsedata[i].bedcn + "*-*" + lv_byamo.replace(/\s/g, '').replace(/\./g, '').replace(/\,/g, '.') + "*-*" + responsedata[i].bydcn;
                dcrline += '*+*';
            }
        }
        if (dcrline != "" || (dcrline == "" && cdrstat == '4')) {
            $http({
                url: 'a002.htm?request=createdecreport&baorbs=' + lv_mtype,
                method: "POST",
                data: $.param({
                    'mstat': cdrstat,
                    'dcrline': dcrline,
                    'sirkod': $scope.selectedBukrs,
                    'maliay': getMonthNumber($scope.selectedmonth),
                    'maliyil': $scope.selectedyear
                }),
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                },
                timeout: canceller.promise
            }).then(function(response) {

                if (cdrstat == '3') {
                    $scope.beyanmodaltext = angular.element($("#babs")).scope().sdil[39];

                    $scope.beyanmodalclass = "fa fa-check green";
                } else if (cdrstat == '4') {

                    $scope.beyanmodaltext = angular.element($("#babs")).scope().sdil[40]
                    $scope.beyanmodalclass = "fa fa-check green";
                    $('#babsdec-rapor').addClass('disabled');
                    $('#babsdec-taslak').addClass('disabled');
                }
                dcrline = "";
            }, function(response) {}).catch(function(response) {
                console.error('Error :', response.status, response.data);
            });
        } else {
            $scope.beyanmodaltext = angular.element($("#babs")).scope().sdil[41];
            $scope.beyanmodalclass = "fa fa-exclamation-circle yellow";
        }
    }
    $scope.butxtRequest = function() {
        $scope.sirkettxt = angular.element($("#babs")).scope().sdil[42] + " " + $scope.selectedButxt;
    }
    $scope.GetSelectedBukrs = function() {
        return $scope.selectedBukrs;
    }
    $scope.GetSelectedUser = function() {
        return $scope.selectedUser;
    }
    $scope.setSDefineButxt = function(bukrs, butxt) {
        $scope.sDefineBukrs = bukrs;
        $scope.sDefineButxt = butxt;
    }
    $scope.setSButxt = function(bukrs, butxt) {
        $scope.selectedBukrs = bukrs;
        $scope.selectedButxt = butxt;
        $scope.userSettingsRequest();
        $scope.getAllUsers();
        $scope.refreshAIDetail();
        $scope.changeMailSettingsDrpdwn();
    }
    $scope.setSUsers = function(uname, uname2) {
        $scope.selectedUser = uname;
        $scope.selectedUserText = uname2;
        $scope.getDashboardData();
    }
    $scope.setSUsersNum = function(uname, uname2) {
        $scope.selectedNumUser = uname;
        $scope.selectedNumUserText = uname2;
    }
    $scope.changeMailSettingsDrpdwn = function(statu) {
        $http({
            url: 'a002.htm?request=getmailsettings',
            method: "POST",
            data: $.param({
                'sirkod': $scope.selectedBukrs,
                'gmtype': $scope.selectedGmtype,
                'gmlang': $scope.selectedGmlan
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            $scope.mailsettingresponse = response.data;
            $scope.MShbgclr = $scope.mailsettingresponse[0][0].hbgclr;
            if (isNotEmpty($scope.MShbgclr)) {
                hbgclr = $scope.MShbgclr;
            }
            $scope.SThbgclr = "{'background-color':'#" + $scope.MShbgclr + "'}";
            $scope.MScbgclr = $scope.mailsettingresponse[0][0].cbgclr;
            if (isNotEmpty($scope.MScbgclr)) {
                cbgclr = $scope.MScbgclr;
            }
            $scope.STcbgclr = "{'background-color':'#" + $scope.MScbgclr + "'}";
            $scope.MSbrdclr = $scope.mailsettingresponse[0][0].brdclr;
            if (isNotEmpty($scope.MSbrdclr)) {
                brdclr = $scope.MSbrdclr;
            }
            $scope.STbrdclr = "{'background-color':'#" + $scope.MShbgclr + "'}";
            $('#changemailsettrings').hide('fast');
            $('#MSSaveSuccess').hide('fast');
            $('#MSSaveWarning').hide('fast');
            $scope.blogo = $scope.mailsettingresponse[0][0].blogo;
            $scope.slogo = $scope.mailsettingresponse[0][0].slogo;
            $scope.MSmctext = $scope.mailsettingresponse[0][0].mctext;
            $scope.MSmctext_recall = $scope.mailsettingresponse[0][0].mctext_recall;
            $scope.MSemlogo = $scope.mailsettingresponse[0][0].emlogo;
            $scope.MSfblogo = $scope.mailsettingresponse[0][0].fblogo;
            $scope.MStwlogo = $scope.mailsettingresponse[0][0].twlogo;
            $scope.MSlnlogo = $scope.mailsettingresponse[0][0].lnlogo;
            $scope.MSfblink = $scope.mailsettingresponse[0][0].fblink;
            $scope.MStwlink = $scope.mailsettingresponse[0][0].twlink;
            $scope.MSlnlink = $scope.mailsettingresponse[0][0].lnlink;

            $scope.selectedGmltxt = $scope.mailsettingresponse[0][0].gmltext;
            $scope.selectedGmlan = $scope.mailsettingresponse[0][0].gmlang;
            $scope.selectedGmtype = $scope.mailsettingresponse[0][0].gmtype
            $scope.selectedGmtext = $scope.mailsettingresponse[0][0].gmtext
            $scope.gmlanresponse = $scope.mailsettingresponse[1];
            $scope.gmtyperesponse = $scope.mailsettingresponse[2];
            if ($scope.gmlanresponse.length > 1) {
                $('#cmGmlang').show();
                $('#mailtable1').hide();
                $('#mailtable2').show();
            } else {
                $('#cmGmlang').hide();
                $('#mailtable1').show();
                $('#mailtable2').hide();
            }
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }
    $scope.setSGmlan = function(mlangu, mltext) {
        $scope.selectedGmltxt = mltext;
        $scope.selectedGmlan = mlangu;
        $scope.changeMailSettingsDrpdwn();
    }
    $scope.setSGmtype = function(mtype, mtext) {
        $scope.selectedGmtype = mtype;
        $scope.selectedGmtext = mtext;
        $scope.changeMailSettingsDrpdwn();
    }
    $scope.userbutxtrequest = function() {
        $http({
            url: 'a002.htm?request=userbutxtrequest',
            method: "POST",
            data: $.param({}),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            $scope.userbutxtresponse = response.data;
            $scope.babsBukrs = $scope.userbutxtresponse[0].bukrs;
            $scope.selectedBukrs = $scope.userbutxtresponse[0].bukrs;
            $scope.selectedButxt = $scope.userbutxtresponse[0].butxt;
            $scope.setSButxt($scope.selectedBukrs, $scope.selectedButxt);
            if ($scope.userbutxtresponse.length > 1) {
                $('#cmButxt').show();
                $('#riButxt').show();
                $('#MRIButxt').show();
                $('#MAIButxt').show();
                $('#saiButxt').show();
                $scope.umButxt = true;
            } else {
                $('.csBukrs').hide();
            }
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
        $http({
            url: 'a002.htm?request=userdefinebutxtrequest',
            method: "POST",
            data: $.param({}),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            $scope.userdefinebutxtresponse = response.data;
            $scope.sDefineBukrs = $scope.userdefinebutxtresponse[0].bukrs;
            $scope.sDefineButxt = $scope.userdefinebutxtresponse[0].butxt;
            if ($scope.userdefinebutxtresponse.length > 1) {
                $('#udButxt').show();
            } else {
                $('#udButxt').hide();
            }
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }
    $scope.userbutxtrequest();
    $scope.changemailcontent = function() {
        $('#MCSaveSuccess').hide();
        $('#MCSaveWarning').hide();
        var emlogo = $scope.MSemlogo;
        var fblink = $scope.MSfblink;
        var twlink = $scope.MStwlink;
        var lnlink = $scope.MSlnlink;
        var mctext = $scope.MSmctext;
        var mctext_recall = $scope.MSmctext_recall;
        $http({
            url: 'a002.htm?request=changemailcontent',
            method: "POST",
            data: $.param({
                'emlogo': emlogo,
                'fblink': fblink,
                'twlink': twlink,
                'lnlink': lnlink,
                'mctext': convertCharCode(mctext),
                'mctext_recall': convertCharCode(mctext_recall),
                'sirkod': $scope.selectedBukrs,
                'gmtype': $scope.selectedGmtype,
                'gmlang': $scope.selectedGmlan
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            var responsedata = response.data.replace(/\s/g, '');
            if (responsedata == '0') {
                $('#MCSaveSuccess').show('fast');
                $scope.MCSaveMessage = angular.element($("#babs")).scope().sdil[43];
                $scope.MSemlogo = $('#mslogourl').val();
                $scope.MSmctext = $('#msmailcontenttext').val();
                $scope.MSmctext_recall = $('#msmailcontenttext_recall').val();

            } else {
                $('#MCSaveWarning').show('fast');

                $scope.MCSaveMessage = angular.element($("#babs")).scope().sdil[44];
            }
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }
    $scope.changemailsettings = function() {
        $('#MSSaveSuccess').hide();
        $('#MSSaveWarning').hide();
        $http({
            url: 'a002.htm?request=changemailsettings',
            method: "POST",
            data: $.param({
                'hbgclr': hbgclr,
                'cbgclr': cbgclr,
                'brdclr': brdrclr,
                'sirkod': $scope.selectedBukrs,
                'gmtype': $scope.selectedGmtype,
                'gmlang': $scope.selectedGmlan
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            var responsedata = response.data.replace(/\s/g, '');
            if (responsedata == '0') {
                $('#MSSaveSuccess').show('fast');
                $scope.MSSaveMessage = angular.element($("#babs")).scope().sdil[43];
            } else {
                $('#MSSaveWarning').show('fast');
                $scope.MSSaveMessage = angular.element($("#babs")).scope().sdil[44];
            }
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }
    $scope.changethemesettings = function() {
        var lv_clopt = $("input:radio[name=clopt]:checked").val();
        $('#CMSaveSuccess').hide();
        $('#CMSaveWarning').hide();
        $http({
            url: 'a002.htm?request=changethemesettings',
            method: "POST",
            data: $.param({
                'clopt': lv_clopt
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {

            var responsedata = response.data.replace(/\s/g, '');
            if (responsedata == '0') {
                $('#CMSaveSuccess').show('fast');
                $scope.CMSaveMessage = angular.element($("#babs")).scope().sdil[43];
            } else {
                $('#CMSaveWarning').show('fast');
                $scope.CMSaveMessage = angular.element($("#babs")).scope().sdil[44];
            }
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }
    $scope.updatemultirecint = function() {
        $('#RISaveSuccessMulti').hide();
        $('#RISaveWarningMulti').hide();
        var xlsjson = $('.xlsout').html();
        var lv_wcnt = 0;
        $http({
            url: 'a002.htm?request=updatemultirecint',
            method: "POST",
            data: $.param({
                'irpuva': xlsjson,
                'sirkod': $scope.selectedBukrs
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            $scope.multirecresponse = response.data;
            var responsedata = JSON.parse(JSON.stringify(response.data));
            for (var i in responsedata) {
                if ($scope.multirecresponse[i].subrc != "0") {
                    lv_wcnt += 1;
                }
            }
            if (lv_wcnt == 0) {
                $('#RISaveSuccessMulti').show("fast");
                $scope.RISaveMessageMulti = angular.element($("#babs")).scope().sdil[43];
            } else {
                $('#RISaveWarningMulti').show("fast");
                $scope.RISaveMessageMulti = angular.element($("#babs")).scope().sdil[44];
            }
            lv_wcnt = 0;
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }
    $scope.updatemultiaccint = function() {
        $('#updatemultiacc').hide("fast");
        $('#AISaveSuccessMulti').hide();
        $('#AISaveWarningMulti').hide();
        $('#xlfMAI').val("");
        var xlsjson = $('.xlsout').html();
        var lv_wcnt = 0;
        $http({
            url: 'a002.htm?request=updatemultiaccint',
            method: "POST",
            data: $.param({
                'irpuva': convertCharCode(xlsjson),
                'sirkod': $scope.selectedBukrs
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            $scope.multiaccresponse = response.data;
            var responsedata = JSON.parse(JSON.stringify(response.data));
            for (var i in responsedata) {
                if ($scope.multiaccresponse[i].subrc != "0") {
                    lv_wcnt += 1;
                }
            }
            if (lv_wcnt == 0) {
                $('#AISaveSuccessMulti').show("fast");
                $scope.AISaveMessageMulti = angular.element($("#babs")).scope().sdil[47];
            } else {
                $('#AISaveWarningMulti').show("fast");
                $scope.AISaveMessageMulti = angular.element($("#babs")).scope().sdil[88] + " " + angular.element($("#babs")).scope().sdil[89];
            }
            lv_wcnt = 0;
            xlsjson = "";
            $('.xlsout').html("");
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }
    $scope.updaterecint = function() {
        $('#RISaveSuccess').hide();
        $('#RISaveWarning').hide();
        lv_sparam = $scope.sparam;
        var lv_sparamtype = "";
        if (sparamType == "MUS") {
            lv_sparamtype = "kunnr";
        } else if (sparamType == "ABN") {

            lv_sparamtype = "partner"
        } else {
            lv_sparamtype = "lifnr"
        }
        $http({
            url: 'a002.htm?request=updaterecint',
            method: "POST",
            data: $.param({
                'acckod': lv_sparam,
                'acctype': lv_sparamtype,
                'baint': $scope.zzba_emp,
                'bsint': $scope.zzbs_emp,
                'acint': $scope.zzac_emp,
                'sirkod': $scope.selectedBukrs
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            var responsedata = response.data.replace(/\s/g, '');
            if (responsedata == '0') {
                $('#RISaveSuccess').show('fast');
                $scope.RISaveSuccess = angular.element($("#babs")).scope().sdil[43]
            } else {
                $('#RISaveWarning').show('fast');
                $scope.RISaveWarning = angular.element($("#babs")).scope().sdil[44]
            }
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }
    //iş alanı ve sektor
    $scope.getWorkArea = function() {
        $http({
            url: 'a002.htm?request=getworkarea',
            method: "POST",
            data: $.param({
                userspras: $scope.userspras
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            //iş alanı
            var responsedataGSBER = response.data.GSBER;
            if (responsedataGSBER.length <= 0) {
                cariBusinessArea_views = false;
            } else {
                cariBusinessArea_views = true;
                $scope.workarea = responsedataGSBER;
            }
            //sektor
            $scope.sectorListe = [];
            var responsedataBRSCH = response.data.BRSCH;
            if (responsedataBRSCH.length <= 0) {
            } else {
                for (x in responsedataBRSCH) {
                    var item = {
                        'ddtext': responsedataBRSCH[x].ddtext,
                        'ddvalue': responsedataBRSCH[x].ddvalue,
                        'show': 0
                    }
                    $scope.sectorListe.push(item)
                }
            }
            //iletişim
            var responsedataCONTACT = response.data.CONTACT;
            if (responsedataCONTACT.length <= 0) {
            } else {
                cariBusinessArea_views = true;
                $scope.contactList = responsedataCONTACT;
                $scope.selecdContact.text = $scope.contactList[0].ddtext;
                $scope.selecdContact.value = $scope.contactList[0].ddvalue;
            }
            //abobe kalemleris
            var responsedataSUBFL = response.data.SUBFL;
            if (responsedataSUBFL.length <= 0) {
            } else {
                for (k in responsedataSUBFL) {
                    var item = {
                        'ddtext': responsedataSUBFL[k].ddtext,
                        'ddvalue': responsedataSUBFL[k].ddvalue,
                        'show': 0
                    }
                    $scope.SubitemListe.push(item)
                }
            }
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }
    $scope.setWorkArea("Tümü", "");
    $scope.changeparamtype = function(accno, acctype, acctext) {
        $scope.sparam = accno;
        sparamType = acctype;
        $scope.selectedSParam = sparamType;
        $scope.selectedSParamText = acctext;
        $scope.selectedSParamText = acctext;
        $scope.sparamAccSearch();
        $("#vknsubRI").hide("fast");
        $("#vknsubAI").hide("fast");
        $("#newaccaddAI").hide("fast");
    }
    $scope.refreshAccgrp = function() {
        $("#accgrpRI").hide("fast");
        $("#vknsubRI").hide("fast");
        $("#accgrpAI").hide("fast");
        $("#vknsubAI").hide("fast");
        $("#newaccaddAI").hide("fast");
        $('#RISaveSuccess').hide("fast");
        $('#RISaveWarning').hide("fast");
    }
    $scope.sparamAccSearch = function() {
        $('#RISaveSuccess').hide("fast");
        $('#RISaveWarning').hide("fast");
        $("#newaccaddAI").hide("fast");
        var lv_sparamtype = "";
        var lv_sparam = $scope.sparam;
        if (sparamType == "MUS" || sparamType == "SAT" || sparamType == "ABN" || sparamType == "BPID") {
            switch (sparamType) {
                case "MUS":
                    lv_sparamtype = "kunnr";
                    break;
                case "SAT":
                    lv_sparamtype = "lifnr";
                    break;
                case "ABN":
                    lv_sparamtype = "partner";
                    break;
                case "BPID":
                    lv_sparamtype = "BPID";
                    break;
            }
            $http({
                url: 'a002.htm?request=sparamaccsearch',
                method: "POST",
                data: $.param({
                    'acckod': lv_sparam,
                    'acctype': lv_sparamtype,
                    'sirkod': $scope.selectedBukrs
                }),
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                },
                timeout: canceller.promise
            }).then(function(response) {
                $scope.accintjson = response.data;
                $scope.zzba_emp = $scope.accintjson[0][0].baint;
                $scope.zzbs_emp = $scope.accintjson[0][0].bsint;
                $scope.zzac_emp = $scope.accintjson[0][0].acint;
                $scope.zzac_nam = $scope.accintjson[0][0].acnam;
                $scope.accpersresponse = $scope.accintjson[1];
                if (isNotEmpty($scope.zzac_nam)) {
                    $("#accgrpRI").slideDown();
                    $("#accgrpAI").slideDown();
                }
            }, function(response) {}).catch(function(response) {
                console.error('Error :', response.status, response.data);
            });
        } else {
            $http({
                url: 'a002.htm?request=sparamvknsearch',
                method: "POST",
                data: $.param({
                    'acckod': lv_sparam,
                    'sirkod': $scope.selectedBukrs
                }),
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                },
                timeout: canceller.promise
            }).then(function(response) {
                $scope.vknacclist = response.data;
                if (isNotEmpty($scope.vknacclist[0].accno)) {
                    $("#vknsubRI").slideDown();
                    $("#vknsubAI").slideDown();
                }
            }, function(response) {}).catch(function(response) {
                console.error('Error :', response.status, response.data);
            });
        }
    }
    $scope.searchkodSearch = function() {
        if (sparamType == "MUS" || sparamType == "SAT" || sparamType == "ABN" || sparamType == "BPIDVKN" || sparamType == "BPID") {
            $('#accIntDiv').hide("fast");
            $('#recIntDiv').hide("fast");
            $('#accIntSearch').show("fast");
            $('#recIntSearch').show("fast");
            $('#AIBack').show("fast");
            $('#RIBack').show("fast");
            $('#acc-search-form').css("display", "block");
            $('.nav-tabs a[href="#acc-search-detail"]').show().tab('show');
            $('#rec-search-form').css("display", "block");
            $('.nav-tabs a[href="#rec-search-detail"]').show().tab('show');
        }
    }
    $scope.searchkodRequest = function() {
        $('.nav-tabs a[href="#acc-search-response"]').show().tab('show');
        $('.nav-tabs a[href="#rec-search-response"]').show().tab('show');
        switch (sparamType) {
            case "MUS":
                $scope.muskodSearchRequest();
                break;
            case "SAT":
                $scope.satkodSearchRequest();
                break;
            case "ABN":
                $scope.abnkodSearchRequest();
            case "VKN":
                $scope.abnkodSearchRequest();
                break;
            case "BPID":
                $scope.bpidkodSearchRequest();
                break;
        }
    }
    $scope.setSparamAccno = function(accno) {
        $scope.sparam = accno;
        $('#accIntDiv').show();
        $('#recIntDiv').show();
        $('#accIntSearch').hide();
        $('#recIntSearch').hide();
        $('#AIBack').hide();
        $('#RIBack').hide();
    }
    $scope.userSettingsRequest = function() {
        $http({
            url: 'a002.htm?request=getusersettings',
            method: "POST",
            data: $.param({
                'sirkod': $scope.selectedBukrs
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            $scope.usersettings = [];
            $scope.usersettings.push(response.data[0]);
            $scope.dil = $scope.sdil = [];
            $scope.dil = response.data[0].dil;
            $scope.sdil = response.data[0].sdil;
            $scope.csbaorbstxt = $scope.dil[43];
            if ($scope.ekranDasboardBABS != "X") {
                $scope.csbaorbs = 'MC';
                $scope.csbaorbstxt = $scope.dil[43]
            }
            $scope.userspras = $scope.usersettings[0].spras;
            $scope.movestatus = [{
                    'ddtext': angular.element($("#babs")).scope().sdil[125],
                    'ddvalue': '01'
                },
                {
                    'ddtext': angular.element($("#babs")).scope().sdil[126],
                    'ddvalue': '02'
                }
            ];
            $scope.setMoveStatus(angular.element($("#babs")).scope().sdil[125], '01');
            if ($scope.userspras == 'TR') {
                $.datepicker.setDefaults($.datepicker.regional["tr"]);
            } else if ($scope.userspras == 'EN') {
                $.datepicker.setDefaults($.datepicker.regional["en"]);
            } else {
                $.datepicker.setDefaults($.datepicker.regional["de"]);
            }
            $.datepicker.setDefaults({
                dateFormat: 'dd.mm.yy'
            });
            $scope.ekranDasboardDenetim = response.data[5][0]["denetim"];
            $scope.ekranDasboardBPID = response.data[5][0]["BPID"];
            $scope.ekranDasboardBABS = response.data[5][0]["babs"];
            $scope.faturaPaylasimIzni = response.data[5][0]["fatura"];
            if ($scope.ekranDasboardBABS != "X") {
                $scope.csbaorbs = 'MC';
                $scope.csbaorbstxt = $scope.dil[43]
            }
            $scope.selectedNumUser = $scope.selectedUser = response.data[0].uname;
            $scope.selectedNumUserText = $scope.selectedUserText = response.data[0].uname;
            $scope.extrePaylasimIzni = response.data[0].extrx;
            $scope.getDashboardData();
            if ($scope.usersettings[0].autyp == 2 && $scope.userspras != 'TR') {
                $scope.setSUsers('', 'All Users');
                $scope.setSUsersNum('', 'All Users');
            } else if ($scope.usersettings[0].autyp == 2) {
                $scope.setSUsers('', 'Tüm Kullanıcılar');
                $scope.setSUsersNum('', 'Tüm Kullanıcılar');
            }
            $scope.ekstreCust = response.data[1].CUSTEKSTRE;
            $scope.ekstreVend = response.data[1].VENDEKSTRE;
            $scope.CUSTODK = response.data[2].ODK.CUST;
            $scope.VENDODK = response.data[2].ODK.VEND;
            $scope.cariVEND = response.data[3].CARIEKRAN.VEND;
            $scope.cariCUST = response.data[3].CARIEKRAN.CUST;
            $scope.CariEkranParaCust = response.data[4].CARIEKRANPARA.CUST;
            $scope.CariEkranParaVend = response.data[4].CARIEKRANPARA.VEND;
            var d = new Date();
            var m = d.getMonth();
            if (m == 0) {
                m = 11;
                y -= 1;
                $scope.currentYearForJan = true;
            } else {
                m -= 1;
                $scope.currentYearForJan = false;
            }
            m = getMonthName(m);
            $scope.selectedmonth = m;
            $scope.smonth = m;
            $scope.getWorkArea();
        },function(response) {}).catch(function(response) {
           console.error('Error :', response.status, response.data);
        });
    }
    $scope.getAllUsers = function() {
        $http({
            url: 'a002.htm?request=getallusers',
            method: "POST",
            data: $.param({
                'sirkod': $scope.selectedBukrs
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            $scope.users = response.data[0];
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }
    $scope.setusersettings = function() {
        $('#USSaveSuccess').hide();
        $('#USSaveWarning').hide();
        if (isNotEmpty($scope.usersettings[0].ename) && isNotEmpty($scope.usersettings[0].telno) && isNotEmpty($scope.usersettings[0].email)) {
            $http({
                url: 'a002.htm?request=setusersettings',
                method: "POST",
                data: $.param({
                    'faxno': $scope.usersettings[0].faxno,
                    'ename': $scope.usersettings[0].ename,
                    'telno': $scope.usersettings[0].telno,
                    'email': $scope.usersettings[0].email,
                    'spras': $scope.usersettings[0].spras,
                    'sirkod': $scope.selectedBukrs
                }),
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                },
                timeout: canceller.promise
            }).then(function(response) {
                var responsedata = response.data.replace(/\s/g, '');
                if (responsedata == '0') {
                    $scope.USSaveSuccess = angular.element($("#babs")).scope().sdil[43]
                    $('#USSaveSuccess').show('fast');
                } else {
                    $scope.USSaveWarning = angular.element($("#babs")).scope().sdil[44]
                    $('#USSaveWarning').show('fast');
                }
                $scope.userSettingsRequest();
            }, function(response) {}).catch(function(response) {
                console.error('Error :', response.status, response.data);
            });
        } else {
            $scope.USSaveWarning = angular.element($("#babs")).scope().sdil[48]
            $('#USSaveWarning').show('fast');
        }
    }
    $scope.setnewuser = function() {
        $('#UDSaveSuccess').hide();
        $('#UDSaveWarning').hide();
        if (isNotEmpty($scope.usernameUD) && isNotEmpty($scope.enameUD) && isNotEmpty($scope.telnoUD) && isNotEmpty($scope.emailUD)) {
            $http({
                url: 'a002.htm?request=setnewuser',
                method: "POST",
                data: $.param({
                    'uname': $scope.usernameUD,
                    'autyp': $scope.sAutypeVal,
                    'faxno': $scope.faxnoUD,
                    'ename': $scope.enameUD,
                    'telno': $scope.telnoUD,
                    'email': $scope.emailUD,
                    'sirkod': $scope.sDefineBukrs
                }),
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                },
                timeout: canceller.promise
            }).then(function(response) {
                var responsedata = response.data.replace(/\s/g, '');
                if (responsedata == '0') {
                    $scope.USSaveSuccess = angular.element($("#babs")).scope().sdil[49]
                    $('#UDSaveSuccess').show('fast');
                } else if (responsedata == '5') {
                    $scope.USSaveSuccess = angular.element($("#babs")).scope().sdil[50]
                    $('#UDSaveSuccess').show('fast');
                } else {
                    $scope.USSaveWarning = angular.element($("#babs")).scope().sdil[51]
                    $('#UDSaveWarning').show('fast');
                }
            }, function(response) {}).catch(function(response) {
                console.error('Error :', response.status, response.data);
            });
        } else {
            $scope.USSaveWarning = 'Tüm Zorunlu Alanları Doldurmalısınız.';
            $('#UDSaveWarning').show('fast');
        }
    }
    $scope.AIBtnDelete = function(lv_parnr) {
        $http({
            url: 'a002.htm?request=deletenewAI',
            method: "POST",
            data: $.param({
                'parnr': lv_parnr
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            var responsedata = response.data.replace(/\s/g, '');
            if (responsedata == '0') {
                $scope.sparamAccSearch();
            }
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }
    $scope.addnewAIBtnUpdate = function() {
        if (isNotEmpty($scope.accnameAI) && isNotEmpty($scope.accsurnameAI) && isNotEmpty($scope.accemailAI) && isNotEmpty($scope.selectedPaftx)) {
            $('#AISaveWarningNew').hide('fast');
            $('#AISaveSuccessNew').hide('fast');
            var responsedata = JSON.parse(JSON.stringify($scope.aidetail));
            var lv_parnr = responsedata[0].parnr;
            var lv_sparamtype = "partner";

            if (sparamType == "MUS") {
                lv_sparamtype = "kunnr"
            } else if (sparamType == "SAT") {
                lv_sparamtype = "lifnr"
            }
            $http({
                url: 'a002.htm?request=updatenewAI',
                method: "POST",
                data: $.param({
                    'parnr': lv_parnr,
                    'accno': $scope.sparam,
                    'acctype': lv_sparamtype,
                    'sirkod': $scope.selectedBukrs,
                    'name1': convertCharCode($scope.accnameAI),
                    'namev': convertCharCode($scope.accsurnameAI),
                    'telnr': $scope.acctelAI,
                    'faxnr': $scope.accfaxAI,
                    'email': $scope.accemailAI,
                    'pafkt': $scope.selectedPafkt
                }),
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                },
                timeout: canceller.promise
            }).then(function(response) {
                var responsedata = response.data.replace(/\s/g, '');
                if (responsedata == '0') {
                    $scope.AISaveSuccessNew = angular.element($("#babs")).scope().sdil[53]
                    $('#AISaveSuccessNew').show('fast');
                } else {
                    $scope.AISaveWarningNew = angular.element($("#babs")).scope().sdil[54]
                    $('#AISaveWarningNew').show('fast');
                }
            }, function(response) {}).catch(function(response) {
                console.error('Error :', response.status, response.data);
            });
        } else {
            $('#AISaveWarningNew').hide('fast');
            $scope.AISaveWarningNew = angular.element($("#babs")).scope().sdil[48];
            $('#AISaveWarningNew').show('fast');
        }
    }
    $scope.addnewAIBtnSave = function() {
        if (isNotEmpty($scope.accnameAI) && isNotEmpty($scope.accsurnameAI) && isNotEmpty($scope.accemailAI) && isNotEmpty($scope.selectedPaftx)) {
            $('#AISaveWarningNew').hide('fast');
            $('#AISaveSuccessNew').hide('fast');
            var lv_sparamtype = "partner";
            if (sparamType == "MUS") {
                lv_sparamtype = "kunnr"
            } else if (sparamType == "SAT") {
                lv_sparamtype = "lifnr"
            } else if (sparamType == "BPID") {
                lv_sparamtype = "BPID"
            }
            $http({
                url: 'a002.htm?request=addnewAI',
                method: "POST",
                data: $.param({
                    'accno': $scope.sparam,
                    'sirkod': $scope.selectedBukrs,
                    'acctype': lv_sparamtype,
                    'name1': convertCharCode($scope.accnameAI),
                    'namev': convertCharCode($scope.accsurnameAI),
                    'telnr': $scope.acctelAI,
                    'faxnr': $scope.accfaxAI,
                    'email': $scope.accemailAI,
                    'pafkt': $scope.selectedPafkt
                }),
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                },
                timeout: canceller.promise
            }).then(function(response) {
                var responsedata = response.data.replace(/\s/g, '');
                if (responsedata == '0') {
                    $scope.AISaveSuccessNew = angular.element($("#babs")).scope().sdil[55]
                    $('#AISaveSuccessNew').show('fast');
                } else {
                    $scope.AISaveWarningNew = angular.element($("#babs")).scope().sdil[56]
                    $('#AISaveWarningNew').show('fast');
                }
            }, function(response) {}).catch(function(response) {
                console.error('Error :', response.status, response.data);
            });
        } else {
            $('#AISaveWarningNew').hide('fast');
            $scope.AISaveWarningNew = angular.element($("#babs")).scope().sdil[48];
            $('#AISaveWarningNew').show('fast');
        }
    }
    $scope.changeAI = function(lv_parnr) {
        $("#accgrpAI").hide();
        $("#addnewAIBtnSave").hide();
        $("#addnewAIBtnUpdate").show();
        $("#addnewAIBtnDelete").show();
        $("#newaccaddAI").slideDown();
        $http({
            url: 'a002.htm?request=viewAIdetail',
            method: "POST",
            data: $.param({
                'parnr': lv_parnr
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            $scope.aidetail = response.data;
            var responsedata = JSON.parse(JSON.stringify($scope.aidetail));
            $scope.accnameAI = responsedata[0].name1;
            $scope.accsurnameAI = responsedata[0].namev;
            $scope.acctelAI = responsedata[0].telnr;
            $scope.accfaxAI = responsedata[0].faxnr;
            $scope.accemailAI = responsedata[0].email;
            $scope.selectedPafkt = responsedata[0].pafkt;
            $scope.selectedPaftx = responsedata[0].paftx;
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }
    $scope.chboxSelectAll = function(chstatu) {
        var responsedata = JSON.parse(JSON.stringify($scope.cariresponse));
        for (var i in responsedata) {
            $scope.cariresponse[i].ndkunnr[0].chbox = chstatu;
        }
    }
    $scope.chboxSelect = function(accno, chstatu) {
        var lv_schcount = 0;
        var responsedata = JSON.parse(JSON.stringify($scope.cariresponse));
        for (var i in responsedata) {
            if ($scope.cariresponse[i].ndkunnr[0].accno == accno) {
                $scope.cariresponse[i].ndkunnr[0].chbox = !chstatu;
                if ($scope.cariresponse[i].ndkunnr[0].chbox == false) {
                    $scope.chboxstatus = false;
                }
            }
            if ($scope.cariresponse[i].ndkunnr[0].chbox == false) {
                lv_schcount = lv_schcount + 1;
            }
        }
        if (!chstatu == false) {
            $scope.chboxstatus = false;
        } else if (lv_schcount == 0) {
            $scope.chboxstatus = true;
        }
    }
    $scope.modalanimate = function(elem) {
        $('.modal-body').css('overflow', 'hidden');
        $(elem).show();
        $(elem).css("margin-top", "-100px");
        $(elem).css("opacity", "0");
        $(elem).animate({
            "margin-top": "0",
            "opacity": "1",
        }, 250, function() {
            $(elem).css("opacity", "1");
            if (isbabsbeyanreport) {
                $('.modal-body').css('overflow', 'visible');
            } else {
                $('.modal-body').css('overflow', 'hidden');
            }
        });
    }
    $scope.multiPrintRequest = function(arr, printtype) {
        $scope.newprint = false;
        $scope.printArr = [];
        $scope.printType = printtype;
        if ($scope.printType == 'babs') {
            var responsedata = JSON.parse(JSON.stringify($scope.babsresponse));
        } else {
            var responsedata = JSON.parse(JSON.stringify($scope.cariresponse));
        }
        $scope.printTextBuffer = "";
        $scope.printTextBuffer2 = "";
        $scope.printText = "";
        $scope.printLineBuffer = "";
        $scope.printLine = [];
        if ($scope.printType == 'babs') {
            $http({
                url: 'a002.htm?request=babsprintrequest&baorbs=' + lv_mtype,
                method: "POST",
                data: $.param({
                    'sirkod': $scope.selectedBukrs
                }),
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                },
                timeout: canceller.promise
            }).then(function(response) {
                $scope.printTextBuffer = response.data[1];
                $scope.printTextBuffer2 = response.data[2];
                $scope.printLineBuffer = response.data[0];
                for (var j = 0; j < arr.length; j++) {

                    for (var i in responsedata) {
                        var babsvkn = arr[j];
                        babsvkn = babsvkn.replace(/\s/g, '');
                        if ($scope.babsresponse[i].vkn == babsvkn) {
                            if ($scope.babsresponse[i].ulke == 'TR') {
                                $scope.printLine.texts = $scope.printTextBuffer;
                            } else {
                                $scope.printLine.texts = $scope.printTextBuffer2;
                            }
                            $scope.printLine.land1 = $scope.babsresponse[i].ulke;
                            $scope.printLine.stcd1 = $scope.babsresponse[i].vergidaire;
                            $scope.printLine.vkn = $scope.babsresponse[i].vkn;
                            $scope.printLine.accnm = $scope.babsresponse[i].ad;
                            $scope.printLine.formn = $scope.babsresponse[i].formn;
                            $scope.printLine.bstut = $scope.babsresponse[i].bstut;
                            $scope.printLine.pb = $scope.babsresponse[i].pb;
                            $scope.printLine.faturaadet = $scope.babsresponse[i].faturaadet;
                            $scope.printLine.date = maliyil + '-' + maliay;
                            $scope.printLine.telno = $scope.babsresponse[i].telno;
                            $scope.printLine.faxno = $scope.babsresponse[i].faxno;
                            $scope.printLine.dlogo = $scope.printLineBuffer.dlogo;
                            $scope.printLine.spimg = $scope.printLineBuffer.spimg;
                            $scope.printLine.adrc1 = $scope.printLineBuffer.adrc1;
                            $scope.printLine.wblnk = $scope.printLineBuffer.wblnk;
                            $scope.printLine.name1 = $scope.printLineBuffer.name1;
                            $scope.printLine.telnr = $scope.printLineBuffer.telnr;
                            $scope.printLine.faxnr = $scope.printLineBuffer.faxnr;
                            if (lv_mtype == '03') {
                                $scope.printLine.mtype = $scope.printLine.texts[106].textl;
                                $scope.printLine.buyorsale = "alış";
                            } else if (lv_mtype == '04') {
                                $scope.printLine.mtype = $scope.printLine.texts[105].textl;
                                $scope.printLine.buyorsale = "satış";
                            }
                            $scope.printArr.push($scope.printLine);
                            $scope.printLine = [];
                            break;
                        }
                    }
                }
                setTimeout(function() {
                    window.print();
                }, 500);
            }, function(response) {}).catch(function(response) {
                console.error('Error :', response.status, response.data);
            });
        } else if ($scope.printType == 'cari') {
            $http({
                url: 'a002.htm?request=cariprintrequest',
                method: "POST",
                data: $.param({
                    'sirkod': $scope.selectedBukrs
                }),
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                },
                timeout: canceller.promise
            }).then(function(response) {
                $scope.printTextBuffer = response.data[1];
                $scope.printTextBuffer2 = response.data[2];
                $scope.printLineBuffer = response.data[0];

                for (var i in responsedata) {
                    if ($scope.cariresponse[i].ndkunnr[0].chbox) {
                        $scope.cariresponse[i].ndkunnr[0].chbox = false;
                        if ($scope.cariresponse[i].land1 == 'TR') {
                            $scope.printLine.texts = $scope.printTextBuffer;
                        } else {
                            $scope.printLine.texts = $scope.printTextBuffer2;
                        }
                        $scope.printLine.land1 = $scope.cariresponse[i].land1;
                        $scope.printLine.stcd1 = $scope.cariresponse[i].stcd1;
                        $scope.printLine.stcd2 = $scope.cariresponse[i].stcd2;
                        $scope.printLine.accno = $scope.cariresponse[i].accno;
                        $scope.printLine.accnm = $scope.cariresponse[i].accnm;
                        $scope.printLine.formn = $scope.cariresponse[i].formn;
                        $scope.printLine.chktx = $scope.cariresponse[i].chktx;
                        $scope.printLine.ndkunnr = $scope.cariresponse[i].ndkunnr;
                        $scope.printLine.telno = $scope.cariresponse[i].telno;
                        $scope.printLine.faxno = $scope.cariresponse[i].faxno;
                        $scope.printLine.date = $scope.printLineBuffer.date;
                        $scope.printLine.dlogo = $scope.printLineBuffer.dlogo;
                        $scope.printLine.spimg = $scope.printLineBuffer.spimg;
                        $scope.printLine.upbdr = $scope.printLineBuffer.upbdr;
                        $scope.printLine.adrc1 = $scope.printLineBuffer.adrc1;
                        $scope.printLine.wblnk = $scope.printLineBuffer.wblnk;
                        $scope.printLine.name1 = $scope.printLineBuffer.name1;
                        $scope.printLine.telnr = $scope.printLineBuffer.telnr;
                        $scope.printLine.faxnr = $scope.printLineBuffer.faxnr;
                        $scope.printLine.reportdate = $scope.selectedAntar;
                        if (dork == 'd') {
                            $scope.printLine.mtype = $scope.printLine.texts[1].textl;
                        } else if (dork == 'k') {
                            $scope.printLine.mtype = $scope.printLine.texts[0].textl;
                        }
                        $scope.printArr.push($scope.printLine);
                        $scope.printLine = [];
                    }
                }
                setTimeout(function() {
                    window.print();
                }, 500);
            }, function(response) {}).catch(function(response) {
                console.error('Error :', response.status, response.data);
            });
        }
    }
    $scope.cariDetailRequest = function(accno, accnm, land1) {
        $scope.caristcd1 = "";
        $scope.cariname1 = "";
        carinameforexcel = "";
        $scope.cariland1 = "";
        $scope.cariresponsedetail = "";
        $('#cari-response').hide();
        backparam = "cariresponse";
        $scope.modalanimate('#cari-response-detail');
        $scope.CancelAjaxRequest();
        if (angular.isObject(odkkod))
            odkkod = "";
        if (angular.isObject(odkkodlast))
            odkkodlast = "";
        if (angular.isObject(odkkodMultipleJson))
            odkkodMultipleJson = "";
        odkkod = convertCharCode(odkkod);
        odkkodlast = convertCharCode(odkkodlast);
        odkkodMultipleJson = convertCharCode(odkkodMultipleJson);
        var sub_item = "";
        if (dork == "d") {
            if ($('#subscriberitemscheck').is(":checked")) {
                sub_item = 'X';
            }
        }
        var isbpid = 0;
        var tcknvkn = "";
        if (isbpidcari) {
            isbpid = 1;
            $scope.dork = "Firma";
        }
        if (angular.element($("#babs")).scope().selectedSParamText == 'VKN') {
            tcknvkn = accno;
            accno = ""
        }
        $http({
            url: 'a002.htm?request=caridetailrequest&dork=' + dork,
            method: "POST",
            data: $.param({
                'muskod': accno,
                'satkod': accno,
                'tcknvkn': tcknvkn,
                'bpid': isbpid,
                'odkkod': odkkod,
                'odkkodlast': odkkodlast,
                'odkkodMultiple': odkkodMultipleJson,
                'sirkod': $scope.selectedBukrs,
                'antar': $scope.selectedAntar,
                'antar1': $scope.rpselectedAntar,
                'antar2': $scope.rpselectedAntar2,
                'umskzcase': $scope.selectedOdkRange,
                'itemcase': $scope.selectedItemRange,
                'oitems': oitems,
                'sitems': sitems,
                'satitems': satitems,
                'musitems': musitems,
                'subitem': sub_item,
                'subitemlist': $scope.SubitemReq

            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            $scope.cariresponsedetail = response.data[0];
            $scope.cariresponsedetail = $scope.fixaccno($scope.cariresponsedetail);
            $scope.cariresponsedetail = $scope.fixdate($scope.cariresponsedetail, "cariresponse");
            $scope.caristcd1 = response.data[1];
            $scope.cariname1 = accnm;
            carinameforexcel = accnm;
            $scope.cariland1 = land1;
            $('#transparantloadinggif').hide();
            $('#transparantloadinggifdiv').hide();
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }
    $scope.fixdate = function(json, jcase) {
        var responsedata = JSON.parse(JSON.stringify(json));
        var parts;
        for (var i in responsedata) {
            if (jcase == "cariresponse") {
                parts = json[i].bldat.split('.');
                parts = parts[2] + parts[1] + parts[0];
                json[i].bldatsort = parts;
                parts = json[i].cpudt.split('.');
                parts = parts[2] + parts[1] + parts[0];
                json[i].cpudtsort = parts;
            }
        }
        return json;
    }
    $scope.fixaccno = function(carijson) {
        var responsedata = JSON.parse(JSON.stringify(carijson));
        for (var i in responsedata) {
            while (carijson[i].accno.charAt(0) === '0') {
                carijson[i].accno = carijson[i].accno.substr(1);
            }
        }
        return carijson;
    }
    $scope.cariGetReport = function() {

        $scope.CancelAjaxRequest();
        $scope.RefreshAllJson();
        for (var i in muskodMultiple) {
            muskodMultipleJson += muskodMultiple[i] + ",";
        }
        for (var i in satkodMultiple) {
            satkodMultipleJson += satkodMultiple[i] + ",";
        }
        for (var i in vknkodMultiple) {
            vknkodMultipleJson += vknkodMultiple[i] + ",";
        }
        for (var i in odkkodMultiple) {
            odkkodMultipleJson += odkkodMultiple[i] + ",";
        }
        for (var i in bpidMultiple) {
            bpidMultipleJson += bpidMultiple[i] + ",";
        }
        $scope.butxtRequest();
        if (dork == "k") {
            $scope.dork = angular.element($("#babs")).scope().sdil[57];
        } else {
            $scope.dork = angular.element($("#babs")).scope().sdil[58];
        }
        $scope.resfreshReportDetail();
        var denetimrapaor = '';
        $scope.raporturu = 'C';
        if (isdenetimrapor) {
            denetimrapaor = 'X';
            $scope.raporturu = 'D';
        }
        var isbpid = 0;
        if (isbpidcarireport == true) {
            dork = 'd';
            isbpid = 1;
            $scope.dork = "Firma";
        }
        $http({
            url: 'a002.htm?request=carireportrequest&dork=' + dork,
            method: "POST",
            data: $.param({
                'muskod': muskod,
                'muskodlast': muskodlast,
                'muskodMultiple': muskodMultipleJson,
                'satkod': satkod,
                'satkodlast': satkodlast,
                'satkodMultiple': satkodMultipleJson,
                'bpidkod': bpid,
                'bpidkodlast': bpidlast,
                'bpidkodmultiple': bpidMultipleJson,
                'sirkod': $scope.selectedBukrs,
                'antar': $scope.rpselectedAntar,
                'antar2': $scope.rpselectedAntar2,
                'mstat': $scope.selectedStatuVal,
                'erdat': $scope.rpselectedErdat,
                'erdat2': $scope.rpselectedErdat2,
                'resdt': $scope.responsedate,
                'resdt2': $scope.responsedate2,
                'suser': $scope.selectedUser,
                'denetim': denetimrapaor,
                'bpid': isbpid,
                'gsber': $scope.selectedWorkAreaVal
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            $scope.crpFormn = false;
            $scope.crpSeqno = false;
            $scope.carireport = response.data;
            $scope.carireport = $scope.fixcariaccno($scope.carireport);
            $scope.carireport = $scope.carisum($scope.carireport);
            if (response.data.length > 0) {
                if (response.data[0].ndkunnr[0].ctype == "") {
                    $scope.crpRowtype = false;
                }
            } else {
                $scope.crpRowtype = false;
            }
            $('#transparantloadinggif').hide();
            $('#transparantloadinggifdiv').hide();
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }
    $scope.cariGetMoneyControl = function(data) {
        if (data == "") {
            return parseFloat(0, 00);
        } else {
            return data
        }
    }
    $scope.cariGetExtre = function() {
        $scope.CancelAjaxRequest();
        $scope.RefreshAllJson();
        for (var i in muskodMultiple) {
            muskodMultipleJson += muskodMultiple[i] + ",";
        }
        for (var i in satkodMultiple) {
            satkodMultipleJson += satkodMultiple[i] + ",";
        }
        for (var i in vknkodMultiple) {
            vknkodMultipleJson += vknkodMultiple[i] + ",";
        }
        for (var i in odkkodMultiple) {
            odkkodMultipleJson += odkkodMultiple[i] + ",";
        }
        for (var i in blartMultiple) {
            blartMultipleJson += blartMultiple[i] + ",";
        }
        $scope.butxtRequest();
        var sub_item = "";
        if (dork == "k") {
            $scope.dork = angular.element($("#babs")).scope().sdil[57];
        } else {
            $scope.dork = angular.element($("#babs")).scope().sdil[58];
            sub_item = '';
            if ($('#subscriberitemscheck').is(":checked")) {
                sub_item = 'X';
            }
        }
        $scope.resfreshReportDetail();
        if (!isNotEmpty($scope.exselectedWaers)) {
            $scope.crexnetwr = false;
            $scope.crexnetwrcase = false;
        } else {
            $scope.crexnetwr = true;
            $scope.crexnetwrcase = true;
        }
        var collectiveVkn = "";
        if ($('#collectiveVkn').is(":checked")) {
            collectiveVkn = "X";
        }
        var tersKayit = "";
        if ($('#tersKayit').is(":checked")) {
            tersKayit = "X";
        }
        var isbpid = 0;
        if (isbpidextre) {
            isbpid = 1;
        }
        $http({
            url: 'a002.htm?request=cariextrerequest&dork=' + dork,
            method: "POST",
            data: $.param({
                'muskod': muskod,
                'satkod': satkod,
                'tcknvkn': tcknvkn,
                'bpidkod': bpid,
                'sirkod': $scope.selectedBukrs,
                'antar': $scope.exselectedBudat,
                'antar2': $scope.exselectedBudat2,
                'waers': $scope.exselectedWaers,
                'odkkod': $scope.odkkod,
                'odkkodlast': $scope.odkkodlast,
                'odkkodMultiple': odkkodMultipleJson,
                'blart': $scope.blart,
                'blartlast': $scope.blartlast,
                'blartMultiple': blartMultipleJson,
                'umskzcase': $scope.selectedOdkRange,
                'blartcase': $scope.selectedBlartRange,
                'extretransfered': $scope.extretransChbox,
                'sitems': sitems,
                'oitems': oitems,
                'satitems': satitems,
                'musitems': musitems,
                'gsber': $scope.selectedWorkAreaVal,
                'subitem': sub_item,
                'vkncol': collectiveVkn,
                'ters': tersKayit,
                'bpid': isbpid,
                'subitemlist': $scope.SubitemReq
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            for (var index = 0; index < response.data[0].length; index++) {
                var element = response.data[0][index];
                if (element.netwr.indexOf("-") > 0) {
                    response.data[0][index]["netwr"] = element.netwr.replace("-", "");
                }
            }
            $scope.cariextreresponse = response.data[0];
            $scope.cariextredetail = response.data[1];
            carinameforexcel = $scope.cariextredetail[0].name1;
            $scope.cariextredevir = response.data[2];
            $scope.caricekler = response.data[3][0];
            $scope.carisenetler = response.data[4][0];
            $scope.cariCode = response.data[(response.data.length) - 1][0]["code"];
            $('#transparantloadinggif').hide();
            $('#transparantloadinggifdiv').hide();

            for (var i = 0; i < $scope.cariextreresponse.length; i++) {
                if ($scope.cariextreresponse[i].bldat == '01.01.1000') {
                    $scope.cariextreresponse[i].bldat = "";
                    $scope.cariextreresponse[i].budat = "";
                    $scope.cariextreresponse[i].bldatx = "";
                    $scope.cariextreresponse[i].budatx = "";
                    $scope.cariextreresponse[i].ltext = "";
                }
            }
            // mail işlemi
            extreMailListStart = [];
            if (response.data[6].length > 0) {
                for (var i = 0; i < response.data[6].length; i++) {
                    var islem = mail_okey(response.data[6][i]);
                    if (islem == 1) {
                        var k = extreMailListStart.indexOf(response.data[6][i]);
                        if (k == -1) {
                            extreMailListStart.push(response.data[6][i]);
                        }
                    }
                }
                mailStart();
            }
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }
    $("#cari-log-excel-export").click(function() {
        var denetimrapaor = '';
        $scope.raporturu = 'C';
        if (isdenetimrapor) {
            denetimrapaor = 'X';
            $scope.raporturu = 'D';
        }
        var scope_rpselectedErdat = $scope.rpselectedErdat;
        if ($scope.rpselectedErdat == undefined) {
            scope_rpselectedErdat = "";
        }
        var scope_rpselectedErdat2 = $scope.rpselectedErdat2;
        if ($scope.rpselectedErdat2 == undefined) {
            scope_rpselectedErdat2 = "";
        }
        var scope_responsedate = $scope.responsedate;
        if ($scope.responsedate == undefined) {
            scope_responsedate = "";
        }
        var scope_responsedate2 = $scope.responsedate2;
        if ($scope.responsedate2 == undefined) {
            scope_responsedate2 = "";
        }
        window.open('a006.htm?request=carireportrequest&dork=' + dork +
            '&muskod=' + muskod +
            '&muskodlast=' + muskodlast +
            '&muskodMultiple=' + muskodMultipleJson +
            '&satkod=' + satkod +
            '&satkodlast=' + satkodlast +
            '&satkodMultiple=' + satkodMultipleJson +
            '&sirkod=' + $scope.selectedBukrs +
            '&antar=' + $scope.rpselectedAntar +
            '&antar2=' + $scope.rpselectedAntar2 +
            '&mstat=' + $scope.selectedStatuVal +
            '&erdat=' + scope_rpselectedErdat +
            '&erdat2=' + scope_rpselectedErdat2 +
            '&resdt=' + scope_responsedate +
            '&resdt2=' + scope_responsedate2 +
            '&suser=' + $scope.selectedUser +
            '&denetim=' + denetimrapaor +
            '&gsber=' + $scope.selectedWorkAreaVal +
            "&log=" + 'X'
        );
    });
    $('#addchoseChek').change(function() {
        if (this.checked) {
            $("#addchoseChekYear").prop("checked", false);
        }
    })
    $('#addchoseChekYear').change(function() {
        if (this.checked) {
            $("#addchoseChek").prop("checked", false);
        }
    })
    $("#cari-extre-excel-export").click(function() {
        for (var i in muskodMultiple) {
            muskodMultipleJson += muskodMultiple[i] + ",";
        }
        for (var i in satkodMultiple) {
            satkodMultipleJson += satkodMultiple[i] + ",";
        }
        for (var i in vknkodMultiple) {
            vknkodMultipleJson += vknkodMultiple[i] + ",";
        }
        for (var i in odkkodMultiple) {
            odkkodMultipleJson += odkkodMultiple[i] + ",";
        }
        for (var i in blartMultiple) {
            blartMultipleJson += blartMultiple[i] + ",";
        }
        $scope.butxtRequest();
        var sub_item = "";
        if (dork == "k") {
            $scope.dork = angular.element($("#babs")).scope().sdil[57];
        } else {
            $scope.dork = angular.element($("#babs")).scope().sdil[58];
            sub_item = '';
            if ($('#subscriberitemscheck').is(":checked")) {
                sub_item = 'X';
            }
        }
        if (!isNotEmpty($scope.exselectedWaers)) {
            $scope.crexnetwr = false;
            $scope.crexnetwrcase = false;
        } else {
            $scope.crexnetwr = true;
            $scope.crexnetwrcase = true;
        }
        var collectiveVkn = "";
        if ($('#collectiveVkn').is(":checked")) {
            collectiveVkn = "X";
        }

        var tersKayit = "";
        if ($('#tersKayit').is(":checked")) {
            tersKayit = "X";
        }

        var isbpid = 0;
        if (isbpidextre) {
            isbpid = 1;
        }
        window.open('a006.htm?request=cariextrerequest&dork=' + dork +
            "&muskod=" + muskod +
            "&satkod=" + satkod +
            "&tcknvkn=" + tcknvkn +
            "&bpidkod=" + bpid +
            "&sirkod=" + $scope.selectedBukrs +
            "&antar=" + $scope.exselectedBudat +
            "&antar2=" + $scope.exselectedBudat2 +
            "&waers=" + $scope.exselectedWaers +
            "&odkkod=" + $scope.odkkod +
            "&odkkodlast=" + $scope.odkkodlast +
            "&odkkodMultiple=" + odkkodMultipleJson +
            "&blart=" + $scope.blart +
            "&blartlast=" + $scope.blartlast +
            "&blartMultiple=" + blartMultipleJson +
            "&umskzcase=" + $scope.selectedOdkRange +
            "&blartcase=" + $scope.selectedBlartRange +
            "&extretransfered=" + $scope.extretransChbox +
            "&sitems=" + sitems +
            "&oitems=" + oitems +
            "&satitems=" + satitems +
            "&musitems=" + musitems +
            "&gsber=" + $scope.selectedWorkAreaVal +
            "&subitem=" + sub_item +
            "&subitemlist=" + $scope.SubitemReq +
            "&ters=" + tersKayit +
            "&bpid=" + isbpid +
            "&vkncol=" + collectiveVkn
        );
    });
    $scope.cariExtreMail = function() {
        var sub_item = "";
        if (dork == "k") {
            $scope.dork = angular.element($("#babs")).scope().sdil[57];
        } else {
            $scope.dork = angular.element($("#babs")).scope().sdil[58];
            sub_item = '';
            if ($('#subscriberitemscheck').is(":checked")) {
                sub_item = 'X';
            }
        }
        $('#transparantloadinggifdiv').show();
        $('#transparantloadinggif').show();
        var isbpid = 0;
        if (isbpidextre) {
            isbpid = 1;
        }
        $http({
            url: 'a002.htm?request=extremail&dork=' + dork,
            method: "POST",
            data: $.param({
                'muskod': muskod,
                'satkod': satkod,
                'tcknvkn': tcknvkn,
                'bpidkod': bpid,
                'sirkod': $scope.selectedBukrs,
                'filetype': $scope.ekstremailyollamatip,
                'antar': $scope.exselectedBudat,
                'antar2': $scope.exselectedBudat2,
                'waers': $scope.exselectedWaers,
                'odkkod': $scope.odkkod,
                'odkkodlast': $scope.odkkodlast,
                'odkkodMultiple': odkkodMultipleJson,
                'blart': $scope.blart,
                'blartlast': $scope.blartlast,
                'blartMultiple': blartMultipleJson,
                'umskzcase': $scope.selectedOdkRange,
                'blartcase': $scope.selectedBlartRange,
                'extretransfered': $scope.extretransChbox,
                'sitems': sitems,
                'oitems': oitems,
                'satitems': satitems,
                'musitems': musitems,
                'gsber': $scope.selectedWorkAreaVal,
                'subitem': sub_item,
                'subitemlist': $scope.SubitemReq,
                'mailbody': convertCharCode($("#mailbody").val()),
                'bpid': isbpid,
                'maillist': extreMailList
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            var response = response.data.replace(/\s/g, '')
            if (response != "1") {
                $('#ekstremailhata').show();
            } else {
                $('#ekstremailbasari').show();
            }
            $('#transparantloadinggifdiv').hide();
            $('#transparantloadinggif').hide();
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }
    $scope.cariSendRequest = function() {
        $scope.CancelAjaxRequest();
        $scope.RefreshAllJson();
        var sub_item = "";
        for (var i in muskodMultiple) {
            muskodMultipleJson += muskodMultiple[i] + ",";
        }
        for (var i in satkodMultiple) {
            satkodMultipleJson += satkodMultiple[i] + ",";
        }
        for (var i in vknkodMultiple) {
            vknkodMultipleJson += vknkodMultiple[i] + ",";
        }
        for (var i in odkkodMultiple) {
            odkkodMultipleJson += odkkodMultiple[i] + ",";
        }
        for (var i in blartMultiple) {
            blartMultipleJson += blartMultiple[i] + ",";
        }
        for (var i in bpidMultiple) {
            bpidMultipleJson += bpidMultiple[i] + ",";
        }
        $scope.butxtRequest();
        if (dork == "k") {
            $scope.dork = angular.element($("#babs")).scope().sdil[57];
        } else {
            $scope.dork = angular.element($("#babs")).scope().sdil[58];
            sub_item = '';
            if ($('#subscriberitemscheck').is(":checked")) {
                sub_item = 'X';
            }
        }
        if ($scope.selectedItemRange == 'allitems') {
            $scope.selectedAntar = $scope.rpselectedAntar2;
        }
        if (!isNotEmpty($scope.rpselectedAntar)) {
            $scope.rpselectedAntar = "01.01.1900";
        }
        var addParameter = "";
        $scope.cancelStatu = 0;
        //ek secenekler 
        if ($('#addchoiceOpen').is(":checked")) {
            $('#AddChoice').show('fast');
            addParameter = "X";
        } else {
            $scope.addchoseMin = "";
            $scope.addchoseMax = "";
            $scope.addChoseMonth = "";
            $scope.addchoseChek = "";
            $scope.addchoseChekYear = "";
            $scope.addchoseZero = "";
            addParameter = "";
        }
        var collectiveVkn = "";
        if ($('#collectiveVkn').is(":checked")) {
            collectiveVkn = "X";
        }
        var sperr_v = "";
        if ($('#sperr_v').is(":checked")) {
            sperr_v = "X";
        }
        var loevm_v = "";
        if ($('#loevm_v').is(":checked")) {
            loevm_v = "X";
        }
        var borc_v = "";
        if ($('#cariborc').is(":checked")) {
            borc_v = "X";
        }
        var alacak_v = "";
        if ($('#carialacak').is(":checked")) {
            alacak_v = "X";
        }
        var denetim = 0;
        if (isdenetimcari) {
            denetim = 1;
        }
        var isbpid = 0;
        if (isbpidcari) {
            isbpid = 1;
            $scope.dork = "Firma";
        }
        $http({
            url: 'a002.htm?request=carirequest&dork=' + dork,
            method: "POST",
            data: $.param({
                'tcknvkn': tcknvkn,
                'muskod': muskod,
                'muskodlast': muskodlast,
                'muskodMultiple': muskodMultipleJson,
                'satkod': satkod,
                'satkodlast': satkodlast,
                'satkodMultiple': satkodMultipleJson,
                'odkkod': $scope.odkkod,
                'odkkodlast': $scope.odkkodlast,
                'odkkodMultiple': odkkodMultipleJson,
                'blart': $scope.blart,
                'blartlast': $scope.blartlast,
                'blartMultiple': blartMultipleJson,
                'bpidkod': bpid,
                'bpidkodlast': bpidlast,
                'bpidkodmultiple': bpidMultipleJson,
                'vknkod': vknkod,
                'vknkodlast': vknkodlast,
                'vknkodMultiple': vknkodMultipleJson,
                'cariborc': borc_v,
                'carialacak': alacak_v,
                'sirkod': $scope.selectedBukrs,
                'antar': $scope.selectedAntar,
                'antar1': $scope.rpselectedAntar,
                'antar2': $scope.rpselectedAntar2,
                'mstat': $scope.selectedStatuVal,
                'alldoc': alldoc,
                'umskzcase': $scope.selectedOdkRange,
                'blartcase': $scope.selectedBlartRange,
                'itemcase': $scope.selectedItemRange,
                'sitems': sitems,
                'oitems': oitems,
                'satitems': satitems,
                'musitems': musitems,
                'sperr': sperr_v,
                'loevm': loevm_v,
                'gsber': $scope.selectedWorkAreaVal,
                'sector': $scope.sectorLis,
                'status': $scope.selectedMoveStatusVal,
                'addchose': addParameter,
                'addmounths': $scope.addChoseMonth,
                'addmax': $scope.addchoseMax,
                'addmin': $scope.addchoseMin,
                'addmove': $scope.addchoseChek,
                'addyear': $scope.addchoseChekYear,
                'addzero': $scope.addchoseZero,
                'subitem': sub_item,
                'vkncol': collectiveVkn,
                'denetim': denetim,
                'bpid': isbpid,
                'subitemlist': $scope.SubitemReq
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            if (response.data[0].length > 0) {
                $scope.cariresponse = [];
                if (response.data[0][0].ndkunnr[0].rowType == "" || response.data[0][0].ndkunnr[0].rowType == undefined) {
                    $scope.crRowType = false;
                }
                for (x in response.data[0]) {
                    if ($scope.selectedMoveStatusVal == '02' && response.data[0][x].nettr == 0) {} else {
                        $scope.cariresponse.push(response.data[0][x])
                    }
                    if (response.data[0][x].accno == undefined) {
                        $scope.cariresponse[x].accno = response.data[0][x].ndkunnr[0].accno;
                        $scope.cariresponse[x].accnm = response.data[0][x].ndkunnr[0].accnm;
                        $scope.cariresponse[x].land1 = response.data[0][x].ndkunnr[0].land1;
                    }
                }
                $scope.caricektoplam = response.data[1][0];
                if (response.data.length > 2) {
                    $scope.caridates = response.data[2][0];
                }
                $scope.cariresponse = $scope.fixcariaccno($scope.cariresponse);
                $scope.cariresponse = $scope.carisum($scope.cariresponse);
            }
            $('#transparantloadinggif').hide();
            $('#transparantloadinggifdiv').hide();
        }, function(response) {
            if ($scope.cancelStatu == 0) {
                alert(angular.element($("#babs")).scope().sdil[59]);

            }
            $('#transparantloadinggif').hide();
            $('#transparantloadinggifdiv').hide();
        }).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }
    var _antarbuffer = "";
    $scope.controlAntar = function() {
        _antarbuffer = $scope.selectedAntar;
        if (isNotEmpty(_antarbuffer)) {
            if (isValidDate(_antarbuffer) && _antarbuffer.length == 10) {
                _antarbuffer = _antarbuffer.substring(6, 10) + '/' + _antarbuffer.substring(3, 5) + '/' + _antarbuffer.substring(0, 2);
                _antarbuffer = new Date(_antarbuffer);
                if (!_antarbuffer.isValid()) {
                    $scope.selectedAntar = "";
                    alert(angular.element($("#babs")).scope().sdil[60]);


                }
            } else {
                $scope.selectedAntar = "";
                alert(angular.element($("#babs")).scope().sdil[60]);
            }
        }

    }

    $scope.controlRpAntar = function() {
        _antarbuffer = $scope.rpselectedAntar;
        if (isNotEmpty(_antarbuffer)) {
            if (isValidDate(_antarbuffer)) {
                _antarbuffer = _antarbuffer.substring(6, 10) + '/' + _antarbuffer.substring(3, 5) + '/' + _antarbuffer.substring(0, 2);
                _antarbuffer = new Date(_antarbuffer);
                if (!_antarbuffer.isValid()) {
                    $scope.rpselectedAntar = "";
                    alert(angular.element($("#babs")).scope().sdil[60]);
                }
            } else {
                $scope.rpselectedAntar = "";

                alert(angular.element($("#babs")).scope().sdil[60]);
            }
        }
    }

    $scope.controlRpAntar2 = function() {
        _antarbuffer = $scope.rpselectedAntar2;
        if (isNotEmpty(_antarbuffer)) {
            if (isValidDate(_antarbuffer)) {
                _antarbuffer = _antarbuffer.substring(6, 10) + '/' + _antarbuffer.substring(3, 5) + '/' + _antarbuffer.substring(0, 2);
                _antarbuffer = new Date(_antarbuffer);
                if (!_antarbuffer.isValid()) {
                    $scope.rpselectedAntar2 = "";

                    alert(angular.element($("#babs")).scope().sdil[60]);
                }
            } else {
                $scope.rpselectedAntar2 = "";
                alert(angular.element($("#babs")).scope().sdil[60]);
            }
        }
    }

    $scope.fixcariaccno = function(carijson) {
        var responsedata = JSON.parse(JSON.stringify(carijson));
        for (var i in responsedata) {
            if (carijson[i].accno != undefined) {
                while (carijson[i].accno.charAt(0) === '0') {
                    carijson[i].accno = carijson[i].accno.substr(1);
                }
            }
            if (carijson[i].ndkunnr[0].accno != undefined) {
                while (carijson[i].ndkunnr[0].accno.charAt(0) === '0') {
                    carijson[i].ndkunnr[0].accno = carijson[i].ndkunnr[0].accno.substr(1);
                }
            }
        }
        return carijson;
    }

    $scope.carisum = function(carijson) {
        var lv_nettr = 0;
        var lv_shtxt = lv_shkzx = lv_shkzxt = "";
        var responsedata = JSON.parse(JSON.stringify(carijson));

        for (var i in responsedata) {
            if (carijson[i].ndkunnr.length >= 1) {
                var responsedata2 = JSON.parse(JSON.stringify(carijson[i].ndkunnr));
                for (var j in responsedata2) {
                    if (carijson[i].ndkunnr[j].row != '3' || (carijson[i].ndkunnr[j].row == '3' && carijson[i].ndkunnr[j].odk != '01' && carijson[i].ndkunnr[j].odk != '02')) {

                        if (responsedata[i].format == '2') {
                            carijson[i].ndkunnr[j].nettr = paraFormatIslem(carijson[i].ndkunnr[j].nettr, '.')

                        } else {
                            carijson[i].ndkunnr[j].nettr = paraFormatIslem(carijson[i].ndkunnr[j].nettr, ',')
                        }


                        if (carijson[i].ndkunnr[j].shkzxt == undefined || carijson[i].ndkunnr[j].shkzxt == '') {
                            lv_nettr = parseFloat(carijson[i].ndkunnr[j].nettr) + parseFloat(lv_nettr);

                        } else if (carijson[i].ndkunnr[j].shkzxt == '-') {
                            lv_nettr = parseFloat(lv_nettr) - parseFloat(carijson[i].ndkunnr[j].nettr);
                        }
                        lv_nettr = lv_nettr.toFixed(2);

                        if (responsedata[i].format == '2') {
                            carijson[i].ndkunnr[j].nettr = ParaformatCeviri(carijson[i].ndkunnr[j].nettr, '2');
                        } else {
                            carijson[i].ndkunnr[j].nettr = ParaformatCeviri(carijson[i].ndkunnr[j].nettr, '1');
                        }

                    }
                }
                if (lv_nettr < 0) {
                    lv_shkzxt = lv_shkzx = "-";
                    lv_nettr = lv_nettr * -1;
                } else if (lv_nettr > 0) {
                    lv_shkzxt = lv_shkzx = "";

                }

                if (responsedata[i].format == '2') {
                    lv_nettr = ParaformatCeviri(lv_nettr, '2');
                } else {
                    lv_nettr = ParaformatCeviri(lv_nettr, '1');
                }


                carijson[i].ndkunnr.push({
                    'nettr': lv_nettr,
                    'netwr': '',
                    'shkzx': lv_shkzx,
                    'shtxt': angular.element($("#babs")).scope().sdil[143],
                    'shkzxt': lv_shkzxt,
                    'row': ''
                });
                lv_nettr = 0;
                responsedata2 = "";
                lv_shtxt = "";
                lv_shkzx = "";
            }
        }
        return carijson;
    }

    $scope.babsGetRequest = function() {

        $scope.CancelAjaxRequest();
        $scope.RefreshAllJson();

        for (var i in muskodMultiple) {
            muskodMultipleJson += muskodMultiple[i] + ",";
        }
        for (var i in satkodMultiple) {
            satkodMultipleJson += satkodMultiple[i] + ",";
        }
        for (var i in vknkodMultiple) {
            vknkodMultipleJson += vknkodMultiple[i] + ",";
        }

        $scope.butxtRequest();
        $scope.babsresponse = "";
        $scope.babswrongresponse = "";
        aretherewrongrec = false;
        $scope.satkodresponse = "";
        $scope.bpidkodresponse = "";
        $scope.muskodresponse = "";
        $scope.sirkodresponse = "";
        if (isbabsrefusedreport) {
            $scope.chVergiDairesi = false;
            $scope.chPrint = false;
            $scope.chMstut = true;
            $scope.chMsAdet = true;
            $scope.chNhtut = true;
            $scope.chNhAdet = true;
            $('.big-table-container').css('width', '1300px');
            $('.babs-response-process').css('width', '1300px');
            isresend = 'X';
        } else {
            $scope.chVergiDairesi = true;
            $scope.chPrint = true;
            $scope.chMstut = false;
            $scope.chMsAdet = false;
            $scope.chNhtut = false;
            $scope.chNhAdet = false;
            $('.big-table-container').css('width', '1295px');
            $('.babs-response-process').css('width', '1295px');
            isresend = '';
        }
        getBaorBs();
        if (!isbabsreport) {
            babswaitingrequest = true;
            $http({
                url: 'a002.htm?request=babsresponse&baorbs=' + lv_mtype,
                method: "POST",
                data: $.param({
                    'muskod': muskod,
                    'muskodlast': muskodlast,
                    'muskodMultiple': muskodMultipleJson,
                    'satkod': satkod,
                    'satkodlast': satkodlast,
                    'satkodMultiple': satkodMultipleJson,
                    'vknkod': vknkod,
                    'vknkodlast': vknkodlast,
                    'vknkodMultiple': vknkodMultipleJson,
                    'sirkod': $scope.selectedBukrs,
                    'maliay': maliay,
                    'maliyil': maliyil,
                    'mstat': $scope.selectedStatuVal,
                    'alldoc': alldoc,
                    'resend': isresend
                }),
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                },
                timeout: canceller.promise
            }).then(function(response) {
                $scope.babsresponse = response.data;
                var responsedata = JSON.parse(JSON.stringify(response.data));
                for (var i in responsedata) {
                    if (responsedata[i].vkn == '0000000001') {
                        $scope.babswrongresponse = [{
                            vkn: responsedata[i].vkn,
                            ad: responsedata[i].ad,
                            statu: responsedata[i].statu,
                            statutext: responsedata[i].statutext,
                            bstut: responsedata[i].bstut,
                            faturaadet: responsedata[i].faturaadet,
                            pb: responsedata[i].pb,
                            ulke: responsedata[i].ulke,
                            vergidaire: responsedata[i].vergidaire
                        }];
                        aretherewrongrec = true;
                        break;
                    }
                }
                $('#transparantloadinggif').hide();
                $('#transparantloadinggifdiv').hide();
                $('.babs-response-table tbody').css('background-color', '#eee');
                $scope.closeFields();
                babswaitingrequest = false;
                $scope.CancelAjaxRequest();
            }, function(response) {
                babswaitingrequest = false;
            }).catch(function(response) {
                console.error('Error :', response.status, response.data);
            });
        } else {
            $scope.resfreshReportDetail();
            $http({
                url: 'a002.htm?request=babsreport&baorbs=' + lv_mtype,
                method: "POST",
                data: $.param({
                    'muskod': muskod,
                    'muskodlast': muskodlast,
                    'muskodMultiple': muskodMultipleJson,
                    'satkod': satkod,
                    'satkodlast': satkodlast,
                    'satkodMultiple': satkodMultipleJson,
                    'vknkod': vknkod,
                    'vknkodlast': vknkodlast,
                    'vknkodMultiple': vknkodMultipleJson,
                    'sirkod': $scope.selectedBukrs,
                    'maliay': maliay,
                    'maliyil': maliyil,
                    'mstat': $scope.selectedStatuVal,
                    'suser': $scope.selectedUser
                }),
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                },
                timeout: canceller.promise
            }).then(function(response) {
                $scope.babsreport = response.data;
                $('#transparantloadinggifdiv').hide();
                $('#transparantloadinggif').css('display', 'none');
                $('.babs-report-table tbody').css('background-color', '#eee');

            }, function(response) {}).catch(function(response) {
                console.error('Error :', response.status, response.data);
            });
        }
    }

    $scope.babsResponseRequest = function(element, vkno) {

        element.find('td:nth-child(12)').html('<i class="fa fa-spinner fa-pulse" style="margin:3px 0 0 13px;"></i>');
        if (vkno == '0000000001') {
            vkno = '';
        }
        vkno = vkno.replace(/\s/g, '');
        $http({
            url: 'a002.htm?request=babsresponse1&baorbs=' + lv_mtype,
            method: "POST",
            data: $.param({
                'sirkod': $scope.selectedBukrs,
                'maliay': maliay,
                'maliyil': maliyil,
                'vkn': vkno
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            var responsedata = JSON.parse(JSON.stringify(response.data));
            var appendStr = '';
            for (var i in responsedata) {
                appendStr += '<tr class="babs-response"><td class="babs-cbx" style="text-align:right;"><span class="glyphicon glyphicon-chevron-right" aria-hidden="true"></td><td ng-show="chStatu"></td><td ng-show="chVkn">' + responsedata[i].stcd2 + '</td><td ng-show="chCariNo">' + responsedata[i].accno + '</td><td ng-show="chAd"><p class="ad">' + responsedata[i].name1 + '</p></td><td ng-show="chEmail"></td><td ng-show="chVergiDairesi">' + responsedata[i].stcd1 + '</td><td ng-show="chUlke">' + responsedata[i].land1 + '</td><td ng-show="chBsTut">' + responsedata[i].dntam + '</td><td ng-show="chPb">' + responsedata[i].waers + '</td><td ng-show="chFaturaAdet">' + responsedata[i].invcn + '</td><td class="babs-review-icon"><span class="glyphicon glyphicon-file" aria-hidden="true"></td><td></td><td style="display:none">' + responsedata[i].btype + '</td></tr>'
            }
            var indexno = $(".babs-response-table tbody").find(".babs-response-main").index(element);
            element.nextUntil(".babs-response-main").remove();
            element.find('td:nth-child(12)').html('');
            if (openfield[indexno] == 1) {
                element.after(appendStr);
            }
            $scope.hideResponseTableFields();
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }
    $scope.babsResponseDetailRequest = function(element, accno, btype, vkno) {
        element.find('td:nth-child(2)').html('<i class="fa fa-spinner fa-pulse" style="margin:3px 0 0 13px;"></i>');
        $http({
            url: 'a002.htm?request=babsresponsedetail&baorbs=' + lv_mtype,
            method: "POST",
            data: $.param({
                'sirkod': $scope.selectedBukrs,
                'maliay': maliay,
                'maliyil': maliyil,
                'accno': accno,
                'btype': btype,
                'vkn': vkno
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {

            var responsedata = JSON.parse(JSON.stringify(response.data));
            var appendStr = '';
            for (var i in responsedata) {
                appendStr += '<tr class="babs-response-detail"><td class="babs-cbx detail-arrow-icon"><span class="glyphicon glyphicon-asterisk detail-arrow-icon" aria-hidden="true"></td><td ng-show="chStatu"></td><td ng-show="chVkn">' + responsedata[i].stcd2 + '</td><td ng-show="chCariNo">' + responsedata[i].accno + '</td><td ng-show="chAd"><p class="ad">' + responsedata[i].name1 + '</p></td><td ng-show="chEmail"></td><td ng-show="chVergiDairesi">' + responsedata[i].stcd1 + '</td><td ng-show="chUlke">' + responsedata[i].land1 + '</td><td ng-show="chBsTut">' + responsedata[i].wntam + '</td><td ng-show="chPb">' + responsedata[i].waers + '</td><td ng-show="chFaturaAdet">' + responsedata[i].invcn + '</td><td></td></tr>'
            }
            appendStr += '<tr class="babs-response" style="display:none"></tr>';
            if (element.nextUntil(".babs-response").html() != undefined && element.nextUntil(".babs-response-main").html() != undefined) {
                element.nextUntil(".babs-response").remove();
            }
            element.find('td:nth-child(2)').html('');
            element.after(appendStr);
            $scope.hideResponseTableFields();
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }


	$scope.isYillikGetRequest = function () {
		$scope.CancelAjaxRequest();
        $scope.RefreshAllJson();
        var sub_item = "";
        for (var i in muskodMultiple) {
            muskodMultipleJson += muskodMultiple[i] + ",";
        }
        for (var i in satkodMultiple) {
            satkodMultipleJson += satkodMultiple[i] + ",";
        }
        for (var i in vknkodMultiple) {
            vknkodMultipleJson += vknkodMultiple[i] + ",";
        }
        for (var i in odkkodMultiple) {
            odkkodMultipleJson += odkkodMultiple[i] + ",";
        }
        for (var i in blartMultiple) {
            blartMultipleJson += blartMultiple[i] + ",";
        }
        $('#babsdec-rapor').addClass('disabled');
        $('#babsdec-taslak').addClass('disabled');

        $http({
            url: 'a002.htm?request=yillikrapor&dork=' + dork,
            method: "POST",
            data: $.param({ 
				'sirkod': $scope.selectedBukrs, 
				'maliyil': maliyil,
				'muskod': muskod,
                'tcknvkn': tcknvkn,
                'muskodlast': muskodlast,
                'muskodMultiple': muskodMultipleJson,
                'satkod': satkod,
                'satkodlast': satkodlast,
                'satkodMultiple': satkodMultipleJson
			}),
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            timeout: canceller.promise
        }).then(function (response) {
            $scope.yillikrapor = response.data.liste;
			$scope.yillikraporadet = response.data.adet;
            $('#transparantloadinggif').css('display', 'none');
            $('#transparantloadinggifdiv').hide();
        },function (response) {}).catch(function (response) {
			console.error('Error :', response.status, response.data);
		});
	}



    $scope.babsBeyanGetRequest = function() {
        $('.babs-decreport-table tbody').css('background-color', '#fff');
        getBaorBs();
        $('#babsdec-rapor').addClass('disabled');
        $('#babsdec-taslak').addClass('disabled');
        $http({
            url: 'a002.htm?request=babsbeyanresponse&baorbs=' + lv_mtype,
            method: "POST",
            data: $.param({
                'sirkod': $scope.selectedBukrs,
                'maliay': maliay,
                'maliyil': maliyil
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            $scope.babsdecrpstat = response.data[1];
            $scope.babsstcd2mirrors = response.data[2];
            if ($scope.babsdecrpstat[0].statu == '4') {
                $('#babsdec-rapor').addClass('disabled');
                $('#babsdec-taslak').addClass('disabled');
                $scope.babsdecreport = response.data[0];
            } else if ($scope.babsdecrpstat[0].statu == '1') {
                $('#beyanSuccessModal').modal({
                    show: true,
                    keyboard: false,
                    backdrop: 'static'
                });
                $scope.beyanmodaltext = "Beyanname Raporunun Çalıştırılıp Çalıştırılmadığını Kontrol Ediniz.";
                $scope.beyanmodalclass = "fa fa-exclamation-circle yellow";
            } else if ($scope.babsdecrpstat[0].statu == '2' || $scope.babsdecrpstat[0].statu == '3') {
                $scope.babsdecreport = response.data[0];
                $('#babsdec-rapor').removeClass('disabled');
                $('#babsdec-taslak').removeClass('disabled');
            } else {
                $('#beyanSuccessModal').modal({
                    show: true,
                    keyboard: false,
                    backdrop: 'static'
                });
                $scope.beyanmodaltext = "Kayıt Bulunamadı, Mutabakat Raporunun Çalıştırılıp Çalıştırılmadığını Kontrol Ediniz.";
                $scope.beyanmodalclass = "fa fa-exclamation-circle yellow";
            }
            var responsedata = JSON.parse(JSON.stringify($scope.babsdecreport));
            var lv_byamo = "";
            for (var i in responsedata) {
                lv_byamo = String(responsedata[i].byamo);
                lv_byamo = $filter('currency')(lv_byamo);
                lv_byamo = lv_byamo.replace('TL', '');
                lv_byamo = lv_byamo.replace(/\s/g, '');
                $scope.babsdecreport[i].byamo = lv_byamo;

            }
            $('#transparantloadinggif').css('display', 'none');
            $('#transparantloadinggifdiv').hide();
            $('.babs-decreport-table tbody').css('background-color', '#eee');
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }

    $scope.babsRefusedRequest = function() {
        $scope.selectedStatuVal = '3';
        $scope.babsGetRequest();
    }

    $scope.checkWrongRecords = function() {
        return true;
    }
    $scope.BabsCantSendMail = function(mStcd2) {
        var responsedata = JSON.parse(JSON.stringify($scope.babsresponse));
        var appendSuccessStr = '';

        for (var i in responsedata) {
            if ($scope.babsresponse[i].vkn == mStcd2) {
                MailSending = false;
                $scope.controlMailSending();
                appendSuccessStr = '<li style="border-bottom:1px solid #eee;height:30px;line-height:30px;display:inline-block;"><span class="glyphicon glyphicon-' + $scope.babsresponse[i].statutext + '" style="cursor:help;margin-right:10px;display:inline-block;" aria-hidden="true" ';
                if ($scope.babsresponse[i].statu == '8') {
                    appendSuccessStr += ' title="' + angular.element($("#babs")).scope().sdil[61] + '"';
                } else if ($scope.babsresponse[i].statu == '1') {
                    appendSuccessStr += ' title="' + angular.element($("#babs")).scope().sdil[96] + angular.element($("#babs")).scope().sdil[97] + '"';
                } else if ($scope.babsresponse[i].statu == '2') {
                    appendSuccessStr += ' title="' + angular.element($("#babs")).scope().sdil[94] + " " + angular.element($("#babs")).scope().sdil[95] + '"';
                } else if ($scope.babsresponse[i].statu == '3') {
                    appendSuccessStr += ' title="' + angular.element($("#babs")).scope().sdil[96] + angular.element($("#babs")).scope().sdil[97] + '"';
                } else if ($scope.babsresponse[i].statu == '5') {
                    appendSuccessStr += ' title="' + angular.element($("#babs")).scope().sdil[97] + angular.element($("#babs")).scope().sdil[99] + '"';
                } else {
                    appendSuccessStr += ' title="' + angular.element($("#babs")).scope().sdil[62] + '"';
                }
                appendSuccessStr += '></span><span style="margin-right:10px;min-width:135px;display:inline-block;"><span style="margin-right:5px;font-weight:bold;display:inline-block;">VKN - Ünvan </span> ' + $scope.babsresponse[i].vkn + ' - ' + $scope.babsresponse[i].ad + '</span></span></li>';

                $('#mailUnsuccess #munsuccess').append(appendSuccessStr);
                $scope.mailUnsuccessCount = $scope.mailUnsuccessCount + 1;
                $('#mailUnsuccessCount').text($scope.mailUnsuccessCount);
            }
        }

    }

    $scope.carimailqueue = function() {

        if (sendedmlcount == carimailcount) {
            $('#searchloadinggif2').hide();
            $scope.chboxstatus = false;
            if ($scope.mailSuccessCount == 0) {
                $('.nav-tabs a[href="#mailUnsuccess"]').tab('show');
            }
        }
    }
    $scope.mailProcess = function() {
        switch ($scope.mailProcessTitle) {
            case 'carimail':
                $scope.carisendmail();
                break;
            case 'carimailAll':
                $scope.carisendmailall();
                break;
            case 'babsmail':
                BabsSendMail();
                break;
            case 'babsmailAll':
                $scope.babsSendMailAll();
                break;
        }
    }

    $scope.carimail = function(type) {
        if ($scope.extrePaylasimIzni == 'X' && isdenetimcari == false) {
            $scope.mailProcessTitle = "carimail";
            $("#extrePaylasim").modal('show');
        } else {
            $scope.carisendmail();
        }
    }
    $scope.carisendmail = function() {

        carimailcount = 0;
        $scope.cariReqNetbk = [];
        $('#searchloadinggif2').show();
        $('#MailFeedBacks').modal({
            show: true,
            keyboard: false,
            backdrop: 'static'
        });

        var carimailnetwr = "";
        var lv_firstchar = "";
        var responsedata = JSON.parse(JSON.stringify($scope.cariresponse));
        for (var j in responsedata) {
            if (responsedata[j].ndkunnr[0].chbox) {
                carimailcount = carimailcount + 1;
            }
        }
        for (var i in responsedata) {
            $scope.cariReqNetbk = [];
            carimailnetwr = "";
            carimailnettr = "";
            lv_firstchar = "";
            var cariname = cariaccno = cariland = "";
            if (responsedata[i].ndkunnr[0].chbox) {
                var shkzgx;
                $scope.cariresponse[i].ndkunnr[0].chbox = false;
                if (responsedata[i].ndkunnr[0].statu == '9' || responsedata[i].ndkunnr[0].statu == '1' || responsedata[i].ndkunnr[0].statu == '3' || responsedata[i].ndkunnr[0].statu == '5' || responsedata[i].ndkunnr[0].statu == '7' || responsedata[i].ndkunnr[0].statu == '6' || responsedata[i].ndkunnr[0].statu == '4') {
                    $scope.cariReqNetbkType = '';
                    $scope.cariReqNetbk = [];
                    for (var j in responsedata[i].ndkunnr) {
                        if (responsedata[i].ndkunnr[j].row != "" && responsedata[i].ndkunnr[j].row != undefined) {
                            if (isNotEmpty(responsedata[i].ndkunnr[j].netwr)) {
                                $scope.cariReqNetbkType = 'X'
                                var item = {
                                    'row': responsedata[i].ndkunnr[j].row,
                                    'odk': responsedata[i].ndkunnr[j].odk,
                                    'rowtxttr': responsedata[i].ndkunnr[j].rowType,
                                    'rowtxten': responsedata[i].ndkunnr[j].rowTypeen,
                                    'netwr': responsedata[i].ndkunnr[j].netwr,
                                    'nettr': responsedata[i].ndkunnr[j].nettr,
                                    'valtr': responsedata[i].ndkunnr[j].valtr,
                                    'waers': responsedata[i].ndkunnr[j].waers,
                                    'shkzxt': responsedata[i].ndkunnr[j].shkzxt,
                                    'shkzx': responsedata[i].ndkunnr[j].shkzx,
                                    'shkzg': responsedata[i].ndkunnr[j].shkzg
                                }
                                $scope.cariReqNetbk.push(item);
                            }
                        } else {
                            if (isNotEmpty(responsedata[i].ndkunnr[j].netwr)) {
                                carimailnetwr = carimailnetwr + lv_firstchar + responsedata[i].ndkunnr[j].shkzg + "*" + responsedata[i].ndkunnr[j].netwr + "*" + responsedata[i].ndkunnr[j].waers;
                                if (responsedata[i].ndkunnr[j].shkzxt == '-') shkzgx = 'H';
                                else shkzgx = 'S';
                                carimailnettr = carimailnettr + lv_firstchar + shkzgx + "*" + responsedata[i].ndkunnr[j].nettr + "*" + "TRY";
                            }
                            lv_firstchar = "!";
                        }
                    }
                    cariaccno = responsedata[i].accno;
                    cariname = responsedata[i].accnm;
                    cariland = responsedata[i].land1;
                    if (responsedata[i].accno == undefined) {
                        cariaccno = $scope.cariresponse[i].ndkunnr[0].accno;
                        cariname = $scope.cariresponse[i].ndkunnr[0].accnm;
                        cariland = $scope.cariresponse[i].ndkunnr[0].land1;
                    }
                    if ($scope.selectedItemRange == 'openitems') {
                        $scope.carisendmailreq(carimailnetwr, carimailnettr, $scope.selectedBukrs, cariaccno, cariname, cariland, $scope.selectedAntar);
                    } else if ($scope.selectedItemRange == 'allitems') {
                        $scope.carisendmailreq(carimailnetwr, carimailnettr, $scope.selectedBukrs, cariaccno, cariname, cariland, $scope.rpselectedAntar2);
                    }
                } else {
                    $scope.cariresponse[i].mstat = '2';
                    $scope.mailUnsuccessCount = $scope.mailUnsuccessCount + 1;
                    $('#mailUnsuccessCount').text($scope.mailUnsuccessCount);
                    sendedmlcount = sendedmlcount + 1;
                    $scope.carimailqueue();
                }
            }
        }
        if (carimailcount == 0) {
            angular.element($("#babs")).scope().mailWarningShowingFunc('#babsmailwarning2');
            $('#searchloadinggif2').hide();
        }
    }

    $scope.carisendmailreq = function(csmNetstr, csmNettrstr, csmSirkod, csmAccno, csmName1, csmLand1, csmBudat, satirsayisi) {

        csmNetstr = csmNetstr.replace(/\s/g, '');
        csmNettrstr = csmNettrstr.replace(/\s/g, '');
        var denetim = 0;
        if (isdenetimcari) {
            denetim = 1;
        }
        var collectiveVkn = "";
        if ($('#collectiveVkn').is(":checked")) {
            collectiveVkn = "X";
        }
        var sperr_v = "";
        if ($('#sperr_v').is(":checked")) {
            sperr_v = "X";
        }
        var loevm_v = "";
        if ($('#loevm_v').is(":checked")) {
            loevm_v = "X";
        }

        var isbpid = 0;
        if (isbpidcari) {
            isbpid = 1;
            if (sparamType == 'VKN') {
                csmAccno = "";
            }
        }
        var isbpid = 0;
        if (isbpidcari) {
            isbpid = 1;
        }
        var borc_v = "";
        if ($('#cariborc').is(":checked")) {
            borc_v = "X";
        }
        var alacak_v = "";
        if ($('#carialacak').is(":checked")) {
            alacak_v = "X";
        }

        $http({
            url: 'a002.htm?request=carisendmail&dork=' + dork,
            method: "POST",
            data: $.param({
                "netwrstr": csmNetstr,
                "nettrstr": csmNettrstr,
                "sirkod": csmSirkod,
                "accno": csmAccno,
                "vknkod": vknkod,
                "name1": convertCharCode(csmName1),
                "land1": csmLand1,
                "budat": csmBudat,
                'odkkod': $scope.odkkod,
                'odkkodlast': $scope.odkkodlast,
                'odkkodMultiple': odkkodMultipleJson,
                'blart': $scope.blart,
                'blartlast': $scope.blartlast,
                'blartMultiple': blartMultipleJson,
                'umskzcase': $scope.selectedOdkRange,
                'blartcase': $scope.selectedBlartRange,
                'oitems': oitems,
                'sitems': sitems,
                'satitems': satitems,
                'musitems': musitems,
                "keydate1": $scope.caridates.keydate1,
                'gsber': $scope.selectedWorkAreaVal,
                'netbktype': $scope.cariReqNetbkType,
                'net': $scope.cariReqNetbk,
                'denetim': denetim,
                'bpid': isbpid,
                'sperr': sperr_v,
                'loevm': loevm_v,
                'vkncol': collectiveVkn,
                'bpid': isbpid,
                'cariborc': borc_v,
                'carialacak': alacak_v,
                'sparamType': sparamType,
                'exviw': $scope.extrePaylasim
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            $scope.extrePaylasim = "";
            sendedmlcount = sendedmlcount + 1;
            vknkod = vknkod.replace(/\s/g, '');
            if (response.data == 0) {
                var responsedata = JSON.parse(JSON.stringify($scope.cariresponse));
                if (baorbs == "BPID") {
                    for (var i in responsedata) {
                        if (responsedata[i].accno == csmAccno || responsedata[i].ndkunnr[0].accno == csmAccno || responsedata[i].accno == vknkod) {
                            $scope.cariresponse[i].statu = '1';
                            $scope.cariresponse[i].ndkunnr[0].statu = '1';
                            $scope.cariresponse[i].stext = 'ok-sign yellow';
                            $scope.cariresponse[i].ndkunnr[0].stext = 'ok-sign yellow';
                            $scope.cariresponse[i].mstat = '1';
                            $scope.mailSuccessCount = $scope.mailSuccessCount + 1;
                            $('#mailSuccessCount').text($scope.mailSuccessCount);
                        }
                    }
                } else {
                    for (var i in responsedata) {
                        if (responsedata[i].accno == csmAccno || responsedata[i].ndkunnr[0].accno == csmAccno || responsedata[i].accno == vknkod) {
                            $scope.cariresponse[i].statu = '1';
                            $scope.cariresponse[i].ndkunnr[0].statu = '1';
                            $scope.cariresponse[i].stext = 'ok-sign yellow';
                            $scope.cariresponse[i].ndkunnr[0].stext = 'ok-sign yellow';
                            $scope.cariresponse[i].mstat = '1';
                            $scope.mailSuccessCount = $scope.mailSuccessCount + 1;
                            $('#mailSuccessCount').text($scope.mailSuccessCount);
                        }
                    }
                }
            } else {
                var responsedata = JSON.parse(JSON.stringify($scope.cariresponse));
                if (baorbs == "BPID") {
                    for (var i in responsedata) {
                        if (responsedata[i].accno == csmAccno || responsedata[i].ndkunnr[0].accno == csmAccno) {
                            $scope.cariresponse[i].statu = '5';
                            $scope.cariresponse[i].ndkunnr[0].statu = '5';
                            $scope.cariresponse[i].stext = 'remove-sign red';
                            $scope.cariresponse[i].ndkunnr[0].stext = 'remove-sign red';
                            $scope.cariresponse[i].mstat = '2';
                            $scope.mailUnsuccessCount = $scope.mailUnsuccessCount + 1;
                            $('#mailUnsuccessCount').text($scope.mailUnsuccessCount);
                        }
                    }
                } else {
                    for (var i in responsedata) {
                        if (responsedata[i].accno == csmAccno || responsedata[i].ndkunnr[0].accno == csmAccno) {
                            $scope.cariresponse[i].statu = '5';
                            $scope.cariresponse[i].ndkunnr[0].statu = '5';
                            $scope.cariresponse[i].stext = 'remove-sign red';
                            $scope.cariresponse[i].ndkunnr[0].stext = 'remove-sign red';
                            $scope.cariresponse[i].mstat = '2';
                            $scope.mailUnsuccessCount = $scope.mailUnsuccessCount + 1;
                            $('#mailUnsuccessCount').text($scope.mailUnsuccessCount);
                        }
                    }
                }
            }
            $scope.carimailqueue();
        }, function(response) {}).catch(function(response) {
            if (satirsayisi == undefined) {
                if (satirsayisi >= 0) {
                    $scope.carisendmailall((satirsayisi + 1))
                }
                if ((satirsayisi + 1) >= $scope.cariresponse.length) {
                    $('#searchloadinggif2').hide();
                }
            }
            console.error('Error : ', response.status, response.data);
        });
    }
    $scope.carimailAll = function() {
        if ($scope.extrePaylasimIzni == 'X' && $scope.isdenetimcari == false) {
            $scope.mailProcessTitle = "carimailAll";
            $("#extrePaylasim").modal('show');
        } else {
            $scope.carisendmailall();
        }
    }
    $scope.carisendmailall = function(tur) {
        carimailcount = 0;
        var listegonderileceksira = 0;
        if (tur == "" || tur == undefined) {
            listegonderileceksira = 0;
        } else {
            listegonderileceksira = tur;
        }
        $('#searchloadinggif2').show();
        $('#MailFeedBacks').modal({
            show: true,
            keyboard: false,
            backdrop: 'static'
        });
        var carimailnetwr = "";
        var lv_firstchar = "";
        var responsedata = JSON.parse(JSON.stringify($scope.cariresponse));
        carimailcount = responsedata.length;

        for (var i in responsedata) {

            carimailnetwr = "";
            carimailnettr = "";
            lv_firstchar = "";
            $scope.cariresponse[i].ndkunnr[0].chbox = false;
            if (responsedata[i].ndkunnr[0].statu == '9' || responsedata[i].ndkunnr[0].statu == '5' || responsedata[i].ndkunnr[0].statu == '4') {
                $scope.cariReqNetbk = [];
                $scope.cariReqNetbkType = "";
                for (var j in responsedata[i].ndkunnr) {
                    if (responsedata[i].ndkunnr[j].row != "") {
                        if (isNotEmpty(responsedata[i].ndkunnr[j].netwr)) {
                            if (i == listegonderileceksira) {
                                $scope.cariReqNetbkType = 'X'
                                var item = {
                                    'row': responsedata[i].ndkunnr[j].row,
                                    'odk': responsedata[i].ndkunnr[j].odk,
                                    'rowtxttr': responsedata[i].ndkunnr[j].rowType,
                                    'rowtxten': responsedata[i].ndkunnr[j].rowTypeen,
                                    'netwr': responsedata[i].ndkunnr[j].netwr,
                                    'nettr': responsedata[i].ndkunnr[j].nettr,
                                    'waers': responsedata[i].ndkunnr[j].waers,
                                    'shkzxt': responsedata[i].ndkunnr[j].shkzxt,
                                    'shkzx': responsedata[i].ndkunnr[j].shkzx,
                                    'shkzg': responsedata[i].ndkunnr[j].shkzg
                                }
                                $scope.cariReqNetbk.push(item);
                            }
                        }
                    } else {
                        listegonderileceksira = tur = 0;
                        if (isNotEmpty(responsedata[i].ndkunnr[j].netwr)) {
                            carimailnetwr = carimailnetwr + lv_firstchar + responsedata[i].ndkunnr[j].shkzg + "*" + responsedata[i].ndkunnr[j].netwr + "*" + responsedata[i].ndkunnr[j].waers;
                            carimailnettr = carimailnettr + lv_firstchar + responsedata[i].ndkunnr[j].shkzg + "*" + responsedata[i].ndkunnr[j].nettr + "*" + "TRY";
                        }
                        lv_firstchar = "!";
                        if ($scope.selectedItemRange == 'openitems') {
                            $scope.carisendmailreq(carimailnetwr, carimailnettr, $scope.selectedBukrs, responsedata[i].accno, responsedata[i].accnm, responsedata[i].land1, $scope.selectedAntar, listegonderileceksira);
                        } else if ($scope.selectedItemRange == 'allitems') {
                            $scope.carisendmailreq(carimailnetwr, carimailnettr, $scope.selectedBukrs, responsedata[i].accno, responsedata[i].accnm, responsedata[i].land1, $scope.rpselectedAntar2, listegonderileceksira);
                        }
                    }
                }
                if ($scope.cariReqNetbkType == 'X') {
                    cariaccno = responsedata[i].accno;
                    cariname = responsedata[i].accnm;
                    cariland = responsedata[i].land1;
                    if (cariaccno == undefined || cariaccno == "" || cariname == undefined || cariname == "" || cariland == undefined || cariland == "") {
                        cariaccno = $scope.cariresponse[i].ndkunnr[0].accno;
                        cariname = $scope.cariresponse[i].ndkunnr[0].accnm;
                        cariland = $scope.cariresponse[i].ndkunnr[0].land1;
                    }
                    if ($scope.selectedItemRange == 'openitems') {
                        $scope.carisendmailreq(carimailnetwr, carimailnettr, $scope.selectedBukrs, responsedata[i].accno, responsedata[i].accnm, cariland, $scope.selectedAntar, listegonderileceksira);
                    } else if ($scope.selectedItemRange == 'allitems') {
                        $scope.carisendmailreq(carimailnetwr, carimailnettr, $scope.selectedBukrs, responsedata[i].accno, responsedata[i].accnm, cariland, $scope.rpselectedAntar2, listegonderileceksira);
                    }
                    cariaccno = "";
                    cariname = "";
                    cariland = "";
                }
            } else {
                if (tur == undefined || tur == "") {
                    $scope.cariresponse[i].mstat = '2';
                    $scope.mailUnsuccessCount = $scope.mailUnsuccessCount + 1;
                    $('#mailUnsuccessCount').text($scope.mailUnsuccessCount);
                    sendedmlcount = sendedmlcount + 1;
                    $scope.carimailqueue();
                }
            }
        }
    }

    $scope.BabsSendMailAjax = function(mStcd1, mStcd2, mName1, mLand1, mNetwr, mWaers, mDcoun) {
        var responsedata = JSON.parse(JSON.stringify($scope.babsresponse));
        if (wrongRecords) {
            if (mStcd1 != undefined) {
                mStcd1 = mStcd1.replace(/\s/g, '');
            }
            if (mStcd2 != undefined) {
                mStcd2 = mStcd2.replace(/\s/g, '');
            }
            if (mLand1 != undefined) {
                mLand1 = mLand1.replace(/\s/g, '');
            }
            if (sirkod != undefined) {
                sirkod = sirkod.replace(/\s/g, '');
            }
            if (maliyil != undefined) {
                maliyil = maliyil.replace(/\s/g, '');
            }
            if (maliay != undefined) {
                maliay = maliay.replace(/\s/g, '');
            }
            if (mNetwr == undefined) {
                mNetwr = "0.00"
            }
            if (mDcoun != undefined) {
                mDcoun = mDcoun.replace(/\s/g, '');
            }
            if (mWaers != undefined) {
                mWaers = mWaers.replace(/\s/g, '');
            }
            $scope.faturaPaylasim = "";
            if ($scope.faturaPaylasim != undefined) {
                $scope.faturaPaylasim = $scope.faturaPaylasim.replace(/\s/g, '');
            } else {
                $scope.faturaPaylasim = "X";
            }
            $scope.faturaPaylasim = $scope.faturaPaylasim.replace(/\s/g, '');
            $http({
                url: 'a002.htm?request=babssendmail&baorbs=' + lv_mtype,
                method: "POST",
                data: $.param({
                    'stcd1': mStcd1,
                    'stcd2': mStcd2,
                    'name1': convertCharCode(mName1),
                    'land1': mLand1,
                    'bukrs': sirkod,
                    'gjahr': maliyil,
                    'perio': maliay,
                    'netwr': mNetwr,
                    'waers': mWaers,
                    'dcoun': mDcoun,
                    'ftrpr': $scope.faturaPaylasim
                }),
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                },
                timeout: canceller.promise
            }).then(function(response) {
                if (response.data == 0) {
                    $('.babs-response-table tbody .babs-response-main').each(function() {
                        if ($(this).find('td:nth-child(3)').text() == mStcd2) {
                            $(this).find('td:nth-child(2) span').removeClass('glyphicon-share green red yellow white').addClass('glyphicon-ok-sign yellow');
                        }
                    });
                    for (var i in responsedata) {
                        if ($scope.babsresponse[i].vkn == mStcd2) {
                            $scope.babsresponse[i].statu = '1';
                            $scope.babsresponse[i].statutext = 'ok-sign yellow';
                            $scope.babsresponse[i].mailstat = '1';
                        }
                    }
                    $scope.mailSuccessCount = $scope.mailSuccessCount + 1;
                    $('#mailSuccessCount').text($scope.mailSuccessCount);
                    $scope.controlMailSending();
                } else {
                    $('.babs-response-table tbody .babs-response-main').each(function() {
                        if ($(this).find('td:nth-child(3)').text() == mStcd2) {
                            $(this).find('td:nth-child(2) span').removeClass('glyphicon-share green red yellow white').addClass('glyphicon-remove-sign red');
                        }
                    });
                    for (var i in responsedata) {
                        if ($scope.babsresponse[i].vkn == mStcd2) {
                            $scope.babsresponse[i].statu = '5';
                            $scope.babsresponse[i].statutext = 'remove-sign red';
                            $('#mailUnsuccess #munsuccess').append('<li style="border-bottom:1px solid #eee;height:30px;line-height:30px;"><span class="glyphicon glyphicon-' + $scope.babsresponse[i].statutext + '" title="' +
                                angular.element($("#babs")).scope().sdil[98] + " " + angular.element($("#babs")).scope().sdil[99] + '" style="cursor:help;margin-right:10px;" aria-hidden="true"></span><span style="margin-right:10px;min-width:135px;display:inline-block;"><span style="margin-right:5px;font-weight:bold">' +
                                angular.element($("#babs")).scope().sdil[103] + '</span> ' + $scope.babsresponse[i].vkn + ' - ' + $scope.babsresponse[i].ad + '</span></span></li>');

                        }
                    }
                    $scope.mailUnsuccessCount = $scope.mailUnsuccessCount + 1;
                    $('#mailUnsuccessCount').text($scope.mailUnsuccessCount);
                    $scope.controlMailSending();
                }
            }, function(response) {}).catch(function(response) {
                console.error('Error : ', response.status, response.data);
            });
        } else {
            $scope.mailWarningShowingFunc('#babsmailwarning');
            $scope.controlMailSending();
        }
    }

    $scope.MailStatRefresh = function() {
        var responsedata = JSON.parse(JSON.stringify($scope.babsresponse));
        var responsedata2 = JSON.parse(JSON.stringify($scope.cariresponse));
        $scope.mailSuccessCount = 0;
        $scope.mailUnsuccessCount = 0;
        sendedmlcount = 0;
        carimailcount = 0;
        $('#mailSuccessCount').text($scope.mailSuccessCount);
        $('#mailUnsuccessCount').text($scope.mailUnsuccessCount);
        $('#mailUnsuccess #munsuccess').html('');
        $('#mailSuccessCount').html('');
        $('#mailUnsuccessCount').html('');
        $('.nav-tabs a[href="#mailSuccess"]').tab('show');
        mailsendible = true;
        fbcheckedfields = 0;
        checkedfields = 0;
        $http({
            url: 'a002.htm?request=refreshmailqueue&baorbs=',
            method: "POST",
            data: $.param({}),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {},
            function(response) { // optional
                angular.element($("#babs")).scope().CancelAjaxRequest();
            }).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
        $('#searchloadinggif2').css('display', 'none');
        for (var i in responsedata) {
            $scope.babsresponse[i].mailstat = '0';
        }
        for (var i in responsedata2) {
            $scope.cariresponse[i].mstat = '0';
        }
    }

    $scope.RefreshAllJson = function() {
        $scope.babsresponse = "";
        $scope.babswrongresponse = "";
        $scope.babsreport = "";
        $scope.babsdecreport = "";
        $scope.babsdetailresponse = "";
        $scope.satkodresponse = "";
        $scope.bpidkodresponse = "";
        $scope.muskodresponse = "";
        $scope.sirkodresponse = "";
        $scope.cariresponse = "";
        $scope.cariextreresponse = "";
        $scope.cariextredetail = "";
        $scope.cariextredevir = "";
        $scope.carireport = "";
        $scope.cariresponsedetail = "";
        $scope.caricektoplam = "";
        $scope.cariname1 = "";
        $scope.caristcd1 = "";
        $scope.cariland1 = "";
    }

    $scope.controlMailSending = function() {
        fbcheckedfields += 1;
        if (checkedfields == fbcheckedfields) {
            /*  Mail Gönderme İşlemleri Bittiğinde  */
            if ($scope.mailSuccessCount == 0) {
                $('.nav-tabs a[href="#mailUnsuccess"]').tab('show');
            }
            $('#searchloadinggif2').css('display', 'none');
            fbcheckedfields = 0;
            checkedfields = 0;
            mailsendible = true;
            $http({
                url: 'a002.htm?request=refreshmailqueue&baorbs=',
                method: "POST",
                data: $.param({}),
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                },
                timeout: canceller.promise
            }).then(function(response) {}, function(response) { // optional

            }).catch(function(response) {
                console.error('Error :', response.status, response.data);
            });
        }
    }

    $scope.mailWarningShowingFunc = function(elem) {
        if (!mailWarningShowing) {
            $scope.paintWrongRecords();
            mailWarningShowing = true;
            $(elem).popover();
            $(elem).trigger('click');
            setTimeout(function() {
                $(elem).trigger('click');
                mailWarningShowing = false;
            }, 2500);
        }
    }
    $scope.babsSendMailAll = function() {
        var mStcd1 = "",
            mStcd2 = "",
            mName1 = "",
            mLand1 = "",
            mWaers = "",
            mDcoun = "",
            mNetwr = "";
        $('#searchloadinggif2').css('display', 'block');
        $('#MailFeedBacks').modal({
            show: true,
            keyboard: false,
            backdrop: 'static'
        });
        if (mailsendible && !babswaitingrequest) {
            mailsendible = false;
            var responsedata = JSON.parse(JSON.stringify($scope.babsresponse));
            checkedfields = responsedata.length;
            for (var i in responsedata) {
                if (($scope.babsresponse[i].statu == '9' || $scope.babsresponse[i].statu == '5' || $scope.babsresponse[i].statu == '4') && !isbabsrefusedreport) {
                    mStcd1 = $scope.babsresponse[i].vergidaire;
                    mStcd2 = $scope.babsresponse[i].vkn;
                    mName1 = $scope.babsresponse[i].ad;
                    mLand1 = $scope.babsresponse[i].ulke;
                    mNetwr = $scope.babsresponse[i].bstutsort;
                    mWaers = $scope.babsresponse[i].pb;
                    mDcoun = $scope.babsresponse[i].faturaadet;
                    angular.element($("#babs")).scope().BabsSendMailAjax(mStcd1, mStcd2, mName1, mLand1, mNetwr, mWaers, mDcoun);

                } else if ($scope.babsresponse[i].statu == '3' && isbabsrefusedreport) {
                    mStcd1 = $scope.babsresponse[i].vergidaire;
                    mStcd2 = $scope.babsresponse[i].vkn;
                    mName1 = $scope.babsresponse[i].ad;
                    mLand1 = $scope.babsresponse[i].ulke;
                    mNetwr = $scope.babsresponse[i].refusedbstut;
                    mWaers = $scope.babsresponse[i].pb;
                    mDcoun = $scope.babsresponse[i].refusedadet;
                    mNetwr = mNetwr.replace(/\./g, '');
                    mNetwr = mNetwr.replace(/\,/g, '.');
                    angular.element($("#babs")).scope().BabsSendMailAjax(mStcd1, mStcd2, mName1, mLand1, mNetwr, mWaers, mDcoun);
                } else {
                    angular.element($("#babs")).scope().BabsCantSendMail($scope.babsresponse[i].vkn);
                }
            }
        }
    }

    $scope.hideResponseTableFields = function() {
        $('#drpdwn1 li input[type=checkbox]').each(function() {
            var indexofel = $('#drpdwn1 li input[type=checkbox]').index($(this));
            indexofel += 2;
            if ($(this).prop("checked") == false) {
                $('.babs-response-table tbody .babs-response td:nth-child(' + indexofel + ')').css("display", "none");
                $('.babs-response-table tbody .babs-response-detail td:nth-child(' + indexofel + ')').css("display", "none");
            } else {
                $('.babs-response-table tbody .babs-response td:nth-child(' + indexofel + ')').show();
                $('.babs-response-table tbody .babs-response-detail td:nth-child(' + indexofel + ')').show();
            }
        });
    }

    $scope.babsDetailReviewRequest = function(accno, vkno, btype) {
        $scope.babsresponsedetail = '';
        $http({
            url: 'a002.htm?request=babsresponsedetailreview&baorbs=' + lv_mtype,
            method: "POST",
            data: $.param({
                'sirkod': $scope.selectedBukrs,
                'maliay': maliay,
                'maliyil': maliyil,
                'accno': accno,
                'vkn': vkno,
                'btype': btype
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            $scope.babsresponsedetail = response.data;

        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }

    $scope.muskodSearchChange = function() {
        $scope.muskodSearchFish = $scope.muskodSearchFish.replace('i', 'İ');
    }
    $scope.satkodSearchChange = function() {
        $scope.satkodSearchFish = $scope.satkodSearchFish.replace('i', 'İ');
    }
    $scope.searchkodSearchChange = function() {
        $scope.searchkodSearchFish = $scope.searchkodSearchFish.replace('i', 'İ');
    }

    $scope.bpidkodSearchRequest = function() {
        $('#searchloadinggif').css('display', 'block');
        $http({
            url: 'a002.htm?request=bpidkodsearchrequest',
            method: "POST",
            data: $.param({
                'searchname1': $scope.searchName1,
                'searchrows': $scope.searchRows,
                'sirkod': $scope.searchSirkod
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            $scope.bpidkodresponse = response.data;
            $scope.searchName1 = '';
            $('#muskod-response-container').show();
            $('#searchloadinggif').css('display', 'none');
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }

    $scope.muskodSearchRequest = function() {
        $scope.muskodresponse = "";
        $scope.satkodresponse = "";
        $scope.sirkodresponse = "";
        $('#searchloadinggif').css('display', 'block');
        $http({
            url: 'a002.htm?request=muskodsearchrequest',
            method: "POST",
            data: $.param({
                'searchname1': $scope.searchName1,
                'searchrows': $scope.searchRows,
                'sirkod': $scope.searchSirkod
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            $scope.muskodresponse = response.data;
            $scope.searchName1 = '';
            $('#muskod-response-container').show();
            $('#searchloadinggif').css('display', 'none');
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }

    $scope.satkodSearchRequest = function() {
        $scope.satkodresponse = "";
        $scope.muskodresponse = "";
        $scope.sirkodresponse = "";
        $('#searchloadinggif').css('display', 'block');
        $http({
            url: 'a002.htm?request=satkodsearchrequest',
            method: "POST",
            data: $.param({
                'searchname1': $scope.searchName1,
                'searchrows': $scope.searchRows,
                'sirkod': $scope.searchSirkod
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            $scope.satkodresponse = response.data;
            $scope.searchName1 = '';
            $('#satkod-response-container').show();
            $('#searchloadinggif').css('display', 'none');
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }
    $scope.abnkodSearchRequest = function() {
        $scope.satkodresponse = "";
        $scope.muskodresponse = "";
        $scope.sirkodresponse = "";
        $('#searchloadinggif').css('display', 'block');
        $http({
            url: 'a002.htm?request=abnkodsearchrequest',
            method: "POST",
            data: $.param({
                'searchname1': $scope.searchName1,
                'searchrows': $scope.searchRows,
                'sirkod': $scope.searchSirkod
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            $scope.muskodresponse = response.data;
            $scope.searchName1 = '';
            $('#satkod-response-container').show();
            $('#searchloadinggif').css('display', 'none');
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }

    $scope.sirkodSearchRequest = function() {
        $scope.satkodresponse = "";
        $scope.bpidkodresponse = "";
        $scope.muskodresponse = "";
        $scope.sirkodresponse = "";
        $http({
            url: 'a002.htm?request=sirkodsearchrequest',
            method: "POST",
            data: $.param({}),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            $scope.sirkodresponse = response.data;
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }
    $scope.statuSearchRequest = function() {
        $http({
            url: 'a002.htm?request=staturequest',
            method: "POST",
            data: $.param({
                userspras: $scope.userspras
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            if ($scope.userspras == '' || $scope.userspras == 'TR') {
                response.data.push({
                    ddtext: "Tüm Kayıtlar",
                    ddvalue: ""
                });
            } else {
                response.data.push({
                    ddtext: "All Data",
                    ddvalue: ""
                });
            }
            $scope.staturesponse = response.data;
            $scope.ssStatuResponse = true;
            if ($scope.userspras == '' || $scope.userspras == 'TR') {
                $scope.selectedStatu = 'Tüm Kayıtlar';
            } else {
                $scope.selectedStatu = 'All Data';
            }
            $scope.setStatu('');
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }

    $scope.setFirstLastDayOfMonth = function() {

        var buffermn = getMonthNumber($scope.smonth);
        var lastday = getLastDay($scope.syear, parseInt(buffermn));
        $scope.rpselectedAntar = '01.' + buffermn + '.' + $scope.syear;
        if (parseInt(lastday) != 28) {
            $scope.rpselectedAntar2 = (parseInt(lastday) + 1) + '.' + buffermn + '.' + $scope.syear;
        } else {
            $scope.rpselectedAntar2 = (parseInt(lastday)) + '.' + buffermn + '.' + $scope.syear;
        }
    }
    $scope.statuSearchReportRequest = function() {
        $http({
            url: 'a002.htm?request=staturequest',
            method: "POST",
            data: $.param({
                userspras: $scope.userspras
            }),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            if ($scope.userspras == '' || $scope.userspras == 'TR') {
                response.data.push({
                    ddtext: "Tüm Kayıtlar",
                    ddvalue: ""
                });
            } else {
                response.data.push({
                    ddtext: "All Data",
                    ddvalue: ""
                });
            }
            $scope.staturesponse = response.data;
            $scope.ssStatuResponse = false;
            if (contentclass == '') {
                if ($scope.userspras == '' || $scope.userspras == 'TR') {
                    $scope.selectedStatu = 'Tüm Kayıtlar';
                } else {
                    $scope.selectedStatu = 'All Data';
                }
                $scope.setStatu('');
            } else if (contentclass == 'ttlrcnt') {
                $scope.setStatu('');
                contentclass = '';
            } else if (contentclass == 'senrcnt') {
                $scope.setStatu('0');
                contentclass = '';
            } else if (contentclass == 'unsrcnt') {
                $scope.setStatu('4');
                contentclass = '';
            } else if (contentclass == 'exprcnt') {
                $scope.setStatu('10');
                contentclass = '';
            } else if (contentclass == 'ansrcnt') {
                $scope.setStatu('9');
                contentclass = '';
            } else if (contentclass == 'acprcnt') {
                $scope.setStatu('1');
                contentclass = '';
            } else if (contentclass == 'refrcnt') {
                $scope.setStatu('2');
                contentclass = '';
            } else if (contentclass == 'revrcnt') {
                $scope.setStatu('11');
                contentclass = '';
            } else if (contentclass == 'cancel') {
                $scope.setStatu('5');
                contentclass = '';
            } else if (contentclass == 'concerned') {
                $scope.setStatu('3');
                contentclass = '';
            } else {
                $scope.setStatu('');
                contentclass = '';
            }
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }
    $scope.statuSearchBeyanRequest = function() {
        $scope.butxtRequest();
        $http({
            url: 'a002.htm?request=beyanstaturequest',
            method: "POST",
            data: $.param({}),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            timeout: canceller.promise
        }).then(function(response) {
            $scope.staturesponse = response.data;
            $scope.ssStatuResponse = true;
            $scope.setBeyanStatu(0);
        }, function(response) {}).catch(function(response) {
            console.error('Error :', response.status, response.data);
        });
    }
    $scope.GetBstutsort = function(mStcd2) {
        mStcd2 = mStcd2.replace(/\s/g, '');
        var responsedata = JSON.parse(JSON.stringify($scope.babsresponse));
        for (var i in responsedata) {
            if (responsedata[i].vkn == mStcd2) {
                return responsedata[i].bstutsort;
            }
        }
    }
    $scope.GetmDcoun = function(mStcd2) {
        var responsedata = JSON.parse(JSON.stringify($scope.babsresponse));
        mStcd2 = mStcd2.replace(/\s/g, '');
        for (var i in responsedata) {
            if (responsedata[i].vkn == mStcd2) {
                return responsedata[i].refusedadet;
            }
        }
    }
    $scope.GetmNetwr = function(mStcd2) {
        var responsedata = JSON.parse(JSON.stringify($scope.babsresponse));
        mStcd2 = mStcd2.replace(/\s/g, '');
        for (var i in responsedata) {
            if (responsedata[i].vkn == mStcd2) {
                return responsedata[i].refusedbstut;
            }
        }

    }
    $scope.setStatu = function(index) {
        if (index.length == 0) {
            if ($scope.userspras == '' || $scope.userspras == 'TR') {
                $scope.selectedStatu = 'Tüm Kayıtlar';
            } else {
                $scope.selectedStatu = 'All Data';
            }
            $scope.selectedStatuVal = '';
        } else {
            $scope.selectedStatu = $scope.staturesponse[index].ddtext;
            $scope.selectedStatuVal = $scope.staturesponse[index].ddvalue;
        }
    }
    $scope.setBeyanStatu = function(index) {
        $scope.selectedStatu = $scope.staturesponse[index].ddtext;
        $scope.selectedStatuVal = $scope.staturesponse[index].ddvalue;
    }

    $scope.openFields = function(index) {
        if (!isbabsrefusedreport) {
            if (aretherewrongrec) {
                index += 1;
            }
            if (openfield[index] != 1) {
                openfield[index] = 1
            } else {
                openfield[index] = 0
            }
            for (var i = 0; i < openfield.length; i += 1) {

                if (openfield[i] == 1) {
                    openfieldcount = 1;
                }
            }
        }

        if (openfieldcount > 0) {

            if (ifCariNoChbx == false) {
                $scope.chCariNo = true;
            }
            if (ifDetayChbx == false) {
                $scope.chDetay = true;
                $scope.chPrint = false;
            }
            $scope.chbxEach();

        } else if (openfieldcount == 0) {
            if (!isbabsrefusedreport) {
                $scope.chPrint = true;
            }
            $scope.chCariNo = false;
            $scope.chDetay = false;
            $scope.chbxEach();
            openfield = [];
            ifCariNoChbx = false;
            ifDetayChbx = false;
        }
        openfieldcount = 0;

    }
    $scope.closeFields = function() {
        babsSearchCurrPage = 1;
        openfieldcount = 0;
        openfield = [];
        $scope.openFields();
        $scope.chbxEach();
        $(".babs-response-detail").remove();
        $(".babs-response").remove();
        $("#babs-ch-selectall").prop('checked', false);
        $scope.paintWrongRecords();
    }

    $scope.paintWrongRecords = function() {
        $('.babs-response-table tbody .babs-response-main').each(function() {
            if ($(this).find('td:nth-child(3)').text() == '0000000001') {
                $(this).css('background-color', '#D44C25');
                $(this).css('color', '#fff !important');
                $(this).find('td:nth-child(2) span').css('color', '#fff');
            }
        });
    }
    $scope.chbxEach = function() {
        $('#drpdwn1 li input[type=checkbox]').each(function() {
            var indexofel = $('#drpdwn1 li input[type=checkbox]').index($(this));
            indexofel += 2;
            if ($(this).prop("checked") == false) {
                $('.babs-response-table tbody .babs-response td:nth-child(' + indexofel + ')').css("display", "none");
                $('.babs-response-table tbody .babs-response-detail td:nth-child(' + indexofel + ')').css("display", "none");
            } else {
                $('.babs-response-table tbody .babs-response td:nth-child(' + indexofel + ')').show();
                $('.babs-response-table tbody .babs-response-detail td:nth-child(' + indexofel + ')').show();
            }
        });
    }

    $scope.createBabsExcel = function() {
        $('#excelContainer #babs-response-excel tbody').html('');
        var tablestr = '';
        var responsedata = JSON.parse(JSON.stringify($scope.babsresponse));
        for (var i in responsedata) {
            tablestr += '<tr>';
            tablestr += "<td>'" + responsedata[i].vkn + "</td><td>" + responsedata[i].ad + "</td><td>" + responsedata[i].vergidaire + "</td><td>" + responsedata[i].ulke + "</td><td>" + responsedata[i].bstut + "</td><td>" + responsedata[i].pb + "</td><td>" + responsedata[i].faturaadet + "</td>";
            tablestr += '</tr>';
        }

        $('#excelContainer #babs-response-excel tbody').append(tablestr);
        var isIE = false;
        if (navigator.userAgent.indexOf('MSIE') !== -1 || navigator.appVersion.indexOf('Trident/') > 0) {
            isIE = true;
        }
        if (isIE) {
            toCSV('babs-response-excel');
        } else {
            tableToExcel('babs-response-excel', 'BA/BS Mutabakat');
        }
    }
    $scope.createReBabsExcel = function() {
        $('#excelContainer #babs-re-response-excel tbody').html('');
        var tablestr = '';
        var responsedata = JSON.parse(JSON.stringify($scope.babsresponse));
        for (var i in responsedata) {
            tablestr += '<tr>';
            if (responsedata[i].stcd2[0] == "0") {
                tablestr += "<td>'" + responsedata[i].stcd2;
            } else {
                tablestr += "<td>" + responsedata[i].stcd2;
            }
            tablestr += "</td><td>" + responsedata[i].name1 + "</td><td>'" + responsedata[i].formn + "</td><td>" + responsedata[i].seqno + "</td><td>" + responsedata[i].mstxt + "</td><td>" + responsedata[i].netwr + "</td><td>" + responsedata[i].waers + "</td><td>" + responsedata[i].dcoun + "</td><td>" + responsedata[i].erdat + "</td><td>" + responsedata[i].appdt + "</td><td>" + responsedata[i].ernam + "</td><td>" + responsedata[i].contc + "</td><td>" + responsedata[i].rplyn + "</td>";
        }

        $('#excelContainer #babs-re-response-excel tbody').append(tablestr);
        var isIE = false;
        if (navigator.userAgent.indexOf('MSIE') !== -1 || navigator.appVersion.indexOf('Trident/') > 0) {
            isIE = true;
        }
        if (isIE) {
            toCSV('babs-re-response-excel');
        } else {
            tableToExcel('babs-re-response-excel', 'BA/BS Mutabakat');
        }
    }
	
	
		$scope.mutabakatstatu = function (index){
		switch (index) {
            case "1": return $scope.dil[427];break;
            case "2": return $scope.dil[428];break;
            case "3": return $scope.dil[429];break;
            case "4": return $scope.dil[430];break;
            case "5": return $scope.dil[431];break;
            case "6": return $scope.dil[432];break;
            case "7": return $scope.dil[433];break;
            case "8": return $scope.dil[434];break;
            case "9": return $scope.dil[435];break;
            case "10": return $scope.dil[436];break;
            case "11": return $scope.dil[437];break;
            case "12": return $scope.dil[438];break;
		default:
                return "" ;break;
        }

	}
	
	
	 $scope.yillikreportexcelexport = function () {
		$('#cari-response-extre-excel tbody').html('');
        $('#cari-response-extre-excel thead').html('');
		
		
		
		var lv_head = "";
        lv_head = "<tr> <th></th> <th></th> <th></th> <th></th> <th></th> <th></th> <th></th> <th></th> <th></th> <th></th> <th></th> <th></th> <th></th> <th></th>   <th  style='text-align: center;'>"+ $scope.dil[439]+"</th> <th></th> <th></th><th></th> <th></th><th></th> <th></th><th></th> <th></th><th></th> <th></th><th></th> <th></th><th></th> <th></th><th></th> <th></th><th></th> <th></th><th></th> <th></th><th></th> <th></th><th></th> <th></th><th></th> <th></th><th></th> <th></th></tr>";
        
		lv_head = lv_head + "<tr> <th></th> <th></th>  "+
					   "<th style='text-align: center;'>"+$scope.dil[51]+"</th><th></th>"+
							  
					   "<th style='text-align: center;'>"+$scope.dil[52]+"</th><th></th>" +
							
				       "<th style='text-align: center;'>"+$scope.dil[53]+"</th><th></th>" +
							
					   "<th style='text-align: center;'>"+$scope.dil[54]+"</th><th></th>" +
							
					   "<th  style='text-align: center;'>"+$scope.dil[55]+"</th><th></th>"+
							
					   "<th style='text-align: center;'>"+$scope.dil[56]+"</th><th></th>" +
							
					   "<th style='text-align: center;' >"+$scope.dil[57]+"</th><th></th>"+
							
					   "<th  style='text-align: center;'>"+$scope.dil[58]+"</th><th></th>"+
							
					   "<th  style='text-align: center;'>"+$scope.dil[59]+"</th><th></th>"+
							
					   "<th  style='text-align: center;'>"+$scope.dil[60]+"</th><th></th>"+
					   
					   "<th  style='text-align: center;'>"+$scope.dil[61]+"</th><th></th>"+
							
					   "<th  style='text-align: center;'>"+$scope.dil[62]+"</th><th></th>      <th></th> <th></th></tr>";
					   
					   
					   
			lv_head = lv_head + "<tr> <th></th> <th></th>   <th style='text-align: center;'>"+ $scope.yillikraporadet.ocak +"</th> <th></th>"+
							  
									   "<th style='text-align: center;'>"+ $scope.yillikraporadet.subat +"</th> <th></th>"+
											
									   "<th style='text-align: center;'>"+ $scope.yillikraporadet.mart+"</th> <th></th>"+
											
									   "<th style='text-align: center;'>"+ $scope.yillikraporadet.nisan +"</th> <th></th>"+
											
									   "<th style='text-align: center;'>"+ $scope.yillikraporadet.mayis+"</th> <th></th>"+
											
									   "<th style='text-align: center;'>"+ $scope.yillikraporadet.haziran+"</th> <th></th>"+
											
									   "<th style='text-align: center;'>"+ $scope.yillikraporadet.temmuz+"</th> <th></th>"+
											
									   "<th style='text-align: center;'>"+ $scope.yillikraporadet.agustos+"</th> <th></th>"+
											
									   "<th style='text-align: center;'>"+ $scope.yillikraporadet.eylul+"</th> <th></th>"+
											
									   "<th style='text-align: center;'>"+ $scope.yillikraporadet.ekim+"</th> <th></th>"+
									   
									   "<th style='text-align: center;'>"+ $scope.yillikraporadet.kasim+"</th> <th></th>"+
											
									   "<th style='text-align: center;'>"+ $scope.yillikraporadet.aralik+"</th><th></th> <th></th> </tr>";
									   
					   
					   
		lv_head = lv_head + "<tr> <th></th> <th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th></tr>";	   
					   					  
		lv_head = lv_head + "<tr><th>"+$scope.dil[186]+"</th>"+
					   "<th>"+$scope.dil[326]+"</th>"+
					   "<th>"+$scope.dil[110]+"</th>"+
					   "<th>"+$scope.dil[420]+"</th>"+
							  
					   "<th>"+$scope.dil[51]+"</th>"+
					   "<th>"+$scope.dil[51]+ " "+$scope.dil[94] +"</th>"+
							  
					   "<th>"+$scope.dil[52]+"</th>"+
					   "<th>"+$scope.dil[52]+ " "+$scope.dil[94] +"</th>"+
							 
				       "<th>"+$scope.dil[53]+"</th>"+
				 	   "<th>"+$scope.dil[53]+ " "+$scope.dil[94] +"</th>"+
							 
					   "<th>"+$scope.dil[54]+"</th>"+
					   "<th>"+$scope.dil[54]+ " "+$scope.dil[94] +"</th>"+
							
					   "<th>"+$scope.dil[55]+"</th>"+
					   "<th>"+$scope.dil[55]+ " "+$scope.dil[94] +"</th>"+
							 
					   "<th>"+$scope.dil[56]+"</th>"+
					   "<th>"+$scope.dil[56]+ " "+$scope.dil[94] +"</th>"+
							
					   "<th>"+$scope.dil[57]+"</th>"+
					   "<th>"+$scope.dil[57]+ " "+$scope.dil[94]+"</th>"+
							
					   "<th>"+$scope.dil[58]+"</th>"+
					   "<th>"+$scope.dil[58]+ " "+$scope.dil[94] +"</th>"+
							  
					   "<th>"+$scope.dil[59]+"</th>"+
					   "<th>"+$scope.dil[59]+ " "+$scope.dil[94] +"</th>"+
							  
					   "<th>"+$scope.dil[60]+"</th>"+
					   "<th>"+$scope.dil[60]+ " "+$scope.dil[94] +"</th>"+
					   
					   "<th>"+$scope.dil[61]+"</th>"+
					   "<th>"+$scope.dil[61]+ " "+$scope.dil[94] +"</th>"+
							 	 
					   "<th>"+$scope.dil[62]+"</th>"+
					   "<th>"+$scope.dil[62]+ " "+$scope.dil[94] +"</th></tr>";
					   
		
		$('#cari-response-extre-excel thead').append(lv_head);

        var tablestr = '';
        var responsedata = JSON.parse(JSON.stringify($scope.yillikrapor));


        for (var i in responsedata) {


            tablestr += "<tr><td>"+ responsedata[i].accno  + "</td>"+
							"<td>"+ responsedata[i].unvan1 + "</td>"+
							"<td>"+ responsedata[i].stcd2  + "</td>"+
							"<td style='mso-number-format:\"dd\/mm\/yyyy\"'>"+ responsedata[i].erdat  + "</td>"+

							
							"<td>"+ $scope.mutabakatstatu(responsedata[i].janmstat)  + "</td>"+
							"<td>"+ responsedata[i].jannettr  + "</td>"+
							
							"<td>"+ $scope.mutabakatstatu(responsedata[i].febmstat)  + "</td>"+
							"<td>"+ responsedata[i].febnettr  + "</td>"+
							
							"<td>"+ $scope.mutabakatstatu(responsedata[i].marmstat)  + "</td>"+
							"<td>"+ responsedata[i].marnettr  + "</td>"+
							
							"<td>"+ $scope.mutabakatstatu(responsedata[i].aprmstat)  + "</td>"+
							"<td>"+ responsedata[i].aprnettr  + "</td>"+
							
							"<td>"+ $scope.mutabakatstatu(responsedata[i].maymstat)  + "</td>"+
							"<td>"+ responsedata[i].maynettr  + "</td>"+
							
							"<td>"+ $scope.mutabakatstatu(responsedata[i].junmstat)  + "</td>"+
							"<td>"+ responsedata[i].junnettr  + "</td>"+
							
							"<td>"+ $scope.mutabakatstatu(responsedata[i].julmstat)  + "</td>"+
							"<td>"+ responsedata[i].julnettr  + "</td>"+
							
							"<td>"+ $scope.mutabakatstatu(responsedata[i].augmstat)  + "</td>"+
							"<td>"+ responsedata[i].augnettr  + "</td>"+
							
							"<td>"+ $scope.mutabakatstatu(responsedata[i].sepmstat)  + "</td>"+
							"<td>"+ responsedata[i].sepnettr  + "</td>"+
							
							"<td>"+ $scope.mutabakatstatu(responsedata[i].octmstat)  + "</td>"+
							"<td>"+ responsedata[i].octnettr  + "</td>"+
							
							"<td>"+ $scope.mutabakatstatu(responsedata[i].novmstat)  + "</td>"+
							"<td>"+ responsedata[i].novnettr  + "</td>"+
							
							"<td>"+ $scope.mutabakatstatu(responsedata[i].decmstat)  + "</td>"+
							"<td>"+ responsedata[i].decnettr  + "</td>";
			

            tablestr += '</tr>';

        }


        $('#cari-response-extre-excel tbody').append(tablestr);
        var isIE = false;
        if (navigator.userAgent.indexOf('MSIE') !== -1 || navigator.appVersion.indexOf('Trident/') > 0) { isIE = true; }
        if (isIE) {
            toCSV('cari-response-extre-excel');
        } else {
            tableToExcel('cari-response-extre-excel', angular.element($("#babs")).scope().sdil[144]);
        }	

		
	}
	
	

    $scope.createBabsReportExcel = function() {
        $('#excelContainer #babs-report-excel tbody').html('');
        var tablestr = '';
        var responsedata = JSON.parse(JSON.stringify($scope.babsreport));
        for (var i in responsedata) {
            var netwr = cevapnetwr = farknetwr = dcoun = cevapdcoun = farkdcoun = "";
            if (responsedata[i].appdc != "") {
                cevapdcoun = parseInt(responsedata[i].appdc);
            } else {
                cevapdcoun = 0;
            }
            dcoun = parseInt(responsedata[i].dcoun)
            farkdcoun = dcoun - cevapdcoun;
            if (responsedata[i].appnt != "") {
                if (responsedata[i].appnt.indexOf(',') > 0) {
                    cevapnetwr = responsedata[i].appnt.replace(/\./g, '');
                    cevapnetwr = cevapnetwr.replace(/\,/g, '.');
                }
                cevapnetwr = parseFloat(cevapnetwr);
            } else {
                cevapnetwr = '0.00'
            }
            netwr = responsedata[i].netwr;
            if (netwr.indexOf(',') > 0) {
                netwr = netwr.replace(/\./g, '');
                netwr = netwr.replace(/\,/g, '.');
            }
            netwr = parseFloat(netwr);
            farknetwr = netwr - cevapnetwr;
            if (isNotEmpty(farknetwr)) {
                farknetwr = $filter('currency')(farknetwr).replace('TL', '').replace(/\s/g, '');
            }
            if (isNotEmpty(cevapnetwr)) {
                cevapnetwr = $filter('currency')(cevapnetwr).replace('TL', '').replace(/\s/g, '');
            }
            tablestr += '<tr>';
            tablestr += "<td>" +
                responsedata[i].stcd2 + "</td><td>" +
                responsedata[i].name1 + "</td><td>'" +
                responsedata[i].formn.toString() + "</td><td>" +
                responsedata[i].seqno + "</td><td>" +
                responsedata[i].mstxt + "</td><td>" +
                responsedata[i].netwr + "</td><td>" +
                cevapnetwr + "</td><td>" +
                farknetwr + "</td><td>" +
                responsedata[i].waers + "</td><td>" +
                responsedata[i].dcoun + "</td><td>" +
                cevapdcoun + "</td><td>" +
                farkdcoun + "</td><td>" +
                responsedata[i].erdat + "</td><td>" +
                responsedata[i].appdt + "</td><td>" +
                responsedata[i].ernam + "</td><td>" +
                responsedata[i].contc + "</td><td>" +
                responsedata[i].rplyn + "</td>";
            tablestr += '</tr>';
        }
        $('#excelContainer #babs-report-excel tbody').append(tablestr);
        var isIE = false;
        if (navigator.userAgent.indexOf('MSIE') !== -1 || navigator.appVersion.indexOf('Trident/') > 0) {
            isIE = true;
        }
        if (isIE) {
            toCSV('babs-report-excel');
        } else {
            tableToExcel('babs-report-excel', 'BA/BS Mutabakat');
        }
    }

    $scope.createCariExtreExcel = function() {
        $('#excelContainer #cari-response-extre-excel tbody').html('');
        $('#excelContainer #cari-response-extre-excel thead').html('');
        lv_head = "<tr><th>Cari Ünvanı</th><th>" + $scope.cariextredetail[0].name1 + "</th><th>Cari Kodu</th><th>" + $scope.cariextredetail[0].accno + "</th><th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th><th></th></tr><tr></tr>";
        lv_head = lv_head + "<tr><th>Belge Tarihi</th><th>Kayıt Tarihi</th><th>Belge Numarası</th><th>ÖDK</th><th>ÖDK Açıklama</th><th>Belge Türü</th><th>Belge Türü Açıklaması</th><th>Fatura No</th><th>Vade Tarihi</th><th>Açıklama</th><th>Borç</th><th>Alacak</th>";
        if (isNotEmpty($scope.exselectedWaers)) {
            lv_head = lv_head + "<th>Bakiye</th>";
        }
        lv_head = lv_head + "<th>PB</th><th>Borç (UPB)</th><th>Alacak (UPB)</th><th>Bakiye (UPB)</th><th>UPB</th><th>B/A</th></tr>";
        $('#excelContainer #cari-response-extre-excel thead').append(lv_head);

        var tablestr = '';
        var responsedata = JSON.parse(JSON.stringify($scope.cariextreresponse));
        var lv_debit = "";
        var lv_credt = "";
        var lv_netwr = "";
        var lv_debnc = "";
        var lv_crenc = "";
        var lv_netnc = "";
        var lv_devnc = "";
        for (var i in responsedata) {
            lv_debit = responsedata[i].debit;
            lv_debnc = responsedata[i].debnc;
            lv_credt = responsedata[i].credt;
            lv_crenc = responsedata[i].crenc;
            lv_netwr = responsedata[i].netwr;
            lv_netnc = responsedata[i].netnc;
            if (responsedata[i].xblnr.substr(0, 6) != angular.element($("#babs")).scope().sdil[125]) {
                if (i == 0 && isNotEmpty($scope.cariextredevir)) {
                    lv_devnc = $scope.cariextredevir[0].dntnc;
                }
                if (lv_debit != 0) {
                    lv_debit = $filter('currency')(lv_debit).replace('TL', '').replace(/\s/g, '');
                    lv_debnc = $filter('currency')(lv_debnc).replace('TL', '').replace(/\s/g, '');
                }
                if (lv_credt != 0) {
                    lv_credt = $filter('currency')(lv_credt).replace('TL', '').replace(/\s/g, '');
                    lv_crenc = $filter('currency')(lv_crenc).replace('TL', '').replace(/\s/g, '');
                }
                lv_netwr = $filter('currency')(lv_netwr).replace('TL', '').replace(/\s/g, '');
                lv_netnc = $filter('currency')(lv_netnc).replace('TL', '').replace(/\s/g, '');
                lv_devnc = $filter('currency')(lv_devnc).replace('TL', '').replace(/\s/g, '');
                //excelde tam sayılarda sonuna ıkı tane atmama sorunu 
                if (i == 0 && isNotEmpty($scope.cariextredevir)) {
                    tablestr += '<tr>';
                    tablestr += "<td></td><td></td><td></td><td></td><td></td><td></td><td></td><td>Devir Bakiyesi</td><td></td><td></td><td></td><td></td><td></td><td></td><td></td>";
                    if (isNotEmpty($scope.exselectedWaers)) {
                        tablestr += "<td></td>";
                    }
                    tablestr += "<td>" + lv_devnc + "</td><td>TRY</td><td>" + $scope.cariextredevir[0].shkzg + "</td>";
                    tablestr += '</tr>';
                }
            } else {
                responsedata[i].belnr = "";
            }
            var data;
            if (responsedata[i].xblnr.substr(0, 6) == angular.element($("#babs")).scope().sdil[125]) {
                data = responsedata[i].desci;
                responsedata[i].desci = responsedata[i].xblnr;
                responsedata[i].xblnr = "";
            }

            if (responsedata[i].xblnr != "") {
                responsedata[i].xblnr = "'" + responsedata[i].xblnr;
            }
            tablestr += '<tr>';
            tablestr += "<td style='mso-number-format:\"dd\/mm\/yyyy\"'>" + responsedata[i].bldat + "</td><td style='mso-number-format:\"dd\/mm\/yyyy\"'>" + responsedata[i].budat + "</td><td>" + responsedata[i].belnr + "</td><td>" + responsedata[i].umskz + "</td><td>" + responsedata[i].umdes + "</td><td>" + responsedata[i].blart + "</td><td>" + responsedata[i].ltext + "</td><td>" + responsedata[i].xblnr + "</td><td>" + responsedata[i].pmdat + "</td><td>" + responsedata[i].desci + "</td><td style='mso-number-format:\"#,##0.00\"\'>" + lv_debit + "</td><td style='mso-number-format:\"#,##0.00\"\'>" + lv_credt;
            if (isNotEmpty($scope.exselectedWaers)) {
                tablestr += "</td><td style='mso-number-format:\"#,##0.00\"\'>" + lv_netwr;
            }
            tablestr += "</td><td>" + responsedata[i].waers + "</td><td style='mso-number-format:\"#,##0.00\"\'>" + lv_debnc + "</td><td style='mso-number-format:\"#,##0.00\"\'>" + lv_crenc + "</td><td style='mso-number-format:\"#,##0.00\"\'>" + lv_netnc + "</td><td style='mso-number-format:\"#,##0.00\"\'>";

            if (responsedata[i].xblnr.substr(0, 6) == angular.element($("#babs")).scope().sdil[125]) {
                tablestr += data + "</td><td>" + responsedata[i].shkzg + "</td>";
            } else {
                tablestr += "TRY</td><td>" + responsedata[i].shkzg + "</td>";
            }
            tablestr += '</tr>';
            lv_debit = "";
            lv_debnc = "";
            lv_credt = "";
            lv_crenc = "";
            lv_netwr = "";
            lv_netnc = "";
        }
        if ($scope.cariCode != "0") {
            if ($scope.caricekler.length > 0) {
                tablestr = tablestr + "<tr></tr><tr><th>Çekler</th></tr><tr><th>Sıra Numarası</th><th>Çek Numarası</th><th>Vade Tarihi</th><th>Tutar</th><th>Para Birimi</th></tr>";
                for (var i in $scope.caricekler) {
                    tablestr += '<tr>';
                    tablestr += '<td>' + $scope.caricekler[i].seqno + '</td><td>' + $scope.caricekler[i].boeno + '</td><td>' + $scope.caricekler[i].zfbdt.substr(6, 2) + '.' + $scope.caricekler[i].zfbdt.substr(4, 2) + '.' + $scope.caricekler[i].zfbdt.substr(0, 4) + '</td><td>' + $filter('currency')($scope.caricekler[i].netwr).replace('TL', '').replace(/\s/g, '') + '</td><td>' + $scope.caricekler[i].waers + '</td><td>';
                    tablestr += '</tr>';
                }
            }
            if ($scope.carisenetler.length > 0) {
                tablestr = tablestr + "<tr></tr><tr><th>Senetler</th></tr><tr><th>Sıra Numarası</th><th>Senet Numarası</th><th>Vade Tarihi</th><th>Tutar</th><th>Para Birimi</th></tr>";
                for (var i in $scope.carisenetler) {
                    tablestr += '<tr>';
                    tablestr += '<td>' + $scope.carisenetler[i].seqno + '</td><td>' + $scope.carisenetler[i].boeno + '</td><td>' + $scope.carisenetler[i].zfbdt.substr(6, 2) + '.' + $scope.carisenetler[i].zfbdt.substr(4, 2) + '.' + $scope.carisenetler[i].zfbdt.substr(0, 4) + '</td><td>' + $filter('currency')($scope.carisenetler[i].netwr).replace('TL', '').replace(/\s/g, '') + '</td><td>' + $scope.carisenetler[i].waers + '</td><td>';
                    tablestr += '</tr>';
                }
            }
        }
        $('#excelContainer #cari-response-extre-excel tbody').append(tablestr);
        var isIE = false;
        if (navigator.userAgent.indexOf('MSIE') !== -1 || navigator.appVersion.indexOf('Trident/') > 0) {
            isIE = true;
        }
        if (isIE) {
            toCSV('cari-response-extre-excel');
        } else {
            tableToExcel('cari-response-extre-excel', 'Cari Extre Detay');
        }
    }
    $scope.createCariReportExcel = function() {
        $('#excelContainer #cari-report-excel tbody').html('');
        var tablestr = '';
        var responsedata = JSON.parse(JSON.stringify($scope.cariresponse));
        var lv_netwr = '';
        var lv_nettr = '';
        for (var i in responsedata) {
            for (var j in responsedata[i].ndkunnr) {
                lv_netwr = responsedata[i].ndkunnr[j].netwr;
                lv_nettr = responsedata[i].ndkunnr[j].nettr;
                $scope.PopContent = "";
                $scope.hoverInn(responsedata[i].ndkunnr[j].statu);
                if (isNotEmpty(lv_netwr)) {
                    //lv_netwr = $filter('currency')(lv_netwr).replace('TL', '').replace(/\s/g, '');
                    //lv_nettr = $filter('currency')(lv_nettr).replace('TL', '').replace(/\s/g, '');
                    if (responsedata[i].ndkunnr[j].shkzxt == undefined || responsedata[i].ndkunnr[j].shkzxt == null) {
                        responsedata[i].ndkunnr[j].shkzxt = "";
                    }
                    if (j == 0) {
                        tablestr += '<tr>';
                        tablestr += "<td>" + responsedata[i].ndkunnr[j].accno + "</td><td>" + responsedata[i].ndkunnr[j].accnm + "</td><td>" + responsedata[i].ndkunnr[j].land1 + "</td><td>" + $scope.PopContent + "</td>";
                        if (responsedata[i].ndkunnr[j].row != "") {
                            tablestr += "<td>" + responsedata[i].ndkunnr[j].rowType + "</td>";
                        }
                        tablestr += "<td>" + responsedata[i].ndkunnr[j].shtxt + "</td><td>" + responsedata[i].ndkunnr[j].shkzx + lv_netwr + "</td><td>" + responsedata[i].ndkunnr[j].waers + "</td><td>" + responsedata[i].ndkunnr[j].shkzxt + lv_nettr + "</td><td>" + responsedata[i].ndkunnr[0].upb + "</td>";
                        tablestr += '</tr>';
                    } else if (j > 0) {
                        tablestr += '<tr>';
                        tablestr += "<td>" + responsedata[i].ndkunnr[0].accno + "</td><td>" + responsedata[i].ndkunnr[0].accnm + "</td><td>" + responsedata[i].ndkunnr[0].land1 + "</td><td>" + $scope.PopContent + "</td>";
                        if (responsedata[i].ndkunnr[j].row != "") {
                            tablestr += "<td>" + responsedata[i].ndkunnr[j].rowType + "</td>";
                        }
                        tablestr += "<td>" + responsedata[i].ndkunnr[j].shtxt + "</td><td>" + responsedata[i].ndkunnr[j].shkzx + lv_netwr + "</td><td>" + responsedata[i].ndkunnr[j].waers + "</td><td>" + responsedata[i].ndkunnr[j].shkzxt + lv_nettr + "</td><td>" + responsedata[i].ndkunnr[0].upb + "</td>";
                        tablestr += '</tr>';
                    }
                }
                lv_netwr = "";
            }
        }
        $('#excelContainer #cari-report-excel tbody').append(tablestr);
        var isIE = false;
        if (navigator.userAgent.indexOf('MSIE') !== -1 || navigator.appVersion.indexOf('Trident/') > 0) {
            isIE = true;
        }
        if (isIE) {
            toCSV('cari-report-excel');
        } else {
            tableToExcel('cari-report-excel', angular.element($("#babs")).scope().sdil[144]);
        }
    }

    $scope.createCariStatuReportExcel = function() {
        $('#excelContainer #cari-statu-report-excel tbody').html('');
        $('#excelContainer #cari-statu-report-excel_denetim tbody').html('');
        var tablestr = '';
        var responsedata = JSON.parse(JSON.stringify($scope.carireport));
        var lv_nettr = '';
        var nettr = '';
        var lv_nettr2 = '';
        var nettr2 = '';
        var lv_farknettr = "";
        var lv_netwr = '';
        var netwr = '';
        var lv_netwr2 = '';
        var netwr2 = '';
        var lv_farknetwr = '';
        var lv_shkzxr = '';
        var lv_shkzxr_ = '';
        for (var i in responsedata) {
            for (var j in responsedata[i].ndkunnr) {


                if (responsedata[i].ndkunnr[j].format == '2') {
                    responsedata[i].ndkunnr[j].netwr = paraFormat(responsedata[i].ndkunnr[j].netwr, '.')
                    responsedata[i].ndkunnr[j].netwr2 = paraFormat(responsedata[i].ndkunnr[j].netwr2, '.')
                    responsedata[i].ndkunnr[j].nettr = paraFormat(responsedata[i].ndkunnr[j].nettr, '.')
                    responsedata[i].ndkunnr[j].nettr2 = paraFormat(responsedata[i].ndkunnr[j].nettr2, '.')
                }


                netwr = lv_netwr = responsedata[i].ndkunnr[j].netwr;
                netwr2 = lv_netwr2 = responsedata[i].ndkunnr[j].netwr2;
                nettr = lv_nettr = responsedata[i].ndkunnr[j].nettr;
                nettr2 = lv_nettr2 = responsedata[i].ndkunnr[j].nettr2;

                lv_shkzxr = '';
                lv_shkzxr_ = '';
                lv_shkzxr = responsedata[i].ndkunnr[j].shkzr;


                if (parseFloat(netwr) == 0 || netwr == "" || netwr == undefined) {
                    netwr = 0;
                } else {
                    if (netwr.indexOf(',') > 0) {
                        netwr = netwr.replace(/\./g, '');
                        netwr = netwr.replace(/\,/g, '.');
                    }
                    netwr = parseFloat(netwr);
                }
                if (parseFloat(netwr2) == 0 || netwr2 == "" || netwr2 == undefined) {
                    netwr2 = 0;
                } else {
                    if (netwr2.indexOf(',') > 0) {
                        netwr2 = netwr2.replace(/\./g, '');
                        netwr2 = netwr2.replace(/\,/g, '.');
                    }
                    netwr2 = parseFloat(netwr2);
                    if (lv_shkzxr == "S") {
                        netwr2 = netwr2 * -1;
                        lv_shkzxr_ = '-';
                    }
                }
                if (parseFloat(nettr) == 0 || nettr == "" || nettr == undefined) {
                    nettr = 0;
                } else {
                    nettr = nettr.toString();
                    if (nettr.indexOf(',') > 0) {
                        nettr = nettr.replace(/\./g, '');
                        nettr = nettr.replace(/\,/g, '.');
                    }

                    nettr = parseFloat(nettr);
                }
                if (parseFloat(nettr2) == 0 || nettr2 == "" || nettr2 == undefined) {
                    nettr2 = 0;
                } else {
                    if (nettr2.indexOf(',') > 0) {
                        nettr2 = nettr2.replace(/\./g, '');
                        nettr2 = nettr2.replace(/\,/g, '.');
                    }
                    nettr2 = parseFloat(nettr2);
                    if (lv_shkzxr == "S") {
                        nettr2 = nettr2 * -1;;
                        lv_shkzxr_ = '-';
                    }
                }
                if (responsedata[i].ndkunnr[j].shkzg == 'H') {
                    netwr = netwr * -1;
                    nettr = nettr * -1;
                }
                lv_farknetwr = netwr - netwr2;
                lv_farknettr = nettr - nettr2;
                lv_farknetwr = lv_farknetwr.toFixed(2).replace(/\d(?=(\d{3})+\,)/g, '$&.');
                lv_farknettr = lv_farknettr.toFixed(2).replace(/\d(?=(\d{3})+\,)/g, '$&.');

                if (responsedata[i].ndkunnr[j].shkzg == 'H') {
                    netwr = netwr * -1;
                    nettr = nettr * -1;
                }
                if (isNotEmpty(lv_netwr)) {


                    if (responsedata[i].ndkunnr[j].shkzxt == undefined || responsedata[i].ndkunnr[j].shkzxt == null) {
                        responsedata[i].ndkunnr[j].shkzxt = "";
                    }
                    if (responsedata[i].ndkunnr[j].apprs == undefined) {
                        responsedata[i].ndkunnr[j].apprs = "";
                    }
                    if (isdenetimrapor) {
                        if (j == 0) {
                            tablestr += '<tr>';
                            tablestr += "<td>" +
                                responsedata[i].ndkunnr[j].accno + "</td><td>" +
                                responsedata[i].ndkunnr[j].accnm + "</td><td>" +
                                responsedata[i].ndkunnr[j].mstxt + "</td><td>'" +
                                responsedata[i].ndkunnr[j].formn + "</td><td>" +
                                responsedata[i].ndkunnr[j].seqno + "</td><td>" +
                                responsedata[i].ndkunnr[j].rowtr + "</td><td>" +
                                responsedata[i].ndkunnr[j].shtxt + "</td><td>" +
                                responsedata[i].ndkunnr[j].shkzx + lv_netwr + "</td><td>" +
                                responsedata[i].ndkunnr[j].shtxt2 + "</td><td>" +
                                responsedata[i].ndkunnr[j].shkzxt2 + lv_netwr2 + "</td><td>" +
                                responsedata[i].ndkunnr[j].waers + "</td><td>" +
                                responsedata[i].ndkunnr[j].erdat + "</td><td>" +
                                responsedata[i].ndkunnr[j].budat + "</td><td>" +
                                responsedata[i].ndkunnr[j].appdt + "</td><td>" +
                                responsedata[i].ndkunnr[j].contc + "</td><td>" +
                                responsedata[i].ndkunnr[j].mail + "</td><td>" +
                                responsedata[i].ndkunnr[j].apprs + "</td><td>" +
                                responsedata[i].ndkunnr[j].ernam + "</td>";
                            tablestr += '</tr>';

                        } else if (j > 0) {
                            tablestr += '<tr>';
                            tablestr += "<td>" +
                                responsedata[i].ndkunnr[0].accno + "</td><td>" +
                                responsedata[i].ndkunnr[0].accnm + "</td><td>" +
                                responsedata[i].ndkunnr[0].mstxt + "</td><td>'" +
                                responsedata[i].ndkunnr[0].formn + "</td><td>" +
                                responsedata[i].ndkunnr[0].seqno + "</td>";
                            tablestr += "<td>" + responsedata[i].ndkunnr[j].rowtr + "</td>";
                            tablestr += "<td>" + responsedata[i].ndkunnr[j].shtxt + "</td><td>" +
                                responsedata[i].ndkunnr[j].shkzx + lv_netwr + "</td><td>" +
                                responsedata[i].ndkunnr[j].shtxt2 + "</td><td>" +
                                responsedata[i].ndkunnr[j].shkzxt2 + lv_netwr2 + "</td><td>" +
                                responsedata[i].ndkunnr[j].waers + "</td><td>" +
                                lv_nettr + "</td><td>" +
                                "TRY" + "</td><td>" +
                                lv_netwr2 + "</td><td>" +
                                lv_nettr2 + "</td><td>" +
                                lv_farknetwr + "</td><td>" +
                                lv_farknettr + "</td><td>" +
                                responsedata[i].ndkunnr[j].erdat + "</td><td>" +
                                responsedata[i].ndkunnr[j].budat + "</td><td>" +
                                responsedata[i].ndkunnr[j].appdt + "</td><td>" +
                                responsedata[i].ndkunnr[j].contc + "</td><td>" +
                                responsedata[i].ndkunnr[j].mail + "</td><td>" +
                                responsedata[i].ndkunnr[j].apprs + "</td><td>" +
                                responsedata[i].ndkunnr[j].ernam + "</td>";
                            tablestr += '</tr>';
                        }
                    } else {
                        if (j == 0) {

                            if (responsedata[i].ndkunnr[j].format == '2') {
                                lv_netwr = paraFormat(lv_netwr, ',')
                                lv_nettr = paraFormat(lv_nettr, ',')
                                lv_netwr2 = paraFormat(lv_netwr2, ',')
                                lv_nettr2 = paraFormat(lv_nettr2, ',')


                                lv_farknetwr = ParaformatCeviri(lv_farknetwr, '2')
                                lv_farknettr = ParaformatCeviri(lv_farknettr, '2')
                            }



                            tablestr += '<tr>';
                            tablestr += "<td>" +
                                responsedata[i].ndkunnr[j].accno + "</td><td>" +
                                responsedata[i].ndkunnr[j].accnm + "</td><td>" +
                                responsedata[i].ndkunnr[j].mstxt + "</td><td>'" +
                                responsedata[i].ndkunnr[j].formn + "</td><td>" +
                                responsedata[i].ndkunnr[j].seqno + "</td><td>" +
                                responsedata[i].ndkunnr[j].rowtr + "</td><td>" +
                                responsedata[i].ndkunnr[j].shtxt + "</td><td>" +
                                responsedata[i].ndkunnr[j].shkzx + lv_netwr + "</td><td>" +
                                responsedata[i].ndkunnr[j].waers + "</td><td>" +
                                responsedata[i].ndkunnr[j].shkzx + lv_nettr + "</td><td>" +
                                "TRY" + "</td><td>" +
                                lv_shkzxr_ + lv_netwr2 + "</td><td>" +
                                lv_shkzxr_ + lv_nettr2 + "</td><td>" +
                                lv_farknetwr + "</td><td>" +
                                lv_farknettr + "</td><td>" +
                                responsedata[i].ndkunnr[j].erdat + "</td><td>" +
                                responsedata[i].ndkunnr[j].budat + "</td><td>" +
                                responsedata[i].ndkunnr[j].appdt + "</td><td>" +
                                responsedata[i].ndkunnr[j].contc + "</td><td>" +
                                responsedata[i].ndkunnr[j].mail + "</td><td>" +
                                responsedata[i].ndkunnr[j].apprs + "</td><td>" +
                                responsedata[i].ndkunnr[j].ernam + "</td></tr>";
                        } else if (j > 0) {
                            tablestr += '<tr>';
                            tablestr += "<td>" +
                                responsedata[i].ndkunnr[0].accno + "</td><td>" +
                                responsedata[i].ndkunnr[0].accnm + "</td><td>" +
                                responsedata[i].ndkunnr[0].mstxt + "</td><td>'" +
                                responsedata[i].ndkunnr[0].formn + "</td><td>" +
                                responsedata[i].ndkunnr[0].seqno + "</td><td>" +
                                responsedata[i].ndkunnr[j].rowtr + "</td><td>" +
                                responsedata[i].ndkunnr[j].shtxt + "</td><td>" +
                                responsedata[i].ndkunnr[j].shkzx + lv_netwr + "</td><td>" +
                                responsedata[i].ndkunnr[j].waers + "</td><td>" +
                                responsedata[i].ndkunnr[j].shkzx + lv_nettr + "</td><td>" +
                                "TRY" + "</td><td>" +
                                lv_shkzxr_ + lv_netwr2 + "</td><td>" +
                                lv_shkzxr_ + lv_nettr2 + "</td><td>" +
                                lv_farknetwr + "</td><td>" +
                                lv_farknettr + "</td><td>" +
                                responsedata[i].ndkunnr[j].erdat + "</td><td>" +
                                responsedata[i].ndkunnr[j].budat + "</td><td>" +
                                responsedata[i].ndkunnr[j].appdt + "</td><td>" +
                                responsedata[i].ndkunnr[j].contc + "</td><td>" +
                                responsedata[i].ndkunnr[j].mail + "</td><td>" +
                                responsedata[i].ndkunnr[j].apprs + "</td><td>" +
                                responsedata[i].ndkunnr[j].ernam + "</td></tr>";
                        }
                    }
                }
                lv_netwr = "";
            }
        }
        if (isdenetimrapor) {
            $('#excelContainer #cari-statu-report-excel_denetim tbody').append(tablestr);
        } else {
            $('#excelContainer #cari-statu-report-excel tbody').append(tablestr);
        }
        var isIE = false;

        if (isdenetimrapor) {
            if (navigator.userAgent.indexOf('MSIE') !== -1 || navigator.appVersion.indexOf('Trident/') > 0) {
                isIE = true;
            }
            if (isIE) {
                toCSV('cari-statu-report-excel_denetim');
            } else {
                 if (isIE) { toCSV('cari-statu-report-excel_denetim'); } else { tableToExcel('cari-statu-report-excel_denetim', '0 bak. Satıcı Bakiyeli Mutabakat'); }
            }
        } else {
            if (navigator.userAgent.indexOf('MSIE') !== -1 || navigator.appVersion.indexOf('Trident/') > 0) {
                isIE = true;
            }
            if (isIE) {
                toCSV('cari-statu-report-excel');
            } else {
                if (isbpidcarireport == true) {
                    tableToExcel('cari-statu-report-excel', angular.element($("#babs")).scope().sdil[145]);
                } else {
                    tableToExcel('cari-statu-report-excel', angular.element($("#babs")).scope().sdil[144]);
                }
            }
        }
    }

    $scope.createBabsBeyanReportExcel = function() {
        $('#excelContainer #babs-beyan-report-excel tbody').html('');
        var tablestr = '';
        var responsedata = JSON.parse(JSON.stringify($scope.babsdecreport));
        var lv_byamo = "";
        for (var i in responsedata) {
            lv_byamo = String(responsedata[i].byamo);
            lv_byamo = $filter('currency')(lv_byamo.replace(/\./g, '').replace(/\,/g, '.')).replace(/\s/g, '').replace('TL', '');
            lv_byamo = lv_byamo.split(',');
            lv_byamo = lv_byamo[0];
            if (responsedata[i].land1 != "TR") {
                if (baorbs == "ba") {
                    responsedata[i].stcd2 = $scope.babsstcd2mirrors[0].ba;
                } else if (baorbs == "bs") {
                    responsedata[i].stcd2 = $scope.babsstcd2mirrors[0].bs;
                }
            }
            tablestr += '<tr>';
            if (responsedata[i].stcd2[0] == 0) {
                tablestr += "<td>'" + responsedata[i].stcd2 + "</td>";
            } else {
                tablestr += "<td>" + responsedata[i].stcd2 + "</td>";
            }
            tablestr += "<td>" + responsedata[i].name1 + "</td><td>" + responsedata[i].land1 + "</td><td>" + responsedata[i].stcd1 + "</td><td>" + responsedata[i].waers + "</td><td>" + $filter('currency')(responsedata[i].mtamo).replace('TL', '').replace(/\s/g, '') + "</td><td>" + responsedata[i].mtdcn + "</td><td>" + $filter('currency')(responsedata[i].mramo).replace('TL', '').replace(/\s/g, '') + "</td><td>" + responsedata[i].mrdcn + "</td><td>" + $filter('currency')(responsedata[i].beamo).replace('TL', '').replace(/\s/g, '') + "</td><td>" + responsedata[i].bedcn + "</td><td>" + lv_byamo + "</td><td>" + responsedata[i].bydcn + "</td>";
            tablestr += '</tr>';
            lv_byamo = "";
        }

        $('#excelContainer #babs-beyan-report-excel tbody').append(tablestr);
        var excel_ay = getMonthNumber($scope.selectedmonth);
        var tipadi = baorbs.toUpperCase();
        var excel_adi = $scope.selectedButxt + "_" + tipadi + "-Mutabakat_" + excel_ay + $scope.selectedyear;
        var isIE = false;
        if (navigator.userAgent.indexOf('MSIE') !== -1 || navigator.appVersion.indexOf('Trident/') > 0) {
            isIE = true;
        }
        if (isIE) {
            toCSV('babs-beyan-report-excel');
        } else {
            tableToExcel('babs-beyan-report-excel', excel_adi);
        }
    }

    $scope.createBabsBeyanReportText = function() {

        $('#excelContainer #babs-beyan-report-text tbody').html('');
        var j = 0;
        var tablestr = '';
        var textstr = '';
        var lv_byamo = "";
        var lv_tckn2 = "";
        var lv_stcd2 = "";
        var responsedata = JSON.parse(JSON.stringify($scope.babsdecreport));
        for (var i in responsedata) {
            lv_byamo = String(responsedata[i].byamo);
            lv_byamo = $filter('currency')(lv_byamo.replace(/\./g, '').replace(/\,/g, '.')).replace(/\s/g, '').replace('TL', '');
            lv_byamo = lv_byamo.split(',');
            lv_byamo = lv_byamo[0];
            responsedata[i].land2 = responsedata[i].land2.replace('i', 'İ');
            responsedata[i].land2 = responsedata[i].land2.toUpperCase();
            if (responsedata[i].land1 != "TR") {
                if (baorbs == "ba") {
                    responsedata[i].stcd2 = $scope.babsstcd2mirrors[0].ba;
                } else if (baorbs == "bs") {
                    responsedata[i].stcd2 = $scope.babsstcd2mirrors[0].bs;
                }
            }
            if (responsedata[i].stcd2.length == 11) {
                lv_tckn2 = responsedata[i].stcd2;
            } else {
                lv_stcd2 = responsedata[i].stcd2;
            }
            j = j + 1;
            tablestr += '<tr>';
            if (isNotEmpty(lv_stcd2) && lv_stcd2[0] == "0") {
                tablestr += "<td>" + j + "</td><td>" + responsedata[i].name1 + "</td><td>" + responsedata[i].land2 + "</td><td>'" + lv_stcd2 + "</td><td>" + lv_tckn2 + "</td><td>" + responsedata[i].bydcn + "</td><td>" + lv_byamo + "</td><td></td><td></td><td></td><td></td><td></td>";
            } else {
                tablestr += "<td>" + j + "</td><td>" + responsedata[i].name1 + "</td><td>" + responsedata[i].land2 + "</td><td>" + lv_stcd2 + "</td><td>" + lv_tckn2 + "</td><td>" + responsedata[i].bydcn + "</td><td>" + lv_byamo + "</td><td></td><td></td><td></td><td></td><td></td>";
            }
            textstr += j + '\t' + responsedata[i].name1 + '\t' + responsedata[i].land2 + '\t' + responsedata[i].stcd2 + '\t' + lv_tckn2 + '\t' + responsedata[i].bydcn + '\t' + lv_byamo + '\r\n';
            tablestr += '</tr>';
            lv_byamo = "";
            lv_tckn2 = "";
            lv_stcd2 = "";
        }

        $('#excelContainer #babs-beyan-report-text tbody').append(tablestr);
        var isIE = false;
        var excel_ay = getMonthNumber($scope.selectedmonth);
        var tipadi = baorbs.toUpperCase();
        var excel_adi = $scope.selectedButxt + "_" + tipadi + "-Mutabakat_" + excel_ay + $scope.selectedyear;
        if (navigator.userAgent.indexOf('MSIE') !== -1 || navigator.appVersion.indexOf('Trident/') > 0) {
            isIE = true;
        }
        if (isIE) {
            toCSV('babs-beyan-report-text');
        } else {
            tableToExcel('babs-beyan-report-text', excel_adi);
        }
    }

    $scope.createBabsDetailExcel = function() {
        $('#excelContainer #babs-response-detail-excel tbody').html('');
        var tablestr = '';
        var responsedata = JSON.parse(JSON.stringify($scope.babsresponsedetail));
        for (var i in responsedata) {
            tablestr += '<tr>';
            tablestr += "<td>'" + responsedata[i].bukrs + "</td><td>" + responsedata[i].belnr + "</td><td>" + responsedata[i].gjahr + "</td><td>" + responsedata[i].perio + "</td><td>" + responsedata[i].blart + "</td><td>" + responsedata[i].bldat + "</td><td>" + responsedata[i].xblnr + "</td><td>" + responsedata[i].waers + "</td><td>" + responsedata[i].usnam + "</td><td>" + responsedata[i].cpudt + "</td><td>" + responsedata[i].wtamns + "</td><td>" + responsedata[i].wtxams + "</td><td>" + responsedata[i].wntams + "</td><td>" + responsedata[i].dtamns + "</td><td>" + responsedata[i].dtxams + "</td><td>" + responsedata[i].dntams + "</td><td>TRY</td>";
            tablestr += '</tr>';
        }
        $('#excelContainer #babs-response-detail-excel tbody').append(tablestr);
        var isIE = false;
        if (navigator.userAgent.indexOf('MSIE') !== -1 || navigator.appVersion.indexOf('Trident/') > 0) {
            isIE = true;
        }
        if (isIE) {
            toCSV('babs-response-detail-excel');
        } else {
            tableToExcel('babs-response-detail-excel', '');
        }
    }

    $scope.createCariDetailExcel = function() {
        $('#excelContainer #cari-response-detail-excel tbody').html('');
        var tablestr = '';
        var responsedata = JSON.parse(JSON.stringify($scope.cariresponsedetail));
        var lv_netwr = lv_netwr2 = "";

        for (var i in responsedata) {

            lv_netwr = responsedata[i].netwr
            lv_netwr = $filter('currency')(lv_netwr).replace('TL', '').replace(/\s/g, '');
            tablestr += '<tr>';
            tablestr += "<td>'" + responsedata[i].bukrs + "</td><td>" + responsedata[i].accno + "</td><td>" + responsedata[i].kdate + "</td><td>" + responsedata[i].umskz + "</td><td>" + responsedata[i].belnr + "</td><td>" + responsedata[i].blart + "</td><td>" + responsedata[i].bldat + "</td><td>" + responsedata[i].cpudt + "</td><td>" + responsedata[i].refno + "</td><td>" + responsedata[i].shtxt + "</td><td>" + responsedata[i].shkzx + lv_netwr + "</td><td>" + responsedata[i].waers + "</td>";
            tablestr += '</tr>';
            lv_netwr = "";
        }

        $('#excelContainer #cari-response-detail-excel tbody').append(tablestr);
        var isIE = false;
        if (navigator.userAgent.indexOf('MSIE') !== -1 || navigator.appVersion.indexOf('Trident/') > 0) {
            isIE = true;
        }
        if (isIE) {
            toCSV('cari-response-detail-excel');
        } else {
            tableToExcel('cari-response-detail-excel', '');
        }
    }
    $scope.openBabsReportDetail = function(mStcd2, stat) {
        var responsedata = JSON.parse(JSON.stringify($scope.babsreport));
        for (var i in responsedata) {
            if (responsedata[i].stcd2 == mStcd2) {

                $scope.rptn1 = responsedata[i].name1;
                $scope.apptx = responsedata[i].mstxt;
                $scope.appnm = responsedata[i].appnm;
                $scope.appem = responsedata[i].appem;
                $scope.appnw = responsedata[i].appnt;
                $scope.appwr = responsedata[i].appwr;
                $scope.appdc = responsedata[i].appdc;
                $scope.apprn = responsedata[i].apprs;
                $scope.appst = responsedata[i].mstat;
                $scope.appacnt = responsedata[i].appacnt;
                $scope.appsrc = responsedata[i].appsrc;
                $scope.contc = responsedata[i].contc;
                if (isNotEmpty(responsedata[i].applgn))
                    $scope.appurl = responsedata[i].applgn;
                else {
                    $scope.appurl = responsedata[i].appurl;
                }
                $scope.appurn = responsedata[i].uresn;
                if ($scope.appst == '4') {
                    $scope.rplyn = responsedata[i].rplyn;
                }

                $scope.appunm = responsedata[i].uname;
                if (responsedata[i].mstat != 1 && responsedata[i].mstat != 5) {
                    $scope.appdt = responsedata[i].appdt;
                    $scope.appuz = responsedata[i].appuz;
                } else {
                    $scope.appdt = "";
                    $scope.appuz = "";
                }
            }
        }
        $('#babsReportDetail').modal('show');
    }
    $scope.openCarireportDetail = function(mAccno, mFormn) {
        var responsedata = JSON.parse(JSON.stringify($scope.carireport));
        for (var i in responsedata) {
            if (responsedata[i].ndkunnr[0].accno == mAccno && responsedata[i].ndkunnr[0].formn == mFormn) {
                $scope.rptn1 = responsedata[i].ndkunnr[0].accnm;
                $scope.apptx = responsedata[i].ndkunnr[0].mstxt;
                $scope.mumsk = responsedata[i].ndkunnr[0].mumsk;
                $scope.appnm = responsedata[i].ndkunnr[0].appnm;
                $scope.appem = responsedata[i].ndkunnr[0].appem;
                $scope.apprn = responsedata[i].ndkunnr[0].apprs;
                $scope.appst = responsedata[i].ndkunnr[0].statu;
                $scope.appacnt = responsedata[i].ndkunnr[0].appacnt;
                $scope.appsrc = responsedata[i].ndkunnr[0].appsrc;
                $scope.contc = responsedata[i].ndkunnr[0].contc;
                $scope.appurl = responsedata[i].ndkunnr[0].appurl;
                $scope.appurn = responsedata[i].ndkunnr[0].uresn;
                $scope.new_bky = [];
                for (var k in responsedata[i].ndkunnr) {

                    var item = {
                        para: responsedata[i].ndkunnr[k].waers,
                        nettr2: responsedata[i].ndkunnr[k].nettr2,
                        netwr2: responsedata[i].ndkunnr[k].netwr2,
                    }
                    if (responsedata[i].ndkunnr[k].waers != undefined) {
                        $scope.new_bky.push(item);
                    }
                }
                if ($scope.appst == '4') {
                    $scope.rplyn = responsedata[i].ndkunnr[0].rplyn;
                }

                if (responsedata[i].ndkunnr[0].statu != 1 && responsedata[i].ndkunnr[0].statu != 5) {
                    $scope.appdt = responsedata[i].ndkunnr[0].appdt;
                    $scope.appuz = responsedata[i].ndkunnr[0].appuz;
                } else {
                    $scope.appdt = "";
                    $scope.appuz = "";
                }
            }
        }
        $('#babsReportDetail').modal('show');
    }

    $scope.SetMaliAyYil = function(csmonth, csyear) {
        $scope.selectedyear = csyear;
        $scope.selectedmonth = csmonth;
    }

    $scope.grafikRaporlamaDetay = function() {
        grafik_turu = "detay";
        google.charts.load('current', {
            'packages': ['corechart']
        });
        google.charts.setOnLoadCallback(drawVisualizationGrafikDetay);
    }

    $scope.grafikRaporlamaRakamsal = function() {
        grafik_turu = "rakam";
        google.charts.load("current", {
            packages: ["corechart"]
        });
        google.charts.setOnLoadCallback(drawVisualizationGrafikRakamsal);

    }

    $scope.grafikRaporlamaOransal = function() {
        grafik_turu = "oran";
        google.charts.load("current", {
            packages: ["corechart"]
        });
        google.charts.setOnLoadCallback(drawVisualizationGrafikOransal);

    }


    $scope.grafikRaporlamaCoklu = function() {
        grafikRaporlamaCoklu_get();
        grafik_turu = "coklu";
    }


    $scope.ExportExcelNew = function(type) {
        var grafiktabloList = $scope.grafiktabloList;
        $('#grafikDetayRapor tbody').html('');
        var tablestr = '';
        for (var i in grafiktabloList) {

            tablestr += '<tr>';
            tablestr += "<td>'" + grafiktabloList[i].mtext +
                "</td><td>" + grafiktabloList[i].waers +
                "</td><td>" + grafiktabloList[i].netwr +
                "</td><td>" + grafiktabloList[i].nettr +
                "</td><td>" + grafiktabloList[i].nettr2 +
                "</td><td>" + grafiktabloList[i].netwr2 +
                "</td><td>" + grafiktabloList[i].farknewtr +
                "</td><td>" + grafiktabloList[i].farknettr +
                "</td><td>" + grafiktabloList[i].torant +
                "</td><td>" + grafiktabloList[i].torana + "</td></tr>";
        }

        $('#grafikDetayRapor  tbody').append(tablestr);
        var isIE = false;
        if (navigator.userAgent.indexOf('MSIE') !== -1 || navigator.appVersion.indexOf('Trident/') > 0) {
            isIE = true;
        }
        if (isIE) {
            toCSV('grafikDetayRapor');
        } else {
            tableToExcel('grafikDetayRapor', 'Grafik Raporlama');
        }

    }

    $scope.ExportExcel = function(type) {
        var charType = gtypeChart = "";
        $scope.param = {
            maliyil: '',
            baorbs: '',
            sirkod: '',
            suser: '',
            gtype: '',
            gmtyp: '',
            type: '',
            maliay: ''
        }
        switch (type) {
            case "chart_div":
                $scope.param.type = "performancedata";
                $scope.param.gtype = '1';
                break;
            case "chart_div_Num":
                $scope.param.type = "performancedata";
                $scope.param.gtype = '2';
                break;
            case "oransalpasta":
                $scope.param.type = "dashboard";
                $scope.param.gtype = '1';

                if (cBabschbx == true) {
                    $scope.param.baorbs = getBabsNumber($('#contentbabscode').text());
                } else {
                    $scope.param.baorbs = '';
                }
                if (cYearschbx == true) {
                    $scope.param.maliyil = $('#contentmaliyil').text();
                } else {
                    $scope.param.maliyil = '';
                }
                if (cMonthschbx == true) {
                    $scope.param.maliay = getMonthNumber($('#contentmaliay').text());
                } else {
                    $scope.param.maliay = '';
                }
                break;
            case "piechart_3d_Num":
                $scope.param.type = "dashboard";
                $scope.param.gtype = '2';
                if (cBabschbx == true) {
                    $scope.param.baorbs = getBabsNumber($('#contentbabscode').text());
                } else {
                    $scope.param.baorbs = '';
                }
                if (cYearschbx == true) {
                    $scope.param.maliyil = $('#contentmaliyil').text();
                } else {
                    $scope.param.maliyil = '';
                }
                if (cMonthschbx == true) {
                    $scope.param.maliay = getMonthNumber($('#contentmaliay').text());
                } else {
                    $scope.param.maliay = '';
                }
                break;
            default:
                break;
        }
        $scope.param.maliyil = $('#contentmaliyil').text();
        $scope.param.baorbs = getBabsNumber($('#content2babscode').text());
        $scope.param.sirkod = $scope.selectedBukrs;
        selectedUser.suser = $scope.selectedUser;
        window.open('a006.htm?request=exportexcel&maliyil=' + $scope.param.maliyil + "&baorbs=" + $scope.param.baorbs +
            "&sirkod=" + $scope.param.sirkod + "&suser=" + $scope.param.suser + "&gtype=" + $scope.param.gtype + "&gmtyp=" + $scope.param.gmtyp + "&type=" + $scope.param.type +
            "&maliay=" + $scope.param.maliay);

    }

    function grafikRaporlamaCoklu_get() {

        dbgjahr = $('#contentmaliyil').text();
        dbbabs = getBabsNumber($('#contentbabscode').text());
        dbperio = getMonthNumber($('#contentmaliay').text());
        sirkod = $scope.selectedBukrs;
        selectedUser = $scope.selectedUser;
        var objmnth = 0;

        $.ajax({
            url: "a002.htm?request=coklugrafik",
            type: "post",
            data: {
                sirkod: sirkod,
                maliyil: dbgjahr,
                baorbs: dbbabs,
                maliay: dbperio
            },
            success: function(response) {

                responsedata = JSON.parse(response);
                if (responsedata != 1) {
                    var grafik_detay = responsedata.grafik_detay;
                    var grafik = responsedata.grafik;
                    var yillikadet = responsedata.yillikadet;
                    var yillikoran = responsedata.yillikoran;


                    grafikitem_new_mutabik = {
                        adet: 0,
                        adetoran: 0,
                        tutar: 0,
                        tutaroran: 0,
                        ay: ""
                    }
                    grafikitem_new_ilgilisi = {
                        adet: 0,
                        adetoran: 0,
                        tutar: 0,
                        tutaroran: 0,
                        ay: ""
                    }

                    grafikitem_new_mutabik_degil = {
                        adet: 0,
                        adetoran: 0,
                        tutar: 0,
                        tutaroran: 0,
                        ay: ""
                    }

                    grafikitem_new_mutabik_bekliyor = {
                        adet: 0,
                        adetoran: 0,
                        tutar: 0,
                        tutaroran: 0,
                        ay: ""
                    }


                    for (var i = 0; grafik.length > i; i++) {
                        grafik[i].nettr = grafik[i].nettr.replace(/\s/g, '');
                        grafik[i].netwr = grafik[i].netwr.replace(/\s/g, '');
                        grafik[i].nettr2 = grafik[i].nettr2.replace(/\s/g, '');
                        grafik[i].netwr2 = grafik[i].netwr2.replace(/\s/g, '');
                        grafik[i].farknettr = grafik[i].farknettr.replace(/\s/g, '');
                        grafik[i].farknetwr = grafik[i].farknetwr.replace(/\s/g, '');
                        if (grafik[i].nettr.indexOf('-') > 0) {
                            grafik[i].nettr = grafik[i].nettr.replace('-', '');
                            grafik[i].nettr = '-' + grafik[i].nettr;
                        }
                        if (grafik[i].netwr.indexOf('-') > 0) {
                            grafik[i].netwr = grafik[i].netwr.replace('-', '');
                            grafik[i].netwr = '-' + grafik[i].netwr;
                        }
                        if (grafik[i].nettr2.indexOf('-') > 0) {
                            grafik[i].nettr2 = grafik[i].nettr2.replace('-', '');
                            grafik[i].nettr2 = '-' + grafik[i].nettr2;
                        }
                        if (grafik[i].netwr2.indexOf('-') > 0) {
                            grafik[i].netwr2 = grafik[i].netwr2.replace('-', '');
                            grafik[i].netwr2 = '-' + grafik[i].netwr2;
                        }
                        if (grafik[i].farknettr.indexOf('-') > 0) {
                            grafik[i].farknettr = grafik[i].netwr.replace('-', '');
                            grafik[i].farknettr = '-' + grafik[i].farknettr;
                        }
                        if (grafik[i].farknetwr.indexOf('-') > 0) {
                            grafik[i].farknetwr = grafik[i].farknetwr.replace('-', '');
                            grafik[i].farknetwr = '-' + grafik[i].farknetwr;
                        }
                        if (dbbabs == '02') {
                            grafik[i].farknetwr = grafik[i].farknetwr * -1;
                            grafik[i].farknettr = grafik[i].farknettr * -1;
                            grafik[i].netwr2 = grafik[i].netwr2 * -1;
                            grafik[i].nettr2 = grafik[i].nettr2 * -1;
                            grafik[i].netwr = grafik[i].netwr * -1;
                            grafik[i].nettr = grafik[i].nettr * -1;
                        }

                        if (grafik[i].mstat == "2") {
                            grafikitem_new_mutabik.tutar = parseFloat(grafik[i].nettr);
                            grafikitem_new_mutabik.adet = parseInt(grafik[i].adet);
                        } else if (grafik[i].mstat == "3") {
                            grafikitem_new_mutabik_degil.tutar = parseFloat(grafik[i].nettr) + parseFloat(grafikitem_new_mutabik_degil.tutar);
                            grafikitem_new_mutabik_degil.adet = parseInt(grafik[i].adet) + parseInt(grafikitem_new_mutabik_degil.adet);
                        } else if (grafik[i].mstat == "4") {
                            grafikitem_new_ilgilisi.tutar = parseFloat(grafik[i].nettr) + parseFloat(grafikitem_new_ilgilisi.tutar);
                            grafikitem_new_ilgilisi.adet = parseInt(grafik[i].adet) + parseInt(grafikitem_new_ilgilisi.adet);
                        } else if (grafik[i].mstat != "6") {
                            grafikitem_new_mutabik_bekliyor.tutar = parseFloat(grafik[i].nettr) + parseFloat(grafikitem_new_mutabik_bekliyor.tutar);
                            grafikitem_new_mutabik_bekliyor.adet = parseInt(grafik[i].adet) + parseInt(grafikitem_new_mutabik_bekliyor.adet);
                        }
                    }



                    var genel_adet_oran = parseInt(grafikitem_new_mutabik.adet) + parseInt(grafikitem_new_mutabik_degil.adet) + parseInt(grafikitem_new_mutabik_bekliyor.adet);
                    var genel_tutar_oran = parseFloat(grafikitem_new_mutabik.tutar) + parseFloat(grafikitem_new_mutabik_degil.tutar) + parseFloat(grafikitem_new_mutabik_bekliyor.tutar);

                    grafikitem_new_mutabik.adetoran = parseInt(grafikitem_new_mutabik.adet) / genel_adet_oran * 100;
                    grafikitem_new_mutabik_degil.adetoran = parseInt(grafikitem_new_mutabik_degil.adet) / genel_adet_oran * 100;
                    grafikitem_new_mutabik_bekliyor.adetoran = parseInt(grafikitem_new_mutabik_bekliyor.adet) / genel_adet_oran * 100;
                    grafikitem_new_ilgilisi.adetoran = parseInt(grafikitem_new_ilgilisi.adet) / genel_adet_oran * 100;

                    grafikitem_new_mutabik.tutaroran = parseFloat(grafikitem_new_mutabik.tutar) / genel_tutar_oran * 100;
                    grafikitem_new_mutabik_degil.tutaroran = parseFloat(grafikitem_new_mutabik_degil.tutar) / genel_tutar_oran * 100;
                    grafikitem_new_mutabik_bekliyor.tutaroran = parseFloat(grafikitem_new_mutabik_bekliyor.tutar) / genel_tutar_oran * 100;
                    grafikitem_new_ilgilisi.tutaroran = parseFloat(grafikitem_new_ilgilisi.tutar) / genel_tutar_oran * 100;


                    listeyillik_grafikitem_new_mutabik = [];
                    listeyillik_grafikitem_new_mutabik_degil = [];
                    listeyillik_grafikitem_new_ilgilisi = [];
                    listeyillik_grafikitem_new_mutabik_bekliyor = [];

                    for (var i = 0; yillikadet.length > i; i++) {

                        if (yillikadet[i].mstat == "2") {
                            yillik_grafikitem_new_mutabik.adet = parseInt(yillikadet[i].adet);
                            yillik_grafikitem_new_mutabik.ay = parseInt(yillikadet[i].perio);
                            listeyillik_grafikitem_new_mutabik.push(yillik_grafikitem_new_mutabik);
                        } else if (yillikadet[i].mstat == "3") {
                            yillik_grafikitem_new_mutabik_degil.adet = parseInt(yillikadet[i].adet);
                            yillik_grafikitem_new_mutabik_degil.ay = parseInt(yillikadet[i].perio);
                            listeyillik_grafikitem_new_mutabik_degil.push(yillik_grafikitem_new_mutabik_degil);

                        } else if (yillikadet[i].mstat == "4") {

                            yillik_grafikitem_new_ilgilisi.adet = parseInt(yillikadet[i].adet);
                            yillik_grafikitem_new_ilgilisi.ay = parseInt(yillikadet[i].perio);
                            listeyillik_grafikitem_new_ilgilisi.push(yillik_grafikitem_new_ilgilisi);

                        } else if (yillikadet[i].mstat == "7") {

                            yillik_grafikitem_new_mutabik_bekliyor.adet = parseInt(yillikadet[i].adet);
                            yillik_grafikitem_new_mutabik_bekliyor.ay = parseInt(yillikadet[i].perio);

                            listeyillik_grafikitem_new_mutabik_bekliyor.push(yillik_grafikitem_new_mutabik_bekliyor)
                        }

                    }

                    listeyillik_grafikitem_new_mutabik_oran = [];
                    listeyillik_grafikitem_new_mutabik_degil_oran = [];
                    listeyillik_grafikitem_new_ilgilisi_oran = [];
                    listeyillik_grafikitem_new_mutabik_bekliyor_oran = [];


                    for (var i = 0; yillikoran.length > i; i++) {


                        if (yillikoran[i].mstat == "2") {
                            yillik_grafikitem_new_mutabik.tutar = parseFloat(yillikoran[i].nettr);
                            yillik_grafikitem_new_mutabik.ay = parseInt(yillikoran[i].perio);
                            listeyillik_grafikitem_new_mutabik_oran.push(yillik_grafikitem_new_mutabik);
                        } else if (yillikoran[i].mstat == "3") {
                            yillik_grafikitem_new_mutabik_degil.tutar = parseFloat(yillikoran[i].nettr);
                            yillik_grafikitem_new_mutabik_degil.ay = parseInt(yillikoran[i].perio);
                            listeyillik_grafikitem_new_mutabik_degil_oran.push(yillik_grafikitem_new_mutabik_degil);

                        } else if (yillikoran[i].mstat == "4") {
                            yillik_grafikitem_new_ilgilisi.tutar = parseFloat(yillikoran[i].nettr);
                            yillik_grafikitem_new_ilgilisi.ay = parseInt(yillikoran[i].perio);
                            listeyillik_grafikitem_new_ilgilisi_oran.push(yillik_grafikitem_new_ilgilisi);
                        } else if (yillikoran[i].mstat == "7") {
                            yillik_grafikitem_new_mutabik_bekliyor.tutar = parseFloat(yillikoran[i].nettr);
                            yillik_grafikitem_new_mutabik_bekliyor.ay = parseInt(yillikoran[i].perio);
                            listeyillik_grafikitem_new_mutabik_bekliyor_oran.push(yillik_grafikitem_new_mutabik_bekliyor)
                        }

                    }



                    google.charts.load('current', {
                        packages: ['corechart', 'bar']
                    });
                    google.charts.setOnLoadCallback(drawChartCoklu);




                }
            },
            error: function(jqXHR, textStatus, errorThrown) {}
        });
    }

    function drawChartCoklu() {

        var tutar1 = grafikitem_new_mutabik.tutar;
        var tutar2 = grafikitem_new_mutabik_bekliyor.tutar;
        var tutar3 = grafikitem_new_mutabik_degil.tutar;

        grafikitem_new_mutabik.tutar = $filter('currency')(grafikitem_new_mutabik.tutar).replace('TL', '').replace(/\s/g, '');
        grafikitem_new_mutabik_degil.tutar = $filter('currency')(grafikitem_new_mutabik_degil.tutar).replace('TL', '').replace(/\s/g, '');
        grafikitem_new_mutabik_bekliyor.tutar = $filter('currency')(grafikitem_new_mutabik_bekliyor.tutar).replace('TL', '').replace(/\s/g, '');


        var grafikitem_new_mutabiktutar = grafikitem_new_mutabik.tutar.toString() + "TL";
        var grafikitem_new_mutabik_degiltutar = grafikitem_new_mutabik_degil.tutar.toString() + "TL";
        var grafikitem_new_mutabik_bekliyortutar = grafikitem_new_mutabik_bekliyor.tutar.toString() + "TL";

        grafikitem_new_mutabik.adetoran = Math.round(grafikitem_new_mutabik.adetoran);
        grafikitem_new_mutabik_degil.adetoran = Math.round(grafikitem_new_mutabik_degil.adetoran);
        grafikitem_new_mutabik_bekliyor.adetoran = Math.round(grafikitem_new_mutabik_bekliyor.adetoran);

        grafikitem_new_mutabik.tutaroran = Math.round(grafikitem_new_mutabik.tutaroran);
        grafikitem_new_mutabik_degil.tutaroran = Math.round(grafikitem_new_mutabik_degil.tutaroran);
        grafikitem_new_mutabik_bekliyor.tutaroran = Math.round(grafikitem_new_mutabik_bekliyor.tutaroran);

        $scope.$apply(function() {


            $scope.grafik_mutabik_toplam_tutar = tutar1 + tutar2 + tutar3;
            $scope.grafik_mutabik_toplam_tutar = $filter('currency')($scope.grafik_mutabik_toplam_tutar).replace('TL', '').replace(/\s/g, '');



            $scope.grafik_mutabik = {
                adet: parseInt(grafikitem_new_mutabik.adet),
                adetoran: parseInt(grafikitem_new_mutabik.adetoran),
                tutar: $filter('currency')(tutar1).replace('TL', '').replace(/\s/g, ''),
                tutaroran: parseInt(grafikitem_new_mutabik.tutaroran),
            };

            $scope.grafik_mutabikbekliyor = {
                adet: parseInt(grafikitem_new_mutabik_bekliyor.adet),
                adetoran: parseInt(grafikitem_new_mutabik_bekliyor.adetoran),
                tutar: $filter('currency')(tutar2).replace('TL', '').replace(/\s/g, ''),
                tutaroran: parseInt(grafikitem_new_mutabik_bekliyor.tutaroran),
            };


            $scope.grafik_mutabikdegilim = {
                adet: parseInt(grafikitem_new_mutabik_degil.adet),
                adetoran: parseInt(grafikitem_new_mutabik_degil.adetoran),
                tutar: $filter('currency')(tutar3).replace('TL', '').replace(/\s/g, ''),
                tutaroran: parseInt(grafikitem_new_mutabik_degil.tutaroran),
            };
        });




        var dataaa = google.visualization.arrayToDataTable([
            ['Mutabakat Tipi', 'Adet', {
                type: 'string',
                role: 'annotation'
            }, {
                type: 'string',
                role: 'tooltip'
            }, 'Tutar', {
                type: 'string',
                role: 'annotation'
            }, {
                type: 'string',
                role: 'tooltip'
            }, ],
            ['Mutabıkız', grafikitem_new_mutabik.adetoran, (grafikitem_new_mutabik.adetoran.toString() + "%"), ("Adet = " + grafikitem_new_mutabik.adet.toString()), grafikitem_new_mutabik.tutaroran, (grafikitem_new_mutabik.tutaroran.toString() + "%"), ("Tutar = " + grafikitem_new_mutabik.tutar.toString())],
            ['Mutabık Değiliz', grafikitem_new_mutabik_degil.adetoran, (grafikitem_new_mutabik_degil.adetoran.toString() + "%"), ("Adet = " + grafikitem_new_mutabik_degil.adet.toString()), grafikitem_new_mutabik_degil.tutaroran, (grafikitem_new_mutabik_degil.tutaroran.toString() + "%"), ("Tutar = " + grafikitem_new_mutabik_degil.tutar.toString())],
            ['Mutabakat Bekliyor', grafikitem_new_mutabik_bekliyor.adetoran, (grafikitem_new_mutabik_bekliyor.adetoran.toString() + "%"), ("Adet = " + grafikitem_new_mutabik_bekliyor.adet.toString()), grafikitem_new_mutabik_bekliyor.tutaroran, (grafikitem_new_mutabik_bekliyor.tutaroran.toString() + "%"), ("Tutar = " + grafikitem_new_mutabik_bekliyor.tutar.toString())]
        ]);



        var optionssss = {
            title: 'Mutabakat Raporu',
            height: 400,
            width: 800,
            chartArea: {
                width: '70%'
            },
            vAxis: {
                title: 'Yüzde%',
                ticks: [0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100]
            },
            is3D: true,
            annotations: {
                alwaysOutside: true,
                textStyle: {
                    color: 'black',
                    fontSize: 14
                },

            },
            colors: [color1, color2],
        };


        var chart2 = new google.visualization.ColumnChart(document.getElementById('chart_div_detay'));
        chart2.draw(dataaa, optionssss);

        google.charts.load('current', {
            'packages': ['corechart']
        });
        google.charts.setOnLoadCallback(drawChartCokluyillikadet);

    }

    function drawChartCokluyillikadet() {

        var mutabik_bekliyor1 = mutabik_degil1 = mutabik1 = new_ilgilisi1 = 0;
        var mutabik_bekliyor2 = mutabik_degil2 = mutabik2 = new_ilgilisi2 = 0;
        var mutabik_bekliyor3 = mutabik_degil3 = mutabik3 = new_ilgilisi3 = 0;
        var mutabik_bekliyor4 = mutabik_degil4 = mutabik4 = new_ilgilisi4 = 0;
        var mutabik_bekliyor5 = mutabik_degil5 = mutabik5 = new_ilgilisi5 = 0;
        var mutabik_bekliyor6 = mutabik_degil6 = mutabik6 = new_ilgilisi6 = 0;
        var mutabik_bekliyor7 = mutabik_degil7 = mutabik7 = new_ilgilisi7 = 0;
        var mutabik_bekliyor8 = mutabik_degil8 = mutabik8 = new_ilgilisi8 = 0;
        var mutabik_bekliyor9 = mutabik_degil9 = mutabik9 = new_ilgilisi9 = 0;
        var mutabik_bekliyor10 = mutabik_degil10 = mutabik10 = new_ilgilisi10 = 0;
        var mutabik_bekliyor11 = mutabik_degil11 = mutabik11 = new_ilgilisi11 = 0;
        var mutabik_bekliyor12 = mutabik_degil12 = mutabik12 = new_ilgilisi12 = 0;


        for (var i = 1; i < 13; i++) {
            for (var ii = 0; ii < listeyillik_grafikitem_new_mutabik.length; ii++) {

                if (listeyillik_grafikitem_new_mutabik[ii].ay == i) {
                    switch (i) {
                        case 1:
                            mutabik1 = listeyillik_grafikitem_new_mutabik[ii].adet;
                            break;
                        case 2:
                            mutabik2 = listeyillik_grafikitem_new_mutabik[ii].adet;
                            break;
                        case 3:
                            mutabik3 = listeyillik_grafikitem_new_mutabik[ii].adet;
                            break;
                        case 4:
                            mutabik4 = listeyillik_grafikitem_new_mutabik[ii].adet;
                            break;
                        case 5:
                            mutabik5 = listeyillik_grafikitem_new_mutabik[ii].adet;
                            break;
                        case 6:
                            mutabik6 = listeyillik_grafikitem_new_mutabik[ii].adet;
                            break;
                        case 7:
                            mutabik7 = listeyillik_grafikitem_new_mutabik[ii].adet;
                            break;
                        case 8:
                            mutabik8 = listeyillik_grafikitem_new_mutabik[ii].adet;
                            break;
                        case 9:
                            mutabik9 = listeyillik_grafikitem_new_mutabik[ii].adet;
                            break;
                        case 10:
                            mutabik10 = listeyillik_grafikitem_new_mutabik[ii].adet;
                            break;
                        case 11:
                            mutabik11 = listeyillik_grafikitem_new_mutabik[ii].adet;
                            break;
                        case 12:
                            mutabik12 = listeyillik_grafikitem_new_mutabik[ii].adet;
                            break;
                        default:

                    }
                }

            }



            for (var ii = 0; ii < listeyillik_grafikitem_new_mutabik_bekliyor.length; ii++) {
                if (listeyillik_grafikitem_new_mutabik_bekliyor[ii].ay == i) {
                    switch (i) {
                        case 1:
                            mutabik_bekliyor1 = listeyillik_grafikitem_new_mutabik_bekliyor[ii].adet;
                            break;
                        case 2:
                            mutabik_bekliyor2 = listeyillik_grafikitem_new_mutabik_bekliyor[ii].adet;
                            break;
                        case 3:
                            mutabik_bekliyor3 = listeyillik_grafikitem_new_mutabik_bekliyor[ii].adet;
                            break;
                        case 4:
                            mutabik_bekliyor4 = listeyillik_grafikitem_new_mutabik_bekliyor[ii].adet;
                            break;
                        case 5:
                            mutabik_bekliyor5 = listeyillik_grafikitem_new_mutabik_bekliyor[ii].adet;
                            break;
                        case 6:
                            mutabik_bekliyor6 = listeyillik_grafikitem_new_mutabik_bekliyor[ii].adet;
                            break;
                        case 7:
                            mutabik_bekliyor7 = listeyillik_grafikitem_new_mutabik_bekliyor[ii].adet;
                            break;
                        case 8:
                            mutabik_bekliyor8 = listeyillik_grafikitem_new_mutabik_bekliyor[ii].adet;
                            break;
                        case 9:
                            mutabik_bekliyor9 = listeyillik_grafikitem_new_mutabik_bekliyor[ii].adet;
                            break;
                        case 10:
                            mutabik_bekliyor10 = listeyillik_grafikitem_new_mutabik_bekliyor[ii].adet;
                            break;
                        case 11:
                            mutabik_bekliyor11 = listeyillik_grafikitem_new_mutabik_bekliyor[ii].adet;
                            break;
                        case 12:
                            mutabik_bekliyor12 = listeyillik_grafikitem_new_mutabik_bekliyor[ii].adet;
                            break;
                        default:

                    }
                }
            }



            for (var ii = 0; ii < listeyillik_grafikitem_new_mutabik_degil.length; ii++) {
                if (listeyillik_grafikitem_new_mutabik_degil[ii].ay == i) {
                    switch (i) {
                        case 1:
                            mutabik_degil1 = listeyillik_grafikitem_new_mutabik_degil[ii].adet;
                            break;
                        case 2:
                            mutabik_degil2 = listeyillik_grafikitem_new_mutabik_degil[ii].adet;
                            break;
                        case 3:
                            mutabik_degil3 = listeyillik_grafikitem_new_mutabik_degil[ii].adet;
                            break;
                        case 4:
                            mutabik_degil4 = listeyillik_grafikitem_new_mutabik_degil[ii].adet;
                            break;
                        case 5:
                            mutabik_degil5 = listeyillik_grafikitem_new_mutabik_degil[ii].adet;
                            break;
                        case 6:
                            mutabik_degil6 = listeyillik_grafikitem_new_mutabik_degil[ii].adet;
                            break;
                        case 7:
                            mutabik_degil7 = listeyillik_grafikitem_new_mutabik_degil[ii].adet;
                            break;
                        case 8:
                            mutabik_degil8 = listeyillik_grafikitem_new_mutabik_degil[ii].adet;
                            break;
                        case 9:
                            mutabik_degil9 = listeyillik_grafikitem_new_mutabik_degil[ii].adet;
                            break;
                        case 10:
                            mutabik_degil10 = listeyillik_grafikitem_new_mutabik_degil[ii].adet;
                            break;
                        case 11:
                            mutabik_degil11 = listeyillik_grafikitem_new_mutabik_degil[ii].adet;
                            break;
                        case 12:
                            mutabik_degil12 = listeyillik_grafikitem_new_mutabik_degil[ii].adet;
                            break;
                        default:

                    }
                }
            }

        }


        var maxadet = [];
        maxadet.push(mutabik1 + mutabik_degil1 + mutabik_bekliyor1);
        maxadet.push(mutabik2 + mutabik_degil2 + mutabik_bekliyor2);
        maxadet.push(mutabik3 + mutabik_degil3 + mutabik_bekliyor3);
        maxadet.push(mutabik4 + mutabik_degil4 + mutabik_bekliyor4);
        maxadet.push(mutabik5 + mutabik_degil5 + mutabik_bekliyor5);
        maxadet.push(mutabik6 + mutabik_degil6 + mutabik_bekliyor6);
        maxadet.push(mutabik7 + mutabik_degil7 + mutabik_bekliyor7);
        maxadet.push(mutabik8 + mutabik_degil8 + mutabik_bekliyor8);
        maxadet.push(mutabik9 + mutabik_degil9 + mutabik_bekliyor9);
        maxadet.push(mutabik10 + mutabik_degil10 + mutabik_bekliyor10);
        maxadet.push(mutabik11 + mutabik_degil11 + mutabik_bekliyor11);
        maxadet.push(mutabik12 + mutabik_degil12 + mutabik_bekliyor12);

        var max_adet = Math.max.apply(null, maxadet);

        var data222 = google.visualization.arrayToDataTable([
            ['Aylar', 'Mutabıkız', {
                type: 'string',
                role: 'annotation'
            }, 'Mutabık Değiliz', {
                type: 'string',
                role: 'annotation'
            }, 'Mutabakat Bekliyor', {
                type: 'string',
                role: 'annotation'
            }],
            ['01', Math.round(mutabik1 / max_adet * 100), (Math.round(mutabik1 / max_adet * 100).toString() + "%"), Math.round(mutabik_degil1 / max_adet * 100), (Math.round(mutabik_degil1 / max_adet * 100).toString() + "%"), Math.round(mutabik_bekliyor1 / max_adet * 100), (Math.round(mutabik_bekliyor1 / max_adet * 100).toString() + "%")],
            ['02', Math.round(mutabik2 / max_adet * 100), (Math.round(mutabik2 / max_adet * 100).toString() + "%"), Math.round(mutabik_degil2 / max_adet * 100), (Math.round(mutabik_degil2 / max_adet * 100).toString() + "%"), Math.round(mutabik_bekliyor2 / max_adet * 100), (Math.round(mutabik_bekliyor2 / max_adet * 100).toString() + "%")],
            ['03', Math.round(mutabik3 / max_adet * 100), (Math.round(mutabik3 / max_adet * 100).toString() + "%"), Math.round(mutabik_degil3 / max_adet * 100), (Math.round(mutabik_degil3 / max_adet * 100).toString() + "%"), Math.round(mutabik_bekliyor3 / max_adet * 100), (Math.round(mutabik_bekliyor3 / max_adet * 100).toString() + "%")],
            ['04', Math.round(mutabik4 / max_adet * 100), (Math.round(mutabik4 / max_adet * 100).toString() + "%"), Math.round(mutabik_degil4 / max_adet * 100), (Math.round(mutabik_degil4 / max_adet * 100).toString() + "%"), Math.round(mutabik_bekliyor4 / max_adet * 100), (Math.round(mutabik_bekliyor4 / max_adet * 100).toString() + "%")],
            ['05', Math.round(mutabik5 / max_adet * 100), (Math.round(mutabik5 / max_adet * 100).toString() + "%"), Math.round(mutabik_degil5 / max_adet * 100), (Math.round(mutabik_degil5 / max_adet * 100).toString() + "%"), Math.round(mutabik_bekliyor5 / max_adet * 100), (Math.round(mutabik_bekliyor5 / max_adet * 100).toString() + "%")],
            ['06', Math.round(mutabik6 / max_adet * 100), (Math.round(mutabik6 / max_adet * 100).toString() + "%"), Math.round(mutabik_degil6 / max_adet * 100), (Math.round(mutabik_degil6 / max_adet * 100).toString() + "%"), Math.round(mutabik_bekliyor6 / max_adet * 100), (Math.round(mutabik_bekliyor6 / max_adet * 100).toString() + "%")],
            ['07', Math.round(mutabik7 / max_adet * 100), (Math.round(mutabik7 / max_adet * 100).toString() + "%"), Math.round(mutabik_degil7 / max_adet * 100), (Math.round(mutabik_degil7 / max_adet * 100).toString() + "%"), Math.round(mutabik_bekliyor7 / max_adet * 100), (Math.round(mutabik_bekliyor7 / max_adet * 100).toString() + "%")],
            ['08', Math.round(mutabik8 / max_adet * 100), (Math.round(mutabik8 / max_adet * 100).toString() + "%"), Math.round(mutabik_degil8 / max_adet * 100), (Math.round(mutabik_degil8 / max_adet * 100).toString() + "%"), Math.round(mutabik_bekliyor8 / max_adet * 100), (Math.round(mutabik_bekliyor8 / max_adet * 100).toString() + "%")],
            ['09', Math.round(mutabik9 / max_adet * 100), (Math.round(mutabik9 / max_adet * 100).toString() + "%"), Math.round(mutabik_degil9 / max_adet * 100), (Math.round(mutabik_degil9 / max_adet * 100).toString() + "%"), Math.round(mutabik_bekliyor9 / max_adet * 100), (Math.round(mutabik_bekliyor9 / max_adet * 100).toString() + "%")],
            ['10', Math.round(mutabik10 / max_adet * 100), (Math.round(mutabik10 / max_adet * 100).toString() + "%"), Math.round(mutabik_degil10 / max_adet * 100), (Math.round(mutabik_degil10 / max_adet * 100).toString() + "%"), Math.round(mutabik_bekliyor10 / max_adet * 100), (Math.round(mutabik_bekliyor10 / max_adet * 100).toString() + "%")],
            ['11', Math.round(mutabik11 / max_adet * 100), (Math.round(mutabik11 / max_adet * 100).toString() + "%"), Math.round(mutabik_degil11 / max_adet * 100), (Math.round(mutabik_degil11 / max_adet * 100).toString() + "%"), Math.round(mutabik_bekliyor11 / max_adet * 100), (Math.round(mutabik_bekliyor11 / max_adet * 100).toString() + "%")],
            ['12', Math.round(mutabik12 / max_adet * 100), (Math.round(mutabik12 / max_adet * 100).toString() + "%"), Math.round(mutabik_degil12 / max_adet * 100), (Math.round(mutabik_degil12 / max_adet * 100).toString() + "%"), Math.round(mutabik_bekliyor12 / max_adet * 100), (Math.round(mutabik_bekliyor12 / max_adet * 100).toString() + "%")]
        ]);

        var options2 = {
            title: 'Aylara Göre Adet Değişimi',
            height: 400,
            is3D: true,
            annotations: {
                alwaysOutside: true,
                textStyle: {
                    color: 'black',
                    fontSize: 14

                },

            },
            colors: [color1, color2, color3],
            width: 800,
            vAxis: {
                title: 'Yüzde%',
                ticks: [0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100]
            },
            curveType: 'none',
            legend: {
                position: 'bottom'
            }
        };

        var chart3 = new google.visualization.LineChart(document.getElementById('curve_chart2'));
        chart3.draw(data222, options2);

        google.charts.load('current', {
            'packages': ['corechart']
        });
        google.charts.setOnLoadCallback(drawChartCokluyillikoran);
    }

    function drawChartCokluyillikoran() {

        var mutabik_bekliyor1 = mutabik_degil1 = mutabik1 = new_ilgilisi1 = 0;
        var mutabik_bekliyor2 = mutabik_degil2 = mutabik2 = new_ilgilisi2 = 0;
        var mutabik_bekliyor3 = mutabik_degil3 = mutabik3 = new_ilgilisi3 = 0;
        var mutabik_bekliyor4 = mutabik_degil4 = mutabik4 = new_ilgilisi4 = 0;
        var mutabik_bekliyor5 = mutabik_degil5 = mutabik5 = new_ilgilisi5 = 0;
        var mutabik_bekliyor6 = mutabik_degil6 = mutabik6 = new_ilgilisi6 = 0;
        var mutabik_bekliyor7 = mutabik_degil7 = mutabik7 = new_ilgilisi7 = 0;
        var mutabik_bekliyor8 = mutabik_degil8 = mutabik8 = new_ilgilisi8 = 0;
        var mutabik_bekliyor9 = mutabik_degil9 = mutabik9 = new_ilgilisi9 = 0;
        var mutabik_bekliyor10 = mutabik_degil10 = mutabik10 = new_ilgilisi10 = 0;
        var mutabik_bekliyor11 = mutabik_degil11 = mutabik11 = new_ilgilisi11 = 0;
        var mutabik_bekliyor12 = mutabik_degil12 = mutabik12 = new_ilgilisi12 = 0;
        for (var i = 1; i < 13; i++) {

            for (var ii = 0; ii < listeyillik_grafikitem_new_mutabik_oran.length; ii++) {
                if (listeyillik_grafikitem_new_mutabik_oran[ii].ay == i) {
                    switch (i) {
                        case 1:
                            mutabik1 = listeyillik_grafikitem_new_mutabik_oran[ii].tutar;
                            break;
                        case 2:
                            mutabik2 = listeyillik_grafikitem_new_mutabik_oran[ii].tutar;
                            break;
                        case 3:
                            mutabik3 = listeyillik_grafikitem_new_mutabik_oran[ii].tutar;
                            break;
                        case 4:
                            mutabik4 = listeyillik_grafikitem_new_mutabik_oran[ii].tutar;
                            break;
                        case 5:
                            mutabik5 = listeyillik_grafikitem_new_mutabik_oran[ii].tutar;
                            break;
                        case 6:
                            mutabik6 = listeyillik_grafikitem_new_mutabik_oran[ii].tutar;
                            break;
                        case 7:
                            mutabik7 = listeyillik_grafikitem_new_mutabik_oran[ii].tutar;
                            break;
                        case 8:
                            mutabik8 = listeyillik_grafikitem_new_mutabik_oran[ii].tutar;
                            break;
                        case 9:
                            mutabik9 = listeyillik_grafikitem_new_mutabik_oran[ii].tutar;
                            break;
                        case 10:
                            mutabik10 = listeyillik_grafikitem_new_mutabik_oran[ii].tutar;
                            break;
                        case 11:
                            mutabik11 = listeyillik_grafikitem_new_mutabik_oran[ii].tutar;
                            break;
                        case 12:
                            mutabik12 = listeyillik_grafikitem_new_mutabik_oran[ii].tutar;
                            break;
                        default:

                    }
                }
            }




            for (var ii = 0; ii < listeyillik_grafikitem_new_mutabik_bekliyor.length; ii++) {
                if (listeyillik_grafikitem_new_mutabik_bekliyor[ii].ay == i) {
                    switch (i) {
                        case 1:
                            mutabik_bekliyor1 = listeyillik_grafikitem_new_mutabik_bekliyor[ii].tutar;
                            break;
                        case 2:
                            mutabik_bekliyor2 = listeyillik_grafikitem_new_mutabik_bekliyor[ii].tutar;
                            break;
                        case 3:
                            mutabik_bekliyor3 = listeyillik_grafikitem_new_mutabik_bekliyor[ii].tutar;
                            break;
                        case 4:
                            mutabik_bekliyor4 = listeyillik_grafikitem_new_mutabik_bekliyor[ii].tutar;
                            break;
                        case 5:
                            mutabik_bekliyor5 = listeyillik_grafikitem_new_mutabik_bekliyor[ii].tutar;
                            break;
                        case 6:
                            mutabik_bekliyor6 = listeyillik_grafikitem_new_mutabik_bekliyor[ii].tutar;
                            break;
                        case 7:
                            mutabik_bekliyor7 = listeyillik_grafikitem_new_mutabik_bekliyor[ii].tutar;
                            break;
                        case 8:
                            mutabik_bekliyor8 = listeyillik_grafikitem_new_mutabik_bekliyor[ii].tutar;
                            break;
                        case 9:
                            mutabik_bekliyor9 = listeyillik_grafikitem_new_mutabik_bekliyor[ii].tutar;
                            break;
                        case 10:
                            mutabik_bekliyor10 = listeyillik_grafikitem_new_mutabik_bekliyor[ii].tutar;
                            break;
                        case 11:
                            mutabik_bekliyor11 = listeyillik_grafikitem_new_mutabik_bekliyor[ii].tutar;
                            break;
                        case 12:
                            mutabik_bekliyor12 = listeyillik_grafikitem_new_mutabik_bekliyor[ii].tutar;
                            break;
                        default:

                    }
                }
            }




            for (var ii = 0; ii < listeyillik_grafikitem_new_mutabik_degil_oran.length; ii++) {
                if (listeyillik_grafikitem_new_mutabik_degil_oran[ii].ay == i) {
                    switch (i) {
                        case 1:
                            mutabik_degil1 = listeyillik_grafikitem_new_mutabik_degil_oran[ii].tutar;
                            break;
                        case 2:
                            mutabik_degil2 = listeyillik_grafikitem_new_mutabik_degil_oran[ii].tutar;
                            break;
                        case 3:
                            mutabik_degil3 = listeyillik_grafikitem_new_mutabik_degil_oran[ii].tutar;
                            break;
                        case 4:
                            mutabik_degil4 = listeyillik_grafikitem_new_mutabik_degil_oran[ii].tutar;
                            break;
                        case 5:
                            mutabik_degil5 = listeyillik_grafikitem_new_mutabik_degil_oran[ii].tutar;
                            break;
                        case 6:
                            mutabik_degil6 = listeyillik_grafikitem_new_mutabik_degil_oran[ii].tutar;
                            break;
                        case 7:
                            mutabik_degil7 = listeyillik_grafikitem_new_mutabik_degil_oran[ii].tutar;
                            break;
                        case 8:
                            mutabik_degil8 = listeyillik_grafikitem_new_mutabik_degil_oran[ii].tutar;
                            break;
                        case 9:
                            mutabik_degil9 = listeyillik_grafikitem_new_mutabik_degil_oran[ii].tutar;
                            break;
                        case 10:
                            mutabik_degil10 = listeyillik_grafikitem_new_mutabik_degil_oran[ii].tutar;
                            break;
                        case 11:
                            mutabik_degil11 = listeyillik_grafikitem_new_mutabik_degil_oran[ii].tutar;
                            break;
                        case 12:
                            mutabik_degil12 = listeyillik_grafikitem_new_mutabik_degil_oran[ii].tutar;
                            break;
                        default:

                    }
                }
            }
        }



        var maxadet = [];
        maxadet.push(mutabik1 + mutabik_degil1 + mutabik_bekliyor1);
        maxadet.push(mutabik2 + mutabik_degil2 + mutabik_bekliyor2);
        maxadet.push(mutabik3 + mutabik_degil3 + mutabik_bekliyor3);
        maxadet.push(mutabik4 + mutabik_degil4 + mutabik_bekliyor4);
        maxadet.push(mutabik5 + mutabik_degil5 + mutabik_bekliyor5);
        maxadet.push(mutabik6 + mutabik_degil6 + mutabik_bekliyor6);
        maxadet.push(mutabik7 + mutabik_degil7 + mutabik_bekliyor7);
        maxadet.push(mutabik8 + mutabik_degil8 + mutabik_bekliyor8);
        maxadet.push(mutabik9 + mutabik_degil9 + mutabik_bekliyor9);
        maxadet.push(mutabik10 + mutabik_degil10 + mutabik_bekliyor10);
        maxadet.push(mutabik11 + mutabik_degil11 + mutabik_bekliyor11);
        maxadet.push(mutabik12 + mutabik_degil12 + mutabik_bekliyor12);


        var max_adet = Math.max.apply(null, maxadet);



        var data222 = google.visualization.arrayToDataTable([
            ['Aylar', 'Mutabıkız', {
                type: 'string',
                role: 'annotation'
            }, 'Mutabık Değiliz', {
                type: 'string',
                role: 'annotation'
            }, 'Mutabakat Bekliyor', {
                type: 'string',
                role: 'annotation'
            }],
            ['01', Math.round(mutabik1 / max_adet * 100), (Math.round(mutabik1 / max_adet * 100).toString() + "%"), Math.round(mutabik_degil1 / max_adet * 100), (Math.round(mutabik_degil1 / max_adet * 100).toString() + "%"), Math.round(mutabik_bekliyor1 / max_adet * 100), (Math.round(mutabik_bekliyor1 / max_adet * 100).toString() + "%")],
            ['02', Math.round(mutabik2 / max_adet * 100), (Math.round(mutabik2 / max_adet * 100).toString() + "%"), Math.round(mutabik_degil2 / max_adet * 100), (Math.round(mutabik_degil2 / max_adet * 100).toString() + "%"), Math.round(mutabik_bekliyor2 / max_adet * 100), (Math.round(mutabik_bekliyor2 / max_adet * 100).toString() + "%")],
            ['03', Math.round(mutabik3 / max_adet * 100), (Math.round(mutabik3 / max_adet * 100).toString() + "%"), Math.round(mutabik_degil3 / max_adet * 100), (Math.round(mutabik_degil3 / max_adet * 100).toString() + "%"), Math.round(mutabik_bekliyor3 / max_adet * 100), (Math.round(mutabik_bekliyor3 / max_adet * 100).toString() + "%")],
            ['04', Math.round(mutabik4 / max_adet * 100), (Math.round(mutabik4 / max_adet * 100).toString() + "%"), Math.round(mutabik_degil4 / max_adet * 100), (Math.round(mutabik_degil4 / max_adet * 100).toString() + "%"), Math.round(mutabik_bekliyor4 / max_adet * 100), (Math.round(mutabik_bekliyor4 / max_adet * 100).toString() + "%")],
            ['05', Math.round(mutabik5 / max_adet * 100), (Math.round(mutabik5 / max_adet * 100).toString() + "%"), Math.round(mutabik_degil5 / max_adet * 100), (Math.round(mutabik_degil5 / max_adet * 100).toString() + "%"), Math.round(mutabik_bekliyor5 / max_adet * 100), (Math.round(mutabik_bekliyor5 / max_adet * 100).toString() + "%")],
            ['06', Math.round(mutabik6 / max_adet * 100), (Math.round(mutabik6 / max_adet * 100).toString() + "%"), Math.round(mutabik_degil6 / max_adet * 100), (Math.round(mutabik_degil6 / max_adet * 100).toString() + "%"), Math.round(mutabik_bekliyor6 / max_adet * 100), (Math.round(mutabik_bekliyor6 / max_adet * 100).toString() + "%")],
            ['07', Math.round(mutabik7 / max_adet * 100), (Math.round(mutabik7 / max_adet * 100).toString() + "%"), Math.round(mutabik_degil7 / max_adet * 100), (Math.round(mutabik_degil7 / max_adet * 100).toString() + "%"), Math.round(mutabik_bekliyor7 / max_adet * 100), (Math.round(mutabik_bekliyor7 / max_adet * 100).toString() + "%")],
            ['08', Math.round(mutabik8 / max_adet * 100), (Math.round(mutabik8 / max_adet * 100).toString() + "%"), Math.round(mutabik_degil8 / max_adet * 100), (Math.round(mutabik_degil8 / max_adet * 100).toString() + "%"), Math.round(mutabik_bekliyor8 / max_adet * 100), (Math.round(mutabik_bekliyor8 / max_adet * 100).toString() + "%")],
            ['09', Math.round(mutabik9 / max_adet * 100), (Math.round(mutabik9 / max_adet * 100).toString() + "%"), Math.round(mutabik_degil9 / max_adet * 100), (Math.round(mutabik_degil9 / max_adet * 100).toString() + "%"), Math.round(mutabik_bekliyor9 / max_adet * 100), (Math.round(mutabik_bekliyor9 / max_adet * 100).toString() + "%")],
            ['10', Math.round(mutabik10 / max_adet * 100), (Math.round(mutabik10 / max_adet * 100).toString() + "%"), Math.round(mutabik_degil10 / max_adet * 100), (Math.round(mutabik_degil10 / max_adet * 100).toString() + "%"), Math.round(mutabik_bekliyor10 / max_adet * 100), (Math.round(mutabik_bekliyor10 / max_adet * 100).toString() + "%")],
            ['11', Math.round(mutabik11 / max_adet * 100), (Math.round(mutabik11 / max_adet * 100).toString() + "%"), Math.round(mutabik_degil11 / max_adet * 100), (Math.round(mutabik_degil11 / max_adet * 100).toString() + "%"), Math.round(mutabik_bekliyor11 / max_adet * 100), (Math.round(mutabik_bekliyor11 / max_adet * 100).toString() + "%")],
            ['12', Math.round(mutabik12 / max_adet * 100), (Math.round(mutabik12 / max_adet * 100).toString() + "%"), Math.round(mutabik_degil12 / max_adet * 100), (Math.round(mutabik_degil12 / max_adet * 100).toString() + "%"), Math.round(mutabik_bekliyor12 / max_adet * 100), (Math.round(mutabik_bekliyor12 / max_adet * 100).toString() + "%")]
        ]);

        var options2 = {
            colors: [color1, color2, color3],
            title: 'Aylara Göre Tutar Değişimi',
            height: 400,
            width: 800,
            is3D: true,
            annotations: {
                alwaysOutside: true,
                textStyle: {
                    color: 'black',
                    fontSize: 14

                },

            },
            vAxis: {
                title: 'Yüzde%',
                ticks: [0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100]
            },
            curveType: 'none',
            legend: {
                position: 'bottom'
            }
        };

        var chart4 = new google.visualization.LineChart(document.getElementById('curve_chart'));
        chart4.draw(data222, options2);

    }



    function drawVisualizationGrafikOransalDiger() {
        if (cBabschbx == true) {
            dbbabs = getBabsNumber($('#contentbabscode').text());
        } else {
            dbbabs = '';
        }
        if (cYearschbx == true) {
            dbgjahr = $('#contentmaliyil').text();
        } else {
            dbgjahr = '';
        }

        sirkod = $scope.selectedBukrs;
        selectedUser = $scope.selectedUser;

        selectedUser = $scope.selectedUser;
        var objmnth = 0;
        $.ajax({
            url: "a002.htm?request=performancedata",
            type: "post",
            data: {
                maliyil: dbgjahr,
                baorbs: dbbabs,
                sirkod: sirkod,
                suser: selectedUser,
                gtype: '1'
            },
            success: function(response) {
                response = response.replace(/\s/g, '');
                var obj = response.split(',');
                prfd = obj;

                var data2 = google.visualization.arrayToDataTable([
                    ['Month', 'Mutabık', 'Mt. Değil'],
                    ['01', parseInt(prfd[1]), parseInt(prfd[2])],
                    ['02', parseInt(prfd[4]), parseInt(prfd[5])],
                    ['03', parseInt(prfd[7]), parseInt(prfd[8])],
                    ['04', parseInt(prfd[10]), parseInt(prfd[11])],
                    ['05', parseInt(prfd[13]), parseInt(prfd[14])],
                    ['06', parseInt(prfd[16]), parseInt(prfd[17])],
                    ['07', parseInt(prfd[19]), parseInt(prfd[20])],
                    ['08', parseInt(prfd[22]), parseInt(prfd[23])],
                    ['09', parseInt(prfd[25]), parseInt(prfd[26])],
                    ['10', parseInt(prfd[28]), parseInt(prfd[29])],
                    ['11', parseInt(prfd[31]), parseInt(prfd[32])],
                    ['12', parseInt(prfd[34]), parseInt(prfd[35])]
                ]);

                var widthchr = heightchr = 0;
                if ($(window).width() > 1000) {
                    widthchr = $(window).width() / 2 - 100;
                    heightchr = $(window).width() / 2 - 250;
                } else if ($(window).width() <= 1000 && $(window).width() >= 500) {
                    widthchr = 400;
                    heightchr = 300;
                } else {
                    widthchr = 320;
                    heightchr = 220;
                }
                var options2 = {
                    width: widthchr,
                    height: heightchr,
                    colors: ['#84C122', '#E65100']
                }
                var chart5 = new google.visualization.AreaChart(document.getElementById('oransaldiger'));
                chart5.draw(data2, options2);
                var components = [{
                    type: 'csv',
                    datasource: data2
                }, ];
            },
            error: function(jqXHR, textStatus, errorThrown) {

            }
        });
    }

    function drawVisualizationGrafikOransal() {

        if (cBabschbx == true) {
            dbbabs = getBabsNumber($('#contentbabscode').text());
        } else {
            dbbabs = '';
        }
        if (cYearschbx == true) {
            dbgjahr = $('#contentmaliyil').text();
        } else {
            dbgjahr = '';
        }
        if (cMonthschbx == true) {
            dbperio = getMonthNumber($('#contentmaliay').text());
        } else {
            dbperio = '';
        }

        sirkod = $scope.selectedBukrs;
        selectedUser = $scope.selectedUser;
        if (dbperio == undefined) {
            var d = new Date();
            var m = d.getMonth();
            dbperio = m;
            if (dbperio.toString().length == 1) {
                dbperio = "0" + dbperio.toString();
            }
            dbperio = dbperio.toString();
        }

        if (isonfocus) {
            $.ajax({
                url: "a002.htm?request=dashboard",
                type: "post",
                data: {
                    maliyil: dbgjahr,
                    maliay: dbperio,
                    baorbs: dbbabs,
                    sirkod: sirkod,
                    suser: selectedUser,
                    gtype: '1'
                },
                success: function(response) {
                    response = response.replace(/\s/g, '');
                    var obj = jQuery.parseJSON(response);

                    if ($('#ttlrcnt').text() != obj[0].ttlrcnt) {
                        lv_ischanged = true;
                    }
                    $('#ttlrcnt').text(obj[0].ttlrcnt);
                    if ($('#acprcnt').text() != obj[0].acprcnt) {
                        lv_ischanged = true;
                    }
                    $('#acprcnt').text(obj[0].acprcnt);
                    if ($('#refrcnt').text() != obj[0].refrcnt) {
                        lv_ischanged = true;
                    }
                    $('#refrcnt').text(obj[0].refrcnt);
                    if ($('#ansrcnt').text() != obj[0].ansrcnt) {
                        lv_ischanged = true;
                    }
                    $('#ansrcnt').text(obj[0].ansrcnt);
                    if ($('#revrcnt').text() != obj[0].revrcnt) {
                        lv_ischanged = true;
                    }
                    $('#revrcnt').text(obj[0].revrcnt);
                    if ($('#exprcnt').text() != obj[0].exprcnt) {
                        lv_ischanged = true;
                    }
                    $('#exprcnt').text(obj[0].exprcnt);
                    if ($('#unsrcnt').text() != obj[0].unsrcnt) {
                        lv_ischanged = true;
                    }
                    $('#unsrcnt').text(obj[0].unsrcnt);
                    if ($('#senrcnt').text() != obj[0].senrcnt) {
                        lv_ischanged = true;
                    }
                    $('#senrcnt').text(obj[0].senrcnt);

                    acprcnt = parseInt(obj[0].acprcnt);
                    exprcnt = parseInt(obj[0].exprcnt);
                    refrcnt = parseInt(obj[0].refrcnt);
                    unsrcnt = parseInt(obj[0].unsrcnt);

                    data = google.visualization.arrayToDataTable([
                        ['Task', 'Pizza'],
                        ['Onaylanan Mutabakatlar', acprcnt],
                        ['Cevap Beklenen Mutabakatlar', exprcnt],
                        ['Reddedilen Mutabakatlar', refrcnt],
                        ['Gönderilemeyen Mutabakatlar', unsrcnt]
                    ]);
                    var titleCh = "";

                    if (acprcnt == 0 && exprcnt == 0 && refrcnt == 0 && unsrcnt == 0) {
                        titleCh = 'Grafik Oluşturmak İçin Yeterli Veri Bulunamadı';
                    } else {
                        titleCh = 'Mutabakat Durumları';
                    }

                    $('#piechart_3d').slideDown();

                    var widthCh = heightCh = 0;
                    if ($(window).width() > 1000) {
                        widthCh = $(window).width() / 2 - 100;
                        heightCh = $(window).width() / 2 - 250;
                    } else if ($(window).width() <= 1000 && $(window).width() >= 500) {
                        widthCh = 400;
                        heightCh = 300;
                    } else {
                        widthCh = 320;
                        heightCh = 220;

                    }
                    var optionPie = {
                        tooltip: {
                            isHtml: true
                        },
                        title: titleCh,
                        width: widthCh,
                        height: heightCh,
                        is3D: true,

                        colors: ['#7FBF19', '#00B8D4', '#E65100', '#607D8B']
                    }



                    var chart6 = new google.visualization.PieChart(document.getElementById('oransalpasta'));
                    chart6.draw(data, optionPie);

                    google.charts.load("current", {
                        packages: ["corechart"]
                    });
                    google.charts.setOnLoadCallback(drawVisualizationGrafikOransalDiger);

                },
                error: function(jqXHR, textStatus, errorThrown) {}
            });
        }

    }


    function drawVisualizationGrafikRakamsal() {

        if (cBabschbx == true) {
            dbbabs = getBabsNumber($('#contentbabscode').text());
        } else {
            dbbabs = '';
        }
        if (cYearschbx == true) {
            dbgjahr = $('#contentmaliyil').text();
        } else {
            dbgjahr = '';
        }
        if (cMonthschbx == true) {
            dbperio = getMonthNumber($('#contentmaliay').text());
        } else {
            dbperio = '';
        }
        sirkod = $scope.selectedBukrs;
        selectedUser = $scope.selectedNumUser;

        if (dbperio == undefined) {
            var d = new Date();
            var m = d.getMonth();
            dbperio = m;
            if (dbperio.toString().length == 1) {
                dbperio = "0" + dbperio.toString();
            }
            dbperio = dbperio.toString();
        }

        if (isonfocus) {
            $.ajax({
                url: "a002.htm?request=dashboard",
                type: "post",
                data: {
                    maliyil: dbgjahr,
                    maliay: dbperio,
                    baorbs: dbbabs,
                    sirkod: sirkod,
                    suser: selectedUser,
                    gtype: '2',
                    gmtyp: $scope.selectedWears1val
                },
                success: function(response) {
                    response = response.replace(/\s/g, '');
                    var obj = jQuery.parseJSON(response);

                    $("#rakamsalpasta").hide();

                    acprcnt = parseFloat(obj[0].acprcnt);
                    exprcnt = parseFloat(obj[0].exprcnt);
                    refrcnt = parseFloat(obj[0].refrcnt);
                    unsrcnt = parseFloat(obj[0].unsrcnt);

                    var dataa = new google.visualization.DataTable();
                    dataa.addColumn('string', 'Effort');
                    dataa.addColumn('number', 'Amount given');
                    dataa.addColumn({
                        'type': 'string',
                        'role': 'tooltip',
                        'p': {
                            'html': true
                        }
                    });
                    var v1 = v2 = v3 = v4 = "";
                    v1 = paracevirimi(acprcnt, $scope.selectedWears1val);
                    v2 = paracevirimi(exprcnt, $scope.selectedWears1val);
                    v3 = paracevirimi(refrcnt, $scope.selectedWears1val);
                    v4 = paracevirimi(unsrcnt, $scope.selectedWears1val);

                    if (acprcnt > 0) {
                        dataa.addRows([
                            ['Onaylanan Mutabakatlar', acprcnt, v1]
                        ]);
                    }
                    if (exprcnt > 0) {
                        dataa.addRows([
                            ['Cevap Beklenen Mutabakatlar', exprcnt, v2]
                        ]);
                    }
                    if (refrcnt > 0) {
                        dataa.addRows([
                            ['Reddedilen Mutabakatlar', refrcnt, v3]
                        ]);
                    }
                    if (unsrcnt > 0) {
                        dataa.addRows([
                            ['Gönderilemeyen Mutabakatlar', unsrcnt, v4]
                        ]);
                    }

                    var optionTitle = "";
                    //chart = new google.visualization.PieChart(document.getElementById('rakamsalpasta'));
                    if (acprcnt == 0 && exprcnt == 0 && refrcnt == 0 && unsrcnt == 0) {
                        optionTitle = 'Grafik Oluşturmak İçin Yeterli Veri Bulunamadı';
                    } else {
                        optionTitle = 'Mutabakat Durumları';
                    }
                    $('#rakamsalpasta').slideDown();


                    var optionsWidth = "";
                    var optionsHeight = "";
                    if ($(window).width() > 1000) {
                        optionsWidth = $(window).width() / 2 - 100;
                        optionsHeight = $(window).width() / 2 - 250;
                    } else if ($(window).width() <= 1000 && $(window).width() >= 500) {
                        optionsWidth = 400;
                        optionsHeight = 300;
                    } else {
                        optionsWidth = 320;
                        optionsHeight = 220;
                    }
                    var optionPie = {
                        tooltip: {
                            isHtml: true
                        },
                        title: optionTitle,
                        width: optionsWidth,
                        height: optionsHeight,
                        colors: [color1, color2, color3, '#607D8B']
                    }
                    var chart7 = new google.visualization.PieChart(document.getElementById('rakamsalpasta'));
                    chart7.draw(dataa, optionPie);


                    google.charts.load("current", {
                        packages: ["corechart"]
                    });
                    google.charts.setOnLoadCallback(drawVisualizationGrafikRakamsalDiger);
                },
                error: function(jqXHR, textStatus, errorThrown) {

                }
            });
        }


    }


    function drawVisualizationGrafikRakamsalDiger() {

        if (cBabschbx == true) {
            dbbabs = getBabsNumber($('#contentbabscode').text());
        } else {
            dbbabs = '';
        }
        if (cYearschbx == true) {
            dbgjahr = $('#contentmaliyil').text();
        } else {
            dbgjahr = '';
        }
        if (cMonthschbx == true) {
            dbperio = getMonthNumber($('#contentmaliay').text());
        } else {
            dbperio = '';
        }
        sirkod = $scope.selectedBukrs;
        selectedUser = $scope.selectedNumUser;
        wears = angular.element($("#babs")).scope().selectedWears2val;

        if (isonfocus) {

            var objmnth = 0;
            $.ajax({
                url: "a002.htm?request=performancedata",
                type: "post",
                data: {
                    maliyil: dbgjahr,
                    baorbs: dbbabs,
                    sirkod: sirkod,
                    suser: selectedUser,
                    gtype: '2',
                    gmtyp: wears
                },
                success: function(response) {
                    response = response.replace(/\s/g, '');
                    var obj = response.split(',');
                    prfd = obj;

                    data2 = google.visualization.arrayToDataTable([
                        ['Month', 'Mutabık', 'Mt. Değil'],
                        ['01', parseInt(prfd[1]), parseInt(prfd[2])],
                        ['02', parseInt(prfd[4]), parseInt(prfd[5])],
                        ['03', parseInt(prfd[7]), parseInt(prfd[8])],
                        ['04', parseInt(prfd[10]), parseInt(prfd[11])],
                        ['05', parseInt(prfd[13]), parseInt(prfd[14])],
                        ['06', parseInt(prfd[16]), parseInt(prfd[17])],
                        ['07', parseInt(prfd[19]), parseInt(prfd[20])],
                        ['08', parseInt(prfd[22]), parseInt(prfd[23])],
                        ['09', parseInt(prfd[25]), parseInt(prfd[26])],
                        ['10', parseInt(prfd[28]), parseInt(prfd[29])],
                        ['11', parseInt(prfd[31]), parseInt(prfd[32])],
                        ['12', parseInt(prfd[34]), parseInt(prfd[35])]
                    ]);
                    var optionsWidthCh = "";
                    var optionsHeightCh = "";
                    if ($(window).width() > 1000) {
                        optionsWidthCh = $(window).width() / 2 - 100;
                        optionsHeightCh = $(window).width() / 2 - 250;
                    } else if ($(window).width() <= 1000 && $(window).width() >= 500) {
                        optionsWidthCh = 400;
                        optionsHeightCh = 300;
                    } else {
                        optionsWidthCh = 320;
                        optionsHeightCh = 220;
                    }
                    var optionch = {
                        width: optionsWidthCh,
                        height: optionsHeightCh,
                        colors: [color1, color2]
                    }
                    var chart8 = new google.visualization.AreaChart(document.getElementById('rakamsaldiger'));
                    chart8.draw(data2, optionch);
                },
                error: function(jqXHR, textStatus, errorThrown) {}
            });
        }

    }



    function drawVisualizationGrafikDetay() {

        dbgjahr = $('#contentmaliyil').text();
        dbbabs = getBabsNumber($('#contentbabscode').text());
        dbperio = getMonthNumber($('#contentmaliay').text());
        sirkod = $scope.selectedBukrs;
        selectedUser = $scope.selectedUser;
        var objmnth = 0;

        $.ajax({
            url: "a002.htm?request=grafikdetay",
            type: "post",
            data: {
                sirkod: sirkod,
                maliyil: dbgjahr,
                baorbs: dbbabs,
                maliay: dbperio
            },
            success: function(response) {

                responsedata = JSON.parse(response);
                if (responsedata != 1) {
                    var grafik_detay = responsedata.grafik_detay;
                    var grafik = responsedata.grafik;
                    for (var i = 0; grafik_detay.length > i; i++) {
                        grafik_detay[i].nettr = grafik_detay[i].nettr.replace(/\s/g, '');
                        grafik_detay[i].netwr = grafik_detay[i].netwr.replace(/\s/g, '');
                        grafik_detay[i].nettr2 = grafik_detay[i].nettr2.replace(/\s/g, '');
                        grafik_detay[i].netwr2 = grafik_detay[i].netwr2.replace(/\s/g, '');
                        grafik_detay[i].farknettr = grafik_detay[i].farknettr.replace(/\s/g, '');
                        grafik_detay[i].farknetwr = grafik_detay[i].farknetwr.replace(/\s/g, '');
                        if (grafik_detay[i].nettr.indexOf('-') > 0) {
                            grafik_detay[i].nettr = grafik_detay[i].nettr.replace('-', '');
                            grafik_detay[i].nettr = '-' + grafik_detay[i].nettr;
                        }
                        if (grafik_detay[i].netwr.indexOf('-') > 0) {
                            grafik_detay[i].netwr = grafik_detay[i].netwr.replace('-', '');
                            grafik_detay[i].netwr = '-' + grafik_detay[i].netwr;
                        }
                        if (grafik_detay[i].nettr2.indexOf('-') > 0) {
                            grafik_detay[i].nettr2 = grafik_detay[i].nettr2.replace('-', '');
                            grafik_detay[i].nettr2 = '-' + grafik_detay[i].nettr2;
                        }
                        if (grafik_detay[i].netwr2.indexOf('-') > 0) {
                            grafik_detay[i].netwr2 = grafik_detay[i].netwr2.replace('-', '');
                            grafik_detay[i].netwr2 = '-' + grafik_detay[i].netwr2;
                        }
                        if (grafik_detay[i].farknettr.indexOf('-') > 0) {
                            grafik_detay[i].farknettr = grafik_detay[i].netwr.replace('-', '');
                            grafik_detay[i].farknettr = '-' + grafik_detay[i].farknettr;
                        }
                        if (grafik_detay[i].farknetwr.indexOf('-') > 0) {
                            grafik_detay[i].farknetwr = grafik_detay[i].farknetwr.replace('-', '');
                            grafik_detay[i].farknetwr = '-' + grafik_detay[i].farknetwr;
                        }
                        if (dbbabs == '02') {
                            grafik_detay[i].farknetwr = grafik_detay[i].farknetwr * -1;
                            grafik_detay[i].farknettr = grafik_detay[i].farknettr * -1;
                            grafik_detay[i].netwr2 = grafik_detay[i].netwr2 * -1;
                            grafik_detay[i].nettr2 = grafik_detay[i].nettr2 * -1;
                            grafik_detay[i].netwr = grafik_detay[i].netwr * -1;
                            grafik_detay[i].nettr = grafik_detay[i].nettr * -1;
                        }
                    }
                    for (var i = 0; grafik.length > i; i++) {
                        grafik[i].nettr = grafik[i].nettr.replace(/\s/g, '');
                        grafik[i].netwr = grafik[i].netwr.replace(/\s/g, '');
                        grafik[i].nettr2 = grafik[i].nettr2.replace(/\s/g, '');
                        grafik[i].netwr2 = grafik[i].netwr2.replace(/\s/g, '');
                        grafik[i].farknettr = grafik[i].farknettr.replace(/\s/g, '');
                        grafik[i].farknetwr = grafik[i].farknetwr.replace(/\s/g, '');
                        if (grafik[i].nettr.indexOf('-') > 0) {
                            grafik[i].nettr = grafik[i].nettr.replace('-', '');
                            grafik[i].nettr = '-' + grafik[i].nettr;
                        }
                        if (grafik[i].netwr.indexOf('-') > 0) {
                            grafik[i].netwr = grafik[i].netwr.replace('-', '');
                            grafik[i].netwr = '-' + grafik[i].netwr;
                        }
                        if (grafik[i].nettr2.indexOf('-') > 0) {
                            grafik[i].nettr2 = grafik[i].nettr2.replace('-', '');
                            grafik[i].nettr2 = '-' + grafik[i].nettr2;
                        }
                        if (grafik[i].netwr2.indexOf('-') > 0) {
                            grafik[i].netwr2 = grafik[i].netwr2.replace('-', '');
                            grafik[i].netwr2 = '-' + grafik[i].netwr2;
                        }
                        if (grafik[i].farknettr.indexOf('-') > 0) {
                            grafik[i].farknettr = grafik[i].netwr.replace('-', '');
                            grafik[i].farknettr = '-' + grafik[i].farknettr;
                        }
                        if (grafik[i].farknetwr.indexOf('-') > 0) {
                            grafik[i].farknetwr = grafik[i].farknetwr.replace('-', '');
                            grafik[i].farknetwr = '-' + grafik[i].farknetwr;
                        }
                        if (dbbabs == '02') {
                            grafik[i].farknetwr = grafik[i].farknetwr * -1;
                            grafik[i].farknettr = grafik[i].farknettr * -1;
                            grafik[i].netwr2 = grafik[i].netwr2 * -1;
                            grafik[i].nettr2 = grafik[i].nettr2 * -1;
                            grafik[i].netwr = grafik[i].netwr * -1;
                            grafik[i].nettr = grafik[i].nettr * -1;
                        }
                    }
                    var grafik_baslik = [];
                    grafik_baslik.push("Mutabakat Statü");
                    for (var i = 0; i < grafik_detay.length; i++) {
                        var a = grafik_baslik.indexOf(grafik_detay[i].waers);
                        if (a == -1) {
                            grafik_baslik.push(grafik_detay[i].waers);
                        }
                    }

                    var grafik_data = [];
                    var grafik_data_item = [];
                    for (var k = 0; k < grafik.length; k++) {
                        grafik_data_item.push(grafik[k].mtext);

                        for (var l = 1; l < grafik_baslik.length; l++) {
                            var transfer = 0;
                            for (var i = 0; i < grafik_detay.length; i++) {
                                if (grafik_detay[i].waers == grafik_baslik[l] && grafik_detay[i].mtext == grafik[k].mtext) {
                                    grafik_data_item.push(parseFloat(grafik_detay[i].nettr))
                                    transfer = 1;
                                }
                            }
                            if (transfer == 0) {
                                grafik_data_item.push(0)
                            }

                        }
                        grafik_data.push(grafik_data_item);
                        grafik_data_item = []
                    }

                    var fullgrafik = [];
                    fullgrafik.push(grafik_baslik);
                    fullgrafik[0].push("Toplam TL");
                    for (var k = 0; k < grafik_data.length; k++) {
                        var toplam = 0;
                        for (var i = 1; i < grafik_data[k].length; i++) {
                            toplam = toplam + grafik_data[k][i];
                        }
                        grafik_data[k].push(toplam);
                        fullgrafik.push(grafik_data[k]);
                    }

                    var cols = [];
                    var colitems = {
                        "label": "Mutabakat Statü",
                        "type": "string"
                    }
                    cols.push(colitems)

                    for (var k = 1; k < fullgrafik[0].length; k++) {
                        var colitems = {
                            "label": fullgrafik[0][k],
                            "type": "number"
                        }
                        cols.push(colitems)
                        var colitemstooltip = {
                            "role": "tooltip",
                            "type": "string",
                            "p": {
                                'html': true
                            }
                        }
                        cols.push(colitemstooltip)
                    }

                    var itemRowsList = [];
                    for (var k = 1; k < fullgrafik.length; k++) { // grafikte donuyorum mutabık değil diye donuyorum
                        var item = [];
                        var rowsitem = {
                            "v": fullgrafik[k][0]
                        }
                        item.push(rowsitem);
                        var mutabakattipi = fullgrafik[k][0];
                        var mutabakatparabirimi = "";
                        for (var i = 1; i < fullgrafik[k].length; i++) { //grafikte her kısmında donuyorum
                            var rowsitem = {
                                "v": fullgrafik[k][i]
                            }
                            item.push(rowsitem);
                            var tooltip = "";
                            mutabakatparabirimi = fullgrafik[0][i];
                            if (mutabakatparabirimi == "Toplam TL") {
                                for (var l = 0; l < grafik.length; l++) {
                                    if (grafik[l].mtext == mutabakattipi) {
                                        tooltip = createCustomHTMLContentGenel(mutabakatparabirimi, grafik[l].nettr, grafik[l].nettr, grafik[l].adet, mutabakattipi, grafik[l].torana, grafik[l].torant)
                                    }
                                }
                            } else {
                                for (var l = 0; l < grafik_detay.length; l++) {
                                    if (grafik_detay[l].mtext == mutabakattipi && grafik_detay[l].waers == mutabakatparabirimi) {

                                        tooltip = createCustomHTMLContent(mutabakatparabirimi, grafik_detay[l].netwr, grafik_detay[l].nettr, grafik_detay[l].adet, mutabakattipi, grafik_detay[l].korana, grafik_detay[l].korant, grafik_detay[l].torana, grafik_detay[l].torant)
                                    }
                                }
                            }
                            var rowsitem = {
                                "v": tooltip
                            }
                            item.push(rowsitem);
                        }
                        var rowsitem = {
                            "c": item
                        }
                        itemRowsList.push(rowsitem)
                    }
                    var jsonData = {
                        "cols": cols,
                        "rows": itemRowsList
                    }
                    var dt = new google.visualization.DataTable(jsonData);
                    var max = 0;
                    var min = 0;
                    for (var i = 0; i < grafik.length; i++) {
                        if (grafik[i].nettr < min) {
                            min = grafik[i].nettr;
                        }
                        if (grafik[i].nettr > max) {
                            max = grafik[i].nettr;
                        }
                    }
                    max = max * 1.1;
                    if (min > 0) {
                        min = 0;
                    } else {
                        max = max + (-1 * min)
                    }
                    var series = "";
                    if (fullgrafik[0].length == 2) {
                        series = {
                            0: {
                                type: 'line'
                            }
                        };
                    } else if (fullgrafik[0].length == 3) {
                        series = {
                            1: {
                                type: 'line'
                            }
                        };
                    } else if (fullgrafik[0].length == 4) {
                        series = {
                            2: {
                                type: 'line'
                            }
                        };
                    } else if (fullgrafik[0].length == 5) {
                        series = {
                            3: {
                                type: 'line'
                            }
                        };
                    }

                    var options = {
                        tooltip: {
                            isHtml: true
                        },
                        title: 'Mutabakat Detay Raporu',
                        vAxis: {
                            title: 'Tutar TL',
                            ticks: [min, max / 4, max / 2, max * 0.75, max]
                        },
                        hAxis: {
                            title: 'Mutabakat Statü'
                        },
                        seriesType: 'bars',
                        series: series
                    };
                    var chart = new google.visualization.ComboChart(document.getElementById('chartDetayMain'));
                    chart.draw(dt, options);

                    $scope.grafiktabloList = [];

                    $scope.$apply(function() {
                        for (var i = 0; i < grafik.length; i++) {
                            var mtext = grafik[i].mtext;
                            grafik[i].farknettr = $filter('currency')(grafik[i].farknettr).replace('TL', '').replace(/\s/g, '').replace('(', '').replace(')', '');;
                            grafik[i].farknetwr = $filter('currency')(grafik[i].farknetwr).replace('TL', '').replace(/\s/g, '').replace('(', '').replace(')', '');;;

                            grafik[i].nettr = $filter('currency')(grafik[i].nettr).replace('TL', '').replace(/\s/g, '').replace('(', '').replace(')', '');;;
                            grafik[i].nettr2 = $filter('currency')(grafik[i].nettr2).replace('TL', '').replace(/\s/g, '').replace('(', '').replace(')', '');;;

                            grafik[i].netwr = $filter('currency')(grafik[i].netwr).replace('TL', '').replace(/\s/g, '').replace('(', '').replace(')', '');;;
                            grafik[i].netwr2 = $filter('currency')(grafik[i].netwr2).replace('TL', '').replace(/\s/g, '').replace('(', '').replace(')', '');;;

                            grafik[i].korana = "%" + grafik[i].korana;
                            grafik[i].korant = "%" + grafik[i].korant;
                            grafik[i].torana = "%" + grafik[i].torana;
                            grafik[i].torant = "%" + grafik[i].torant;

                            grafik[i].netwr = grafik[i].nettr;
                            var grafiktabloitem = {};
                            grafik[i].waers = "Genel";
                            grafiktabloitem = grafik[i];

                            grafiktabloitem.main = 'X';
                            $scope.grafiktabloList.push(grafiktabloitem);
                            var grafiktabloitem = {};
                            for (var k = 0; k < grafik_detay.length; k++) {

                                if (mtext == grafik_detay[k].mtext) {

                                    grafik_detay[k].korana = "%" + grafik_detay[k].korana;
                                    grafik_detay[k].korant = "%" + grafik_detay[k].korant;
                                    grafik_detay[k].torana = "%" + grafik_detay[k].torana;
                                    grafik_detay[k].torant = "%" + grafik_detay[k].torant;
                                    grafik_detay[k].farknettr = $filter('currency')(grafik_detay[k].farknettr).replace('TL', '').replace(/\s/g, '').replace('(', '').replace(')', '');;;
                                    grafik_detay[k].farknetwr = $filter('currency')(grafik_detay[k].farknetwr).replace('TL', '').replace(/\s/g, '').replace('(', '').replace(')', '');;;
                                    grafik_detay[k].nettr = $filter('currency')(grafik_detay[k].nettr).replace('TL', '').replace(/\s/g, '').replace('(', '').replace(')', '');;;
                                    grafik_detay[k].nettr2 = $filter('currency')(grafik_detay[k].nettr2).replace('TL', '').replace(/\s/g, '').replace('(', '').replace(')', '');;;
                                    grafik_detay[k].netwr = $filter('currency')(grafik_detay[k].netwr).replace('TL', '').replace(/\s/g, '').replace('(', '').replace(')', '');;;
                                    grafik_detay[k].netwr2 = $filter('currency')(grafik_detay[k].netwr2).replace('TL', '').replace(/\s/g, '').replace('(', '').replace(')', '');;;
                                    grafiktabloitem = grafik_detay[k];
                                    $scope.grafiktabloList.push(grafiktabloitem);
                                }

                            }
                        }
                    });
                }
            },
            error: function(jqXHR, textStatus, errorThrown) {}
        });
    }

    function createCustomHTMLContentGenel(pb, bpb, upb, adet, baslik, torana, torant) {
        bpb = parseFloat(bpb);
        upb = parseFloat(upb);
        if (bpb < 0) {
            bpb = bpb * -1;
            bpb = $filter('currency')(bpb).replace('TL', '').replace(/\s/g, '');
            bpb = '-' + bpb.toString();
        } else {
            bpb = $filter('currency')(bpb).replace('TL', '').replace(/\s/g, '');
        }
        if (upb < 0) {
            upb = upb * -1;
            upb = $filter('currency')(upb).replace('TL', '').replace(/\s/g, '');
            upb = '-' + upb.toString();
        } else {
            upb = $filter('currency')(upb).replace('TL', '').replace(/\s/g, '');
        }
        return '<div style="width:400px !important"><br/><table  border="0" style="width:80%;margin-left:10%;border-collapse: collapse;" >' +
            '<tr style="height: 40px;border-bottom: 1px solid gray;"  ><td colspan = "3" style="text-align: center;"><b>' + baslik + '  </b></td></tr>  ' +
            '<tr style="height: 40px;border-bottom: 1px solid gray;"  ><td style="padding:15px;width:50%"><b> PB  </td><td style="width:5%">:</td><td style="text-align: center;width:70%">  ' + pb + '</b></td></tr>  ' +
            '<tr style="height: 40px;border-bottom: 1px solid gray;"  ><td style="padding:15px;width:50%"><b> BP  </td><td style="width:5%">:</td><td style="text-align: center;width:70%">  ' + bpb + ' </b></td></tr> ' +
            '<tr style="height: 40px;border-bottom: 1px solid gray;"  ><td style="padding:15px;width:50%"><b> UPB </td><td style="width:5%">:</td><td style="text-align: center;width:70%">  ' + upb + ' </b></td></tr> ' +
            '<tr style="height: 40px;border-bottom: 1px solid gray;"  ><td style="padding:15px;width:50%"><b> Adet</td><td style="width:5%">:</td><td style="text-align: center;width:70%">  ' + adet + ' </b></td></tr> ' +
            '<tr style="height: 40px;border-bottom: 1px solid gray;"  ><td style="padding:15px;width:50%"><b> Genel Mut. Adet Oranı </td><td style="width:5%">:</td><td style="text-align: center;width:70%">  ' + torana + ' </b></td></tr> ' +
            '<tr style="height: 40px;border-bottom: 1px solid gray;"  ><td style="padding:15px;width:50%"><b> Genel Mut. Tutar Oranı</td><td style="width:5%">:</td><td style="text-align: center;width:70%">  ' + torant + ' </b></td></tr> ' +

            '</table></div>'
    }

    function createCustomHTMLContent(pb, bpb, upb, adet, baslik, korana, korant, torana, torant) {
        bpb = parseFloat(bpb);
        upb = parseFloat(upb);
        if (bpb < 0) {
            bpb = bpb * -1;
            bpb = $filter('currency')(bpb).replace('TL', '').replace(/\s/g, '');
            bpb = '-' + bpb.toString();
        } else {
            bpb = $filter('currency')(bpb).replace('TL', '').replace(/\s/g, '');
        }
        if (upb < 0) {
            upb = upb * -1;
            upb = $filter('currency')(upb).replace('TL', '').replace(/\s/g, '');
            upb = '-' + upb.toString();
        } else {
            upb = $filter('currency')(upb).replace('TL', '').replace(/\s/g, '');
        }
        return '<div style="width:400px !important"><br/><table  border="0" style="width:80%;margin-left:10%;border-collapse: collapse;" >' +
            '<tr style="height: 40px;border-bottom: 1px solid gray;"  ><td colspan = "3" style="text-align: center;"><b>' + baslik + '  </b></td></tr>  ' +
            '<tr style="height: 40px;border-bottom: 1px solid gray;"  ><td style="padding:15px;width:50%"><b> PB  </td><td style="width:5%">:</td><td style="text-align: center;width:70%">  ' + pb + '</b></td></tr>  ' +
            '<tr style="height: 40px;border-bottom: 1px solid gray;"  ><td style="padding:15px;width:50%"><b> BP  </td><td style="width:5%">:</td><td style="text-align: center;width:70%">  ' + bpb + ' </b></td></tr> ' +
            '<tr style="height: 40px;border-bottom: 1px solid gray;"  ><td style="padding:15px;width:50%"><b> UPB </td><td style="width:5%">:</td><td style="text-align: center;width:70%">  ' + upb + ' </b></td></tr> ' +
            '<tr style="height: 40px;border-bottom: 1px solid gray;"  ><td style="padding:15px;width:50%"><b> Adet</td><td style="width:5%">:</td><td style="text-align: center;width:70%">  ' + adet + ' </b></td></tr> ' +
            '<tr style="height: 40px;border-bottom: 1px solid gray;"  ><td style="padding:15px;width:50%"><b>' + baslik + ' Adet Oranı</td><td style="width:5%">:</td><td style="text-align: center;width:70%">   %' + korana + ' </b></td></tr>  ' +
            '<tr style="height: 40px;border-bottom: 1px solid gray;"  ><td style="padding:15px;width:50%"><b>' + baslik + ' Tutar Oranı</td><td style="width:5%">:</td><td style="text-align: center;width:70%">  %' + korant + ' </b></td></tr> ' +
            '<tr style="height: 40px;border-bottom: 1px solid gray;"  ><td style="padding:15px;width:50%"><b>Genel Mut. Adet Oranı</td><td style="width:5%">:</td><td style="text-align: center;width:70%">     %' + torana + ' </b></td></tr> ' +
            '<tr style="height: 40px;border-bottom: 1px solid gray;"  ><td style="padding:15px;width:50%"><b>Genel Mut. Tutar Oranı</td><td style="width:5%">:</td><td style="text-align: center;width:70%">    %' + torant + ' </b></td></tr> ' +
            '</table></div>'
    }

    $scope.getDashboardData = function() {
        if (cBabschbx == true) {
            dbbabs = getBabsNumber($('#contentbabscode').text());
        } else {
            dbbabs = '';
        }
        if (cYearschbx == true) {
            dbgjahr = $('#contentmaliyil').text();
        } else {
            dbgjahr = '';
        }
        if (cMonthschbx == true) {
            dbperio = getMonthNumber($('#contentmaliay').text());
        } else {
            dbperio = '';
        }
        sirkod = $scope.selectedBukrs;
        selectedUser = $scope.selectedUser;

        if (dbperio == undefined) {
            var d = new Date();
            var m = d.getMonth();
            dbperio = m;
            if (dbperio.toString().length == 1) {
                dbperio = "0" + dbperio.toString();
            }
            dbperio = dbperio.toString();
        }

        if (isonfocus) {
            $.ajax({
                url: "a002.htm?request=dashboard",
                type: "post",
                data: {
                    maliyil: dbgjahr,
                    maliay: dbperio,
                    baorbs: dbbabs,
                    sirkod: sirkod,
                    suser: selectedUser,
                    gtype: '1'
                },
                success: function(response) {
                    response = response.replace(/\s/g, '');
                    var obj = jQuery.parseJSON(response);

                    if ($('#ttlrcnt').text() != obj[0].ttlrcnt) {
                        lv_ischanged = true;
                    }
                    $('#ttlrcnt').text(obj[0].ttlrcnt);
                    if ($('#acprcnt').text() != obj[0].acprcnt) {
                        lv_ischanged = true;
                    }
                    $('#acprcnt').text(obj[0].acprcnt);
                    if ($('#refrcnt').text() != obj[0].refrcnt) {
                        lv_ischanged = true;
                    }
                    $('#refrcnt').text(obj[0].refrcnt);
                    if ($('#ansrcnt').text() != obj[0].ansrcnt) {
                        lv_ischanged = true;
                    }
                    $('#ansrcnt').text(obj[0].ansrcnt);
                    if ($('#revrcnt').text() != obj[0].revrcnt) {
                        lv_ischanged = true;
                    }
                    $('#revrcnt').text(obj[0].revrcnt);
                    if ($('#exprcnt').text() != obj[0].exprcnt) {
                        lv_ischanged = true;
                    }
                    $('#exprcnt').text(obj[0].exprcnt);
                    if ($('#unsrcnt').text() != obj[0].unsrcnt) {
                        lv_ischanged = true;
                    }
                    $('#unsrcnt').text(obj[0].unsrcnt);
                    if ($('#senrcnt').text() != obj[0].senrcnt) {
                        lv_ischanged = true;
                    }
                    $('#senrcnt').text(obj[0].senrcnt);
                    if ($('#concerned').text() != obj[0].concerned) {
                        lv_ischanged = true;
                    }
                    $('#concerned').text(obj[0].concerned);
                    if ($('#cancel').text() != obj[0].cancel) {
                        lv_ischanged = true;
                    }
                    $('#cancel').text(obj[0].cancel);

                },
                error: function(jqXHR, textStatus, errorThrown) {}
            });
        }

    }

    $scope.formnCancelType = "";

    $scope.formnCancel = function(formn, accno, seqno, type) {
        $('#formcancelModal').modal('show');
        $scope.formn_num = $scope.accno_num = $scope.seqno_num = $scope.formnCancelType;
        $scope.formn_num = formn;
        $scope.accno_num = accno;
        $scope.seqno_num = seqno;
        $scope.formnCancelType = type;
    }

    $scope.sendCancel = function() {

        if ($("#cvan").val().length > 0) {
            $('#transparantloadinggifdiv').show();
            $('#transparantloadinggif').show();
            $.ajax({
                url: "a002.htm?request=formCancel",
                type: "post",
                data: {
                    'formn': $scope.formn_num,
                    'accno': $scope.accno_num,
                    'creasn': $scope.cancelText,
                    'seqno': $scope.seqno_num,
                    'statu': '6',
                    type: $scope.formnCancelType
                },
                success: function(response) {
                    response = response.replace(/\s/g, '');
                    $('#formcancelModal').modal('hide');
                    $scope.cancelText = "";
                    if (response == 0) {
                        if ($scope.formnCancelType == 'cari') {
                            for (x in $scope.carireport) {
                                if ($scope.carireport[x].formn == $scope.formn_num) {
                                    for (k in $scope.carireport[x].ndkunnr) {
                                        if (k == '0') {
                                            $scope.carireport[x].ndkunnr[k].statu = "6";
                                            $scope.carireport[x].ndkunnr[k].stext = "remove";
                                            // $scope.$apply();
                                            break;
                                        }
                                    }
                                    break;
                                }
                            }
                        } else {
                            for (x in $scope.babsreport) {
                                if ($scope.babsreport[x].formn == $scope.formn_num) {
                                    $scope.babsreport[x].mstat = "6";
                                    $scope.babsreport[x].statuicon = "remove";
                                    // $scope.$apply();
                                    break;
                                }
                            }
                        }
                    }
                    $('#babsloadtransparantloadinggifinggif').hide();
                    $('#transparantloadinggifdiv').hide();
                    $('#transparantloadinggif').css("display", "none");
                    $('#cancelHata').hide();
                },
                error: function(jqXHR, textStatus, errorThrown) {

                }
            });
        } else {
            $('#cancelHata').show();
        }
    }

    $scope.getEmail = function(accno, vkn, num) {

        $('#transparantloadinggif').show();
        $('#transparantloadinggifdiv').show();
        $("#emailListModal").modal('hide');
        $scope.emailList.list = [];
        var collectiveVkn = "";
        if ($('#collectiveVkn').is(":checked")) {
            collectiveVkn = "X";
        }
        var orgdork = "";
        orgdork = dork;

        dork = 'D';
        if (baorbs == 'ba') {
            dork = 'K';
        } else if (baorbs == 'BPID') {
            dork = 'B';
        } else if (baorbs == 'cari') {
            dork = orgdork
        }
        if ($('#lifitems').is(":checked")) {
            satitems = 'X';
        } else {
            satitems = '';
        }
        if ($('#kunitems').is(":checked")) {
            musitems = 'X';
        } else {
            musitems = '';
        }

        sirkod = angular.element($("#babs")).scope().GetSelectedBukrs();
        $.ajax({
            url: "a002.htm?request=getEmail&dork=" + dork,
            type: "post",
            data: {
                'accno': accno,
                'type': num,
                'maliay': maliay,
                'maliyil': maliyil,
                'vkn': vkn,
                'satitems': satitems,
                'musitems': musitems,
                'ortvkn': collectiveVkn,
                'sirkod': sirkod
            },
            success: function(response) {
                response = response.replace(/\s/g, '');
                var obj = jQuery.parseJSON(response);
                for (index in obj) {
                    if (obj[index].email != "") {
                        var item = {
                            'ddtext': obj[index].email
                        }
                        $scope.$apply(function() {
                            $scope.emailList.list.push(item);
                        });
                    }
                }
                $("#emailListModal").modal('show');
                $('#transparantloadinggifdiv').hide();
                $('#transparantloadinggif').hide();
                dork = orgdork;

            },
            error: function(jqXHR, textStatus, errorThrown) {}
        });
    }
    $scope.changeListClose = function() {
        $("#changeListModal").modal('hide');
    }
    $scope.openChangeDocument = function(accno, formn) {
        $.ajax({
            url: "a002.htm?request=changeList",
            type: "post",
            data: {
                formn: formn
            },
            success: function(response) {
                $scope.selectedChangeList = [];
                $("#changeListModal").modal('show');
                // response = response.replace(/\s/g, '');
                var obj = jQuery.parseJSON(response);
                if (obj.subrc == '0') {
                    for (x in obj.T003) {
                        var sender = obj.T003[x].sender;
                        if (sender == "") {
                            sender = obj.T003[x].email;
                        }
                        var item = {
                            'seqno': obj.T003[x].seqno,
                            'desc': obj.T003[x].desc,
                            'tarih': obj.T003[x].tarih,
                            'saat': obj.T003[x].saat,
                            'sender': sender,
                            'ip': obj.T003[x].ipadr,
                            'reasn': obj.T003[x].reasn,
                            'uresn': obj.T003[x].uresn
                        }
                        $scope.selectedChangeList.push(item);
                    }
                }

            },
            error: function(jqXHR, textStatus, errorThrown) {

            }
        });
    }
    var base64count = 0;
    $scope.deleteItem = function(index) {
        $scope.file_list.splice(index, 1);
    }

    function getBase64(file) {
        var reader = new FileReader();
        reader.onload = function(e) {
            var base64 = e.target.result.split("base64,");
            base64addlist(base64[1])
        };
        reader.readAsDataURL(file);
    }

    function base64addlist(base64) {
        $scope.$apply($scope.file_list.push({
            "name": $("#file_list")[0].files[base64count].name,
            "boyut": $("#file_list")[0].files[base64count].size,
            "type": $("#file_list")[0].files[base64count].type,
            "base64": base64
        }));

        var ii = base64count + 1;
        base64yap(ii);
    };

    function base64yap(i) {
        if (i < $("#file_list")[0].files.length) {
            base64count = i;
            getBase64($("#file_list")[0].files[i]);
        } else {
            $("#file_list").val('');
        }
    }

    $('#file_list').change(function(e) {
        base64yap(0);
        base64count = 0;
    });
    $scope.durumRaporuSize = function(durum, uzunluk) {}

    $scope.sort = function(type) {
        switch (type) {
            case 'cariresponse':
                $scope.cariresponse = $filter('orderBy')($scope.cariresponse, $scope.carisortType, $scope.carisortReverse);
            case 'babsreport':
                $scope.babsreport = $filter('orderBy')($scope.babsreport, $scope.rpsortType, $scope.rpsortReverse);
                break;
            case 'babswrongresponse':
                $scope.babswrongresponse = $filter('orderBy')($scope.babswrongresponse, $scope.sortType, $scope.sortReverse);
                $scope.babsresponse = $filter('orderBy')($scope.babsresponse, $scope.sortType, $scope.sortReverse);

                break;
            case 'babsresponsedetail':
                $scope.babsresponsedetail = $filter('orderBy')($scope.babsresponsedetail, $scope.crdtsortType, $scope.crdtsortReverse);
                break;
            case 'cariresponsedetail':
                $scope.cariresponsedetail = $filter('orderBy')($scope.cariresponsedetail, $scope.crdtsortType, $scope.crdtsortReverse);
                break;
            case 'babsdecreport':
                $scope.babsdecreport = $filter('orderBy')($scope.babsdecreport, $scope.decrpsortType, $scope.decrpsortReverse);
                break;
            case 'carireport':
                $scope.carireport = $filter('orderBy')($scope.carireport, $scope.carirpsortType, $scope.carirpsortReverse);
                break;
        }
    }

    $scope.caripdfprint = function(formn) {
        $scope.newprint = true;
        $scope.datacaripdf = "";
        $.ajax({
            url: "a002.htm?request=caripdfprint",
            type: "post",
            data: {
                formn: formn
            },
            success: function(response) {
                response = jQuery.parseJSON(response)

                $scope.$apply(function() {
                    $scope.datacaripdf = response;
                });
                setTimeout(function() {
                    $scope.newprint = true;
                    window.print("#yazdir1");
                }, 500);
            },
            error: function(jqXHR, textStatus, errorThrown) {}
        });
    }


}]).directive('onFinishRender', ['$timeout', '$parse', function($timeout, $parse) {
    return {
        restrict: 'A',
        link: function(scope, element, attr) {
            if (scope.$last === true) {
                scope.paintWrongRecords();
                $timeout(function() {
                    scope.$emit('ngRepeatFinished');
                    scope.paintWrongRecords();
                    wrongRecords = scope.checkWrongRecords();
                    if (!!attr.onFinishRender) {
                        $parse(attr.onFinishRender)(scope);
                    }
                });
            }
        }
    }
}]).directive('format', ['$filter', function($filter) {
    return {
        require: '?ngModel',
        link: function(scope, elem, attrs, ctrl) {
            if (!ctrl) return;
            ctrl.$formatters.unshift(function(a) {
                return $filter(attrs.format)(ctrl.$modelValue)
            });
            ctrl.$parsers.unshift(function(viewValue) {
                elem.priceFormat({
                    prefix: '',
                    centsSeparator: ',',
                    thousandsSeparator: '.',
                    suffix: ' TRY'
                });

                return elem[0].value;
            });
        }
    };
}]);

function durumRaporuSize() {
    var durumrapaoruheadw = $("#durumrapaoruhead").width();

}

$(window).resize(function() { //boyut değişirse
    durumRaporuSize();
})

$(document).ready(function() {

    var tr = $(".content-body-icon").first()[0];
    var css = window.getComputedStyle(tr);
    color1 = css.getPropertyValue("color");

    var tr = $(".modal-header").first()[0];
    var css = window.getComputedStyle(tr);
    color2 = css.getPropertyValue("background-color");

    var tr = $(".content-body").first()[0];
    var css = window.getComputedStyle(tr);
    color3 = css.getPropertyValue("color");


    var config = {
        '.chosen-select': {},
        '.chosen-select-deselect': {
            allow_single_deselect: true
        },
        '.chosen-select-no-single': {
            disable_search_threshold: 10
        },
        '.chosen-select-no-results': {
            no_results_text: 'Oops, nothing found!'
        },
        '.chosen-select-width': {
            width: "95%"
        }
    }

    for (var selector in config) {
        $(selector).chosen(config[selector]);
    }

    extrePaylasimIzni = document.getElementById("extrePaylasimIzni").value;
    angular.element($('body')).scope().extrePaylasimIzni = extrePaylasimIzni;
    $('#changeNetwr').priceFormat({
        prefix: ' ',
        centsSeparator: ',',
        thousandsSeparator: '.',
        suffix: ' TRY'
    });

    $('#CMclose, #thmsttngs, #changemailsettrings').click(function() {
        $('#mailcolors').css('display', 'none');
        $('#MSSaveSuccess').hide();
        $('#MSSaveWarning').hide();
    });

    $('#closeMSE').click(function() {
        $('#mseditModal').modal('hide');
    });

    $('#mailsttngs').click(function() {
        $('#CMSaveSuccess').hide();
        $('#CMSaveWarning').hide();
    });

    $('#cm-back-btn ,#contentManagement').click(function() {
        $('#mailcontentform').hide();
        $('#mstabs').show();
        $('#mailthemeform').show();
        $('#cm-back-btn').hide();
        $('#MCSaveSuccess').hide();
        $('#MCSaveWarning').hide();
        modalanimate('#mailthemeform');
        modalanimate('#mstabs');
    });

    $('.mailtheme, .maillogo, .mailsocial , .mailsmedia, .mailcontent, .mailctext, .mailtheader, .mailt2header, .mailanswer').click(function(e) {
        if ($(this).hasClass('maillogo') || $(this).hasClass('mailsmedia') || $(this).hasClass('mailsocial') || $(this).parent().hasClass('mailsocial') || $(this).hasClass('mailctext')) {
            mailscs = true;
            $('#mailcolors').hide();
            $('#mailthemeform').hide();
            $('#mstabs').hide();
            $('#cm-back-btn').show();
            modalanimate('#mailcontentform');
        } else if ($(this).hasClass('mailtheme') && mailscs) {
            mailscs = false;
        } else if ($(this).hasClass('mailcontent') && mailscs) {
            mailscs = false;
        } else {
            $('#mailcolors').css({
                display: "block",
                left: e.pageX,
                top: e.pageY
            });
            $('#changemailsettrings').show('fast');
        }
        $('#MSSaveSuccess').hide();
        $('#MSSaveWarning').hide();
    });

    $('#addnewAIBtnBack').click(function() {
        $('#newaccaddAI').hide();
        $('#accgrpAI').slideDown();
        $('#AISaveWarningNew').hide();
        $('#AISaveSuccessNew').hide();
    });
    $('#mailcolors').change(function() {
        if (clrstat == "hbgclr") {
            var lv_color = '#' + $(this).val();
            brdrclr = ColorLuminance(lv_color, -0.2);
            $('.mailtheme').css('background-color', '#' + $(this).val());
            $('.mailanswer').css('background-color', '#' + $(this).val());
            $('.mailanswer').css('border-color', brdrclr);
            $('.mailtheader').css('background-color', '#' + $(this).val());
            hbgclr = $('#mailcolors').val();
        } else if (clrstat == "cbgclr") {
            $('.mailcontent').css('background-color', '#' + $(this).val());
            $('.mailt2header').css('background-color', '#' + $(this).val());
            cbgclr = $('#mailcolors').val();
        }
    });

    $('.mailtheme, .mailtheader, .mailanswer').click(function() {
        clrstat = "hbgclr";
    });

    $('.mailcontent, .mailt2header').click(function() {
        clrstat = "cbgclr";
    });

    $('#xlf').click(function() {
        $(this).val('');
        $('#updatemultirec').hide();
        $('#out').html('');
        $('#RISaveSuccessMulti').hide();
        $('#RISaveWarningMulti').hide();
    });

    $('#xlfMAI').click(function() {
        $(this).val('');
        $('#updatemultiacc').hide();
        $('#out').html('');
        $('#AISaveSuccessMulti').hide();
        $('#AISaveWarningMulti').hide();
    });
    $("#accgrpRI").hide();
    $("#vknsubRI").hide();
    $("#accgrpAI").hide();
    $("#vknsubAI").hide();
    $("#usersettings").click(function() {
        $('#userSettingsModal').modal({
            show: true,
            keyboard: false,
            backdrop: 'static'
        });
    });
    $("#userdefinition").click(function() {
        $('#userDefinitionModal').modal({
            show: true,
            keyboard: false,
            backdrop: 'static'
        });
    });
    $("#recIntModalBtn").click(function() {
        $('#recIntModal').modal({
            show: true,
            keyboard: false,
            backdrop: 'static'
        });
        $('#recIntSearch').hide();
        $('#recIntDiv').show();
        $('#RIBack').hide();
    });
    $("#recIntModalBtn2").click(function() {
        $('#recIntModal').modal({
            show: true,
            keyboard: false,
            backdrop: 'static'
        });
    });
    $("#grafikModal1Btn2").click(function() {
        $('#detayGrafik').modal({
            show: true,
            keyboard: false,
            backdrop: 'static'
        });
    });
    $("#grafikModal2Btn2").click(function() {
        $('#graphicalReportingNumeric').modal({
            show: true,
            keyboard: false,
            backdrop: 'static'
        });
    });
    $("#accIntModalBtn").click(function() {
        $('#accIntModal').modal({
            show: true,
            keyboard: false,
            backdrop: 'static'
        });
        $('#accIntSearch').hide();
        $('#accIntDiv').show();
        $('#AIBack').hide();

    });
    $("#AIBack, #RIBack").click(function() {
        $('#AIBack').hide('fast');
        $('#RIBack').hide('fast');
        $('#accIntDiv').show('fast');
        $('#recIntDiv').show('fast');
        $('#accIntSearch').hide('fast');
        $('#recIntSearch').hide('fast');
        angular.element($('body')).scope().refreshSParam();
    });
    $("#accIntModalBtn2").click(function() {
        $('#accIntModal').modal({
            show: true,
            keyboard: false,
            backdrop: 'static'
        });
    });
    $(".babsclose, #RIclose, #AIclose, #CMclose").click(function() {
        angular.element($('body')).scope().refreshSParam();
    });

    $("#addnewAIBtn").click(function() {
        $("#accgrpAI").hide();
        $("#addnewAIBtnSave").show();
        $("#addnewAIBtnUpdate").hide();
        $("#addnewAIBtnDelete").hide();
        $("#newaccaddAI").slideDown();
    });
    $('.areYouSure').click(function() {
        $('.areYouSure').hide();
        $('#areYouSureModal').modal('hide');
        $('.areYouSure').show();
    });

    $('.areYouSure2').click(function() {
        $('.areYouSure2').hide();
        $('#areYouSureModal2').modal('hide');
        $('.areYouSure2').show();
    });

    $('.closeStatuChangeModal').click(function() {
        $('#statuChangeModal').modal('hide');
    });

    $('#USclose').click(function() {
        $('#USSaveSuccess').hide();
        $('#USSaveWarning').hide();
    });

    $('#UDclose').click(function() {
        $('#UDSaveSuccess').hide();
        $('#UDSaveWarning').hide();
    });

    $('#closeBeyanSuccessModal').click(function() {
        $('#beyanSuccessModal').modal('hide');
    });

    $('.content-body').click(function() {
        if ($(this).hasClass('ttlrcnt')) {
            contentclass = 'ttlrcnt'
        } else if ($(this).hasClass('acprcnt')) {
            contentclass = 'acprcnt'
        } else if ($(this).hasClass('refrcnt')) {
            contentclass = 'refrcnt'
        } else if ($(this).hasClass('revrcnt')) {
            contentclass = 'revrcnt'
        } else if ($(this).hasClass('exprcnt')) {
            contentclass = 'exprcnt'
        } else if ($(this).hasClass('unsrcnt')) {
            contentclass = 'unsrcnt'
        } else if ($(this).hasClass('senrcnt')) {
            contentclass = 'senrcnt'
        } else if ($(this).hasClass('ansrcnt')) {
            contentclass = 'ansrcnt'
        } else if ($(this).hasClass('concerned')) {
            contentclass = 'concerned'
        } else if ($(this).hasClass('cancel')) {
            contentclass = 'cancel'
        }
        refreshallisCases();
        $('#babsAcc').show();
        $('#AUFORM').hide();
        $('#BABSSTATU').show();
        $('#babs').modal('show');
        $('#babs .modal-body').css('overflow', 'hidden');
        $('#gjahrtext').text("");
        angular.element($("#babs")).scope().SetMaliAyYil($('#contentmaliay').text(), $('#contentmaliyil').text());
        if (getBabsNumber($('#contentbabscode').text()) == '01') {
            dork = 'd';
            iscaristatureport = true;
            $('#babstext').text(angular.element($("#babs")).scope().sdil[0]);
            angular.element($("#babs")).scope().statuSearchReportRequest();
            angular.element($("#babs")).scope().setFirstLastDayOfMonth();
        } else if (getBabsNumber($('#contentbabscode').text()) == '02') {
            dork = 'k';
            iscaristatureport = true;
            $('#babstext').text(angular.element($("#babs")).scope().sdil[1]);

            angular.element($("#babs")).scope().statuSearchReportRequest();
            angular.element($("#babs")).scope().setFirstLastDayOfMonth();
        } else if (getBabsNumber($('#contentbabscode').text()) == '03') {
            baorbs = 'ba';
            isbabsreport = true;
            $('#babstext').text(angular.element($("#babs")).scope().sdil[2]);

            angular.element($("#babs")).scope().statuSearchReportRequest();
        } else if (getBabsNumber($('#contentbabscode').text()) == '04') {
            baorbs = 'bs';
            isbabsreport = true;
            $('#babstext').text(angular.element($("#babs")).scope().sdil[3]);

            angular.element($("#babs")).scope().statuSearchReportRequest();
        } else if (getBabsNumber($('#contentbabscode').text()) == '06') {

            baorbs = 'cari';
            isdenetimrapor = true;	
	    $('#babstext').text('0 Bakiye Müşteri Durum Raporu');


            angular.element($("#babs")).scope().statuSearchReportRequest();
        } else if (getBabsNumber($('#contentbabscode').text()) == '07') {
            baorbs = 'cari';
            isdenetimrapor = true;
            $('#babstext').text('0 Bakiye Satıcı Durum Raporu');

            angular.element($("#babs")).scope().statuSearchReportRequest();
        } else if (getBabsNumber($('#contentbabscode').text()) == '08') {
            baorbs = 'cari';
            isbpidcarireport = true;
            $('#babstext').text(angular.element($("#babs")).scope().sdil[4]);

            angular.element($("#babs")).scope().statuSearchReportRequest();
        }
        openBabsModal();
    });

    dbgjahr = $('#contentmaliyil').text();
    dbperio = getMonthNumber($('#contentmaliay').text());
    dbbabs = getBabsNumber($('#contentbabscode').text());
    lv_ischanged = false;

    getDboardData();

    var grafikmodal = "";

    function grafikTetikle() {
        switch (grafik_turu) {
            case "detay":
                grafikmodal = $('#detayGrafik');
                if (grafikmodal[0].style.display != "none") {
                    angular.element($("#babs")).scope().grafikRaporlamaDetay();
                }
                break;
            case "coklu":
                grafikmodal = $('#cokluGrafikFull');
                if (grafikmodal[0].style.display != "none") {
                    angular.element($("#babs")).scope().grafikRaporlamaCoklu();
                }
                break;
            case "rakam":
                grafikmodal = $('#graphicalReportingNumeric');
                if (grafikmodal[0].style.display != "none") {
                    angular.element($("#babs")).scope().grafikRaporlamaRakamsal();
                }
                break;
            case "oran":
                grafikmodal = $('#graphicalReporting');
                if (grafikmodal[0].style.display != "none") {
                    angular.element($("#babs")).scope().grafikRaporlamaOransal();
                }
                break;
            default:
        }
    }
    setInterval(function() {
        getDboardData('time');
    }, 60000);
	

	$('.dropdown-csdrpdwnWears li').click(function() {
        if (cWearschbx)
            getDboardData();
        $('.cWearschbx').hide('fast');
        grafikTetikle();
    });
	
    $('.dropdown-forCScreenMonth li').click(function() {
        if (cMonthschbx)
            getDboardData();
        $('.cMonthschbx').hide('fast');
        grafikTetikle();
    });
    $('.dropdown-forCScreenMonthNum li').click(function() {
        if (cMonthschbx)
            $('.cMonthschbx').hide('fast');
        grafikTetikle();
    });
    $('.dropdown-forCScreenYears li').click(function() {
        if (cYearschbx)
            getDboardData();
        grafikTetikle();
    });
    $('.dropdown-forCScreenBabs li').click(function() {
        if (cBabschbx)
            getDboardData();
        $('.cBabschbx').hide('fast');
        grafikTetikle();
    });
    $('.dropdown-forCScreenBabsnNum li').click(function() {
        $('.cMonthschbx').hide('fast');
    });
    $('.dropdown-forCScreenMonthNum li').click(function() {
        grafikTetikle();
        $('.cMonthschbx').hide('fast');
    });
    $('.dropdown-forCScreenBabsnNum2 li').click(function() {
        if (cMonthschbx)
            grafikTetikle();
        $('.cMonthschbx').hide('fast');
    });
    $('body').click(function(event) {
        var target = $(event.target);
        if (target.is(".cntntdrpdwnBabs")) {
            $('.cMonthschbx').hide('fast');
        } else if (target.parent().is(".cntntdrpdwnBabs")) {
            $('.cMonthschbx').hide('fast');
        } else if (target.is(".cntntdrpdwnMonths")) {
            $('.cBabschbx').hide('fast');
        } else if (target.parent().is(".cntntdrpdwnMonths")) {
            $('.cBabschbx').hide('fast');
        } else {
            $('.cBabschbx').hide('fast');
            $('.cMonthschbx').hide('fast');
        }
    })
    $('.cBabschbx').click(function() {
        cBabschbx = $(this).prop('checked');
        $('.cBabschbx').prop('checked', cBabschbx);
        $('.cBabschbx').hide('fast');
        if (cBabschbx == false) {
            $('.cntntdrpdwnBabs').css('opacity', '0.3');
        } else {
            $('.cntntdrpdwnBabs').css('opacity', '1');
        }
        getDboardData();
        grafikTetikle();
    });
    $('.cMonthschbx').click(function() {
        cMonthschbx = $(this).prop('checked');
        $('.cMonthschbx').prop('checked', cMonthschbx);
        $('.cMonthschbx').hide('fast');
        if (cMonthschbx == false) {
            $('.cntntdrpdwnMonths').css('opacity', '0.3');
        } else {
            $('.cntntdrpdwnMonths').css('opacity', '1');
        }
        getDboardData();
        grafikTetikle();
    });
	
	$('.cWearschbx').click(function() {
        cWearschbx = $(this).prop('checked');
        $('.cMonthschbx').prop('checked', cWearschbx);
        $('.cWearschbx').hide('fast');
        getDboardData();
        grafikTetikle();
    });
	
	
    function getDboardData(loc) {
        // nerden geliyor istek loc
        if (cBabschbx == true) {
            dbbabs = getBabsNumber($('#contentbabscode').text());
        } else {
            dbbabs = '';
        }
        if (cYearschbx == true) {
            dbgjahr = $('#contentmaliyil').text();
        } else {
            dbgjahr = '';
        }
        if (cMonthschbx == true) {
            dbperio = getMonthNumber($('#contentmaliay').text());
        } else {
            dbperio = '';
        }
        sirkod = angular.element($("#babs")).scope().GetSelectedBukrs();
        selectedUser = angular.element($("#babs")).scope().GetSelectedUser();
        if (!isNotEmpty(sirkod)) {
            sirkod = '0000';
        }
        if (dbperio == undefined) {
            var d = new Date();
            var m = d.getMonth();
            dbperio = m;
            if (dbperio.toString().length == 1) {
                dbperio = "0" + dbperio.toString();
            }
            dbperio = dbperio.toString();
        }
        if (isonfocus) {
            $.ajax({
                url: "a002.htm?request=dashboard",
                type: "post",
                data: {
                    maliyil: dbgjahr,
                    maliay: dbperio,
                    baorbs: dbbabs,
                    sirkod: sirkod,
                    suser: selectedUser,
                    gtype: '1'
                },success: function(response) {
                    response = response.replace(/\s/g, '');
                    var obj = jQuery.parseJSON(response);
                    var grafik = angular.element($("#babs")).scope().grafik;
                    if ($('#ttlrcnt').text() != obj[0].ttlrcnt) {
                        lv_ischanged = true;
                    }
                    $('#ttlrcnt').text(obj[0].ttlrcnt);

                    if ($('#acprcnt').text() != obj[0].acprcnt) {
                        lv_ischanged = true;
                    }
                    $('#acprcnt').text(obj[0].acprcnt);

                    if ($('#refrcnt').text() != obj[0].refrcnt) {
                        lv_ischanged = true;
                    }
                    $('#refrcnt').text(obj[0].refrcnt);

                    if ($('#ansrcnt').text() != obj[0].ansrcnt) {
                        lv_ischanged = true;
                    }
                    $('#ansrcnt').text(obj[0].ansrcnt);

                    if ($('#revrcnt').text() != obj[0].revrcnt) {
                        lv_ischanged = true;
                    }
                    $('#revrcnt').text(obj[0].revrcnt);

                    if ($('#exprcnt').text() != obj[0].exprcnt) {
                        lv_ischanged = true;
                    }
                    $('#exprcnt').text(obj[0].exprcnt);

                    if ($('#unsrcnt').text() != obj[0].unsrcnt) {
                        lv_ischanged = true;
                    }
                    $('#unsrcnt').text(obj[0].unsrcnt);

                    if ($('#senrcnt').text() != obj[0].senrcnt) {
                        lv_ischanged = true;
                    }
                    $('#senrcnt').text(obj[0].senrcnt);

                    if ($('#concerned').text() != obj[0].concerned) {
                        lv_ischanged = true;
                    }
                    $('#concerned').text(obj[0].concerned);

                    if ($('#cancel').text() != obj[0].cancel) {
                        lv_ischanged = true;
                    }
                    $('#cancel').text(obj[0].cancel);
                    lv_ischanged = false;
                },
                error: function(jqXHR, textStatus, errorThrown) {}
            });
        }
    }
    $('#AUFORM').hide();
    $.ajax({
        url: "a002.htm?request=getautotype",
        type: "post",
        data: {},
        success: function(response) {
            response = response.replace(/\s/g, '');
            if (response == '2') {
                $('#AUFORM').show();
                $('#mailsttngs').show();
                $("#autype").attr('checked', true);
                auformStatu = true;
            } else {
                auformStatu = false;
                $('#AUFORM').hide();
                $('#mailsttngs').hide();
            }
        },error: function(jqXHR, textStatus, errorThrown) {}
    });

    $('#loadinggif').hide();
    $('.wrapper').show();
    $('.footer').show();

    $(document).on("mousemove", function(event) {
        mouseXVAL = event.pageX + 15;
        mouseYVAL = event.pageY - 55;
        $('[data-toggle="reconciliationpopover"]').css("left", mouseXVAL);
        $('[data-toggle="reconciliationpopover"]').css("top", mouseYVAL);
    });
    $('[data-toggle="popover"]').popover({
        html: true
    });
    $('[data-toggle="babsmailwarning"]').popover({
        html: true
    });
    $('[data-toggle="babsmailwarning2"]').popover({
        html: true
    });
    $('[data-toggle="babsmailwarning3"]').popover({
        html: true
    });
    $('[data-toggle="babsmailwarning4"]').popover({
        html: true
    });
    $('[data-toggle="babsmailsuccess"]').popover({
        html: true
    });
    function setNewSize(element1, size1, element2, size2, size3) {
        $(element1).css('max-height', $(window).height() - size1 + "px");
        $(element1).css('height', $(window).height() - size2 + "px");
        $(element2).css('height', $(element1).height() - size3 + "px");
    }
    if ($(window).height() > 550) {
        setNewSize('.big-table-container', 300, '.babs-response-table tbody', 300, 65);
        setNewSize('.big-table-container', 300, '.cari-response-table tbody', 300, 65);
        setNewSize('.full-table-container', 350, '.babs-response-detail-table tbody', 350, 65);
        setNewSize('.big-cari-detail-table-container', 350, '.cari-response-detail-table tbody', 350, 65);
        setNewSize('.big-cari-extre-table-container', 400, '.cari-response-extre-table tbody', 400, 65);
        setNewSize('.full-report-table-container', 350, '.babs-report-table tbody', 350, 65);
        setNewSize('.full-cari-report-table-container', 320, '.cari-report-table tbody', 320, 80);
        setNewSize('.full-decreport-table-container', 350, '.babs-decreport-table tbody', 350, 65);
        setNewSize('.muskod-response-table-container', 410, '.muskod-response-table tbody', 410, 40);
        setNewSize('.satkod-response-table-container', 410, '.satkod-response-table tbody', 410, 40);
        setNewSize('.sirkod-response-table-container', 300, '.sirkod-response-table tbody', 300, 40);
    }
    $('#muskod-response-container').hide();
    $('#satkod-response-container').hide();
    $('#sirkod-response-container').hide();
    $('#babs-multiple-select').css("display", "none");
    if ($(window).width() > 1150) {

        $('#transparantloadinggif').css('left', ($(window).width() / 2) - ($('#transparantloadinggif').width() * 2) + "px");
        $('#transparantloadinggif').css('top', ($(window).height() / 2) - ($('#transparantloadinggif').height()) + "px");
    } else {

        $('#transparantloadinggif').css('left', ($(window).width() / 2) - ($('#transparantloadinggif').width() / 2) + "px");
        $('#transparantloadinggif').css('top', ($(window).height() / 2) - ($('#transparantloadinggif').height()) + "px");
    }
    $("#raptar, #rpraptar, #rpraptar2, #rperdat, #rperdat2,#resdat, #resdat2, #exbudat, #exbudat2 ").datepicker({
        changeMonth: true,
        changeYear: true
    });
    if (angular.element($("#babs")).scope().userspras == 'TR') {
        $.datepicker.setDefaults($.datepicker.regional["tr"]);
    } else if (angular.element($("#babs")).scope().userspras == 'EN') {
        $.datepicker.setDefaults($.datepicker.regional["en"]);
    } else {
        $.datepicker.setDefaults($.datepicker.regional["de"]);
    }
    var searchparam = "";
    var multipletype = "";
    if ($(window).width() > 768) {
        $('.menu').css('display', 'block');
        $('.menu-small').css('display', 'none');
        $('.content').css('margin-left', '220px');
    } else {
        $('.menu').css('display', 'none');
        $('.menu-small').css('display', 'block');
        $('.content').css('margin-left', '60px');
    }
    if ($(window).height() > 500) {
        $('.menu-small').css('position', 'fixed');
    } else {
        $('.menu-small').css('position', 'relative');
    }
    $('.menu-content-top').click(function() {
        if ($(window).width() > 768) {
            closemenu();
        }
    });
    $('.menu-small-content-top').click(function() {
        if ($(window).width() > 768) {
            openmenu();
        }
    });
    $('.sParam').click(function() {
        $('.modal-body').css('overflow', 'visible');
    });
    $('.dropdown').click(function() {
        $('.modal-body').css('overflow', 'visible');
    });
    $('.drpdwnButxtRI, .drpdwnButxtMRI').click(function() {
        $('.modal-body').css('overflow', 'visible');
    });
    $('#babs-run').click(function() {
        $('#babs .modal-body').css('overflow', 'hidden');
        var cariextrecase = false;
        var lv_waers = '';
        muskodMultipleJson = '';
        satkodMultipleJson = '';
        vknkodMultipleJson = '';
        odkkodMultipleJson = '';
        blartMultipleJson = '';
        tcknvkn = "";
        satkod = '';
        satkodlast = '';
        muskod = '';
        muskodlast = '';
        bpid = '';
        bpidlast = '';
        vknkod = '';
        vknkodlast = '';
        switch (sparamType) {
            case 'MUS':
                muskod = $('#sparam').val();
                muskodlast = $('#sparamlast').val();
                tcknvkn = $('#tcknvkn').val();

                satkodMultiple = [];
                bpidMultiple = [];
                vknkodMultiple = [];
                break;
            case 'SAT':
                satkod = $('#sparam').val();
                satkodlast = $('#sparamlast').val();
                tcknvkn = $('#tcknvkn').val();

                muskodMultiple = [];
                bpidMultiple = [];
                vknkodMultiple = [];
                break;
            case 'VKN':
                vknkod = $('#sparam').val();
                vknkodlast = $('#sparamlast').val();

                muskodMultiple = [];
                bpidMultiple = [];
                satkodMultiple = [];
                break;
            case 'BPID':
                bpid = $('#sparam').val();
                bpidlast = $('#sparamlast').val();
                tcknvkn = $('#tcknvkn').val();
                muskodMultiple = [];
                satkodMultiple = [];
                vknkodMultiple = [];
                break;
            default:
        }
        sirkod = angular.element($("#babs")).scope().GetSelectedBukrs();
        maliay = getMonthNumber($('#maliay').text());
        maliyil = $('#maliyil').text();
        lv_waers = $("#exselectedWaers").val();
        var d1 = $('#rpraptar').val();
        var d2 = $('#rpraptar2').val();
        var d1s = d1.split(".");
        var d2s = d2.split(".");
        d1 = d1s[2] + "," + d1s[1] + "," + d1s[0];
        d2 = d2s[2] + "," + d2s[1] + "," + d2s[0];
        d1 = new Date(d1);
        d2 = new Date(d2);
        var d3 = $('#rperdat').val();
        var d4 = $('#rperdat2').val();
        var d3s = d3.split(".");
        var d4s = d4.split(".");
        d3 = d3s[2] + "," + d3s[1] + "," + d3s[0];
        d4 = d4s[2] + "," + d4s[1] + "," + d4s[0];
        d3 = new Date(d3);
        d4 = new Date(d4);
        var d5 = $('#resdat').val();
        var d6 = $('#resdat2').val();
        var d5s = d5.split(".");
        var d6s = d6.split(".");
        d5 = d5s[2] + "," + d5s[1] + "," + d5s[0];
        d6 = d6s[2] + "," + d6s[1] + "," + d6s[0];
        d5 = new Date(d5);
        d6 = new Date(d6);
        if (iscariextre || isbpidextre) {
            if (sparamType == 'MUS' && !isNotEmpty(muskod)) {
                cariextrecase = true;
            }
            if (sparamType == 'SAT' && !isNotEmpty(satkod)) {
                cariextrecase = true;
            }
            if (sparamType == 'BPID' && !isNotEmpty(bpid)) {
                cariextrecase = true;
            }
            var d5 = $('#exbudat').val();
            var d6 = $('#exbudat2').val();
            var d5s = d5.split(".");
            var d6s = d6.split(".");
            d5 = d5s[2] + "," + d5s[1] + "," + d5s[0];
            d6 = d6s[2] + "," + d6s[1] + "," + d6s[0];
            d5 = new Date(d5);
            d6 = new Date(d6);
        }

        if (iscarireport || isdenetimcari) {
            odkkod = $('#odkkod').val();
            odkkodlast = $('#odkkodlast').val();
            if (itemstatu == "openitems") {
                $('#gjahrtext').text(" - " + $('#raptar').val());
            } else if (itemstatu == "allitems") {
                if (isNotEmpty($('#rpraptar2').val())) {
                    $('#gjahrtext').text(" ( " + $('#rpraptar').val() + " - " + $('#rpraptar2').val() + " ) ");
                } else if (isNotEmpty($('#rpraptar').val())) {
                    $('#gjahrtext').text(" - " + $('#rpraptar').val());
                }
            }
        } else if ((iscaristatureport || isdenetimrapor || isbpidcarireport)) {
            if (isNotEmpty($('#rpraptar2').val())) {
                $('#gjahrtext').text(" ( " + $('#rpraptar').val() + " - " + $('#rpraptar2').val() + " ) ");
            } else if (isNotEmpty($('#rpraptar').val())) {
                $('#gjahrtext').text(" - " + $('#rpraptar').val());
            } else if (isNotEmpty($('#rperdat2').val())) {
                $('#gjahrtext').text(" ( " + $('#rperdat').val() + " - " + $('#rperdat2').val() + " ) ");
            } else if (isNotEmpty($('#rperdat').val())) {
                $('#gjahrtext').text(" - " + $('#rperdat').val());
            }
        } else if (isbabsrec || isbabsreport) {
            $('#gjahrtext').text(" " + maliyil + " - " + maliay);
        } else if (iscariextre || isbpidextre) {
            if (isNotEmpty($('#exbudat2').val())) {
                $('#gjahrtext').text(" ( " + $('#exbudat').val() + " - " + $('#exbudat2').val() + " ) ");
            } else if (isNotEmpty($('#exbudat').val())) {
                $('#gjahrtext').text(" - " + $('#exbudat').val());
            }
            odkkod = $('#odkkod').val();
            odkkodlast = $('#odkkodlast').val();
        }
        // odk secildiğin kene ofk datası gidiyor onu durdurmöa kodu  : sarslan
        if (!$('#oitems').is(':checked')) {
            odkkod = $('#odkkod').val("");
            odkkodlast = $('#odkkodlast').val("");
        }
        if ($('#autype').is(":checked")) {
            alldoc = 'X';
        } else {
            alldoc = '';
        }
        if ($('#SITEMS').is(":checked")) {
            sitems = 'X';
        } else {
            sitems = '';
        }
        if ($('#oitems').is(":checked")) {
            oitems = 'X';
        } else {
            oitems = '';
        }
        if ($('#lifitems').is(":checked")) {
            satitems = 'X';
        } else {
            satitems = '';
        }
        if ($('#kunitems').is(":checked")) {
            musitems = 'X';
        } else {
            musitems = '';
        }

        var hata_durum = "";
        if ((maliay == "" || maliyil == "") && (isbabsrec || isbabsbeyanreport || isbabsreport || isbabsrefusedreport)) {

            $('#babs-warning').hide("fast");
            $('#babs-warning').show("fast");
            $('#babs-hata1').show("fast");
            $('#babs-hata2').hide("fast");
            $('#babs-hata3').hide("fast");
            $('#babs-hata4').hide("fast");
            $('#gjahrtext').text("");
            hata_durum = 'X';
        } else if ((iscarireport || isdenetimcari || isbpidcari) && $('#raptar').val() == "" && itemstatu == "openitems") {
            $('#babs-warning').hide("fast");
            $('#babs-warning').show("fast");
            $('#babs-hata1').show("fast");
            $('#babs-hata2').hide("fast");
            $('#babs-hata3').hide("fast");
            $('#babs-hata4').hide("fast");
            $('#gjahrtext').text("");
            hata_durum = 'X';
        } else if ((iscarireport || isdenetimcari || isbpidcari) && ($('#rpraptar2').val() == "") && itemstatu == "allitems") {
            $('#babs-warning').hide("fast");
            $('#babs-warning').show("fast");
            $('#babs-hata1').show("fast");
            $('#babs-hata2').hide("fast");
            $('#babs-hata3').hide("fast");
            $('#babs-hata4').hide("fast");
            $('#gjahrtext').text("");
            hata_durum = 'X';
        } else if ((iscarireport || isdenetimcari || isbpidcari) && (d1 > d2) && itemstatu == "allitems") {
            $('#babs-warning').hide("fast");
            $('#babs-warning').show("fast");
            $('#babs-hata1').show("fast");
            $('#babs-hata2').hide("fast");
            $('#babs-hata3').hide("fast");
            $('#babs-hata4').hide("fast");
            $('#gjahrtext').text("");
            hata_durum = 'X';
        } else if (((iscarireport || isdenetimcari || isbpidcari)) && (sitems != 'X' && oitems != 'X')) {
            $('#babs-warning').hide("fast");
            $('#babs-warning').show("fast");
            $('#babs-hata1').hide("fast");
            $('#babs-hata2').hide("fast");
            $('#babs-hata3').show("fast");
            $('#babs-hata4').hide("fast");
            $('#gjahrtext').text("");
            hata_durum = 'X';
        } else if (iscariextre || isbpidextre) {
            var sub_item = "";
            if ($('#subscriberitemscheck').is(":checked")) {
                sub_item = 'X';
            }
            if (sub_item == '' && sitems != 'X' && oitems != 'X') {
                $('#babs-warning').hide("fast");
                $('#babs-warning').show("fast");
                $('#babs-hata1').hide("fast");
                $('#babs-hata2').hide("fast");
                $('#babs-hata4').hide("fast");
                $('#babs-hata3').show("fast");
                $('#gjahrtext').text("");
                hata_durum = 'X';
            } else if ((d5 > d6)) {

                $('#babs-warning').hide("fast");
                $('#babs-warning').show("fast");
                $('#babs-hata1').hide("fast");
                $('#babs-hata2').show("fast");
                $('#babs-hata3').hide("fast");
                $('#babs-hata4').hide("fast");
                $('#gjahrtext').text("");
                hata_durum = 'X';
            } else if (tcknvkn == "" && ((muskod == "" && muskodlast == "") && (satkod == "" && satkodlast == "") && (bpid == ""))) {

                $('#babs-warning').hide("fast");
                $('#babs-warning').show("fast");
                $('#babs-hata1').hide("fast");
                $('#babs-hata2').hide("fast");
                $('#babs-hata3').hide("fast");
                $('#babs-hata4').show("fast");
                $('#gjahrtext').text("");
                hata_durum = 'X';
            }
        } else if ((iscaristatureport || isdenetimrapor || isbpidcarireport) && (d1 > d2 || d3 > d4 || d5 > d6)) {
            $('#babs-warning').hide("fast");
            $('#babs-warning').show("fast");
            $('#babs-hata1').hide("fast");
            $('#babs-hata2').show("fast");
            $('#babs-hata3').hide("fast");
            $('#babs-hata4').hide("fast");
            $('#gjahrtext').text("");
            hata_durum = 'X';
        } else if (cariextrecase) {
            $('#babs-warning').hide("fast");
            $('#babs-warning').show("fast");
            $('#babs-hata1').show("fast");
            $('#babs-hata2').hide("fast");
            $('#babs-hata3').hide("fast");
            $('#babs-hata4').hide("fast");
            $('#gjahrtext').text("");
            hata_durum = 'X';
        } else if (parseInt(muskod, 10) > parseInt(muskodlast, 10)) {
            $('#babs-warning').hide("fast");
            $('#babs-warning').show("fast");
            $('#babs-hata1').hide("fast");
            $('#babs-hata2').show("fast");
            $('#babs-hata3').hide("fast");
            $('#babs-hata4').hide("fast");
            $('#gjahrtext').text("");
            hata_durum = 'X';
        } else if (parseInt(satkod, 10) > parseInt(satkodlast, 10)) {
            $('#babs-warning').hide("fast");
            $('#babs-warning').show("fast");
            $('#babs-hata1').hide("fast");
            $('#babs-hata2').show("fast");
            $('#babs-hata3').hide("fast");
            $('#babs-hata4').hide("fast");
            $('#gjahrtext').text("");
            hata_durum = 'X';
        } else if (parseInt(vknkod, 11) > parseInt(vknkodlast, 11)) {
            $('#babs-warning').hide("fast");
            $('#babs-warning').show("fast");
            $('#babs-hata1').hide("fast");
            $('#babs-hata2').show("fast");
            $('#babs-hata3').hide("fast");
            $('#babs-hata4').hide("fast");
            $('#gjahrtext').text("");
            hata_durum = 'X';
        } else {
            hata_durum == ''
        }
        if (hata_durum == '') {
            $('.babs-response-table tbody').css('background-color', '#fff');
            $('.cari-response-table tbody').css('background-color', '#fff');
            $('.cari-report-table tbody').css('background-color', '#fff');
            $('.babs-report-table tbody').css('background-color', '#fff');
            $('#transparantloadinggif').css('display', 'block');
            $('#transparantloadinggifdiv').hide();
            $('#babs-warning').hide("fast");
            $('#babs-hata1').hide("fast");
            $('#babs-hata2').hide("fast");
            $('#babs-hata4').hide("fast");
            $('#babs-hata3').hide("fast");
            $('#babs-back-btn').css("display", "block");
            $('#babs-form').hide();
            $('#babs-detail-review').hide();
            $('#cari-response-detail').hide();
            $('#babs-modal').addClass("modal-large");
            $('#sirkettext').css("display", "block");

            if (isbabsreport) {
                modalanimate('#babs-report');
                angular.element($("#babs")).scope().babsGetRequest();
            } else if (isyillikreport) {
                modalanimate('#yillik-report');
                angular.element($("#babs")).scope().isYillikGetRequest();
            } else if (isbabsbeyanreport) {
                modalanimate('#babs-decreport');
                angular.element($("#babs")).scope().babsBeyanGetRequest();
            } else if (isbabsrefusedreport) {
                modalanimate('#babs-response');
                angular.element($("#babs")).scope().babsRefusedRequest();
            } else if ((iscarireport || isdenetimcari || isbpidcari)) {
                modalanimate('#cari-response');
                angular.element($("#babs")).scope().cariSendRequest();
            } else if ((iscaristatureport || isdenetimrapor || isbpidcarireport)) {
                modalanimate('#cari-report');
                angular.element($("#babs")).scope().cariGetReport();
            } else if (iscariextre || isbpidextre) {
                modalanimate('#cari-extre');
                angular.element($("#babs")).scope().cariGetExtre();
            } else if (isbabsrec) {
                modalanimate('#babs-response');
                angular.element($("#babs")).scope().babsGetRequest();
            }
        }
    });

    function refreshallisCases() {
        isbabsrec = isbabsreport = isyillikreport = isbabsbeyanreport = isbabsrefusedreport = iscaristatureport = iscariextre = isbpidextre = iscarireport = isdenetimcari = isdenetimrapor = isbpidcarireport = isbpidcari = false;
    }
    $('.babs-btn').click(function() {
        backparam = "home";
        angular.element($("#babs")).scope().RefreshAllJson();
        $('#babs .modal-body').css('overflow', 'hidden');
        $('#gjahrtext').text("");

        if ($(this).hasClass('ba')) {
            angular.element($("#babs")).scope().setbabstabletext(angular.element($("#babs")).scope().sdil[7]);
            baorbs = 'ba';
            refreshallisCases();
            isbabsrec = true;
            $('#babstext').text(angular.element($("#babs")).scope().sdil[8]);
            angular.element($("#babs")).scope().statuSearchRequest();
            angular.element($("#babs")).scope().setSelectedSParam('VKN', 'VKN');
            $('#babs .modal-body').css('overflow', 'hidden');
        } else if ($(this).hasClass('yillikcust')) {
            angular.element($("#babs")).scope().setbabstabletext(angular.element($("#babs")).scope().dil[423]);
            baorbs = 'carirp';
            dork = 'd'
            refreshallisCases();
            isyillikreport = true;
            $('#babstext').text(angular.element($("#babs")).scope().dil[423]);
            $('#babs .modal-body').css('overflow', 'hidden');
        } else if ($(this).hasClass('yillikvend')) {
            angular.element($("#babs")).scope().setbabstabletext(angular.element($("#babs")).scope().dil[424]);
            baorbs = 'carirp';
            dork = 'k'
            refreshallisCases();
            isyillikreport = true;
            $('#babstext').text(angular.element($("#babs")).scope().dil[424]);
        } else if ($(this).hasClass('bs')) {
            angular.element($("#babs")).scope().setbabstabletext(angular.element($("#babs")).scope().sdil[9]);
            baorbs = 'bs';
            refreshallisCases();
            isbabsrec = true;
            $('#babstext').text(angular.element($("#babs")).scope().sdil[10]);
            angular.element($("#babs")).scope().statuSearchRequest();
            angular.element($("#babs")).scope().setSelectedSParam('VKN', 'VKN');
            $('#babs .modal-body').css('overflow', 'hidden');
        } else if ($(this).hasClass('ba-rp')) {
            angular.element($("#babs")).scope().setbabstabletext(angular.element($("#babs")).scope().sdil[11]);
            baorbs = 'ba';
            refreshallisCases();
            isbabsreport = true;
            $('#babstext').text(angular.element($("#babs")).scope().sdil[12]);
            angular.element($("#babs")).scope().statuSearchReportRequest();
            angular.element($("#babs")).scope().setSelectedSParam('VKN', 'VKN');
            $('#babs .modal-body').css('overflow', 'hidden');
        } else if ($(this).hasClass('bs-rp')) {
            angular.element($("#babs")).scope().setbabstabletext(angular.element($("#babs")).scope().sdil[13]);
            baorbs = 'bs';
            refreshallisCases();
            isbabsreport = true;
            $('#babstext').text(angular.element($("#babs")).scope().sdil[14]);
            angular.element($("#babs")).scope().statuSearchReportRequest();
            angular.element($("#babs")).scope().setSelectedSParam('VKN', 'VKN');
            $('#babs .modal-body').css('overflow', 'hidden');
        } else if ($(this).hasClass('ba-br')) {
            angular.element($("#babs")).scope().setbabstabletext(angular.element($("#babs")).scope().sdil[15]);
            baorbs = 'ba';
            refreshallisCases();
            isbabsbeyanreport = true;
            $('#babstext').text(angular.element($("#babs")).scope().sdil[16]);
            angular.element($("#babs")).scope().statuSearchBeyanRequest();
            $('#babs .modal-body').css('overflow', 'visible');
        } else if ($(this).hasClass('bs-br')) {
            angular.element($("#babs")).scope().setbabstabletext(angular.element($("#babs")).scope().sdil[17]);
            baorbs = 'bs';
            refreshallisCases();
            isbabsbeyanreport = true;
            $('#babstext').text(angular.element($("#babs")).scope().sdil[18]);
            angular.element($("#babs")).scope().statuSearchBeyanRequest();
            $('#babs .modal-body').css('overflow', 'visible');
        } else if ($(this).hasClass('ba-rs')) {
            angular.element($("#babs")).scope().setbabstabletext(angular.element($("#babs")).scope().sdil[19]);
            baorbs = 'ba';
            refreshallisCases();
            isbabsrefusedreport = true;
            $('#babstext').text(angular.element($("#babs")).scope().sdil[20]);

            angular.element($("#babs")).scope().statuSearchReportRequest();
            $('#babs .modal-body').css('overflow', 'visible');
        } else if ($(this).hasClass('bs-rs')) {
            angular.element($("#babs")).scope().setbabstabletext(angular.element($("#babs")).scope().sdil[21]);
            baorbs = 'bs';
            refreshallisCases();
            isbabsrefusedreport = true;
            $('#babstext').text(angular.element($("#babs")).scope().sdil[22]);
            angular.element($("#babs")).scope().statuSearchReportRequest();
            $('#babs .modal-body').css('overflow', 'visible');
        } else if ($(this).hasClass('cari-d')) {
            angular.element($("#babs")).scope().setbabstabletext(angular.element($("#babs")).scope().sdil[104]);
            angular.element($("#babs")).scope().setSelectedSParam('MUS', angular.element($("#babs")).scope().sdil[58]);
            baorbs = 'cari';
            dork = 'd';
            refreshallisCases();
            iscarireport = true;
            $('#babstext').text(angular.element($("#babs")).scope().sdil[105]);
            angular.element($("#babs")).scope().cari_alanlari('MUS', 'cari');
            angular.element($("#babs")).scope().statuSearchRequest();
            $('#babs .modal-body').css('overflow', 'visible');
            angular.element($("#babs")).scope().changeItemRange('openitems');
        } else if ($(this).hasClass('cari-k')) {
            angular.element($("#babs")).scope().setbabstabletext(angular.element($("#babs")).scope().sdil[104]);
            angular.element($("#babs")).scope().setSelectedSParam('SAT', angular.element($("#babs")).scope().sdil[57]);
            baorbs = 'cari';
            dork = 'k';
            refreshallisCases();
            iscarireport = true;
            $('#babstext').text(angular.element($("#babs")).scope().sdil[106]);
            angular.element($("#babs")).scope().statuSearchRequest();
            angular.element($("#babs")).scope().cari_alanlari('SAT', 'cari');
            $('#babs .modal-body').css('overflow', 'visible');
            angular.element($("#babs")).scope().changeItemRange('openitems');
        } else if ($(this).hasClass('cari-bpid')) {
            angular.element($("#babs")).scope().setbabstabletext(angular.element($("#babs")).scope().sdil[109]);
            angular.element($("#babs")).scope().setSelectedSParam('BPID', angular.element($("#babs")).scope().sdil[108]);
            baorbs = 'BPID';
            dork = 'd';
            refreshallisCases();
            isbpidcari = true;
            $('#babstext').text(angular.element($("#babs")).scope().sdil[106]);
            angular.element($("#babs")).scope().statuSearchRequest();
            angular.element($("#babs")).scope().cari_alanlari('BPID', 'cari');
            $('#babs .modal-body').css('overflow', 'visible');
            angular.element($("#babs")).scope().changeItemRange('openitems');
        } else if ($(this).hasClass('cari-bpid-ex')) {
            angular.element($("#babs")).scope().setbabstabletext(angular.element($("#babs")).scope().sdil[109]);
            angular.element($("#babs")).scope().setSelectedSParam('BPID', angular.element($("#babs")).scope().sdil[108]);
            baorbs = 'BPID';
            dork = 'd';
            refreshallisCases();
            isbpidextre = true;
            $('#babstext').text('Firma Cari Ekstre');
            angular.element($("#babs")).scope().statuSearchRequest();
            angular.element($("#babs")).scope().cari_alanlari('BPID', 'cari');
            $('#babs .modal-body').css('overflow', 'visible');
            angular.element($("#babs")).scope().changeItemRange('openitems');
        } else if ($(this).hasClass('cari-bpid-rp')) {
            angular.element($("#babs")).scope().setbabstabletext(angular.element($("#babs")).scope().sdil[109]);
            angular.element($("#babs")).scope().setSelectedSParam('BPID', angular.element($("#babs")).scope().sdil[108]);
            baorbs = 'BPID';
            dork = 'k';
            refreshallisCases();
            isbpidcarireport = true;
            $('#babstext').text(angular.element($("#babs")).scope().sdil[110]);
            angular.element($("#babs")).scope().statuSearchRequest();
            angular.element($("#babs")).scope().cari_alanlari('BPID', angular.element($("#babs")).scope().sdil[108]);
            $('#babs .modal-body').css('overflow', 'visible');
            angular.element($("#babs")).scope().changeItemRange('openitems');
        } else if ($(this).hasClass('cari-d-rp')) {
            angular.element($("#babs")).scope().setbabstabletext(angular.element($("#babs")).scope().sdil[120]);
            angular.element($("#babs")).scope().setSelectedSParam('MUS', angular.element($("#babs")).scope().sdil[58]);
            baorbs = 'cari';
            dork = 'd';
            refreshallisCases();
            iscaristatureport = true;
            $('#babstext').text(angular.element($("#babs")).scope().sdil[113]);
            angular.element($("#babs")).scope().statuSearchReportRequest();
            angular.element($("#babs")).scope().setFirstLastDayOfMonth();
            $('#babs .modal-body').css('overflow', 'visible');
        } else if ($(this).hasClass('cari-k-rp')) {
            angular.element($("#babs")).scope().setbabstabletext(angular.element($("#babs")).scope().sdil[120]);
            angular.element($("#babs")).scope().setSelectedSParam('SAT', angular.element($("#babs")).scope().sdil[57]);
            baorbs = 'cari';
            dork = 'k';
            refreshallisCases();
            iscaristatureport = true;
            $('#babstext').text(angular.element($("#babs")).scope().sdil[112]);
            angular.element($("#babs")).scope().statuSearchReportRequest();
            angular.element($("#babs")).scope().setFirstLastDayOfMonth();
            $('#babs .modal-body').css('overflow', 'visible');
        } else if ($(this).hasClass('cari-d-ex')) {
            angular.element($("#babs")).scope().setbabstabletext(angular.element($("#babs")).scope().sdil[120]);
            angular.element($("#babs")).scope().setSelectedSParam('MUS', angular.element($("#babs")).scope().sdil[58]);
            baorbs = 'cari';
            dork = 'd';
            refreshallisCases();
            iscariextre = true;
            $('#babstext').text(angular.element($("#babs")).scope().sdil[114]);
            angular.element($("#babs")).scope().statuSearchReportRequest();
            angular.element($("#babs")).scope().ekstre_alanlari('MUS', 'cari');
            $('#babs .modal-body').css('overflow', 'visible');
        } else if ($(this).hasClass('cari-k-ex')) {
            angular.element($("#babs")).scope().setbabstabletext(angular.element($("#babs")).scope().sdil[120]);
            angular.element($("#babs")).scope().setSelectedSParam('SAT', angular.element($("#babs")).scope().sdil[57]);
            baorbs = 'cari';
            dork = 'k';
            refreshallisCases();
            iscariextre = true;
            $('#babstext').text(angular.element($("#babs")).scope().sdil[115]);
            angular.element($("#babs")).scope().statuSearchReportRequest();
            angular.element($("#babs")).scope().ekstre_alanlari('SAT', 'cari');
            $('#babs .modal-body').css('overflow', 'visible');
        } else if ($(this).hasClass('denetim-d')) {
             angular.element($("#babs")).scope().setbabstabletext('Mutabakat Tutarı');
            angular.element($("#babs")).scope().setSelectedSParam('MUS', 'Müşteri');
            baorbs = 'cari';
            dork = 'd';
            refreshallisCases();
            isdenetimcari = true;
            $('#babstext').text('0 Bakiye Müşteri Mutabakatı');
            angular.element($("#babs")).scope().statuSearchReportRequest();
            $('#babs .modal-body').css('overflow', 'visible');
        } else if ($(this).hasClass('denetim-k')) {
            angular.element($("#babs")).scope().setbabstabletext('Mutabakat Tutarı');
            angular.element($("#babs")).scope().setSelectedSParam('SAT', 'Satıcı');
            baorbs = 'cari';
            dork = 'k';
            refreshallisCases();
            isdenetimcari = true;
            $('#babstext').text('0 Bakiye Satıcı Mutabakatı');
            angular.element($("#babs")).scope().statuSearchReportRequest();
            $('#babs .modal-body').css('overflow', 'visible');
        } else if ($(this).hasClass('denetim-d-rp')) {
            angular.element($("#babs")).scope().setbabstabletext('Mutabakat Tutarı');
            angular.element($("#babs")).scope().setSelectedSParam('MUS', 'Müşteri');
            baorbs = 'cari';
            dork = 'd';
            refreshallisCases();
            isdenetimrapor = true;
            $('#babstext').text('0 Bakiye Müşteri Durum Raporu');
            angular.element($("#babs")).scope().statuSearchReportRequest();
            $('#babs .modal-body').css('overflow', 'visible');
        }
        else if ($(this).hasClass('denetim-k-rp')) {
            angular.element($("#babs")).scope().setbabstabletext('Mutabakat Tutarı');
            angular.element($("#babs")).scope().setSelectedSParam('SAT', 'Satıcı');
            baorbs = 'cari';
            dork = 'k';
            refreshallisCases();
            isdenetimrapor = true;
            $('#babstext').text('0 Bakiye Satıcı Durum Raporu');
            angular.element($("#babs")).scope().statuSearchReportRequest();
            $('#babs .modal-body').css('overflow', 'visible');
        }
        openBabsModal();
    });
    function openBabsModal() {
        $('#babs-form').show("fast");
        $('#babsPerio_year').hide();
        $('#babs-response').hide();
        $('#add_vkn').hide();
        $('#ADD_VKN').hide();
        $('#ters_kayit').hide();
        $('#cari-response').hide();
        $('#cari-report').hide();
        $('#cari-extre').hide();
        $('#yillik-report').hide();
        $('#babs-report').hide();
        $('#babs-decreport').hide();
        $('#babs-modal').removeClass("modal-large");
        $('#babs-back-btn').hide();
        $('#babs-form').trigger("reset");
        $('#babs-search').hide();
        $('#babs-multiple-select').hide();
        $('#babs-detail-review').hide();
        $('#cari-response-detail').hide();
        $('#sirkettext').css("display", "none");
        $('#transparantloadinggif').hide();
        $('#transparantloadinggifdiv').hide();
        $('#OdkChoice').hide();
        $('#subscriberitemsCombox').hide();
        $('#STANDARTITEMS').hide();
        $('#blartChoice').hide();
        $('#CARISECTOR').hide();
        $('#AddChoice').hide();
        $('#ADD_CHO').hide();
        $('#MSUBSCRIBERITEMS').hide();
        $('#CARIBUSINESSAREA').hide();
        $('#dataVKN').hide();
        $('#caricevap_dt').hide();
        $('#SPERR').hide();
        $('#LOEVM').hide();
        $('#STANDART_KALEM').hide();
        $('#MUSITEMS').hide();
        $('#SATITEMS').hide();
        $('#SUBSCRIBERITEMS').hide();
        $('#odkitemsoption').hide();
        $('#babsAcc').hide();
        $('#accForCari').hide();
        $('#AUFORM').hide();
        $('#BABSSTATU').hide();
        $('#babsUsers').hide();
        $('#cariErdat').hide();
        $('#cariRaptar').hide();
        $('#extreBudat').hide();
        $("#oitems").prop("checked", false);
        $('#cariAntar2Check').hide();
        $('#extreWaers').hide();
        $('#extreTransfer').hide();
        $('#cariRaptarSub2').hide();
        $('#cariOdk').hide();
        $('#cariOdkRange').hide();
        $('#cariItemRange').hide();
        $('#CARIMOVESTATUS').hide();
        $('#babsPerio').hide();
        $('#accForBabs').hide();
        $('#muscheckIcon').hide();
        $('#babsAccLast').hide();
        $('#babsAccMultiple').hide();
        $('#alacak_field').hide();
        $('#borc_field').hide();

        if (isbabsbeyanreport) {
            $('#accForBabs').show();
            $('#babsAccLast').show();
            $('#babsAccMultiple').show();
            $('#babsPerio').show();
            $('#babsBukrs').show();
         } else if (isyillikreport) {
            $('#babsPerio').hide();
            $('#babsPerio_year').show();
            $('#babsAcc').show();
            $('#accForCari').show();
            $('#babsAccLast').show();
            $('#babsAccMultiple').show();
            $('#babsBukrs').show();
            $('#babsUsers').show();
        } else if (isbabsrefusedreport) {
            $('#babsAcc').hide();
            $('#accForBabs').show();
            $('#babsAccLast').show();
            $('#babsAccMultiple').show();
            $('#babsPerio').show();
            $('#babsBukrs').show();
            if (auformStatu) {
                $('#AUFORM').show();
            }
        } else if (isbabsreport) {
            $('#babsAcc').show();
            $('#accForBabs').show();
            $('#babsAccLast').show();
            $('#babsAccMultiple').show();
            $('#BABSSTATU').show();
            $('#babsUsers').show();
            $('#babsPerio').show();
            $('#babsBukrs').show();

        } else if (iscarireport || isdenetimcari || isbpidcari) {
            $('#cariRaptar').show();
            $('#STANDARTITEMS').show();
            $('#ADD_VKN').show();
            $('#SPERR').show();
            $('#LOEVM').show();
            $('#odkitemsoption').show();
            $('#alacak_field').show();
            $('#borc_field').show();
            var odk_okey = multipletype_old = ""
            multipletype_old = multipletype;
            multipletype = "odkkod";
            if (dork == 'k') {
                $('#SATITEMS').hide();
                $('#MUSITEMS').show();

                if (angular.element($("#babs")).scope().VENDODK.length > 0) {
                    $("#oitems").prop("checked", true);
                    $("#odkdahil").prop("checked", true);
                    $('#OdkChoice').show();
                    var odk_okey = ""
                    for (var i = 0; angular.element($("#babs")).scope().VENDODK.length > i; i++) {
                        if (angular.element($("#babs")).scope().VENDODK[i] != "") {
                            MultipleAdd(angular.element($("#babs")).scope().VENDODK[i]);
                        }
                    }
                }
            } else if (dork == 'd') {
                $('#SATITEMS').show();
                $('#MUSITEMS').hide();
                $('#MSUBSCRIBERITEMS').show();
                if (angular.element($("#babs")).scope().CUSTODK.length > 0) {
                    $("#oitems").prop("checked", true);
                    $("#odkdahil").prop("checked", true);
                    $('#OdkChoice').show();
                    for (var i = 0; angular.element($("#babs")).scope().CUSTODK.length > i; i++) {
                        if (angular.element($("#babs")).scope().CUSTODK[i] != "") {
                            MultipleAdd(angular.element($("#babs")).scope().CUSTODK[i]);
                        }
                    }
                }
            }
            if (isbpidcari) {
                $('#MUSITEMS').hide();
                $('#SATITEMS').hide();
                $("#collectiveVkn").prop("checked", true);
                $('#AUFORM').hide();
                multipletype = 'bpid';
                $('#accForBabs').show();
            } else {
                $('#cariItemRange').show();
                $('#accForCari').show();
            }
            $('#babs-multiple-ok-btn').click();
            multipletype = multipletype_old;
            $('#CARISECTOR').show();
            $('#ADD_CHO').show();
            $('#cariOdk').show();
            $('#cariOdkRange').show();
            $('#babsAcc').show();
            $('#babsAccLast').show();
            $('#babsAccMultiple').show();
            $('#babsBukrs').show();
            $('#BABSSTATU').show();
            $('#SUBSCRIBERITEMS').show();

            if (auformStatu) {
                $('#CARIBUSINESSAREA').show();
                $('#AUFORM').show();
            }
            $('#CARIMOVESTATUS').show();
            if (!isbpidcari) {
                if (dork == 'd') {
                    angular.element($("#babs")).scope().cari_ekran_para("MUS");
                } else if (dork == 'k') {
                    angular.element($("#babs")).scope().cari_ekran_para("SAT");
                }
            }
        } else if (iscaristatureport || isdenetimrapor || isbpidcarireport) {
            $('#cariErdat').show();
            $('#cariRaptarSub2').show();
            $('#babsAcc').show();
            $('#accForCari').show();
            $('#babsAccLast').show();
            $('#babsAccMultiple').show();
            $('#babsBukrs').show();
            $('#BABSSTATU').show();
            $('#babsUsers').show();
            $('#caricevap_dt').show();
        } else if (iscariextre || isbpidextre) {
            $('#extreBudat').show();
            $('#extreWaers').show();
            $('#dataVKN').show();
            $('#extreTransfer').show();
            $('#cariOdk').show();
            $('#ADD_VKN').show();
            $('#ters_kayit').show();
            $('#cariOdkRange').show();
            $('#SUBSCRIBERITEMS').show();
            $('#odkitemsoption').show();
            $('#STANDARTITEMS').show();
            if (dork == 'k') {
                $('#MUSITEMS').show();
            } else if (dork == 'd') {
                $('#SATITEMS').show();
                $('#MSUBSCRIBERITEMS').show();
            }
            $('#babsAcc').show();
            $('#accForCari').show();
            $('#muscheckIcon').show();
            $('#babsBukrs').show();
            if (isbpidextre) {
                $("#collectiveVkn").prop("checked", true);
                $('#MUSITEMS').hide();
                $('#SATITEMS').hide();
            }
        } else {
            $('#babsAcc').show();
            $('#accForBabs').show();
            $('#babsAccLast').show();
            $('#babsAccMultiple').show();
            $('#babsPerio').show();
            $('#BABSSTATU').show();
            $('#babsBukrs').show();
            if (auformStatu) {
                $('#AUFORM').show();
            }
        }
    }
    $("#oitems").change(function() {
        if ($('#oitems').is(":checked")) {
            $('#OdkChoice').show('fast');
        } else {
            $('#OdkChoice').hide('fast');
        }
    });
    $("#addchoiceOpen").change(function() {
        if ($('#addchoiceOpen').is(":checked")) {
            $('#AddChoice').show('fast');
        } else {
            $('#AddChoice').hide('fast');
        }
    });

    $("#subscriberitemscheck").change(function() {
        if ($('#subscriberitemscheck').is(":checked")) {
            $('#subscriberitemsCombox').show('fast');
        } else {
            $('#subscriberitemsCombox').hide('fast');
        }
    });

    $('#babs-back-btn').click(function() {

        muskodMultipleBuffer = [];
        satkodMultipleBuffer = [];
        vknkodMultipleBuffer = [];
        $('#transparantloadinggif').css("display", "none");
        $('#transparantloadinggifdiv').hide();
        $('#searchloadinggif').css("display", "none");
        $('.babs-response-table tbody').css('background-color', '#eee');
        $('#babsReportDetail').modal('hide');
        $('#MailFeedBacks').modal('hide');

        $('#excelContainer #babs-response-excel tbody').html('');
        $('#excelContainer #babs-report-excel tbody').html('');
        $('#excelContainer #babs-response-detail-excel tbody').html('');
        $('#cari-response').hide();
        $('#yillik-report').hide();
        if (backparam == "home") {
            modalanimate('#babs-form');
            $('#babs-response').hide();
            $('#cari-response').hide();
            $('#cari-report').hide();
            $('#cari-extre').hide();
            $('#babs-report').hide();
            $('#babs-decreport').hide();
            $('#babs-modal').removeClass("modal-large");
            $('#babs-back-btn').hide();
            $('#babs-search').hide();
            $('#babs-multiple-select').hide();
            $('#sirkettext').hide();
            $('#gjahrtext').text("");
            openfield = [];
            openfieldcount = 0;
            angular.element($("#babs")).scope().openFields();
            angular.element($("#babs")).scope().RefreshAllJson();
            angular.element($("#babs")).scope().CancelAjaxRequest();

        } else if (backparam == "multiple") {
            modalanimate('#babs-multiple-select');
            $('#babs-response').hide();
            $('#cari-response').hide();
            $('#cari-report').hide();
            $('#cari-extre').hide();
            $('#cari-response-detail').hide();
            $('#babs-report').hide();
            $('#babs-decreport').hide();
            $('#babs-modal').removeClass("modal-large");
            $('#babs-back-btn').show();
            backparam = "home";
            $('#babs-search').hide();

        } else if (backparam == "response") {
            modalanimate('#babs-response');
            $('#babs-detail-review').hide();
            backparam = "home";
        } else if (backparam == "cariresponse") {
            modalanimate('#cari-response');
            $('#cari-response-detail').hide();
            backparam = "home";
        }
        if (muskodMultiple.length > 0) {
            $('#babs-muskod-multiple-select span').addClass("multiple-selected");
        } else {
            $('#babs-muskod-multiple-select span').removeClass("multiple-selected");
        }
        if (satkodMultiple.length > 0) {
            $('#babs-satkod-multiple-select span').addClass("multiple-selected");
        } else {
            $('#babs-satkod-multiple-select span').removeClass("multiple-selected");
        }
    });
    $("#BabsSendMail").click(function() {
        if (angular.element($("#babs")).scope().faturaPaylasimIzni == "X") {
            $("#faturaPaylasim").modal('show');
            angular.element($("#babs")).scope().mailProcessTitle = "babsmail"
        } else {
            BabsSendMail();
        }
    });
    $("#babsSendMailAll").click(function() {
        if (angular.element($("#babs")).scope().faturaPaylasimIzni == "X") {
            $("#faturaPaylasim").modal('show');
            angular.element($("#babs")).scope().mailProcessTitle = "babsmailAll";
        } else {
            angular.element($("#babs")).scope().babsSendMailAll();
        }
    });
    $("#BabsPrintDoc").click(function() {
        var mStcd2 = "";
        var stcd2arr = [];
        $('.babs-response-table tbody .babs-response-main').each(function() {

            if ($(this).find('input[type=checkbox]').prop("checked") == true) {
                $(this).find('input[type=checkbox]').prop("checked", false);
                mStcd2 = $(this).find('td:nth-child(3)').text();
                stcd2arr.push(mStcd2);
            }
        });
        angular.element($("#babs")).scope().multiPrintRequest(stcd2arr, 'babs');
    });
    $('#babs-search table tbody').click(function(event) {
        if ($(event.target).parent().hasClass('muskod-response-tr')) {
            $(searchparam).val($(event.target).parent().find('td:first-child').text());
        } else if ($(event.target).parent().hasClass('satkod-response-tr')) {
            $(searchparam).val($(event.target).parent().find('td:first-child').text());
        } else if ($(event.target).parent().hasClass('sirkod-response-tr')) {

            $(searchparam).val($(event.target).parent().find('td:first-child').text());
        }
        $('#babs-search').css('display', 'none');
        if (backparam == "home") {
            $('#babs-form').css('display', 'block');
            $('#babs-back-btn').css("display", "none");
        } else if (backparam == "multiple") {
            $('#babs-multiple-select').css('display', 'block');
            $('#babs-back-btn').css("display", "block");
            backparam = "home";
        }
        $('#babs-search').css("display", "none");
    });

    $('#babs-form-muskod-search-btn').click(function() {
        $('#muskod-response-container').hide();
        $('.nav-tabs a[href="#babs-search-response"]').tab('show');
        angular.element($("#babs")).scope().muskodSearchRequest();
    });

    $('#babs-form-satkod-search-btn').click(function() {
        $('#satkod-response-container').hide();
        $('.nav-tabs a[href="#babs-search-response"]').tab('show');
        angular.element($("#babs")).scope().satkodSearchRequest();
    });

    $('#babs-form-sirkod-search-btn').click(function() {
        $('#sirkod-response-container').hide();
        $('.nav-tabs a[href="#babs-search-response"]').tab('show');
        angular.element($("#babs")).scope().sirkodSearchRequest();
    });
    $('#sparam-search').click(function() {
        if (sparamType == 'MUS') {
            muskodSearch();
        } else if (sparamType == 'SAT') {
            satkodSearch();
        } else if (sparamType == 'VKN') {
            vknkodSearch();
        }
    });
    $('#sparam-search-last').click(function() {
        if (sparamType == 'MUS') {
            muskodSearchLast();
        } else if (sparamType == 'SAT') {
            satkodSearchLast();
        } else if (sparamType == 'VKN') {
            vknkodSearchLast();
        } else if (sparamType == 'ABN') {
            vknkodSearchLast();
        }
    });

    function muskodSearch() {
        searchparam = '#sparam';
        backparam = 'home';
        gotosearchpage();
        $('#muskod-search-form').css("display", "block");
        $('.nav-tabs a[href="#babs-search-detail"]').show().tab('show');
        $('#satkod-response-container').css("display", "none");
        $('#satkod-search-form').css("display", "none");
        $('#vknkod-response-container').css("display", "none");
        $('#sirkod-response-container').css("display", "none");
    }

    function satkodSearch() {
        searchparam = '#sparam';
        backparam = 'home';
        gotosearchpage();
        $('#satkod-search-form').css("display", "block");
        $('.nav-tabs a[href="#babs-search-detail"]').show().tab('show');
        $('#muskod-response-container').css("display", "none");
        $('#muskod-search-form').css("display", "none");
        $('#vknkod-response-container').css("display", "none");
        $('#sirkod-response-container').css("display", "none");
    }

    function muskodSearchLast() {
        searchparam = '#sparamlast';
        backparam = 'home';
        gotosearchpage();
        $('#muskod-search-form').css("display", "block");
        $('.nav-tabs a[href="#babs-search-detail"]').show().tab('show');
        $('#satkod-response-container').css("display", "none");
        $('#satkod-search-form').css("display", "none");
        $('#vknkod-response-container').css("display", "none");
        $('#sirkod-response-container').css("display", "none");
    }

    function satkodSearchLast() {
        searchparam = '#sparamlast';
        backparam = 'home';
        gotosearchpage();
        $('#satkod-search-form').css("display", "block");
        $('.nav-tabs a[href="#babs-search-detail"]').show().tab('show');
        $('#muskod-response-container').css("display", "none");
        $('#muskod-search-form').css("display", "none");
        $('#vknkod-response-container').css("display", "none");
        $('#sirkod-response-container').css("display", "none");
    }
    $('#sirkod-search').click(function() {
        searchparam = '#sirkod';
        backparam = 'home';
        gotosearchpage();
        $('#sirkod-response-container').css("display", "block");
        $('.nav-tabs a[href="#babs-search-response"]').tab('show');
        $('.nav-tabs a[href="#babs-search-detail"]').hide();
        $('#muskod-response-container').css("display", "none");
        $('#muskod-search-form').css("display", "none");
        $('#satkod-response-container').css("display", "none");
        $('#satkod-search-form').css("display", "none");
        $('#vknkod-response-container').css("display", "none");
        angular.element($("#babs")).scope().sirkodSearchRequest();
    });

    $('#babs-sparam-multiple-select').click(function() {
        switch (sparamType) {
            case 'MUS':
                multipletype = "muskod";
                break;
            case 'SAT':
                multipletype = "satkod"
                break;
            case 'VKN':
                multipletype = "vknkod";
                break;
            case 'BPID':
                multipletype = "bpid";
                break;
            default:
        }
        babsMultipleSelect();
    });

    $('#babs-odkkod-multiple-select').click(function() {
        cariOdkMultipleSelect();
        multipletype = "odkkod";
    });
    $('#babs-blart-multiple-select').click(function() {
        cariBlartMultipleSelect();
        multipletype = "blart";
    });
    $('#cari-extre-mail').click(function() {
        mailStart();
    });

    function babsMultipleSelect() {
        if (multipletype == "muskod") {
            muskodMultipleBuffer = [];
            for (var i in muskodMultiple) {
                muskodMultipleBuffer[i] = muskodMultiple[i];
            }
        } else if (multipletype == "satkod") {
            satkodMultipleBuffer = [];
            for (var i in satkodMultiple) {
                satkodMultipleBuffer[i] = satkodMultiple[i];
            }
        } else if (multipletype == "vknkod") {
            vknkodMultipleBuffer = [];
            for (var i in vknkodMultiple) {
                vknkodMultipleBuffer[i] = vknkodMultiple[i];
            }
        } else if (multipletype == "bpid") {
            bpidltipleBuffer = [];
            for (var i in bpidMultiple) {
                bpidMultipleBuffer[i] = bpidMultiple[i];
            }
        }
        removeMultipleAreas();
        $('#babs-form').css("display", "none");
        $('#babs-back-btn').css("display", "block");
        modalanimate('#babs-multiple-select');
        if (multipletype == "muskod") {
            for (var i in muskodMultipleBuffer) {
                $('#babs-multiple-selected-area').append('<span class="babs-multiple-selected-area-span noselect" id="selected-remove-span">' + muskodMultipleBuffer[i] + '<span class="glyphicon glyphicon-remove selected-remove-span" aria-hidden="true" ></span></span>');
            }
        } else if (multipletype == "satkod") {
            for (var i in satkodMultipleBuffer) {
                $('#babs-multiple-selected-area').append('<span class="babs-multiple-selected-area-span noselect" id="selected-remove-span">' + satkodMultipleBuffer[i] + '<span class="glyphicon glyphicon-remove selected-remove-span" aria-hidden="true" ></span></span>');
            }
        } else if (multipletype == "vknkod") {
            for (var i in vknkodMultipleBuffer) {
                $('#babs-multiple-selected-area').append('<span class="babs-multiple-selected-area-span noselect" id="selected-remove-span">' + vknkodMultipleBuffer[i] + '<span class="glyphicon glyphicon-remove selected-remove-span" aria-hidden="true" ></span></span>');
            }
        } else if (multipletype == "bpid") {
            for (var i in bpidMultipleBuffer) {
                $('#babs-multiple-selected-area').append('<span class="babs-multiple-selected-area-span noselect" id="selected-remove-span">' + bpidMultipleBuffer[i] + '<span class="glyphicon glyphicon-remove selected-remove-span" aria-hidden="true" ></span></span>');
            }
        }
    }

    function cariOdkMultipleSelect() {
        odkkodMultipleBuffer = [];
        for (var i in odkkodMultiple) {
            odkkodMultipleBuffer[i] = odkkodMultiple[i];
        }
        removeMultipleAreas();
        $('#babs-form').css("display", "none");
        $('#babs-back-btn').css("display", "block");
        modalanimate('#babs-multiple-select');
        for (var i in odkkodMultipleBuffer) {
            $('#babs-multiple-selected-area').append('<span class="babs-multiple-selected-area-span noselect" id="selected-remove-span">' + odkkodMultipleBuffer[i] + '<span class="glyphicon glyphicon-remove selected-remove-span" aria-hidden="true" ></span></span>');
        }
    }

    function cariBlartMultipleSelect() {

        blartMultipleBuffer = [];
        for (var i in blartMultiple) {
            blartMultipleBuffer[i] = blartMultiple[i];
        }
        removeMultipleAreas();
        $('#babs-form').css("display", "none");
        $('#babs-back-btn').css("display", "block");
        modalanimate('#babs-multiple-select');
        for (var i in blartMultipleBuffer) {
            $('#babs-multiple-selected-area').append('<span class="babs-multiple-selected-area-span noselect" id="selected-remove-span">' + blartMultipleBuffer[i] + '<span class="glyphicon glyphicon-remove selected-remove-span" aria-hidden="true" ></span></span>');
        }
    }

    function cariBpidMultipleSelect() {
        bpidMultipleBuffer = [];
        for (var i in bpidMultiple) {
            bpidMultipleBuffer[i] = bpidMultiple[i];
        }
        removeMultipleAreas();
        $('#babs-form').css("display", "none");
        $('#babs-back-btn').css("display", "block");
        modalanimate('#babs-multiple-select');
        for (var i in bpidMultipleBuffer) {
            $('#babs-multiple-selected-area').append('<span class="babs-multiple-selected-area-span noselect" id="selected-remove-span">' + bpidMultipleBuffer[i] + '<span class="glyphicon glyphicon-remove selected-remove-span" aria-hidden="true" ></span></span>');
        }
    }

    function babsDetailReview() {
        modalanimate('#babs-detail-review');
        $('#babs-response').css("display", "none");
        backparam = "response";
    }
    $('#select-multiple-search').click(function() {
        searchparam = '#multiple-input';
        if (multipletype == "muskod") {
            backparam = 'multiple';
            gotosearchpage();
            $('#muskod-search-form').css("display", "block");
            $('#babs-multiple-select').css("display", "none")
            $('#satkod-response-container').hide();
            $('#satkod-search-form').css("display", "none");
            $('#sirkod-response-container').css("display", "none");
            $('.nav-tabs a[href="#babs-search-detail"]').show().tab('show');
        } else if (multipletype == "satkod") {
            backparam = 'multiple';
            gotosearchpage();
            $('#satkod-search-form').css("display", "block");
            $('#babs-multiple-select').css("display", "none")
            $('#muskod-response-container').hide();
            $('#muskod-search-form').css("display", "none");
            $('#sirkod-response-container').css("display", "none");
            $('.nav-tabs a[href="#babs-search-detail"]').show().tab('show');
        } else if (multipletype == "vknkod") {}
    });

    $('#select-multiple-ok').click(function() {
        MultipleAdd($('#multiple-input').val());
        $('#multiple-input').focus();
    });

    $('#multiple-input').keyup(function(e) {
        if (e.keyCode == 13) {
            MultipleAdd($('#multiple-input').val());
        }
    });
    $('#mail-ok').click(function() {
        MultipleAddMail($('#mail-text').val());
        $('#mail-text').focus();
    });

    $('#mail-text').keyup(function(e) {
        if (e.keyCode == 13) {
            MultipleAddMail($('#mail-text').val());
        }
    });

    function MultipleAdd(inputval) {
        if ($.trim(inputval) != "") {
            var str = $.trim($('#multiple-input').val());
            if (inputval != "" && str == "") {
                str = inputval;
            }
            str = str.replace(/\t/g, ' ');
            var res = str.split(" ");
            for (var j in res) {
                switch (multipletype) {
                    case 'muskod':
                        var i = muskodMultipleBuffer.indexOf(res[j]);
                        if (i == -1) {
                            $('#babs-multiple-selected-area').append('<span class="babs-multiple-selected-area-span noselect" id="selected-remove-span">' + res[j].substring(0, 11) + '<span class="glyphicon glyphicon-remove selected-remove-span" aria-hidden="true" ></span></span>');
                            muskodMultipleBuffer.push(res[j].substring(0, 11));
                        }
                        break;
                    case 'satkod':
                        var i = satkodMultipleBuffer.indexOf(res[j]);
                        if (i == -1) {
                            $('#babs-multiple-selected-area').append('<span class="babs-multiple-selected-area-span noselect" id="selected-remove-span">' + res[j].substring(0, 11) + '<span class="glyphicon glyphicon-remove selected-remove-span" aria-hidden="true" ></span></span>');
                            satkodMultipleBuffer.push(res[j].substring(0, 11));
                        }
                        break;
                    case 'vknkod':
                        var i = vknkodMultipleBuffer.indexOf(res[j]);
                        if (i == -1) {
                            $('#babs-multiple-selected-area').append('<span class="babs-multiple-selected-area-span noselect" id="selected-remove-span">' + res[j].substring(0, 11) + '<span class="glyphicon glyphicon-remove selected-remove-span" aria-hidden="true" ></span></span>');
                            vknkodMultipleBuffer.push(res[j].substring(0, 11));
                        }
                        break;
                    case 'odkkod':
                        var i = odkkodMultipleBuffer.indexOf(res[j]);
                        if (i == -1) {
                            $('#babs-multiple-selected-area').append('<span class="babs-multiple-selected-area-span noselect" id="selected-remove-span">' + res[j].substring(0, 11) + '<span class="glyphicon glyphicon-remove selected-remove-span" aria-hidden="true" ></span></span>');
                            odkkodMultipleBuffer.push(res[j].substring(0, 11));
                        }
                        break;
                    case 'blart':
                        var i = blartMultipleBuffer.indexOf(res[j]);
                        if (i == -1) {
                            $('#babs-multiple-selected-area').append('<span class="babs-multiple-selected-area-span noselect" id="selected-remove-span">' + res[j].substring(0, 2) + '<span class="glyphicon glyphicon-remove selected-remove-span" aria-hidden="true" ></span></span>');
                            blartMultipleBuffer.push(res[j].substring(0, 11));
                        }
                        break;
                    case 'bpid':
                        var i = bpidMultipleBuffer.indexOf(res[j]);
                        if (i == -1) {
                            $('#babs-multiple-selected-area').append('<span class="babs-multiple-selected-area-span noselect" id="selected-remove-span">' + res[j].substring(0, 11) + '<span class="glyphicon glyphicon-remove selected-remove-span" aria-hidden="true" ></span></span>');
                            bpidMultipleBuffer.push(res[j].substring(0, 11));
                        }
                        break;
                    default:
                        // code block
                }
            }
        }
        $('#multiple-input').val("");
    }

    $('body').on('click', '#selected-remove-span', function() {

        if (multipletype == "muskod") {
            var j = muskodMultipleBuffer.indexOf($(this).text());

            if (j != -1) {
                muskodMultipleBuffer.splice(j, 1);
            }
        } else if (multipletype == "satkod") {
            var j = satkodMultipleBuffer.indexOf($(this).text());

            if (j != -1) {
                satkodMultipleBuffer.splice(j, 1);
            }
        } else if (multipletype == "vknkod") {
            var j = vknkodMultipleBuffer.indexOf($(this).text());

            if (j != -1) {
                vknkodMultipleBuffer.splice(j, 1);
            }
        } else if (multipletype == "odkkod") {
            var j = odkkodMultipleBuffer.indexOf($(this).text());
            if (j != -1) {
                odkkodMultipleBuffer.splice(j, 1);
            }
        } else { //mail listesi
            var j = extreMailList.indexOf($(this).text());
            if (j != -1) {
                extreMailList.splice(j, 1);
            }
        }
        $($(this)).remove();
    });

    $('#babs-multiple-ok-btn').click(function() {
        switch (multipletype) {
            case 'muskod':
                muskodMultiple = [];
                for (var i in muskodMultipleBuffer) {
                    muskodMultiple[i] = muskodMultipleBuffer[i];
                }
                muskodMultipleBuffer = [];
                if (muskodMultiple.length > 0) {
                    $('#babs-sparam-multiple-select span').addClass("multiple-selected");
                } else {
                    $('#babs-sparam-multiple-select span').removeClass("multiple-selected");
                }
                break;
            case 'satkod':
                satkodMultiple = [];
                for (var i in satkodMultipleBuffer) {
                    satkodMultiple[i] = satkodMultipleBuffer[i];
                }
                satkodMultipleBuffer = [];
                if (satkodMultiple.length > 0) {
                    $('#babs-sparam-multiple-select span').addClass("multiple-selected");
                } else {
                    $('#babs-sparam-multiple-select span').removeClass("multiple-selected");
                }
                break;
            case 'vknkod':
                vknkodMultiple = [];
                for (var i in vknkodMultipleBuffer) {
                    vknkodMultiple[i] = vknkodMultipleBuffer[i];
                }
                vknkodMultipleBuffer = [];
                if (vknkodMultiple.length > 0) {
                    $('#babs-sparam-multiple-select span').addClass("multiple-selected");
                } else {
                    $('#babs-sparam-multiple-select span').removeClass("multiple-selected");
                }
                break;
            case 'odkkod':
                odkkodMultiple = [];
                for (var i in odkkodMultipleBuffer) {
                    odkkodMultiple[i] = odkkodMultipleBuffer[i];
                }
                odkkodMultipleBuffer = [];
                if (odkkodMultiple.length > 0) {
                    $('#babs-odkkod-multiple-select span').addClass("multiple-selected");
                } else {
                    $('#babs-odkkod-multiple-select span').removeClass("multiple-selected");
                }
                break;
            case 'blart':
                blartMultiple = [];
                for (var i in blartMultipleBuffer) {
                    blartMultiple[i] = blartMultipleBuffer[i];
                }
                blartMultipleBuffer = [];
                if (blartMultiple.length > 0) {
                    $('#babs-blart-multiple-select span').addClass("multiple-selected");
                } else {
                    $('#babs-blart-multiple-select span').removeClass("multiple-selected");
                }
                break;
            case 'bpid':
                bpidMultiple = [];
                for (var i in bpidMultipleBuffer) {
                    bpidMultiple[i] = bpidMultipleBuffer[i];
                }
                bpidMultipleBuffer = [];
                if (bpidMultiple.length > 0) {
                    $('#babs-sparam-multiple-select span').addClass("multiple-selected");
                } else {
                    $('#babs-sparam-multiple-select span').removeClass("multiple-selected");
                }
                break;
            default:
        }
        $('#babs-form').css('display', 'block');
        $('#babs-response').css('display', 'none');
        $('#babs-report').css('display', 'none');
        $('#babs-decreport').css('display', 'none');
        $('#babs-modal').removeClass("modal-large");
        $('#babs-back-btn').css("display", "none");
        $('#babs-search').css("display", "none");
        $('#babs-multiple-select').css("display", "none");
    });

    $('#babs-multiple-selected-remove').click(function() {
        removeMultipleAreas();
        switch (multipletype) {
            case 'muskod':
                muskodMultipleBuffer = [];
                break;
            case 'satkod':
                satkodMultipleBuffer = [];
                break;
            case 'vknkod':
                vknkodMultipleBuffer = [];
                break;
            case 'odkkod':
                odkkodMultipleBuffer = [];
                break;
            case 'blart':
                blartMultipleBuffer = [];
                break;
            case 'bpid':
                bpidMultipleBuffer = [];
                break;
            default:
                // code block
        }
    });

    function removeMultipleAreas() {
        $('.babs-multiple-selected-area-span').remove();
    }

    function gotosearchpage() {
        $('#babs-back-btn').css("display", "block");
        $('.progress-div').css("display", "none");
        $('#babs-form').css("display", "none");
        modalanimate('#babs-search');
    }

    function modalanimate(element) {

        $('.modal-body').css('overflow', 'hidden');
        $(element).css("display", "block");
        $(element).css("margin-top", "-100px");
        $(element).css("opacity", "0");
        $(element).animate({
            "margin-top": "0",
            "opacity": "1",
        }, 250, function() {
            $(element).css("opacity", "1");

            if (isbabsbeyanreport) {
                $('.modal-body').css('overflow', 'visible');
            } else {
                $('.modal-body').css('overflow', 'hidden');
            }
        });
    }

    $('#drpdwnStatu').click(function() {
        if ($('#babs .modal-body').css('overflow') == 'hidden') {
            $('#babs .modal-body').css('overflow', 'visible');
        } else {
            $('#babs .modal-body').css('overflow', 'hidden');
        }
    });

    $('#drpdwnStatu1').click(function() {
        $('#babs .modal-body').css('overflow', 'hidden');
    });
    $('#babs-form-clear').click(function() {

        $('#babs-form').trigger("reset");
        if (iscarireport) {
            angular.element($("#babs")).scope().changeItemRange('openitems');
        }
        removeMultipleAreas();
        muskodMultipleBuffer = [];
        muskodMultiple = [];
        muskodMultipleJson = "";
        satkodMultipleBuffer = [];
        satkodMultiple = [];
        satkodMultipleJson = "";
        vknkodMultipleBuffer = [];
        vknkodMultiple = [];
        vknkodMultipleJson = "";
        odkkodMultipleBuffer = [];
        odkkodMultiple = [];
        odkkodMultipleJson = "";
        blartMultipleBuffer = [];
        blartMultiple = [];
        blartMultipleJson = "";
        bpidMultipleBuffer = [];
        bpidMultiple = [];
        bpidMultipleJson = "";
        $('#babs-odkkod-multiple-select span').removeClass("multiple-selected");
        $('#babs-blart-multiple-select span').removeClass("multiple-selected");
        $('#babs-sparam-multiple-select span').removeClass("multiple-selected");
        $('#babs-warning').hide("fast");
        $('#babs-hata1').hide("fast");
        $('#babs-hata2').hide("fast");
        $('#babs-hata3').hide("fast");
        $('#babs-hata4').hide("fast");

    });

    $(window).resize(function() {

        if ($(window).height() > 550) {
            setNewSize('.big-table-container', 300, '.babs-response-table tbody', 300, 65);
            setNewSize('.big-table-container', 300, '.cari-response-table tbody', 300, 65);
            setNewSize('.full-table-container', 350, '.babs-response-detail-table tbody', 350, 65);
            setNewSize('.big-cari-detail-table-container', 350, '.cari-response-detail-table tbody', 350, 65);
            setNewSize('.big-cari-extre-table-container', 400, '.cari-response-extre-table tbody', 400, 65);
            setNewSize('.full-report-table-container', 350, '.babs-report-table tbody', 350, 65);
            setNewSize('.full-cari-report-table-container', 330, '.cari-report-table tbody', 330, 80);
            setNewSize('.full-decreport-table-container', 350, '.babs-decreport-table tbody', 350, 65);
            setNewSize('.muskod-response-table-container', 410, '.muskod-response-table tbody', 410, 40);
            setNewSize('.satkod-response-table-container', 410, '.satkod-response-table tbody', 410, 40);
            setNewSize('.sirkod-response-table-container', 300, '.sirkod-response-table tbody', 300, 40);
        }
        if ($(window).width() > 1150) {
            $('#transparantloadinggif').css('left', ($(window).width() / 2) - ($('#transparantloadinggif').width() * 2) + "px");
            $('#transparantloadinggif').css('top', ($(window).height() / 2) - ($('#transparantloadinggif').height()) + "px");
        } else {
            $('#transparantloadinggif').css('left', ($(window).width() / 2) - ($('#transparantloadinggif').width() / 2) + "px");
            $('#transparantloadinggif').css('top', ($(window).height() / 2) - ($('#transparantloadinggif').height()) + "px");
        }
        if ($(window).width() > 768) {
            $('.menu').css('display', 'block');
            $('.menu').css('opacity', '1');
            $('.menu').css('margin-left', '0');
            $('.menu-small').css('display', 'none');
            $('.content').css('margin-left', '220px');
        } else if ($(window).width() <= 768) {
            $('.menu').css('display', 'none');
            $('.menu-small').css('display', 'block');
            $('.menu-small').css('opacity', '1');
            $('.menu-small').css('margin-left', '0');
            $('.content').css('margin-left', '60px');
        }
        if ($(window).height() > 500) {
            $('.menu-small').css('position', 'fixed');
        } else {
            $('.menu-small').css('position', 'relative');
        }
    });

    function closemenu() {
        $('.menu').animate({
            "margin-left": "-260",
            "opacity": "0",
        }, 150, function() {
            $('.menu').css('display', 'none');
            $('.menu-small').css('margin-left', '-60');
            $('.menu-small').css('opacity', '0');
            $('.menu-small').css('display', 'block');
            $('.menu-small').animate({
                "margin-left": "0",
                "opacity": "1",
            }, 150, function() {});
        });

        $('.content').animate({
            "margin-left": "60",
        }, 150, function() {});
    }

    function openmenu() {
        $('.menu').css('display', 'block');
        $('.content').animate({
            "margin-left": "220",
        }, 150, function() {});
        $('.menu').animate({
            "margin-left": "0",
            "opacity": "1",
        }, 150, function() {});
        $('.menu-small').css('display', 'none');
    }

    function babsResponseAjax(element, vkno) {
        angular.element($("#babs")).scope().babsResponseRequest(element, vkno);
    }

    function babsResponseDetailAjax(element, accno, btype, vkno) {
        angular.element($("#babs")).scope().babsResponseDetailRequest(element, accno, btype, vkno);
    }

    function babsDetailReviewAjax(accno, vkno, btype) {
        angular.element($("#babs")).scope().babsDetailReviewRequest(accno, vkno, btype);
        babsDetailReview();
    }

    function tablefields() {
        $('#drpdwn1 li input[type=checkbox]').each(function() {
            var indexofel = $('#drpdwn1 li input[type=checkbox]').index($(this));
            indexofel += 2;
            if ($(this).prop("checked") == false) {
                $('.babs-response-table tbody .babs-response td:nth-child(' + indexofel + ')').css("display", "none");
            }
        });
    }
    $('.babs-response-table tbody').click(function(event) {
        if (!isbabsrefusedreport) {
            if ($(event.target).parent().parent().parent().hasClass('babs-response-table') && !$(event.target).parent().hasClass('babs-response') && !$(event.target).hasClass('babs-cbx') && !$(event.target).parent().hasClass('babs-response-detail')) {
                if ($(event.target).parent().nextUntil(".babs-response-main").html() != undefined) {
                    $(event.target).parent().nextUntil(".babs-response-main").remove();
                } else {
                    babsResponseAjax($(event.target).parent(), $(event.target).parent().find('td:nth-child(3)').text());
                    $('#drpdwn1 li input[type=checkbox]').each(function() {
                        var indexofel = $('#drpdwn1 li input[type=checkbox]').index($(this));
                        indexofel += 2;
                        if ($(this).prop("checked") == false) {
                            $('.babs-response-table tbody .babs-response td:nth-child(' + indexofel + ')').css("display", "none");
                        }
                    });

                }
            } else if ($(event.target).parent().parent().parent().parent().hasClass('babs-response-table') && !$(event.target).parent().parent().hasClass('babs-response') && !$(event.target).parent().hasClass('babs-cbx') && !$(event.target).parent().parent().hasClass('babs-response-detail')) {
                if ($(event.target).parent().parent().nextUntil(".babs-response-main").html() != undefined) {
                    $(event.target).parent().parent().nextUntil(".babs-response-main").remove();
                } else {
                    babsResponseAjax($(event.target).parent().parent(), $(event.target).parent().parent().find('td:nth-child(3)').text());
                    $('#drpdwn1 li input[type=checkbox]').each(function() {
                        var indexofel = $('#drpdwn1 li input[type=checkbox]').index($(this));
                        indexofel += 2;
                        if ($(this).prop("checked") == false) {
                            $('.babs-response-table tbody .babs-response td:nth-child(' + indexofel + ')').css("display", "none");
                        }
                    });
                }
            } else if ($(event.target).parent().parent().hasClass('babs-response') && !$(event.target).parent().parent().hasClass('babs-response-detail') && !$(event.target).parent().hasClass('babs-review-icon')) {
                $(event.target).parent().parent().find('td:first span').removeClass("glyphicon-chevron-right").addClass("glyphicon-chevron-down");
                if ($(event.target).parent().parent().nextUntil(".babs-response").html() != undefined && $(event.target).parent().parent().nextUntil(".babs-response-main").html() != undefined) {
                    $(event.target).parent().parent().find('td:first span').removeClass("glyphicon-chevron-down").addClass("glyphicon-chevron-right");
                    $(event.target).parent().parent().nextUntil(".babs-response").remove();
                } else {
                    babsResponseDetailAjax($(event.target).parent().parent(), $(event.target).parent().parent().find('td:nth-child(4)').text(), $(event.target).parent().parent().find('td:last-child').text(), $(event.target).parent().parent().find('td:nth-child(3)').text());
                    $('#drpdwn1 li input[type=checkbox]').each(function() {
                        var indexofel = $('#drpdwn1 li input[type=checkbox]').index($(this));
                        indexofel += 2;
                        if ($(this).prop("checked") == false) {
                            $('.babs-response-table tbody .babs-response-detail td:nth-child(' + indexofel + ')').css("display", "none");
                        }
                    });
                }
            } else if ($(event.target).parent().hasClass('babs-response') && !$(event.target).parent().hasClass('babs-response-detail') && !$(event.target).hasClass('babs-review-icon')) {
                $(event.target).parent().find('td:first span').removeClass("glyphicon-chevron-right").addClass("glyphicon-chevron-down");
                if ($(event.target).parent().nextUntil(".babs-response").html() != undefined && $(event.target).parent().nextUntil(".babs-response-main").html() != undefined) {
                    $(event.target).parent().find('td:first span').removeClass("glyphicon-chevron-down").addClass("glyphicon-chevron-right");
                    $(event.target).parent().nextUntil(".babs-response").remove();
                } else {
                    babsResponseDetailAjax($(event.target).parent(), $(event.target).parent().find('td:nth-child(4)').text(), $(event.target).parent().find('td:last-child').text(), $(event.target).parent().find('td:nth-child(3)').text());
                    $('#drpdwn1 li input[type=checkbox]').each(function() {
                        var indexofel = $('#drpdwn1 li input[type=checkbox]').index($(this));
                        indexofel += 2;
                        if ($(this).prop("checked") == false) {
                            $('.babs-response-table tbody .babs-response-detail td:nth-child(' + indexofel + ')').css("display", "none");
                        }
                    });
                }
            } else if ($(event.target).hasClass('babs-review-icon') || $(event.target).parent().hasClass('babs-review-icon')) {

                if ($(event.target).hasClass('babs-review-icon')) {
                    accnoName1 = $(event.target).parent().find('td:nth-child(4)').text() + ' - ' + $(event.target).parent().find('td:nth-child(5)').text();
                    stcd1Stcd2 = $(event.target).parent().find('td:nth-child(6)').text() + ' - ' + $(event.target).parent().find('td:nth-child(3)').text();
                    $('#accnoName1').text(accnoName1);
                    $('#stcd1Stcd2').text(stcd1Stcd2);
                    babsDetailReviewAjax($(event.target).parent().find('td:nth-child(4)').text(), $(event.target).parent().find('td:nth-child(3)').text(), $(event.target).parent().parent().find('td:last-child').text());
                } else if ($(event.target).parent().hasClass('babs-review-icon')) {
                    accnoName1 = $(event.target).parent().parent().find('td:nth-child(4)').text() + ' - ' + $(event.target).parent().parent().find('td:nth-child(5)').text();
                    stcd1Stcd2 = $(event.target).parent().parent().find('td:nth-child(6)').text() + ' - ' + $(event.target).parent().parent().find('td:nth-child(3)').text();
                    $('#accnoName1').text(accnoName1);
                    $('#stcd1Stcd2').text(stcd1Stcd2);
                    babsDetailReviewAjax($(event.target).parent().parent().find('td:nth-child(4)').text(), $(event.target).parent().parent().find('td:nth-child(3)').text(), $(event.target).parent().parent().find('td:last-child').text());
                }
            }
        }
    });
    $('#drpdwn1 li input[type=checkbox]').change(function() {
        $(this).each(function() {
            var indexofel = $('#drpdwn1 li input[type=checkbox]').index($(this));
            indexofel += 2;
            if ($(this).prop("checked") == false) {
                $('.babs-response-table tbody .babs-response td:nth-child(' + indexofel + ')').css("display", "none");
                $('.babs-response-table tbody .babs-response-detail td:nth-child(' + indexofel + ')').css("display", "none");
            } else {
                $('.babs-response-table tbody .babs-response td:nth-child(' + indexofel + ')').show();
                $('.babs-response-table tbody .babs-response-detail td:nth-child(' + indexofel + ')').show();
            }

        });
    });
    $('#drpdwn1 li input[type=checkbox]').click(function() {
        if ($(this).parent().find('span:first').attr('id') == "CariNochbx") {
            ifCariNoChbx = true;
        } else if ($(this).parent().find('span:first').attr('id') == "Detaychbx") {
            ifDetayChbx = true;
        }
    });
    $(".babs-response-table tbody").click(function() {
        if ($('#transparantloadinggif').css('display') == 'none') {
            var chckedcount = 0;
            $(".babs-ch").each(function() {
                if ($(this).prop("checked") == false) {
                    chckedcount += 1;
                }
            });
            if (chckedcount == 0) {
                $("#babs-ch-selectall").prop('checked', true);
            } else {
                $("#babs-ch-selectall").prop('checked', false);
            }
        }
    });
    $("#babs-ch-selectall").change(function() {
        $(".babs-ch").prop('checked', $(this).prop("checked"));
    });
    $("#report-excel-export").click(function() {
        $('#excelContainer table tbody').html("");
        angular.element($("#babs")).scope().createBabsReportExcel();
    });
        $("#yillik-report-excel-export").click(function() {
        $('#excelContainer table tbody').html("");
        angular.element($("#babs")).scope().yillikreportexcelexport();
    });
    $("#cari-excel-export").click(function() {
        $('#excelContainer table tbody').html("");
        angular.element($("#babs")).scope().createCariReportExcel();
    });
    $("#cari-report-excel-export").click(function() {
        $('#excelContainer table tbody').html("");
        angular.element($("#babs")).scope().createCariStatuReportExcel();
    });
    $("#excel-export").click(function() {
        if (baorbs == 'ba') {
            $('.babsexcelnettxt').text('BA Tutarı');
        } else {
            $('.babsexcelnettxt').text('BS Tutarı');
        }
        if (isbabsrefusedreport) {
            $('#excelContainer table tbody').html("");
            angular.element($("#babs")).scope().createReBabsExcel();
        } else {
            $('#excelContainer table tbody').html("");
            angular.element($("#babs")).scope().createBabsExcel();
        }
    });
    $("#detail-excel-export").click(function() {
        $('#excelContainer table tbody').html("");
        angular.element($("#babs")).scope().createBabsDetailExcel();
    });

    $("#cari-detail-excel-export").click(function() {
        $('#excelContainer table tbody').html("");
        angular.element($("#babs")).scope().createCariDetailExcel();
    });

    $("#decreport-excel-export").click(function() {
        $('#excelContainer table tbody').html("");
        angular.element($("#babs")).scope().createBabsBeyanReportExcel();
    })
    $("#decreport-txt-export").click(function() {
        $('#excelContainer table tbody').html("");
        angular.element($("#babs")).scope().createBabsBeyanReportText();
    })

    $('#closeMailFeedBacks').click(function() {
        $('#MailFeedBacks').modal('hide');
        angular.element($("#babs")).scope().MailStatRefresh();

    });
    $('.babsclose').click(function() {
        angular.element($("#babs")).scope().RefreshAllJson();
        angular.element($("#babs")).scope().CancelAjaxRequest();
        isbabsbeyanreport = false;
        isbabsreport = false;
        backparam = 'home';
        $('#excelContainer #babs-response-excel tbody').html('');
        $('#excelContainer #babs-report-excel tbody').html('');
        $('#excelContainer #babs-response-detail-excel tbody').html('');
        $('#excelContainer #babs-beyan-report-excel tbody').html('');
        $('#babs-hata1, #babs-hata2 , #babs-hata3 , #babs-hata4').hide();
        muskodMultiple = [];
        muskodMultipleBuffer = [];
        muskodMultipleJson = "";
        satkodMultiple = [];
        satkodMultipleBuffer = [];
        satkodMultipleJson = "";
        vknkodMultiple = [];
        vknkodMultipleBuffer = [];
        vknkodMultipleJson = "";
        odkkodMultiple = [];
        odkkodMultipleBuffer = [];
        odkkodMultipleJson = "";
        blartMultiple = [];
        blartMultipleBuffer = [];
        blartMultipleJson = "";
        bpidMultiple = [];
        bpidMultipleBuffer = [];
        bpidMultipleJson = "";
        muskod = "";
        muskodlast = "";
        satkod = "";
        satkodlast = "";
        vknkod = "";
        vknkodlast = "";
        bpid = '';
        bpidlast = '';
        odkkod = "";
        odkkodlast = "";
        blart = "";
        blartlast = "";

        $('#babs-sparam-multiple-select span').removeClass("multiple-selected");
    });
    $('#closeBabsReportDetail').click(function() {
        $('#babsReportDetail').modal('hide');
    });
    $('.extrebutton').click(function() {
        $('#extrePaylasim').modal('hide');
        $('#faturaPaylasim').modal('hide');

        angular.element($("#babs")).scope().mailProcess();
    });
    /***************
        RECONCILIATION SCREEN
    ***************/
    $('#reconciliation-ok-btn').click(function() {

        var formn = $('#reconciliation-formn').val();
        var guid = $('#reconciliation-guid').val();
        var parnr = $('#reconciliation-parnr').val();
        var seqno = $('#reconciliation-seqno').val();

        $.ajax({
            url: "a005.htm?request=confirm",
            type: "post",
            data: {
                formn: formn,
                guid: guid,
                parnr: parnr,
                seqno: seqno,
                statu: '2',
                reasn: '',
                netwr: ''
            },
            success: function(response) {
                response = response.replace(/\s/g, '');
                if (response == '0') {
                    $('#AcceptModal').modal('show');
                }
            },
            error: function(jqXHR, textStatus, errorThrown) {}
        });
    });

    $('#reconciliation-no-btn').click(function() {

        var formn = $('#reconciliation-formn').val();
        var guid = $('#reconciliation-guid').val();
        var parnr = $('#reconciliation-parnr').val();
        var seqno = $('#reconciliation-seqno').val();
        var reasn = $('#denyReason').val();
        var netwr = $('#denyAmount').val();
        $.ajax({
            url: "a005.htm?request=confirm",
            type: "post",
            data: {
                formn: formn,
                guid: guid,
                parnr: parnr,
                seqno: seqno,
                statu: '3',
                reasn: reasn,
                netwr: netwr
            },
            success: function(response) {
                response = response.replace(/\s/g, '');
                if (response == '0') {
                    $('#DenyModal').modal('hide');
                    $('#AcceptModal').modal('show');
                }
            },
            error: function(jqXHR, textStatus, errorThrown) {}
        });
    });
    $('.reconciliation-response-close-btn').click(function() {
        $('#reconciliation-not-btn').hide('fast');
        $('#reconciliation-ok-btn').hide('fast');
        $('#reconciliation-status').show('fast');
        window.location.reload(true);
    });

    $('#reconciliation-status-btn').click(function() {
        $('#reconciliation-status').hide('fast');
        $('#reconciliation-not-btn').show('fast');
        $('#reconciliation-ok-btn').show('fast');
    });
    $('#contact-mail-send').click(function() {
        var contactMail = $('#ContactMail').val();
        var contactMessage = $('#ContactMessage').val();
        var contactTel = $('#ContactTel').val();
        if (contactMail != '' && contactTel != '' && contactMessage != '') {
            $('#ContactError').hide('fast');
            $.ajax({
                url: "a005.htm?request=errorcontact",
                type: "post",
                data: {
                    contactmail: contactMail,
                    contacttel: contactTel,
                    contactmessage: contactMessage
                },
                success: function(response) {
                    response = response.replace(/\s/g, '');
                    $('#reconciliationContact').modal('hide');
                    if (response == '0') {
                        $('#ContactSuccessModal').modal('show');
                    } else {
                        $('#ContactUnsuccessModal').modal('show');
                    }
                },
                error: function(jqXHR, textStatus, errorThrown) {
                    $('#reconciliationContact').hide('show');
                    $('#ContactUnsuccessModal').modal('show');
                }
            });
        } else {
            $('#ContactError').show('fast');
        }
    });
    $(".denetim-d, .yillik-vend, .yillik-cust , .denetim-k,.denetim-d-rp,.denetim-k-rp,.bm-ba ,.bm-bs, .bm-ba-rs ,.bm-bs-rs ,.bm-ba-rp ,.bm-bs-rp ,.bm-ba-br ,.bm-bs-br ,.bm-cg-sc ,.bm-cg-ik, .bm-cari-d, .bm-cari-k, .bm-cari-d-rp, .bm-cari-k-rp, .bm-cari-d-ex, .bm-cari-k-ex,.grafik-accordion-oran,.grafik-accordion-rakam,.grafik-accordion-detay,.grafik-accordion-coklu").hide();

    $('#babs-accordion ,.bm-ba ,.bm-bs, .bm-ba-rs ,.bm-bs-rs').click(function() {
        $(".bm-ba, .bm-bs, .bm-ba-rs ,.bm-bs-rs").slideToggle("fast", function() {});
        $(".bm-babs-accordion").toggleClass("fa-angle-right").toggleClass("fa-angle-down");
        $("#babs-accordion").toggleClass("main-babs-accordion");

        if ($("#babs-rp-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba-rp, .bm-bs-rp").slideToggle("fast", function() {});
            $(".bm-babs-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#babs-br-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba-br, .bm-bs-br").slideToggle("fast", function() {});
            $(".bm-babs-br-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-br-accordion").removeClass("main-babs-accordion");
        }
                if ($("#yillik-vend-cust").hasClass("main-babs-accordion")) {
            $(".yillik-vend, .yillik-cust").slideToggle("fast", function() {});
            $(".yillik-vend-cust-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#yillik-vend-cust").removeClass("main-babs-accordion");
        }
        if ($("#babs-cg-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cg-ik, .bm-cg-sc").slideToggle("fast", function() {});
            $(".bm-babs-cg-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-cg-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d, .bm-cari-k").slideToggle("fast", function() {});
            $(".bm-cari-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-rp-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d-rp, .bm-cari-k-rp").slideToggle("fast", function() {});
            $(".bm-cari-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-ex-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d-ex, .bm-cari-k-ex").slideToggle("fast", function() {});
            $(".bm-cari-ex-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-ex-accordion").removeClass("main-babs-accordion");
        }
        if ($("#grafik-accordion").hasClass("main-babs-accordion")) {
            $(".grafik-oran, .grafik-rakam").slideToggle("fast", function() {});
            $(".grafik-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#grafik-accordion").removeClass("main-babs-accordion");
        }
        if ($("#denetim-accordion").hasClass("main-babs-accordion")) {
            $(".denetim-d, .denetim-k").slideToggle("fast", function() {});
            $(".denetim-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#denetim-accordion").removeClass("main-babs-accordion");
        }
        if ($("#denetim-rp-accordion").hasClass("main-babs-accordion")) {
            $(".denetim-d-rp, .denetim-k-rp").slideToggle("fast", function() {});
            $(".denetim-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#denetim-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#grafik-accordion").hasClass("main-babs-accordion")) {
            $(".denetim-d-rp, .denetim-k-rp").slideToggle("fast", function() {});
            $(".denetim-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#denetim-rp-accordion").removeClass("main-babs-accordion");
        }
    });
    $('#yillik-vend-cust ,.yillik-cust ,.yillik-vend').click(function() {
        $(".yillik-vend, .yillik-cust").slideToggle("fast", function() {});
        $(".yillik-vend-cust-accordion").toggleClass("fa-angle-right").toggleClass("fa-angle-down");
        $("#yillik-vend-cust").toggleClass("main-babs-accordion");
        if ($("#babs-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba, .bm-bs, .bm-ba-rs ,.bm-bs-rs").slideToggle("fast", function() {});
            $(".bm-babs-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-accordion").removeClass("main-babs-accordion");
        }
        if ($("#babs-br-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba-br, .bm-bs-br").slideToggle("fast", function() {});
            $(".bm-babs-br-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-br-accordion").removeClass("main-babs-accordion");
        }
        if ($("#babs-cg-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cg-ik, .bm-cg-sc").slideToggle("fast", function() {});
            $(".bm-babs-cg-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-cg-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d, .bm-cari-k").slideToggle("fast", function() {});
            $(".bm-cari-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-rp-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d-rp, .bm-cari-k-rp").slideToggle("fast", function() {});
            $(".bm-cari-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-ex-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d-ex, .bm-cari-k-ex").slideToggle("fast", function() {});
            $(".bm-cari-ex-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-ex-accordion").removeClass("main-babs-accordion");
        }
        if ($("#grafik-accordion").hasClass("main-babs-accordion")) {
            $(".grafik-oran, .grafik-rakam").slideToggle("fast", function() {});
            $(".grafik-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#grafik-accordion").removeClass("main-babs-accordion");
        }
        if ($("#denetim-accordion").hasClass("main-babs-accordion")) {
            $(".denetim-d, .denetim-k").slideToggle("fast", function() {});
            $(".denetim-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#denetim-accordion").removeClass("main-babs-accordion");
        }
        if ($("#denetim-rp-accordion").hasClass("main-babs-accordion")) {
            $(".denetim-d-rp, .denetim-k-rp").slideToggle("fast", function() {});
            $(".denetim-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#denetim-rp-accordion").removeClass("main-babs-accordion");
        }
    });
    $('#babs-rp-accordion ,.bm-ba-rp ,.bm-bs-rp').click(function() {
        $(".bm-ba-rp, .bm-bs-rp").slideToggle("fast", function() {});
        $(".bm-babs-rp-accordion").toggleClass("fa-angle-right").toggleClass("fa-angle-down");
        $("#babs-rp-accordion").toggleClass("main-babs-accordion");

        if ($("#babs-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba, .bm-bs, .bm-ba-rs ,.bm-bs-rs").slideToggle("fast", function() {});
            $(".bm-babs-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-accordion").removeClass("main-babs-accordion");
        }
        if ($("#babs-br-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba-br, .bm-bs-br").slideToggle("fast", function() {});
            $(".bm-babs-br-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-br-accordion").removeClass("main-babs-accordion");
        }
        if ($("#babs-cg-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cg-ik, .bm-cg-sc").slideToggle("fast", function() {});
            $(".bm-babs-cg-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-cg-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d, .bm-cari-k").slideToggle("fast", function() {});
            $(".bm-cari-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-rp-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d-rp, .bm-cari-k-rp").slideToggle("fast", function() {});
            $(".bm-cari-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-ex-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d-ex, .bm-cari-k-ex").slideToggle("fast", function() {});
            $(".bm-cari-ex-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-ex-accordion").removeClass("main-babs-accordion");
        }
             if ($("#grafik-accordion").hasClass("main-babs-accordion")) {
            $(".grafik-oran, .grafik-rakam").slideToggle("fast", function() {});
            $(".grafik-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#grafik-accordion").removeClass("main-babs-accordion");
        }
        if ($("#denetim-accordion").hasClass("main-babs-accordion")) {
            $(".denetim-d, .denetim-k").slideToggle("fast", function() {});
            $(".denetim-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#denetim-accordion").removeClass("main-babs-accordion");
        }
        if ($("#denetim-rp-accordion").hasClass("main-babs-accordion")) {
            $(".denetim-d-rp, .denetim-k-rp").slideToggle("fast", function() {});
            $(".denetim-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#denetim-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#grafik-accordion").hasClass("main-babs-accordion")) {
            $(".grafik-accordion-oran, .grafik-accordion-rakam ,.grafik-accordion-detay,.grafik-accordion-coklu").slideToggle("fast", function() {});
            $(".grafik-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#grafik-accordion").removeClass("main-babs-accordion");
        }
    });
    $('#babs-br-accordion ,.bm-ba-br ,.bm-bs-br').click(function() {
        $(".bm-ba-br, .bm-bs-br").slideToggle("fast", function() {});
        $(".bm-babs-br-accordion").toggleClass("fa-angle-right").toggleClass("fa-angle-down");
        $("#babs-br-accordion").toggleClass("main-babs-accordion");

        if ($("#babs-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba, .bm-bs, .bm-ba-rs ,.bm-bs-rs").slideToggle("fast", function() {});
            $(".bm-babs-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-accordion").removeClass("main-babs-accordion");
        }
        if ($("#babs-rp-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba-rp, .bm-bs-rp").slideToggle("fast", function() {});
            $(".bm-babs-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#babs-cg-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cg-ik, .bm-cg-sc").slideToggle("fast", function() {});
            $(".bm-babs-cg-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-cg-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d, .bm-cari-k").slideToggle("fast", function() {});
            $(".bm-cari-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-rp-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d-rp, .bm-cari-k-rp").slideToggle("fast", function() {});
            $(".bm-cari-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-ex-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d-ex, .bm-cari-k-ex").slideToggle("fast", function() {});
            $(".bm-cari-ex-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-ex-accordion").removeClass("main-babs-accordion");
        }
        if ($("#grafik-accordion").hasClass("main-babs-accordion")) {
            $(".grafik-oran, .grafik-rakam").slideToggle("fast", function() {});
            $(".grafik-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#grafik-accordion").removeClass("main-babs-accordion");
        }
        if ($("#denetim-accordion").hasClass("main-babs-accordion")) {
            $(".denetim-d, .denetim-k").slideToggle("fast", function() {});
            $(".denetim-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#denetim-accordion").removeClass("main-babs-accordion");
        }
        if ($("#denetim-rp-accordion").hasClass("main-babs-accordion")) {
            $(".denetim-d-rp, .denetim-k-rp").slideToggle("fast", function() {});
            $(".denetim-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#denetim-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#grafik-accordion").hasClass("main-babs-accordion")) {
            $(".grafik-accordion-oran, .grafik-accordion-rakam ,.grafik-accordion-detay,.grafik-accordion-coklu").slideToggle("fast", function() {});
            $(".grafik-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#grafik-accordion").removeClass("main-babs-accordion");
        }
    });
    $('#babs-cg-accordion ,.bm-cg-ik ,.bm-cg-sc').click(function() {
        $(".bm-cg-ik, .bm-cg-sc").slideToggle("fast", function() {});
        $(".bm-babs-cg-accordion").toggleClass("fa-angle-right").toggleClass("fa-angle-down");
        $("#babs-cg-accordion").toggleClass("main-babs-accordion");

        if ($("#babs-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba, .bm-bs, .bm-ba-rs ,.bm-bs-rs").slideToggle("fast", function() {});
            $(".bm-babs-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-accordion").removeClass("main-babs-accordion");
        }
        if ($("#babs-br-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba-br, .bm-bs-br").slideToggle("fast", function() {});
            $(".bm-babs-br-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-br-accordion").removeClass("main-babs-accordion");
        }
        if ($("#babs-rp-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba-rp, .bm-bs-rp").slideToggle("fast", function() {});
            $(".bm-babs-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d, .bm-cari-k").slideToggle("fast", function() {});
            $(".bm-cari-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-rp-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d-rp, .bm-cari-k-rp").slideToggle("fast", function() {});
            $(".bm-cari-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-ex-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d-ex, .bm-cari-k-ex").slideToggle("fast", function() {});
            $(".bm-cari-ex-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-ex-accordion").removeClass("main-babs-accordion");
        }
        if ($("#grafik-accordion").hasClass("main-babs-accordion")) {
            $(".grafik-oran, .grafik-rakam").slideToggle("fast", function() {});
            $(".grafik-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#grafik-accordion").removeClass("main-babs-accordion");
        }
        if ($("#denetim-accordion").hasClass("main-babs-accordion")) {
            $(".denetim-d, .denetim-k").slideToggle("fast", function() {});
            $(".denetim-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#denetim-accordion").removeClass("main-babs-accordion");
        }
        if ($("#denetim-rp-accordion").hasClass("main-babs-accordion")) {
            $(".denetim-d-rp, .denetim-k-rp").slideToggle("fast", function() {});
            $(".denetim-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#denetim-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#grafik-accordion").hasClass("main-babs-accordion")) {
            $(".grafik-accordion-oran, .grafik-accordion-rakam ,.grafik-accordion-detay,.grafik-accordion-coklu").slideToggle("fast", function() {});
            $(".grafik-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#grafik-accordion").removeClass("main-babs-accordion");
        }
        if ($("#yillik-vend-cust").hasClass("main-babs-accordion")) {
            $(".yillik-vendt, .yillik-cust").slideToggle("fast", function() {});
            $(".yillik-vend-cust-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#yillik-vend-cust").removeClass("main-babs-accordion");
        }
    });
    $('#cari-accordion ,.bm-cari-d ,.bm-cari-k').click(function() {
        $(".bm-cari-d, .bm-cari-k").slideToggle("fast", function() {});
        $(".bm-cari-accordion").toggleClass("fa-angle-right").toggleClass("fa-angle-down");
        $("#cari-accordion").toggleClass("main-babs-accordion");

        if ($("#babs-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba, .bm-bs, .bm-ba-rs ,.bm-bs-rs").slideToggle("fast", function() {});
            $(".bm-babs-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-accordion").removeClass("main-babs-accordion");
        }
        if ($("#babs-br-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba-br, .bm-bs-br").slideToggle("fast", function() {});
            $(".bm-babs-br-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-br-accordion").removeClass("main-babs-accordion");
        }
        if ($("#babs-rp-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba-rp, .bm-bs-rp").slideToggle("fast", function() {});
            $(".bm-babs-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#babs-cg-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cg-ik, .bm-cg-sc").slideToggle("fast", function() {});
            $(".bm-babs-cg-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-cg-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-rp-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d-rp, .bm-cari-k-rp").slideToggle("fast", function() {});
            $(".bm-cari-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-ex-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d-ex, .bm-cari-k-ex").slideToggle("fast", function() {});
            $(".bm-cari-ex-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-ex-accordion").removeClass("main-babs-accordion");
        }
        if ($("#denetim-accordion").hasClass("main-babs-accordion")) {
            $(".denetim-d, .denetim-k").slideToggle("fast", function() {});
            $(".denetim-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#denetim-accordion").removeClass("main-babs-accordion");
        }
        if ($("#denetim-rp-accordion").hasClass("main-babs-accordion")) {
            $(".denetim-d-rp, .denetim-k-rp").slideToggle("fast", function() {});
            $(".denetim-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#denetim-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#grafik-accordion").hasClass("main-babs-accordion")) {
            $(".grafik-accordion-oran, .grafik-accordion-rakam ,.grafik-accordion-detay,.grafik-accordion-coklu").slideToggle("fast", function() {});
            $(".grafik-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#grafik-accordion").removeClass("main-babs-accordion");
        }
        if ($("#yillik-vend-cust").hasClass("main-babs-accordion")) {
            $(".yillik-vendt, .yillik-cust").slideToggle("fast", function() {});
            $(".yillik-vend-cust-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#yillik-vend-cust").removeClass("main-babs-accordion");
        }
    });
    $('#cari-rp-accordion, .bm-cari-k-rp, .bm-cari-d-rp').click(function() {
        $(".bm-cari-d-rp, .bm-cari-k-rp").slideToggle("fast", function() {});
        $(".bm-cari-rp-accordion").toggleClass("fa-angle-right").toggleClass("fa-angle-down");
        $("#cari-rp-accordion").toggleClass("main-babs-accordion");
        if ($("#babs-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba, .bm-bs, .bm-ba-rs ,.bm-bs-rs").slideToggle("fast", function() {});
            $(".bm-babs-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-accordion").removeClass("main-babs-accordion");
        }
        if ($("#babs-br-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba-br, .bm-bs-br").slideToggle("fast", function() {});
            $(".bm-babs-br-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-br-accordion").removeClass("main-babs-accordion");
        }
        if ($("#babs-rp-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba-rp, .bm-bs-rp").slideToggle("fast", function() {});
            $(".bm-babs-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#babs-cg-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cg-ik, .bm-cg-sc").slideToggle("fast", function() {});
            $(".bm-babs-cg-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-cg-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d, .bm-cari-k").slideToggle("fast", function() {});
            $(".bm-cari-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-ex-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d-ex, .bm-cari-k-ex").slideToggle("fast", function() {});
            $(".bm-cari-ex-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-ex-accordion").removeClass("main-babs-accordion");
        }
        if ($("#denetim-accordion").hasClass("main-babs-accordion")) {
            $(".denetim-d, .denetim-k").slideToggle("fast", function() {});
            $(".denetim-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#denetim-accordion").removeClass("main-babs-accordion");
        }
        if ($("#denetim-rp-accordion").hasClass("main-babs-accordion")) {
            $(".denetim-d-rp, .denetim-k-rp").slideToggle("fast", function() {});
            $(".denetim-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#denetim-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#grafik-accordion").hasClass("main-babs-accordion")) {
            $(".grafik-accordion-oran, .grafik-accordion-rakam ,.grafik-accordion-detay,.grafik-accordion-coklu").slideToggle("fast", function() {});
            $(".grafik-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#grafik-accordion").removeClass("main-babs-accordion");
        }
        if ($("#yillik-vend-cust").hasClass("main-babs-accordion")) {
            $(".yillik-vendt, .yillik-cust").slideToggle("fast", function() {});
            $(".yillik-vend-cust-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#yillik-vend-cust").removeClass("main-babs-accordion");
        }
    });
    $('#cari-ex-accordion, .bm-cari-k-ex, .bm-cari-d-ex').click(function() {
        $(".bm-cari-d-ex, .bm-cari-k-ex").slideToggle("fast", function() {});
        $(".bm-cari-ex-accordion").toggleClass("fa-angle-right").toggleClass("fa-angle-down");
        $("#cari-ex-accordion").toggleClass("main-babs-accordion");

        if ($("#babs-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba, .bm-bs, .bm-ba-rs ,.bm-bs-rs").slideToggle("fast", function() {});
            $(".bm-babs-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-accordion").removeClass("main-babs-accordion");
        }
        if ($("#babs-br-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba-br, .bm-bs-br").slideToggle("fast", function() {});
            $(".bm-babs-br-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-br-accordion").removeClass("main-babs-accordion");
        }
        if ($("#babs-rp-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba-rp, .bm-bs-rp").slideToggle("fast", function() {});
            $(".bm-babs-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#babs-cg-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cg-ik, .bm-cg-sc").slideToggle("fast", function() {});
            $(".bm-babs-cg-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-cg-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d, .bm-cari-k").slideToggle("fast", function() {});
            $(".bm-cari-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-rp-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d-rp, .bm-cari-k-rp").slideToggle("fast", function() {});
            $(".bm-cari-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#grafik-accordion").hasClass("main-babs-accordion")) {
            $(".grafik-accordion-oran, .grafik-accordion-rakam,.grafik-accordion-detay,.grafik-accordion-coklu ").slideToggle("fast", function() {});
            $(".grafik-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#grafik-accordion").removeClass("main-babs-accordion");
        }
        if ($("#denetim-accordion").hasClass("main-babs-accordion")) {
            $(".denetim-d, .denetim-k").slideToggle("fast", function() {});
            $(".denetim-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#denetim-accordion").removeClass("main-babs-accordion");
        }
        if ($("#denetim-rp-accordion").hasClass("main-babs-accordion")) {
            $(".denetim-d-rp, .denetim-k-rp").slideToggle("fast", function() {});
            $(".denetim-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#denetim-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#yillik-vend-cust").hasClass("main-babs-accordion")) {
            $(".yillik-vendt, .yillik-cust").slideToggle("fast", function() {});
            $(".yillik-vend-cust-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#yillik-vend-cust").removeClass("main-babs-accordion");
        }

    });
    $('#grafik-accordion, .grafik-accordion-oran, .grafik-accordion-rakam ,.grafik-accordion-detay,.grafik-accordion-coklu').click(function() {
        $(".grafik-accordion-rakam, .grafik-accordion-oran ,.grafik-accordion-detay,.grafik-accordion-coklu").slideToggle("fast", function() {});
        $(".grafik-accordion").toggleClass("fa-angle-right").toggleClass("fa-angle-down");
        $("#grafik-accordion").toggleClass("main-babs-accordion");

        if ($("#babs-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba, .bm-bs, .bm-ba-rs ,.bm-bs-rs").slideToggle("fast", function() {});
            $(".bm-babs-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-accordion").removeClass("main-babs-accordion");
        }
        if ($("#babs-br-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba-br, .bm-bs-br").slideToggle("fast", function() {});
            $(".bm-babs-br-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-br-accordion").removeClass("main-babs-accordion");
        }
        if ($("#babs-rp-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba-rp, .bm-bs-rp").slideToggle("fast", function() {});
            $(".bm-babs-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#babs-cg-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cg-ik, .bm-cg-sc").slideToggle("fast", function() {});
            $(".bm-babs-cg-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-cg-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d, .bm-cari-k").slideToggle("fast", function() {});
            $(".bm-cari-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-rp-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d-rp, .bm-cari-k-rp").slideToggle("fast", function() {});
            $(".bm-cari-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-ex-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d-ex, .bm-cari-k-ex").slideToggle("fast", function() {});
            $(".bm-cari-ex-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-ex-accordion").removeClass("main-babs-accordion");
        }
        if ($("#denetim-accordion").hasClass("main-babs-accordion")) {
            $(".denetim-d, .denetim-k").slideToggle("fast", function() {});
            $(".denetim-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#denetim-accordion").removeClass("main-babs-accordion");
        }
        if ($("#denetim-rp-accordion").hasClass("main-babs-accordion")) {
            $(".denetim-d-rp, .denetim-k-rp").slideToggle("fast", function() {});
            $(".denetim-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#denetim-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#yillik-vend-cust").hasClass("main-babs-accordion")) {
            $(".yillik-vendt, .yillik-cust").slideToggle("fast", function() {});
            $(".yillik-vend-cust-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#yillik-vend-cust").removeClass("main-babs-accordion");
        }

    });
    $('#denetim-rp-accordion, .denetim-d-rp,.denetim-k-rp').click(function() {
        $(".denetim-d-rp,.denetim-k-rp").slideToggle("fast", function() {});
        $(".denetim-rp-accordion").toggleClass("fa-angle-right").toggleClass("fa-angle-down");
        $("#denetim-rp-accordion").toggleClass("main-babs-accordion");

        if ($("#babs-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba, .bm-bs, .bm-ba-rs ,.bm-bs-rs").slideToggle("fast", function() {});
            $(".bm-babs-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-accordion").removeClass("main-babs-accordion");
        }
        if ($("#babs-br-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba-br, .bm-bs-br").slideToggle("fast", function() {});
            $(".bm-babs-br-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-br-accordion").removeClass("main-babs-accordion");
        }
        if ($("#babs-rp-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba-rp, .bm-bs-rp").slideToggle("fast", function() {});
            $(".bm-babs-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#babs-cg-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cg-ik, .bm-cg-sc").slideToggle("fast", function() {});
            $(".bm-babs-cg-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-cg-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d, .bm-cari-k").slideToggle("fast", function() {});
            $(".bm-cari-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-rp-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d-rp, .bm-cari-k-rp").slideToggle("fast", function() {});
            $(".bm-cari-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-ex-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d-ex, .bm-cari-k-ex").slideToggle("fast", function() {});
            $(".bm-cari-ex-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-ex-accordion").removeClass("main-babs-accordion");
        }
        if ($("#denetim-accordion").hasClass("main-babs-accordion")) {
            $(".denetim-d, .denetim-k").slideToggle("fast", function() {});
            $(".denetim-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#denetim-accordion").removeClass("main-babs-accordion");
        }
        if ($("#grafik-accordion").hasClass("main-babs-accordion")) {
            $(".grafik-accordion-oran, .grafik-accordion-rakam ,.grafik-accordion-detay,.grafik-accordion-coklu").slideToggle("fast", function() {});
            $(".grafik-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#grafik-accordion").removeClass("main-babs-accordion");
        }
        if ($("#yillik-vend-cust").hasClass("main-babs-accordion")) {
            $(".yillik-vendt, .yillik-cust").slideToggle("fast", function() {});
            $(".yillik-vend-cust-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#yillik-vend-cust").removeClass("main-babs-accordion");
        }
    });
    $('#denetim-accordion,.denetim-d, .denetim-k').click(function() {
        $(".denetim-d, .denetim-k ").slideToggle("fast", function() {});
        $(".denetim-accordion").toggleClass("fa-angle-right").toggleClass("fa-angle-down");
        $("#denetim-accordion").toggleClass("main-babs-accordion");

        if ($("#babs-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba, .bm-bs, .bm-ba-rs ,.bm-bs-rs").slideToggle("fast", function() {});
            $(".bm-babs-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-accordion").removeClass("main-babs-accordion");
        }
        if ($("#babs-br-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba-br, .bm-bs-br").slideToggle("fast", function() {});
            $(".bm-babs-br-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-br-accordion").removeClass("main-babs-accordion");
        }
        if ($("#babs-rp-accordion").hasClass("main-babs-accordion")) {
            $(".bm-ba-rp, .bm-bs-rp").slideToggle("fast", function() {});
            $(".bm-babs-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#babs-cg-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cg-ik, .bm-cg-sc").slideToggle("fast", function() {});
            $(".bm-babs-cg-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#babs-cg-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d, .bm-cari-k").slideToggle("fast", function() {});
            $(".bm-cari-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-rp-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d-rp, .bm-cari-k-rp").slideToggle("fast", function() {});
            $(".bm-cari-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#cari-ex-accordion").hasClass("main-babs-accordion")) {
            $(".bm-cari-d-ex, .bm-cari-k-ex").slideToggle("fast", function() {});
            $(".bm-cari-ex-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#cari-ex-accordion").removeClass("main-babs-accordion");
        }
        if ($("#grafik-accordion").hasClass("main-babs-accordion")) {
            $(".grafik-accordion-oran, .grafik-accordion-rakam ,.grafik-accordion-detay,.grafik-accordion-coklu").slideToggle("fast", function() {});
            $(".grafik-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#grafik-accordion").removeClass("main-babs-accordion");
        }
        if ($("#denetim-rp-accordion").hasClass("main-babs-accordion")) {
            $(".denetim-d-rp, .denetim-k-rp").slideToggle("fast", function() {});
            $(".denetim-rp-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#denetim-rp-accordion").removeClass("main-babs-accordion");
        }
        if ($("#yillik-vend-cust").hasClass("main-babs-accordion")) {
            $(".yillik-vendt, .yillik-cust").slideToggle("fast", function() {});
            $(".yillik-vend-cust-accordion").addClass("fa-angle-right").removeClass("fa-angle-down");
            $("#yillik-vend-cust").removeClass("main-babs-accordion");
        }

    });
});
function date0(dt, type) {
    if (type == 'M') {
        dt++;
    }
    if (dt < 10) {
        dt = "0" + dt;
    }
    return dt;
}
function mail_okey(mail) {
    var sonuc = 0;
    var atpos = mail.indexOf("@");
    var dotpos = mail.lastIndexOf(".");
    if (atpos < 1 || dotpos < atpos + 2 || dotpos + 2 >= mail.length) {
        var sonuc = 0;
    } else {
        var sonuc = 1;
    }

    return sonuc;
}
function mailStart() {
    $('#ekstremailbasari').hide();
    $('#ekstremailhata').hide();
    extreMailList = [];
    document.getElementById("mail_extre_list").innerHTML = "";
    for (var i = 0; i < extreMailListStart.length; i++) {
        MultipleAddMail(extreMailListStart[i]);
    }
    var x = document.getElementById("gjahrtext").innerText;
    if (x == "") {
        var dt = new Date();
        var day = date0(dt.getDate(), "");
        var month = date0(dt.getMonth(), "M");
        maildate = "01.01.1900 - " + day + "." + month + "." + dt.getFullYear();
    } else {
        x = x.replace('(', '')
        x = x.replace(')', '')
        x = x.replace(' ', '')
        maildate = x;
    }
    for (var i in muskodMultiple) {
        muskodMultipleJson += muskodMultiple[i] + ",";
    }
    for (var i in satkodMultiple) {
        satkodMultipleJson += satkodMultiple[i] + ",";
    }
    for (var i in vknkodMultiple) {
        vknkodMultipleJson += vknkodMultiple[i] + ",";
    }
    for (var i in odkkodMultiple) {
        odkkodMultipleJson += odkkodMultiple[i] + ",";
    }
    for (var i in blartMultiple) {
        blartMultipleJson += blartMultiple[i] + ",";
    }
    angular.element($("#babs")).scope().butxtRequest();
    if (dork == "k") {
        angular.element($("#babs")).scope().dork = angular.element($("#babs")).scope().sdil[57];
    } else {
        angular.element($("#babs")).scope().dork = angular.element($("#babs")).scope().sdil[58];
    }
    angular.element($("#babs")).scope().resfreshReportDetail();
    if (!isNotEmpty(angular.element($("#babs")).scope().exselectedWaers)) {
        angular.element($("#babs")).scope().crexnetwr = false;
        angular.element($("#babs")).scope().crexnetwrcase = false;
    } else {
        angular.element($("#babs")).scope().crexnetwr = true;
        angular.element($("#babs")).scope().crexnetwrcase = true;
    }
    var collectiveVkn = "";
    if ($('#collectiveVkn').is(":checked")) {
        collectiveVkn = "X";
    }
    var ekstrelink = ekstreadresi + "?request=cariextrerequestpy" +
        "&dork=" + dork +
        "&muskod=" + muskod +
        "&satkod=" + satkod +
        "&sirkod=" + angular.element($("#babs")).scope().selectedBukrs +
        "&antar=" + angular.element($("#babs")).scope().exselectedBudat +
        "&antar2=" + angular.element($("#babs")).scope().exselectedBudat2 +
        "&waers=" + angular.element($("#babs")).scope().exselectedWaers +
        "&odkkod=" + angular.element($("#babs")).scope().odkkod +
        "&odkkodlast=" + angular.element($("#babs")).scope().odkkodlast +
        "&odkkodMultiple=" + odkkodMultipleJson +
        "&blart=" + angular.element($("#babs")).scope().blart +
        "&blartlast=" + angular.element($("#babs")).scope().blartlast +
        "&blartMultiple=" + blartMultipleJson +
        "&umskzcase=" + angular.element($("#babs")).scope().selectedOdkRange +
        "&blartcase=" + angular.element($("#babs")).scope().selectedBlartRange +
        "&extretransfered=" + angular.element($("#babs")).scope().extretransChbox +
        "&sitems=" + sitems +
        "&oitems=" + oitems +
        "&satitems=" + satitems +
        "&musitems=" + musitems +
        "&vkncol=" + collectiveVkn +
        "&gsber=" + angular.element($("#babs")).scope().selectedWorkAreaVal;
    var mailbodytext = "<br>Sayın ilgili,<br><br>" + maildate + " tarihli ekstreniz ektedir.Aşağıdaki linkten ekstrenizi indirebilirsiniz.<br><br>" + "<a href='" + ekstrelink + "'> Ekstre İndirebilirsiniz.</a><br><br>" + "Saygılarımızla,<br>" + angular.element($("#babs")).scope().selectedButxt;

    if (angular.element($("#babs")).scope().userspras != 'TR') {
        var mailbodytext = "<br>Dear relevant,<br><br>" + maildate + " dated statement is attached. You can download your statement from the link below.<br><br>" + "<a href='" + statementlink + "' > You Can Download Extract.</a><br><br>" + "Sincerely,<br>" + angular.element($("#babs")).scope().selectedButxt;
    }
    document.getElementById("mailbody").innerHTML = "";
    document.getElementById("mailbody").innerHTML = mailbodytext;
    var mailbodytext = "<br>Sayın ilgili,<br><br>" + maildate + " tarihli ekstreniz ektedir.<br><br>Saygılarımızla,<br>" + angular.element($("#babs")).scope().sDefineButxt;
    $("#mailbody").val(mailbodytext.replace(/<br\s?\/?>/g, "\n"));

    if (angular.element($("#babs")).scope().userspras != 'TR') {
        var mailbodytext = "<br>Dear relevant,<br><br>" + maildate + " dated statement is attached.<br><br>Sincerely,<br>" + angular.element($("#babs")).scope().sDefineButxt;
        $("#mailbody").val(mailbodytext.replace(/<br\s?\/?>/g, "\n"));
    }
}