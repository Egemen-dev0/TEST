<cfprocessingdirective pageencoding="utf-8">

<style>
    .cgty-header-left {
        width: 100%;
        height: 40px;
        padding-left: 15px;
        box-sizing: border-box;
        background-color: rgb(248, 226, 116);
        color: rgb(19, 30, 63);
        justify-content: left;
        font-weight:bold;
        align-items: center;
        display: flex;
        font-family: Poppins;
        font-size: 19px;
        border-radius: 4px;
    }

    .cgty-header-center {
        height: 40px;
        padding-left: 15px;
        box-sizing: border-box;
        background-color: rgb(19, 30, 63);
        color: white;
        justify-content: left;
        align-items: center;
        display: flex;
        font-family: Poppins;
        font-size: 19px;
        border-radius: 4px;
    }

    .cgty-header-right {
        height: 40px;
        padding-left: 15px;
        box-sizing: border-box;
        background-color: rgb(19, 30, 63);
        color: white;
        justify-content: left;
        align-items: center;
        display: flex;
        font-family: Poppins;
        font-size: 19px;
        border-radius: 4px;
    }

    .cgty-informations {
        display: flex;
        flex-direction: row;
        min-height: 40px;
        width: 100%;
        color: rgb(19, 30, 63);
        padding: 2%;
        box-sizing: border-box;
        font-family: Poppins;
        margin-top: 10px;
    }
    .cgty-in-left {
        width: 47.5%;
        display: flex;
        justify-content: left;
        align-items: center;
        font-size: 15px;
        margin-left: 2.5%;
    }
    .cgty-in-right {
        width: 47.5%;
        display: flex;
        justify-content: right;
        align-items: center;
        font-size: 15px;
        font-weight: bold;
        margin-right: 2.5%;
    }
    .in-right-txt {
        font-size: 15px;
        font-weight: bold;
    }
    .cgty-border-bottom {
        margin-top: 5px;
        border-bottom: 0.5px solid rgba(128, 128, 128, 0.582);
        width: 100%;
    }
    .tbi-header {
        height: 40px;
        padding-left: 15px;
        box-sizing: border-box;
        background-color: rgb(178, 34, 34);
        justify-content: center;
        align-items: center;
        display: flex;
        border-radius: 4px;
    }
    .tbi-logo {
        position: absolute;
        font-size:14px; 
        width:65%;
        font-family: Roboto, sans-serif;
        opacity: 0.8;
        display: flex;
        height: 40px;
        align-items: center;
        justify-content: left;
        color:white;
    }
    .tbi-header-tt {
        color: white;
        font-size: 15px;
        font-weight: bold;
        letter-spacing: 0.5px;
        font-family: Poppins;
    }
    .cgty-header-right {
        height: 40px;
        padding-left: 15px;
        box-sizing: border-box;
        background-color: #BEE1F7;
        color: rgb(19, 30, 63); 
        justify-content: center;
        font-weight:bold;
        align-items: center;
        display: flex;
        font-family: Poppins;
        font-size: 17px;
        border-radius: 4px;
    }
    .flex-row {
        display: flex;
        flex-direction: row;
        width: 350px;
        justify-content: space-between;
    }
    .cgty-button1-main {
        width: 100px;
        height: 30px;
        border-radius: 4px;
        box-sizing: border-box;
        font-size: 12.5px;
        font-weight: bold;
        background-color: #BEE1F7;
        box-shadow: 0.5px 1px 2px rgb(19, 30, 63)5d;
        color: rgb(19, 30, 63);
        display: flex;
        align-items: center;
        cursor: pointer;
        font-family: Poppins;
        padding: 0 5px 0 5px;
        box-sizing: border-box;
    }
    .cgty-button1-icon {
        width: 20px;
        display: flex;
        align-items: center;
        justify-content: center;
    }
    .cgty-button1 {
        width: 65px;
        margin-left: 5px;
    }
    .cgty-button2-main {
        width: 100px;
        height: 30px;
        border-radius: 4px;
        box-sizing: border-box;
        font-size: 12.5px;
        font-weight: bold;
        background-color: #F3F3F3;
        box-shadow: 0.5px 1px 2px rgb(19, 30, 63)5d;
        color: rgb(19, 30, 63);
        display: flex;
        align-items: center;
        cursor: pointer;
        font-family: Poppins;
        padding: 0 5px 0 5px;
        box-sizing: border-box;
    }
    .cgty-button2-icon {
        width: 20px;
        display: flex;
        align-items: center;
        justify-content: center;
    }
    .cgty-button2 {
        width: 65px;
        margin-left: 5px;
    }
    .ui-wrk-btn-success {
        background-color: rgb(178, 34, 34) !important;
        color: white !important;
        font-weight:bold;
    }
    .ui-wrk-btn:hover {
        background-color: rgb(178, 34, 34) !important;
        transition: .4s;
    }
    .tbi-no-click {
         pointer-events: none; 
         cursor: not-allowed;
    }
    .tbi-red{
        color: red;
        opacity: 0.5;
    }
    .tbi-opactiy {
        opacity: 0.4;
        user-select:none;
    }
    .tbi-basket-0{
        color: red !important;
        font-weight:bold;
    }
    .tbi-basket-1{
        color: black !important;
        font-weight:bold;
    }
