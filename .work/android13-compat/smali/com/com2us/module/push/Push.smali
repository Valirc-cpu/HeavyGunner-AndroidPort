.class public Lcom/com2us/module/push/Push;
.super Lcom/com2us/module/AppStateAdapter;
.source "Push.java"

# interfaces
.implements Lcom/com2us/module/Modulable;


# static fields
.field public static final DEFAULT_FALSE:I = 0x0

.field public static final DEFAULT_TRUE:I = 0x1

.field public static final GCMPush:I = 0x1

.field public static final LocalPush:I = 0x2

.field public static final USER_FALSE:I = 0x2

.field public static final USER_TRUE:I = 0x3

.field private static activity:Landroid/app/Activity; = null

.field private static appid:Ljava/lang/String; = null

.field private static glView:Lcom/com2us/module/view/SurfaceViewWrapper; = null

.field private static isInitialized:Z = false

.field private static isPush:I = 0x0

.field private static isSound:I = 0x0

.field private static isVib:I = 0x0

.field private static propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil; = null

.field private static pushCallback:Lcom/com2us/module/push/PushCallback; = null

.field private static pushCallbackRef:I = 0x0

.field private static final realServerURL:Ljava/lang/String; = "https://s.com2us.net/common/gcm/"

.field protected static final register:I = 0x1

.field static sendThread:Ljava/lang/Thread; = null

.field protected static final sender:I = 0x0

.field protected static senderID:Ljava/lang/String; = null

.field private static final testServerURL:Ljava/lang/String; = "http://sdev.com2us.net/common/gcm/"

