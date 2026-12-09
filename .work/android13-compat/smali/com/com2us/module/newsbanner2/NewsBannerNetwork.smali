.class public Lcom/com2us/module/newsbanner2/NewsBannerNetwork;
.super Ljava/lang/Object;
.source "NewsBannerNetwork.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;,
        Lcom/com2us/module/newsbanner2/NewsBannerNetwork$CPI;,
        Lcom/com2us/module/newsbanner2/NewsBannerNetwork$NetworkListener;,
        Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;
    }
.end annotation


# static fields
.field public static final REQUEST_ACTION:I = 0x2

.field public static final REQUEST_ACTION_SINGLE_GAME:I = 0x3

.field public static final REQUEST_BANNER_INFO:I = 0x0

.field public static final REQUEST_OPEN:I = 0x1

.field public static final REQUEST_REWARD:I = 0x4

.field public static final REWARD_NETWORK_GAME:I = 0x2

.field public static final REWARD_NOMAL_BANNER:I = 0x0

.field public static final REWARD_SINGLE_GAME:I = 0x1

.field private static logger:Lcom/com2us/module/util/Logger;


# instance fields
.field private context:Landroid/content/Context;

.field private cpiPIDList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private newsBanner:Lcom/com2us/module/newsbanner2/NewsBanner;

.field final responseListener:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$NetworkListener;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 112
    const-string v0, "NewsBanner2"

    invoke-static {v0}, Lcom/com2us/module/util/LoggerGroup;->createLogger(Ljava/lang/String;)Lcom/com2us/module/util/Logger;

    move-result-object v0

    sput-object v0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->logger:Lcom/com2us/module/util/Logger;

    .line 31
    return-void
.end method

