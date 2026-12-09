.class public Lcom/com2us/hub/internal/CSHubInternal;
.super Ljava/lang/Object;


# static fields
.field private static a:Lcom/com2us/hub/internal/CSHubInternal; = null

.field private static final a:Ljava/lang/String; = "CSHubInternal"


# instance fields
.field private a:Landroid/app/Activity;

.field private a:Landroid/os/Handler;

.field a:Lcom/com2us/hub/api/CSHubDelegate;

.field a:Lcom/com2us/hub/api/CSHubSettings;

.field private a:Lcom/com2us/hub/api/resource/CurrentUser;

.field private a:[B

.field private b:Ljava/lang/String;

.field public rosemary:Lcom/com2us/hub/rosemary/Rosemary;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput-object v0, Lcom/com2us/hub/internal/CSHubInternal;->a:Lcom/com2us/hub/internal/CSHubInternal;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lcom/com2us/hub/api/CSHubSettings;)V
    .locals 8

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:Landroid/app/Activity;

    iput-object v0, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    iput-object v0, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:Lcom/com2us/hub/api/CSHubSettings;

    iput-object v0, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:Lcom/com2us/hub/api/CSHubDelegate;

    iput-object v0, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:Landroid/os/Handler;

    iput-object v0, p0, Lcom/com2us/hub/internal/CSHubInternal;->rosemary:Lcom/com2us/hub/rosemary/Rosemary;

    iput-object p1, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:Lcom/com2us/hub/api/CSHubSettings;

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/internal/a;

    invoke-direct {v1, p0}, Lcom/com2us/hub/internal/a;-><init>(Lcom/com2us/hub/internal/CSHubInternal;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    new-instance v0, Lcom/com2us/hub/rosemary/Rosemary;

    iget-object v1, p2, Lcom/com2us/hub/api/CSHubSettings;->gameIndex:Ljava/lang/String;

    iget-object v2, p2, Lcom/com2us/hub/api/CSHubSettings;->appid:Ljava/lang/String;

    iget-object v3, p2, Lcom/com2us/hub/api/CSHubSettings;->platform:Ljava/lang/String;

    iget-object v4, p2, Lcom/com2us/hub/api/CSHubSettings;->device:Ljava/lang/String;

    iget-object v5, p2, Lcom/com2us/hub/api/CSHubSettings;->apiDefaultVersion:Ljava/lang/String;

    iget-object v6, p2, Lcom/com2us/hub/api/CSHubSettings;->apiParticularVersion:Ljava/util/HashMap;

    iget-object v7, p2, Lcom/com2us/hub/api/CSHubSettings;->apiCountryCode:Ljava/lang/String;

    invoke-direct/range {v0 .. v7}, Lcom/com2us/hub/rosemary/Rosemary;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/com2us/hub/internal/CSHubInternal;->rosemary:Lcom/com2us/hub/rosemary/Rosemary;

    return-void
.end method

.method private a()Lcom/com2us/hub/api/resource/CurrentUser;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method private static a()Ljava/lang/String;
    .locals 1

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    return-object v0
.end method

.method private a(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "android_id"

    invoke-static {v0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, ""

    if-eq v0, v1, :cond_0

    const-string v1, "null"

    if-eq v0, v1, :cond_0

    const-string v1, "9774d56d682e549c"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const-string v0, "phone"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    :cond_1
    if-eqz v0, :cond_2

    const-string v1, ""

    if-eq v0, v1, :cond_2

    const-string v1, "null"

    if-eq v0, v1, :cond_2

    const-string v1, "9774d56d682e549c"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    invoke-virtual {p0}, Lcom/com2us/hub/internal/CSHubInternal;->getMACBase64()Ljava/lang/String;

    move-result-object v0

    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "android-id-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/internal/CSHubInternal;Landroid/os/Handler;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:Landroid/os/Handler;

    return-void
.end method

.method private a(Landroid/content/Context;)[B
    .locals 5

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v0, "wifi"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getMacAddress()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getMacAddress()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v3

    if-nez v3, :cond_4

    :goto_1
    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    move-result v3

    if-eqz v3, :cond_2

    :goto_2
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getMacAddress()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getMacAddress()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    if-eqz v1, :cond_1

    invoke-virtual {v0, v2}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    :cond_1
    move-object v0, v3

    goto :goto_0

    :cond_2
    const-wide/16 v3, 0x1f4

    :try_start_0
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v3

    goto :goto_1

    :cond_3
    const-wide/16 v3, 0x1f4

    :try_start_1
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v3

    goto :goto_2

    :cond_4
    move v1, v2

    goto :goto_2
.end method

.method private static b()Ljava/lang/String;
    .locals 1

    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    return-object v0
.end method

.method private static b(Landroid/content/Context;)Ljava/lang/String;
    .locals 5

    invoke-static {p0}, Lcom/com2us/hub/util/Util;->getDisplayMetrics(Landroid/content/Context;)Landroid/util/DisplayMetrics;

    move-result-object v0

    const-string v1, "%dx%d (%f dpi)"

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget v4, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    iget v4, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x2

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getDevice(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->a()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getIMEI(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    const-string v0, "phone"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static declared-synchronized getInstance()Lcom/com2us/hub/internal/CSHubInternal;
    .locals 2

    const-class v0, Lcom/com2us/hub/internal/CSHubInternal;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/com2us/hub/internal/CSHubInternal;->a:Lcom/com2us/hub/internal/CSHubInternal;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static getPlatform(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Android OS "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static initialize(Landroid/app/Activity;Lcom/com2us/hub/api/CSHubSettings;Lcom/com2us/hub/api/CSHubDelegate;)Z
    .locals 1

    sget-object v0, Lcom/com2us/hub/internal/CSHubInternal;->a:Lcom/com2us/hub/internal/CSHubInternal;

    if-nez v0, :cond_0

    new-instance v0, Lcom/com2us/hub/internal/CSHubInternal;

    invoke-direct {v0, p0, p1}, Lcom/com2us/hub/internal/CSHubInternal;-><init>(Landroid/app/Activity;Lcom/com2us/hub/api/CSHubSettings;)V

    sput-object v0, Lcom/com2us/hub/internal/CSHubInternal;->a:Lcom/com2us/hub/internal/CSHubInternal;

    sget-object v0, Lcom/com2us/hub/internal/CSHubInternal;->a:Lcom/com2us/hub/internal/CSHubInternal;

    iput-object p2, v0, Lcom/com2us/hub/internal/CSHubInternal;->a:Lcom/com2us/hub/api/CSHubDelegate;

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static log(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/com2us/hub/api/CSHubSettings;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_1

    :goto_0
    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    const-string p1, "(null)"

    goto :goto_0
.end method

.method public static validateManifest(Landroid/content/Context;)Z
    .locals 13

    const/4 v1, 0x1

    const/4 v0, 0x0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v4, v2, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v5

    const/16 v2, 0x10

    new-array v6, v2, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "com.com2us.hub.activity.TabController"

    aput-object v3, v6, v2

    const/4 v2, 0x1

    const-string v3, "com.com2us.hub.activity.ActivityGroupHome"

    aput-object v3, v6, v2

    const/4 v2, 0x2

    const-string v3, "com.com2us.hub.activity.ActivityHome"

    aput-object v3, v6, v2

    const/4 v2, 0x3

    const-string v3, "com.com2us.hub.activity.ActivityJoin"

    aput-object v3, v6, v2

    const/4 v2, 0x4

    const-string v3, "com.com2us.hub.activity.ActivityJoinAdditional"

    aput-object v3, v6, v2

    const/4 v2, 0x5

    const-string v3, "com.com2us.hub.activity.ActivityLogin"

    aput-object v3, v6, v2

    const/4 v2, 0x6

    const-string v3, "com.com2us.hub.activity.ActivityMyInfo"

    aput-object v3, v6, v2

    const/4 v2, 0x7

    const-string v3, "com.com2us.hub.activity.ActivityAccountEditEmail"

    aput-object v3, v6, v2

    const/16 v2, 0x8

    const-string v3, "com.com2us.hub.activity.ActivityAccountEditPhone"

    aput-object v3, v6, v2

    const/16 v2, 0x9

    const-string v3, "com.com2us.hub.activity.ActivityAccountEditRegion"

    aput-object v3, v6, v2

    const/16 v2, 0xa

    const-string v3, "com.com2us.hub.activity.ActivityAccountEditPassword"

    aput-object v3, v6, v2

    const/16 v2, 0xb

    const-string v3, "com.com2us.hub.activity.ActivityAccountEditBirthday"

    aput-object v3, v6, v2

    const/16 v2, 0xc

    const-string v3, "com.com2us.hub.activity.ActivityAccountEditGender"

    aput-object v3, v6, v2

    const/16 v2, 0xd

    const-string v3, "com.com2us.hub.activity.ActivityGroupGames"

    aput-object v3, v6, v2

    const/16 v2, 0xe

    const-string v3, "com.com2us.hub.activity.ActivityGames"

    aput-object v3, v6, v2

    const/16 v2, 0xf

    const-string v3, "com.com2us.hub.activity.ActivityGamesDesc"

    aput-object v3, v6, v2

    array-length v7, v6

    move v3, v0

    :goto_0
    if-lt v3, v7, :cond_1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v4, "android.permission.INTERNET"

    aput-object v4, v3, v2

    array-length v4, v3

    move v2, v0

    :goto_1
    if-lt v2, v4, :cond_7

    move v0, v1

    :cond_0
    :goto_2
    return v0

    :cond_1
    aget-object v8, v6, v3

    iget-object v9, v5, Landroid/content/pm/PackageInfo;->activities:[Landroid/content/pm/ActivityInfo;

    array-length v10, v9

    move v2, v0

    :goto_3
    if-lt v2, v10, :cond_2

    move v2, v0

    :goto_4
    if-nez v2, :cond_6

    const-string v2, "CSHubInternal"

    const-string v3, "Couldn\'t find ActivityInfo for %s.\nPlease consult README.txt for the correct configuration."

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v8, v4, v5

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v2

    const-string v2, "CSHubInternal"

    const-string v3, "Couldn\'t find PackageInfo for %s.\nPlease initialize OF with an Activity that lives in your root package."

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v0

    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    :try_start_1
    aget-object v11, v9, v2

    iget-object v12, v11, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_5

    invoke-virtual {v11, v4}, Landroid/content/pm/ActivityInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    const-string v9, "mj"

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v12, "Label : "

    invoke-direct {v10, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v9, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    iget v2, v11, Landroid/content/pm/ActivityInfo;->configChanges:I

    and-int/lit16 v2, v2, 0x80

    if-nez v2, :cond_4

    const-string v2, "CSHubInternal"

    const-string v3, "ActivityInfo for %s has the wrong configChanges.\nPlease consult README.txt for the correct configuration."

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v8, v4, v5

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_4
    move v2, v1

    goto :goto_4

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_6
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto/16 :goto_0

    :cond_7
    aget-object v5, v3, v2

    invoke-static {v5, p0}, Lcom/com2us/hub/util/Util;->noPermission(Ljava/lang/String;Landroid/content/Context;)Z
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_0

    move-result v5

    if-nez v5, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1
.end method


# virtual methods
.method public getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    return-object v0
.end method

.method public getDelegate()Lcom/com2us/hub/api/CSHubDelegate;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:Lcom/com2us/hub/api/CSHubDelegate;

    return-object v0
.end method

.method public getMACBase64()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:[B

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/com2us/hub/internal/CSHubInternal;->a(Landroid/content/Context;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:[B

    :cond_0
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:[B

    invoke-static {v1}, Lcom/com2us/hub/util/Util;->encodeBase64([B)[B

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/util/Util;->getMD5Hash([B)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public getMACRaw()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:[B

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/com2us/hub/internal/CSHubInternal;->a(Landroid/content/Context;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:[B

    :cond_0
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:[B

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMainActivity()Landroid/app/Activity;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:Landroid/app/Activity;

    return-object v0
.end method

.method public getMainHandler()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/com2us/hub/internal/CSHubInternal;->a:Lcom/com2us/hub/internal/CSHubInternal;

    iget-object v0, v0, Lcom/com2us/hub/internal/CSHubInternal;->a:Landroid/os/Handler;

    return-object v0
.end method

.method public getSettings()Lcom/com2us/hub/api/CSHubSettings;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:Lcom/com2us/hub/api/CSHubSettings;

    return-object v0
.end method

.method public getUDID()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/internal/CSHubInternal;->b:Ljava/lang/String;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/com2us/hub/internal/CSHubInternal;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/internal/CSHubInternal;->b:Ljava/lang/String;

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/internal/CSHubInternal;->b:Ljava/lang/String;

    return-object v0
.end method

.method public isUserLoggedIn()Z
    .locals 1

    invoke-virtual {p0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public loginUser(Lcom/com2us/hub/api/resource/CurrentUser;)V
    .locals 2

    iput-object p1, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    iget-object v0, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:Lcom/com2us/hub/api/CSHubDelegate;

    invoke-virtual {p1}, Lcom/com2us/hub/api/resource/CurrentUser;->getClone()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/com2us/hub/api/CSHubDelegate;->userLoggedIn(Lcom/com2us/hub/api/resource/CurrentUser;)V

    return-void
.end method

.method public logoutUser()V
    .locals 6

    const/4 v0, 0x0

    const/4 v4, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/CurrentUser;->isTemp()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/CurrentUser;->getClone()Lcom/com2us/hub/api/resource/CurrentUser;
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v0

    :cond_0
    const/4 v1, 0x0

    :try_start_1
    iput-object v1, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/com2us/hub/api/resource/LocalStorage;->IMAGE_CACHE_DIR:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcom/com2us/hub/util/Util;->deleteFolder(Ljava/io/File;)Z
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    iget-object v1, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:Lcom/com2us/hub/api/CSHubDelegate;

    invoke-interface {v1, v0}, Lcom/com2us/hub/api/CSHubDelegate;->userLoggedOut(Lcom/com2us/hub/api/resource/User;)V

    sput-boolean v4, Lcom/com2us/hub/activity/ActivityFriends;->isInitInUserLoggin:Z

    :goto_0
    return-void

    :catch_0
    move-exception v1

    iget-object v1, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:Lcom/com2us/hub/api/CSHubDelegate;

    invoke-interface {v1, v0}, Lcom/com2us/hub/api/CSHubDelegate;->userLoggedOut(Lcom/com2us/hub/api/resource/User;)V

    sput-boolean v4, Lcom/com2us/hub/activity/ActivityFriends;->isInitInUserLoggin:Z

    goto :goto_0

    :catchall_0
    move-exception v1

    move-object v5, v1

    move-object v1, v0

    move-object v0, v5

    :goto_1
    iget-object v2, p0, Lcom/com2us/hub/internal/CSHubInternal;->a:Lcom/com2us/hub/api/CSHubDelegate;

    invoke-interface {v2, v1}, Lcom/com2us/hub/api/CSHubDelegate;->userLoggedOut(Lcom/com2us/hub/api/resource/User;)V

    sput-boolean v4, Lcom/com2us/hub/activity/ActivityFriends;->isInitInUserLoggin:Z

    throw v0

    :catchall_1
    move-exception v1

    move-object v5, v1

    move-object v1, v0

    move-object v0, v5

    goto :goto_1
.end method
