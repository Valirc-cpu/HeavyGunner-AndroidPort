.class public Lcom/com2us/hg3d/normal/paidfull/lgworld/global/android/lg/MainActivity;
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
    .line 28
    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v1, 0x0

    .line 8
    sput-object p0, Lcom/com2us/hg3d/normal/paidfull/lgworld/global/android/lg/MainActivity;->activity:Lcom/com2us/game/MainActivity;

    .line 9
    sput-boolean v1, Lcom/com2us/hg3d/normal/paidfull/lgworld/global/android/lg/MainActivity;->isKor:Z

    .line 10
    const-string v0, "http://m.com2us.com/ko/main/android/samsung"

    sput-object v0, Lcom/com2us/hg3d/normal/paidfull/lgworld/global/android/lg/MainActivity;->moreGamesURL:Ljava/lang/String;

    .line 11
    const/4 v0, 0x0

    sput-object v0, Lcom/com2us/hg3d/normal/paidfull/lgworld/global/android/lg/MainActivity;->customPackageName:Ljava/lang/String;

    .line 12
    const-string v0, "RBRUQ9TS2YG2NKLKCHVP"

    sput-object v0, Lcom/com2us/hg3d/normal/paidfull/lgworld/global/android/lg/MainActivity;->flurryKey:Ljava/lang/String;

    .line 14
    iput-boolean v1, p0, Lcom/com2us/hg3d/normal/paidfull/lgworld/global/android/lg/MainActivity;->enablePushNotification:Z

    .line 15
    iput-boolean v1, p0, Lcom/com2us/hg3d/normal/paidfull/lgworld/global/android/lg/MainActivity;->isUsingPushTestServer:Z

    .line 16
    iput-boolean v1, p0, Lcom/com2us/hg3d/normal/paidfull/lgworld/global/android/lg/MainActivity;->isUsingHubTestServer:Z

    .line 17
    iput-boolean v1, p0, Lcom/com2us/hg3d/normal/paidfull/lgworld/global/android/lg/MainActivity;->isUsingNoticeTestServer:Z

    .line 20
    invoke-super {p0, p1}, Lcom/com2us/game/MainActivity;->onCreate(Landroid/os/Bundle;)V

    .line 22
    invoke-direct {p0}, Lcom/com2us/hg3d/normal/paidfull/lgworld/global/android/lg/MainActivity;->InitializeSecurityModule()V

    .line 24
    return-void
.end method
