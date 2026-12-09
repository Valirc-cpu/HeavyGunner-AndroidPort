.class public Lcom/com2us/HG/MainActivityTStore;
.super Lcom/com2us/game/MainActivity;
.source "MainActivityTStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/HG/MainActivityTStore$ArmServiceListener;
    }
.end annotation


# static fields
.field private static final Dialog_type_SKT_ARM_ERROR:I


# instance fields
.field sktArm:Lcom/com2us/HG/MainActivityTStore$ArmServiceListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 14
    invoke-direct {p0}, Lcom/com2us/game/MainActivity;-><init>()V

    return-void
.end method

.method private InitializeSecurityModule()V
    .locals 3

    .prologue
    .line 43
    const-string v1, "KDW"

    const-string v2, "InitializeSecurityModule"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "/data/data/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/com2us/HG/MainActivityTStore;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/lib/libARMPlugin.so"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 45
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 47
    const-string v1, "KDW"

    const-string v2, "ARM fail!"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 48
    const-string v1, "libARMPlugin.so file\uc774 \uc815\uc0c1\uc801\uc73c\ub85c \ud3ec\ud568\ub418\uc9c0 \uc54a\uc558\uc2b5\ub2c8\ub2e4.\n"

    sput-object v1, Lcom/com2us/HG/MainActivityTStore;->resMsg:Ljava/lang/String;

    .line 49
    sget-object v1, Lcom/com2us/HG/MainActivityTStore;->resMsg:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "Build \ud6c4 libs/armeabi\ud3f4\ub354\uc5d0 \uc815\uc0c1\uc801\uc73c\ub85c \ud3ec\ud568\ub418\ub294\uc9c0 \ud655\uc778\ud574\uc8fc\uc138\uc694."

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/com2us/HG/MainActivityTStore;->resMsg:Ljava/lang/String;

    .line 50
    invoke-static {}, Lcom/com2us/HG/MainActivityTStore;->ShowErrorDialog_SKT_ARM()V

    .line 52
    :cond_0
    invoke-direct {p0}, Lcom/com2us/HG/MainActivityTStore;->runArmService_SKT()Z

    move-result v1

    if-nez v1, :cond_1

    .line 53
    const-string v1, "KDW"

    const-string v2, "ARM \uc5f0\ub3d9\uc2e4\ud328!"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    const-string v1, "ARM \uc5f0\ub3d9\uc2e4\ud328"

    sput-object v1, Lcom/com2us/HG/MainActivityTStore;->resMsg:Ljava/lang/String;

    .line 55
    invoke-static {}, Lcom/com2us/HG/MainActivityTStore;->ShowErrorDialog_SKT_ARM()V

    .line 57
    :cond_1
    const-string v1, "KDW"

    const-string v2, "ARM success!"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    return-void
.end method

.method private static ShowErrorDialog_SKT_ARM()V
    .locals 2

    .prologue
    .line 148
    sget-object v0, Lcom/com2us/HG/MainActivityTStore;->mainactivity:Lcom/com2us/game/MainActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/com2us/game/MainActivity;->showDialog(I)V

    .line 149
    return-void
.end method

