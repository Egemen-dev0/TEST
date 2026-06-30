<cfprocessingdirective pageencoding="utf-8">
<cfparam name="attributes.process_date1" default="#dateformat(now(),'dd/mm/yyyy')#">
<cfparam name="attributes.process_date2" default="#dateformat(now(),'dd/mm/yyyy')#">
<cfparam name="attributes.filter" default="">
<cfparam name="attributes.state" default="">
<cfparam name="attributes.process" default="">
<cfparam name="attributes.branch" default="">
<cfparam name="attributes.is_active" default="1">
<cf_date tarih="attributes.process_date1">
<cf_date tarih="attributes.process_date2">
<style>
    td{ color:black; font-weight:bold;}
</style>

<cfquery name="kantar_list" datasource="#dsn#">
    SELECT
        TB.KANTAR_ID
        ,TB.KANTAR_NO
        ,TB.PROCESS_CAT
        ,TB.PROCESS_ID
        ,TB.VEHICLE_PLAQUE
        ,TB.ACTION_ID 
        ,TB.ACTION_NO
        ,TB.BRANCH_ID
        ,B.BRANCH_NAME
        ,E.EMPLOYEE_NAME+' '+E.EMPLOYEE_SURNAME AS EMPLOYEE_NAME
        ,ISNULL(C.FULLNAME,TB.COMPANY_NAME) AS COMPANY_NAME
        ,TB.NET_WEIGHT
        ,TB.RECORD_EMP
        ,TB.RECORD_DATE
        ,TB.UPDATE_EMP
        ,TB.UPDATE_DATE
        ,CASE
            WHEN TB.PROCESS_ID = 4 THEN DATEDIFF(MINUTE,TB.RECORD_DATE,TB.UPDATE_DATE)
        ELSE 
            DATEDIFF(MINUTE,TB.RECORD_DATE,GETDATE()) END AS DAKIKA
    FROM
        TBI_KANTAR_HEAD TB
        INNER JOIN EMPLOYEES E ON E.EMPLOYEE_ID = TB.RECORD_EMP
        INNER JOIN BRANCH B ON B.BRANCH_ID = TB.BRANCH_ID
        LEFT JOIN COMPANY AS C ON C.COMPANY_ID = TB.COMPANY_ID
    WHERE IS_ACTIVE = '#attributes.is_active#'
        AND CONVERT(DATE, ISNULL(TB.UPDATE_DATE,TB.RECORD_DATE)) >= <cfqueryparam cfsqltype="cf_sql_timestamp" value="#attributes.process_date1#">
        AND CONVERT(DATE, ISNULL(TB.UPDATE_DATE,TB.RECORD_DATE)) <= <cfqueryparam cfsqltype="cf_sql_timestamp" value="#attributes.process_date2#">
        <cfif len(attributes.filter)>
            AND (TB.KANTAR_NO LIKE '%#attributes.filter#%' OR TB.VEHICLE_PLAQUE LIKE '%#attributes.filter#%')
        </cfif>
        <cfif len(attributes.state)>
            AND TB.PROCESS_CAT = #attributes.state#
        </cfif>
        <cfif len(attributes.process)>
            AND TB.PROCESS_ID = #attributes.process#
        </cfif>
        <cfif len(attributes.branch)>
            AND B.BRANCH_ID = #attributes.branch#
        </cfif>
        AND EXISTS (
            SELECT 
                EP.BRANCH_ID 
            FROM 
                EMPLOYEE_POSITION_BRANCHES EP
            WHERE 
                EP.POSITION_CODE = #session.ep.POSITION_CODE#
                AND EP.BRANCH_ID = TB.BRANCH_ID
            GROUP BY 
                EP.BRANCH_ID
        )
    ORDER BY 
        TB.KANTAR_ID DESC
</cfquery>

<cfquery name="branch_list" datasource="#dsn#">
    SELECT 
        B.BRANCH_ID 
        ,B.BRANCH_NAME
    FROM 
        EMPLOYEE_POSITION_BRANCHES EP
        INNER JOIN BRANCH B ON B.BRANCH_ID = EP.BRANCH_ID
    WHERE 
        EP.POSITION_CODE = #session.ep.POSITION_CODE#
        AND B.COMPANY_ID = 1
    GROUP BY 
        B.BRANCH_ID,B.BRANCH_NAME
    ORDER BY 
        B.BRANCH_ID ASC
