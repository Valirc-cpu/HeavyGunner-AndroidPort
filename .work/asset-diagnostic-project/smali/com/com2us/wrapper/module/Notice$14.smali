.class Lcom/com2us/wrapper/module/Notice$14;
.super Ljava/lang/Object;
.source "Notice.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/module/Notice;->requestReward()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/wrapper/module/Notice;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/module/Notice;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice$14;->this$0:Lcom/com2us/wrapper/module/Notice;

    .line 1251
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 13

    .prologue
    const/4 v12, 0x0

    .line 1256
    new-instance v8, Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    invoke-direct {v8, v12}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;-><init>(Lcom/com2us/wrapper/module/Notice$PropertyUtil;)V

    invoke-static {v8}, Lcom/com2us/wrapper/module/Notice;->access$22(Lcom/com2us/wrapper/module/Notice$PropertyUtil;)V

    .line 1258
    const-string v8, "0"

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$23()Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    move-result-object v9

    const-string v10, "reward"

    invoke-virtual {v9, v10}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 1304
    :cond_0
    :goto_0
    return-void

    .line 1260
    :cond_1
    const-wide/16 v5, 0x0

    .line 1263
    .local v5, "rewardTime":J
    :try_start_0
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "propertyUtil.getProperty(rewardTime)"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$23()Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    move-result-object v9

    const-string v10, "rewardTime"

    invoke-virtual {v9, v10}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/com2us/wrapper/module/Notice;->access$7(Ljava/lang/String;)V

    .line 1264
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$23()Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    move-result-object v8

    const-string v9, "rewardTime"

    invoke-virtual {v8, v9}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_2

    .line 1265
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$23()Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    move-result-object v8

    const-string v9, "rewardTime"

    invoke-virtual {v8, v9}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-wide v5

    .line 1269
    :cond_2
    :goto_1
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$65()J

    move-result-wide v8

    add-long/2addr v8, v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    cmp-long v8, v8, v10

    if-ltz v8, :cond_0

    .line 1271
    const-string v3, ""

    .line 1272
    .local v3, "responseStr":Ljava/lang/String;
    const/4 v4, 0x1

    .line 1273
    .local v4, "result":I
    const/4 v0, 0x0

    .line 1274
    .local v0, "amount":I
    const-string v2, ""

    .line 1276
    .local v2, "message":Ljava/lang/String;
    iget-object v9, p0, Lcom/com2us/wrapper/module/Notice$14;->this$0:Lcom/com2us/wrapper/module/Notice;

    iget-object v8, p0, Lcom/com2us/wrapper/module/Notice$14;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v8}, Lcom/com2us/wrapper/module/Notice;->access$66(Lcom/com2us/wrapper/module/Notice;)Ljava/lang/String;

    move-result-object v10

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$67()Z

    move-result v8

    if-eqz v8, :cond_3

    const-string v8, "http://sdev.com2us.net/common/promotion/get_reward.c2s"

    :goto_2
    invoke-static {v9, v10, v8}, Lcom/com2us/wrapper/module/Notice;->access$68(Lcom/com2us/wrapper/module/Notice;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1279
    :try_start_1
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1280
    .local v7, "toBeParsed":Lorg/json/JSONObject;
    const-string v8, "result"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 1281
    const-string v8, "amount"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    .line 1282
    const-string v8, "message"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    move-result-object v2

    .line 1287
    .end local v7    # "toBeParsed":Lorg/json/JSONObject;
    :goto_3
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "result : "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", amount : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", ErrMsg : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/com2us/wrapper/module/Notice;->access$7(Ljava/lang/String;)V

    .line 1289
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$23()Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    move-result-object v8

    const-string v9, "amount"

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1290
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$23()Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    move-result-object v8

    invoke-virtual {v8, v12}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->storeProperty(Ljava/lang/String;)V

    .line 1292
    packed-switch v4, :pswitch_data_0

    goto/16 :goto_0

    .line 1294
    :pswitch_0
    iget-object v8, p0, Lcom/com2us/wrapper/module/Notice$14;->this$0:Lcom/com2us/wrapper/module/Notice;

    const/4 v9, 0x3

    invoke-static {v8, v9}, Lcom/com2us/wrapper/module/Notice;->access$20(Lcom/com2us/wrapper/module/Notice;I)V

    goto/16 :goto_0

    .line 1266
    .end local v0    # "amount":I
    .end local v2    # "message":Ljava/lang/String;
    .end local v3    # "responseStr":Ljava/lang/String;
    .end local v4    # "result":I
    :catch_0
    move-exception v1

    .line 1267
    .local v1, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v1}, Ljava/lang/NumberFormatException;->printStackTrace()V

    goto/16 :goto_1

    .line 1276
    .end local v1    # "e":Ljava/lang/NumberFormatException;
    .restart local v0    # "amount":I
    .restart local v2    # "message":Ljava/lang/String;
    .restart local v3    # "responseStr":Ljava/lang/String;
    .restart local v4    # "result":I
    :cond_3
    const-string v8, "https://s.com2us.net/common/promotion/get_reward.c2s"

    goto :goto_2

    .line 1283
    :catch_1
    move-exception v1

    .line 1284
    .local v1, "e":Lorg/json/JSONException;
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    .line 1285
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "JSONObject Parse Failed"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/com2us/wrapper/module/Notice;->access$7(Ljava/lang/String;)V

    goto :goto_3

    .line 1297
    .end local v1    # "e":Lorg/json/JSONException;
    :pswitch_1
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$23()Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    move-result-object v8

    const-string v9, "reward"

    const-string v10, "0"

    invoke-virtual {v8, v9, v10}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1298
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$23()Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    move-result-object v8

    const-string v9, "rewardTime"

    const-string v10, "0"

    invoke-virtual {v8, v9, v10}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1299
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$23()Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    move-result-object v8

    invoke-virtual {v8, v12}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->storeProperty(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 1292
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
