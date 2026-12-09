.class public Lcom/com2us/HG/MainActivityGoogle;
.super Lcom/com2us/game/MainActivity;
.source "MainActivityGoogle.java"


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
    sput-object p0, Lcom/com2us/HG/MainActivityGoogle;->activity:Lcom/com2us/game/MainActivity;

    .line 9
    sput-boolean v1, Lcom/com2us/HG/MainActivityGoogle;->isKor:Z

    .line 10
    const-string v0, "http://m.com2us.com/r?c=826"

    sput-object v0, Lcom/com2us/HG/MainActivityGoogle;->moreGamesURL:Ljava/lang/String;

    .line 11
    const-string v0, "com.com2us.heavygunner.normal.paidfull.google.global.android.common"

    sput-object v0, Lcom/com2us/HG/MainActivityGoogle;->customPackageName:Ljava/lang/String;

    .line 12
    const-string v0, "T1W1LPE73B6G7BSU2YJ4"

    sput-object v0, Lcom/com2us/HG/MainActivityGoogle;->flurryKey:Ljava/lang/String;

    .line 14
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/com2us/HG/MainActivityGoogle;->enablePushNotification:Z

    .line 15
    iput-boolean v1, p0, Lcom/com2us/HG/MainActivityGoogle;->isUsingPushTestServer:Z

    .line 16
    iput-boolean v1, p0, Lcom/com2us/HG/MainActivityGoogle;->isUsingHubTestServer:Z

    .line 17
    iput-boolean v1, p0, Lcom/com2us/HG/MainActivityGoogle;->isUsingNoticeTestServer:Z

    .line 20
    invoke-super {p0, p1}, Lcom/com2us/game/MainActivity;->onCreate(Landroid/os/Bundle;)V

    .line 22
    invoke-direct {p0}, Lcom/com2us/HG/MainActivityGoogle;->InitializeSecurityModule()V

    .line 24
    return-void
.end method