</style>

<cfparam name="attributes.iid" default="">
<cfparam name="attributes.company" default="">
<cfparam name="attributes.company_id" default="">

<cfquery name="get_kantar_device" datasource="#dsn3#">
    SELECT KD.URL
        ,KD.ID
        ,KD.NAME
        ,KE.DEFAULTED
    FROM KANTAR_EMPLOYEE KE
    LEFT OUTER JOIN KANTAR_DEVICE KD ON KE.KANTAR_ID = KD.ID
    WHERE KE.EMPLOYEE_ID = #session.ep.userid#
        AND KE.DEFAULTED = 1
</cfquery>

<div class="ui-form-list">
    <div id="pageHeader" class="col col-12 text-left pageHeader font-green-haze">
        <span class="pageCaption font-green-sharp bold" style="cursor:pointer;" onclick="javascript:gizle_goster_basket(upd_purchase);">Kantar Yeni Kayıt</span>
        <div id="pageTab" class="pull-right">
            <nav class="detailHeadButton" id="tabMenu">
                <ul>
                    <li class="dropdown">
                        <a href="index.cfm?fuseaction=tbi.kantar_report_list" target="_blank" title="Liste"><i class="icon-list-ul"></i></a>
                    </li>
                    <li class="dropdown">
                        <a href="index.cfm?fuseaction=tbi.kantar_head" target="_blank" title="Ekle"><i class="icon-add"></i></a>
                    </li>
                    <li class="dropdown">
                        <a onclick="device_add_control()" href="javascript:;" title="Kaydet"><i class="icon-check"></i></a>
                    </li>
                </ul>
            </nav>
        </div>
    </div>
    
    <div class="col col-3 col-md-3 col-sm-3 col-xs-12 css-menu">
        <cf_box>
            <div class="col col-12 col-md-12 col-sm-12 col-xs-12 css-menu">
                <div class="ui-form-list" style=" border-radius: 5px 5px 5px 5px; background-color:rgb(252, 189, 48);">
                    <div class="form-group col col-5 col-md-5 col-sm-6 col-xs-12">
                        <label style="display: flex; align-items: center; height:10mm; font-weight:bold; color: rgb(19, 30, 63); font-size:14px;">Açık&nbsp;Kantar&nbsp;Belgeleri</label>
                    </div>
                    <div class="form-group col col-5 col-md-5 col-sm-6 col-xs-12" style="display: flex; align-items: center; height:10mm;">
                        <input type="text" name="search" id="search" onKeyUp="get_search(this.value)" value="" style="height:8mm; font-size:15px; border-radius: 10px 10px 10px 10px;" placeholder="Filtre">
                    </div>
                    <div class="form-group col col-2 col-md-2 col-sm-6 col-xs-12">
                        <label style="display: flex; justify-content: center; align-items: center; height:10mm; width:100%;">
                            <span class="icn-md wrk-uF0224" onClick="window.location.href='<cfoutput>#request.self#</cfoutput>?fuseaction=tbi.kantar_head';" style="font-size:14px !important; color: rgb(0, 22, 30); cursor: pointer;"></span>
                        </label>
                    </div>
                </div>
                <!--- Gereksiz Boşluk --->
                    <div class="ui-form-list">
                        <div class="form-group col col-12 col-md-12 col-sm-12 col-xs-12"></div>
                    </div>
                    <div class="ui-form-list">
                        <div class="form-group col col-12 col-md-12 col-sm-12 col-xs-12"></div>
                    </div>
                <!--- Gereksiz Boşluk --->
                <cfquery name="tbi_selected_dep" datasource="#dsn3#">
                    SELECT 
                        EP.BRANCH_ID
                    FROM
                        #dsn#.EMPLOYEE_POSITION_DEPARTMENTS EP
                    WHERE 
                        EP.POSITION_CODE = #session.ep.POSITION_CODE#
                        AND EP.OUR_COMPANY_ID = #session.ep.company_id#
                </cfquery>
                <cfquery name="kantar_list" datasource="#dsn#">
                    SELECT 
                        KH.KANTAR_ID
                        ,KH.KANTAR_NO
                        ,KH.VEHICLE_PLAQUE
                        ,KH.PROCESS_CAT
                        ,KH.ACTION_ID
                        ,ISNULL(C.FULLNAME,KH.COMPANY_NAME) AS COMPANY_NAME
                    FROM 
                        TBI_KANTAR_HEAD KH
                        LEFT OUTER JOIN COMPANY AS C ON C.COMPANY_ID = KH.COMPANY_ID
                    WHERE
                        KH.PROCESS_ID <> 4
                        AND KH.BRANCH_ID = <cfif len(tbi_selected_dep.BRANCH_ID)>#tbi_selected_dep.BRANCH_ID#<cfelse>1</cfif>
                        AND KH.IS_ACTIVE = 1
                    ORDER BY
                        KH.RECORD_EMP DESC
                </cfquery>
                <div class="col col-12 col-md-12 col-sm-12 col-xs-12 css-menu" id="get_kantar">
                    <cfoutput query="kantar_list">
                        <div class="ui-form-list">
                            <div class="col col-3 col-md-3 col-sm-3 col-xs-12"> 
                                <label style="display: flex; justify-content: center; align-items: center; height:10mm;"> 
                                    <img src="css/assets/icons/catalyst-icon-svg/ctl-trucking.svg" width="40px" height="40px"> 
                                </label> 
                            </div> 
                            <div class="col col-9 col-md-9 col-sm-9 col-xs-12" onclick="kantar_sumbit('#KANTAR_ID#')"> 
                                <label id="kantar_#KANTAR_ID#" style="display: flex; justify-content: left; cursor: pointer; align-items: center; border-radius: 10px 10px 10px 10px; background-color:rgb(174, 213, 129); border:groove; border-color:rgb(174, 213, 129); font-weight:bold; color:rgb(14, 30, 63);  font-size:12px; min-height:10mm;">
                                    &nbsp;&nbsp;&nbsp;#KANTAR_NO# - #VEHICLE_PLAQUE#<br>
                                    <cfif len(kantar_list.COMPANY_NAME)>
                                        &nbsp;&nbsp;&nbsp;#kantar_list.COMPANY_NAME#
                                    <cfelseif kantar_list.PROCESS_CAT eq 1>
                                        <cfquery name="company_list" datasource="#dsn#">
                                            SELECT 
                                                C.COMPANY_ID
                                                ,C.FULLNAME
                                            FROM 
                                                CatalystErpp_1.ORDERS O
                                                INNER JOIN CatalystErpp.COMPANY C ON C.COMPANY_ID = O.COMPANY_ID
                                            WHERE 
                                                O.ACTION_ID = #kantar_list.ACTION_ID#
                                            GROUP BY 
                                                C.COMPANY_ID,C.FULLNAME
                                        </cfquery>
                                        <cfset tbi_tmp = 1>
                                        <cfloop query="company_list">
                                            &nbsp;&nbsp;&nbsp;#LEFT(company_list.FULLNAME,25)#<cfif company_list.recordCount neq tbi_tmp><br></cfif>
                                            <cfset tbi_tmp += 1>
                                        </cfloop>
                                    <cfelseif kantar_list.PROCESS_CAT eq 2>
                                        <cfquery name="company_list" datasource="#dsn#">
                                            SELECT 
                                                C.COMPANY_ID
                                                ,C.FULLNAME
                                            FROM 
                                                CatalystErpp_1.TBI_SHIPMENT_HEAD SH
                                                INNER JOIN CatalystErpp_1.TBI_SHIPMENT_ROW SR ON SH.SHIPMENT_ID = SR.SHIPMENT_ID
                                                INNER JOIN CatalystErpp_1.ORDER_ROW ORR ON ORR.ORDER_ROW_ID = SR.ORDER_ROW_ID
                                                INNER JOIN CatalystErpp_1.ORDERS O ON O.ORDER_ID = ORR.ORDER_ID
                                                INNER JOIN CatalystErpp.COMPANY C ON C.COMPANY_ID = O.COMPANY_ID
                                            WHERE 
                                                SH.BARCODE_ID = #kantar_list.ACTION_ID#
                                                AND SH.IS_ACTIVE = 1
                                            GROUP BY 
                                                C.COMPANY_ID,C.FULLNAME
                                        </cfquery>
                                        <cfset tbi_tmp = 1>
                                        <cfloop query="company_list">
                                            &nbsp;&nbsp;&nbsp;#LEFT(company_list.FULLNAME,25)#<cfif company_list.recordCount neq tbi_tmp><br></cfif>
                                            <cfset tbi_tmp += 1>
                                        </cfloop>
                                    </cfif>
                                </label>
                            </div>
                        </div>  
                    </cfoutput>
                </div>
            </div>
        </cf_box>
    </div>
    
    <div class="col col-9 col-md-9 col-sm-9 col-xs-12">
        <cfform name="add_kantar" method="post" action="#request.self#?fuseaction=tbi.add_kantar_head">
            <input type="hidden" name="first_weight" id="first_weight" value="0">
            <input type="hidden" name="last_weight" id="last_weight" value="0">
            <input type="hidden" name="net_weight" id="net_weight" value="0">
            <cf_box>
                <div class="col col-8 col-md-8 col-sm-8 col-xs-12">
                    <div class="tbi-header">
                        <div class="tbi-logo">
                            <img src="/AddOns/tbi/device/images/tubes.png" alt="logo" style="width:25px;">&nbsp;&nbsp;<b style="margin-top:5px;">Tekman Metal</b>
                        </div>
                        <div class="tbi-header-tt"> 
                            <img src="/AddOns/tbi/device/images/icon7.svg" alt="logo" style="width:40px;  margin-top:-3px;">
                            &nbsp;PERSONEL KONTROL
                        </div>
                    </div>
                    <!--- Gereksiz Boşluk --->
                        <div class="ui-form-list">
                            <div class="form-group col col-12 col-md-12 col-sm-12 col-xs-12"></div>
                        </div>
                        <div class="ui-form-list">
                            <div class="form-group col col-12 col-md-12 col-sm-12 col-xs-12"></div>
                        </div>
                    <!--- Gereksiz Boşluk --->
                    <div class="ui-form-list">
                        <div class="form-group col col-6 col-md-6 col-sm-6 col-xs-12">
                            <div class="col col-4 col-md-4 col-sm-4 col-xs-12">
                                <label style="font-weight:bold; color:rgb(19, 30, 63);">Süreç</label>
                            </div>
                            <div class="col col-8 col-md-8 col-sm-8 col-xs-12" style="pointer-events: none;">
                                <select id="process_id" name="process_id">
                                    <option value="1">YENİ KAYIT</option>
                                    <option value="2">1.TARTIM</option>
                                    <option value="3">DEPO YÜKLEME</option>
                                    <option value="4">TAMAMLANDI</option>
                                </select>
                            </div>
                        </div>
                        <div class="form-group col col-6 col-md-6 col-sm-6 col-xs-12">
                            <div class="col col-4 col-md-4 col-sm-4 col-xs-12">
                                <label style="font-weight:bold; color:rgb(19, 30, 63);">İşlem Tipi</label>
                            </div>
                            <div class="col col-8 col-md-8 col-sm-8 col-xs-12">
                                <select id="process_cat" name="process_cat" onchange="list_filter(this.value);">
                                    <option value="0">Seçiniz</option>
                                    <option value="1">ALIŞ</option>
                                    <option value="2" selected>SATIŞ</option>
                                    <option value="3">HURDA SEVK</option>
                                    <option value="4">TRANSFER</option>
                                    <option value="5">ALIŞ (ESKİ)</option>
                                    <option value="6">SATIŞ (ESKİ)</option>
                                </select>
                            </div>
                        </div>
                    </div>
                    <div class="ui-form-list">
                        <div class="form-group col col-6 col-md-4 col-sm-4 col-xs-12">
                            <div class="col col-4 col-md-4 col-sm-4 col-xs-12">
                                <label style="font-weight:bold; color: rgb(19, 30, 63);">Araç Yetkili TC</label>
                            </div>
                            <div class="col col-8 col-md-8 col-sm-8 col-xs-12">
                                <input  type="text" name="car_yetkili_tc" id="car_yetkili_tc" value="" maxlength="11" onfocusout="getIdentityNumber();"  oninput="this.value=this.value.replace(/[^0-9]+/g, '');">
                            </div>
                        </div>
                        <div class="form-group col col-6 col-md-6 col-sm-6 col-xs-12">
                            <div class="col col-4 col-md-4 col-sm-4 col-xs-12">
                                <label style="font-weight:bold; color:rgb(19, 30, 63);">Belge No</label>
                            </div>
                            <div class="col col-8 col-md-8 col-sm-8 col-xs-12">
                                <input type="text" value="" readonly>
                            </div>
                        </div>
                    </div>
                    <div class="ui-form-list">
                        <div class="form-group col col-6 col-md-4 col-sm-4 col-xs-12" id="disabled">
                            <div class="col col-4 col-md-4 col-sm-4 col-xs-12">
                                <label style="font-weight:bold; color: rgb(19, 30, 63);">Araç Yetkilisi</label>
                            </div>
                            <div class="col col-8 col-md-8 col-sm-8 col-xs-12">
                                <input type="text" name="car_yetkili" id="car_yetkili" value="" style="text-transform: uppercase;"> 
                            </div>
                        </div>
                        <div class="form-group col col-6 col-md-6 col-sm-6 col-xs-12" id="barcode_box">
                            <div class="col col-4 col-md-4 col-sm-4 col-xs-12">
                                <label style="font-weight:bold; color:rgb(19, 30, 63);" id="barcode_box-text">Barkod</label>
                            </div>
                            <div class="col col-8 col-md-8 col-sm-8 col-xs-12">
                                <div class="input-group">
                                    <input type="hidden" name="barcod_id" id="barcod_id" value=""/>
                                    <input type="text" name="barcod_name" id="barcod_name" value="" readonly/>
                                    <span class="input-group-addon icon-ellipsis btnPointer" onClick="windowopen('<cfoutput>#request.self#?fuseaction=tbi.popup_barcode&is_box=1&box_type=' + document.getElementById('process_cat').value + '&status=1</cfoutput>','longpage')"></span>
                                </div>
                            </div>
                        </div>
                        <div class="form-group col col-6 col-md-6 col-sm-6 col-xs-12" id="company_box" style="display:none;">
                            <div class="col col-4 col-md-4 col-sm-4 col-xs-12">
                                <label style="font-weight:bold; color:#0E1E3F;">Cari Hesap</label>
                            </div>
                            <div class="col col-8 col-md-8 col-sm-8 col-xs-12">
                                <div class="input-group">
                                    <input type="hidden" name="company_id" id="company_id" value="">
                                    <input type="text" name="company" id="company" style="width:100px; text-transform: uppercase;" value="" autocomplete="off">
                                    <span class="input-group-addon btnPointer icon-ellipsis" onClick="windowopen('<cfoutput>#request.self#?fuseaction=objects.popup_list_pars&field_comp_name=add_kantar.company&field_comp_id=add_kantar.company_id&select_list=2,3</cfoutput>&keyword='+encodeURIComponent(document.add_kantar.company.value),'list')"></span>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="ui-form-list">
                        <div class="form-group col col-6 col-md-4 col-sm-4 col-xs-12">
                            <div class="col col-4 col-md-4 col-sm-4 col-xs-12">
                                <label style="font-weight:bold; color: rgb(19, 30, 63);">Doğum Yılı</label>
                            </div>
                            <div class="col col-8 col-md-8 col-sm-8 col-xs-12">
                                <input type="text" name="birthday" id="birthday" value="" maxlength="4" oninput="this.value=this.value.replace(/[^0-9\\,]+/g, '');" align="right">
                            </div>
                        </div>
                        <div class="form-group col col-6 col-md-6 col-sm-6 col-xs-12">
                            <div class="col col-4 col-md-4 col-sm-4 col-xs-12">
                                <label style="font-weight:bold; color:rgb(19, 30, 63);">Plaka</label>
                            </div>
                            <div class="col col-8 col-md-8 col-sm-8 col-xs-12">
                                <input type="text" style="text-transform: uppercase;" name="plaque" id="plaque" value="">
                            </div>
                        </div>
                       
                    </div>
                    <div class="ui-form-list">
                        <div class="form-group col col-6 col-md-6 col-sm-6 col-xs-12">
                            <div class="col col-4 col-md-4 col-sm-4 col-xs-12">
                                <label style="font-weight:bold; color:rgb(19, 30, 63);">Telefon</label>
                            </div>
                            <div class="col col-8 col-md-8 col-sm-8 col-xs-12">
                                <input type="text" name="phone_info" id="phone_info" value="" oninput="this.value=this.value.replace(/[^0-9\\,]+/g, '');">
                            </div>
                        </div>
                        <div class="form-group col col-6 col-md-6 col-sm-6 col-xs-12">
                            <div class="col col-4 col-md-4 col-sm-4 col-xs-12">
                                <label style="font-weight:bold; color:#0E1E3F;" id="sales_label">Sevkiyat No</label>
                            </div>
                            <div class="col col-8 col-md-8 col-sm-8 col-xs-12">
                                <input type="text" style="text-transform: uppercase;" name="product_info" id="product_info" value="" readonly>
                            </div>
                        </div>
                    </div>
                    <div class="ui-form-list">
                        <div class="form-group col col-12 col-md-12 col-sm-12 col-xs-12">
                            <div class="col col-2 col-md-2 col-sm-2 col-xs-12">
                                <label style="font-weight:bold; color: rgb(19, 30, 63);">Açıklama</label>
                            </div>
                            <div class="col col-10 col-md-10 col-sm-10 col-xs-12">
                                <input type="text" name="comment" id="comment" value="">
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col col-4 col-md-4 col-sm-4 col-xs-12 css-menu" style="background-color: rgb(245, 252, 255);">
                    <div class="cgty-header-right"> TARTIM BİLGİLERİ </div>
                    <div class="ui-form-list">
                        <div class="form-group col col-12 col-md-12 col-sm-12 col-xs-12"></div>
                    </div>
                    <div class="ui-form-list">
                        <div class="form-group col col-12 col-md-12 col-sm-12 col-xs-12"></div>
                    </div>
                    <div class="ui-form-list">
                        <div class="form-group col col-12 col-md-12 col-sm-12 col-xs-12">
                            <div class="col col-4 col-md-4 col-sm-12 col-xs-12">
                            </div>
                            <div class="col col-3 col-md-3 col-sm-12 col-xs-12">
                                <label style="font-weight:bold; color:rgb(19, 30, 63);">İlk Tartım</label>
                            </div>
                            <div class="col col-5 col-md-5 col-sm-12 col-xs-12">
                                <input type="text" class="moneybox" style="color:red; font-weight:bold;" name="first_weight_text" id="first_weight_text" value="0 KG" onkeyup="return(FormatCurrency(this,event,0));" onchange="fast_weight(this.value)" readonly>
                            </div>
                        </div>
                    </div>
                    <div class="ui-form-list">
                        <div class="form-group col col-12 col-md-12 col-sm-12 col-xs-12">
                            <div class="col col-4 col-md-4 col-sm-12 col-xs-12">
                            </div>
                            <div class="col col-3 col-md-3 col-sm-12 col-xs-12">
                                <label style="font-weight:bold; color:rgb(19, 30, 63);">Son Tartım</label>
                            </div>
                            <div class="col col-5 col-md-5 col-sm-12 col-xs-12"> 
                                <input type="text" class="moneybox" style="color:red; font-weight:bold;" name="last_weight_text" id="last_weight_text" value="0 KG" readonly>
                            </div>
                        </div>
                    </div>
                    <div class="ui-form-list">
                        <div class="form-group col col-12 col-md-12 col-sm-12 col-xs-12">
                            <div class="col col-4 col-md-4 col-sm-12 col-xs-12">
                            </div>
                            <div class="col col-3 col-md-3 col-sm-12 col-xs-12">
                                <label style="font-weight:bold; color:rgb(19, 30, 63);">Net KG</label>
                            </div>
                            <div class="col col-5 col-md-5 col-sm-12 col-xs-12">
                                <input type="text" class="moneybox" style="color:red; font-weight:bold;" name="net_weight_text" id="net_weight_text" value="0 KG" readonly>
                            </div>
                        </div>
                    </div>
                    <div class="ui-form-list">
                        <div class="form-group col col-12 col-md-12 col-sm-12 col-xs-12">
                            <div class="col col-4 col-md-4 col-sm-4 col-xs-12">
                                <label style="font-weight:bold; color:rgb(19, 30, 63);">Kantar Cihazı</label>
                            </div>
                            <div class="col col-8 col-md-8 col-sm-8 col-xs-12">
                                <input type="hidden" name="kantar_devices_url" id="kantar_devices_url" value="<cfoutput>#get_kantar_device.URL#</cfoutput>">
                                <select name="device_id" id="device_id">
                                    <option value="0">Seçiniz</option>
                                    <cfoutput query="get_kantar_device">
                                        <option value="#ID#"<cfif DEFAULTED eq 1>selected</cfif>>#NAME#</option>
                                    </cfoutput>
                                </select>
                            </div>
                        </div>
                    </div>
                    <div class="ui-form-list">
                        <div class="form-group col col-12 col-md-12 col-sm-12 col-xs-12">
                            <div class="col col-4 col-md-4 col-sm-4 col-xs-12">
                                <br><label style="font-weight:bold; color:rgb(19, 30, 63);">Aktif / Pasif</label>
                            </div>
                            <div class="col col-4 col-md-4 col-sm-4 col-xs-12" style="pointer-events: none;">
                                <div class="checkbox checbox-switch">
                                    <br>
                                    <label>
                                        <input type="checkbox" name="tbi_active" id="tbi_active" value="1" <cfif 1 eq 1>checked="checked"</cfif>>
                                        <span></span>
                                    </label>
                                </div>
                            </div>
                            <div class="col col-3 col-md-3 col-sm-4 col-xs-12" style="margin-top:15px;" onclick="first_ref()">
                                <font size="5" style="color:rgb(7, 53, 88); cursor: pointer;"><span class="icn-md fa fa-refresh"></span></font>
                            </div>
                        </div>
                    </div>
                    <div class="ui-form-list" style="height:2mm;"></div>
                </div>
                <div class="col col-12">
                    <div class="form-group col col-12 col-md-12 col-sm-12 col-xs-12" >
                        <div class="ui-form-list-btn col-12" class="pull-right">
                            <div class="cgty-button1-main" style="margin-top:6px" onclick="tartimAl();">
                                <div class="cgty-button1-icon">
                                    <img src="/AddOns/tbi/device/images/icon8.svg" alt="Icon" width="60%">
                                </div>
                                <div class="cgty-button1"> Tartım Al </div>
                            </div>&nbsp;&nbsp;&nbsp;
                            <cf_workcube_buttons is_upd='0' add_function='device_add_control()'>
                        </div>
                    </div>
                </div>
            </cf_box>
            <input type="hidden" name="basket_elements_row" id="basket_elements_row" value="1">
            <div class="col col-12" id="sale_table">
                <cf_box title="Basket Bölümü">
                    <cf_grid_list>
                        <thead>
                            <th></th>
                            <th>Cari Hesap</th>
                            <th>Sipariş No</th>
                            <th>Ürün</th>
                            <th>Miktar</th>
                            <th>Birim</th>
                            <th>Tartım</th>
                            <th>Tartım KG</th>
                        </thead>
                        <tbody id="deviceBody"></tbody>
                    </cf_grid_list>
                </cf_box>
            </div>
            <div class="col col-12" id="pur_table" style="display:none;">
                <cfquery name="emp_location" datasource="#dsn3#">
                    SELECT EMPLOYEE_ID,EMPLOYEE_NAME,BRANCH_ID,DEPARTMENT_ID,LOCATION_ID,LOCATION_NAME FROM KANTAR_WAREHOUSE WHERE EMPLOYEE_ID = #session.ep.userid#
                </cfquery>
                <cf_box title="Basket Bölümü">
                    <div id="basket_main_div">
                        <div class="ui-scroll">
                        <table class="ui-table-list ui-form" id="basket">
                            <thead>
                                <tr>
                                    <th></th>
                                    <th>Lokasyon</th>
                                    <th>Açıklama</th>
                                    <th>Tartım</th>
                                </tr>
                            </thead>
                            <tbody id="table_body">
                                <cfoutput>
                                    <tr id="row1">
                                        <td align="center" class="small">
                                            <b><i class="fa fa-minus" onclick="first_row();"></i></b>
                                        </td>
                                        <td>
                                            <div class="input-group" onClick="pencere_ac_warehause(1);">
                                                <input type="hidden" name="branch_id1" id="branch_id1" value="#emp_location.BRANCH_ID#">
                                                <input type="hidden" name="deliver_loc_id1" id="deliver_loc_id1" value="#emp_location.LOCATION_ID#">
                                                <input type="hidden" name="deliver_dept_id1" id="deliver_dept_id1" value="#emp_location.DEPARTMENT_ID#">
                                                <input type="text" style="width:98%;" name="deliver_dept_name1" id="deliver_dept_name1" value="#emp_location.LOCATION_NAME#" readonly>
                                                <span class="input-group-addon icon-ellipsis"></span>
                                            </div>
                                        </td>
                                        <td>
                                            <div class="input-group" style="width:98%;">
                                                <input type="text" style="width:98%;" name="note1" id="note1" value="">
                                            </div>
                                        </td>
                                        <td class="small">
                                            <div class="input-group">
                                                <input type="hidden" name="row_weight1" id="row_weight1" value="0">
                                                <input type="text" style="color:red; font-weight:bold;" class="moneybox" name="row_weight_text1" id="row_weight_text1" value="0 KG" readonly>
                                            </div>
                                        </td>
                                    </tr>
                                </cfoutput>
                            </tbody>
                        </table>
                        </div>
                    </div>
                </cf_box>
            </div>
        </cfform>
    </div>
