; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.payment.gateway.transaction

class TransactionResult extends JObject {
    static jinterfaces := " TransactionResultInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_keyValuePairs := JNull
    f_result := JNull

    initFields_TransactionResult() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_TransactionResult_1_String(l_result) {
        this.jinit_JObject_0()
        this.initFields_TransactionResult()
        try {
            this.f_result := l_result
            l_tokenizer := Tokenizer().jinit_Tokenizer_1(CommonSeps.getInstance_0().f_AMPERSAND)
            l_tokens := l_tokenizer.getTokensFromString_2(l_result, BasicArrayListD().jinit_BasicArrayListD_0())
            l_tokenizer2 := Tokenizer().jinit_Tokenizer_1(CommonSeps.getInstance_0().f_EQUALS)
            l_hashtable := l_tokenizer2.getTokens_1(l_tokens)
            this.f_keyValuePairs.putAll_1(l_hashtable)
        } catch Any as jcaughtN69577e {
            jcaughtN69577 := JR.caught(jcaughtN69577e)
            if (JR.instanceOf(jcaughtN69577, "Exception")) {
                l_e := jcaughtN69577
            l_exceptionMessage := "TransactionResult Constructor Failed"
            this.f_logUtil.putF_3(l_exceptionMessage, this, this.f_commonStrings.f_CONSTRUCTOR)
            } else {
                throw jcaughtN69577
            }
        }
        return this
    }
    jinit_TransactionResult_1_HashMap(l_keyValuePairs) {
        this.jinit_JObject_0()
        this.initFields_TransactionResult()
        l_keyValuePairs := l_keyValuePairs
        this.f_result := "Needs to have the hashmap converted to string for other constructor"
        return this
    }
    toString_0() {
        return this.f_result
    }
    toHashMap_0() {
        return this.f_keyValuePairs
    }
    getAllPossibleKeys_0() {
        l_paymentTransactionKeysFactory := PaymentTransactionKeysFactory.getInstance_0()
        l_verisignResponseKeys := BasicArrayListD().jinit_BasicArrayListD_0()
        l_verisignResponseKeys.add_1(l_paymentTransactionKeysFactory.f_RESULT.toString_0())
        l_verisignResponseKeys.add_1(l_paymentTransactionKeysFactory.f_PNREF.toString_0())
        l_verisignResponseKeys.add_1(l_paymentTransactionKeysFactory.f_RESPMSG.toString_0())
        l_verisignResponseKeys.add_1(l_paymentTransactionKeysFactory.f_AUTHCODE.toString_0())
        l_verisignResponseKeys.add_1(l_paymentTransactionKeysFactory.f_AVSADDR.toString_0())
        l_verisignResponseKeys.add_1(l_paymentTransactionKeysFactory.f_AVSZIP.toString_0())
        l_verisignResponseKeys.add_1(l_paymentTransactionKeysFactory.f_ORIGRESULT.toString_0())
        l_verisignResponseKeys.add_1(l_paymentTransactionKeysFactory.f_STATUS.toString_0())
        l_verisignResponseKeys.add_1(l_paymentTransactionKeysFactory.f_FRAUDCODE.toString_0())
        l_verisignResponseKeys.add_1(l_paymentTransactionKeysFactory.f_FRAUDMSG.toString_0())
        l_verisignResponseKeys.add_1(l_paymentTransactionKeysFactory.f_ERRCODE.toString_0())
        l_verisignResponseKeys.add_1(l_paymentTransactionKeysFactory.f_SCORE.toString_0())
        l_verisignResponseKeys.add_1(l_paymentTransactionKeysFactory.f_REASON1.toString_0())
        l_verisignResponseKeys.add_1(l_paymentTransactionKeysFactory.f_REASON2.toString_0())
        l_verisignResponseKeys.add_1(l_paymentTransactionKeysFactory.f_REASON3.toString_0())
        l_verisignResponseKeys.add_1(l_paymentTransactionKeysFactory.f_EXCEPTION1.toString_0())
        l_verisignResponseKeys.add_1(l_paymentTransactionKeysFactory.f_EXCEPTION2.toString_0())
        l_verisignResponseKeys.add_1(l_paymentTransactionKeysFactory.f_EXCEPTION3.toString_0())
        l_verisignResponseKeys.add_1(l_paymentTransactionKeysFactory.f_EXCEPTION4.toString_0())
        l_verisignResponseKeys.add_1(l_paymentTransactionKeysFactory.f_EXCEPTION5.toString_0())
        l_verisignResponseKeys.add_1(l_paymentTransactionKeysFactory.f_EXCEPTION6.toString_0())
        l_verisignResponseKeys.add_1(l_paymentTransactionKeysFactory.f_EXCEPTION7.toString_0())
        return l_verisignResponseKeys
    }
    getValues_0() {
        l_keyVector := this.getAllPossibleKeys_0()
        l_valueVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_size := l_keyVector.size_0()
        l_i := 0
        jforN71560 := true
        while ((jforN71560 ? (jforN71560 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_key := l_keyVector.get_1(l_i)
            if (this.f_keyValuePairs.containsKey_1(l_key)) {
                l_valueVector.add_1(this.f_keyValuePairs.get_1(l_key))
            } else {
                l_stringUtil := StringUtil.getInstance_0()
                l_valueVector.add_1(l_stringUtil.f_EMPTY_STRING)
            }
        }
        return l_valueVector
    }
    getPnRef_0() {
        return this.f_keyValuePairs.get_1(PaymentTransactionKeysFactory.getInstance_0().f_PNREF.toString_0())
    }
    getRespMsg_0() {
        return this.f_keyValuePairs.get_1(PaymentTransactionKeysFactory.getInstance_0().f_RESPMSG.toString_0())
    }
    getResult_0() {
        return this.f_keyValuePairs.get_1(PaymentTransactionKeysFactory.getInstance_0().f_RESULT.toString_0())
    }
    getScore_0() {
        return this.f_keyValuePairs.get_1(PaymentTransactionKeysFactory.getInstance_0().f_SCORE.toString_0())
    }
    getStatus_0() {
        return this.f_keyValuePairs.get_1(PaymentTransactionKeysFactory.getInstance_0().f_STATUS.toString_0())
    }
    getFraudCode_0() {
        return this.f_keyValuePairs.get_1(PaymentTransactionKeysFactory.getInstance_0().f_FRAUDCODE.toString_0())
    }
    getFraudMsg_0() {
        return this.f_keyValuePairs.get_1(PaymentTransactionKeysFactory.getInstance_0().f_FRAUDMSG.toString_0())
    }
    getOrigResult_0() {
        return this.f_keyValuePairs.get_1(PaymentTransactionKeysFactory.getInstance_0().f_ORIGRESULT.toString_0())
    }
    getAvsAddr_0() {
        return this.f_keyValuePairs.get_1(PaymentTransactionKeysFactory.getInstance_0().f_AVSADDR.toString_0())
    }
    getAvsZip_0() {
        return this.f_keyValuePairs.get_1(PaymentTransactionKeysFactory.getInstance_0().f_AVSZIP.toString_0())
    }
    getErrCode_0() {
        return this.f_keyValuePairs.get_1(PaymentTransactionKeysFactory.getInstance_0().f_ERRCODE.toString_0())
    }
    getException1_0() {
        return this.f_keyValuePairs.get_1(PaymentTransactionKeysFactory.getInstance_0().f_EXCEPTION1.toString_0())
    }
    getException2_0() {
        return this.f_keyValuePairs.get_1(PaymentTransactionKeysFactory.getInstance_0().f_EXCEPTION2.toString_0())
    }
    getException3_0() {
        return this.f_keyValuePairs.get_1(PaymentTransactionKeysFactory.getInstance_0().f_EXCEPTION3.toString_0())
    }
    getException4_0() {
        return this.f_keyValuePairs.get_1(PaymentTransactionKeysFactory.getInstance_0().f_EXCEPTION4.toString_0())
    }
    getException5_0() {
        return this.f_keyValuePairs.get_1(PaymentTransactionKeysFactory.getInstance_0().f_EXCEPTION5.toString_0())
    }
    getException6_0() {
        return this.f_keyValuePairs.get_1(PaymentTransactionKeysFactory.getInstance_0().f_EXCEPTION6.toString_0())
    }
    getException7_0() {
        return this.f_keyValuePairs.get_1(PaymentTransactionKeysFactory.getInstance_0().f_EXCEPTION7.toString_0())
    }
    getReason1_0() {
        return this.f_keyValuePairs.get_1(PaymentTransactionKeysFactory.getInstance_0().f_REASON1.toString_0())
    }
    getReason2_0() {
        return this.f_keyValuePairs.get_1(PaymentTransactionKeysFactory.getInstance_0().f_REASON2.toString_0())
    }
    getReason3_0() {
        return this.f_keyValuePairs.get_1(PaymentTransactionKeysFactory.getInstance_0().f_REASON3.toString_0())
    }
    jinit_TransactionResult_1(a1) {
        if (JR.isStr(a1))
            return this.jinit_TransactionResult_1_String(a1)
        if (JR.isA(a1, "HashMap"))
            return this.jinit_TransactionResult_1_HashMap(a1)
        return this.jinit_TransactionResult_1_String(a1)
    }
}