.method public constructor <init>(Lcom/com2us/module/newsbanner2/NewsBanner;Lcom/com2us/module/newsbanner2/NewsBannerNetwork$NetworkListener;Landroid/content/Context;)V
    .locals 4
    .param p1, "newsBanner"    # Lcom/com2us/module/newsbanner2/NewsBanner;
    .param p2, "listener"    # Lcom/com2us/module/newsbanner2/NewsBannerNetwork$NetworkListener;
    .param p3, "context"    # Landroid/content/Context;

    .prologue
    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->cpiPIDList:Ljava/util/ArrayList;

    .line 92
    iput-object p1, p0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->newsBanner:Lcom/com2us/module/newsbanner2/NewsBanner;

    .line 93
    iput-object p2, p0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->responseListener:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$NetworkListener;

    .line 94
    iput-object p3, p0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->context:Landroid/content/Context;

    .line 96
    const-string v3, "CPI_PIDS"

    invoke-static {v3}, Lcom/com2us/module/newsbanner2/NewsBannerProperties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 97
    .local v0, "pids":Ljava/lang/String;
    if-eqz v0, :cond_1

    .line 98
    new-instance v1, Ljava/util/StringTokenizer;

    const-string v3, "|"

    invoke-direct {v1, v0, v3}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    .local v1, "st":Ljava/util/StringTokenizer;
    :cond_0
    :goto_0
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v3

    if-nez v3, :cond_2

    .line 106
    .end local v1    # "st":Ljava/util/StringTokenizer;
    :cond_1
    return-void

    .line 101
    .restart local v1    # "st":Ljava/util/StringTokenizer;
    :cond_2
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v2

    .line 102
    .local v2, "token":Ljava/lang/String;
    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->cpiPIDList:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 103
    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->cpiPIDList:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method static synthetic access$0(Lcom/com2us/module/newsbanner2/NewsBannerNetwork;II)[Ljava/lang/String;
    .locals 1

    .prologue
    .line 167
    invoke-direct {p0, p1, p2}, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->makeSendData(II)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1(Lcom/com2us/module/newsbanner2/NewsBannerNetwork;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 231
    invoke-direct {p0, p1, p2}, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->requestToServer(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2(Lcom/com2us/module/newsbanner2/NewsBannerNetwork;ILjava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 278
    invoke-direct {p0, p1, p2, p3}, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->parseReceivedData(ILjava/lang/String;I)V

    return-void
.end method

.method static synthetic access$3(Lcom/com2us/module/newsbanner2/NewsBannerNetwork;)Lcom/com2us/module/newsbanner2/NewsBanner;
    .locals 1

    .prologue
    .line 86
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->newsBanner:Lcom/com2us/module/newsbanner2/NewsBanner;

    return-object v0
.end method

.method private makeSendData(II)[Ljava/lang/String;
    .locals 12
    .param p1, "type"    # I
    .param p2, "pid"    # I

    .prologue
    const/4 v11, 0x1

    .line 169
    sget-object v7, Lcom/com2us/module/newsbanner2/Constants$Network;->TARGET_SERVER:Ljava/lang/String;

    .line 170
    .local v7, "url":Ljava/lang/String;
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 173
    .local v2, "jsonObject":Lorg/json/JSONObject;
    sget-object v8, Lcom/com2us/module/newsbanner2/Constants$Network;->TARGET_SERVER:Ljava/lang/String;

    const-string v9, "http://sdev.com2us.net/common/banner/"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 174
    sget-object v0, Lcom/com2us/module/newsbanner2/Constants$Network;->TEST_APP_ID:Ljava/lang/String;

    .line 180
    .local v0, "appid":Ljava/lang/String;
    :goto_0
    :try_start_0
    const-string v8, "appid"

    invoke-virtual {v2, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 182
    const/16 v8, 0x9

    invoke-static {v8}, Lcom/com2us/module/newsbanner2/NewsBannerData;->getProperty(I)Ljava/lang/String;

    move-result-object v3

    .line 183
    .local v3, "mac":Ljava/lang/String;
    const-string v8, "mac"

    if-eqz v3, :cond_1

    .end local v3    # "mac":Ljava/lang/String;
    :goto_1
    invoke-virtual {v2, v8, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 184
    const-string v8, "udid"

    const/4 v9, 0x4

    invoke-static {v9}, Lcom/com2us/module/newsbanner2/NewsBannerData;->getProperty(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 186
    packed-switch p1, :pswitch_data_0

    .line 227
    :goto_2
    sget-object v8, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->logger:Lcom/com2us/module/util/Logger;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "[NewsBannerNetwork][makeSendData]"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 228
    const/4 v8, 0x2

    new-array v9, v8, [Ljava/lang/String;

    const/4 v8, 0x0

    aput-object v7, v9, v8

    if-nez v2, :cond_3

    const/4 v8, 0x0

    :goto_3
    aput-object v8, v9, v11

    return-object v9

    .line 177
    .end local v0    # "appid":Ljava/lang/String;
    :cond_0
    invoke-static {v11}, Lcom/com2us/module/newsbanner2/NewsBannerData;->getProperty(I)Ljava/lang/String;

    move-result-object v0

    .restart local v0    # "appid":Ljava/lang/String;
    goto :goto_0

    .line 183
    .restart local v3    # "mac":Ljava/lang/String;
    :cond_1
    :try_start_1
    const-string v3, ""

    goto :goto_1

    .line 188
    .end local v3    # "mac":Ljava/lang/String;
    :pswitch_0
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v9, "request.c2s"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 189
    const-string v8, "libver"

    sget-object v9, Lcom/com2us/module/newsbanner2/Constants;->Version:Ljava/lang/String;

    invoke-virtual {v2, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 190
    const-string v8, "devicetype"

    const/4 v9, 0x3

    invoke-static {v9}, Lcom/com2us/module/newsbanner2/NewsBannerData;->getProperty(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 191
    const-string v8, "lan"

    const/16 v9, 0xb

    invoke-static {v9}, Lcom/com2us/module/newsbanner2/NewsBannerData;->getProperty(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 192
    const-string v8, "con"

    const/4 v9, 0x6

    invoke-static {v9}, Lcom/com2us/module/newsbanner2/NewsBannerData;->getProperty(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 193
    const-string v8, "osver"

    const/4 v9, 0x5

    invoke-static {v9}, Lcom/com2us/module/newsbanner2/NewsBannerData;->getProperty(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 194
    const-string v8, "width"

    sget v9, Lcom/com2us/module/newsbanner2/NewsBannerData;->applicationScreenWidth:I

    invoke-virtual {v2, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 195
    const-string v8, "height"

    sget v9, Lcom/com2us/module/newsbanner2/NewsBannerData;->applicationScreenHeight:I

    invoke-virtual {v2, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    .line 223
    :catch_0
    move-exception v1

    .line 224
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 225
    const/4 v2, 0x0

    goto/16 :goto_2

    .line 199
    .end local v1    # "e":Ljava/lang/Exception;
    :pswitch_1
    :try_start_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v9, "open.c2s"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 200
    const-string v8, "pid"

    invoke-virtual {v2, v8, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto/16 :goto_2

    .line 204
    :pswitch_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v9, "action.c2s"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 205
    const-string v8, "pid"

    invoke-virtual {v2, v8, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 206
    const/16 v8, 0xc

    invoke-static {v8}, Lcom/com2us/module/newsbanner2/NewsBannerData;->getProperty(I)Ljava/lang/String;

    move-result-object v4

    .line 207
    .local v4, "uid":Ljava/lang/String;
    const-wide/16 v5, 0x0

    .line 208
    .local v5, "uid_long":J
    if-eqz v4, :cond_2

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    move-result v8

    if-lez v8, :cond_2

    .line 210
    :try_start_3
    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    move-result-wide v5

    .line 215
    :cond_2
    :goto_4
    :try_start_4
    const-string v8, "uid"

    invoke-virtual {v2, v8, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    goto/16 :goto_2

    .line 211
    :catch_1
    move-exception v1

    .line 212
    .restart local v1    # "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_4

    .line 219
    .end local v1    # "e":Ljava/lang/Exception;
    .end local v4    # "uid":Ljava/lang/String;
    .end local v5    # "uid_long":J
    :pswitch_3
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v9, "reward.c2s"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 220
    const-string v8, "pid"

    invoke-virtual {v2, v8, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto/16 :goto_2

    .line 228
    :cond_3
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v8

    goto/16 :goto_3

    .line 186
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method private parseReceivedData(ILjava/lang/String;I)V
    .locals 20
    .param p1, "type"    # I
    .param p2, "data"    # Ljava/lang/String;
    .param p3, "pid"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 280
    sget-object v17, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->logger:Lcom/com2us/module/util/Logger;

    new-instance v18, Ljava/lang/StringBuilder;

    const-string v19, "[NewsBannerNetwork][parseReceivedData]type="

    invoke-direct/range {v18 .. v19}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v18

    move/from16 v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v18

    const-string v19, " , "

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    move-object/from16 v0, v18

    move-object/from16 v1, p2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 281
    packed-switch p1, :pswitch_data_0

    .line 366
    :cond_0
    :goto_0
    :pswitch_0
    return-void

    .line 284
    :pswitch_1
    new-instance v11, Lorg/json/JSONObject;

    move-object/from16 v0, p2

    invoke-direct {v11, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 286
    .local v11, "recvJObj":Lorg/json/JSONObject;
    new-instance v15, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;

    move-object/from16 v0, p0

    invoke-direct {v15, v0}, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;-><init>(Lcom/com2us/module/newsbanner2/NewsBannerNetwork;)V

    .line 287
    .local v15, "setting":Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;
    const-string v17, "count"

    move-object/from16 v0, v17

    invoke-virtual {v11, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 289
    .local v2, "bannerCount":I
    if-nez v2, :cond_1

    .line 290
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->newsBanner:Lcom/com2us/module/newsbanner2/NewsBanner;

    move-object/from16 v17, v0

    const/16 v18, -0x4

    invoke-virtual/range {v17 .. v18}, Lcom/com2us/module/newsbanner2/NewsBanner;->runNewsBannerCallback(I)V

    goto :goto_0

    .line 294
    :cond_1
    const-string v17, "setting"

    move-object/from16 v0, v17

    invoke-virtual {v11, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v16

    .line 295
    .local v16, "settingJObj":Lorg/json/JSONObject;
    const-string v17, "delay"

    invoke-virtual/range {v16 .. v17}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v17

    move/from16 v0, v17

    int-to-long v0, v0

    move-wide/from16 v17, v0

    move-wide/from16 v0, v17

    iput-wide v0, v15, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;->visibleTimeAfterAutoShow:J

    .line 296
    const-string v17, "delay_ani"

    invoke-virtual/range {v16 .. v17}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v17

    move/from16 v0, v17

    iput v0, v15, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;->animationPlayTime:I

    .line 297
    const-string v17, "delay_time"

    invoke-virtual/range {v16 .. v17}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v17

    move/from16 v0, v17

    iput v0, v15, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;->autoShowPeriod:I

    .line 298
    const-string v17, "delay_roll"

    invoke-virtual/range {v16 .. v17}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v17

    move/from16 v0, v17

    iput v0, v15, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;->rollingPeriod:I

    .line 300
    const-string v17, "banner"

    move-object/from16 v0, v17

    invoke-virtual {v11, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 301
    .local v4, "bannerJArr":Lorg/json/JSONArray;
    new-array v3, v2, [Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;

    .line 302
    .local v3, "bannerData":[Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_1
    if-lt v9, v2, :cond_2

    .line 324
    new-instance v5, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$CPI;

    move-object/from16 v0, p0

    invoke-direct {v5, v0}, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$CPI;-><init>(Lcom/com2us/module/newsbanner2/NewsBannerNetwork;)V

    .line 326
    .local v5, "cpi":Lcom/com2us/module/newsbanner2/NewsBannerNetwork$CPI;
    :try_start_0
    const-string v17, "cpi"

    move-object/from16 v0, v17

    invoke-virtual {v11, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    .line 327
    .local v6, "cpiObj":Lorg/json/JSONObject;
    const-string v17, "msg"

    move-object/from16 v0, v17

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v17

    iput-object v0, v5, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$CPI;->msg:Ljava/lang/String;

    .line 328
    const-string v17, "msg_ok"

    move-object/from16 v0, v17

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v17

    iput-object v0, v5, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$CPI;->msg_ok:Ljava/lang/String;

    .line 329
    const-string v17, "msg_cancel"

    move-object/from16 v0, v17

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v17

    iput-object v0, v5, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$CPI;->msg_cancel:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 334
    .end local v6    # "cpiObj":Lorg/json/JSONObject;
    :goto_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->responseListener:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$NetworkListener;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    invoke-interface {v0, v3, v15, v5}, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$NetworkListener;->responseBannerInfo([Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;Lcom/com2us/module/newsbanner2/NewsBannerNetwork$CPI;)V

    goto/16 :goto_0

    .line 303
    .end local v5    # "cpi":Lcom/com2us/module/newsbanner2/NewsBannerNetwork$CPI;
    :cond_2
    new-instance v17, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;

    move-object/from16 v0, v17

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;-><init>(Lcom/com2us/module/newsbanner2/NewsBannerNetwork;)V

    aput-object v17, v3, v9

    .line 304
    aget-object v17, v3, v9

    invoke-virtual {v4, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v18

    const-string v19, "pid"

    invoke-virtual/range {v18 .. v19}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v18

    move/from16 v0, v18

    move-object/from16 v1, v17

    iput v0, v1, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->pid:I

    .line 305
    aget-object v17, v3, v9

    invoke-virtual {v4, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v18

    const-string v19, "imageurl_ver"

    invoke-virtual/range {v18 .. v19}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v18

    move-object/from16 v1, v17

    iput-object v0, v1, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->verticalImgUrl:Ljava/lang/String;

    .line 306
    aget-object v17, v3, v9

    invoke-virtual {v4, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v18

    const-string v19, "imageurl_hor"

    invoke-virtual/range {v18 .. v19}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v18

    move-object/from16 v1, v17

    iput-object v0, v1, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->horizonalImgUrl:Ljava/lang/String;

    .line 307
    aget-object v17, v3, v9

    invoke-virtual {v4, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v18

    const-string v19, "reward"

    invoke-virtual/range {v18 .. v19}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v18

    move/from16 v0, v18

    move-object/from16 v1, v17

    iput v0, v1, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->reward:I

    .line 308
    aget-object v17, v3, v9

    invoke-virtual {v4, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v18

    const-string v19, "type"

    invoke-virtual/range {v18 .. v19}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v18

    move-object/from16 v1, v17

    iput-object v0, v1, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->linkType:Ljava/lang/String;

    .line 309
    aget-object v17, v3, v9

    invoke-virtual {v4, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v18

    const-string v19, "downurl"

    invoke-virtual/range {v18 .. v19}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v18

    move-object/from16 v1, v17

    iput-object v0, v1, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->linkUrl:Ljava/lang/String;

    .line 311
    :try_start_1
    aget-object v17, v3, v9

    invoke-virtual {v4, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v18

    const-string v19, "imagever_hash"

    invoke-virtual/range {v18 .. v19}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v18

    move-object/from16 v1, v17

    iput-object v0, v1, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->verticalImgHash:Ljava/lang/String;

    .line 312
    aget-object v17, v3, v9

    invoke-virtual {v4, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v18

    const-string v19, "imagehor_hash"

    invoke-virtual/range {v18 .. v19}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v18

    move-object/from16 v1, v17

    iput-object v0, v1, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->horizonalImgHash:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 302
    :goto_3
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_1

    .line 313
    :catch_0
    move-exception v8

    .line 314
    .local v8, "e":Ljava/lang/Exception;
    sget-object v17, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->logger:Lcom/com2us/module/util/Logger;

    const-string v18, "NewsBannerNetwork][parseReceivedData]No data for ImageHash"

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-virtual {v0, v1, v8}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_3

    .line 330
    .end local v8    # "e":Ljava/lang/Exception;
    .restart local v5    # "cpi":Lcom/com2us/module/newsbanner2/NewsBannerNetwork$CPI;
    :catch_1
    move-exception v8

    .line 331
    .restart local v8    # "e":Ljava/lang/Exception;
    sget-object v17, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->logger:Lcom/com2us/module/util/Logger;

    const-string v18, "[NewsBannerNetwork][parseReceivedData]No data for CPI"

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-virtual {v0, v1, v8}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;Ljava/lang/Exception;)V

    goto/16 :goto_2

    .line 340
    .end local v2    # "bannerCount":I
    .end local v3    # "bannerData":[Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;
    .end local v4    # "bannerJArr":Lorg/json/JSONArray;
    .end local v5    # "cpi":Lcom/com2us/module/newsbanner2/NewsBannerNetwork$CPI;
    .end local v8    # "e":Ljava/lang/Exception;
    .end local v9    # "i":I
    .end local v11    # "recvJObj":Lorg/json/JSONObject;
    .end local v15    # "setting":Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;
    .end local v16    # "settingJObj":Lorg/json/JSONObject;
    :pswitch_2
    invoke-static/range {p3 .. p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    .line 341
    .local v10, "pid_str":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->cpiPIDList:Ljava/util/ArrayList;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v17

    if-nez v17, :cond_0

    .line 342
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->cpiPIDList:Ljava/util/ArrayList;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 343
    invoke-direct/range {p0 .. p0}, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->storeCPIList()V

    goto/16 :goto_0

    .line 351
    .end local v10    # "pid_str":Ljava/lang/String;
    :pswitch_3
    new-instance v12, Lorg/json/JSONObject;

    move-object/from16 v0, p2

    invoke-direct {v12, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 353
    .local v12, "recvJObj1":Lorg/json/JSONObject;
    const-string v17, "pid"

    move-object/from16 v0, v17

    invoke-virtual {v12, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 355
    .local v7, "cpi_pid":I
    const-string v17, "reward"

    move-object/from16 v0, v17

    invoke-virtual {v12, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v17

    if-eqz v17, :cond_5

    const/4 v14, 0x0

    .line 356
    .local v14, "reward":I
    :goto_4
    const-string v17, "result"

    move-object/from16 v0, v17

    invoke-virtual {v12, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v13

    .line 358
    .local v13, "result":I
    const/16 v17, 0x1

    move/from16 v0, v17

    if-eq v13, v0, :cond_3

    const/16 v17, 0x2

    move/from16 v0, v17

    if-ne v13, v0, :cond_4

    .line 359
    :cond_3
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->cpiPIDList:Ljava/util/ArrayList;

    move-object/from16 v17, v0

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 360
    invoke-direct/range {p0 .. p0}, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->storeCPIList()V

    .line 363
    :cond_4
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->responseListener:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$NetworkListener;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    invoke-interface {v0, v13, v14}, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$NetworkListener;->responseReward(II)V

    goto/16 :goto_0

    .line 355
    .end local v13    # "result":I
    .end local v14    # "reward":I
    :cond_5
    const-string v17, "reward"

    move-object/from16 v0, v17

    invoke-virtual {v12, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v14

    goto :goto_4

    .line 281
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method private requestToServer(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 13
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "data"    # Ljava/lang/String;

    .prologue
    .line 233
    sget-object v10, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->logger:Lcom/com2us/module/util/Logger;

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "[NewsBannerNetwork][requestToServer] has been called :"

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ","

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 235
    const/4 v9, 0x0

    .line 236
    .local v9, "responseStr":Ljava/lang/String;
    const/4 v5, 0x0

    .line 237
    .local v5, "httpPost":Lorg/apache/http/client/methods/HttpPost;
    const/4 v0, 0x0

    .line 239
    .local v0, "client":Lorg/apache/http/client/HttpClient;
    new-instance v4, Lorg/apache/http/params/BasicHttpParams;

    invoke-direct {v4}, Lorg/apache/http/params/BasicHttpParams;-><init>()V

    .line 240
    .local v4, "httpClientParams":Lorg/apache/http/params/HttpParams;
    const/16 v10, 0x2710

    invoke-static {v4, v10}, Lorg/apache/http/params/HttpConnectionParams;->setConnectionTimeout(Lorg/apache/http/params/HttpParams;I)V

    .line 241
    const/16 v10, 0x2710

    invoke-static {v4, v10}, Lorg/apache/http/params/HttpConnectionParams;->setSoTimeout(Lorg/apache/http/params/HttpParams;I)V

    .line 244
    :try_start_0
    new-instance v1, Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-direct {v1, v4}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>(Lorg/apache/http/params/HttpParams;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 245
    .end local v0    # "client":Lorg/apache/http/client/HttpClient;
    .local v1, "client":Lorg/apache/http/client/HttpClient;
    :try_start_1
    new-instance v3, Lorg/apache/http/entity/StringEntity;

    const-string v10, "UTF-8"

    invoke-direct {v3, p2, v10}, Lorg/apache/http/entity/StringEntity;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 246
    .local v3, "entity":Lorg/apache/http/entity/StringEntity;
    new-instance v6, Lorg/apache/http/client/methods/HttpPost;

    invoke-direct {v6, p1}, Lorg/apache/http/client/methods/HttpPost;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 247
    .end local v5    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .local v6, "httpPost":Lorg/apache/http/client/methods/HttpPost;
    :try_start_2
    const-string v10, "Content-type"

    const-string v11, "text/html"

    invoke-virtual {v6, v10, v11}, Lorg/apache/http/client/methods/HttpPost;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 248
    const-string v10, "C2S_DATA_VERIFY"

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object v11

    const-string v12, "SHA-1"

    invoke-static {v11, v12}, Lcom/com2us/module/util/WrapperUtility;->getHashHex([BLjava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v10, v11}, Lorg/apache/http/client/methods/HttpPost;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 249
    invoke-virtual {v6, v3}, Lorg/apache/http/client/methods/HttpPost;->setEntity(Lorg/apache/http/HttpEntity;)V

    .line 251
    invoke-interface {v1, v6}, Lorg/apache/http/client/HttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object v7

    .line 253
    .local v7, "response":Lorg/apache/http/HttpResponse;
    invoke-interface {v7}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v10

    invoke-interface {v10}, Lorg/apache/http/StatusLine;->getStatusCode()I

    move-result v10

    const/16 v11, 0xc8

    if-ne v10, v11, :cond_0

    .line 255
    sget-object v10, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->logger:Lcom/com2us/module/util/Logger;

    const-string v11, "[NewsBannerNetwork][requestToServer]HttpStatus.SC_OK"

    invoke-virtual {v10, v11}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    .line 257
    invoke-interface {v7}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v8

    .line 258
    .local v8, "responseEntity":Lorg/apache/http/HttpEntity;
    if-eqz v8, :cond_0

    .line 259
    invoke-static {v8}, Lorg/apache/http/util/EntityUtils;->toString(Lorg/apache/http/HttpEntity;)Ljava/lang/String;

    move-result-object v9

    .line 260
    invoke-interface {v8}, Lorg/apache/http/HttpEntity;->consumeContent()V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 272
    .end local v8    # "responseEntity":Lorg/apache/http/HttpEntity;
    :cond_0
    invoke-interface {v1}, Lorg/apache/http/client/HttpClient;->getConnectionManager()Lorg/apache/http/conn/ClientConnectionManager;

    move-result-object v10

    invoke-interface {v10}, Lorg/apache/http/conn/ClientConnectionManager;->shutdown()V

    move-object v0, v1

    .end local v1    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v0    # "client":Lorg/apache/http/client/HttpClient;
    move-object v5, v6

    .line 274
    .end local v3    # "entity":Lorg/apache/http/entity/StringEntity;
    .end local v6    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .end local v7    # "response":Lorg/apache/http/HttpResponse;
    .restart local v5    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    :goto_0
    return-object v9

    .line 264
    :catch_0
    move-exception v2

    .line 265
    .local v2, "e":Ljava/lang/RuntimeException;
    :goto_1
    :try_start_3
    sget-object v10, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->logger:Lcom/com2us/module/util/Logger;

    const-string v11, "[NewsBannerNetwork][requestToServer]"

    invoke-virtual {v10, v11, v2}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 266
    iget-object v10, p0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->newsBanner:Lcom/com2us/module/newsbanner2/NewsBanner;

    const/4 v11, -0x2

    invoke-virtual {v10, v11}, Lcom/com2us/module/newsbanner2/NewsBanner;->runNewsBannerCallback(I)V

    .line 267
    invoke-virtual {v5}, Lorg/apache/http/client/methods/HttpPost;->abort()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 272
    invoke-interface {v0}, Lorg/apache/http/client/HttpClient;->getConnectionManager()Lorg/apache/http/conn/ClientConnectionManager;

    move-result-object v10

    invoke-interface {v10}, Lorg/apache/http/conn/ClientConnectionManager;->shutdown()V

    goto :goto_0

    .line 268
    .end local v2    # "e":Ljava/lang/RuntimeException;
    :catch_1
    move-exception v2

    .line 269
    .local v2, "e":Ljava/io/IOException;
    :goto_2
    :try_start_4
    sget-object v10, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->logger:Lcom/com2us/module/util/Logger;

    const-string v11, "[NewsBannerNetwork][requestToServer]"

    invoke-virtual {v10, v11, v2}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 270
    iget-object v10, p0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->newsBanner:Lcom/com2us/module/newsbanner2/NewsBanner;

    const/4 v11, -0x2

    invoke-virtual {v10, v11}, Lcom/com2us/module/newsbanner2/NewsBanner;->runNewsBannerCallback(I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 272
    invoke-interface {v0}, Lorg/apache/http/client/HttpClient;->getConnectionManager()Lorg/apache/http/conn/ClientConnectionManager;

    move-result-object v10

    invoke-interface {v10}, Lorg/apache/http/conn/ClientConnectionManager;->shutdown()V

    goto :goto_0

    .line 271
    .end local v2    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v10

    .line 272
    :goto_3
    invoke-interface {v0}, Lorg/apache/http/client/HttpClient;->getConnectionManager()Lorg/apache/http/conn/ClientConnectionManager;

    move-result-object v11

    invoke-interface {v11}, Lorg/apache/http/conn/ClientConnectionManager;->shutdown()V

    .line 273
    throw v10

    .line 271
    .end local v0    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v1    # "client":Lorg/apache/http/client/HttpClient;
    :catchall_1
    move-exception v10

    move-object v0, v1

    .end local v1    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v0    # "client":Lorg/apache/http/client/HttpClient;
    goto :goto_3

    .end local v0    # "client":Lorg/apache/http/client/HttpClient;
    .end local v5    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .restart local v1    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v3    # "entity":Lorg/apache/http/entity/StringEntity;
    .restart local v6    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    :catchall_2
    move-exception v10

    move-object v0, v1

    .end local v1    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v0    # "client":Lorg/apache/http/client/HttpClient;
    move-object v5, v6

    .end local v6    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .restart local v5    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    goto :goto_3

    .line 268
    .end local v0    # "client":Lorg/apache/http/client/HttpClient;
    .end local v3    # "entity":Lorg/apache/http/entity/StringEntity;
    .restart local v1    # "client":Lorg/apache/http/client/HttpClient;
    :catch_2
    move-exception v2

    move-object v0, v1

    .end local v1    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v0    # "client":Lorg/apache/http/client/HttpClient;
    goto :goto_2

    .end local v0    # "client":Lorg/apache/http/client/HttpClient;
    .end local v5    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .restart local v1    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v3    # "entity":Lorg/apache/http/entity/StringEntity;
    .restart local v6    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    :catch_3
    move-exception v2

    move-object v0, v1

    .end local v1    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v0    # "client":Lorg/apache/http/client/HttpClient;
    move-object v5, v6

    .end local v6    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .restart local v5    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    goto :goto_2

    .line 264
    .end local v0    # "client":Lorg/apache/http/client/HttpClient;
    .end local v3    # "entity":Lorg/apache/http/entity/StringEntity;
    .restart local v1    # "client":Lorg/apache/http/client/HttpClient;
    :catch_4
    move-exception v2

    move-object v0, v1

    .end local v1    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v0    # "client":Lorg/apache/http/client/HttpClient;
    goto :goto_1

    .end local v0    # "client":Lorg/apache/http/client/HttpClient;
    .end local v5    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .restart local v1    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v3    # "entity":Lorg/apache/http/entity/StringEntity;
    .restart local v6    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    :catch_5
    move-exception v2

    move-object v0, v1

    .end local v1    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v0    # "client":Lorg/apache/http/client/HttpClient;
    move-object v5, v6

    .end local v6    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .restart local v5    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    goto :goto_1
.end method

.method private storeCPIList()V
    .locals 5

    .prologue
    .line 369
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 370
    .local v1, "pids":Ljava/lang/StringBuilder;
    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->cpiPIDList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_0

    .line 373
    const-string v2, "CPI_PIDS"

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/com2us/module/newsbanner2/NewsBannerProperties;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 374
    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->context:Landroid/content/Context;

    invoke-static {v2}, Lcom/com2us/module/newsbanner2/NewsBannerProperties;->storeProperties(Landroid/content/Context;)V

    .line 375
    return-void

    .line 370
    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 371
    .local v0, "id":Ljava/lang/String;
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "|"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0
.end method


# virtual methods
.method public getClickedBannerPidList()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 120
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->cpiPIDList:Ljava/util/ArrayList;

    return-object v0
.end method

.method public request(II)V
    .locals 1
    .param p1, "type"    # I
    .param p2, "pid"    # I

    .prologue
    .line 139
    .line 147
    new-instance v0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$1;-><init>(Lcom/com2us/module/newsbanner2/NewsBannerNetwork;II)V

    .line 164
    invoke-virtual {v0}, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$1;->start()V

    .line 165
    return-void
.end method