.field protected static final unregister:I = 0x2


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 69
    sput-object v1, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    .line 70
    sput-object v1, Lcom/com2us/module/push/Push;->glView:Lcom/com2us/module/view/SurfaceViewWrapper;

    .line 72
    sput-object v1, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    .line 73
    sput-object v1, Lcom/com2us/module/push/Push;->pushCallback:Lcom/com2us/module/push/PushCallback;

    .line 74
    sput v2, Lcom/com2us/module/push/Push;->pushCallbackRef:I

    .line 83
    sput v0, Lcom/com2us/module/push/Push;->isPush:I

    .line 84
    sput v0, Lcom/com2us/module/push/Push;->isSound:I

    .line 85
    sput v0, Lcom/com2us/module/push/Push;->isVib:I

    .line 92
    const-string v0, "424963100196"

    sput-object v0, Lcom/com2us/module/push/Push;->senderID:Ljava/lang/String;

    .line 96
    const-string v0, ""

    sput-object v0, Lcom/com2us/module/push/Push;->appid:Ljava/lang/String;

    .line 98
    sput-object v1, Lcom/com2us/module/push/Push;->sendThread:Ljava/lang/Thread;

    .line 100
    sput-boolean v2, Lcom/com2us/module/push/Push;->isInitialized:Z

    .line 67
    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 2
    .param p1, "_activity"    # Landroid/app/Activity;

    .prologue
    const/4 v1, 0x0

    .line 109
    const/4 v0, 0x0

    invoke-direct {p0, p1, v1, v1, v0}, Lcom/com2us/module/push/Push;-><init>(Landroid/app/Activity;ZZLcom/com2us/module/view/SurfaceViewWrapper;)V

    .line 110
    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;ZLcom/com2us/module/view/SurfaceViewWrapper;)V
    .locals 1
    .param p1, "_activity"    # Landroid/app/Activity;
    .param p2, "useTestServer"    # Z
    .param p3, "_glView"    # Lcom/com2us/module/view/SurfaceViewWrapper;

    .prologue
    .line 122
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0, p3}, Lcom/com2us/module/push/Push;-><init>(Landroid/app/Activity;ZZLcom/com2us/module/view/SurfaceViewWrapper;)V

    .line 123
    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;ZZ)V
    .locals 1
    .param p1, "_activity"    # Landroid/app/Activity;
    .param p2, "useTestServer"    # Z
    .param p3, "useCLibrary"    # Z

    .prologue
    .line 118
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/com2us/module/push/Push;-><init>(Landroid/app/Activity;ZZLcom/com2us/module/view/SurfaceViewWrapper;)V

    .line 119
    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;ZZLcom/com2us/module/view/SurfaceViewWrapper;)V
    .locals 4
    .param p1, "_activity"    # Landroid/app/Activity;
    .param p2, "useTestServer"    # Z
    .param p3, "useCLibrary"    # Z
    .param p4, "_glView"    # Lcom/com2us/module/view/SurfaceViewWrapper;

    .prologue
    .line 130
    invoke-direct {p0}, Lcom/com2us/module/AppStateAdapter;-><init>()V

    .line 132
    sput-object p1, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    .line 133
    sput-object p4, Lcom/com2us/module/push/Push;->glView:Lcom/com2us/module/view/SurfaceViewWrapper;

    .line 135
    if-eqz p3, :cond_0

    invoke-static {p0}, Lcom/com2us/module/push/Push;->jniPushInitialize(Lcom/com2us/module/push/Push;)V

    .line 142
    :cond_0
    sget-object v1, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->getInstance(Landroid/content/Context;)Lcom/com2us/module/push/PushConfig$PropertyUtil;

    move-result-object v1

    sput-object v1, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    .line 143
    sget-object v1, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    invoke-virtual {v1}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->loadProperty()V

    .line 145
    sget-object v1, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const-string v2, "appid"

    invoke-virtual {v1, v2}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/com2us/module/push/Push;->appid:Ljava/lang/String;

    .line 146
    sget-object v1, Lcom/com2us/module/push/Push;->appid:Ljava/lang/String;

    if-eqz v1, :cond_1

    const-string v1, ""

    sget-object v2, Lcom/com2us/module/push/Push;->appid:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/com2us/module/push/Push;->appid:Ljava/lang/String;

    :goto_0
    sput-object v1, Lcom/com2us/module/push/Push;->appid:Ljava/lang/String;

    .line 148
    sget-object v1, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const-string v2, "log"

    const-string v3, "false"

    invoke-virtual {v1, v2, v3}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 149
    sget-object v1, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->storeProperty(Ljava/lang/String;)V

    .line 151
    invoke-direct {p0, p2}, Lcom/com2us/module/push/Push;->setUseTestServer(Z)V

    .line 153
    invoke-direct {p0}, Lcom/com2us/module/push/Push;->loadConfig()V

    .line 155
    :try_start_0
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/com2us/module/push/Push$1;

    invoke-direct {v2, p0}, Lcom/com2us/module/push/Push$1;-><init>(Lcom/com2us/module/push/Push;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    sput-object v1, Lcom/com2us/module/push/Push;->sendThread:Ljava/lang/Thread;

    .line 164
    sget-object v1, Lcom/com2us/module/push/Push;->sendThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 169
    :goto_1
    const/4 v1, 0x1

    sput-boolean v1, Lcom/com2us/module/push/Push;->isInitialized:Z

    .line 170
    return-void

    .line 146
    :cond_1
    sget-object v1, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 166
    :catch_0
    move-exception v0

    .line 167
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1
.end method

.method static synthetic access$0()I
    .locals 1

    .prologue
    .line 83
    sget v0, Lcom/com2us/module/push/Push;->isPush:I

    return v0
.end method

.method static synthetic access$1()Landroid/app/Activity;
    .locals 1

    .prologue
    .line 69
    sget-object v0, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic access$2()I
    .locals 1

    .prologue
    .line 74
    sget v0, Lcom/com2us/module/push/Push;->pushCallbackRef:I

    return v0
.end method

.method private static checkNull(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "checkMe"    # Ljava/lang/String;

    .prologue
    .line 287
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_1

    .line 288
    :cond_0
    const-string p0, "NULL"

    .line 290
    :cond_1
    return-object p0
.end method

.method public static native jniPushCallback(IIII)V
.end method

.method public static native jniPushInitialize(Lcom/com2us/module/push/Push;)V
.end method

.method public static native jniPushUninitialize()V
.end method

.method private loadConfig()V
    .locals 13

    .prologue
    const/4 v9, 0x1

    .line 483
    :try_start_0
    sget-object v8, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const-string v10, "isPush"

    invoke-virtual {v8, v10}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_1

    move v8, v9

    :goto_0
    sput v8, Lcom/com2us/module/push/Push;->isPush:I

    .line 484
    sget-object v8, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const-string v10, "isSound"

    invoke-virtual {v8, v10}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_2

    move v8, v9

    :goto_1
    sput v8, Lcom/com2us/module/push/Push;->isSound:I

    .line 485
    sget-object v8, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const-string v10, "isVib"

    invoke-virtual {v8, v10}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_3

    move v8, v9

    :goto_2
    sput v8, Lcom/com2us/module/push/Push;->isVib:I

    .line 489
    sget-object v8, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-static {v8}, Lcom/google/android/gcm/GCMRegistrar;->isRegistered(Landroid/content/Context;)Z

    move-result v8

    if-eqz v8, :cond_0

    sget-object v8, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-static {v8}, Lcom/google/android/gcm/GCMRegistrar;->isRegisteredOnServer(Landroid/content/Context;)Z

    move-result v8

    if-nez v8, :cond_0

    .line 490
    new-instance v6, Ljava/lang/Thread;

    new-instance v8, Lcom/com2us/module/push/Push$4;

    invoke-direct {v8, p0}, Lcom/com2us/module/push/Push$4;-><init>(Lcom/com2us/module/push/Push;)V

    invoke-direct {v6, v8}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 500
    .local v6, "registrationThread":Ljava/lang/Thread;
    invoke-virtual {v6}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 526
    .end local v6    # "registrationThread":Ljava/lang/Thread;
    :cond_0
    :goto_3
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "isPush + isSound + isVib : "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v9, Lcom/com2us/module/push/Push;->isPush:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    sget v9, Lcom/com2us/module/push/Push;->isSound:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    sget v9, Lcom/com2us/module/push/Push;->isVib:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    .line 529
    sget-object v8, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-static {v8}, Lcom/com2us/module/push/PushResourceHandler;->load(Landroid/content/Context;)V

    .line 531
    invoke-static {}, Lcom/com2us/module/push/PushResourceHandler;->map()Ljava/util/LinkedHashMap;

    move-result-object v4

    .line 537
    .local v4, "map":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Lcom/com2us/module/push/PushResource;>;"
    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/com2us/module/push/PushResource;>;"
    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_4

    .line 549
    sget-object v8, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-static {v8}, Lcom/com2us/module/push/PushResourceHandler;->save(Landroid/content/Context;)V

    .line 550
    return-void

    .line 483
    .end local v1    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/com2us/module/push/PushResource;>;"
    .end local v4    # "map":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Lcom/com2us/module/push/PushResource;>;"
    :cond_1
    :try_start_1
    sget-object v8, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const-string v10, "isPush"

    invoke-virtual {v8, v10}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    goto/16 :goto_0

    .line 484
    :cond_2
    sget-object v8, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const-string v10, "isSound"

    invoke-virtual {v8, v10}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    goto/16 :goto_1

    .line 485
    :cond_3
    sget-object v8, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const-string v10, "isVib"

    invoke-virtual {v8, v10}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-result v8

    goto/16 :goto_2

    .line 518
    :catch_0
    move-exception v0

    .line 519
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 520
    sput v9, Lcom/com2us/module/push/Push;->isPush:I

    .line 521
    sput v9, Lcom/com2us/module/push/Push;->isSound:I

    .line 522
    sput v9, Lcom/com2us/module/push/Push;->isVib:I

    goto :goto_3

    .line 538
    .end local v0    # "e":Ljava/lang/Exception;
    .restart local v1    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/com2us/module/push/PushResource;>;"
    .restart local v4    # "map":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Lcom/com2us/module/push/PushResource;>;"
    :cond_4
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/com2us/module/push/PushResource;

    .line 542
    .local v7, "res":Lcom/com2us/module/push/PushResource;
    new-instance v2, Landroid/content/Intent;

    sget-object v8, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-virtual {v8}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    const-class v9, Lcom/com2us/module/push/LocalPushReceiver;

    invoke-direct {v2, v8, v9}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 543
    .local v2, "localpushIntent":Landroid/content/Intent;
    iget-object v8, v7, Lcom/com2us/module/push/PushResource;->noticeID:Ljava/lang/String;

    invoke-static {v2, v8}, Lcom/com2us/module/push/PushResourceHandler;->putIntentExtra(Landroid/content/Intent;Ljava/lang/String;)V

    .line 544
    sget-object v8, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-virtual {v8}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    iget-object v9, v7, Lcom/com2us/module/push/PushResource;->noticeID:Ljava/lang/String;

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    const/high16 v10, 0x8000000

    invoke-static {v8, v9, v2, v10}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v5

    .line 546
    .local v5, "operation":Landroid/app/PendingIntent;
    sget-object v8, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-virtual {v8}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    const-string v9, "alarm"

    invoke-virtual {v8, v9}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/AlarmManager;

    .line 547
    .local v3, "manager":Landroid/app/AlarmManager;
    const/4 v8, 0x2

    iget-wide v9, v7, Lcom/com2us/module/push/PushResource;->elapsedRealtime:J

    iget-wide v11, v7, Lcom/com2us/module/push/PushResource;->triggerAtTime:J

    add-long/2addr v9, v11

    invoke-virtual {v3, v8, v9, v10, v5}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    goto/16 :goto_4
.end method

.method private static declared-synchronized registrationAccount()I
    .locals 6

    .prologue
    .line 431
    const-class v2, Lcom/com2us/module/push/Push;

    monitor-enter v2

    :try_start_0
    const-string v1, "registrationAccount"

    invoke-static {v1}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    .line 433
    sget-object v1, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/google/android/gcm/GCMRegistrar;->checkDevice(Landroid/content/Context;)V

    .line 434
    sget-object v1, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/google/android/gcm/GCMRegistrar;->checkManifest(Landroid/content/Context;)V

    .line 435
    sget-object v1, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/google/android/gcm/GCMRegistrar;->getRegistrationId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 436
    .local v0, "regId":Ljava/lang/String;
    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 437
    sget-object v1, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    sget-object v5, Lcom/com2us/module/push/Push;->senderID:Ljava/lang/String;

    aput-object v5, v3, v4

    invoke-static {v1, v3}, Lcom/google/android/gcm/GCMRegistrar;->register(Landroid/content/Context;[Ljava/lang/String;)V

    .line 457
    :goto_0
    sget v1, Lcom/com2us/module/push/Push;->isPush:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v2

    return v1

    .line 439
    :cond_0
    :try_start_1
    const-string v1, "Already registered"

    invoke-static {v1}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 431
    :catchall_0
    move-exception v1

    monitor-exit v2

    throw v1
.end method

.method protected static declared-synchronized sendCallback()V
    .locals 11

    .prologue
    .line 359
    const-class v8, Lcom/com2us/module/push/Push;

    monitor-enter v8

    :try_start_0
    const-string v7, "sendCallback"

    invoke-static {v7}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    .line 361
    sget-object v7, Lcom/com2us/module/push/Push;->pushCallback:Lcom/com2us/module/push/PushCallback;

    if-nez v7, :cond_1

    sget v7, Lcom/com2us/module/push/Push;->pushCallbackRef:I

    if-nez v7, :cond_1

    .line 362
    const-string v7, "sendCallback all null"

    invoke-static {v7}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 427
    .local v4, "receivedPush":Ljava/lang/String;
    :cond_0
    monitor-exit v8

    return-void

    .line 367
    .end local v4    # "receivedPush":Ljava/lang/String;
    :cond_1
    :try_start_1
    sget-object v7, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    invoke-virtual {v7}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->loadProperty()V

    .line 368
    sget-object v7, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const-string v9, "receivedPush"

    invoke-virtual {v7, v9}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 369
    .restart local v4    # "receivedPush":Ljava/lang/String;
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v9, "receivedPushIDs : "

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    .line 371
    if-eqz v4, :cond_0

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v9, 0x1

    if-lt v7, v9, :cond_0

    .line 373
    sget-object v7, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const-string v9, "receivedPush"

    const-string v10, ""

    invoke-virtual {v7, v9, v10}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 374
    sget-object v7, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const/4 v9, 0x0

    invoke-virtual {v7, v9}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->storeProperty(Ljava/lang/String;)V

    .line 376
    const/4 v3, -0x1

    .line 377
    .local v3, "pushID":I
    const/4 v5, -0x1

    .line 378
    .local v5, "remainPushCallback":I
    new-instance v6, Ljava/util/StringTokenizer;

    const-string v7, "|"

    invoke-direct {v6, v4, v7}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 380
    .local v6, "tokens":Ljava/util/StringTokenizer;
    :goto_0
    invoke-virtual {v6}, Ljava/util/StringTokenizer;->hasMoreElements()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result v7

    if-eqz v7, :cond_0

    .line 382
    :try_start_2
    invoke-virtual {v6}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 383
    invoke-virtual {v6}, Ljava/util/StringTokenizer;->countTokens()I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-result v5

    .line 391
    :goto_1
    :try_start_3
    sget-object v7, Lcom/com2us/module/push/Push;->pushCallback:Lcom/com2us/module/push/PushCallback;

    if-eqz v7, :cond_4

    .line 392
    const v7, 0x2dc6c0

    if-le v3, v7, :cond_2

    .line 393
    sget-object v7, Lcom/com2us/module/push/Push;->pushCallback:Lcom/com2us/module/push/PushCallback;

    const v9, 0x186a0

    rem-int v9, v3, v9

    invoke-interface {v7, v9, v5}, Lcom/com2us/module/push/PushCallback;->onReceivedLocalPush(II)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    .line 359
    .end local v3    # "pushID":I
    .end local v5    # "remainPushCallback":I
    .end local v6    # "tokens":Ljava/util/StringTokenizer;
    :catchall_0
    move-exception v7

    monitor-exit v8

    throw v7

    .line 384
    .restart local v3    # "pushID":I
    .restart local v5    # "remainPushCallback":I
    .restart local v6    # "tokens":Ljava/util/StringTokenizer;
    :catch_0
    move-exception v2

    .line 385
    .local v2, "e":Ljava/lang/Exception;
    :try_start_4
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 386
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v9, "Received PushID Error. : "

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    .line 387
    const/4 v3, -0x1

    .line 388
    const/4 v5, -0x1

    goto :goto_1

    .line 394
    .end local v2    # "e":Ljava/lang/Exception;
    :cond_2
    const v7, 0xf4240

    if-le v3, v7, :cond_3

    .line 395
    sget-object v7, Lcom/com2us/module/push/Push;->pushCallback:Lcom/com2us/module/push/PushCallback;

    const v9, 0x186a0

    rem-int v9, v3, v9

    invoke-interface {v7, v9, v5}, Lcom/com2us/module/push/PushCallback;->onReceivedGCMPush(II)V

    goto :goto_0

    .line 397
    :cond_3
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v9, "Received PushID Error. : "

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    goto :goto_0

    .line 400
    :cond_4
    sget v7, Lcom/com2us/module/push/Push;->pushCallbackRef:I

    if-eqz v7, :cond_6

    .line 401
    sget-object v7, Lcom/com2us/module/push/Push;->glView:Lcom/com2us/module/view/SurfaceViewWrapper;

    if-eqz v7, :cond_5

    .line 402
    move v0, v3

    .line 403
    .local v0, "cbPushID":I
    move v1, v5

    .line 404
    .local v1, "cbremainPushCallback":I
    sget-object v7, Lcom/com2us/module/push/Push;->glView:Lcom/com2us/module/view/SurfaceViewWrapper;

    new-instance v9, Lcom/com2us/module/push/Push$3;

    invoke-direct {v9, v0, v1}, Lcom/com2us/module/push/Push$3;-><init>(II)V

    invoke-virtual {v7, v9}, Lcom/com2us/module/view/SurfaceViewWrapper;->queueEvent(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 419
    .end local v0    # "cbPushID":I
    .end local v1    # "cbremainPushCallback":I
    :cond_5
    const-string v7, "SurfaceViewWrapper does not Exist."

    invoke-static {v7}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 422
    :cond_6
    const-string v7, "CallbackHandler does not Exist."

    invoke-static {v7}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto/16 :goto_0
.end method

.method protected static declared-synchronized sendToServer(ILjava/lang/String;)I
    .locals 25
    .param p0, "sendType"    # I
    .param p1, "regId"    # Ljava/lang/String;

    .prologue
    .line 555
    const-class v22, Lcom/com2us/module/push/Push;

    monitor-enter v22

    const/16 v18, 0x1

    .line 557
    .local v18, "ret":I
    :try_start_0
    const-string v20, ""

    .line 558
    .local v20, "verifyString":Ljava/lang/String;
    const-string v17, ""

    .line 559
    .local v17, "responseStr":Ljava/lang/String;
    const-string v3, ""

    .line 560
    .local v3, "URL":Ljava/lang/String;
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    .line 563
    .local v12, "jsonObject":Lorg/json/JSONObject;
    sget-object v21, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    const-string v23, "connectivity"

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/net/ConnectivityManager;

    .line 564
    .local v6, "connectivityManager":Landroid/net/ConnectivityManager;
    invoke-virtual {v6}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v14

    .line 565
    .local v14, "netInfo":Landroid/net/NetworkInfo;
    if-nez v14, :cond_0

    .line 566
    const-string v21, "Network Inactive"

    invoke-static/range {v21 .. v21}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 567
    const/16 v21, 0x1

    .line 781
    :goto_0
    monitor-exit v22

    return v21

    .line 572
    :cond_0
    :try_start_1
    const-string v21, "Network Active"

    invoke-static/range {v21 .. v21}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 576
    packed-switch p0, :pswitch_data_0

    .line 669
    :goto_1
    :try_start_2
    new-instance v9, Lorg/apache/http/params/BasicHttpParams;

    invoke-direct {v9}, Lorg/apache/http/params/BasicHttpParams;-><init>()V

    .line 670
    .local v9, "httpParameters":Lorg/apache/http/params/HttpParams;
    const/16 v21, 0x2710

    move/from16 v0, v21

    invoke-static {v9, v0}, Lorg/apache/http/params/HttpConnectionParams;->setConnectionTimeout(Lorg/apache/http/params/HttpParams;I)V

    .line 671
    const/16 v21, 0x2710

    move/from16 v0, v21

    invoke-static {v9, v0}, Lorg/apache/http/params/HttpConnectionParams;->setSoTimeout(Lorg/apache/http/params/HttpParams;I)V

    .line 673
    new-instance v5, Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-direct {v5, v9}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>(Lorg/apache/http/params/HttpParams;)V

    .line 674
    .local v5, "client":Lorg/apache/http/client/HttpClient;
    new-instance v10, Lorg/apache/http/client/methods/HttpPost;

    invoke-direct {v10, v3}, Lorg/apache/http/client/methods/HttpPost;-><init>(Ljava/lang/String;)V

    .line 675
    .local v10, "httpPost":Lorg/apache/http/client/methods/HttpPost;
    new-instance v8, Lorg/apache/http/entity/StringEntity;

    const-string v21, "UTF-8"

    move-object/from16 v0, v20

    move-object/from16 v1, v21

    invoke-direct {v8, v0, v1}, Lorg/apache/http/entity/StringEntity;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 676
    .local v8, "entity":Lorg/apache/http/entity/StringEntity;
    const-string v21, "Content-type"

    const-string v23, "text/html"

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v10, v0, v1}, Lorg/apache/http/client/methods/HttpPost;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 677
    invoke-virtual {v10, v8}, Lorg/apache/http/client/methods/HttpPost;->setEntity(Lorg/apache/http/HttpEntity;)V

    .line 679
    invoke-interface {v5, v10}, Lorg/apache/http/client/HttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object v15

    .line 680
    .local v15, "response":Lorg/apache/http/HttpResponse;
    invoke-interface {v15}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v16

    .line 682
    .local v16, "responseEntity":Lorg/apache/http/HttpEntity;
    invoke-static/range {v16 .. v16}, Lorg/apache/http/util/EntityUtils;->toString(Lorg/apache/http/HttpEntity;)Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_5
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-result-object v17

    .line 684
    packed-switch p0, :pswitch_data_1

    .line 780
    .end local v5    # "client":Lorg/apache/http/client/HttpClient;
    .end local v8    # "entity":Lorg/apache/http/entity/StringEntity;
    .end local v9    # "httpParameters":Lorg/apache/http/params/HttpParams;
    .end local v10    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .end local v15    # "response":Lorg/apache/http/HttpResponse;
    .end local v16    # "responseEntity":Lorg/apache/http/HttpEntity;
    :cond_1
    :goto_2
    :try_start_3
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v23, "responseStr : "

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v21

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move/from16 v21, v18

    .line 781
    goto :goto_0

    .line 579
    :pswitch_0
    :try_start_4
    sget-boolean v21, Lcom/com2us/module/push/PushConfig;->isUseTestServer:Z

    if-eqz v21, :cond_2

    .line 580
    const-string v3, "http://sdev.com2us.net/common/gcm/sender.c2s"

    .line 581
    const-string v21, "appid"

    sget-object v23, Lcom/com2us/module/push/Push;->appid:Ljava/lang/String;

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 587
    :goto_3
    invoke-virtual {v12}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v20

    .line 589
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v23, "sender verifyString : "

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v21

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto/16 :goto_1

    .line 590
    :catch_0
    move-exception v7

    .line 591
    .local v7, "e":Ljava/lang/Exception;
    :try_start_5
    invoke-virtual {v7}, Ljava/lang/Exception;->printStackTrace()V

    .line 592
    const-string v21, "sender create json data Failed"

    invoke-static/range {v21 .. v21}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 593
    const/16 v21, 0x1

    goto/16 :goto_0

    .line 583
    .end local v7    # "e":Ljava/lang/Exception;
    :cond_2
    :try_start_6
    const-string v3, "http://s.com2us.net/common/gcm/sender.c2s"

    .line 584
    const-string v21, "appid"

    sget-object v23, Lcom/com2us/module/push/Push;->appid:Ljava/lang/String;

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_3

    .line 555
    .end local v3    # "URL":Ljava/lang/String;
    .end local v6    # "connectivityManager":Landroid/net/ConnectivityManager;
    .end local v12    # "jsonObject":Lorg/json/JSONObject;
    .end local v14    # "netInfo":Landroid/net/NetworkInfo;
    .end local v17    # "responseStr":Ljava/lang/String;
    .end local v20    # "verifyString":Ljava/lang/String;
    :catchall_0
    move-exception v21

    monitor-exit v22

    throw v21

    .line 600
    .restart local v3    # "URL":Ljava/lang/String;
    .restart local v6    # "connectivityManager":Landroid/net/ConnectivityManager;
    .restart local v12    # "jsonObject":Lorg/json/JSONObject;
    .restart local v14    # "netInfo":Landroid/net/NetworkInfo;
    .restart local v17    # "responseStr":Ljava/lang/String;
    .restart local v20    # "verifyString":Ljava/lang/String;
    :pswitch_1
    :try_start_7
    const-string v4, ""
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 602
    .local v4, "appversion":Ljava/lang/String;
    :try_start_8
    sget-object v21, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-virtual/range {v21 .. v21}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v21

    sget-object v23, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-virtual/range {v23 .. v23}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v23

    const/16 v24, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    move/from16 v2, v24

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v11

    .line 603
    .local v11, "i":Landroid/content/pm/PackageInfo;
    iget-object v4, v11, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_8
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_8 .. :try_end_8} :catch_2
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 608
    .end local v11    # "i":Landroid/content/pm/PackageInfo;
    :goto_4
    :try_start_9
    sget-boolean v21, Lcom/com2us/module/push/PushConfig;->isUseTestServer:Z

    if-eqz v21, :cond_4

    .line 609
    const-string v3, "http://sdev.com2us.net/common/gcm/register.c2s"

    .line 610
    const-string v21, "appid"

    sget-object v23, Lcom/com2us/module/push/Push;->appid:Ljava/lang/String;

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 615
    :goto_5
    const-string v21, "udid"

    sget-object v23, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-static/range {v23 .. v23}, Lcom/com2us/module/push/PushConfig;->getUDID(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object v23

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 616
    sget-object v21, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-static/range {v21 .. v21}, Lcom/com2us/module/push/PushConfig;->GetMACAddress(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v13

    .line 617
    .local v13, "mac":Ljava/lang/String;
    if-eqz v13, :cond_3

    const-string v21, "mac"

    move-object/from16 v0, v21

    invoke-virtual {v12, v0, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 618
    :cond_3
    const-string v21, "androidid"

    sget-object v23, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-virtual/range {v23 .. v23}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v23

    const-string v24, "android_id"

    invoke-static/range {v23 .. v24}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 619
    const-string v21, "registration_id"

    move-object/from16 v0, v21

    move-object/from16 v1, p1

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 620
    const-string v21, "language"

    sget-object v23, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-virtual/range {v23 .. v23}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v23

    invoke-virtual/range {v23 .. v23}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v23

    move-object/from16 v0, v23

    iget-object v0, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    move-object/from16 v23, v0

    invoke-virtual/range {v23 .. v23}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v23

    invoke-virtual/range {v23 .. v23}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v23

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 621
    const-string v21, "country"

    sget-object v23, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-virtual/range {v23 .. v23}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v23

    invoke-virtual/range {v23 .. v23}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v23

    move-object/from16 v0, v23

    iget-object v0, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    move-object/from16 v23, v0

    invoke-virtual/range {v23 .. v23}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v23

    invoke-virtual/range {v23 .. v23}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v23

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 622
    const-string v21, "device"

    sget-object v23, Landroid/os/Build;->MODEL:Ljava/lang/String;

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 623
    const-string v21, "libver"

    const-string v23, "2.0.1"

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 624
    const-string v21, "appver"

    move-object/from16 v0, v21

    invoke-virtual {v12, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 626
    invoke-virtual {v12}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v20

    .line 628
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v23, "register verifyString : "

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v21

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_1
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    goto/16 :goto_1

    .line 629
    .end local v4    # "appversion":Ljava/lang/String;
    .end local v13    # "mac":Ljava/lang/String;
    :catch_1
    move-exception v7

    .line 630
    .restart local v7    # "e":Ljava/lang/Exception;
    :try_start_a
    invoke-virtual {v7}, Ljava/lang/Exception;->printStackTrace()V

    .line 631
    const-string v21, "register create json data Failed"

    invoke-static/range {v21 .. v21}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 632
    const/16 v21, 0x1

    goto/16 :goto_0

    .line 604
    .end local v7    # "e":Ljava/lang/Exception;
    .restart local v4    # "appversion":Ljava/lang/String;
    :catch_2
    move-exception v7

    .line 605
    .local v7, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :try_start_b
    invoke-virtual {v7}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    goto/16 :goto_4

    .line 612
    .end local v7    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :cond_4
    const-string v3, "https://s.com2us.net/common/gcm/register.c2s"

    .line 613
    const-string v21, "appid"

    sget-object v23, Lcom/com2us/module/push/Push;->appid:Ljava/lang/String;

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_1
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    goto/16 :goto_5

    .line 638
    .end local v4    # "appversion":Ljava/lang/String;
    :pswitch_2
    :try_start_c
    sget-boolean v21, Lcom/com2us/module/push/PushConfig;->isUseTestServer:Z

    if-eqz v21, :cond_6

    .line 639
    const-string v3, "http://sdev.com2us.net/common/gcm/unregister.c2s"

    .line 640
    const-string v21, "appid"

    sget-object v23, Lcom/com2us/module/push/Push;->appid:Ljava/lang/String;

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 645
    :goto_6
    const-string v21, "udid"

    sget-object v23, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-static/range {v23 .. v23}, Lcom/com2us/module/push/PushConfig;->getUDID(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object v23

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 646
    sget-object v21, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-static/range {v21 .. v21}, Lcom/com2us/module/push/PushConfig;->GetMACAddress(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v13

    .line 647
    .restart local v13    # "mac":Ljava/lang/String;
    if-eqz v13, :cond_5

    const-string v21, "mac"

    move-object/from16 v0, v21

    invoke-virtual {v12, v0, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 648
    :cond_5
    const-string v21, "androidid"

    sget-object v23, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-virtual/range {v23 .. v23}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v23

    const-string v24, "android_id"

    invoke-static/range {v23 .. v24}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 649
    const-string v21, "registration_id"

    move-object/from16 v0, v21

    move-object/from16 v1, p1

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 650
    const-string v21, "libver"

    const-string v23, "2.0.1"

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 652
    invoke-virtual {v12}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v20

    .line 654
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v23, "unregister verifyString : "

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v21

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_3
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    goto/16 :goto_1

    .line 655
    .end local v13    # "mac":Ljava/lang/String;
    :catch_3
    move-exception v7

    .line 656
    .local v7, "e":Ljava/lang/Exception;
    :try_start_d
    invoke-virtual {v7}, Ljava/lang/Exception;->printStackTrace()V

    .line 657
    const-string v21, "unregister create json data Failed"

    invoke-static/range {v21 .. v21}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    .line 658
    const/16 v21, 0x1

    goto/16 :goto_0

    .line 642
    .end local v7    # "e":Ljava/lang/Exception;
    :cond_6
    :try_start_e
    const-string v3, "https://s.com2us.net/common/gcm/unregister.c2s"

    .line 643
    const-string v21, "appid"

    sget-object v23, Lcom/com2us/module/push/Push;->appid:Ljava/lang/String;

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_3
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    goto/16 :goto_6

    .line 687
    .restart local v5    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v8    # "entity":Lorg/apache/http/entity/StringEntity;
    .restart local v9    # "httpParameters":Lorg/apache/http/params/HttpParams;
    .restart local v10    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .restart local v15    # "response":Lorg/apache/http/HttpResponse;
    .restart local v16    # "responseEntity":Lorg/apache/http/HttpEntity;
    :pswitch_3
    if-nez v17, :cond_7

    :try_start_f
    const-string v21, ""

    move-object/from16 v0, v21

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-nez v21, :cond_1

    .line 688
    :cond_7
    new-instance v19, Lorg/json/JSONObject;

    move-object/from16 v0, v19

    move-object/from16 v1, v17

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 689
    .local v19, "toBeSenderParsed":Lorg/json/JSONObject;
    const-string v21, "sender"

    move-object/from16 v0, v19

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    if-eqz v21, :cond_8

    const-string v21, "sender"

    move-object/from16 v0, v19

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    :goto_7
    sput-object v21, Lcom/com2us/module/push/Push;->senderID:Ljava/lang/String;

    .line 690
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v23, "senderAccount : "

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v23, Lcom/com2us/module/push/Push;->senderID:Ljava/lang/String;

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_4
    .catchall {:try_start_f .. :try_end_f} :catchall_0

    goto/16 :goto_2

    .line 710
    .end local v19    # "toBeSenderParsed":Lorg/json/JSONObject;
    :catch_4
    move-exception v7

    .line 711
    .restart local v7    # "e":Ljava/lang/Exception;
    :try_start_10
    invoke-virtual {v7}, Ljava/lang/Exception;->printStackTrace()V

    .line 712
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v23, "senderAccount : "

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v23, Lcom/com2us/module/push/Push;->senderID:Ljava/lang/String;

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_5
    .catchall {:try_start_10 .. :try_end_10} :catchall_0

    goto/16 :goto_2

    .line 776
    .end local v5    # "client":Lorg/apache/http/client/HttpClient;
    .end local v7    # "e":Ljava/lang/Exception;
    .end local v8    # "entity":Lorg/apache/http/entity/StringEntity;
    .end local v9    # "httpParameters":Lorg/apache/http/params/HttpParams;
    .end local v10    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .end local v15    # "response":Lorg/apache/http/HttpResponse;
    .end local v16    # "responseEntity":Lorg/apache/http/HttpEntity;
    :catch_5
    move-exception v7

    .line 777
    .restart local v7    # "e":Ljava/lang/Exception;
    :try_start_11
    invoke-virtual {v7}, Ljava/lang/Exception;->printStackTrace()V

    .line 778
    new-instance v21, Ljava/lang/StringBuilder;

    invoke-static/range {p0 .. p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v23

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v23, " Send To Failed"

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_0

    goto/16 :goto_2

    .line 689
    .end local v7    # "e":Ljava/lang/Exception;
    .restart local v5    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v8    # "entity":Lorg/apache/http/entity/StringEntity;
    .restart local v9    # "httpParameters":Lorg/apache/http/params/HttpParams;
    .restart local v10    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .restart local v15    # "response":Lorg/apache/http/HttpResponse;
    .restart local v16    # "responseEntity":Lorg/apache/http/HttpEntity;
    .restart local v19    # "toBeSenderParsed":Lorg/json/JSONObject;
    :cond_8
    :try_start_12
    sget-object v21, Lcom/com2us/module/push/Push;->senderID:Ljava/lang/String;
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_4
    .catchall {:try_start_12 .. :try_end_12} :catchall_0

    goto :goto_7

    .line 718
    .end local v19    # "toBeSenderParsed":Lorg/json/JSONObject;
    :pswitch_4
    if-nez v17, :cond_9

    :try_start_13
    const-string v21, ""

    move-object/from16 v0, v21

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-nez v21, :cond_b

    .line 719
    :cond_9
    const/16 v21, 0x0

    const/16 v23, 0x2

    move-object/from16 v0, v17

    move/from16 v1, v21

    move/from16 v2, v23

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v21

    const-string v23, "OK"

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_a

    .line 720
    const/16 v18, 0x0

    .line 721
    packed-switch p0, :pswitch_data_2

    .line 727
    :goto_8
    new-instance v21, Ljava/lang/StringBuilder;

    .line 728
    invoke-static/range {p0 .. p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v23

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v23, " Send To Server OK : "

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    move-object/from16 v0, v21

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_6
    .catchall {:try_start_13 .. :try_end_13} :catchall_0

    goto/16 :goto_2

    .line 758
    :catch_6
    move-exception v7

    .line 759
    .restart local v7    # "e":Ljava/lang/Exception;
    :try_start_14
    invoke-virtual {v7}, Ljava/lang/Exception;->printStackTrace()V

    .line 760
    sget-object v21, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    const/16 v23, 0x0

    move-object/from16 v0, v21

    move/from16 v1, v23

    invoke-static {v0, v1}, Lcom/google/android/gcm/GCMRegistrar;->setRegisteredOnServer(Landroid/content/Context;Z)V

    .line 761
    new-instance v21, Ljava/lang/StringBuilder;

    invoke-static/range {p0 .. p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v23

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v23, " Send To Failed : "

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    move-object/from16 v0, v21

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_5
    .catchall {:try_start_14 .. :try_end_14} :catchall_0

    .line 768
    const/16 v18, 0x1

    .line 770
    goto/16 :goto_2

    .line 723
    .end local v7    # "e":Ljava/lang/Exception;
    :pswitch_5
    :try_start_15
    sget-object v21, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    const/16 v23, 0x1

    move-object/from16 v0, v21

    move/from16 v1, v23

    invoke-static {v0, v1}, Lcom/google/android/gcm/GCMRegistrar;->setRegisteredOnServer(Landroid/content/Context;Z)V

    goto :goto_8

    .line 737
    :cond_a
    sget-object v21, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    const/16 v23, 0x0

    move-object/from16 v0, v21

    move/from16 v1, v23

    invoke-static {v0, v1}, Lcom/google/android/gcm/GCMRegistrar;->setRegisteredOnServer(Landroid/content/Context;Z)V

    .line 738
    new-instance v21, Ljava/lang/StringBuilder;

    invoke-static/range {p0 .. p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v23

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v23, " Send To Failed : "

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    move-object/from16 v0, v21

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    .line 745
    const/16 v18, 0x1

    goto/16 :goto_2

    .line 748
    :cond_b
    sget-object v21, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    const/16 v23, 0x0

    move-object/from16 v0, v21

    move/from16 v1, v23

    invoke-static {v0, v1}, Lcom/google/android/gcm/GCMRegistrar;->setRegisteredOnServer(Landroid/content/Context;Z)V

    .line 749
    new-instance v21, Ljava/lang/StringBuilder;

    invoke-static/range {p0 .. p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v23

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v23, " Send To Failed : "

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    move-object/from16 v0, v21

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_6
    .catchall {:try_start_15 .. :try_end_15} :catchall_0

    .line 756
    const/16 v18, 0x1

    goto/16 :goto_2

    .line 576
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch

    .line 684
    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_3
        :pswitch_4
        :pswitch_4
    .end packed-switch

    .line 721
    :pswitch_data_2
    .packed-switch 0x1
        :pswitch_5
    .end packed-switch
.end method

.method private setUseTestServer(Z)V
    .locals 3
    .param p1, "useTestServer"    # Z

    .prologue
    .line 179
    sput-boolean p1, Lcom/com2us/module/push/PushConfig;->isUseTestServer:Z

    .line 180
    sget-object v1, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const-string v2, "isUseTestServer"

    if-eqz p1, :cond_1

    const-string v0, "true"

    :goto_0
    invoke-virtual {v1, v2, v0}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    sget-object v0, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->storeProperty(Ljava/lang/String;)V

    .line 182
    sget-boolean v0, Lcom/com2us/module/push/PushConfig;->isUseTestServer:Z

    if-eqz v0, :cond_0

    .line 183
    sget-object v0, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/module/push/Push$2;

    invoke-direct {v1, p0}, Lcom/com2us/module/push/Push$2;-><init>(Lcom/com2us/module/push/Push;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 190
    :cond_0
    return-void

    .line 180
    :cond_1
    const-string v0, "false"

    goto :goto_0
.end method

.method private static declared-synchronized unRegistrationAccount()I
    .locals 2

    .prologue
    .line 464
    const-class v1, Lcom/com2us/module/push/Push;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/google/android/gcm/GCMRegistrar;->checkDevice(Landroid/content/Context;)V

    .line 465
    sget-object v0, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/google/android/gcm/GCMRegistrar;->checkManifest(Landroid/content/Context;)V

    .line 466
    sget-object v0, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/google/android/gcm/GCMRegistrar;->unregister(Landroid/content/Context;)V

    .line 476
    sget v0, Lcom/com2us/module/push/Push;->isPush:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    return v0

    .line 464
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method


# virtual methods
.method public destroy()V
    .locals 1

    .prologue
    .line 806
    sget-object v0, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/google/android/gcm/GCMRegistrar;->onDestroy(Landroid/content/Context;)V

    .line 807
    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 786
    const-string v0, "Push"

    return-object v0
.end method

.method public getPermission()[Ljava/lang/String;
    .locals 4

    .prologue
    .line 811
    const/4 v1, 0x5

    new-array v0, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 812
    new-instance v2, Ljava/lang/StringBuilder;

    sget-object v3, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, ".permission.C2D_MESSAGE"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    .line 813
    const-string v2, "com.google.android.c2dm.permission.RECEIVE"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    .line 814
    const-string v2, "android.permission.GET_TASKS"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    .line 815
    const-string v2, "android.permission.VIBRATE"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    .line 816
    const-string v2, "android.permission.READ_PHONE_STATE"

    aput-object v2, v0, v1

    .line 818
    .local v0, "inappPermission":[Ljava/lang/String;
    return-object v0
.end method

.method public getPush()I
    .locals 1

    .prologue
    .line 248
    sget v0, Lcom/com2us/module/push/Push;->isPush:I

    return v0
.end method

.method public getSound()I
    .locals 1

    .prologue
    .line 253
    sget v0, Lcom/com2us/module/push/Push;->isSound:I

    return v0
.end method

.method public getVersion()Ljava/lang/String;
    .locals 1

    .prologue
    .line 174
    const-string v0, "2.0.1"

    return-object v0
.end method

.method public getVib()I
    .locals 1

    .prologue
    .line 258
    sget v0, Lcom/com2us/module/push/Push;->isVib:I

    return v0
.end method

.method public declared-synchronized registerCallbackHandler(I)V
    .locals 1
    .param p1, "_pushCallbackRef"    # I

    .prologue
    .line 309
    monitor-enter p0

    :try_start_0
    const-string v0, "registerCallbackHandler"

    invoke-static {v0}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    .line 311
    sget-boolean v0, Lcom/com2us/module/push/Push;->isInitialized:Z

    if-nez v0, :cond_0

    .line 312
    const-string v0, "is not initialized"

    invoke-static {v0}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 320
    :goto_0
    monitor-exit p0

    return-void

    .line 316
    :cond_0
    const/4 v0, 0x0

    :try_start_1
    sput-object v0, Lcom/com2us/module/push/Push;->pushCallback:Lcom/com2us/module/push/PushCallback;

    .line 317
    sput p1, Lcom/com2us/module/push/Push;->pushCallbackRef:I

    .line 319
    invoke-static {}, Lcom/com2us/module/push/Push;->sendCallback()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 309
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized registerCallbackHandler(Lcom/com2us/module/push/PushCallback;)V
    .locals 1
    .param p1, "_pushCallback"    # Lcom/com2us/module/push/PushCallback;

    .prologue
    .line 324
    monitor-enter p0

    :try_start_0
    const-string v0, "registerCallbackHandler"

    invoke-static {v0}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    .line 326
    sget-boolean v0, Lcom/com2us/module/push/Push;->isInitialized:Z

    if-nez v0, :cond_0

    .line 327
    const-string v0, "is not initialized"

    invoke-static {v0}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 335
    :goto_0
    monitor-exit p0

    return-void

    .line 331
    :cond_0
    :try_start_1
    sput-object p1, Lcom/com2us/module/push/Push;->pushCallback:Lcom/com2us/module/push/PushCallback;

    .line 332
    const/4 v0, 0x0

    sput v0, Lcom/com2us/module/push/Push;->pushCallbackRef:I

    .line 334
    invoke-static {}, Lcom/com2us/module/push/Push;->sendCallback()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 324
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized registerLocalpush(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 12
    .param p1, "pushID"    # I
    .param p2, "title"    # Ljava/lang/String;
    .param p3, "msg"    # Ljava/lang/String;
    .param p4, "ticker"    # Ljava/lang/String;
    .param p5, "type"    # Ljava/lang/String;
    .param p6, "icon"    # Ljava/lang/String;
    .param p7, "sound"    # Ljava/lang/String;
    .param p8, "active"    # Ljava/lang/String;
    .param p9, "after"    # J

    .prologue
    .line 262
    monitor-enter p0

    const/4 v11, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-wide/from16 v9, p9

    :try_start_0
    invoke-virtual/range {v0 .. v11}, Lcom/com2us/module/push/Push;->registerLocalpush(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 263
    monitor-exit p0

    return-void

    .line 262
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized registerLocalpush(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V
    .locals 22
    .param p1, "pushID"    # I
    .param p2, "title"    # Ljava/lang/String;
    .param p3, "msg"    # Ljava/lang/String;
    .param p4, "ticker"    # Ljava/lang/String;
    .param p5, "type"    # Ljava/lang/String;
    .param p6, "icon"    # Ljava/lang/String;
    .param p7, "sound"    # Ljava/lang/String;
    .param p8, "active"    # Ljava/lang/String;
    .param p9, "after"    # J
    .param p11, "broadcastAction"    # Ljava/lang/String;

    .prologue
    .line 265
    monitor-enter p0

    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "registerLocalpush start : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v0, p1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    .line 266
    sget v2, Lcom/com2us/module/push/Push;->isPush:I

    if-eqz v2, :cond_0

    sget v2, Lcom/com2us/module/push/Push;->isPush:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1

    .line 283
    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    .line 268
    :cond_1
    :try_start_1
    new-instance v19, Landroid/content/Intent;

    sget-object v2, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-class v3, Lcom/com2us/module/push/LocalPushReceiver;

    move-object/from16 v0, v19

    invoke-direct {v0, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 270
    .local v19, "localpushIntent":Landroid/content/Intent;
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    .line 271
    .local v12, "elapsedRealtime":J
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    .line 272
    .local v14, "savedCurrentTime":J
    const-wide/16 v2, 0x3e8

    mul-long v16, p9, v2

    .line 274
    .local v16, "triggerAtTime":J
    invoke-static/range {p1 .. p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x2dc6c0

    add-int v3, v3, p1

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    sget-object v3, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v11

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move-object/from16 v18, p11

    invoke-static/range {v2 .. v18}, Lcom/com2us/module/push/PushResourceHandler;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJJLjava/lang/String;)V

    .line 275
    const v2, 0x2dc6c0

    add-int v2, v2, p1

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, v19

    invoke-static {v0, v2}, Lcom/com2us/module/push/PushResourceHandler;->putIntentExtra(Landroid/content/Intent;Ljava/lang/String;)V

    .line 276
    sget-object v2, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-static {v2}, Lcom/com2us/module/push/PushResourceHandler;->save(Landroid/content/Context;)V

    .line 278
    sget-object v2, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x2dc6c0

    add-int v3, v3, p1

    const/high16 v4, 0x8000000

    move-object/from16 v0, v19

    invoke-static {v2, v3, v0, v4}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v21

    .line 280
    .local v21, "operation":Landroid/app/PendingIntent;
    sget-object v2, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "alarm"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v20

    check-cast v20, Landroid/app/AlarmManager;

    .line 282
    .local v20, "manager":Landroid/app/AlarmManager;
    const/4 v2, 0x2

    add-long v3, v12, v16

    move-object/from16 v0, v20

    move-object/from16 v1, v21

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto/16 :goto_0

    .line 265
    .end local v12    # "elapsedRealtime":J
    .end local v14    # "savedCurrentTime":J
    .end local v16    # "triggerAtTime":J
    .end local v19    # "localpushIntent":Landroid/content/Intent;
    .end local v20    # "manager":Landroid/app/AlarmManager;
    .end local v21    # "operation":Landroid/app/PendingIntent;
    :catchall_0
    move-exception v2

    monitor-exit p0

    throw v2
.end method

.method public setAppIdForIdentity(Ljava/lang/String;)V
    .locals 3
    .param p1, "_appid"    # Ljava/lang/String;

    .prologue
    .line 799
    sput-object p1, Lcom/com2us/module/push/Push;->appid:Ljava/lang/String;

    .line 800
    sget-object v0, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const-string v1, "appid"

    sget-object v2, Lcom/com2us/module/push/Push;->appid:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 801
    sget-object v0, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->storeProperty(Ljava/lang/String;)V

    .line 802
    return-void
.end method

.method public setLogged(Z)V
    .locals 3
    .param p1, "b"    # Z

    .prologue
    .line 791
    sput-boolean p1, Lcom/com2us/module/push/PushConfig;->LOG:Z

    .line 792
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Push Module Version : v"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/com2us/module/push/Push;->getVersion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    .line 793
    sget-object v0, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const-string v1, "log"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 794
    sget-object v0, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->storeProperty(Ljava/lang/String;)V

    .line 795
    return-void
.end method

.method public declared-synchronized setOperationOnRunning(Z)V
    .locals 3
    .param p1, "b"    # Z

    .prologue
    .line 352
    monitor-enter p0

    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setOperationOnRunning : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    .line 353
    sget-object v1, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const-string v2, "isOperation"

    if-eqz p1, :cond_0

    const-string v0, "true"

    :goto_0
    invoke-virtual {v1, v2, v0}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 354
    sget-object v0, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->storeProperty(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 355
    monitor-exit p0

    return-void

    .line 353
    :cond_0
    :try_start_1
    const-string v0, "false"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 352
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized setPush(I)V
    .locals 3
    .param p1, "push"    # I

    .prologue
    const/4 v1, 0x1

    .line 194
    monitor-enter p0

    packed-switch p1, :pswitch_data_0

    .line 222
    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    .line 196
    :pswitch_0
    :try_start_0
    const-string v0, "DEFAULT_FALSE"

    invoke-static {v0}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    .line 197
    sget v0, Lcom/com2us/module/push/Push;->isPush:I

    if-le v0, v1, :cond_1

    sget v0, Lcom/com2us/module/push/Push;->isPush:I

    :goto_1
    sput v0, Lcom/com2us/module/push/Push;->isPush:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 194
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 197
    :cond_1
    :try_start_1
    invoke-static {}, Lcom/com2us/module/push/Push;->unRegistrationAccount()I

    move-result v0

    goto :goto_1

    .line 200
    :pswitch_1
    const-string v0, "DEFAULT_TRUE"

    invoke-static {v0}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    .line 201
    sget v0, Lcom/com2us/module/push/Push;->isPush:I

    if-le v0, v1, :cond_2

    sget v0, Lcom/com2us/module/push/Push;->isPush:I

    :goto_2
    sput v0, Lcom/com2us/module/push/Push;->isPush:I

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/com2us/module/push/Push;->registrationAccount()I

    move-result v0

    goto :goto_2

    .line 204
    :pswitch_2
    const-string v0, "USER_FALSE"

    invoke-static {v0}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    .line 205
    sget v0, Lcom/com2us/module/push/Push;->isPush:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 206
    sput p1, Lcom/com2us/module/push/Push;->isPush:I

    .line 207
    sget-object v0, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const-string v1, "isPush"

    sget v2, Lcom/com2us/module/push/Push;->isPush:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 208
    sget-object v0, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->storeProperty(Ljava/lang/String;)V

    .line 209
    invoke-static {}, Lcom/com2us/module/push/Push;->unRegistrationAccount()I

    goto :goto_0

    .line 212
    :pswitch_3
    const-string v0, "USER_TRUE"

    invoke-static {v0}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    .line 214
    sput p1, Lcom/com2us/module/push/Push;->isPush:I

    .line 215
    sget-object v0, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const-string v1, "isPush"

    sget v2, Lcom/com2us/module/push/Push;->isPush:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 216
    sget-object v0, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->storeProperty(Ljava/lang/String;)V

    .line 217
    invoke-static {}, Lcom/com2us/module/push/Push;->registrationAccount()I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 194
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method public declared-synchronized setSound(I)V
    .locals 3
    .param p1, "sound"    # I

    .prologue
    const/4 v1, 0x1

    .line 226
    monitor-enter p0

    if-le p1, v1, :cond_0

    .line 227
    :try_start_0
    sput p1, Lcom/com2us/module/push/Push;->isSound:I

    .line 228
    sget-object v0, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const-string v1, "isSound"

    sget v2, Lcom/com2us/module/push/Push;->isSound:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 229
    sget-object v0, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->storeProperty(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 233
    .end local p1    # "sound":I
    :goto_0
    monitor-exit p0

    return-void

    .line 231
    .restart local p1    # "sound":I
    :cond_0
    :try_start_1
    sget v0, Lcom/com2us/module/push/Push;->isSound:I

    if-le v0, v1, :cond_1

    sget p1, Lcom/com2us/module/push/Push;->isSound:I

    .end local p1    # "sound":I
    :cond_1
    sput p1, Lcom/com2us/module/push/Push;->isSound:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 226
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized setVib(I)V
    .locals 3
    .param p1, "vib"    # I

    .prologue
    const/4 v1, 0x1

    .line 237
    monitor-enter p0

    if-le p1, v1, :cond_0

    .line 238
    :try_start_0
    sput p1, Lcom/com2us/module/push/Push;->isVib:I

    .line 239
    sget-object v0, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const-string v1, "isVib"

    sget v2, Lcom/com2us/module/push/Push;->isVib:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 240
    sget-object v0, Lcom/com2us/module/push/Push;->propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/com2us/module/push/PushConfig$PropertyUtil;->storeProperty(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 244
    .end local p1    # "vib":I
    :goto_0
    monitor-exit p0

    return-void

    .line 242
    .restart local p1    # "vib":I
    :cond_0
    :try_start_1
    sget v0, Lcom/com2us/module/push/Push;->isVib:I

    if-le v0, v1, :cond_1

    sget p1, Lcom/com2us/module/push/Push;->isVib:I

    .end local p1    # "vib":I
    :cond_1
    sput p1, Lcom/com2us/module/push/Push;->isVib:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 237
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized unRegisterCallbackHandler()V
    .locals 1

    .prologue
    .line 339
    monitor-enter p0

    :try_start_0
    const-string v0, "unRegisterCallbackHandler"

    invoke-static {v0}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    .line 341
    sget-boolean v0, Lcom/com2us/module/push/Push;->isInitialized:Z

    if-nez v0, :cond_0

    .line 342
    const-string v0, "is not initialized"

    invoke-static {v0}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 348
    :goto_0
    monitor-exit p0

    return-void

    .line 346
    :cond_0
    const/4 v0, 0x0

    :try_start_1
    sput-object v0, Lcom/com2us/module/push/Push;->pushCallback:Lcom/com2us/module/push/PushCallback;

    .line 347
    const/4 v0, 0x0

    sput v0, Lcom/com2us/module/push/Push;->pushCallbackRef:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 339
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized unRegisterLocalpush(I)V
    .locals 7
    .param p1, "pushID"    # I

    .prologue
    const v6, 0x2dc6c0

    .line 295
    monitor-enter p0

    :try_start_0
    const-string v3, "unRegisterLocalpush start"

    invoke-static {v3}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    .line 296
    new-instance v2, Landroid/content/Intent;

    sget-object v3, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const-class v4, Lcom/com2us/module/push/LocalPushReceiver;

    invoke-direct {v2, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 297
    .local v2, "unRegiPushIntent":Landroid/content/Intent;
    sget-object v3, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    add-int v4, p1, v6

    const/high16 v5, 0x8000000

    invoke-static {v3, v4, v2, v5}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 299
    .local v1, "operation":Landroid/app/PendingIntent;
    sget-object v3, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    const-string v4, "alarm"

    invoke-virtual {v3, v4}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 301
    .local v0, "manager":Landroid/app/AlarmManager;
    add-int v3, p1, v6

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/com2us/module/push/PushResourceHandler;->remove(Ljava/lang/String;)V

    .line 302
    sget-object v3, Lcom/com2us/module/push/Push;->activity:Landroid/app/Activity;

    invoke-static {v3}, Lcom/com2us/module/push/PushResourceHandler;->save(Landroid/content/Context;)V

    .line 304
    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 305
    monitor-exit p0

    return-void

    .line 295
    .end local v0    # "manager":Landroid/app/AlarmManager;
    .end local v1    # "operation":Landroid/app/PendingIntent;
    .end local v2    # "unRegiPushIntent":Landroid/content/Intent;
    :catchall_0
    move-exception v3

    monitor-exit p0

    throw v3
.end method
