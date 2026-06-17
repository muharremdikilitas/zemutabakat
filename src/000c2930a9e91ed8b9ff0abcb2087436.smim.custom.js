function downloadTableToExcel(tablename, excelname) {
    var blob = new Blob([document.getElementById(tablename).innerHTML], {
        type: "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet;charset=utf-8"
    });
    excelname = excelname + '.xls';
    saveAs(blob, excelname);
}
var elementredcevap = "";
var extrefieldplacevariant = [];

var isMailSend = false;
var tableToExcel = (function () {
    var uri = 'data:application/vnd.ms-excel;base64,',
        template = '<html xmlns:o="urn:schemas-microsoft-com:office:office" xmlns:x="urn:schemas-microsoft-com:office:excel" xmlns="http://www.w3.org/TR/REC-html40"><head><!--[if gte mso 9]><xml><x:ExcelWorkbook><x:ExcelWorksheets><x:ExcelWorksheet><x:Name>{worksheet}</x:Name><x:WorksheetOptions><x:DisplayGridlines/></x:WorksheetOptions></x:ExcelWorksheet></x:ExcelWorksheets></x:ExcelWorkbook></xml><![endif]--><meta http-equiv="content-type" content="text/plain; charset=UTF-8"/></head><body><table>{table}</table></body></html>',
        base64 = function (s) { return window.btoa(unescape(encodeURIComponent(s))) },
        format = function (s, c) { return s.replace(/{(\w+)}/g, function (m, p) { return c[p]; }) }
    return function (table, name) {
        if (!isNotEmpty(carinameforexcel)) {
            carinameforexcel = name;
        }
        if (!table.nodeType) table = document.getElementById(table)
        var ctx = { worksheet: carinameforexcel || 'Worksheet', table: table.innerHTML }
        //window.location.href = uri + base64(format(template, ctx))
        var downloadName = carinameforexcel;
        var link = document.createElement("a");
        link.download = downloadName + ".xls";
        link.href = uri + base64(format(template, ctx));
        link.click();
    }
})()

