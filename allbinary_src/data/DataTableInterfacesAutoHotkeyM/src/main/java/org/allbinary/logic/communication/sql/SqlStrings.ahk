; Generated Code Do Not Modify
; package org.allbinary.logic.communication.sql

class SqlStrings extends JObject {
    f_CREATE_DATABASE := JNull
    f_DROP_TABLE := JNull
    f_CREATE_TABLE := JNull
    f_START := JNull
    f_SELECT := JNull
    f_FROM := JNull
    f_SELECT_ALL := JNull
    f_WHERE := JNull
    f_AND := JNull
    f_UPDATE := JNull
    f_SET := JNull
    f_SELECT_ALL_FROM := JNull
    f_DELETE := JNull
    f_LIKE_QUOTE := JNull
    f_INSERT_INTO := JNull
    f_VALUES := JNull
    f_ORDER_BY := JNull
    f_COUNT := JNull
    f_ASC := JNull
    f_DESC := JNull
    f_PRIMARY_KEY := JNull
    f_END := JNull
    f_EQUAL_QUOTE := JNull
    f_CLOSE_QUOTE := JNull
    f_EQUAL_QUOTE_NO_SPACE := JNull
    f_ESCAPE := JNull
    f_DOUBLE_ESCAPE := JNull
    f_MORE_THAN_QUOTE := JNull
    f_LESS_THAN_QUOTE := JNull
    f_SINGLE_QUOTE_COMMA_SEP := JNull
    f_ID := JNull
    f_SQL_STATEMENT_LABEL := JNull
    f_COLUMN_VALUE := JNull
    f_CREATE_RETURN := JNull
    f_FIELD_VALUE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "SqlStrings")
            return
        SqlStrings.f_instance := SqlStrings().jinit_SqlStrings_0()
    }

    initFields_SqlStrings() {
        this.f_CREATE_DATABASE := "CREATE DATABASE "
        this.f_DROP_TABLE := "DROP TABLE "
        this.f_CREATE_TABLE := "CREATE TABLE "
        this.f_START := " ("
        this.f_SELECT := "SELECT "
        this.f_FROM := " FROM "
        this.f_SELECT_ALL := "SELECT *"
        this.f_WHERE := " WHERE "
        this.f_AND := " AND "
        this.f_UPDATE := "UPDATE "
        this.f_SET := " SET "
        this.f_SELECT_ALL_FROM := (this.f_SELECT_ALL . this.f_FROM)
        this.f_DELETE := "DELETE"
        this.f_LIKE_QUOTE := " LIKE `""
        this.f_INSERT_INTO := "INSERT INTO "
        this.f_VALUES := " VALUES ('"
        this.f_ORDER_BY := "ORDER BY"
        this.f_COUNT := "COUNT("
        this.f_ASC := "ASC"
        this.f_DESC := "DESC"
        this.f_PRIMARY_KEY := "PRIMARY KEY("
        this.f_END := ") )"
        this.f_EQUAL_QUOTE := " = `""
        this.f_CLOSE_QUOTE := CommonSeps.getInstance_0().f_QUOTE
        this.f_EQUAL_QUOTE_NO_SPACE := "=`""
        this.f_ESCAPE := "\"
        this.f_DOUBLE_ESCAPE := "\\"
        this.f_MORE_THAN_QUOTE := " > `""
        this.f_LESS_THAN_QUOTE := " < `""
        this.f_SINGLE_QUOTE_COMMA_SEP := "','"
        this.f_ID := "ID"
        this.f_SQL_STATEMENT_LABEL := "SQL Statement: "
        this.f_COLUMN_VALUE := "`nColumn Value: "
        this.f_CREATE_RETURN := " Created Successfully"
        this.f_FIELD_VALUE := "`nField Value: "
    }

    jinit_SqlStrings_0() {
        this.jinit_JObject_0()
        this.initFields_SqlStrings()
        return this
    }
    static getInstance_0() {
        return SqlStrings.f_instance
    }
}


