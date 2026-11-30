; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.data

class TransformStoreDocument extends TransformHttpRequestDocument {
    f_logUtil := JNull

    initFields_TransformStoreDocument() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_TransformStoreDocument_2(l_pageContext, l_weblisketSession) {
        this.jinit_TransformHttpRequestDocument_2(l_pageContext, l_weblisketSession)
        this.initFields_TransformStoreDocument()
        try {
            l_storeName := l_weblisketSession.getStoreName_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("Using Session StoreName: " . l_storeName), this, this.f_commonStrings.f_CONSTRUCTOR)
            }
            this.getBaseNode_0().appendChild_1(StoreFrontViewFactory.getInstance_1(l_storeName).toXmlNode_1(this.getDoc_0()))
            this.getBaseNode_0().appendChild_1(RequestParams().jinit_RequestParams_1(l_pageContext.getRequest_0()).toXmlNode_1(this.getDoc_0()))
        } catch Any as jcaughtN70177e {
            jcaughtN70177 := JR.caught(jcaughtN70177e)
            if (JR.instanceOf(jcaughtN70177, "Exception")) {
                l_e := jcaughtN70177
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_CONSTRUCTOR, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70177
            }
        }
        return this
    }
    jinit_TransformStoreDocument_1(l_searchRequest) {
        this.jinit_TransformHttpRequestDocument_1(l_searchRequest)
        this.initFields_TransformStoreDocument()
        try {
            this.getBaseNode_0().appendChild_1(StoreFrontViewFactory.getInstance_1(l_searchRequest.getStoreFront_0().getName_0()).toXmlNode_1(this.getDoc_0()))
            this.getBaseNode_0().appendChild_1(l_searchRequest.getParams_0().getParamsNode_1(this.getDoc_0()))
        } catch Any as jcaughtN70803e {
            jcaughtN70803 := JR.caught(jcaughtN70803e)
            if (JR.instanceOf(jcaughtN70803, "Exception")) {
                l_e := jcaughtN70803
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_CONSTRUCTOR, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70803
            }
        }
        return this
    }
}