.method static synthetic access$0(Lcom/com2us/HG/MainActivityTStore;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 14
    iget-object v0, p0, Lcom/com2us/HG/MainActivityTStore;->ArmID:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1(Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 14
    sput-object p0, Lcom/com2us/HG/MainActivityTStore;->resMsg:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$2()V
    .locals 0

    .prologue
    .line 147
    invoke-static {}, Lcom/com2us/HG/MainActivityTStore;->ShowErrorDialog_SKT_ARM()V

    return-void
.end method

.method private runArmService_SKT()Z
    .locals 3

    .prologue
    .line 61
    iget-object v1, p0, Lcom/com2us/HG/MainActivityTStore;->sktArm:Lcom/com2us/HG/MainActivityTStore$ArmServiceListener;

    if-nez v1, :cond_0

    .line 63
    new-instance v1, Lcom/com2us/HG/MainActivityTStore$ArmServiceListener;

    invoke-direct {v1, p0}, Lcom/com2us/HG/MainActivityTStore$ArmServiceListener;-><init>(Lcom/com2us/HG/MainActivityTStore;)V

    iput-object v1, p0, Lcom/com2us/HG/MainActivityTStore;->sktArm:Lcom/com2us/HG/MainActivityTStore$ArmServiceListener;

    .line 65
    :cond_0
    const-string v1, "KDW"

    const-string v2, "runArmService_SKT!"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    iget-object v1, p0, Lcom/com2us/HG/MainActivityTStore;->sktArm:Lcom/com2us/HG/MainActivityTStore$ArmServiceListener;

    invoke-virtual {v1}, Lcom/com2us/HG/MainActivityTStore$ArmServiceListener;->runArmService()Z

    move-result v0

    .line 67
    .local v0, "result":Z
    return v0
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 19
    sput-object p0, Lcom/com2us/HG/MainActivityTStore;->activity:Lcom/com2us/game/MainActivity;

    .line 20
    sput-boolean v2, Lcom/com2us/HG/MainActivityTStore;->isKor:Z

    .line 21
    const-string v0, "http://m.com2us.com/r?c=826"

    sput-object v0, Lcom/com2us/HG/MainActivityTStore;->moreGamesURL:Ljava/lang/String;

    .line 22
    const-string v0, "com.com2us.heavygunner.normal.paidfull.tstore.kr.android.common"

    sput-object v0, Lcom/com2us/HG/MainActivityTStore;->customPackageName:Ljava/lang/String;

    .line 23
    const-string v0, "W2JEL5SXAW4IAHQYBCTD"

    sput-object v0, Lcom/com2us/HG/MainActivityTStore;->flurryKey:Ljava/lang/String;

    .line 24
    const-string v0, "OA00028001"

    iput-object v0, p0, Lcom/com2us/HG/MainActivityTStore;->ArmID:Ljava/lang/String;

    .line 26
    iput-boolean v2, p0, Lcom/com2us/HG/MainActivityTStore;->enablePushNotification:Z

    .line 27
    iput-boolean v1, p0, Lcom/com2us/HG/MainActivityTStore;->isUsingPushTestServer:Z

    .line 28
    iput-boolean v1, p0, Lcom/com2us/HG/MainActivityTStore;->isUsingHubTestServer:Z

    .line 29
    iput-boolean v1, p0, Lcom/com2us/HG/MainActivityTStore;->isUsingNoticeTestServer:Z

    .line 32
    invoke-super {p0, p1}, Lcom/com2us/game/MainActivity;->onCreate(Landroid/os/Bundle;)V

    .line 36
    return-void
.end method

.method protected onCreateDialog(I)Landroid/app/Dialog;
    .locals 4
    .param p1, "id"    # I

    .prologue
    .line 125
    if-nez p1, :cond_0

    .line 126
    new-instance v2, Landroid/app/AlertDialog$Builder;

    sget-object v3, Lcom/com2us/HG/MainActivityTStore;->mainactivity:Lcom/com2us/game/MainActivity;

    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/high16 v3, 0x7f020000

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "ARM \uc778\uc99d \uc2e4\ud328\n\uc5b4\ud50c\uc744 \uc885\ub8cc\ud569\ub2c8\ub2e4."

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    sget-object v3, Lcom/com2us/HG/MainActivityTStore;->resMsg:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 127
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 128
    iget-object v3, p0, Lcom/com2us/HG/MainActivityTStore;->DialogKeyListener:Landroid/content/DialogInterface$OnKeyListener;

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 129
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 130
    .local v0, "d":Landroid/app/Dialog;
    iget-object v2, p0, Lcom/com2us/HG/MainActivityTStore;->soundManager:Lcom/com2us/wrapper/SoundManager;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/com2us/wrapper/SoundManager;->StopAll(Z)V

    .line 131
    new-instance v1, Lcom/com2us/HG/MainActivityTStore$1;

    invoke-direct {v1, p0}, Lcom/com2us/HG/MainActivityTStore$1;-><init>(Lcom/com2us/HG/MainActivityTStore;)V

    .line 141
    .local v1, "delayedThread":Ljava/lang/Thread;
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 144
    .end local v0    # "d":Landroid/app/Dialog;
    .end local v1    # "delayedThread":Ljava/lang/Thread;
    :goto_0
    return-object v0

    :cond_0
    invoke-super {p0, p1}, Lcom/com2us/game/MainActivity;->onCreateDialog(I)Landroid/app/Dialog;

    move-result-object v0

    goto :goto_0
.end method