function paraFormat(para,format) {
	if(format == ','){
		para = para.replace(/\./g, "#");
		para = para.replace(/\,/g, ".");
		para = para.replace(/\#/g, ",");
	}else if(format == '.'){
		para = para.replace(/\,/g, "#");
		para = para.replace(/\./g, ",");
		para = para.replace(/\#/g, ".");
	}
	return para;
	
}	
	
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

function isNotEmpty(val) {
    return (val === undefined || val == null || val.length <= 0) ? false : true;
}

var oldreccount = 0;
var filebase64format = "";
var filebase64name1 = "";
var filebase64type = "";
var whichmodal = "";

var excelextre = [];
var cariextreresponse;
var cariextreresponsenotfounds = [];
var cariexcelresponsenotfounds = [];
var cariextreresponsehaveerror = [];
var cariextrecompared = [];
var excelextre2 = [];
var carinameforexcel = "";
var gv_attcount = 0;
var babs_eski_para = "";
function loadImageFileAsURL() {
    var filesSelected = document.getElementById("inputFileToLoad").files;
    var thefile = document.getElementById('inputFileToLoad');
    filebase64name1 = thefile.value;

    if (filesSelected.length > 0) {
        var fileToLoad = filesSelected[0];
        var fileReader = new FileReader();
        fileReader.onload = function (fileLoadedEvent) {
            filebase64format = fileLoadedEvent.target.result;
        };
        fileReader.readAsDataURL(fileToLoad);
    }
}

function escape(str) {
    return str.replace(/[\"]/g, ' ').replace(/[\\]/g, ' ').replace(/[\/]/g, ' ').replace(/[\b]/g, ' ').replace(/[\f]/g, ' ').replace(/[\n]/g, ' ').replace(/[\r]/g, ' ').replace(/[\t]/g, ' ');
}

function convertCharCode(str) {
    return str.replace(/\İ/g, '&#304;').replace(/\ı/g, '&#305;').replace(/\Ö/g, '&#214;').replace(/\ö/g, '&#246;').replace(/\Ü/g, '&#220;').replace(/\ü/g, '&#252;').replace(/\Ç/g, '&#199;').replace(/\ç/g, '&#231;').replace(/\Ğ/g, '&#286;').replace(/\ğ/g, '&#287;').replace(/\Ş/g, '&#350;').replace(/\ş/g, '&#351;').replace(/\₤/g, '&#8356;');
}

angular.module('RecApp', ['angularUtils.directives.dirPagination'])
    .controller('RecController', ['$scope', '$http', '$q', '$filter', '$sce', function ($scope, $http, $q, $filter, $sce) {
        $scope.trustAsHtml = function (html) {
            return $sce.trustAsHtml(html);
        }
        var canceller = $q.defer();
        $scope.CancelAjaxRequest = function () {
            canceller.resolve();
            canceller = $q.defer();
        }
        $scope.denetim_row = [];
        $scope.formn = '';
        $scope.guid = '';
        $scope.parnr = '';
        $scope.seqno = '';
        $scope.oldperiodrecs = '';
        $scope.oldrecmessage = '';
        $scope.dtsortType = 'wntam';
        $scope.dtsortReverse = false;
        $scope.dtsearchFish = '';
        $scope.dtlastChecked = $scope.dtsortType;
        $scope.dtresponsePageSize = 100;
        $scope.dtbabsSearchCurrPage = 1;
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
        $scope.filebase64format = "";
        $scope.excelcontent = "";
        $scope.cariextrenotfounds = "";
        $scope.excelextrenotfounds = "";
        $scope.cariextreerrors = "";
        $scope.excelextreerrors = "";
        $scope.compareclass = "extrecompared";
        $scope.assignedNumberVal = '';
        $scope.ifcompared = false;
        $scope.iferror = false;
        $scope.cariCode = "1";
        $scope.crexnetwrcase = true;
        $scope.clearForm = function () {
            $scope.exselectedBudat = "";
            if ($("#exbudat2").parent().parent()[0].style.cssText == "") {
                $scope.exselectedBudat2 = "";
            }
            $scope.exselectedWaers = "";
            $('#xlf').val("");
            $('#out').empty();
        }

        $scope.extreCompare = function () {
            $scope.excelcontent = $('#out').html();
        }
        $scope.getvariant = function () {
            $('#varyanbas').hide();
            $http({
                url: 'a005.htm?request=getvariant',
                method: "POST",
                data: $.param({
                    'formn': $scope.formn
                }),
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                timeout: canceller.promise
            }).then(function (response) {
                extrefieldplacevariant = response.data;
                $('.stackDrop2 .card').each(function (index) {
                    if (isNotEmpty(excelheader[index])) {
                        var alankontrol = "";
                        for (var i = 0; i < extrefieldplacevariant.length; i++) {
                            if (extrefieldplacevariant[i] == index.toString()) {
                                alankontrol = 'X';
                            }
                        }
                        element = "<span id='" + index + "'>" + excelheader[index] + "</span>";
                        $(this).html(element).show();
                    }
                });
                $('.stackDrop2 .card').each(function (index) {
                    if ($(this).html() == '') {
                        $(this).hide();
                    }
                });
                //alan ekleme
                var elementyer = 0;
                $('.stackDrop2 .card').each(function (index) {
                    var elementtasinacak = "";

                    for (var i = 0; i < extrefieldplacevariant.length; i++) {
                        if (extrefieldplacevariant[i] == index.toString()) {
                            elementtasinacak = $(this);
                            elementtasinacak.draggable();
                            $('.stackDrop1 .acceptcard').each(function (indexxx) {
                                if (i == indexxx) {
                                    //$(this).droppable();
                                    //if(shouldiadd($(this))) {
                                    $(this).append(elementtasinacak);
                                    $(this).css('backgroundColor', '#fff');
                                    elementyer = elementyer + 1;
                                    //}
                                }
                            });
                        }
                    }
                });

                if (elementyer == 5) {
                    $('#extrecomparenow').show('fast');
                } else {
                    $('#extrecomparenow').hide('fast');
                }

            }, function (response) { }).catch(function (response) {
                console.error('Error :', response.status, response.data);
            });
        }
        $scope.delvariant = function () {

            $http({
                url: 'a005.htm?request=delvariant',
                method: "POST",
                data: $.param({
                    'formn': $scope.formn
                }),
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                timeout: canceller.promise
            }).then(function (response) {

                $('#varyanbas').show();

            }, function (response) { }).catch(function (response) {
                console.error('Error :', response.status, response.data);
            });
        }
        $scope.addvariant = function () {
            var extrefieldplaceaddvariant = [];
            $('.acceptcard .card').each(function (index) {
                extrefieldplaceaddvariant[index] = $(this).find('span').attr('id');
            });

            $http({
                url: 'a005.htm?request=addvariant',
                method: "POST",
                data: $.param({
                    'formn': $scope.formn,
                    'col1': extrefieldplaceaddvariant[0],
                    'col2': extrefieldplaceaddvariant[1],
                    'col3': extrefieldplaceaddvariant[2],
                    'col4': extrefieldplaceaddvariant[3],
                    'col5': extrefieldplaceaddvariant[4]
                }),
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                timeout: canceller.promise
            }).then(function (response) {
                $('#varyanbas').show();
            }, function (response) { }).catch(function (response) {
                console.error('Error :', response.status, response.data);
            });
        }
        $('.acceptcard .card').each(function (index) {
            extrefieldplace[index] = $(this).find('span').attr('id');
        });
        $scope.denetimadd = function () {
            var hata = 0;
            for (var x in $scope.denetim_row) {
                if ($scope.denetim_row[x].tip_k == '' || $scope.denetim_row[x].tip_v == '' || $scope.denetim_row[x].ba_k == '' || $scope.denetim_row[x].ba_v == '' || $scope.denetim_row[x].pb == '' || $scope.denetim_row[x].tutar == '') {
                    hata = 1;
                }
            }
            if (hata == 0) {
                var item = {
                    tip_k: '',
                    tip_v: '',
                    ba_k: '',
                    ba_v: '',
                    tutar: '',
                    pb: ''
                }
                $scope.denetim_row.push(item);
                $('#denetimhata').hide();
            } else {
                $('#denetimhata').show();
            }
        }

        $scope.denetimdel = function (index) {
            $scope.denetim_row.splice(index, 1);
        }
        $scope.denetimindex = "";
        $scope.denetimtext = "";
        $scope.denetimpro = "";
        $scope.denetimval = "";
        $scope.denetim_muk_hata = "";

        $('#denetim_kapat').click(function () {
            $scope.$apply(function () {
                $scope.denetim_row.splice($scope.denetimindex, 1);
            });
        });

        $('#denetim_evet').click(function () {
            $scope.$apply(function () {
                switch ($scope.denetimpro) {
                    case '1':
                        $scope.denetim_row[$scope.denetimindex].tip_k = $scope.denetimtext;
                        $scope.denetim_row[$scope.denetimindex].tip_v = $scope.denetimval;
                        break;
                    case '4':
                        $scope.denetim_row[$scope.denetimindex].pb = $scope.denetimval;
                        break;
                }
            });
        });

        $scope.denetim_adrow_item = function (pro, val, index) {
            $scope.denetimindex = index;
            $scope.denetimpro = pro;
            $scope.denetimval = val;
            $scope.denetim_muk_hata = "";
            switch (pro) {
                case '1':

                    var txt = "";
                    if (val == 'M') {
                        txt = 'Müşteri';
                        if (spras != 'T') {
                            txt = 'Customer';
                        }
                    } else if (val == 'S') {
                        txt = 'Satıcı';
                        if (spras != 'T') {
                            txt = 'Vendor';
                        }
                    } else {
                        txt = 'Teminat';
                        if (spras != 'T') {
                            txt = 'Guarantee';
                        }
                    }
                    $scope.denetimtext = txt;
                    var denetim_hata_modal = "";

                    for (var iii = 0; $scope.denetim_row.length > iii; iii++) {
                        if ($scope.denetim_row[iii].tip_v == val && $scope.denetim_row[index].pb == $scope.denetim_row[iii].pb && iii != index) {
                            $scope.denetim_muk_hata = 'X';
                        }
                    }

                    if ($scope.denetim_muk_hata == 'X') {
                        $("#denetim_uyari").modal();
                    } else {
                        for (var ii = 0; denetimlist.length > ii; ii++) {

                            if (val == denetimlist[ii].tip && $scope.denetim_row[index].pb == denetimlist[ii].para && ii != index) {
                                denetim_hata_modal = 'X';
                                $scope.denetim_muk_hata = "";
                            }

                        }
                        if (denetim_hata_modal == 'X') {
                            $("#denetim_uyari").modal();
                        } else {
                            $scope.denetim_row[index].tip_k = txt;
                            $scope.denetim_row[index].tip_v = val;
                        }
                    }
                    break;
                case '2':
                    var txt = "";
                    if (val == 'B') {
                        txt = 'Borç';
                        if (spras != 'T') {
                            txt = 'Debit';
                        }
                    } else if (val == 'A') {
                        txt = 'Alacak';
                        if (spras != 'T') {
                            txt = '';
                        }
                    }
                    $scope.denetim_row[index].ba_k = txt;
                    $scope.denetim_row[index].ba_v = val;
                    break;
                case '4':

                    var denetim_hata_modal = "";
                    for (var iii = 0; $scope.denetim_row.length > iii; iii++) {
                        if ($scope.denetim_row[iii].tip_v == $scope.denetim_row[index].tip_v && val == $scope.denetim_row[iii].pb && iii != index) {
                            $scope.denetim_muk_hata = 'X';
                        }
                    }
                    if ($scope.denetim_muk_hata == 'X') {
                        $("#denetim_uyari").modal();
                    } else {
                        for (var ii = 0; denetimlist.length > ii; ii++) {
                            if ($scope.denetim_row[index].tip_v == denetimlist[ii].tip && val == denetimlist[ii].para) {
                                denetim_hata_modal = 'X';
                            }
                        }
                        if (denetim_hata_modal != 'X') {
                            $("#denetim_uyari").modal();
                        } else {
                            $scope.denetim_row[index].pb = val;
                        }
                    }
                    break;
            }
        }

        $scope.dtchecking = function () {

            if ($scope.dtlastChecked == $scope.dtsortType) {
                $scope.dtsortReverse = !$scope.dtsortReverse;
            } else {
                $scope.dtsortReverse = false;
            }
            $scope.dtlastChecked = $scope.dtsortType;
        }

        $scope.crdtchecking = function () {

            if ($scope.crdtlastChecked == $scope.crdtsortType) {
                $scope.crdtsortReverse = !$scope.crdtsortReverse;
            } else {
                $scope.crdtsortReverse = false;
            }
            $scope.crdtlastChecked = $scope.crdtsortType;
        }

        $scope.oldPeriodRec = function () {
            $('.full-oldrec-table-container').hide();
            $('.popover').hide();
            $scope.oldrecmessage = '';
            oldreccount = 0;
            $http({
                url: 'a005.htm?request=oldPeriodRec',
                method: "POST",
                data: $.param({ 'formn': $scope.formn, 'guid': $scope.guid, 'parnr': $scope.parnr, 'seqno': $scope.seqno }),
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                timeout: canceller.promise
            }).then(function (response) {
                var responsedata = String(response.data).replace(/\s/g, '');
                if (responsedata == '') {
                    $scope.oldrecmessage = 'Geçmiş Dönemlerde Bu Sistem Üzerinden Herhangi Bir Mutabakat Yapılmamıştır.'
                    if (spras != 'T') { $scope.oldrecmessage = 'In the past, no reconciliation has been made on this system.' }

                    $('.full-oldrec-table-container').hide();
                    oldreccount = 0;
                } else {
                    $('#oldrecsModalDialog').addClass("modal-large");
                    $('.full-oldrec-table-container').show();
                    $scope.oldperiodrecs = response.data;
                    $scope.oldrecmessage = '';
                    oldreccount = $scope.oldperiodrecs.length;
                    if (oldreccount > 9) {
                        $scope.setNewSize('.oldrecModalBody', 350, '.oldrec-table tbody', 350, 65);
                    }

                }

            }, function (response) { }).catch(function (response) {
                console.error('Error :', response.status, response.data);
            });
        }

        $scope.setNewSize = function (element1, size1, element2, size2, size3) {
            $(element1).css('max-height', $(window).height() - size1 + "px");
            $(element1).css('height', $(window).height() - size2 + "px");
            $(element2).css('height', $(element1).height() - size3 + "px");
        }

        $scope.getInvoiceDetail = function () {
            $('.popover').hide();
            $('.dtlcog').addClass('fa-spin');
            $http({
                url: 'a005.htm?request=getInvoiceDetail',
                method: "POST",
                data: $.param({ 'formn': $scope.formn, 'guid': $scope.guid, 'parnr': $scope.parnr, 'seqno': $scope.seqno }),
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                timeout: canceller.promise
            }).then(function (response) {
                $scope.invoicedetailjson = response.data;
                $('.dtlcog').removeClass('fa-spin');
            }, function (response) { }).catch(function (response) {
                console.error('Error :', response.status, response.data);
            });

        }

        $scope.cariGetMoneyControl = function (data) {
            if (data == "") {
                return parseFloat(0, 00);
            } else {
                return data
            }
        }

        $scope.cariDetailRequest = function (comparecase) {

            $('.popover').hide();
            $scope.cariDetailRefresh();
            $scope.CancelAjaxRequest();

            if (!isNotEmpty($scope.exselectedWaers)) {
                $scope.crexnetwr = false;
                $scope.crexnetwrcase = false;
            } else {
                $scope.crexnetwr = true;
                $scope.crexnetwrcase = true;
            }

            $http({
                url: 'a005.htm?request=caridetailrequest',
                method: "POST",
                data: $.param({ 'formn': $scope.formn, 'guid': $scope.guid, 'parnr': $scope.parnr, 'seqno': $scope.seqno, 'exbudat': $scope.exselectedBudat, 'exbudat2': $scope.exselectedBudat2, 'exwaers': $scope.exselectedWaers, 'assin': $scope.assignedNumberVal }),
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                timeout: canceller.promise
            }).then(function (response) {
                $scope.cariextreresponse = response.data[0];
                $scope.cariextredetail = response.data[1];
                $scope.cariextredevir = response.data[2];
                carinameforexcel = $scope.cariextredetail[0].name1;
                $scope.caricekler = response.data[3][0];
                $scope.carisenetler = response.data[4][0];
                $('#babsloadinggif').hide();
                $scope.cariCode = response.data[(response.data.length) - 1][0]["code"];
                if (comparecase == 'compare') {
                    cariextreresponse = JSON.parse(JSON.stringify($scope.cariextreresponse));
                    $scope.extrecomparealgorithm();
                    $scope.ifcompared = true;
                }
                for (var i = 0; i < $scope.cariextreresponse.length; i++) {
                    if ($scope.cariextreresponse[i].bldat == '01.01.1000') {
                        $scope.cariextreresponse[i].bldat = "";
                        $scope.cariextreresponse[i].budat = "";
                        $scope.cariextreresponse[i].bldatx = "";
                        $scope.cariextreresponse[i].budatx = "";
                        $scope.cariextreresponse[i].ltext = "";
                    }
                }
            }, function (response) { }).catch(function (response) {
                console.error('Error :', response.status, response.data);
            });
        }

        $scope.extrecomparealgorithm = function () {

            var cariexcelextreresponseError = "";

            var extrefieldplace = [];
            var docxblnr = "";
            var docdate = "";
            var docdebit = "";
            var doccredit = "";
            var docwaers = "";
            var debitvalue = "";
            var credtvalue = "";
            var foundcase = false;
            var errorcase = false;
            $('.acceptcard .card').each(function (index) {
                extrefieldplace[index] = $(this).find('span').attr('id');
            });

            excelextre2 = JSON.parse(JSON.stringify(excelextre))

            for (var i = 1; i < excelextre2.length; i++) {
                if (excelextre2[i].length >= 5) {
                    excelextre2[i][extrefieldplace[4]] = excelextre2[i][extrefieldplace[4]].replace(/,/g, '').replace(/\./g, '').replace(/"/g, '');
                    excelextre2[i][extrefieldplace[3]] = excelextre2[i][extrefieldplace[3]].replace(/,/g, '').replace(/\./g, '').replace(/"/g, '');
                    excelextre2[i][extrefieldplace[4]] = excelextre2[i][extrefieldplace[4]].replace(/\ /g, '');
                    excelextre2[i][extrefieldplace[3]] = excelextre2[i][extrefieldplace[3]].replace(/\ /g, '');
                }
            }

            for (var i = 0; i < cariextreresponse.length; i++) {
                if (isNotEmpty(cariextreresponse[i].debit)) {
                    debitvalue = $filter('currency')(cariextreresponse[i].debit).replace('TL', '').replace(/\s/g, '');
                    debitvalue = debitvalue.replace('.', ' ').replace(',', '.').replace(' ', ',');
                    debitvalue = debitvalue.split('.');
                    debitvalue = debitvalue[debitvalue.length - 2];
                    debitvalue = debitvalue.replace(/,/g, '').replace(/\./g, '');
                }
                if (isNotEmpty(cariextreresponse[i].credt)) {
                    credtvalue = $filter('currency')(cariextreresponse[i].credt).replace('TL', '').replace(/\s/g, '');
                    credtvalue = credtvalue.replace('.', ' ').replace(',', '.').replace(' ', ',');
                    credtvalue = credtvalue.split('.');
                    credtvalue = credtvalue[credtvalue.length - 2];
                    credtvalue = credtvalue.replace(/,/g, '').replace(/\./g, '');
                }

                for (var j = 1; j <= excelextre2.length; j++) {

                    cariexcelextreresponseError = "";
                    if (excelextre[j][excelextre[j].length - 1] != true) {
                        if (excelextre2[j].length >= 5) {
                            if (isNotEmpty(cariextreresponse[i].bldat)) {
                                docdate = excelextre2[j][extrefieldplace[0]].indexOf(cariextreresponse[i].bldat.replace(/\./g, '/'));
                            } else {
                                docdate = -1;
                            }

                            if (isNotEmpty(cariextreresponse[i].xblnr)) {

                                if (excelextre2[j][extrefieldplace[1]] == cariextreresponse[i].xblnr) {
                                    docxblnr = 1;
                                } else {
                                    docxblnr = -1;
                                }

                            } else {
                                docxblnr = -1;
                            }
                            if (isNotEmpty(cariextreresponse[i].credt)) {
                                doccredit = excelextre2[j][extrefieldplace[3]].indexOf(credtvalue);
                            } else {
                                doccredit = -1;
                            }
                            if (isNotEmpty(cariextreresponse[i].waers)) {
                                docwaers = excelextre2[j][extrefieldplace[2]].indexOf(cariextreresponse[i].waers);
                            } else {
                                docwaers = -1;
                            }
                            if (isNotEmpty(cariextreresponse[i].debit)) {
                                docdebit = excelextre2[j][extrefieldplace[4]].indexOf(debitvalue);
                            } else {
                                docdebit = -1;
                            }
                            if (docxblnr != -1 && (docdebit != -1 || doccredit != -1) && docwaers != -1 && docdate != -1) {
                                foundcase = true;
                                errorcase = false;
                                excelextre[j].push(true);
                                cariextreresponse[i].docbldat = excelextre2[j][extrefieldplace[0]];
                                cariextreresponse[i].docxblnr = excelextre2[j][extrefieldplace[1]];
                                cariextreresponse[i].docwaers = excelextre2[j][extrefieldplace[2]];
                                cariextreresponse[i].docdebit = excelextre2[j][extrefieldplace[3]].substr(0, excelextre2[j][extrefieldplace[3]].length - 2) + '.' + excelextre2[j][extrefieldplace[3]].substr(excelextre2[j][extrefieldplace[3]].length - 2, excelextre2[j][extrefieldplace[3]].length);
                                cariextreresponse[i].doccredt = excelextre2[j][extrefieldplace[4]].substr(0, excelextre2[j][extrefieldplace[4]].length - 2) + '.' + excelextre2[j][extrefieldplace[4]].substr(excelextre2[j][extrefieldplace[4]].length - 2, excelextre2[j][extrefieldplace[4]].length);
                                break;
                            } else if (docdate != -1 && (docdebit != -1 || doccredit != -1) && docwaers != -1 && !isNotEmpty(cariextreresponse[i].xblnr)) {
                                foundcase = true;
                                errorcase = false;
                                excelextre[j].push(true);
                                cariextreresponse[i].docbldat = excelextre2[j][extrefieldplace[0]];
                                cariextreresponse[i].docxblnr = excelextre2[j][extrefieldplace[1]];
                                cariextreresponse[i].docwaers = excelextre2[j][extrefieldplace[2]];
                                cariextreresponse[i].docdebit = excelextre2[j][extrefieldplace[3]].substr(0, excelextre2[j][extrefieldplace[3]].length - 2) + '.' + excelextre2[j][extrefieldplace[3]].substr(excelextre2[j][extrefieldplace[3]].length - 2, excelextre2[j][extrefieldplace[3]].length);
                                cariextreresponse[i].doccredt = excelextre2[j][extrefieldplace[4]].substr(0, excelextre2[j][extrefieldplace[4]].length - 2) + '.' + excelextre2[j][extrefieldplace[4]].substr(excelextre2[j][extrefieldplace[4]].length - 2, excelextre2[j][extrefieldplace[4]].length);
                                break;
                            }
                            //(docxblnr == -1 && (docdebit != -1 || doccredit != -1)  && docwaers != -1 && docdate != -1) || 
                            else if (docxblnr != -1) {
                                errorcase = true;
                                foundcase = true;
                                cariexcelextreresponseError = JSON.parse(JSON.stringify(cariextreresponse[i]));
                                //Referans No
                                if (docxblnr == -1) {
                                    cariexcelextreresponseError.csxblnr = "fa-times";
                                } else {
                                    cariexcelextreresponseError.csxblnr = "fa-check";
                                }
                                //Tutar
                                if (docdebit == -1 && doccredit == -1) {
                                    cariexcelextreresponseError.csbalan = "fa-times";
                                } else {
                                    cariexcelextreresponseError.csbalan = "fa-check";
                                }
                                //Para Birimi
                                if (docwaers == -1) {
                                    cariexcelextreresponseError.cswaers = "fa-times";
                                } else {
                                    cariexcelextreresponseError.cswaers = "fa-check";
                                }
                                //Belge Tarihi
                                if (docdate == -1) {
                                    cariexcelextreresponseError.csbldat = "fa-times";
                                } else {
                                    cariexcelextreresponseError.csbldat = "fa-check";
                                }

                                if (docdebit == -1) {
                                    //cariexcelextreresponseError.debit = excelextre2[j][extrefieldplace[4]].substr(0,excelextre2[j][extrefieldplace[4]].length - 2) + '.' + excelextre2[j][extrefieldplace[4]].substr(excelextre2[j][extrefieldplace[4]].length - 2, excelextre2[j][extrefieldplace[4]].length);
                                }
                                if (doccredit == -1) {
                                    //cariexcelextreresponseError.credt = excelextre2[j][extrefieldplace[3]].substr(0,excelextre2[j][extrefieldplace[3]].length - 2) + '.' + excelextre2[j][extrefieldplace[3]].substr(excelextre2[j][extrefieldplace[3]].length - 2, excelextre2[j][extrefieldplace[3]].length);
                                }
                                cariexcelextreresponseError.docbldat = excelextre2[j][extrefieldplace[0]];
                                cariexcelextreresponseError.docxblnr = excelextre2[j][extrefieldplace[1]];
                                cariexcelextreresponseError.docwaers = excelextre2[j][extrefieldplace[2]];
                                cariexcelextreresponseError.docdebit = excelextre2[j][extrefieldplace[3]].substr(0, excelextre2[j][extrefieldplace[3]].length - 2) + '.' + excelextre2[j][extrefieldplace[3]].substr(excelextre2[j][extrefieldplace[3]].length - 2, excelextre2[j][extrefieldplace[3]].length);
                                cariexcelextreresponseError.doccredt = excelextre2[j][extrefieldplace[4]].substr(0, excelextre2[j][extrefieldplace[4]].length - 2) + '.' + excelextre2[j][extrefieldplace[4]].substr(excelextre2[j][extrefieldplace[4]].length - 2, excelextre2[j][extrefieldplace[4]].length);

                                excelextre[j].push(true);
                                break;
                            }
                        } else {
                            break;
                        }
                    }
                }

                if (!foundcase) { cariextreresponsenotfounds.push(cariextreresponse[i]); }
                if (foundcase && !errorcase) { cariextrecompared.push(cariextreresponse[i]); }
                if (foundcase && errorcase) { cariextreresponsehaveerror.push(cariexcelextreresponseError); }
                foundcase = false;
                errorcase = false;
                docxblnr = "";
                docdate = "";
            }

            var elngth = 0;
            var lv_date = "";
            var lv_debit = "";
            var lv_credt = "";
            var jsonelem = "";
            for (var i = 1; i < excelextre.length; i++) {
                for (var ii = 0; ii < excelextre[i].length; ii++) {
                    if (excelextre[i][ii] != true && excelextre[i][ii] != false) {
                        excelextre[i][ii] = excelextre[i][ii].replace(/\"/g, '');
                    }
                }
                elngth = excelextre[i].length - 1;

                if (elngth >= 5) {

                    if (excelextre[i][elngth] != true) {

                        if (isNotEmpty(excelextre[i][extrefieldplace[0]])) {
                            lv_date = excelextre[i][extrefieldplace[0]].replace(/\//g, '.');
                            lv_debit = excelextre[i][extrefieldplace[3]];
                            lv_credt = excelextre[i][extrefieldplace[4]];
                            lv_debit = lv_debit.replace(/\"/g, '').replace(',', '');
                            lv_credt = lv_credt.replace(/\"/g, '').replace(',', '');
                            jsonelem = '{"bldat":"' + lv_date + '", "xblnr":"' + excelextre[i][extrefieldplace[1]] + '", "waers":"' + excelextre[i][extrefieldplace[2]] + '", "debit":"' + lv_debit + '", "credt":"' + lv_credt + '"}';
                            jsonelem = jQuery.parseJSON(jsonelem);
                            cariexcelresponsenotfounds.push(jsonelem);
                        }
                    }
                }
            }
            //cariexcelresponsenotfounds = JSON.stringify(cariexcelresponsenotfounds);
            $scope.cariextrenotfounds = cariextrecompared;
            $('#babsloadinggif').hide();
            $('.dtlcog').removeClass('fa-spin');
            $('#notFoundsCount').html(cariextreresponsenotfounds.length);
            $('#excelNotFoundsCount').html(cariexcelresponsenotfounds.length);
            $('#extreErrorsCount').html(cariextreresponsehaveerror.length);
            $('#extreComparedCount').html(cariextrecompared.length);
        }

        $scope.extrenotfounds = function () {
            $scope.cariextrenotfounds = cariextreresponsenotfounds;
            $scope.ifcompared = false;
            $scope.iferror = false;
            $scope.compareclass = "extrecompared";
        }

        $scope.excelnotfounds = function () {
            $scope.cariextrenotfounds = cariexcelresponsenotfounds;
            $scope.ifcompared = false;
            $scope.iferror = false;
            $scope.compareclass = "extrecompared";
        }

        $scope.extreerrors = function () {
            $scope.cariextrenotfounds = cariextreresponsehaveerror;
            $scope.ifcompared = true;
            $scope.iferror = true;
            $scope.compareclass = "errorcompare";
        }

        $scope.extrecompared = function () {
            $scope.cariextrenotfounds = cariextrecompared;
            $scope.ifcompared = true;
            $scope.iferror = false;
            $scope.compareclass = "extrecompared";
        }

        $scope.cariDetailRefresh = function () {
            cariextreresponsenotfounds = [];
            cariexcelresponsenotfounds = [];
            cariextreresponsehaveerror = [];
            cariextrecompared = [];
            $scope.cariextreresponse = '';
            $scope.cariextredetail = '';
            $scope.cariextredevir = '';
            $scope.cariextrenotfounds = '';
        }

        $scope.oldrecpanel = function (index) {
            $('.oldrecpanel:nth(' + index + ') .oldrecpanelbody').slideToggle('fast');
        }

        $scope.createCariExtreCompareExcel = function () {
            $('#excelContainer #cari-extre-compare-excel tbody').html('');
            var tablestr = '';
            var responsedata = JSON.parse(JSON.stringify($scope.cariextrenotfounds));
            var lv_debit = "";
            var lv_credt = "";
            for (var i in responsedata) {

                lv_debit = responsedata[i].debit;
                lv_credt = responsedata[i].credt;
                if (lv_debit != 0) {
                    lv_debit = $filter('currency')(lv_debit).replace('TL', '').replace(/\s/g, '');
                }
                if (lv_credt != 0) {
                    lv_credt = $filter('currency')(lv_credt).replace('TL', '').replace(/\s/g, '');
                }
                tablestr += '<tr>';
                tablestr += "<td>" + responsedata[i].bldat + "</td><td>" + responsedata[i].xblnr + "</td><td>" + responsedata[i].waers + "</td><td>" + lv_debit + "</td><td>" + lv_credt + "</td>";
                tablestr += '</tr>';
            }

            $('#excelContainer #cari-extre-compare-excel tbody').append(tablestr);
            var isIE = false;
            if (navigator.userAgent.indexOf('MSIE') !== -1 || navigator.appVersion.indexOf('Trident/') > 0) { isIE = true; }
            if (isIE) { toCSV('cari-extre-compare-excel'); } else { tableToExcel('cari-extre-compare-excel', 'Cari Mutabakat Extre Karşılaştırma'); }
        }

        $scope.createBabsDetailExcel = function () {

            $('#excelContainer #babs-response-detail-excel tbody').html('');
            var tablestr = '';
            var responsedata = JSON.parse(JSON.stringify($scope.invoicedetailjson));
            for (var i in responsedata) {
                tablestr += '<tr>';
                tablestr += "<td>" + responsedata[i].gjahr + "</td><td>" + responsedata[i].perio + "</td><td>" + responsedata[i].bldat + "</td><td>" + responsedata[i].xblnr + "</td><td>" + responsedata[i].cpudt + "</td><td>" + responsedata[i].wtamns + "</td><td>" + responsedata[i].wtxams + "</td><td>" + responsedata[i].wntams + "</td><td>" + responsedata[i].waers + "</td><td>" + responsedata[i].dtamns + "</td><td>" + responsedata[i].dtxams + "</td><td>" + responsedata[i].dntams + "</td><td>TRY</td>";
                tablestr += '</tr>';
            }

            $('#excelContainer #babs-response-detail-excel tbody').append(tablestr);
            var isIE = false;
            if (navigator.userAgent.indexOf('MSIE') !== -1 || navigator.appVersion.indexOf('Trident/') > 0) { isIE = true; }
            if (isIE) { toCSV('babs-response-detail-excel'); } else { tableToExcel('babs-response-detail-excel', 'Fatura Detay'); }

        }
        var bakiyeKontrol = 0;
        var newindex = 0;

        $scope.createCariDetailExcel = function () {
            $('#excelContainer #cari-response-detail-excel tbody').html('');
            var tablestr = '';
            var responsedata = JSON.parse(JSON.stringify($scope.cariextreresponse));
            var lv_debit = "";
            var lv_credt = "";
            var lv_netwr = "";
            var lv_debnc = "";
            var lv_crenc = "";
            var lv_netnc = "";
            var lv_devnc = "";

            if (!isNotEmpty($scope.exselectedWaers)) {
                $("#cari-response-detail-excel > thead > tr").find('th').each(function (index) {
                    var tds = $(this).find("td");
                    if (tds.context.innerHTML == "Bakiye") {
                        if (bakiyeKontrol == 0) {
                            newindex = parseInt(index) + 1;
                            $('#cari-response-detail-excel > thead > tr >th').slice(index, newindex).remove();
                            bakiyeKontrol++;
                        }
                    }
                });
            }

            for (var i in responsedata) {

                lv_debit = responsedata[i].debit;
                lv_debnc = responsedata[i].debnc;
                lv_credt = responsedata[i].credt;
                lv_crenc = responsedata[i].crenc;
                lv_netwr = responsedata[i].netwr;
                lv_netnc = responsedata[i].netnc;
                if (responsedata[i].xblnr.substr(0, 6) != 'Toplam') {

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
                } else {
                    responsedata[i].belnr = "";
                }

                if (i == 0 && isNotEmpty($scope.cariextredevir)) {
                    tablestr += '<tr>';
                    if (isNotEmpty($scope.exselectedWaers)) {
                        tablestr += "<td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td>Devir Bakiyesi</td><td></td><td></td><td></td><td></td><td></td><td>" + lv_devnc + "</td><td>TRY</td><td>" + $scope.cariextredevir[0].shkzg + "</td>";
                    } else {
                        tablestr += "<td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td>Devir Bakiyesi</td><td></td><td></td><td></td><td><td></td><td>" + lv_devnc + "</td><td>TRY</td><td>" + $scope.cariextredevir[0].shkzg + "</td>";
                    }
                    tablestr += '</tr>';
                }
                tablestr += '<tr>';
                var data;
                if (responsedata[i].xblnr.substr(0, 6) == 'Toplam') {
                    data = responsedata[i].desci;
                    responsedata[i].desci = responsedata[i].xblnr;
                    responsedata[i].xblnr = "";
                }
                var faturano = responsedata[i].xblnr;
                if (faturano != "") {
                    faturano = "'" + faturano;
                }
                var lv_zterm = "";
                if (ls_t031_zterm == 'X') {
                    lv_zterm = responsedata[i].zterm + "</td><td>";
                }
                tablestr += "<td  style='mso-number-format:\"dd\/mm\/yyyy\"'>" + responsedata[i].bldat + "</td><td  style='mso-number-format:\"dd\/mm\/yyyy\"'>" + responsedata[i].budat + "</td><td>" + responsedata[i].belnr + "</td><td>" + responsedata[i].umskz + "</td><td>" + responsedata[i].umdes + "</td><td>" + responsedata[i].blart + "</td><td>" + responsedata[i].ltext + "</td><td>" + lv_zterm + faturano + "</td><td>" + responsedata[i].pmdat + "</td><td>" + responsedata[i].desci + "</td><td style='mso-number-format:\"#,##0.00\"\'>" + lv_debit + "</td><td style='mso-number-format:\"#,##0.00\"\'>" + lv_credt + "</td><td style='mso-number-format:\"#,##0.00\"\'>";
                faturano = "";
                if (isNotEmpty($scope.exselectedWaers)) {
                    tablestr += lv_netwr + "</td><td>";
                }
                if (responsedata[i].xblnr.substr(0, 6) == 'Toplam') {
                    tablestr += responsedata[i].waers + "</td><td style='mso-number-format:\"#,##0.00\"\'>" + lv_debnc + "</td><td style='mso-number-format:\"#,##0.00\"\'>" + lv_crenc + "</td><td style='mso-number-format:\"#,##0.00\"\'>" + lv_netnc + "</td><td style='mso-number-format:\"#,##0.00\"\'>" + data + "</td><td>" + responsedata[i].shkzg + "</td>";
                } else {
                    tablestr += responsedata[i].waers + "</td><td style='mso-number-format:\"#,##0.00\"\'>" + lv_debnc + "</td><td style='mso-number-format:\"#,##0.00\"\'>" + lv_crenc + "</td><td style='mso-number-format:\"#,##0.00\"\'>" + lv_netnc + "</td><td>TRY</td><td>" + responsedata[i].shkzg + "</td>";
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

                    tablestr = tablestr + "<tr><th></th><tr><tr><th>Çekler</th></tr><tr><th>Sıra Numarası</th><th>Çek Numarası</th><th>Vade Tarihi</th><th>Tutar</th><th>Para Birimi</th></tr>";
                    for (var i in $scope.caricekler) {
                        tablestr += '<tr>';
                        tablestr += '<td>' + $scope.caricekler[i].seqno + '</td><td>' + $scope.caricekler[i].boeno + '</td><td>' + $scope.caricekler[i].zfbdt.substr(6, 2) + '.' + $scope.caricekler[i].zfbdt.substr(4, 2) + '.' + $scope.caricekler[i].zfbdt.substr(0, 4) + '</td><td>' + $filter('currency')($scope.caricekler[i].netwr).replace('TL', '').replace(/\s/g, '') + '</td><td>' + $scope.caricekler[i].waers + '</td><td>';
                        tablestr += '</tr>';
                    }
                }

                if ($scope.carisenetler.length > 0) {
                    tablestr = tablestr + "<tr><th></th><tr><tr><th>Senetler</th></tr><tr><th>Sıra Numarası</th><th>Senet Numarası</th><th>Vade Tarihi</th><th>Tutar</th><th>Para Birimi</th></tr>";
                    for (var i in $scope.carisenetler) {
                        tablestr += '<tr>';
                        tablestr += '<td>' + $scope.carisenetler[i].seqno + '</td><td>' + $scope.carisenetler[i].boeno + '</td><td>' + $scope.carisenetler[i].zfbdt.substr(6, 2) + '.' + $scope.carisenetler[i].zfbdt.substr(4, 2) + '.' + $scope.carisenetler[i].zfbdt.substr(0, 4) + '</td><td>' + $filter('currency')($scope.carisenetler[i].netwr).replace('TL', '').replace(/\s/g, '') + '</td><td>' + $scope.carisenetler[i].waers + '</td><td>';
                        tablestr += '</tr>';
                    }
                }
            }

            $('#excelContainer #cari-response-detail-excel tbody').append(tablestr);
            var isIE = false;
            if (navigator.userAgent.indexOf('MSIE') !== -1 || navigator.appVersion.indexOf('Trident/') > 0) {
                isIE = true;
            }
            if (isIE) {

                if (responsedata.length >= 10000) {
                    downloadTableToExcel('cari-response-detail-excel-div', 'Cari_Mutabakat');
                } else {
                    toCSV('cari-response-detail-excel');
                }
            } else {
                if (responsedata.length >= 10000) {
                    downloadTableToExcel('cari-response-detail-excel-div', 'Cari_Mutabakat');
                } else {
                    tableToExcel('cari-response-detail-excel', 'Cari Mutabakat');
                }
            }
            if (bakiyeKontrol == 1) {
                bakiyeKontrol = 0;
                newindex = parseInt(newindex) - 1;
                $('#cari-response-detail-excel > thead > tr >').eq(newindex).before('<th>Bakiye</th>');
            }
        }

        $scope.sendRecAnswer = function (coming) {
            var formn = $('#reconciliation-formn').val();
            var guid = $('#reconciliation-guid').val();
            var parnr = $('#reconciliation-parnr').val();
            var seqno = $('#reconciliation-seqno').val();
            var rplyn = statu = reasn = netwr = waers = dcoun = uname = "";
            var new_bakiye = [];
            var islem_durumu = '';
            switch (coming) {
                case 'ok':
                    rplyn = $('#AppRepliedBy').val();
                    rplyn = escape(rplyn);
                    rplyn = convertCharCode(rplyn);
                    statu = '2';
                    break;
                case 'no':

                    netwr = $('#denyAmount').val();
                    dcoun = $('#denyDcoun').val();
                    //waers = netwr.split(" ");
                    rplyn = $('#RepliedBy').val();
                    reasn = $('#denyReason').val();
                    reasn = escape(reasn);
                    reasn = convertCharCode(reasn);
                    rplyn = escape(rplyn);
                    rplyn = convertCharCode(rplyn);
                    statu = '3';
                    if (isNaN(dcoun)) {
                        dcoun = "";
                    }
                    netwr = netwr.replace(/\s/g, '');
                    var index = 0;
                    new_bakiye = [];
                    do {
                        index = index + 1;
                        if ($("#" + 'nettr' + index).val() != undefined || $("#" + 'netwr' + index).val() != undefined) {
                            var item = {
                                nettr: '',
                                netwr: '',
                                shkzg: ''
                            }
                            if ($("#" + 'nettr' + index).val() != undefined) {
                                item.nettr = $("#" + 'nettr' + index).val();
                            }
                            if ($("#" + 'netwr' + index).val() != undefined) {
                                item.netwr = $("#" + 'netwr' + index).val();
                            }
                            if ($("#" + 'netdr' + index).val() != undefined) {
                                item.netdr = $("#" + 'netdr' + index).val();
                            }
                            if (item.nettr == '' || item.netwr == '') {
                                islem_durumu = 'X';
                            }
                            new_bakiye.push(item)
                        }
                    }
                    while ($("#" + 'nettr' + index).val() != undefined || $("#" + 'netwr' + index).val() != undefined);
                    break;
                case 'auth':
                    statu = '4';
                    reasn = $('#AuthEmail').val();
                    reasn = escape(reasn);
                    reasn = convertCharCode(reasn);
                    uname = $('#AuthResp').val();

                    break;
            }
            var denetim = '';
            if (mutabakat_tipi == '06' || mutabakat_tipi == '07') {
                denetim = 'X';
            }
            if (islem_durumu == '') {
                $.ajax({
                    url: "a005.htm?request=confirm",
                    type: "post",
                    data: {
                        formn: formn,
                        guid: guid,
                        parnr: parnr,
                        seqno: seqno,
                        rplyn: rplyn,
                        statu: statu,
                        reasn: reasn,
                        netwr: netwr,
                        waers: waers,
                        dcoun: dcoun,
                        denetim: denetim,
                        rejbk: new_bakiye,
                        data: $scope.denetim_row,
                        uname: uname
                    },
                    success: function (response) {
                        response = response.replace(/\s/g, '');
                        if (response == '0') {
                            $('#AcceptRepliedModal').modal('hide');
                            $('#AuthModal').modal('hide');
                            $('#AcceptModal').modal('show');
                            $('.reconciliation-response-close-btn').hide();
                            $.ajax({
                                url: "a005.htm?request=confirmMail",
                                type: "post",
                                data: { formn: formn, guid: guid, parnr: parnr, seqno: seqno },
                                success: function (response) {
                                    response = response.replace(/\s/g, '');
                                    if (response == '0') {
                                        isMailSend = true;
                                        $('#reconciliationMailSending').removeClass('fa').removeClass('fa-spinner').removeClass('fa-pulse').addClass('glyphicon-ok');
                                        $('#reconciliationMailSending').css('color', '#7FBF19');
                                        switch (statu) {
                                            case '3':
                                                $('#reconciliationMailSendingText').text('İlgili kişilere başarıyla mail gönderilmiştir. Teşekkürler!');
                                                if (spras != 'T') { $('#reconciliationMailSendingText').text('Successfully mailed to related persons. Thank you!') }
                                                break;
                                            case '4':
                                                $('#reconciliationMailSendingText').text('İlgili kişilere başarıyla mail gönderilmiştir. Teşekkürler!');
                                                if (spras != 'T') { $('#reconciliationMailSendingText').text('Successfully mailed to related persons. Thank you!') }
                                                break;
                                        }
                                        $('.reconciliation-response-close-btn').show();
                                    }
                                },error: function (jqXHR, textStatus, errorThrown) { }
                            });
                        }
                    },error: function (jqXHR, textStatus, errorThrown) { }
                });
            } else {
                $('#DenyModal').modal('toggle');
                $('#required-hata').removeAttr('style');
            }
        }
        $scope.CariInvoiceDetailClose = function () {
            $scope.cariDetailRequest = '';
        }
        $('#reconciliation-ok-reply-btn').click(function () {
            if (mutabakat_tipi == '06' || mutabakat_tipi == '07') {
                if ($scope.denetim_row.length > 0) {
                    var hata = 0;
                    for (var x in $scope.denetim_row) {
                        if (
                            $scope.denetim_row[x].tip_k == '' ||
                            $scope.denetim_row[x].tip_v == '' ||
                            $scope.denetim_row[x].ba_k == '' ||
                            $scope.denetim_row[x].ba_v == '' ||
                            $scope.denetim_row[x].pb == '' ||
                            $scope.denetim_row[x].tutar == ''
                        ) {
                            hata = 1;
                        }
                    }
                    if (hata == 0) {
                        $('#denetimhata').hide();

                        angular.element($(".wrapper")).scope().sendRecAnswer('ok');
                    } else {
                        $('#denetimhata').show();
                    }
                } else {
                    $('#denetimhata').show();
                }
            } else {
                if ($('#AppRepliedBy')[0].required && ($('#AppRepliedBy').val() === "" && $('#AppRepliedBy').parent().parent()[0].style.cssText != 'display: none;')) {
                    $('#required-replied-hata').removeAttr('style'); /*cbastaci 190218*/
                } else {
                    $('#required-replied-hata').css('display', 'none');
                    $('#AcceptRepliedModal').modal('toggle');
                    angular.element($(".wrapper")).scope().sendRecAnswer('ok');
                }
            }

        });

    }]).directive('realTimeCurrency', function ($filter, $locale) {
        var decimalSep = $locale.NUMBER_FORMATS.DECIMAL_SEP;
        var toNumberRegex = new RegExp('[^0-9\\' + decimalSep + ']', 'g');
        var trailingZerosRegex = new RegExp('\\' + decimalSep + '0+$');
        var filterFunc = function (value) {
            var txt = "";
            var vl = value;
            if (typeof value != "number" && value != undefined) {
                vl = value.toString().split('.').join('');
                vl = vl.split(',').join('.');
                vl = parseFloat(vl);
            }
            if (vl != undefined) {
                txt = $filter('currency', '')(vl).split('TL').join('');;
            }
			
			if(paraBirimiFormat == '2'){
				txt = paraFormat(txt,',')
			}
            return txt;
        };

        function getCaretPosition(input) {
            if (!input) return 0;
            if (input.selectionStart !== undefined) {
                return input.selectionStart;
            } else if (document.selection) {
                input.focus();
                console.log(input)
                console.log("getCaretPosition")
                var selection = document.selection.createRange();
                selection.moveStart('character', input.value ? -input.value.length : 0);
                return selection.text.length;
            }
            return 0;
        }

        function setCaretPosition(input, pos) {
            if (!input) return 0;
            if (input.offsetWidth === 0 || input.offsetHeight === 0) {
                return; // Input's hidden
            }
            if (input.setSelectionRange) {
                /*if(elementredcevap == input){*/
                input.focus();
                input.setSelectionRange(pos, pos);
            }
            else if (input.createTextRange) {
                var range = input.createTextRange();
                range.collapse(true);
                range.moveEnd('character', pos);
                range.moveStart('character', pos);
                range.select();
            }
        }

        function toNumber(currencyStr) {
            return parseFloat(currencyStr.replace(toNumberRegex, ''), 10);
        }

        return {
            restrict: 'A',
            require: 'ngModel',
            link: function postLink(scope, elem, attrs, modelCtrl) {
                modelCtrl.$formatters.push(filterFunc);
                modelCtrl.$parsers.push(function (newViewValue) {
					
					if(paraBirimiFormat == '2'){
						newViewValue = paraFormat(newViewValue,'.')
					}
					
                    var split = newViewValue.split(',');
                    var n = split[0].indexOf(".");
                    if (n > 0) {
                        var newtam = split[0].split('.').join('');
                        split[0] = newtam
                    }
                    newViewValue = split[0] + '.' + split[1];
                    var oldModelValue = modelCtrl.$modelValue;
                    var newModelValue = parseFloat(newViewValue);
                    modelCtrl.$viewValue = filterFunc(newModelValue);
                    modelCtrl.$viewValue = modelCtrl.$viewValue.split('TL').join('');
                    var pos = getCaretPosition(elem[0]);

                    elem.val(modelCtrl.$viewValue);
                    var eskipara = "";
                    if (modelCtrl.$modelValue == undefined) {
                        if (babs_eski_para == "") {
                            babs_eski_para = elem[0].value;
                        } else {
                            eskipara = filterFunc(babs_eski_para);
                        }

                    } else {
                        eskipara = filterFunc(modelCtrl.$modelValue);
                    }
					
					//eskipara = eskipara.replace(/\s/g, '');
					
                    babs_eski_para = elem[0].value;
					//babs_eski_para = babs_eski_para.replace(/\s/g, '');
                    eskipara = eskipara.split('TL').join('');
                    var nokta = 0;
                    var eskinokta = 0;
					var tutar = "";
					if(modelCtrl.$viewValue[i] != undefined){
						tutar = modelCtrl.$viewValue[i];
						tutar = tutar.replace(/\s/g, '');
					}
					if(paraBirimiFormat != '2'){
						for (var i = 0; pos > i; i++) {
							if (modelCtrl.$viewValue[i][i] == ".") {
								nokta++;
							}
							if (eskipara[i] == ".") {
								eskinokta++;
							}
						}
					}else{
						for (var i = 0; pos > i; i++) {
							if (modelCtrl.$viewValue[i][i] == ",") {
								nokta++;
							}
							if (eskipara[i] == ",") {
								eskinokta++;
							}
						}
					}
                    var newPos = pos + nokta - eskinokta;
                    setCaretPosition(elem[0], newPos);
                    return newModelValue;
                });
            }
        };
    });

$(document).ready(function () {
    for (var x in denetim) {
        var item = {
            tip_k: denetim[x].tip_k,
            tip_v: denetim[x].tip_v,
            ba_k: denetim[x].ba_k,
            ba_v: denetim[x].ba_v,
            tutar: denetim[x].tutar,
            pb: denetim[x].pb
        }
        item.tutar = item.tutar.replace(/-\s/g, '');
        item.tutar = item.tutar.replace(/\s/g, '');
        angular.element($(".wrapper")).scope().denetim_row.push(item);
    }

    $(".card").draggable({
        appendTo: "#CariInvoiceDetailModal .modal-body",
        cursor: "move",
        helper: 'clone',
        revert: "invalid"
    });

    $(".acceptcard").droppable({
        tolerance: "intersect",
        accept: ".card",
        activeClass: "ui-state-default",
        hoverClass: "ui-state-hover",
        drop: function (event, ui) {
            if (shouldiadd($(this))) {
                $(this).append($(ui.draggable));
            }
            controlcolors();
        }
    });

    $(".stackDrop2").droppable({
        tolerance: "intersect",
        accept: ".card",
        activeClass: "ui-state-default",
        hoverClass: "ui-state-hover",
        drop: function (event, ui) {
            $(this).append($(ui.draggable));
            controlcolors();
        }
    });

    function shouldiadd(element) {
        if (element.find('.card').length == 0) {
            return true;
        } else {
            element.find('.card').appendTo('.stackDrop2');
            element.find('.card').remove();
            return true;

        }
    }

    var extrefieldcount = 5;
    function controlcolors() {
        var settedfields = 0;
        $('.acceptcard').each(function () {
            if ($(this).find('.card').length > 0) {
                $(this).css('backgroundColor', '#fff');
                settedfields = settedfields + 1;
            } else {
                $(this).css('backgroundColor', '#EAEAEA');
            }
        });

        if (settedfields == extrefieldcount) {
            $('#extrecomparenow').show('fast');
        } else {
            $('#extrecomparenow').hide('fast');
        }
    }


    $('#reconciliation-print-btn').click(function () {
        var oldprintname = document.title;
        if (mutabakat_tipi == '02' || mutabakat_tipi == '01' || mutabakat_tipi == '08') {
            document.title = $('#minfo-accno').text() + "-" + $('#rFirmaunvan').text() + "-" + $('#mutgondtar').text()
        }
        window.print();
        document.title = oldprintname;
    });

    $('#CariInvoiceDetailBack').hide();
    $("#exbudat, #exbudat2").datepicker({
        changeMonth: true,
        changeYear: true
    });

    $.datepicker.setDefaults($.datepicker.regional["tr"]);

    $('.small-menu-open').hide();
    $('.small-header-menu').click(function () {
        $('.small-menu-open').slideToggle('fast');
    });

    $('.oldperiodrec, #oldperrec').click(function () {
        $('.small-menu-open').slideToggle('fast');
        $('#oldrecsModal').modal('show');
        angular.element($(".wrapper")).scope().oldPeriodRec();
        $('#cari-extre-comparison').hide();
        $('#cari-response-detail').hide();
        refreshcards();

    });

    $('.extre, #extrequery, #getCariInvDetailSscreen').click(function () {
        $('.small-menu-open').slideToggle('fast');
        $('#CariInvoiceDetailModal').modal('show');
        fieldscontrol('extrequery');
        prapareForm();
    });

    $('.extrecompare, #extrecomparison').click(function () {
        $('.small-menu-open').slideToggle('fast');
        $('#CariInvoiceDetailModal').modal('show');
        fieldscontrol('extrecomparison');
        prapareForm();
    });

    $('#extrecomparenow').click(function () {

        $('#cari-extre-comparison').hide();
        backparam = "cariextre";
        modalanimate('#cari-extre-comparison-response');
        $('#CariInvoiceDetailModal .modal-dialog').addClass("modal-large");
        $('.dtlcog').addClass('fa-spin');

        var excelbuffer = $('#out').html();
        var excellinebuffer = "";
        excelbuffer = excelbuffer.split("::");
        for (var i = 1; i < excelbuffer.length; i++) {
            excellinebuffer = excelbuffer[i].split(",,");
            excelextre[i] = excellinebuffer;
        }
        angular.element($(".wrapper")).scope().cariDetailRequest('compare');

    });

    function fieldscontrol(casestr) {
        switch (casestr) {
            case 'extrequery':
                $('#cariquerytextcase').show();
                $('#caricomparetextcase').hide();
                $('#extredrop').hide();
                $('#babs-run').show();
                $('#compare-run').hide();
                whichmodal = 'extrequery';
                break;
            case 'extrecomparison':
                $('#cariquerytextcase').hide();
                $('#caricomparetextcase').show();
                $('#extredrop').show();
                $('#babs-run').hide();
                $('#compare-run').show();
                whichmodal = 'extrecomparison';
                break;
        }
        $('#CariInvoiceDetailModal .modal-dialog').removeClass('modal-large');
        $('#cari-extre-comparison').hide();
        $('#cari-response-detail').hide();
    }


    $("#detail-excel-export").click(function () {
        $('#excelContainer table tbody').html("");
        angular.element($(".wrapper")).scope().createBabsDetailExcel();
    });

    $("#cari-extre-compare-excel-export").click(function () {
        $('#excelContainer table tbody').html("");
        angular.element($(".wrapper")).scope().createCariExtreCompareExcel();
    });

    $("#cari-detail-excel-export").click(function () {
        $('#excelContainer table tbody').html("");
        angular.element($(".wrapper")).scope().createCariDetailExcel();
    });

    $('#auForm').hide();
    $('#loadinggif').hide();
    $('.wrapper').show();

    $(document).on("mousemove", function (event) {
        mouseXVAL = event.pageX + 15;
        mouseYVAL = event.pageY - 55;
        $('[data-toggle="reconciliationpopover"]').css("left", mouseXVAL);
        $('[data-toggle="reconciliationpopover"]').css("top", mouseYVAL);
    });

    $('[data-toggle="popover"]').popover({ html: true });
    $('[data-toggle="babsmailwarning"]').popover({ html: true });
    $('[data-toggle="babsmailwarning2"]').popover({ html: true });
    $('[data-toggle="babsmailwarning3"]').popover({ html: true });
    $('[data-toggle="babsmailwarning4"]').popover({ html: true });
    $('[data-toggle="babsmailsuccess"]').popover({ html: true });

    function setNewSize(element1, size1, element2, size2, size3) {

        $(element1).css('max-height', $(window).height() - size1 + "px");
        $(element1).css('height', $(window).height() - size2 + "px");
        $(element2).css('height', $(element1).height() - size3 + "px");

    }
    if ($(window).height() > 550) {

        setNewSize('.big-table-container', 300, '.babs-response-table tbody', 300, 65);
        setNewSize('.full-table-container', 350, '.babs-response-detail-table tbody', 350, 65);
        // setNewSize('.big-cari-detail-table-container', 400, '.cari-response-detail-table tbody', 400, 65);
        setNewSize('.cari-extre-compare-table-container', 430, '.cari-extre-compare-detail-table tbody', 430, 70);
        setNewSize('.full-report-table-container', 350, '.babs-report-table tbody', 350, 65);
    }

    $('#muskod-response-container').hide();
    $('#satkod-response-container').hide();
    $('#sirkod-response-container').hide();
    $('#babs-multiple-select').css("display", "none");

    if ($(window).width() > 1150) {

        $('#babsloadinggif').css('left', ($(window).width() / 2) - ($('#babsloadinggif').width() * 2) + "px");
        $('#babsloadinggif').css('top', ($(window).height() / 2) - ($('#babsloadinggif').height()) + "px");
    } else {

        $('#babsloadinggif').css('left', ($(window).width() / 2) - ($('#babsloadinggif').width() / 2) + "px");
        $('#babsloadinggif').css('top', ($(window).height() / 2) - ($('#babsloadinggif').height()) + "px");
    }

    $("#raptar").datepicker({
        changeMonth: true,
        changeYear: true
    });

    $.datepicker.setDefaults($.datepicker.regional["tr"]);

    var searchparam = "";
    var backparam = "home";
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

    $('.content-body-text h2').each(function () {
        $(this).prop('Counter', 0).animate({
            Counter: $(this).text()
        }, {
            duration: 1000,
            easing: 'swing',
            step: function (now) {
                $(this).text(Math.ceil(now));
            }
        });
    });

    $('.menu-content-top').click(function () {
        if ($(window).width() > 768) {
            closemenu();
        }

    });

    $('.menu-small-content-top').click(function () {
        if ($(window).width() > 768) {
            openmenu();
        }
    });


    $('#babs-run, #compare-run').click(function () {
        angular.element($("body")).scope().assignedNumberVal = "";
        if (this.id == "babs-run") {
            angular.element($("body")).scope().assignedNumberVal = $("#assignedNumberTxt").val();
        }
        backparam = 'home';

        var d5 = $('#exbudat').val();
        var d6 = $('#exbudat2').val();
        var d5s = d5.split(".");
        var d6s = d6.split(".");
        d5 = d5s[2] + "," + d5s[1] + "," + d5s[0];
        d6 = d6s[2] + "," + d6s[1] + "," + d6s[0];
        d5 = new Date(d5);
        d6 = new Date(d6);
        var exselectedWaers = $('#exselectedWaers').val();

        if (d5 > d6) {

            $('#babs-warning').hide("fast");
            $('#babs-warning').show("fast");
            $('#babs-hata1').hide("fast");
            $('#babs-hata2').show("fast");

        } else if (whichmodal == 'extrecomparison' && $('#out').html() == '') {
            $('#babs-warning').hide("fast");
            $('#babs-warning').show("fast");
            $('#babs-hata1').show("fast");
            $('#babs-hata2').hide("fast");
        } else {

            if (isNotEmpty($('#exbudat2').val())) {
                $('#gjahrtext').text(" ( " + $('#exbudat').val() + " - " + $('#exbudat2').val() + " ) ");
            } else if (isNotEmpty($('#exbudat').val())) {
                $('#gjahrtext').text(" - " + $('#exbudat').val());
            }

            $('#babs-warning').hide();
            $('#babs-warning').hide();
            $('#babs-hata1').hide();
            $('#babs-hata2').hide();

            $('#CariInvoiceDetailModal .modal-body').css('overflow', 'hidden');
            $('#extreform').hide();
            $('#cari-extre-comparison-response').hide();

            if (whichmodal == 'extrequery') {

                modalanimate('#cari-response-detail');
                $('#CariInvoiceDetailModal .modal-dialog').addClass('modal-large');
                angular.element($("body")).scope().cariDetailRequest();
                $('#babsloadinggif').show();
                $('#CariInvoiceDetailBack').show();

            } else if (whichmodal == 'extrecomparison') {
                excelheader = "";
                excelheader = $('#out').html();
                excelheader = excelheader.split("::");
                excelheader = excelheader[0].split(",,");
                angular.element($("body")).scope().getvariant();
                modalanimate('#cari-extre-comparison');
                $('#CariInvoiceDetailBack').show();
            }
        }
    });

    $('#CariInvoiceDetailBack').click(function () {

        if (backparam == "home") {
            $('#cari-response-detail').hide();
            $('#cari-extre-comparison').hide();
            $('#CariInvoiceDetailBack').hide();
            $('#cari-extre-comparison-response').hide();
            $('#extreform').show();
            $('#CariInvoiceDetailModal .modal-dialog').removeClass('modal-large');
            $('#babsloadinggif').hide();
            $('#gjahrtext').text("");
            modalanimate('#extreform');
            $('#out').html('');
            $('#xlf').val("");
            $('#babs-warning').hide();
            $('#babs-warning').hide();
            $('#babs-hata1').hide();
            $('#babs-hata2').hide();
            refreshcards();
        } else if (backparam == "cariextre") {
            modalanimate('#cari-extre-comparison');
            $('#cari-extre-comparison-response').hide();
            $('#CariInvoiceDetailModal .modal-dialog').removeClass('modal-large');
            backparam = 'home';
        }

        $('#notFoundsCount').html('0');
        $('#excelNotFoundsCount').html('0');
        $('#extreErrorsCount').html('0');
        $('#extreComparedCount').html('0');
    });

    $('#CariInvoiceDetailClose').click(function () {

        $('#babsloadinggif').hide();
        $('#gjahrtext').text("");
        $('#out').html('');
        $('#xlf').val("");
        $('#notFoundsCount').html('0');
        $('#cari-extre-comparison-response').hide();
        refreshcards();

        $('#notFoundsCount').html('0');
        $('#excelNotFoundsCount').html('0');
        $('#extreErrorsCount').html('0');
    });

    $('#getCariInvDetailSscreen').click(function () {

        whichmodal = "extrequery";
        prapareForm();

    });

    function refreshcards() {

        $('.stackDrop2 .card').each(function () {
            if ($(this).html() != '') {
                $(this).remove();
            }
        });
        $('.acceptcard .card').each(function () {
            $(this).remove();
        });

        controlcolors();
    }

    function prapareForm() {

        $('.popover').hide();
        $('#cari-response-detail').hide();
        $('#CariInvoiceDetailBack').hide();
        $('#extreform').show();
        $('#CariInvoiceDetailModal .modal-dialog').removeClass('modal-large');
    }


    function babsDetailReview() {
        modalanimate('#babs-detail-review');
        $('#babs-response').css("display", "none");
        backparam = "response";
    }


    function gotosearchpage() {
        $('#babs-back-btn').css("display", "block");
        $('.progress-div').css("display", "none");
        $('#babs-form').css("display", "none");
        modalanimate('#babs-search');
    }

    function modalanimate(element) {

        $(element).css("display", "block");
        $(element).css("margin-top", "-100px");
        $(element).css("opacity", "0");
        $(element).animate({
            "margin-top": "0",
            "opacity": "1",
        }, 250, function () {
            $(element).css("opacity", "1");

        });
    }

    $('#drpdwnStatu').click(function () {
        $('#babs .modal-body').css('overflow', 'visible');
    });

    $('#drpdwnStatu1').click(function () {
        $('#babs .modal-body').css('overflow', 'hidden');
    });


    $('#babs-form-clear').click(function () {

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

    $(window).resize(function () {

        if ($(window).height() > 550) {

            setNewSize('.big-table-container', 300, '.babs-response-table tbody', 300, 65);
            setNewSize('.full-table-container', 350, '.babs-response-detail-table tbody', 350, 65);
            //setNewSize('.big-cari-detail-table-container', 400, '.cari-response-detail-table tbody', 400, 65);
            setNewSize('.cari-extre-compare-table-container', 430, '.cari-extre-compare-detail-table tbody', 430, 70);
            setNewSize('.full-report-table-container', 350, '.babs-report-table tbody', 350, 65);
            if (oldreccount > 9) {
                setNewSize('.oldrecModalBody', 350, '.oldrec-table tbody', 350, 65);
            }
        }
        if ($(window).width() > 1150) {
            $('#babsloadinggif').css('left', ($(window).width() / 2) - ($('#babsloadinggif').width() * 2) + "px");
            $('#babsloadinggif').css('top', ($(window).height() / 2) - ($('#babsloadinggif').height()) + "px");
        } else {
            $('#babsloadinggif').css('left', ($(window).width() / 2) - ($('#babsloadinggif').width() / 2) + "px");
            $('#babsloadinggif').css('top', ($(window).height() / 2) - ($('#babsloadinggif').height()) + "px");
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
        }, 150, function () {
            $('.menu').css('display', 'none');
            $('.menu-small').css('margin-left', '-60');
            $('.menu-small').css('opacity', '0');
            $('.menu-small').css('display', 'block');
            $('.menu-small').animate({
                "margin-left": "0",
                "opacity": "1",
            }, 150, function () { });
        });

        $('.content').animate({
            "margin-left": "60",
        }, 150, function () { });
    }

    function openmenu() {
        $('.menu').css('display', 'block');
        $('.content').animate({
            "margin-left": "220",
        }, 150, function () { });
        $('.menu').animate({
            "margin-left": "0",
            "opacity": "1",
        }, 150, function () { });
        $('.menu-small').css('display', 'none');

    }


    $('#reconciliation-oks-btn').click(function () {
        angular.element($(".wrapper")).scope().sendRecAnswer('ok');
    });

    function sendRecAnswer2(coming) {
        var formn = $('#reconciliation-formn').val();
        var guid = $('#reconciliation-guid').val();
        var parnr = $('#reconciliation-parnr').val();
        var seqno = $('#reconciliation-seqno').val();
        var rplyn = $('#AppRepliedBy').val(); /*cbastaci 190218*/

        rplyn = escape(rplyn);
        rplyn = convertCharCode(rplyn);

        $.ajax({
            url: "a005.htm?request=confirm",
            type: "post",
            data: { formn: formn, guid: guid, parnr: parnr, seqno: seqno, statu: '2', reasn: '', netwr: '', rplyn: rplyn },
            success: function (response) {
                response = response.replace(/\s/g, '');

                if (response == '0') {
                    $('#AcceptRepliedModal').modal('hide');
                    $('#AcceptModal').modal('show');
                    $('.reconciliation-response-close-btn').hide();

                    $.ajax({
                        url: "a005.htm?request=confirmMail",
                        type: "post",
                        data: { formn: formn, guid: guid, parnr: parnr, seqno: seqno },
                        success: function (response) {
                            response = response.replace(/\s/g, '');
                            if (response == '0') {
                                isMailSend = true;
                                $('#reconciliationMailSending').removeClass('fa').removeClass('fa-spinner').removeClass('fa-pulse').addClass('glyphicon-ok');
                                $('#reconciliationMailSending').css('color', '#7FBF19');
                                $('.reconciliation-response-close-btn').show();
                            }
                        },error: function (jqXHR, textStatus, errorThrown) { }
                    });
                }
            },error: function (jqXHR, textStatus, errorThrown) { }
        });
    }

    function attacreq(type) {
        var formn = $('#reconciliation-formn').val();
        $.ajax({
            url: "a005.htm?request=attacreq",
            type: "post",
            data: { formn: formn },
            success: function (response) {
                gv_attcount = response.replace(/\s/g, '');
                if (gv_attcount > 0) {
                    reqcontinue(type);
                } else {
                    $('#required-hata').removeAttr('style');
                }
            },error: function (jqXHR, textStatus, errorThrown) { }
        });
    }

    $('#reconciliation-no-btn').click(function () {
        if (gv_obadf == "") {
            reqcontinue('no');
        } else if (gv_obadf == "X") {
            attacreq('no');
        }
    });

    $('#reconciliation-auth-send_btn').click(function () {
        if ($('#AuthEmail')[0].required && $('#AuthEmail').val() === "" && $('#AuthEmail').parent().parent()[0].style.cssText != 'display: none;') {
            $('#required-hata_aut').removeAttr('style');
        } else if ($('#AuthResp')[0].required && $('#AuthResp').val() === "" && $('#AuthResp').parent().parent()[0].style.cssText != 'display: none;') {
            $('#required-hata_aut').removeAttr('style');
        } else {
            $('#required-hata_aut').removeAttr('style');
            $('#AuthModal').modal('toggle');
            angular.element($(".wrapper")).scope().sendRecAnswer('auth');
        }
    });

    function reqcontinue(type) {
        if ($('#denyReason')[0].required && $('#denyReason').val() === "" && $('#denyReason').parent().parent()[0].style.cssText != 'display: none;') {
            $('#required-hata').removeAttr('style');
        } else if ($('#RepliedBy')[0].required && ($('#RepliedBy').val() === "" && $('#RepliedBy').parent().parent()[0].style.cssText != 'display: none;')) {
            $('#required-hata').removeAttr('style');
        } else if ($('#denyAmount')[0].required && ($('#denyAmount').val() === "" || $('#denyAmount').val() === " 0,00 TRY") && $('#denyAmount').parent().parent()[0].style.cssText != 'display: none;') {
            $('#required-hata').removeAttr('style');
        } else if ($('#denyDcoun')[0].required && $('#denyDcoun').val() === "" && $('#denyDcoun').parent().parent()[0].style.cssText != 'display: none;') {
            $('#required-hata').removeAttr('style');
        } else {
            $('#required-hata').css('display', 'none');
            $('#DenyModal').modal('toggle');
            angular.element($(".wrapper")).scope().sendRecAnswer('no');
        }
    }

    $('.reconciliation-response-close-btn').click(function () {

        $('#reconciliation-not-btn').hide('fast');
        $('#reconciliation-ok-btn').hide('fast');
        $('#reconciliation-oks-btn').hide('fast');
        $('#reconciliation-auth-btn').hide('fast');
        $('#reconciliation-status').show('fast');
        if (mutabakat_tipi == '06' || mutabakat_tipi == '07') {
            window.location.href = window.location.href;
        } else {
            setInterval(function () {
                if (isMailSend) {
                    window.location.href = window.location.href;
                }
            }, 1000);
        }
    });

    $('#reconciliation-status-btn').click(function () {
        $('#reconciliation-status').hide('fast');
        $('#reconciliation-not-btn').show('fast');
        $('#reconciliation-ok-btn').show('fast');
        $('#reconciliation-auth-btn').show('fast');
    });

    $('#contact-mail-send').click(function () {

        var contactMail = $('#ContactMail').val();
        var contactMessage = $('#ContactMessage').val();
        var contactTel = $('#ContactTel').val();

        if (contactMail != '' && contactTel != '' && contactMessage != '') {
            $('#ContactError').hide('fast');

            $.ajax({
                url: "a005.htm?request=errorcontact",
                type: "post",
                data: { contactmail: contactMail, contacttel: contactTel, contactmessage: contactMessage },
                success: function (response) {
                    response = response.replace(/\s/g, '');
                    $('#reconciliationContact').modal('hide');
                    if (response == '0') {
                        $('#ContactSuccessModal').modal('show');
                    } else {
                        $('#ContactUnsuccessModal').modal('show');
                    }
                }, error: function (jqXHR, textStatus, errorThrown) {
                    $('#reconciliationContact').hide('show');
                    $('#ContactUnsuccessModal').modal('show');
                }
            });

        } else {
            $('#ContactError').show('fast');
        }
    });
});