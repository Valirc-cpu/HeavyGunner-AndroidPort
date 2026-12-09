.class public final Lcom/com2us/module/activeuser/ActiveUserNetwork;
.super Ljava/lang/Object;
.source "ActiveUserNetwork.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;
    }
.end annotation


# static fields
.field private static isEnabledAgree:Z

.field private static isEnabledDownload:Z

.field private static isEnabledSms:Z

.field private static isEnabledVersioncheck:Z

.field private static logger:Lcom/com2us/module/util/Logger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 56
    const-string v0, "ActiveUser"

    invoke-static {v0}, Lcom/com2us/module/util/LoggerGroup;->createLogger(Ljava/lang/String;)Lcom/com2us/module/util/Logger;

    move-result-object v0

    sput-object v0, Lcom/com2us/module/activeuser/ActiveUserNetwork;->logger:Lcom/com2us/module/util/Logger;

    .line 46
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static makeSendData()Ljava/lang/String;
    .locals 7

    .prologue
    .line 196
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 197
    .local v0, "dataMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    const/4 v1, 0x0

    .line 198
    .local v1, "isEnable":Z
    sget-boolean v3, Lcom/com2us/module/activeuser/ActiveUserNetwork;->isEnabledAgree:Z

    if-eqz v3, :cond_0

    .line 199
    const-string v3, "agreement"

    const-string v4, "1"

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    const-string v4, "sms"

    sget-boolean v3, Lcom/com2us/module/activeuser/ActiveUserNetwork;->isEnabledSms:Z

    if-eqz v3, :cond_3

    const-string v3, "1"

    :goto_0
    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 201
    const/4 v1, 0x1

    .line 203
    :cond_0
    sget-boolean v3, Lcom/com2us/module/activeuser/ActiveUserNetwork;->isEnabledVersioncheck:Z

    if-eqz v3, :cond_1

    .line 204
    const-string v3, "versioncheck"

    const-string v4, "1"

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 205
    const/4 v1, 0x1

    .line 207
    :cond_1
    sget-boolean v3, Lcom/com2us/module/activeuser/ActiveUserNetwork;->isEnabledDownload:Z

    if-eqz v3, :cond_2

    .line 208
    const-string v3, "download"

    const-string v4, "1"

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 209
    const-string v3, "referrer"

    const-string v4, "referrer"

    invoke-static {v4}, Lcom/com2us/module/activeuser/ActiveUserProperties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 210
    const-string v4, "hacking"

    invoke-static {}, Lcom/com2us/module/util/WrapperUtility;->IsCracked()Z

    move-result v3

    if-eqz v3, :cond_4

    const-string v3, "1"

    :goto_1
    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 211
    const/4 v1, 0x1

    .line 213
    :cond_2
    if-nez v1, :cond_5

    const/4 v2, 0x0

    .line 230
    :goto_2
    return-object v2

    .line 200
    :cond_3
    const-string v3, "0"

    goto :goto_0

    .line 210
    :cond_4
    const-string v3, "0"

    goto :goto_1

    .line 214
    :cond_5
    sget-object v3, Lcom/com2us/module/activeuser/ActiveUserNetwork;->logger:Lcom/com2us/module/util/Logger;

    const-string v4, "ActiveUser"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "[ActiveUserNetwork][makeSendData]"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/util/HashMap;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 215
    const-string v3, "appid"

    const/4 v4, 0x1

    invoke-static {v4}, Lcom/com2us/module/activeuser/ActiveUserData;->getProperty(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 216
    const-string v3, "appversion"

    const/4 v4, 0x2

    invoke-static {v4}, Lcom/com2us/module/activeuser/ActiveUserData;->getProperty(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 217
    const-string v3, "device"

    const/4 v4, 0x3

    invoke-static {v4}, Lcom/com2us/module/activeuser/ActiveUserData;->getProperty(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 218
    const-string v3, "udid"

    const/4 v4, 0x4

    invoke-static {v4}, Lcom/com2us/module/activeuser/ActiveUserData;->getProperty(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 219
    const-string v3, "osversion"

    const/4 v4, 0x5

    invoke-static {v4}, Lcom/com2us/module/activeuser/ActiveUserData;->getProperty(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    const-string v3, "country"

    const/4 v4, 0x6

    invoke-static {v4}, Lcom/com2us/module/activeuser/ActiveUserData;->getProperty(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    const-string v3, "android_id"

    const/4 v4, 0x7

    invoke-static {v4}, Lcom/com2us/module/activeuser/ActiveUserData;->getProperty(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 222
    const-string v3, "serial"

    const/16 v4, 0x8

    invoke-static {v4}, Lcom/com2us/module/activeuser/ActiveUserData;->getProperty(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 223
    const-string v3, "mac"

    const/16 v4, 0x9

    invoke-static {v4}, Lcom/com2us/module/activeuser/ActiveUserData;->getProperty(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 224
    const-string v3, "mdn"

    const/16 v4, 0xa

    invoke-static {v4}, Lcom/com2us/module/activeuser/ActiveUserData;->getProperty(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 225
    const-string v3, "language"

    const/16 v4, 0xb

    invoke-static {v4}, Lcom/com2us/module/activeuser/ActiveUserData;->getProperty(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 226
    const-string v3, "libver"

    sget-object v4, Lcom/com2us/module/activeuser/Constants;->Version:Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 228
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    .line 230
    .local v2, "jsonStr":Ljava/lang/String;
    goto/16 :goto_2
.end method

.method public static parseReceiveData(Ljava/lang/String;)Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;
    .locals 13
    .param p0, "msg"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .prologue
    const/4 v8, 0x0

    const/4 v7, 0x1

    const/4 v5, 0x0

    .line 234
    sget-object v9, Lcom/com2us/module/activeuser/ActiveUserNetwork;->logger:Lcom/com2us/module/util/Logger;

    const-string v10, "ActiveUser"

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "[ActiveUserNetwork][parseReceivedData]"

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 235
    new-instance v4, Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;

    invoke-direct {v4}, Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;-><init>()V

    .line 237
    .local v4, "recvData":Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 238
    .local v3, "jObj":Lorg/json/JSONObject;
    const-string v9, "versioncheck"

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4

    move-object v6, v5

    .line 239
    .local v6, "verCheck":Lorg/json/JSONObject;
    :goto_0
    if-eqz v6, :cond_0

    .line 240
    const-string v9, "result"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    if-eqz v9, :cond_5

    const-string v9, "result"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    if-eq v9, v7, :cond_5

    move v9, v8

    :goto_1
    iput-boolean v9, v4, Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;->isSuccessedVerCheck:Z

    if-eqz v9, :cond_0

    .line 241
    const-string v9, "period"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    iput v9, v4, Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;->verCheckPeriod:I

    .line 242
    const-string v9, "result"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    if-ne v9, v7, :cond_0

    .line 243
    const-string v9, "msg"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_6

    move-object v9, v5

    :goto_2
    iput-object v9, v4, Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;->verCheckMsg:Ljava/lang/String;

    .line 244
    const-string v9, "msg_ok"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_7

    move-object v9, v5

    :goto_3
    iput-object v9, v4, Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;->verCheckOk:Ljava/lang/String;

    .line 245
    const-string v9, "msg_cancel"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_8

    move-object v9, v5

    :goto_4
    iput-object v9, v4, Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;->verCheckCancel:Ljava/lang/String;

    .line 246
    const-string v9, "url"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_9

    move-object v9, v5

    :goto_5
    iput-object v9, v4, Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;->verCheckUrl:Ljava/lang/String;

    .line 254
    :cond_0
    const-string v9, "agreement"

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_a

    move-object v0, v5

    .line 255
    .local v0, "agreement":Lorg/json/JSONObject;
    :goto_6
    if-eqz v0, :cond_1

    .line 256
    const-string v9, "result"

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    if-nez v9, :cond_b

    move v9, v7

    :goto_7
    iput-boolean v9, v4, Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;->isSuccessedUserAgree:Z

    .line 258
    :cond_1
    const-string v9, "download"

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_c

    move-object v1, v5

    .line 259
    .local v1, "download":Lorg/json/JSONObject;
    :goto_8
    if-eqz v1, :cond_2

    .line 260
    const-string v9, "result"

    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    if-nez v9, :cond_d

    move v9, v7

    :goto_9
    iput-boolean v9, v4, Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;->isSuccessedDownload:Z

    .line 262
    :cond_2
    const-string v9, "sms"

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_e

    .line 263
    .local v5, "sms":Lorg/json/JSONObject;
    :goto_a
    if-eqz v5, :cond_3

    .line 264
    const-string v9, "result"

    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    if-nez v9, :cond_f

    :goto_b
    iput-boolean v7, v4, Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;->isSuccessedSms:Z

    .line 272
    :cond_3
    return-object v4

    .line 238
    .end local v0    # "agreement":Lorg/json/JSONObject;
    .end local v1    # "download":Lorg/json/JSONObject;
    .end local v5    # "sms":Lorg/json/JSONObject;
    .end local v6    # "verCheck":Lorg/json/JSONObject;
    :cond_4
    const-string v9, "versioncheck"

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    goto/16 :goto_0

    .restart local v6    # "verCheck":Lorg/json/JSONObject;
    :cond_5
    move v9, v7

    .line 240
    goto/16 :goto_1

    .line 243
    :cond_6
    const-string v9, "msg"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    goto :goto_2

    .line 244
    :cond_7
    const-string v9, "msg_ok"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    goto :goto_3

    .line 245
    :cond_8
    const-string v9, "msg_cancel"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    goto :goto_4

    .line 246
    :cond_9
    const-string v9, "url"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    goto :goto_5

    .line 254
    :cond_a
    const-string v9, "agreement"

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto :goto_6

    .restart local v0    # "agreement":Lorg/json/JSONObject;
    :cond_b
    move v9, v8

    .line 256
    goto :goto_7

    .line 258
    :cond_c
    const-string v9, "download"

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    goto :goto_8

    .restart local v1    # "download":Lorg/json/JSONObject;
    :cond_d
    move v9, v8

    .line 260
    goto :goto_9

    .line 262
    :cond_e
    const-string v9, "sms"

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v5

    goto :goto_a

    .restart local v5    # "sms":Lorg/json/JSONObject;
    :cond_f
    move v7, v8

    .line 264
    goto :goto_b

    .line 267
    .end local v0    # "agreement":Lorg/json/JSONObject;
    .end local v1    # "download":Lorg/json/JSONObject;
    .end local v3    # "jObj":Lorg/json/JSONObject;
    .end local v5    # "sms":Lorg/json/JSONObject;
    .end local v6    # "verCheck":Lorg/json/JSONObject;
    :catch_0
    move-exception v2

    .line 269
    .local v2, "e":Lorg/json/JSONException;
    throw v2
.end method

.method public static processNetworkTask(Ljava/lang/String;)Ljava/lang/String;
    .locals 13
    .param p0, "str"    # Ljava/lang/String;

    .prologue
    .line 147
    const/4 v10, 0x0

    .line 148
    .local v10, "responseStr":Ljava/lang/String;
    const/4 v6, 0x0

    .line 149
    .local v6, "httpPost":Lorg/apache/http/client/methods/HttpPost;
    const/4 v0, 0x0

    .line 151
    .local v0, "client":Lorg/apache/http/client/HttpClient;
    new-instance v5, Lorg/apache/http/params/BasicHttpParams;

    invoke-direct {v5}, Lorg/apache/http/params/BasicHttpParams;-><init>()V

    .line 156
    .local v5, "httpClientParams":Lorg/apache/http/params/HttpParams;
    :try_start_0
    new-instance v1, Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-direct {v1, v5}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>(Lorg/apache/http/params/HttpParams;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 157
    .end local v0    # "client":Lorg/apache/http/client/HttpClient;
    .local v1, "client":Lorg/apache/http/client/HttpClient;
    const/4 v3, 0x0

    .line 159
    .local v3, "entity":Lorg/apache/http/entity/StringEntity;
    :try_start_1
    new-instance v4, Lorg/apache/http/entity/StringEntity;

    const-string v11, "UTF-8"

    invoke-direct {v4, p0, v11}, Lorg/apache/http/entity/StringEntity;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .end local v3    # "entity":Lorg/apache/http/entity/StringEntity;
    .local v4, "entity":Lorg/apache/http/entity/StringEntity;
    move-object v3, v4

    .line 164
    .end local v4    # "entity":Lorg/apache/http/entity/StringEntity;
    .restart local v3    # "entity":Lorg/apache/http/entity/StringEntity;
    :goto_0
    :try_start_2
    new-instance v7, Lorg/apache/http/client/methods/HttpPost;

    sget-object v11, Lcom/com2us/module/activeuser/Constants$Network;->TARGET_SERVER:Ljava/lang/String;

    invoke-direct {v7, v11}, Lorg/apache/http/client/methods/HttpPost;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 165
    .end local v6    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .local v7, "httpPost":Lorg/apache/http/client/methods/HttpPost;
    :try_start_3
    const-string v11, "Content-type"

    const-string v12, "text/html"

    invoke-virtual {v7, v11, v12}, Lorg/apache/http/client/methods/HttpPost;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    invoke-virtual {v7, v3}, Lorg/apache/http/client/methods/HttpPost;->setEntity(Lorg/apache/http/HttpEntity;)V

    .line 171
    invoke-interface {v1, v7}, Lorg/apache/http/client/HttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object v8

    .line 173
    .local v8, "response":Lorg/apache/http/HttpResponse;
    invoke-interface {v8}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v11

    invoke-interface {v11}, Lorg/apache/http/StatusLine;->getStatusCode()I

    move-result v11

    const/16 v12, 0xc8

    if-ne v11, v12, :cond_0

    .line 175
    invoke-interface {v8}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v9

    .line 176
    .local v9, "responseEntity":Lorg/apache/http/HttpEntity;
    if-eqz v9, :cond_0

    .line 177
    invoke-static {v9}, Lorg/apache/http/util/EntityUtils;->toString(Lorg/apache/http/HttpEntity;)Ljava/lang/String;

    move-result-object v10

    .line 178
    invoke-interface {v9}, Lorg/apache/http/HttpEntity;->consumeContent()V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_6
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_4
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 188
    .end local v9    # "responseEntity":Lorg/apache/http/HttpEntity;
    :cond_0
    invoke-interface {v1}, Lorg/apache/http/client/HttpClient;->getConnectionManager()Lorg/apache/http/conn/ClientConnectionManager;

    move-result-object v11

    invoke-interface {v11}, Lorg/apache/http/conn/ClientConnectionManager;->shutdown()V

    move-object v0, v1

    .end local v1    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v0    # "client":Lorg/apache/http/client/HttpClient;
    move-object v6, v7

    .line 190
    .end local v3    # "entity":Lorg/apache/http/entity/StringEntity;
    .end local v7    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .end local v8    # "response":Lorg/apache/http/HttpResponse;
    .restart local v6    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    :goto_1
    return-object v10

    .line 160
    .end local v0    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v1    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v3    # "entity":Lorg/apache/http/entity/StringEntity;
    :catch_0
    move-exception v2

    .line 162
    .local v2, "e":Ljava/io/UnsupportedEncodingException;
    :try_start_4
    invoke-virtual {v2}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    .line 182
    .end local v2    # "e":Ljava/io/UnsupportedEncodingException;
    :catch_1
    move-exception v2

    move-object v0, v1

    .line 183
    .end local v1    # "client":Lorg/apache/http/client/HttpClient;
    .end local v3    # "entity":Lorg/apache/http/entity/StringEntity;
    .restart local v0    # "client":Lorg/apache/http/client/HttpClient;
    .local v2, "e":Ljava/lang/RuntimeException;
    :goto_2
    :try_start_5
    sget-object v11, Lcom/com2us/module/activeuser/ActiveUserNetwork;->logger:Lcom/com2us/module/util/Logger;

    const-string v12, "[ActiveUserNetwork][processNetworkTask]"

    invoke-virtual {v11, v12, v2}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 184
    invoke-virtual {v6}, Lorg/apache/http/client/methods/HttpPost;->abort()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 188
    invoke-interface {v0}, Lorg/apache/http/client/HttpClient;->getConnectionManager()Lorg/apache/http/conn/ClientConnectionManager;

    move-result-object v11

    invoke-interface {v11}, Lorg/apache/http/conn/ClientConnectionManager;->shutdown()V

    goto :goto_1

    .line 185
    .end local v2    # "e":Ljava/lang/RuntimeException;
    :catch_2
    move-exception v2

    .line 186
    .local v2, "e":Ljava/io/IOException;
    :goto_3
    :try_start_6
    sget-object v11, Lcom/com2us/module/activeuser/ActiveUserNetwork;->logger:Lcom/com2us/module/util/Logger;

    const-string v12, "[ActiveUserNetwork][processNetworkTask]"

    invoke-virtual {v11, v12, v2}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;Ljava/lang/Exception;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 188
    invoke-interface {v0}, Lorg/apache/http/client/HttpClient;->getConnectionManager()Lorg/apache/http/conn/ClientConnectionManager;

    move-result-object v11

    invoke-interface {v11}, Lorg/apache/http/conn/ClientConnectionManager;->shutdown()V

    goto :goto_1

    .line 187
    .end local v2    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v11

    .line 188
    :goto_4
    invoke-interface {v0}, Lorg/apache/http/client/HttpClient;->getConnectionManager()Lorg/apache/http/conn/ClientConnectionManager;

    move-result-object v12

    invoke-interface {v12}, Lorg/apache/http/conn/ClientConnectionManager;->shutdown()V

    .line 189
    throw v11

    .line 187
    .end local v0    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v1    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v3    # "entity":Lorg/apache/http/entity/StringEntity;
    :catchall_1
    move-exception v11

    move-object v0, v1

    .end local v1    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v0    # "client":Lorg/apache/http/client/HttpClient;
    goto :goto_4

    .end local v0    # "client":Lorg/apache/http/client/HttpClient;
    .end local v6    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .restart local v1    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v7    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    :catchall_2
    move-exception v11

    move-object v0, v1

    .end local v1    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v0    # "client":Lorg/apache/http/client/HttpClient;
    move-object v6, v7

    .end local v7    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .restart local v6    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    goto :goto_4

    .line 185
    .end local v0    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v1    # "client":Lorg/apache/http/client/HttpClient;
    :catch_3
    move-exception v2

    move-object v0, v1

    .end local v1    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v0    # "client":Lorg/apache/http/client/HttpClient;
    goto :goto_3

    .end local v0    # "client":Lorg/apache/http/client/HttpClient;
    .end local v6    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .restart local v1    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v7    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    :catch_4
    move-exception v2

    move-object v0, v1

    .end local v1    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v0    # "client":Lorg/apache/http/client/HttpClient;
    move-object v6, v7

    .end local v7    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .restart local v6    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    goto :goto_3

    .line 182
    .end local v3    # "entity":Lorg/apache/http/entity/StringEntity;
    :catch_5
    move-exception v2

    goto :goto_2

    .end local v0    # "client":Lorg/apache/http/client/HttpClient;
    .end local v6    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .restart local v1    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v3    # "entity":Lorg/apache/http/entity/StringEntity;
    .restart local v7    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    :catch_6
    move-exception v2

    move-object v0, v1

    .end local v1    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v0    # "client":Lorg/apache/http/client/HttpClient;
    move-object v6, v7

    .end local v7    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .restart local v6    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    goto :goto_2
.end method

.method public static setEnableUserAgree(ZZ)V
    .locals 0
    .param p0, "agree"    # Z
    .param p1, "sms"    # Z

    .prologue
    .line 113
    sput-boolean p0, Lcom/com2us/module/activeuser/ActiveUserNetwork;->isEnabledAgree:Z

    .line 114
    sput-boolean p1, Lcom/com2us/module/activeuser/ActiveUserNetwork;->isEnabledSms:Z

    .line 115
    return-void
.end method

.method public static setEnableVersionCheck(Z)V
    .locals 0
    .param p0, "isEnabled"    # Z

    .prologue
    .line 110
    sput-boolean p0, Lcom/com2us/module/activeuser/ActiveUserNetwork;->isEnabledVersioncheck:Z

    .line 111
    return-void
.end method

.method public static setEnabledDownload(Z)V
    .locals 0
    .param p0, "isEnabled"    # Z

    .prologue
    .line 107
    sput-boolean p0, Lcom/com2us/module/activeuser/ActiveUserNetwork;->isEnabledDownload:Z

    .line 108
    return-void
.end method