</cfquery>

<cf_box>
    <cfform name="list_event" method="post" action="#request.self#?fuseaction=tbi.kantar_list">
        <cf_box_search>
            <div class="form-group">
                <input type="text" name="filter" id="filter" value="<cfoutput>#attributes.filter#</cfoutput>" placeholder="Filtre">
            </div>
            <div class="form-group" style="min-width:150px;">
                <select name="state" id="state">
                    <option value="">İşlem Kategorisi</option>
                    <option value="1" <cfif attributes.state eq 1>selected</cfif>>ALIŞ</option>
                    <option value="2" <cfif attributes.state eq 2>selected</cfif>>SATIŞ</option>
                    <option value="3" <cfif attributes.state eq 3>selected</cfif>>HURDA SEVK</option>
                    <option value="4" <cfif attributes.state eq 4>selected</cfif>>TRANSFER</option>
                    <option value="5" <cfif attributes.state eq 5>selected</cfif>>ALIŞ (ESKİ)</option>
                    <option value="6" <cfif attributes.state eq 6>selected</cfif>>SATIŞ (ESKİ)</option>
               </select>
            </div>
            <div class="form-group" style="min-width:150px;">
                <select name="process" id="process">
                    <option value=""><cf_get_lang dictionary_id='36877.Süreç Seçiniz'></option>
                    <option value="2" <cfif attributes.process eq 2>selected</cfif>>1. TARTIM</option>
                    <option value="3" <cfif attributes.process eq 3>selected</cfif>>DEPO YÜKLEME</option>
                    <option value="4" <cfif attributes.process eq 4>selected</cfif>>TAMAMLANDI</option>
               </select>
            </div>
            <div class="form-group" style="min-width:150px;">
                <select name="branch" id="branch">
                    <option value="">Şube Seçiniz</option>
                    <cfoutput query="branch_list">
                        <option value="#branch_list.BRANCH_ID#" <cfif attributes.branch eq branch_list.BRANCH_ID>selected</cfif>>#branch_list.BRANCH_NAME#</option>
                    </cfoutput>
               </select>
            </div>
            <div class="form-group">
                <div class="input-group">
                    <cfinput type="text" class="small" name="process_date1" id="process_date1" placeholder="Başlangıç Tarihi" validate="eurodate" value="#dateformat(attributes.process_date1,dateformat_style)#" >
                    <span class="input-group-addon"><cf_wrk_date_image date_field="process_date1"></span>
                </div>
            </div>
            <div class="form-group">
                <div class="input-group">
                    <cfinput type="text" class="small" name="process_date2" id="process_date2" placeholder="Bitiş Tarihi" validate="eurodate" value="#dateformat(attributes.process_date2,dateformat_style)#" >
                    <span class="input-group-addon"><cf_wrk_date_image date_field="process_date2"></span>
                </div>
            </div>
            <div class="form-group">
                <cf_wrk_search_button is_excel='0' button_type="4" search_function="">
            </div>
        </cf_box_search>
    </cfform>
</cf_box>

