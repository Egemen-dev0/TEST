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
    .tbi_button {
        background-color: rgb(174, 213, 129)!important;
        color: rgb(10, 34, 60)  !important;
        transition: .4s;
        height:30px;
        padding: 0 15px;
        margin:5px 0 0 5px;
        justify-content: center;
        align-items: center;
        display: flex;
        border-radius: 7px 7px 7px 7px;
        cursor:pointer;
    }
    .print-main {
        width: 100%;
        display: flex;
        align-items: center;
        justify-content: center;
        height: 20px;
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
</cfquery>

<cfquery name="get_kantar_post" datasource="#dsn3#">
    SELECT 
        KANTAR_ID
        ,KANTAR_NO
        ,BRANCH_ID
        ,PROCESS_CAT
        ,PROCESS_ID
        ,ACTION_ID
        ,ACTION_NO
        ,VEHICLE_IDENTY
        ,VEHICLE_NAME
        ,VEHICLE_DAY
        ,VEHICLE_PLAQUE
        ,VEHICLE_PHONE
        ,FIRST_WEIGHT
        ,LAST_WEIGHT
        ,NET_WEIGHT
        ,DEVICE_ID
        ,COMPANY_ID
        ,COMPANY_NAME
        ,PRODUCT_INFO
        ,COMMENT
        ,IS_ACTIVE
        ,RECORD_DATE
        ,RECORD_EMP
        ,UPDATE_DATE
        ,UPDATE_EMP
    FROM 
        #dsn#.TBI_KANTAR_HEAD
    WHERE 
        KANTAR_ID = #attributes.iid#
</cfquery>

<cfquery name="emp_location" datasource="#dsn3#">
    SELECT EMPLOYEE_ID,EMPLOYEE_NAME,BRANCH_ID,DEPARTMENT_ID,LOCATION_ID,LOCATION_NAME FROM KANTAR_WAREHOUSE WHERE EMPLOYEE_ID = #session.ep.userid#
</cfquery>

<cfif attributes.iid neq ''>
    <title>Kantar : <cfoutput>#attributes.iid#</cfoutput></title> 
<cfelse>
    <title>Kantar</title> 
</cfif>
<cfset tbi_total_weight = 0>
<cfset tbi_device_weight = 0>
<cfset tbi_kg_total = 0>
<cfset tbi_netkg_total = 0>
<cfset tbi_net_fark = 0>
<cfset tbi_fark_weight = 0>
<section class="page-bar" id="pageBar1"><ul class="page-breadcrumb" style="margin-left: -42px !important;"><li><a href="javascript://" class="bold">Kantar</a></li><li><i class="fa fa-circle"></i><a href="/index.cfm?fuseaction=tbi.kantar_head">Kantar Belgesi</a></li><li><i class="fa fa-circle"></i><a href="/index.cfm?fuseaction=tbi.kantar_list">Kantar Listesi</a></li></ul></section>
<div class="ui-form-list">
    <div id="pageHeader" class="col col-12 text-left pageHeader font-green-haze ">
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
    
    <div class="col col-9 col-md-9 col-sm-9 col-xs-12" id="mail_body">
        <cfform name="add_kantar" method="post" action="#request.self#?fuseaction=tbi.upd_kantar_head">
            <input type="hidden" id="mail_head" name="mail_head" value="">
            <input type="hidden" id="mail_jpg" name="mail_jpg" value="">
            <input type="hidden" id="upd_emp" name="upd_emp" value="<cfoutput>#get_emp_info(session.ep.userid,0,0)#</cfoutput>">
            <cf_box>
                <cfoutput>
                    <input type="hidden" id="kantar_id" name="kantar_id" value="#attributes.iid#">
                    <input type="hidden" id="kantar_no" name="kantar_no" value="#get_kantar_post.KANTAR_NO#">
                    <input type="hidden" name="first_weight" id="first_weight" value="#get_kantar_post.FIRST_WEIGHT#">
                    <input type="hidden" name="last_weight" id="last_weight" value="#get_kantar_post.LAST_WEIGHT#">
                    <input type="hidden" name="net_weight" id="net_weight" value="#get_kantar_post.NET_WEIGHT#">
                    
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
                                <cfif get_kantar_post.PROCESS_ID eq 4>
                                    <div class="col col-8 col-md-8 col-sm-8 col-xs-12">
                                        <select id="process_id" name="process_id" onchange="button_display(this.value)">
                                            <option value="3" <cfif get_kantar_post.PROCESS_ID eq 3>selected</cfif>>DEPO YÜKLEME</option>
                                            <option value="4" <cfif get_kantar_post.PROCESS_ID eq 4>selected</cfif>>TAMAMLANDI</option>
                                        </select>
                                    </div>
                                <cfelse>
                                    <div class="col col-8 col-md-8 col-sm-8 col-xs-12" style="pointer-events: none;">
                                        <select id="process_id" name="process_id">
                                            <option value="1" <cfif get_kantar_post.PROCESS_ID eq 1>selected</cfif>>YENİ KAYIT</option>
                                            <option value="2" <cfif get_kantar_post.PROCESS_ID eq 2>selected</cfif>>1.TARTIM</option>
                                            <option value="3" <cfif get_kantar_post.PROCESS_ID eq 3>selected</cfif>>DEPO YÜKLEME</option>
                                            <option value="4" <cfif get_kantar_post.PROCESS_ID eq 4>selected</cfif>>TAMAMLANDI</option>
                                        </select>
                                    </div>
                                </cfif>
                            </div>
                            <div class="form-group col col-6 col-md-6 col-sm-6 col-xs-12">
                                <div class="col col-4 col-md-4 col-sm-4 col-xs-12">
                                    <label style="font-weight:bold; color:rgb(19, 30, 63);">İşlem Tipi</label>
                                </div>
                                <div class="col col-8 col-md-8 col-sm-8 col-xs-12" style="pointer-events: none;">
                                    <select id="process_cat" name="process_cat">
                                        <option value="0">Seçiniz</option>
                                        <option value="1" <cfif get_kantar_post.PROCESS_CAT eq 1>selected</cfif>>ALIŞ</option>
                                        <option value="2" <cfif get_kantar_post.PROCESS_CAT eq 2>selected</cfif>>SATIŞ</option>
                                        <option value="3" <cfif get_kantar_post.PROCESS_CAT eq 3>selected</cfif>>HURDA SEVK</option>
                                        <option value="4" <cfif get_kantar_post.PROCESS_CAT eq 4>selected</cfif>>TRANSFER</option>
                                        <option value="5" <cfif get_kantar_post.PROCESS_CAT eq 5>selected</cfif>>ALIŞ (ESKİ)</option>
                                        <option value="6" <cfif get_kantar_post.PROCESS_CAT eq 6>selected</cfif>>SATIŞ (ESKİ)</option>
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
                                    <input  type="text" name="car_yetkili_tc" id="car_yetkili_tc" value="#get_kantar_post.VEHICLE_IDENTY#" maxlength="11" oninput="this.value=this.value.replace(/[^0-9\\,]+/g, '');">
                                </div>
                            </div>
                            <div class="form-group col col-6 col-md-6 col-sm-6 col-xs-12">
                                <div class="col col-4 col-md-4 col-sm-4 col-xs-12">
                                    <label style="font-weight:bold; color:rgb(19, 30, 63);">Belge No</label>
                                </div>
                                <div class="col col-8 col-md-8 col-sm-8 col-xs-12">
                                    <input type="text" value="#get_kantar_post.KANTAR_NO#" readonly>
                                </div>
                            </div>
                        </div>
                        <div class="ui-form-list">
                            <div class="form-group col col-6 col-md-4 col-sm-4 col-xs-12" id="disabled">
                                <div class="col col-4 col-md-4 col-sm-4 col-xs-12">
                                    <label style="font-weight:bold; color: rgb(19, 30, 63);">Araç Yetkilisi</label>
                                </div>
                                <div class="col col-8 col-md-8 col-sm-8 col-xs-12">
                                    <input type="text" name="car_yetkili" id="car_yetkili" value="#get_kantar_post.VEHICLE_NAME#" style="text-transform: uppercase;"> 
                                </div>
                            </div>
                            <cfif get_kantar_post.PROCESS_CAT eq 1>
                                <div class="form-group col col-6 col-md-6 col-sm-6 col-xs-12">
                                    <div class="col col-4 col-md-4 col-sm-4 col-xs-12">
                                        <label style="font-weight:bold; color:rgb(19, 30, 63);">Sipariş</label>
                                    </div>
                                    <div class="col col-8 col-md-8 col-sm-8 col-xs-12">
                                        <input type="hidden" name="barcod_id" id="barcod_id" value="#get_kantar_post.ACTION_ID#"/>
                                        <input type="text" name="barcod_name" id="barcod_name" value="#get_kantar_post.ACTION_NO#" readonly/>
                                    </div>
                                </div>
                            <cfelseif get_kantar_post.PROCESS_CAT eq 2> 
                                <div class="form-group col col-6 col-md-6 col-sm-6 col-xs-12">
                                    <div class="col col-4 col-md-4 col-sm-4 col-xs-12">
                                        <label style="font-weight:bold; color:rgb(19, 30, 63);">Barkod</label>
                                    </div>
                                    <div class="col col-8 col-md-8 col-sm-8 col-xs-12">
                                        <input type="hidden" name="barcod_id" id="barcod_id" value="#get_kantar_post.ACTION_ID#"/>
                                        <input type="text" name="barcod_name" id="barcod_name" value="#get_kantar_post.ACTION_NO#" readonly/>
                                    </div>
                                </div>
                            <cfelse>
                                <div class="form-group col col-6 col-md-6 col-sm-6 col-xs-12">
                                    <div class="col col-4 col-md-4 col-sm-4 col-xs-12">
                                        <label style="font-weight:bold; color:rgb(19, 30, 63);">Cari Hesap</label>
                                    </div>
                                    <div class="col col-8 col-md-8 col-sm-8 col-xs-12">
                                        <div class="input-group">
                                            <input type="hidden" name="company_id" id="company_id" <cfif len(get_kantar_post.COMPANY_NAME)>value="#get_kantar_post.COMPANY_ID#"</cfif>>
                                            <input type="text" name="company" id="company" style="width:100px; text-transform: uppercase;" value="#get_kantar_post.COMPANY_NAME#" autocomplete="off">
                                            <span class="input-group-addon btnPointer icon-ellipsis" onClick="windowopen('<cfoutput>#request.self#?fuseaction=objects.popup_list_pars&field_comp_name=add_kantar.company&field_comp_id=add_kantar.company_id&select_list=2,3</cfoutput>&keyword='+encodeURIComponent(document.add_kantar.company.value),'list')"></span>
                                        </div>
                                    </div>
                                </div>
                            </cfif>
                        </div>
                        <div class="ui-form-list">
                            <div class="form-group col col-6 col-md-4 col-sm-4 col-xs-12">
                                <div class="col col-4 col-md-4 col-sm-4 col-xs-12">
                                    <label style="font-weight:bold; color: rgb(19, 30, 63);">Doğum Yılı</label>
                                </div>
                                <div class="col col-8 col-md-8 col-sm-8 col-xs-12">
                                    <input type="text" name="birthday" id="birthday" value="#get_kantar_post.VEHICLE_DAY#" maxlength="4" oninput="this.value=this.value.replace(/[^0-9\\,]+/g, '');" align="right"  >
                                </div>
                            </div>
                            <div class="form-group col col-6 col-md-6 col-sm-6 col-xs-12">
                                <div class="col col-4 col-md-4 col-sm-4 col-xs-12">
                                    <label style="font-weight:bold; color:rgb(19, 30, 63);">Plaka</label>
                                </div>
                                <div class="col col-8 col-md-8 col-sm-8 col-xs-12">
                                    <input type="text" style="text-transform: uppercase;" name="plaque" id="plaque" value="#get_kantar_post.VEHICLE_PLAQUE#">
                                </div>
                            </div>
                        </div>
                        <div class="ui-form-list">
                            <div class="form-group col col-6 col-md-6 col-sm-6 col-xs-12">
                                <div class="col col-4 col-md-4 col-sm-4 col-xs-12">
                                    <label style="font-weight:bold; color:rgb(19, 30, 63);">Telefon</label>
                                </div>
                                <div class="col col-8 col-md-8 col-sm-8 col-xs-12">
                                    <input type="text" name="phone_info" id="phone_info" value="#get_kantar_post.VEHICLE_PHONE#" oninput="this.value=this.value.replace(/[^0-9\\,]+/g, '');">
                                </div>
                            </div>
                            <cfif get_kantar_post.PROCESS_CAT eq 2>
                                <cfquery name="shipment_info" datasource="#dsn3#">
                                    SELECT 
                                        SH.SHIPMENT_ID
                                        ,SH.PAPER_NO
                                    FROM 
                                        CatalystErpp_1.TBI_SHIPMENT_HEAD SH
                                    WHERE 
                                        SH.BARCODE_ID = #get_kantar_post.ACTION_ID#
                                        AND SH.IS_ACTIVE = 1
                                </cfquery>
                                <input type="hidden" name="product_info" id="product_info" value="#get_kantar_post.PRODUCT_INFO#">
                                <div class="form-group col col-6 col-md-6 col-sm-6 col-xs-12">
                                    <div class="col col-4 col-md-4 col-sm-4 col-xs-12">
                                        <label style="font-weight:bold; color:rgb(19, 30, 63);">Sevkiyat No</label>
                                    </div>
                                    <div class="col col-8 col-md-8 col-sm-8 col-xs-12">
                                        <input type="text" value="#shipment_info.PAPER_NO#" readonly>
                                    </div>
                                </div>
                            <cfelse>
                                <div class="form-group col col-6 col-md-6 col-sm-6 col-xs-12">
                                    <div class="col col-4 col-md-4 col-sm-4 col-xs-12">
                                        <label style="font-weight:bold; color:rgb(19, 30, 63);">Malzeme Cinsi</label>
                                    </div>
                                    <div class="col col-8 col-md-8 col-sm-8 col-xs-12">
                                        <input type="text" name="product_info" id="product_info" value="#get_kantar_post.PRODUCT_INFO#">
                                    </div>
                                </div>
                            </cfif>
                        </div>
                        <div class="ui-form-list">
                            <div class="form-group col col-12 col-md-12 col-sm-12 col-xs-12">
                                <div class="col col-2 col-md-2 col-sm-2 col-xs-12">
                                    <label style="font-weight:bold; color: rgb(19, 30, 63);">Açıklama</label>
                                </div>
                                <div class="col col-10 col-md-10 col-sm-10 col-xs-12">
                                    <input type="text" name="comment" id="comment" value="#get_kantar_post.COMMENT#">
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
                                    <input type="text" class="moneybox" style="color:red; font-weight:bold;" name="first_weight_text" id="first_weight_text" value="#TLFORMAT(get_kantar_post.FIRST_WEIGHT,0)# KG" <cfif get_kantar_post.PROCESS_CAT eq 3 and get_kantar_post.LAST_WEIGHT eq 0>onkeyup="return(FormatCurrency(this,event,0));" onchange="fast_weight(this.value)"<cfelse>readonly</cfif>>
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
                                    <input type="text" class="moneybox" style="color:red; font-weight:bold;" name="last_weight_text" id="last_weight_text" value="#TLFORMAT(get_kantar_post.LAST_WEIGHT,0)# KG" readonly>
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
                                    <input type="text" class="moneybox" style="color:red; font-weight:bold;" name="net_weight_text" id="net_weight_text" value="#TLFORMAT(get_kantar_post.NET_WEIGHT,0)# KG" readonly>
                                </div>
                            </div>
                        </div>
                        <div class="ui-form-list">
                            <div class="form-group col col-12 col-md-12 col-sm-12 col-xs-12">
                                <div class="col col-4 col-md-4 col-sm-4 col-xs-12">
                                    <label style="font-weight:bold; color:rgb(19, 30, 63);">Kantar Cihazı</label>
                                </div>
                                <div class="col col-8 col-md-8 col-sm-8 col-xs-12">
                                    <input type="hidden" name="kantar_devices_url" id="kantar_devices_url" value="#get_kantar_device.URL#">
                                    <select name="device_id" id="device_id">
                                        <option value="0">Seçiniz</option>
                                        <cfloop query="get_kantar_device">
                                            <option value="#get_kantar_device.ID#"<cfif get_kantar_device.DEFAULTED eq 1>selected</cfif>>#get_kantar_device.NAME#</option>
                                        </cfloop>
                                    </select>
                                </div>
                            </div>
                        </div>
                        <div class="ui-form-list">
                            <div class="form-group col col-12 col-md-12 col-sm-12 col-xs-12">
                                <div class="col col-4 col-md-4 col-sm-4 col-xs-12">
                                    <br><label style="font-weight:bold; color:rgb(19, 30, 63);">Aktif / Pasif</label>
                                </div>
                                <div class="col col-4 col-md-4 col-sm-4 col-xs-12">
                                    <cfif get_kantar_post.IS_ACTIVE eq 1>
                                        <div class="checkbox checbox-switch">
                                            <br>
                                            <label>
                                                <input type="checkbox" name="tbi_active" id="tbi_active" onclick="ctrl_ps_act(this.checked,#get_kantar_post.PROCESS_CAT#)" value="1" checked="checked">
                                                <span></span>
                                            </label>
                                        </div>
                                    <cfelse>
                                        <br>
                                        <label style="font-weight:bold; color:red;">Belge İptal Edilimiştir!</label>
                                    </cfif>
                                </div>
                            </div>
                        </div>
                        <div class="ui-form-list" style="height:2mm;"></div>
                    </div>
                    <div class="col col-12">
                        <div class="form-group col col-12 col-md-12 col-sm-12 col-xs-12" >
                            <div class="ui-form-list-btn col-12" class="pull-right">
                                <cf_record_info 
                                query_name="get_kantar_post"
                                record_emp="RECORD_EMP" 
                                record_date="RECORD_DATE"
                                update_emp="UPDATE_EMP"
                                update_date="UPDATE_DATE">

                                <cfif get_kantar_post.PROCESS_CAT eq 1 or get_kantar_post.PROCESS_CAT eq 2>
                                    <cfif get_kantar_post.PROCESS_ID neq 4>
                                        <div class="cgty-button2-main" style="margin-top:6px" onclick="kantar_sales_print();">
                                            <div class="cgty-button2-icon">
                                                <img src="/AddOns/tbi/device/images/icon9.svg" alt="Icon" width="50%">
                                            </div>
                                            <div class="cgty-button2"> Kantar Fişi </div>
                                        </div>&nbsp;&nbsp;&nbsp;
                                        <div class="cgty-button2-main" style="margin-top:6px" onclick="kantar_sales_detay();">
                                            <div class="cgty-button2-icon">
                                                <img src="/AddOns/tbi/device/images/icon9.svg" alt="Icon" width="50%">
                                            </div>
                                            <div class="cgty-button2"> Detay Fişi</div>
                                        </div>  &nbsp;&nbsp;&nbsp;
                                        <div class="cgty-button1-main" style="margin-top:6px" onclick="tartimSales();">
                                            <div class="cgty-button1-icon">
                                                <img src="/AddOns/tbi/device/images/icon8.svg" alt="Icon" width="60%">
                                            </div>
                                            <div class="cgty-button1"> Tartım Al </div>
                                        </div>&nbsp;&nbsp;&nbsp;
                                        <cf_workcube_buttons is_upd='1' is_delete='0' add_function='device_add_control()'>
                                     <cfelse>
                                        <div class="cgty-button2-main" style="margin-top:6px" onclick="kantar_sales_print();">
                                            <div class="cgty-button2-icon">
                                                <img src="/AddOns/tbi/device/images/icon9.svg" alt="Icon" width="50%">
                                            </div>
                                            <div class="cgty-button2"> Kantar Fişi </div>
                                        </div>
                                        &nbsp;&nbsp;&nbsp;
                                        <div class="cgty-button2-main" style="margin-top:6px" onclick="kantar_sales_detay();">
                                            <div class="cgty-button2-icon">
                                                <img src="/AddOns/tbi/device/images/icon9.svg" alt="Icon" width="50%">
                                            </div>
                                            <div class="cgty-button2"> Detay Fişi</div>
                                        </div>
                                        <div id="tbi_upd_button" style="display:none;">
                                            &nbsp;&nbsp;&nbsp;
                                            <cf_workcube_buttons is_upd='1' is_delete='0' add_function='device_add_control()'>
                                        </div>
                                        
                                    </cfif>
                                <cfelse>
                                    <cfif get_kantar_post.process_id neq 4>
                                        <div class="cgty-button1-main" style="opacity: 0.4;margin-top:6px;user-select:none;pointer-events: none; cursor: not-allowed;">
                                            <div class="cgty-button1-icon">
                                                <img src="/AddOns/tbi/device/images/icon8.svg" alt="Icon" width="60%">
                                            </div>
                                            <div class="cgty-button1"> Tartım Al </div>
                                        </div>&nbsp;&nbsp;&nbsp;
                                        <cf_workcube_buttons is_upd='1' is_delete='0' add_function='device_add_control()'>
                                     <cfelse>
                                        <div class="cgty-button2-main" style="margin-top:6px" onclick="kantar_print();">
                                            <div class="cgty-button2-icon">
                                                <img src="/AddOns/tbi/device/images/icon9.svg" alt="Icon" width="50%">
                                            </div>
                                            <div class="cgty-button2"> Kantar Fişi </div>
                                        </div>&nbsp;&nbsp;&nbsp;
                                        <div class="cgty-button2-main" style="margin-top:6px" onclick="kantar_print_detay();">
                                            <div class="cgty-button2-icon">
                                                <img src="/AddOns/tbi/device/images/icon9.svg" alt="Icon" width="50%">
                                            </div>
                                            <div class="cgty-button2"> Detay Fişi</div>
                                        </div>
                                    </cfif>
                                </cfif>
                            </div>
                        </div>
                    </div>
                </cfoutput>
            </cf_box>
            <cfif get_kantar_post.PROCESS_CAT eq 1 or get_kantar_post.PROCESS_CAT eq 2>
                <cfscript>
                    get_query_action = createObject("component", "AddOns.tbi.device.api.kantar");
                    get_query_list = get_query_action.basketRow
                    (
                        action_id : '#get_kantar_post.ACTION_ID#',
                        action_type : '#get_kantar_post.PROCESS_CAT#',
                        kantar_id : '#get_kantar_post.KANTAR_ID#'
                    );
                    get_basket_list = deserializeJSON(get_query_list).DATA;
                </cfscript>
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
                            <th>Fark KG</th>
                            <th>Statü</th>
                        </thead>
                        <cfset save_1 = 0>
                        <cfset save_2 = 0>
                        <cfset tmp = 1>
                        <tbody id="deviceBody">
                            <cfoutput>
                                <input type="hidden" name="basket_elements_row" id="basket_elements_row" value="#ArrayLen(get_basket_list)#">
                                <cfset rowSpanMap   = structNew()>
                                <cfset printedMap   = structNew()>

                                <cfset rowSpanMap_1 = structNew()>
                                <cfset printedMap_1 = structNew()>

                                <cfloop from="1" to="#arrayLen(get_basket_list)#" index="x">
                                    <cfif get_basket_list[x][11] eq 1>
                                        <cfset key    = get_basket_list[x][3]>
                                        <cfset row_id = get_basket_list[x][12]>

                                        <cfif NOT structKeyExists(rowSpanMap, key)>
                                            <cfset rowSpanMap[key] = {
                                                count = 0,
                                                rows  = []
                                            }>
                                        </cfif>
                                        <cfif len(get_basket_list[x][16])>
                                            <cfset rowSpanMap[key].count++>
                                        </cfif>
                                        <cfset rowSpanMap[key].count++>
                                        <cfset arrayAppend(rowSpanMap[key].rows, row_id)>
                                    </cfif>

                                    <cfif get_basket_list[x][11] eq 2>
                                        <cfset key = get_basket_list[x][3]>
                                        <cfif NOT structKeyExists(rowSpanMap_1, key)>
                                            <cfset rowSpanMap_1[key] = 0>
                                        </cfif>
                                        <cfif len(get_basket_list[x][16])>
                                            <cfset rowSpanMap_1[key]++>
                                        </cfif>
                                        <cfset rowSpanMap_1[key]++>
                                    </cfif>
                                </cfloop>
                                <cfloop index="i" from="1" to="#ArrayLen(get_basket_list)#">
                                    <input type="hidden" name="row_id#tmp#" id="row_id#tmp#" value="#get_basket_list[i][12]#">
                                    <input type="hidden" name="row_type#tmp#" id="row_type#tmp#" value="#get_basket_list[i][10]#">
                                    <input type="hidden" name="device_old_status#tmp#" id="device_old_status#tmp#" value="#get_basket_list[i][11]#">
                                    <input type="hidden" name="device_status#tmp#" id="device_status#tmp#" value="#get_basket_list[i][11]#">
                                    <input type="hidden" name="row_kg#tmp#" id="row_kg#tmp#" value="#wrk_round(get_basket_list[i][9],0)#">
                                    <input type="hidden" name="row_fark#tmp#" id="row_fark#tmp#" value="#get_basket_list[i][21]#">
                                    <tr>
                                        <td class="tbi-basket-#get_basket_list[i][10]#" align="center">#i#</td>
                                        <td class="tbi-basket-#get_basket_list[i][10]#">#left(get_basket_list[i][2],25)#</td>
                                        <td class="tbi-basket-#get_basket_list[i][10]#">#get_basket_list[i][4]#</td>
                                        <td class="tbi-basket-#get_basket_list[i][10]#">#get_basket_list[i][6]#</td>
                                        <td class="tbi-basket-#get_basket_list[i][10]#" align="center">
                                            <cfif len(get_basket_list[i][17])>
                                                #ROUND(get_basket_list[i][19])#
                                                <br>
                                            </cfif>
                                            #REPLACE(TLFORMAT(get_basket_list[i][7],2),",00","","all")#
                                        </td>
                                        <td class="tbi-basket-#get_basket_list[i][10]#">
                                            <cfif len(get_basket_list[i][17])>
                                                #get_basket_list[i][17]#
                                                <br>
                                            </cfif>
                                            #get_basket_list[i][14]#
                                        </td>
                                        <td class="tbi-basket-#get_basket_list[i][10]#" align="center">#REPLACE(TLFORMAT(get_basket_list[i][8]),",00","","all")# #get_basket_list[i][20]#</td>
                                        <td class="tbi-basket-#get_basket_list[i][10]#" align="right">#TLFORMAT(get_basket_list[i][9],0)# KG</td>
                                        <td class="tbi-basket-#get_basket_list[i][10]#" align="right" id="fark_str#tmp#">
                                            <cfif get_basket_list[i][21] neq 0>
                                                #TLFORMAT(get_basket_list[i][21],0)# KG
                                            </cfif>
                                        </td>
                                        <cfif get_basket_list[i][11] eq 0>
                                            <td align="center" style="background-color:white;">
                                                <img src="/AddOns/tbi/device/images/hourglass.png" style="width:20px;">
                                            </td>
                                        <cfelseif get_basket_list[i][11] eq 1>
                                            <cfset key = get_basket_list[i][3]>
                                            <cfif not structKeyExists(printedMap, key)>
                                                <cfset printedMap[key] = true>
                                                <td align="center" style="cursor:pointer; background-color:white;" onclick="add_ship('#key#','#arrayToList(rowSpanMap[key].rows, ",")#','#get_basket_list[i][13]#',#get_kantar_post.PROCESS_CAT#)" rowspan="#rowSpanMap[key].count#">
                                                    <img src="/AddOns/tbi/device/images/add_ship.png" style="width:20px;">
                                                </td> 
                                            </cfif>
                                        <cfelseif get_basket_list[i][11] eq 2>
                                            <cfset key = get_basket_list[i][3]>
                                            <cfif not structKeyExists(printedMap_1, key)>
                                                <cfset printedMap_1[key] = true>
                                                <td align="center" style="cursor:pointer; background-color:white;" rowspan="#rowSpanMap_1[key]#">
                                                    <div class="print-main" onclick="get_print();">
                                                        <i class="icon-print" style="font-size:22px;"></i>
                                                    </div>
                                                </td>
                                            </cfif>
                                        </cfif>
                                        <cfif get_basket_list[i][11] eq 2>
                                            <cfset save_1 = 1>
                                        <cfelseif get_basket_list[i][11] eq 1>
                                            <cfset save_2 = 1>
                                        </cfif>
                                    </tr>
                                    <cfif len(get_basket_list[i][16])>
                                        <tr>
                                            <td></td>
                                            <td colspan="8">
                                                ÜRÜN AÇIKLAMASI: #get_basket_list[i][16]#
                                            </td>
                                        </tr>
                                    </cfif>
                                    <cfif get_basket_list[i][10] eq 1>
                                        <cfset tbi_total_weight += get_basket_list[i][9]>
                                        <cfset tbi_fark_weight += get_basket_list[i][21]>
                                        <cfif get_basket_list[i][11] eq 0>
                                            <cfset tbi_device_weight += get_basket_list[i][9]>
                                        <cfelseif get_basket_list[i][11] eq 1>
                                            <cfset tbi_netkg_total += get_basket_list[i][9]>
                                        </cfif>
                                        <cfif get_basket_list[i][20] eq "KG" or get_basket_list[i][14] eq "KG">
                                            <cfset tbi_kg_total += get_basket_list[i][9]>
                                        </cfif>
                                    </cfif>
                                    <cfset tmp += 1>
                                </cfloop>
                                <cfset tbi_net_fark = get_kantar_post.NET_WEIGHT-tbi_netkg_total>
                                <input type="hidden" id="tbi_total_weight" value="#wrk_round(tbi_total_weight,0)#">
                                <input type="hidden" id="tbi_device_total" value="#wrk_round(tbi_device_weight,0)#">
                            </cfoutput>
                        </tbody>
                        <tfoot>
                            <cfoutput>
                                <tr>
                                    <td colspan="7"></td>
                                    <td align="right"><b style="color:blue; font-weight:bold;">#TLFORMAT(tbi_device_weight,0)# KG</b><br><b style="color:green; font-weight:bold;">#TLFORMAT(tbi_total_weight,0)# KG</b></td>
                                    <td align="right" style="color:green; font-weight:bold;">#TLFORMAT(tbi_fark_weight,0)# KG</td>
                                </tr>
                            </cfoutput>
                        </tfoot>
                    </cf_grid_list>
                    <cfif (save_1 eq 1 and save_2 eq 0) and ArrayLen(get_basket_list) gte 1 and get_kantar_post.process_id neq 4>
                        <cfset tbi_post_id = 0>
                        <cfif get_kantar_post.PROCESS_CAT eq 2>
                            <cfset tbi_post_id = get_kantar_post.ACTION_ID>
                        </cfif>
                        <div class="form-group col col-12 col-md-12 col-sm-12 col-xs-12" id="tbi_ok_button" style=" display: flex; justify-content: flex-end;">
                            <a class="tbi_button" onclick="kantar_save(<cfoutput>#tbi_post_id#</cfoutput>);">
                                <b style="font-size:13.5px;">Tamamlandı&nbsp;<i class="fa fa-save"></i></b>
                            </a>
                        </div>
                    </cfif>
                </cf_box>
            <cfelse>
                <cfquery name="get_kantar_item" datasource="#dsn#">
                    SELECT * FROM TBI_KANTAR_ITEM WHERE KANTAR_ID = #attributes.iid#
                </cfquery>
    
                <cf_box title="Basket Bölümü">
                    <input type="hidden" name="basket_elements_row" id="basket_elements_row" value="<cfoutput>#get_kantar_item.recordCount#</cfoutput>">
                    <div id="basket_main_div">
                        <div class="ui-scroll">
                           <table class="ui-table-list ui-form" id="basket">
                              <thead>
                                 <tr>
                                    <th></th>
                                    <th>Lokasyon</th>
                                    <th>Açıklama</th>
                                    <th>Tartım</th>
                                    <th <cfif get_kantar_post.process_id eq 4>style="pointer-events: none; user-select:none;"</cfif>>
                                        <a href="javascript:void(0)" onclick="appendBasket();"><i class="fa fa-plus" style="font-size:17px; color:rgb(15, 29, 63);"></i></a>
                                     </th>
                                     <th></th>
                                 </tr>
                              </thead>
                              <cfset tbi_last_weight =get_kantar_post.first_weight>
                              <cfset cntrl_first_weight =get_kantar_post.first_weight>
                              <cfset cntrl_last_weight =get_kantar_post.last_weight>
                              <tbody id="table_body">
                                <cfset tmp = 1>
                                <cfoutput query="get_kantar_item">
                                    <cfif cntrl_first_weight gt cntrl_last_weight>
                                        <cfset tbi_last_weight -= weight>
                                    <cfelse>
                                        <cfset tbi_last_weight += weight>
                                    </cfif>
                                    
                                    <tr id="row#tmp#">
                                        <input type="hidden" name="action_date#tmp#" id="action_date#tmp#" value="#action_date#">
                                        <input type="hidden" name="action_emp#tmp#" id="action_emp#tmp#" value="#action_emp#">
                                        <td align="center" class="small" <cfif get_kantar_post.process_id eq 4>style="pointer-events: none; user-select:none;"</cfif>>
                                            <b><i class="fa fa-minus"  onclick="removeItem(row#tmp#,#tmp#);"></i></b>
                                        </td>
                                        <td <cfif get_kantar_post.process_id eq 4>style="pointer-events: none; user-select:none;"</cfif>>
                                            <div class="input-group" onClick="pencere_ac_warehause(#tmp#);">
                                                <input type="hidden" name="branch_id#tmp#" id="branch_id#tmp#" value="#branch_id#">
                                                <input type="hidden" name="deliver_loc_id#tmp#" id="deliver_loc_id#tmp#" value="#location_id#">
                                                <input type="hidden" name="deliver_dept_id#tmp#" id="deliver_dept_id#tmp#" value="#department_id#">
                                                <input type="text" style="width:98%;" name="deliver_dept_name#tmp#" id="deliver_dept_name#tmp#" value="#department_name#" readonly>
                                                <span class="input-group-addon icon-ellipsis"></span>
                                            </div>
                                        </td>
                                        <td <cfif get_kantar_post.process_id eq 4>style="pointer-events: none; user-select:none;"</cfif>>
                                            <div class="input-group" style="width:98%;">
                                                <input type="text" style="width:98%;" name="note#tmp#" id="note#tmp#" value="#note#">
                                            </div>
                                        </td>
                                        <td class="small">
                                            <div class="input-group">
                                                <input type="hidden" name="row_weight#tmp#" id="row_weight#tmp#" value="#weight#">
                                                <input type="text" style="color:red; font-weight:bold;" class="moneybox" title="#TlFormat(tbi_last_weight,0)#" name="row_weight_text#tmp#" id="row_weight_text#tmp#" value="#TLFORMAT(weight,0)# KG" readonly>
                                            </div>
                                        </td>
                                        <td class="small" align="center" <cfif get_kantar_post.process_id eq 4>style="pointer-events: none; user-select:none;"</cfif>>
                                            <font size="4" style="color:rgb(15, 29, 63);"><i class="fa fa-download" id="fa-download#tmp#" onclick="tartimAl('#tmp#')"></i></font>
                                         </td>
                                         <td class="small" align="center" onclick="kalem_ref('#tmp#')" <cfif get_kantar_post.process_id eq 4>style="pointer-events: none; user-select:none;"</cfif>>
                                            <font size="4" style="color:rgb(7, 53, 88); cursor: pointer;"><span class="icn-md fa fa-refresh"></span></font>
                                         </td>
                                    </tr>
                                    <cfset tmp += 1>
                                </cfoutput>
                              </tbody>
                           </table>
                        </div>
                    </div>
                     
                    <cfif get_kantar_post.process_id neq 4>
                        <cfquery name="total_weight" datasource="#dsn#">
                            SELECT SUM(WEIGHT) AS TOTAL_WEIGHT FROM TBI_KANTAR_ITEM WHERE KANTAR_ID = #attributes.iid#
                        </cfquery>
                        <cfquery name="cnrl_weight" datasource="#dsn#">
                            SELECT WEIGHT AS DEGER FROM TBI_KANTAR_ITEM WHERE KANTAR_ID = #attributes.iid# and WEIGHT = 0
                        </cfquery>
                        <cfif total_weight.TOTAL_WEIGHT neq 0>
                            <div class="form-group col col-12 col-md-12 col-sm-12 col-xs-12" id="tbi_ok_button" style=" display: flex; justify-content: flex-end;<cfif cnrl_weight.recordCount neq 0>display:none;</cfif>">
                                <a class="tbi_button" onclick="kantar_save(0);" ><b style="font-size:13.5px;">Tamamlandı&nbsp;<i class="fa fa-save"></i></b></a>
                            </div>
                        </cfif>
                    </cfif>
                </cf_box>
            </cfif>
        </cfform>
    </div>
</div>
<script src="/AddOns/tbi/extensions/swettalert.js"></script>
<script src="/AddOns/tbi/extensions/screenshot.js"></script>
<script>
    setTimeout(() => {
        get_kantar_cntrl();
    }, 150);

    history.pushState(null, null, location.href);
    history.back();
    history.forward();
    window.onpopstate = function () { history.go(1); };

    function teknik_test_tartim(param) {
        disable_data_buttons(param);

        $("#process_id").val(3);

        var kantar_id=$("#device_id").val();
        let kntUrl = $("#kantar_devices_url").val();
        if(kntUrl == ''){
            Swal.fire("Size atanmış bir kantar bulunmamaktadır. Lütfen sistem yöneticinizle iletişime geçiniz!");
            return false;
        }

        let response = parseFloat(Math.floor(Math.random() * 9000));
        
        let first = parseFloat($("#first_weight").val()) || parseFloat(0);
        let last_weight = $("#last_weight").val();

        let net_control_weight = response - first;

        net_control_weight = Math.abs(net_control_weight);

        let device_total = $("#tbi_device_total").val();
        let basket_counter = Number($("#basket_elements_row").val()); 

        let net_kg_fark = net_control_weight - device_total;
        if (net_kg_fark != 0) {
            let selectedRows = [];

            for (let index = 1; index <= basket_counter; index++) {
                let rowTypeEl = document.getElementById("row_type" + index);
                let oldStatusEl = document.getElementById("device_old_status" + index);

                if (!rowTypeEl || !oldStatusEl) continue;

                if (rowTypeEl.value == 1 && oldStatusEl.value == 0) {
                    selectedRows.push(index);
                }
            }

            let oranlar = [];
            let toplamOran = 0;

            for (let i = 0; i < selectedRows.length; i++) {
                let iid = selectedRows[i];
                let row_kg = parseFloat(document.getElementById("row_kg" + iid).value) || 0;

                let rawOran = (row_kg / device_total) * 100;
                let rounded = Math.round(rawOran);

                oranlar.push({
                    iid: iid,
                    raw: rawOran,
                    oran: rounded,
                    frac: rawOran - Math.floor(rawOran)
                });

                toplamOran += rounded;
            }

            while (toplamOran !== 100) {
                if (toplamOran < 100) {
                    // küsuratı EN BÜYÜK olana +1
                    oranlar.sort((a, b) => b.frac - a.frac);
                    oranlar[0].oran += 1;
                    toplamOran += 1;
                } else {
                    // küsuratı EN KÜÇÜK olana -1
                    oranlar.sort((a, b) => a.frac - b.frac);
                    oranlar[0].oran -= 1;
                    toplamOran -= 1;
                }
            }

            for (let i = 0; i < oranlar.length; i++) {
                let rowFark = (net_kg_fark * oranlar[i].oran) / 100;

                // 2233.66 → 2234 | 2233.24 → 2233
                rowFark = Math.round(rowFark);

                document.getElementById("row_fark" + oranlar[i].iid).value=rowFark;

                document.getElementById("fark_str" + oranlar[i].iid).innerHTML = rowFark+' - %'+oranlar[i].oran;
            }
        }

        row_update(1);


        if (last_weight == 0) {
            $("#last_weight").val(response);
            $("#last_weight_text").val(response+" KG");
            let net_weight = Number(response)-Number(first);
            if (net_weight < 0) {
                net_weight = -1 * net_weight
            }
            $("#net_weight").val(net_weight);
            $("#net_weight_text").val(net_weight+" KG");
        }
        else
        {
            let kalem_tartim = Number(response)-Number(last_weight);
            if (kalem_tartim < 0) {
                kalem_tartim = -1 * kalem_tartim
            }
            
            $("#last_weight").val(response);
            $("#last_weight_text").val(response+" KG");

            let net_weight = Number(response)-Number(first);
            if (net_weight < 0) {
                net_weight = -1 * net_weight
            }
            $("#net_weight").val(net_weight);
            $("#net_weight_text").val(net_weight+" KG");
        }

        enable_data_buttons(param);
    }

    function get_kantar_cntrl() {
        let kantar_id = '<cfoutput>#attributes.iid#</cfoutput>';
        document.getElementById("kantar_"+kantar_id).style.backgroundColor="rgb(248, 206, 204)";
        document.getElementById("kantar_"+kantar_id).style.borderColor="rgb(248, 206, 204)";
    }

    function button_display(type) {
        if (type == 3) {
            document.getElementById("tbi_upd_button").style.display="block";
        }
        else{
            document.getElementById("tbi_upd_button").style.display="none";
        }
    }

    function kantar_sales_print() {  
        setTimeout(() => {
            var kantar_id='<cfoutput>#attributes.iid#</cfoutput>';
            let url = `AddOns/tbi/device/api/kantar_print.cfm?kantar_id=${kantar_id}`;
            window.open(url, '_blank', "width=500,height=400").focus();
        }, 150);
    }

    function kantar_print() {  
        setTimeout(() => {
            var kantar_id='<cfoutput>#attributes.iid#</cfoutput>';
            let url = `AddOns/tbi/device/api/kantar_print.cfm?kantar_id=${kantar_id}`;
            window.open(url, '_blank', "width=500,height=400").focus();
        }, 150);
    }

    function kantar_sales_detay() {  
        setTimeout(() => {
            let kantar_id='<cfoutput>#attributes.iid#</cfoutput>';
            let process_cat='<cfoutput>#get_kantar_post.PROCESS_CAT#</cfoutput>';
            let action_id='<cfoutput>#get_kantar_post.ACTION_ID#</cfoutput>';
            let url = `AddOns/tbi/device/api/sales_print_detay.cfm?kantar_id=${kantar_id}&process_cat=${process_cat}&action_id=${action_id}`;
            window.open(url, '_blank', "width=500,height=400").focus();
        }, 150);
    }

    function kantar_print_detay() {  
        setTimeout(() => {
            var kantar_id='<cfoutput>#attributes.iid#</cfoutput>';
            let url = `AddOns/tbi/device/api/kantar_print_detay.cfm?kantar_id=${kantar_id}`;
            window.open(url, '_blank', "width=500,height=400").focus();
        }, 150);
    }

    function add_ship(order_id,row_id,shipment_id,type) {
        if (type == 1) {
            let kantar_id = '<cfoutput>#attributes.iid#</cfoutput>';
            window.open("<cfoutput>#request.self#</cfoutput>?fuseaction=stock.form_add_purchase&event=add&tbi_deliver_id="+shipment_id+"&tbi_kantar_id="+kantar_id+"&tbi_row_id="+row_id+"&tbi_order_id="+order_id,"_blank","width=1400,height=600,left=400,top=300");
        }
        else{
            let tbi_weight = '<cfoutput>#wrk_round(tbi_kg_total,2)#</cfoutput>';
            let tbi_fark= '<cfoutput>#wrk_round(tbi_net_fark,2)#</cfoutput>';
            let kantar_id = '<cfoutput>#attributes.iid#</cfoutput>';
            window.open("<cfoutput>#request.self#</cfoutput>?fuseaction=stock.form_add_sale&event=add&tbi_fark="+tbi_fark+"&tbi_weight="+tbi_weight+"&tbi_shipment_id="+shipment_id+"&tbi_kantar_id="+kantar_id+"&tbi_row_id="+row_id+"&tbi_order_id="+order_id,"_blank","width=1400,height=600,left=400,top=300");
        }
        
    }

    function fast_weight(value) {
        let last_weight = $("#last_weight").val();
        let first_weight = $("#first_weight").val();
        if (last_weight != 0){
            $("#first_weight_text").val(""+formatTL(first_weight)+" KG");
            alert("Tartım alındıktan sonra değiştirilemez!");
            return false;
        }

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

    function kantar_save(barcode_id) {
        Swal.fire({
        title: 'Emin misiniz?',
        text: "Belgeyi Tamamlamak İstediğinize Emin Misiniz?",
        icon: 'warning',
        showCancelButton: true,
        confirmButtonColor: '#3085d6',
        cancelButtonColor: '#d33',
        cancelButtonText: 'Hayır',
        confirmButtonText: 'Evet'
        }).then((result) => {
            if (result.isConfirmed) {
                let iid = '<cfoutput>#attributes.iid#</cfoutput>';
                $.ajax({
                    url:'AddOns/tbi/device/api/kantar.cfc?method=kantar_stage&barcode_id='+barcode_id+'&kantar_id='+iid,
                    cors: true ,
                    success: function(res) {
                        $("#process_id").val(4);
                        document.add_kantar.action = '<cfoutput>#request.self#</cfoutput>?fuseaction=tbi.upd_kantar_head&iid='+iid;
                        document.add_kantar.target = '_self';
                        add_kantar.submit();
                    },
                    error: function(xhr, opt, err){
                        console.log(err);
                    }
                });
            }
        })
    }

    function ctrl_ps_act(params,type) {
        <cfif get_kantar_post.PROCESS_CAT eq 1 or get_kantar_post.PROCESS_CAT eq 2>
            <cfif save_1 eq 1>
                document.getElementById("tbi_active").checked = true;
                alert("İrsaliye Kesilen Kayıt Bulunmaktadır. İptal Edilemez!");
                return false;
            <cfelseif save_2 eq 1>
                document.getElementById("tbi_active").checked = true;
                alert("Teslim Edilen Kayıt Bulunmaktadır. İptal Edilemez!");
                return false;
            </cfif>
        </cfif>
        const screenshotTarget_after = document.getElementById("mail_body");
        html2canvas(screenshotTarget_after).then((canvas) => {
            const base64image_after = canvas.toDataURL("image/png");
            if (params == false) {
                Swal.fire({
                title: 'Emin misiniz?',
                text: "Belgeyi Pasif Etmek İstediğinize Emin misiniz?",
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#3085d6',
                cancelButtonColor: '#d33',
                cancelButtonText: 'Hayır',
                confirmButtonText: 'Evet'
                }).then((result) => {
                if (result.isConfirmed) {
                    Swal.fire({
                    title: 'Belge İptal Nedeni Giriniz!',
                    input: 'text',
                    inputAttributes: {
                        autocapitalize: 'off'
                    },
                    showCancelButton: true,
                    confirmButtonText: 'Kaydet',
                    showCancelButtonText: 'Vazgeç',
                    showLoaderOnConfirm: true,
                    preConfirm: (login) => {
                        let length = login.length;
                        if (login == '') {
                            Swal.showValidationMessage(
                            `Lütfen Açıklama Giriniz.`
                            )
                        }
                        else
                        {
                            if (length < 10) {
                                Swal.showValidationMessage(
                                `Minimum 10 Karekter Giriniz.`
                                )
                            }
                            else
                            {
                                let iid = '<cfoutput>#attributes.iid#</cfoutput>';
                                document.getElementById("mail_head").value = login;
                                document.getElementById("mail_jpg").value = base64image_after;
                                document.add_kantar.action = '<cfoutput>#request.self#</cfoutput>?fuseaction=tbi.upd_kantar_head&is_mail=1&kantar_id='+iid+'&text='+login+'&active='+params;
                                document.add_kantar.target = '_self';
                                add_kantar.submit();
                            }
                        
                        }

                    }}).then((result) => {
                        if (!(result.isConfirmed)) {
                            document.getElementById("tbi_active").checked = true;
                        }
                    })
                }else{
                    document.getElementById("tbi_active").checked = true;
                }
                })
            }
        });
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
    
    /* Satış Tartım */
        function row_update(type) {
            let basket_counter = Number($("#basket_elements_row").val()); 
            for (let index = 1; index <= basket_counter; index++) {
                if (document.getElementById("row_type"+index).value == 1 && document.getElementById("device_old_status"+index).value == 0) {
                    if (type == 1) {
                        document.getElementById("device_status"+index).value = 1;
                    }
                    else{
                        document.getElementById("device_status"+index).value = 0;
                    }
                    
                }
            }
        }

        function tartimSales(param) {
            disable_data_buttons(param);
            let control_flag = 0;

            $("#process_id").val(3);

            var kantar_id=$("#device_id").val();
            let kntUrl = $("#kantar_devices_url").val();
            if(kntUrl == ''){
                Swal.fire("Size atanmış bir kantar bulunmamaktadır. Lütfen sistem yöneticinizle iletişime geçiniz!");
                return false;
            }

            let basket_counter = Number($("#basket_elements_row").val()); 
            let selectedRows = [];

            for (let index = 1; index <= basket_counter; index++) {
                let rowTypeEl = document.getElementById("row_type" + index);
                let oldStatusEl = document.getElementById("device_old_status" + index);

                if (!rowTypeEl || !oldStatusEl) continue;

                if (rowTypeEl.value == 1 && oldStatusEl.value == 0) {
                    selectedRows.push(index);
                }
            }
            if (selectedRows.length == 0) {
                Swal.fire('Tartım Alınamaz!');
                enable_data_buttons(param);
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
                    var first = parseFloat($("#first_weight").val()) || parseFloat(0);
                    var last_weight = $("#last_weight").val();
                    
                    /* Tartım Kontrol */
                        let net_control_weight = response - first;
                        
                        net_control_weight = Math.abs(net_control_weight);

                        let tbi_total_weight = parseFloat($("#tbi_total_weight").val()) || parseFloat(0);

                        let tbi_total_minus_percent = 0;
                        let tbi_total_plus_percent = 0;


                        
                        if (Number(net_control_weight) < 1000) {
                            tbi_total_minus_percent = (tbi_total_weight * 0.9);
                            tbi_total_plus_percent = (tbi_total_weight * 1.1);
                        } 
                        else if (Number(net_control_weight) < 2500) {
                            tbi_total_minus_percent = (tbi_total_weight * 0.92);
                            tbi_total_plus_percent = (tbi_total_weight * 1.08);
                        } 
                        else if (Number(net_control_weight) < 5000) {
                            tbi_total_minus_percent = (tbi_total_weight * 0.95);
                            tbi_total_plus_percent = (tbi_total_weight * 1.05);
                        } 
                        else if (Number(net_control_weight) < 8000) {
                            tbi_total_minus_percent = (tbi_total_weight * 0.97);
                            tbi_total_plus_percent = (tbi_total_weight * 1.03);
                        } 
                        else if (Number(net_control_weight) < 14000) {
                            tbi_total_minus_percent = (tbi_total_weight * 0.975);
                            tbi_total_plus_percent = (tbi_total_weight * 1.025);
                        } 
                        else if (Number(net_control_weight) < 20000) {
                            tbi_total_minus_percent = (tbi_total_weight * 0.98);
                            tbi_total_plus_percent = (tbi_total_weight * 1.02);
                        } 
                        else if (Number(net_control_weight) < 27000) {
                            tbi_total_minus_percent = (tbi_total_weight * 0.9815);
                            tbi_total_plus_percent = (tbi_total_weight * 1.0185);
                        }
                        else {
                            tbi_total_minus_percent = (tbi_total_weight * 0.9815);
                            tbi_total_plus_percent = (tbi_total_weight * 1.0185);
                        }

                        <cfif session.ep.userid eq 1 or session.ep.userid eq 160>
                            row_update(1);
                            control_flag = 1;
                        <cfelseif len(tbi_selected_dep.BRANCH_ID) and tbi_selected_dep.BRANCH_ID eq 10>
                            row_update(1);
                            control_flag = 1;
                        <cfelse>
                            if (tbi_total_minus_percent <= net_control_weight && net_control_weight <= tbi_total_plus_percent) {
                                row_update(1);
                                control_flag = 1;
                            }
                        </cfif>

                        if (control_flag == 0) {
                            Swal.fire('Tartım Kabul Edilemedi!<br>Net KG:<b style="color:red;"> '+net_control_weight+'</b>');
                            enable_data_buttons(param);
                            return false;
                        }
                    /* Tartım Kontrol */

                    
                    let device_total = $("#tbi_device_total").val();
                    let old_net_kg = '<cfoutput>#get_kantar_post.NET_WEIGHT#</cfoutput>';

                    let net_kg_fark = (net_control_weight - old_net_kg)-device_total;
                    if (net_kg_fark != 0) {
                        let oranlar = [];
                        let toplamOran = 0;

                        for (let i = 0; i < selectedRows.length; i++) {
                            let iid = selectedRows[i];
                            let row_kg = parseFloat(document.getElementById("row_kg" + iid).value) || 0;

                            let rawOran = (row_kg / device_total) * 100;
                            let rounded = Math.round(rawOran);

                            oranlar.push({
                                iid: iid,
                                raw: rawOran,
                                oran: rounded,
                                frac: rawOran - Math.floor(rawOran)
                            });

                            toplamOran += rounded;
                        }

                        while (toplamOran !== 100) {
                            if (toplamOran < 100) {
                                // küsuratı EN BÜYÜK olana +1
                                oranlar.sort((a, b) => b.frac - a.frac);
                                oranlar[0].oran += 1;
                                toplamOran += 1;
                            } else {
                                // küsuratı EN KÜÇÜK olana -1
                                oranlar.sort((a, b) => a.frac - b.frac);
                                oranlar[0].oran -= 1;
                                toplamOran -= 1;
                            }
                        }

                        for (let i = 0; i < oranlar.length; i++) {
                            let rowFark = (net_kg_fark * oranlar[i].oran) / 100;

                            // 2233.66 → 2234 | 2233.24 → 2233
                            rowFark = Math.round(rowFark);

                            document.getElementById("row_fark" + oranlar[i].iid).value = rowFark;
                            document.getElementById("fark_str" + oranlar[i].iid).innerHTML = rowFark+' KG';
                            /*
                                document.getElementById("fark_str" + oranlar[i].iid).innerHTML = rowFark+' - %'+oranlar[i].oran;
                            */
                        }
                    }

                    //row_update(1);
                    if (last_weight == 0) {
                        $("#last_weight").val(response);
                        $("#last_weight_text").val(response+" KG");
                        let net_weight = Number(response)-Number(first);
                        if (net_weight < 0) {
                            net_weight = -1 * net_weight
                        }
                        $("#net_weight").val(net_weight);
                        $("#net_weight_text").val(net_weight+" KG");
                    }
                    else
                    {
                        let kalem_tartim = Number(response)-Number(last_weight);
                        if (kalem_tartim < 0) {
                            kalem_tartim = -1 * kalem_tartim
                        }
                        
                        $("#last_weight").val(response);
                        $("#last_weight_text").val(response+" KG");

                        let net_weight = Number(response)-Number(first);
                        if (net_weight < 0) {
                            net_weight = -1 * net_weight
                        }
                        $("#net_weight").val(net_weight);
                        $("#net_weight_text").val(net_weight+" KG");
                    }
                    enable_data_buttons(param);
                },
                error: function(xhr) {
                    alert("Kantardan düzgün veri alınamadı!");
                    console.log("error calıstı");
                    hasError = true;
                }
            });
        }
    /* Satış Tartım */

    /* Alış Tartım */
        function tartimAl(param) {
            let basket_counters = Number($("#basket_elements_row").val()); 
            if (param != basket_counters) {
                Swal.fire("Tartım Yapılamaz !")
                return false;
            }
            else if (document.getElementById("deliver_dept_name"+basket_counters).value=='') {
                Swal.fire("Depo Seçiniz !")
                return false;
            }
            else
            {
                disable_data_buttons(param);
                $("#process_id").val(3);
                var kantar_id=$("#device_id").val();
                let kntUrl = $("#kantar_devices_url").val();
                if(kntUrl == ''){
                    Swal.fire("Size atanmış bir kantar bulunmamaktadır. Lütfen sistem yöneticinizle iletişime geçiniz!");
                    return false;
                }
                $.ajax({
                    timeout: 50000,
                    method: "GET",
                    crossDomain:true,
                    url: kntUrl,
                    success: function(response) {
                        var first = $("#first_weight").val();
                        var last_weight = $("#last_weight").val();
                        if (last_weight == 0) {
                            $("#last_weight").val(response);
                            $("#last_weight_text").val(response+" KG");
                            let net_weight = Number(response)-Number(first);
                            if (net_weight < 0) {
                                net_weight = -1 * net_weight
                            }
                            $("#net_weight").val(net_weight);
                            $("#net_weight_text").val(net_weight+" KG");
                            $("#row_weight"+param).val(net_weight);
                            $("#row_weight_text"+param).val(net_weight+" KG");
                        }
                        else
                        {
                            let kalem_tartim = Number(response)-Number(last_weight);
                            if (kalem_tartim < 0) {
                                kalem_tartim = -1 * kalem_tartim
                            }
                            $("#row_weight"+param).val(kalem_tartim);
                            $("#row_weight_text"+param).val(kalem_tartim+" KG");
                            
                            $("#last_weight").val(response);
                            $("#last_weight_text").val(response+" KG");

                            let net_weight = Number(response)-Number(first);
                            if (net_weight < 0) {
                                net_weight = -1 * net_weight
                            }
                            $("#net_weight").val(net_weight);
                            $("#net_weight_text").val(net_weight+" KG");
                        }
                        var user_id = '<cfoutput>#session.ep.userid#</cfoutput>';
                        $("#action_date"+param).val('<cfoutput>#dateFormat(now(),"yyyy-mm-dd")# #timeFormat(now(),"HH:mm:ss")#</cfoutput>');
                        $("#action_emp"+param).val(user_id);
                        enable_data_buttons(param); 
                    },
                    error: function(xhr) {
                        alert("Kantardan düzgün veri alınamadı!");
                        console.log("error calıstı");
                        hasError = true;
                    }
                });
            }
        }
        function appendBasket() {
            if(document.getElementById("tbi_ok_button")){
                document.getElementById("tbi_ok_button").style.display='none';
            }

            let basket_counter = Number($("#basket_elements_row").val()); 
            let row_wight_cntrl = $("#row_weight"+basket_counter).val();
            if (row_wight_cntrl == 0) {
                Swal.fire("Tartım Alınız!")
                return false;
            }
            else
            {
                let tbi_branch_id = 0;
                let tbi_department_id = 0;
                let tbi_location_id = "";
                let tbi_location_name = "";

                <cfif emp_location.recordCount neq 0>
                    tbi_branch_id = "<cfoutput>#emp_location.BRANCH_ID#</cfoutput>";
                    tbi_department_id = "<cfoutput>#emp_location.DEPARTMENT_ID#</cfoutput>";
                    tbi_location_id = "<cfoutput>#emp_location.LOCATION_ID#</cfoutput>";
                    tbi_location_name = "<cfoutput>#emp_location.LOCATION_NAME#</cfoutput>";
                </cfif>

                basket_counter += 1;
                $("#basket_elements_row").val(basket_counter);
                let hmtl=`<tr id="row`+basket_counter+`">
                    <input type="hidden" name="action_date`+basket_counter+`" id="action_date`+basket_counter+`" value="">
                    <input type="hidden" name="action_emp`+basket_counter+`" id="action_emp`+basket_counter+`" value="">
                    <td align="center" class="small">
                        <b><i class="fa fa-minus" onclick='removeItem(row`+basket_counter+`,`+basket_counter+`)'></i></b>
                    </td>
                    <td>
                        <div class="input-group" onClick="pencere_ac_warehause(`+basket_counter+`);">
                            <input type="hidden" name="branch_id`+basket_counter+`" id="branch_id`+basket_counter+`" value="`+tbi_branch_id+`">
                            <input type="hidden" name="deliver_loc_id`+basket_counter+`" id="deliver_loc_id`+basket_counter+`" value="`+tbi_location_id+`">
                            <input type="hidden" name="deliver_dept_id`+basket_counter+`" id="deliver_dept_id`+basket_counter+`" value="`+tbi_department_id+`">
                            <input type="text" style="width:98%;" name="deliver_dept_name`+basket_counter+`" id="deliver_dept_name`+basket_counter+`" value="`+tbi_location_name+`" readonly>
                            <span class="input-group-addon icon-ellipsis"></span>
                        </div>
                    </td>
                    <td>
                        <div class="input-group" style="width:98%;">
                            <input type="text" style="width:98%;"  name="note`+basket_counter+`" id="note`+basket_counter+`" value="">
                        </div>
                    </td>
                    <td class="small">
                        <div class="input-group">
                            <input type="hidden" name="row_weight`+basket_counter+`" id="row_weight`+basket_counter+`" value="0">
                            <input type="text" class="moneybox" style="color:red; font-weight:bold;" name="row_weight_text`+basket_counter+`" id="row_weight_text`+basket_counter+`" value="0 KG" readonly>
                        </div>
                    </td>
                    <td class="small" align="center">
                        <font size="4" style="color:rgb(15, 29, 63);"><i class="fa fa-download" id="fa-download`+basket_counter+`" onclick="tartimAl('`+basket_counter+`')"></i></font>
                    </td>
                    <td class="small" align="center" onclick="kalem_ref('`+basket_counter+`')">
                        <font size="4"  style="color:rgb(7, 53, 88); cursor: pointer;"><span class="icn-md fa fa-refresh"></span></font>
                    </td>
                </tr>`
                document.getElementById("basket_elements_row").value = basket_counter;
                basket_counter += 1;
                $("#table_body").append(hmtl);    
            }
        }

        function kalem_ref(param) {
            let tmp_tartim = $("#row_weight"+param).val();
            let cntrl_basket = Number($("#basket_elements_row").val()); 
            if (tmp_tartim != 0 && cntrl_basket == param) {
                $("#row_weight"+param).val(0);
                $("#row_weight_text"+param).val("0 KG");
                
                let last_weight = $("#last_weight").val();
                let first_weight = $("#first_weight").val();
                if(last_weight>first_weight){
                    if(param ==1){
                        last_weight =last_weight- tmp_tartim-first_weight;
                    }
                    else{
                        last_weight =last_weight- tmp_tartim;
                    }
                }
                else{
                    if(param ==1){
                        last_weight =Number(last_weight)+ Number(tmp_tartim) - Number(first_weight);
                    }
                    else{
                        last_weight = Number(last_weight)+ Number(tmp_tartim);
                    }
                }
            
                $("#last_weight").val(last_weight);
                $("#last_weight_text").val(last_weight+" KG");

                let net_weight = $("#net_weight").val();
                net_weight =net_weight- tmp_tartim;
                $("#net_weight").val(net_weight);
                $("#net_weight_text").val(net_weight+" KG");
            }
           
        }

        function removeItem(param,row){
            if(document.getElementById("tbi_ok_button")){
                document.getElementById("tbi_ok_button").style.display='';
            }
            let cntrl_deger = $("#row_weight"+row).val();
            if (row == 1) {
                Swal.fire("İlk Kayıt Silinemez !")
                return false;
            }
            if (cntrl_deger == 0) {
                document.getElementById(param.id).remove();
            }
            else
            {
                Swal.fire("Tartımı Alınmış Kayıt Silinemez!")
                return false;
            }
            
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
    /* Alış Tartım */

    function tbi_get_post(action_id) {	
        let kantar_id = '<cfoutput>#attributes.iid#</cfoutput>';
        let return_adress = "<cfoutput>#request.self#</cfoutput>?fuseaction=tbi.kantar_head_upd&iid="+kantar_id
        window.location.href=return_adress;
    }

    function kantar_sumbit(params) {	
        let return_adress = "<cfoutput>#request.self#</cfoutput>?fuseaction=tbi.kantar_head_upd&iid="+params
        window.location.href=return_adress;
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
    }
</script>