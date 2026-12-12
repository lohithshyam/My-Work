-- Run from this script's directory with SQLcl: @install.sql
WHENEVER SQLERROR EXIT SQL.SQLCODE
DECLARE
    L_CONFLICTS PLS_INTEGER;
BEGIN
    IF SYS_CONTEXT('USERENV', 'SESSION_USER') <> 'WKSP_SABO' THEN
        RAISE_APPLICATION_ERROR(-20001, 'Connect as WKSP_SABO before installing MY WORK.');
    END IF;
    SELECT COUNT(*) INTO L_CONFLICTS
      FROM USER_OBJECTS
     WHERE SUBSTR(OBJECT_NAME, 1, 3) = 'MW_';
    IF L_CONFLICTS > 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'MW_ objects already exist in WKSP_SABO. Review before installation.');
    END IF;
END;
/
@@../sequences/mw_change_id_seq.sql
@@../tables/mw_change_hdr.sql
@@../tables/mw_change_details.sql
@@../tables/mw_change_objects.sql
@@../tables/mw_change_scripts.sql
@@../tables/mw_change_testing.sql
@@../tables/mw_change_attachments.sql
@@../tables/mw_change_history.sql
@@../constraints/mw_change_foreign_keys.sql
@@../constraints/mw_change_checks.sql
@@../indexes/mw_change_indexes.sql
@@../triggers/mw_change_hdr_biu.sql
@@../triggers/mw_change_hdr_history_aiu.sql
@@../views/mw_change_dashboard_v.sql
PROMPT MY WORK database objects installed.


