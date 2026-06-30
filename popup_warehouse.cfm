<cf_box title="Depolar" closable="1" draggable="1" popup_box="1"  uidrop="1" resize="0">
    <ul class="ui-list">
        <cfquery name="GET_WAREHOUSE" datasource="#dsn#">
            SELECT 
                D.DEPARTMENT_STATUS
                ,D.IS_STORE
                ,D.DEPARTMENT_ID
                ,D.DEPARTMENT_HEAD
                ,D.DEPARTMENT_DETAIL
                ,D.ADMIN1_POSITION_CODE
                ,SL.LOCATION_ID
                ,SL.COMMENT
                ,D.DEPARTMENT_HEAD+' - '+SL.COMMENT AS NAMES
                ,B.BRANCH_ID
                ,B.BRANCH_NAME
            FROM
                DEPARTMENT D
                INNER JOIN BRANCH B ON B.BRANCH_ID = D.BRANCH_ID 
                INNER JOIN STOCKS_LOCATION SL ON D.DEPARTMENT_ID = SL.DEPARTMENT_ID
            WHERE 
                D.DEPARTMENT_STATUS = 1
                AND (
                    CAST(D.DEPARTMENT_ID AS NVARCHAR) + '-' + CAST(SL.LOCATION_ID AS NVARCHAR) IN (SELECT LOCATION_CODE FROM EMPLOYEE_POSITION_BRANCHES WHERE POSITION_CODE = #session.ep.position_code#)
                    OR
                    D.DEPARTMENT_ID IN (SELECT DEPARTMENT_ID FROM EMPLOYEE_POSITION_BRANCHES WHERE POSITION_CODE = #session.ep.position_code# AND LOCATION_ID IS NULL)
                )
        </cfquery>
        <cfoutput query="GET_WAREHOUSE">
            <li>
                <a href="javascript:void(0)" onclick="SetWarehouse('#BRANCH_ID#','#DEPARTMENT_ID#','#LOCATION_ID#','#NAMES#','#attributes.siraNo#','#attributes.modal_id#')">
                    <div class="ui-list-left">
                        <span class="ctl-045-warehouse"></span>
                        #NAMES#
                    </div>
                </a>
            </li>
        </cfoutput>
    </ul>
</cf_box>