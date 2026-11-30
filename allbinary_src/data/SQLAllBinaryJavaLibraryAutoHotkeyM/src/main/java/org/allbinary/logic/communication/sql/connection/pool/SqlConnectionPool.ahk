; Generated Code Do Not Modify
; package org.allbinary.logic.communication.sql.connection.pool

class SqlConnectionPool extends JObject {
    f_logUtil := JNull
    f_stdUtil := JNull
    f_connectionHashMap := JNull
    f_FIRST_NEW_CONNECTION_CREATED := JNull
    f_FIRST := JNull
    f_NEW_CONNECTION_FOR := JNull
    f_CREATED := JNull
    f_NUMBER_OF_SQL_CONNECTIONS_FOR := JNull
    f_NUMBER_OF_SQL_CONNECTION_VECTORS := JNull
    f_IS := JNull
    f_CONNECTION_ALLREADY_CLOSED := JNull
    f_METHOD_GET := JNull
    f_METHOD_ADD := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "SqlConnectionPool")
            return
        SqlConnectionPool.f_instance := SqlConnectionPool().jinit_SqlConnectionPool_0()
    }

    initFields_SqlConnectionPool() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_stdUtil := StdUtil.getInstance_0()
        this.f_connectionHashMap := JNull
        this.f_FIRST_NEW_CONNECTION_CREATED := "First New Connection Created: "
        this.f_FIRST := "First "
        this.f_NEW_CONNECTION_FOR := "New Connection For "
        this.f_CREATED := " Created"
        this.f_NUMBER_OF_SQL_CONNECTIONS_FOR := "Number Of Sql Connections for: "
        this.f_NUMBER_OF_SQL_CONNECTION_VECTORS := "Number Of Sql Connection Vectors: "
        this.f_IS := " is "
        this.f_CONNECTION_ALLREADY_CLOSED := "Connection AllReady Closed"
        this.f_METHOD_GET := "get()"
        this.f_METHOD_ADD := "add()"
    }
    static getInstance_0() {
        return SqlConnectionPool.f_instance
    }
    jinit_SqlConnectionPool_0() {
        this.jinit_JObject_0()
        this.initFields_SqlConnectionPool()
        return this
    }
    get_1(l_url) {
        if ((this.f_connectionHashMap == JNull)) {
            this.f_connectionHashMap := this.f_stdUtil.createHashMap_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGPOOL)) {
                this.f_logUtil.putF_3((this.f_FIRST_NEW_CONNECTION_CREATED . l_url), this, this.f_METHOD_GET)
            }
            return DriverManager.getConnection_1(l_url)
        } else {
            l_connectionVector := this.f_connectionHashMap.get_1(l_url)
            if ((l_connectionVector == JNull)) {
                l_connectionVector := BasicArrayListD().jinit_BasicArrayListD_0()
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGPOOL)) {
                    l_stringBuffer := StringMaker().jinit_StringMaker_0()
                    l_stringBuffer.append_1(this.f_FIRST)
                    l_stringBuffer.append_1(this.f_NEW_CONNECTION_FOR)
                    l_stringBuffer.append_1(l_url)
                    l_stringBuffer.append_1(this.f_CREATED)
                    this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_METHOD_GET)
                }
                return DriverManager.getConnection_1(l_url)
            } else if ((l_connectionVector.size_0() == 0)) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGPOOL)) {
                    this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_NEW_CONNECTION_FOR).append_1(l_url).append_1(this.f_CREATED).toString_0(), this, this.f_METHOD_GET)
                }
                return DriverManager.getConnection_1(l_url)
            } else {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_size := l_connectionVector.size_0()
                l_i := 0
                jforN74152 := true
                while ((jforN74152 ? (jforN74152 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
                    l_sqlConnection := l_connectionVector.get_1(l_i)
                    if ((!l_sqlConnection.isClosed_0())) {
                        l_connectionVector.remove_1(l_sqlConnection)
                        this.f_connectionHashMap.put_2(l_url, l_connectionVector)
                        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGPOOL)) {
                            l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                            l_stringBuffer.append_1(this.f_NUMBER_OF_SQL_CONNECTIONS_FOR)
                            l_stringBuffer.append_1(l_url)
                            l_stringBuffer.append_1(this.f_IS)
                            l_stringBuffer.appendint_1(l_connectionVector.size_0())
                            this.f_logUtil.putF_3((this.f_NUMBER_OF_SQL_CONNECTION_VECTORS . JR.str(this.f_connectionHashMap.size_0())), this, this.f_METHOD_GET)
                            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_METHOD_GET)
                        }
                        return l_sqlConnection
                    }
                }
            }
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGPOOL)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.f_NEW_CONNECTION_FOR)
            l_stringBuffer.append_1(l_url)
            l_stringBuffer.append_1(this.f_CREATED)
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_METHOD_GET)
        }
        return DriverManager.getConnection_1(l_url)
    }
    add_2(l_url, l_sqlConnection) {
        if ((!l_sqlConnection.isClosed_0())) {
            l_connectionVector := JNull
            if ((this.f_connectionHashMap == JNull)) {
                this.f_connectionHashMap := this.f_stdUtil.createHashMap_0()
                l_connectionVector := BasicArrayListD().jinit_BasicArrayListD_0()
                l_connectionVector.add_1(l_sqlConnection)
            } else {
                l_connectionVector := this.f_connectionHashMap.get_1(l_url)
                if ((l_connectionVector == JNull)) {
                    l_connectionVector := BasicArrayListD().jinit_BasicArrayListD_0()
                }
                l_connectionVector.add_1(l_sqlConnection)
                this.f_connectionHashMap.put_2(l_url, l_connectionVector)
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGPOOL)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1(this.f_NUMBER_OF_SQL_CONNECTIONS_FOR)
                l_stringBuffer.append_1(l_url)
                l_stringBuffer.append_1(this.f_IS)
                l_stringBuffer.appendint_1(l_connectionVector.size_0())
                this.f_logUtil.putF_3((this.f_NUMBER_OF_SQL_CONNECTION_VECTORS . JR.str(this.f_connectionHashMap.size_0())), this, this.f_METHOD_ADD)
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_METHOD_ADD)
            }
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGPOOL)) {
            this.f_logUtil.putF_3(this.f_CONNECTION_ALLREADY_CLOSED, this, this.f_METHOD_ADD)
        }
    }
}


