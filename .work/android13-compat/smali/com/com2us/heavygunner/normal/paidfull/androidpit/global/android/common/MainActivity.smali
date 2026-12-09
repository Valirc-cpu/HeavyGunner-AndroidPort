.class public Lcom/com2us/heavygunner/normal/paidfull/androidpit/global/android/common/MainActivity;
.super Lcom/com2us/game/MainActivity;
.source "MainActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 5
    invoke-direct {p0}, Lcom/com2us/game/MainActivity;-><init>()V

    return-void
.end method

.method private InitializeSecurityModule()V
    .locals 0

    .prologue
    .line 26
    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v1, 0x0

    .line 8
    sput-object p0, Lcom/com2us/heavygunner/normal/paidfull/androidpit/global/android/common/MainActivity;->activity:Lcom/com2us/game/MainActivity;

    .line 9
    sput-boolean v1, Lcom/com2us/heavygunner/normal/paidfull/androidpit/global/android/common/MainActivity;->isKor:Z

    .line 10
    const/4 v0, 0x0

    sput-object v0, Lcom/com2us/heavygunner/normal/paidfull/androidpit/global/android/common/MainActivity;->moreGamesURL:Ljava/lang/String;

    .line 11
    const-string v0, "com.com2us.heavygunner.normal.paidfull.androidpit.global.android.common"

    sput-object v0, Lcom/com2us/heavygunner/normal/paidfull/androidpit/global/android/common/MainActivity;->customPackageName:Ljava/lang/String;

    .line 12
    const-string v0, "CXM8PP2GVZKQ84KB73RK"

    sput-object v0, Lcom/com2us/heavygunner/normal/paidfull/androidpit/global/android/common/MainActivity;->flurryKey:Ljava/lang/String;

    .line 14
    iput-boolean v1, p0, Lcom/com2us/heavygunner/normal/paidfull/androidpit/global/android/common/MainActivity;->enablePushNotification:Z

    .line 15
    iput-boolean v1, p0, Lcom/com2us/heavygunner/normal/paidfull/androidpit/global/android/common/MainActivity;->isUsingPushTestServer:Z

    .line 16
    iput-boolean v1, p0, Lcom/com2us/heavygunner/normal/paidfull/androidpit/global/android/common/MainActivity;->isUsingHubTestServer:Z

    .line 17
    iput-boolean v1, p0, Lcom/com2us/heavygunner/normal/paidfull/androidpit/global/android/common/MainActivity;->isUsingNoticeTestServer:Z

    .line 19
    invoke-super {p0, p1}, Lcom/com2us/game/MainActivity;->onCreate(Landroid/os/Bundle;)V

    .line 21
    invoke-direct {p0}, Lcom/com2us/heavygunner/normal/paidfull/androidpit/global/android/common/MainActivity;->InitializeSecurityModule()V

    .line 22
    return-void
.end method