</div>
<script src="/AddOns/tbi/extensions/swettalert.js"></script>
<script>
    let isRequestRunning = false;

    function list_filter(type) {
        if (type == 1 || type == 2) {
            document.getElementById("barcode_box").style.display = "";
            document.getElementById("sale_table").style.display = "";
            document.getElementById("pur_table").style.display = "none";
            document.getElementById("company_box").style.display = "none";
        } 
        else{
            document.getElementById("barcode_box").style.display = "none";
            document.getElementById("sale_table").style.display = "none";
            document.getElementById("pur_table").style.display = "";
            document.getElementById("company_box").style.display = "";
        }

        if (type == 1) {
            document.getElementById("barcode_box-text").innerText = "Sipariş";
        } 
        else if (type == 2) {
            document.getElementById("barcode_box-text").innerText = "Barkod";
        }

        if (type == 2) {
            document.getElementById("sales_label").innerText = "Sevkiyat No";
            document.getElementById("product_info").readOnly = true;
            document.getElementById("product_info").value = "";
        } 
        else{
            document.getElementById("sales_label").innerText = "Malzeme Cinsi";
            document.getElementById("product_info").readOnly = false;
        }

        $("#barcod_id").val("");
        $("#barcod_name").val("");
        document.getElementById("deviceBody").innerHTML="";

        if (type == 3) {
            $("#first_weight_text").prop("readonly", false);
        }
        else {
            $("#first_weight_text").prop("readonly", true);
            $("#first_weight_text").val("0 KG");
            $("#first_weight").val(0);
        }
    }

    function fast_weight(value) {
        if (!value) return 0;

        value = value.replace(/[^\d.,-]/g, '');

        value = value.replaceAll('.','').replaceAll(',','.');

        let deger = parseFloat(value) || 0;

        $("#first_weight_text").val(""+formatTL(deger)+" KG");
        $("#first_weight").val(deger);
    }

    function formatTL(number) {
        return new Intl.NumberFormat("tr-TR", {
            minimumFractionDigits: 0,
            maximumFractionDigits: 0,
            useGrouping: true
        }).format(number);
    }

    function first_ref() {
        $("#first_weight").val(0); //res
        $("#first_weight_text").val(0+" KG");
    }

    function normalizeTR(str) {
        return str
            .normalize("NFD")                 // Unicode parçala
            .replace(/[\u0300-\u036f]/g, "")  // gizli nokta & aksanları sil
            .toLowerCase()
            .replace(/ı/g, "i");
    }

    function get_search(value) {
        const search = normalizeTR(value.trim());

        const items = document.querySelectorAll('#get_kantar .ui-form-list');

        items.forEach(item => {
            const label = item.querySelector('label[id^="kantar_"]');
            if (!label) return;

            const text = normalizeTR(label.textContent);

            item.style.display = text.includes(search) ? '' : 'none';
        });
    }

    function first_row(params) {
        Swal.fire("Kayıt Silinemez !")
        return false;
    }

    function disable_data_buttons(){
        let buttons = $(".cgty-button1-main");
            buttons.each((button)=>{
            buttons[button].classList.add('tbi-no-click');
            buttons[button].classList.add('tbi-opactiy');
        });
        
    }

    function enable_data_buttons(){
        let buttons = $(".cgty-button1-main");
            buttons.each((button)=>{
            buttons[button].classList.remove('tbi-no-click');
            buttons[button].classList.remove('tbi-opactiy');
        });
    }

    function tartimAl(params) {
        disable_data_buttons();
        let kantar_id = $("#device_id").val();
        let kntUrl = $("#kantar_devices_url").val();
        if(kntUrl == ''){
            enable_data_buttons(); 
            Swal.fire("Size atanmış bir kantar bulunmamaktadır. Lütfen sistem yöneticinizle iletişime geçiniz!");
            return false;
        }
        $.ajax({
            timeout: 50000,
            method: "GET",
            crossDomain:true,
            url: kntUrl,
            success: function(response) {
                if (typeof response == 'string') {
                    response = response.trim();
                    if (response == 'error') {
                        alert("Kantar hatası!");
                        return false;
                    }
                    response = parseFloat(response) || parseFloat(0);
                }
                $("#first_weight").val(response);
                $("#first_weight_text").val(response+" KG");
                enable_data_buttons(); 
                console.log(response);
            },
            error: function(xhr) {
                console.log(xhr);
                alert("Kantardan düzgün veri alınamadı!");
                console.log("error calıstı");
                hasError = true;
            }
        });
    }

    function pencere_ac_warehause(no) {	
        openBoxDraggable('<cfoutput>#request.self#</cfoutput>?fuseaction=tbi.popup_warehouse_names&siraNo='+no,'','ui-draggable-box-small');
    }

    function SetWarehouse(branch_id,department_id,location_id,names,row_number,modal_id) {
        $("#branch_id"+row_number).val(branch_id);
        $("#deliver_loc_id"+row_number).val(location_id);
        $("#deliver_dept_id"+row_number).val(department_id);
        $("#deliver_dept_name"+row_number).val(names); 
        closeBoxDraggable(modal_id);
    }

    function kantar_sumbit(params) {	
        var return_adress = "<cfoutput>#request.self#</cfoutput>?fuseaction=tbi.kantar_head_upd&iid="+params
        window.location.href=return_adress;
    }

    function getIdentityNumber() {
        var identity = $("#car_yetkili_tc").val();
        
        if (identity.length == 11) {
            if (isRequestRunning) {
                alert("Devam eden işlem var! Lütfen Bekleyiniz...");
                return;
            }

            isRequestRunning = true;

            let payload = {
                identity: identity
            };

            $.ajax({
                url: 'AddOns/tbi/device/api/kantar.cfc?method=get_identity&returnFormat=json',
                type: 'POST',
                data: payload,
                success: function(set) {
                    let result = JSON.parse(set);

                    if (result == 'ERROR') {
                        console.log("Müşteri bilgisi alınamadı!");
                    }
                    else {
                        if (result.DATA.length != 0) {
                            $("#car_yetkili").val(result.DATA[0][0]);
                            $("#birthday").val(result.DATA[0][1]);
                            $("#phone_info").val(result.DATA[0][2]);
                        }
                    }
                },
                error: function(xhr, opt, err) {
                    console.log("Hata:", err);
                },
                complete: function () {
                    isRequestRunning = false;
                }
            });
        }
    }

    function device_add_control() {
        let process_type = $("#process_id").val();
        if(process_type == 2 && document.getElementById("barcod_id").value == ''){
            Swal.fire(
                'Barkod!',
                'LÜTFEN BARKOD GİRİNİZ !!!',
                'error'
            )
            return false;
        }
        if(document.getElementById("plaque").value == ''){
            Swal.fire(
                'Plaka!',
                'LÜTFEN PLAKA GİRİNİZ !!!',
                'error'
            )
            return false;
        }
        if(document.getElementById("process_cat").value == 0){
            Swal.fire(
                'İşlem Tipi!',
                'LÜTFEN İŞLEM TİPİ SEÇİNİZ !!!',
                'error'
            )
            return false;
        }

        if(document.getElementById("first_weight").value == 0){
            Swal.fire(
                'İlk Tartım!',
                'LÜTFEN TARTIM ALINIZ !!!',
                'error'
            )
            return false;
        }

        let process_cat =  $("#process_cat").val();

        if (process_cat == 1 || process_cat == 2) {
            if (process_cat == 2) {
                let car_yetkili_tc = $("#car_yetkili_tc").val();

                if(car_yetkili_tc == '' || Number(car_yetkili_tc.length) < 11){
                    Swal.fire(
                        'TC Kimlik!',
                        'LÜTFEN ARAÇ YETKİLİSİNİN TC KİMLİK BİLGİLERİNİ DOLDURUNUZ !!!',
                        'error'
                    )
                    return false;
                }
            }

            let car_yetkili = $("#car_yetkili").val();

            if(car_yetkili == '' || Number(car_yetkili.length) < 2){
                Swal.fire(
                    'Yetkili!',
                    'LÜTFEN ARAÇ YETKİLİSİNİN İSİM SOYİSİM BİLGİLERİNİ DOLDURUNUZ !!!',
                    'error'
                )
                return false;
            }

            let phone_info = $("#phone_info").val();

            if(phone_info == '' || Number(phone_info.length) < 10){
                Swal.fire(
                    'Yetkili!',
                    'LÜTFEN ARAÇ YETKİLİSİNİN TELEFON BİLGİSİNİ DOLDURUNUZ !!!',
                    'error'
                )
                return false;
            }
        }
    }
</script>