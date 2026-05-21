SELECT             TABLE_NAME,
            COMMENT
FROM            USER_TAB_COMMENTS
WHERE            TABLE_NAME = 'BANCO';



SELECT            CONSTRAINT_NAME,
            CONSTRAINT_TYPE,
            TABLE_NAME
FROM             USER_CONSTRAINTS
WHERE            TABLE_NAME = 'BANCO';