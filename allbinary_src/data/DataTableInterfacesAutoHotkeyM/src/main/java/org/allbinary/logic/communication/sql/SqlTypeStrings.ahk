; Generated Code Do Not Modify
; package org.allbinary.logic.communication.sql

class SqlTypeStrings extends JObject {
    f_CHAR_COLUMN := JNull
    f_INT_COLUMN := JNull
    f_MAX_SIZE := JNull
    f_SIXTY_SIZE := JNull
    f_NOT_NULL := JNull
    f_ONE_SIZE := JNull
    f_TWO_SIZE := JNull
    f_THREE_SIZE := JNull
    f_SIX_SIZE := JNull
    f_ELEVEN_SIZE := JNull
    f_TWELVE_SIZE := JNull
    f_ONE_KB_CHAR_COLUMN := JNull
    f_MAX_CHAR_COLUMN := JNull
    f_MAX_CHAR_COLUMN_NOT_NULL := JNull
    f_SIXTY_CHAR_COLUMN_NOT_NULL := JNull
    f_ONE_CHAR_COLUMN_NOT_NULL := JNull
    f_SIX_CHAR_COLUMN_NOT_NULL := JNull
    f_TWELVE_CHAR_COLUMN_NOT_NULL := JNull
    f_TWO_INT_NOT_NULL := JNull
    f_THREE_INT_NOT_NULL := JNull
    f_FOUR_INT_NOT_NULL := JNull
    f_MAX_INT_NOT_NULL := JNull
    f_MAX_INT_UNSIGNED := JNull
    f_MAX_INT_UNSIGNED_NOT_NULL := JNull
    f_MAX_BIG_INT_NOT_NULL := JNull
    f_MAX_BIG_INT_UNSIGNED := JNull
    f_MAX_BIG_INT_UNSIGNED_NOT_NULL := JNull
    f_MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL := JNull
    f_LONG_BLOB := JNull
    f_BLOB := JNull
    f_BLOB_NOT_NULL := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "SqlTypeStrings")
            return
        SqlTypeStrings.f_instance := SqlTypeStrings().jinit_SqlTypeStrings_0()
    }

    initFields_SqlTypeStrings() {
        this.f_CHAR_COLUMN := "VARCHAR"
        this.f_INT_COLUMN := "VARCHAR"
        this.f_MAX_SIZE := "(255)"
        this.f_SIXTY_SIZE := "(60)"
        this.f_NOT_NULL := "NOT NULL"
        this.f_ONE_SIZE := "(1)"
        this.f_TWO_SIZE := "(2)"
        this.f_THREE_SIZE := "(3)"
        this.f_SIX_SIZE := "(6)"
        this.f_ELEVEN_SIZE := "(11)"
        this.f_TWELVE_SIZE := "(12)"
        this.f_ONE_KB_CHAR_COLUMN := StringMaker().jinit_StringMaker_0().append_1(CommonSeps.getInstance_0().f_SPACE).append_1(this.f_CHAR_COLUMN).append_1("(1024)").append_1(CommonSeps.getInstance_0().f_COMMA_SEP).toString_0()
        this.f_MAX_CHAR_COLUMN := StringMaker().jinit_StringMaker_0().append_1(CommonSeps.getInstance_0().f_SPACE).append_1(this.f_CHAR_COLUMN).append_1(this.f_MAX_SIZE).append_1(CommonSeps.getInstance_0().f_COMMA_SEP).toString_0()
        this.f_MAX_CHAR_COLUMN_NOT_NULL := StringMaker().jinit_StringMaker_0().append_1(CommonSeps.getInstance_0().f_SPACE).append_1(this.f_CHAR_COLUMN).append_1(this.f_MAX_SIZE).append_1(CommonSeps.getInstance_0().f_SPACE).append_1(this.f_NOT_NULL).append_1(CommonSeps.getInstance_0().f_COMMA_SEP).toString_0()
        this.f_SIXTY_CHAR_COLUMN_NOT_NULL := StringMaker().jinit_StringMaker_0().append_1(CommonSeps.getInstance_0().f_SPACE).append_1(this.f_CHAR_COLUMN).append_1(this.f_SIXTY_SIZE).append_1(this.f_NOT_NULL).append_1(CommonSeps.getInstance_0().f_COMMA_SEP).toString_0()
        this.f_ONE_CHAR_COLUMN_NOT_NULL := StringMaker().jinit_StringMaker_0().append_1(CommonSeps.getInstance_0().f_SPACE).append_1(this.f_CHAR_COLUMN).append_1(this.f_ONE_SIZE).append_1(this.f_NOT_NULL).append_1(CommonSeps.getInstance_0().f_COMMA_SEP).toString_0()
        this.f_SIX_CHAR_COLUMN_NOT_NULL := StringMaker().jinit_StringMaker_0().append_1(CommonSeps.getInstance_0().f_SPACE).append_1(this.f_CHAR_COLUMN).append_1(this.f_SIX_SIZE).append_1(this.f_NOT_NULL).append_1(CommonSeps.getInstance_0().f_COMMA_SEP).toString_0()
        this.f_TWELVE_CHAR_COLUMN_NOT_NULL := StringMaker().jinit_StringMaker_0().append_1(CommonSeps.getInstance_0().f_SPACE).append_1(this.f_CHAR_COLUMN).append_1(this.f_TWELVE_SIZE).append_1(this.f_NOT_NULL).append_1(CommonSeps.getInstance_0().f_COMMA_SEP).toString_0()
        this.f_TWO_INT_NOT_NULL := " INT(2) NOT NULL, "
        this.f_THREE_INT_NOT_NULL := " INT(3) NOT NULL, "
        this.f_FOUR_INT_NOT_NULL := " INT(4) NOT NULL, "
        this.f_MAX_INT_NOT_NULL := " INT(11) NOT NULL, "
        this.f_MAX_INT_UNSIGNED := " INT(11) UNSIGNED, "
        this.f_MAX_INT_UNSIGNED_NOT_NULL := " INT(11) UNSIGNED NOT NULL, "
        this.f_MAX_BIG_INT_NOT_NULL := " BIGINT(19) NOT NULL, "
        this.f_MAX_BIG_INT_UNSIGNED := " BIGINT(19) UNSIGNED, "
        this.f_MAX_BIG_INT_UNSIGNED_NOT_NULL := " BIGINT(19) UNSIGNED NOT NULL, "
        this.f_MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL := " BIGINT(19) UNSIGNED AUTO_INCREMENT NOT NULL,"
        this.f_LONG_BLOB := " LONGBLOB, "
        this.f_BLOB := " BLOB, "
        this.f_BLOB_NOT_NULL := " BLOB NOT NULL, "
    }

    jinit_SqlTypeStrings_0() {
        this.jinit_JObject_0()
        this.initFields_SqlTypeStrings()
        return this
    }
    static getInstance_0() {
        return SqlTypeStrings.f_instance
    }
}