<cf_box title="Barkod Listesi" scroll="1" uidrop="1" hide_table_column="1">
    <cf_grid_list>
        <thead>
            <tr>
                <th style="width:5mm;"><cf_get_lang dictionary_id='58577.Sıra'></th>
                <th>Belge No</th>
                <th>İşlem Kat.</th>
                <th><cf_get_lang dictionary_id='58859.Süreç'></th>
                <th><cf_get_lang dictionary_id='57899.Kaydeden'></th>
                <th>Cari Hesap</th>
                <cfif attributes.is_active eq 0>
                    <th>Belge Detayı</th>
                    <th>İptal Nedeni</th>
                <cfelse>
                    <th>Plaka</th>
                    <th>Giriş Tar.</th>
                    <th>Çıkış Tar.</th>
                    <th>Süre</th>
                    <th>KG</th>
                </cfif>
            </tr>
        </thead>
        <tbody>
            <cfif kantar_list.recordCount neq 0>
                <cfoutput query="kantar_list">
                    <cfif kantar_list.DAKIKA gt 0 >
                        <cfset tmpB = kantar_list.DAKIKA Mod 60>
                        <cfset tmpBS = kantar_list.DAKIKA \ 60>
                    <cfelse>
                        <cfset tmpB = 0>
                        <cfset tmpBS = 0>
                    </cfif>
                    <tr>
                        <td>#currentrow#</td>
                        <td>
                            <a href="#request.self#?fuseaction=tbi.kantar_head_upd&iid=#kantar_list.KANTAR_ID#" target="_blank" class="tableyazi">#kantar_list.KANTAR_NO#</a>
                        </td>
                        <td align="center" style="font-weight:bold;">
                            <cfif kantar_list.PROCESS_CAT eq 1>
                                ALIŞ
                            <cfelseif kantar_list.PROCESS_CAT eq 2>
                                SATIŞ
                            <cfelseif kantar_list.PROCESS_CAT eq 3>
                                HURDA SEVK
                            <cfelseif kantar_list.PROCESS_CAT eq 4>
                                TRANSFER
                            <cfelseif kantar_list.PROCESS_CAT eq 5>
                                ALIŞ (ESKİ)
                            <cfelseif kantar_list.PROCESS_CAT eq 6>
                                SATIŞ (ESKİ)
                            </cfif> 
                        </td>
                        <td>
                            <cfif kantar_list.PROCESS_ID eq 2>
                                <span class="ui-stage"style="font-size:11px; background-color:rgb(205, 229, 139); color:rgb(24, 32, 58);">1.TARTIM</span>
                            <cfelseif kantar_list.PROCESS_ID eq 3>
                                <span class="ui-stage"style="font-size:11px; background-color:rgb(155, 187, 238); color:rgb(24, 32, 58);">DEPO YÜKLEME</span>
                            <cfelseif kantar_list.PROCESS_ID eq 4>
                                <span class="ui-stage"style="font-size:11px; background-color:rgb(138, 229, 148); color:rgb(24, 32, 58);">TAMAMLANDI</span>
                            </cfif>
                        </td>
                        <td>#EMPLOYEE_NAME#</td>
                        <td>
                            <cfif len(kantar_list.COMPANY_NAME)>
                                #kantar_list.COMPANY_NAME#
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
                                    #LEFT(company_list.FULLNAME,25)#<cfif company_list.recordCount neq tbi_tmp><br></cfif>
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
                                    #LEFT(company_list.FULLNAME,25)#<cfif company_list.recordCount neq tbi_tmp><br></cfif>
                                    <cfset tbi_tmp += 1>
                                </cfloop>
                            </cfif>
                        </td>
                        <cfif attributes.is_active eq 0>
                            <td>
                                <a onclick="openBoxDraggable('')" href="javascript:;" class="tableyazi">Belge Tarihcesi</a>
                            </td>
                            <cfquery name="active_cntrl" datasource="#dsn#">
                                SELECT NOTE_BODY FROM CatalystErp.NOTES WHERE ACTION_SECTION = 'KANTAR_ID' AND ACTION_ID = #kantar_list.KANTAR_ID# AND COMPANY_ID = #session.ep.company_id#
                            </cfquery>
                            <td style="color:red; font-weight:bold;">
                                <cfif active_cntrl.recordCount gte 0>
                                    #active_cntrl.NOTE_BODY#
                                </cfif>
                            </td>
                        <cfelse>
                            <td>#kantar_list.VEHICLE_PLAQUE#</td>
                            <td>#dateFormat(kantar_list.RECORD_DATE, "dd.mm.yyyy")# / #timeFormat(kantar_list.RECORD_DATE, "HH:nn")#</td>
                            <td>
                                <cfif kantar_list.PROCESS_ID eq 4>
                                    #dateFormat(kantar_list.UPDATE_DATE, "dd.mm.yyyy")# / #timeFormat(kantar_list.UPDATE_DATE, "HH:nn")#
                                <cfelse>
                                    Araç İçeride
                                </cfif>
                            </td>
                            <td <cfif kantar_list.process_id neq 4>style="color:red; font-weight:bold;"</cfif>>#tmpBS# Saat #tmpB# Dk</td>
                            <td align="right">#TlFormat(kantar_list.NET_WEIGHT,0)#</td>
                        </cfif>
                    </tr>
                </cfoutput>
            <cfelse>
                <tr>
                    <td colspan="10" style="text-align:center;">Kayıt Yok!</td>
                </tr>
            </cfif>
        </tbody>
    </cf_grid_list>
</cf_box>
