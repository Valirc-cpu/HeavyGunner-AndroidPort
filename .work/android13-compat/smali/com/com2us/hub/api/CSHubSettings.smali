.class public Lcom/com2us/hub/api/CSHubSettings;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "1.1.8a"

.field private static a:Z = false

.field private static final b:Ljava/lang/String; = "1.1.0"


# instance fields
.field public apiCountryCode:Ljava/lang/String;

.field public apiDefaultVersion:Ljava/lang/String;

.field public apiParticularVersion:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public appid:Ljava/lang/String;

.field private b:Z

.field public device:Ljava/lang/String;

.field public gameIndex:Ljava/lang/String;

.field public platform:Ljava/lang/String;

.field public udid:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/com2us/hub/api/CSHubSettings;->a:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const/4 v2, 0x1

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v1, ""

    iput-object v1, p0, Lcom/com2us/hub/api/CSHubSettings;->apiDefaultVersion:Ljava/lang/String;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/com2us/hub/api/CSHubSettings;->apiParticularVersion:Ljava/util/HashMap;

    const-string v1, ""

    iput-object v1, p0, Lcom/com2us/hub/api/CSHubSettings;->apiCountryCode:Ljava/lang/String;

    iput-boolean v2, p0, Lcom/com2us/hub/api/CSHubSettings;->b:Z

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/PackageInfo;->activities:[Landroid/content/pm/ActivityInfo;

    array-length v3, v2
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    if-lt v0, v3, :cond_2

    :goto_1
    if-nez p4, :cond_0

    new-instance p4, Ljava/util/HashMap;

    invoke-direct {p4}, Ljava/util/HashMap;-><init>()V

    :cond_0
    iput-object p2, p0, Lcom/com2us/hub/api/CSHubSettings;->gameIndex:Ljava/lang/String;

    iput-object p3, p0, Lcom/com2us/hub/api/CSHubSettings;->appid:Ljava/lang/String;

    const-string v0, "platform"

    invoke-virtual {p4, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "platform"

    invoke-virtual {p4, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_2
    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/com2us/hub/api/CSHubSettings;->platform:Ljava/lang/String;

    const-string v0, "device"

    invoke-virtual {p4, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "device"

    invoke-virtual {p4, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_3
    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/com2us/hub/api/CSHubSettings;->device:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/util/Locale;->getISO3Language()Ljava/lang/String;

    move-result-object v0

    const-string v1, "apiCountryCode"

    invoke-virtual {p4, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, "apiCountryCode"

    invoke-virtual {p4, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :cond_1
    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/com2us/hub/api/CSHubSettings;->apiCountryCode:Ljava/lang/String;

    const-string v0, "1.0.1"

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const-string v2, "logout"

    const-string v3, "1.0.0"

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "join_check_info"

    const-string v3, "1.0.0"

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "temp_username"

    const-string v3, "1.0.0"

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "join"

    const-string v3, "2.0.0"

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "modify_option_info"

    const-string v3, "2.0.0"

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "featured_info"

    const-string v3, "1.0.2"

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "private_avatar_modify"

    const-string v3, "1.0.0"

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "friend_request_list"

    const-string v3, "1.0.0"

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-object v0, p0, Lcom/com2us/hub/api/CSHubSettings;->apiDefaultVersion:Ljava/lang/String;

    iput-object v1, p0, Lcom/com2us/hub/api/CSHubSettings;->apiParticularVersion:Ljava/util/HashMap;

    return-void

    :cond_2
    :try_start_1
    aget-object v4, v2, v0

    iget-object v5, v4, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    const-string v6, "com.com2us.hub.activity.ActivityGroupGames"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {v4, v1}, Landroid/content/pm/ActivityInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_3

    const-string v5, "false"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    const/4 v4, 0x0

    iput-boolean v4, p0, Lcom/com2us/hub/api/CSHubSettings;->b:Z
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_0

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    goto/16 :goto_1

    :cond_4
    invoke-static {p1}, Lcom/com2us/hub/internal/CSHubInternal;->getPlatform(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_2

    :cond_5
    invoke-static {p1}, Lcom/com2us/hub/internal/CSHubInternal;->getDevice(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_3
.end method

.method public static getVersionInfo()Ljava/lang/String;
    .locals 1

    const-string v0, "v1.1.8a-1.1.0"

    return-object v0
.end method

.method public static isDebugMode()Z
    .locals 1

    sget-boolean v0, Lcom/com2us/hub/api/CSHubSettings;->a:Z

    return v0
.end method


# virtual methods
.method public isEnableMoreGames()Z
    .locals 1

    iget-boolean v0, p0, Lcom/com2us/hub/api/CSHubSettings;->b:Z

    return v0
.end method
