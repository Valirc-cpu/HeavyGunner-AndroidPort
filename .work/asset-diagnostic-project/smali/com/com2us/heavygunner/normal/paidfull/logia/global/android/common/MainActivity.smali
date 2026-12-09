.class public Lcom/com2us/heavygunner/normal/paidfull/logia/global/android/common/MainActivity;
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
    .line 27
    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 8
    sput-object p0, Lcom/com2us/heavygunner/normal/paidfull/logia/global/android/common/MainActivity;->activity:Lcom/com2us/game/MainActivity;

    .line 9
    sput-boolean v1, Lcom/com2us/heavygunner/normal/paidfull/logia/global/android/common/MainActivity;->isKor:Z

    .line 10
    sput-object v0, Lcom/com2us/heavygunner/normal/paidfull/logia/global/android/common/MainActivity;->moreGamesURL:Ljava/lang/String;

    .line 11
    sput-object v0, Lcom/com2us/heavygunner/normal/paidfull/logia/global/android/common/MainActivity;->customPackageName:Ljava/lang/String;

    .line 12
    const-string v0, "4R8DQ2MVAPR6GBA645PR"

    sput-object v0, Lcom/com2us/heavygunner/normal/paidfull/logia/global/android/common/MainActivity;->flurryKey:Ljava/lang/String;

    .line 14
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/com2us/heavygunner/normal/paidfull/logia/global/android/common/MainActivity;->enablePushNotification:Z

    .line 15
    iput-boolean v1, p0, Lcom/com2us/heavygunner/normal/paidfull/logia/global/android/common/MainActivity;->isUsingPushTestServer:Z

    .line 16
    iput-boolean v1, p0, Lcom/com2us/heavygunner/normal/paidfull/logia/global/android/common/MainActivity;->isUsingHubTestServer:Z

    .line 17
    iput-boolean v1, p0, Lcom/com2us/heavygunner/normal/paidfull/logia/global/android/common/MainActivity;->isUsingNoticeTestServer:Z

    .line 20
    invoke-super {p0, p1}, Lcom/com2us/game/MainActivity;->onCreate(Landroid/os/Bundle;)V

    .line 22
    invoke-direct {p0}, Lcom/com2us/heavygunner/normal/paidfull/logia/global/android/common/MainActivity;->InitializeSecurityModule()V

    .line 23
    return-void
.end method
