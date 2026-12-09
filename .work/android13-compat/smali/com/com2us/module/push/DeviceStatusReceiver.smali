.class public Lcom/com2us/module/push/DeviceStatusReceiver;
.super Landroid/content/BroadcastReceiver;
.source "DeviceStatusReceiver.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 14
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 16
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 21
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "Intent ACTION: "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    .line 23
    const-string v10, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    .line 25
    invoke-static/range {p1 .. p1}, Lcom/com2us/module/push/PushResourceHandler;->load(Landroid/content/Context;)V

    .line 27
    invoke-static {}, Lcom/com2us/module/push/PushResourceHandler;->map()Ljava/util/LinkedHashMap;

    move-result-object v4

    .line 33
    .local v4, "map":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Lcom/com2us/module/push/PushResource;>;"
    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/com2us/module/push/PushResource;>;"
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_1

    .line 44
    invoke-static/range {p1 .. p1}, Lcom/com2us/module/push/PushResourceHandler;->save(Landroid/content/Context;)V

    .line 82
    .end local v1    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/com2us/module/push/PushResource;>;"
    .end local v4    # "map":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Lcom/com2us/module/push/PushResource;>;"
    :cond_0
    :goto_1
    return-void

    .line 34
    .restart local v1    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/com2us/module/push/PushResource;>;"
    .restart local v4    # "map":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Lcom/com2us/module/push/PushResource;>;"
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/com2us/module/push/PushResource;

    .line 35
    .local v7, "res":Lcom/com2us/module/push/PushResource;
    iget-wide v10, v7, Lcom/com2us/module/push/PushResource;->triggerAtTime:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    iget-wide v14, v7, Lcom/com2us/module/push/PushResource;->savedCurrentTime:J

    sub-long/2addr v12, v14

    sub-long/2addr v10, v12

    iput-wide v10, v7, Lcom/com2us/module/push/PushResource;->triggerAtTime:J

    .line 36
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    iput-wide v10, v7, Lcom/com2us/module/push/PushResource;->elapsedRealtime:J

    .line 37
    new-instance v2, Landroid/content/Intent;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v10

    const-class v11, Lcom/com2us/module/push/LocalPushReceiver;

    invoke-direct {v2, v10, v11}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 38
    .local v2, "localpushIntent":Landroid/content/Intent;
    iget-object v10, v7, Lcom/com2us/module/push/PushResource;->noticeID:Ljava/lang/String;

    invoke-static {v2, v10}, Lcom/com2us/module/push/PushResourceHandler;->putIntentExtra(Landroid/content/Intent;Ljava/lang/String;)V

    .line 39
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v10

    iget-object v11, v7, Lcom/com2us/module/push/PushResource;->noticeID:Ljava/lang/String;

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    const/high16 v12, 0x8000000

    invoke-static {v10, v11, v2, v12}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v5

    .line 41
    .local v5, "operation":Landroid/app/PendingIntent;
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v10

    const-string v11, "alarm"

    invoke-virtual {v10, v11}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/AlarmManager;

    .line 42
    .local v3, "manager":Landroid/app/AlarmManager;
    const/4 v10, 0x2

    iget-wide v11, v7, Lcom/com2us/module/push/PushResource;->elapsedRealtime:J

    iget-wide v13, v7, Lcom/com2us/module/push/PushResource;->triggerAtTime:J

    add-long/2addr v11, v13

    invoke-virtual {v3, v10, v11, v12, v5}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    goto :goto_0

    .line 47
    .end local v1    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/com2us/module/push/PushResource;>;"
    .end local v2    # "localpushIntent":Landroid/content/Intent;
    .end local v3    # "manager":Landroid/app/AlarmManager;
    .end local v4    # "map":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Lcom/com2us/module/push/PushResource;>;"
    .end local v5    # "operation":Landroid/app/PendingIntent;
    .end local v7    # "res":Lcom/com2us/module/push/PushResource;
    :cond_2
    const-string v10, "android.intent.action.TIME_SET"

    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4

    .line 48
    invoke-static {}, Lcom/com2us/module/push/PushResourceHandler;->map()Ljava/util/LinkedHashMap;

    move-result-object v4

    .line 52
    .restart local v4    # "map":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Lcom/com2us/module/push/PushResource;>;"
    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .restart local v1    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/com2us/module/push/PushResource;>;"
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_3

    .line 57
    invoke-static/range {p1 .. p1}, Lcom/com2us/module/push/PushResourceHandler;->save(Landroid/content/Context;)V

    .line 59
    invoke-static/range {p1 .. p1}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->getInstance(Landroid/content/Context;)Lcom/com2us/module/push/PushConfig$PropertyUtil;

    move-result-object v6

    .line 60
    .local v6, "propertyUtil":Lcom/com2us/module/push/PushConfig$PropertyUtil;
    invoke-virtual {v6}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->loadProperty()V

    .line 62
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    const-string v14, "savedDelayElapsedTime"

    invoke-virtual {v6, v14}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    sub-long/2addr v12, v14

    add-long v8, v10, v12

    .line 63
    .local v8, "savedDelayCurrentTime":J
    const-string v10, "savedDelayCurrentTime"

    invoke-static {v8, v9}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v10, v11}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    const/4 v10, 0x0

    invoke-virtual {v6, v10}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->storeProperty(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_1

    .line 65
    .end local v8    # "savedDelayCurrentTime":J
    :catch_0
    move-exception v0

    .line 66
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 67
    const-string v10, "savedDelayCurrentTime"

    const-string v11, "0"

    invoke-virtual {v6, v10, v11}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    const/4 v10, 0x0

    invoke-virtual {v6, v10}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->storeProperty(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 53
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v6    # "propertyUtil":Lcom/com2us/module/push/PushConfig$PropertyUtil;
    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/com2us/module/push/PushResource;

    .line 55
    .restart local v7    # "res":Lcom/com2us/module/push/PushResource;
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    iget-wide v14, v7, Lcom/com2us/module/push/PushResource;->elapsedRealtime:J

    sub-long/2addr v12, v14

    add-long/2addr v10, v12

    iput-wide v10, v7, Lcom/com2us/module/push/PushResource;->savedCurrentTime:J

    goto :goto_2

    .line 72
    .end local v1    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/com2us/module/push/PushResource;>;"
    .end local v4    # "map":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Lcom/com2us/module/push/PushResource;>;"
    .end local v7    # "res":Lcom/com2us/module/push/PushResource;
    :cond_4
    const-string v10, "android.intent.action.ACTION_SHUTDOWN"

    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_0

    .line 73
    invoke-static/range {p1 .. p1}, Lcom/com2us/module/push/PushResourceHandler;->save(Landroid/content/Context;)V

    goto/16 :goto_1
.end method
