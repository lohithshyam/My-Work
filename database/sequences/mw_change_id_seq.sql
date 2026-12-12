-- Sequence used by the header insert trigger to generate the reference.
-- CHANGE_ID remains an identity column; the trigger supplies this value so
-- CHANGE_REF can be created in the same insert.
CREATE SEQUENCE MW_CHANGE_ID_SEQ START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
