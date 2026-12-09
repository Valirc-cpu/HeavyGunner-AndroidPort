.class Lcom/com2us/wrapper/WrapperProtection$1;
.super Ljava/lang/Object;
.source "WrapperProtection.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/WrapperProtection;->getDataFromWeb()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/wrapper/WrapperProtection;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/WrapperProtection;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperProtection$1;->this$0:Lcom/com2us/wrapper/WrapperProtection;

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 19

    .prologue
    .line 77
    :try_start_0
    new-instance v2, Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-direct {v2}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>()V

    .line 78
    .local v2, "client":Lorg/apache/http/client/HttpClient;
    new-instance v4, Lorg/apache/http/client/methods/HttpPost;

    const-string v15, "http://s.com2us.net/common/protect/check.c2s"

    invoke-direct {v4, v15}, Lorg/apache/http/client/methods/HttpPost;-><init>(Ljava/lang/String;)V

    .line 80
    .local v4, "httpPost":Lorg/apache/http/client/methods/HttpPost;
    invoke-virtual {v4}, Lorg/apache/http/client/methods/HttpPost;->getParams()Lorg/apache/http/params/HttpParams;

    move-result-object v8

    .line 81
    .local v8, "params":Lorg/apache/http/params/HttpParams;
    const/16 v15, 0x7530

    invoke-static {v8, v15}, Lorg/apache/http/params/HttpConnectionParams;->setConnectionTimeout(Lorg/apache/http/params/HttpParams;I)V

    .line 82
    const/16 v15, 0x7530

    invoke-static {v8, v15}, Lorg/apache/http/params/HttpConnectionParams;->setSoTimeout(Lorg/apache/http/params/HttpParams;I)V

    .line 84
    invoke-interface {v2, v4}, Lorg/apache/http/client/HttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object v11

    .line 85
    .local v11, "response":Lorg/apache/http/HttpResponse;
    invoke-interface {v11}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v12

    .line 87
    .local v12, "responseEntity":Lorg/apache/http/HttpEntity;
    invoke-static {v12}, Lorg/apache/http/util/EntityUtils;->toString(Lorg/apache/http/HttpEntity;)Ljava/lang/String;

    move-result-object v13

    .line 88
    .local v13, "result":Ljava/lang/String;
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v13}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 90
    .local v6, "jObject":Lorg/json/JSONObject;
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    const-string v17, "period"

    move-object/from16 v0, v17

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v17

    move/from16 v0, v17

    mul-int/lit16 v0, v0, 0x3e8

    move/from16 v17, v0

    move/from16 v0, v17

    int-to-long v0, v0

    move-wide/from16 v17, v0

    add-long v9, v15, v17

    .line 91
    .local v9, "period":J
    const-string v15, "packagename"

    invoke-virtual {v6, v15}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    .line 93
    .local v7, "packageName":Lorg/json/JSONArray;
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v15

    new-array v14, v15, [Ljava/lang/String;

    .line 94
    .local v14, "temp":[Ljava/lang/String;
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_0
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v15

    if-lt v5, v15, :cond_0

    .line 98
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/com2us/wrapper/WrapperProtection$1;->this$0:Lcom/com2us/wrapper/WrapperProtection;

    invoke-static {v15, v14}, Lcom/com2us/wrapper/WrapperProtection;->access$0(Lcom/com2us/wrapper/WrapperProtection;[Ljava/lang/String;)V

    .line 100
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/com2us/wrapper/WrapperProtection$1;->this$0:Lcom/com2us/wrapper/WrapperProtection;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/com2us/wrapper/WrapperProtection$1;->this$0:Lcom/com2us/wrapper/WrapperProtection;

    move-object/from16 v16, v0

    invoke-static/range {v16 .. v16}, Lcom/com2us/wrapper/WrapperProtection;->access$1(Lcom/com2us/wrapper/WrapperProtection;)[Ljava/lang/String;

    move-result-object v16

    move-object/from16 v0, v16

    invoke-static {v15, v0, v9, v10}, Lcom/com2us/wrapper/WrapperProtection;->access$2(Lcom/com2us/wrapper/WrapperProtection;[Ljava/lang/String;J)V

    .line 102
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/com2us/wrapper/WrapperProtection$1;->this$0:Lcom/com2us/wrapper/WrapperProtection;

    invoke-virtual {v15}, Lcom/com2us/wrapper/WrapperProtection;->excute()Z

    .line 108
    .end local v2    # "client":Lorg/apache/http/client/HttpClient;
    .end local v4    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .end local v5    # "i":I
    .end local v6    # "jObject":Lorg/json/JSONObject;
    .end local v7    # "packageName":Lorg/json/JSONArray;
    .end local v8    # "params":Lorg/apache/http/params/HttpParams;
    .end local v9    # "period":J
    .end local v11    # "response":Lorg/apache/http/HttpResponse;
    .end local v12    # "responseEntity":Lorg/apache/http/HttpEntity;
    .end local v13    # "result":Ljava/lang/String;
    .end local v14    # "temp":[Ljava/lang/String;
    :goto_1
    return-void

    .line 96
    .restart local v2    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v4    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .restart local v5    # "i":I
    .restart local v6    # "jObject":Lorg/json/JSONObject;
    .restart local v7    # "packageName":Lorg/json/JSONArray;
    .restart local v8    # "params":Lorg/apache/http/params/HttpParams;
    .restart local v9    # "period":J
    .restart local v11    # "response":Lorg/apache/http/HttpResponse;
    .restart local v12    # "responseEntity":Lorg/apache/http/HttpEntity;
    .restart local v13    # "result":Ljava/lang/String;
    .restart local v14    # "temp":[Ljava/lang/String;
    :cond_0
    invoke-virtual {v7, v5}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v15

    aput-object v15, v14, v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 94
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 104
    .end local v2    # "client":Lorg/apache/http/client/HttpClient;
    .end local v4    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .end local v5    # "i":I
    .end local v6    # "jObject":Lorg/json/JSONObject;
    .end local v7    # "packageName":Lorg/json/JSONArray;
    .end local v8    # "params":Lorg/apache/http/params/HttpParams;
    .end local v9    # "period":J
    .end local v11    # "response":Lorg/apache/http/HttpResponse;
    .end local v12    # "responseEntity":Lorg/apache/http/HttpEntity;
    .end local v13    # "result":Ljava/lang/String;
    .end local v14    # "temp":[Ljava/lang/String;
    :catch_0
    move-exception v3

    .line 106
    .local v3, "e":Ljava/lang/Exception;
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1
.end method
