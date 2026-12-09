.class public Lcom/com2us/arm/CArmSKT;
.super Lcom/com2us/arm/CArmBase;
.source "CArmSKT.java"

# interfaces
.implements Lcom/skt/arm/ArmListener;


# instance fields
.field private final ARM_SKT_VERSION:I

.field private final ERROR_APP_ID_NOT_EXIST:I

.field private final ERROR_LIBRARY_NOT_EXIST:I

.field private mAppId:Ljava/lang/String;

.field private mArmManager:Lcom/skt/arm/ArmManager;

.field private mIsCustomError:Z


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lcom/com2us/arm/CArmCreator$IArmCallback;Ljava/lang/String;)V
    .locals 3
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "armCallback"    # Lcom/com2us/arm/CArmCreator$IArmCallback;
    .param p3, "appId"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 26
    invoke-direct {p0, p1, p2}, Lcom/com2us/arm/CArmBase;-><init>(Landroid/app/Activity;Lcom/com2us/arm/CArmCreator$IArmCallback;)V

    .line 15
    const/16 v0, 0xca

    iput v0, p0, Lcom/com2us/arm/CArmSKT;->ARM_SKT_VERSION:I

    .line 17
    iput v1, p0, Lcom/com2us/arm/CArmSKT;->ERROR_LIBRARY_NOT_EXIST:I

    .line 18
    const/4 v0, 0x1

    iput v0, p0, Lcom/com2us/arm/CArmSKT;->ERROR_APP_ID_NOT_EXIST:I

    .line 20
    iput-object v2, p0, Lcom/com2us/arm/CArmSKT;->mAppId:Ljava/lang/String;

    .line 21
    iput-object v2, p0, Lcom/com2us/arm/CArmSKT;->mArmManager:Lcom/skt/arm/ArmManager;

    .line 22
    iput-boolean v1, p0, Lcom/com2us/arm/CArmSKT;->mIsCustomError:Z

    .line 27
    iput-object p3, p0, Lcom/com2us/arm/CArmSKT;->mAppId:Ljava/lang/String;

    .line 28
    return-void
.end method


# virtual methods
.method public excute()V
    .locals 5

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 39
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "/data/data/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/com2us/arm/CArmSKT;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/lib/libARMPlugin.so"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 40
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 42
    iput-boolean v4, p0, Lcom/com2us/arm/CArmSKT;->mIsCustomError:Z

    .line 43
    invoke-virtual {p0, v3, v3}, Lcom/com2us/arm/CArmSKT;->onResult(ZI)V

    .line 57
    :goto_0
    return-void

    .line 47
    :cond_0
    iget-object v1, p0, Lcom/com2us/arm/CArmSKT;->mAppId:Ljava/lang/String;

    if-nez v1, :cond_1

    .line 49
    iput-boolean v4, p0, Lcom/com2us/arm/CArmSKT;->mIsCustomError:Z

    .line 50
    invoke-virtual {p0, v3, v4}, Lcom/com2us/arm/CArmSKT;->onResult(ZI)V

    goto :goto_0

    .line 54
    :cond_1
    new-instance v1, Lcom/skt/arm/ArmManager;

    iget-object v2, p0, Lcom/com2us/arm/CArmSKT;->mActivity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Lcom/skt/arm/ArmManager;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/com2us/arm/CArmSKT;->mArmManager:Lcom/skt/arm/ArmManager;

    .line 55
    iget-object v1, p0, Lcom/com2us/arm/CArmSKT;->mArmManager:Lcom/skt/arm/ArmManager;

    invoke-virtual {v1, p0}, Lcom/skt/arm/ArmManager;->setArmListener(Lcom/skt/arm/ArmListener;)V

    .line 56
    iget-object v1, p0, Lcom/com2us/arm/CArmSKT;->mArmManager:Lcom/skt/arm/ArmManager;

    iget-object v2, p0, Lcom/com2us/arm/CArmSKT;->mAppId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/skt/arm/ArmManager;->ARM_Plugin_ExecuteARM(Ljava/lang/String;)V

    goto :goto_0
.end method

.method protected getDialogMessage(I)Ljava/lang/String;
    .locals 2
    .param p1, "errorCode"    # I

    .prologue
    .line 74
    iget-boolean v0, p0, Lcom/com2us/arm/CArmSKT;->mIsCustomError:Z

    if-nez v0, :cond_0

    .line 76
    sparse-switch p1, :sswitch_data_0

    .line 96
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\uc608\uc0c1\uce58 \ubabb\ud55c \uc624\ub958\uc785\ub2c8\ub2e4. \ub2e4\uc2dc \uc2dc\ub3c4\ud574 \uc8fc\uc138\uc694.("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    return-object v0

    .line 79
    :sswitch_0
    const-string v0, "\uc11c\ube44\uc2a4 \uc5f0\uacb0\uc774 \uc5b4\ub835\uc2b5\ub2c8\ub2e4. \ub124\ud2b8\uc6cc\ud06c \uc124\uc815\uc744 \ud655\uc778\ud558\uace0, \uc7a0\uc2dc \ud6c4 \ub2e4\uc2dc \uc2dc\ub3c4\ud574\uc8fc\uc138\uc694."

    goto :goto_1

    .line 81
    :sswitch_1
    const-string v0, "ARM Service\uac00 \uc874\uc7ac\ud558\uc9c0 \uc54a\uc2b5\ub2c8\ub2e4. \uc124\uce58 \ud6c4 \ub2e4\uc2dc \uc2dc\ub3c4\ud574 \uc8fc\uc138\uc694."

    goto :goto_1

    .line 86
    :cond_0
    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 89
    :pswitch_0
    const-string v0, "libARMPlugin.so file\uc774 \uc815\uc0c1\uc801\uc73c\ub85c \ud3ec\ud568\ub418\uc9c0 \uc54a\uc558\uc2b5\ub2c8\ub2e4.\nBuild \ud6c4 libs/armeabi\ud3f4\ub354\uc5d0 \uc815\uc0c1\uc801\uc73c\ub85c \ud3ec\ud568\ub418\ub294\uc9c0 \ud655\uc778\ud574\uc8fc\uc138\uc694."

    goto :goto_1

    .line 92
    :pswitch_1
    const-string v0, "AppId\uac00 \uc785\ub825\ub418\uc9c0 \uc54a\uc558\uc2b5\ub2c8\ub2e4. \uc785\ub825\ud55c \ub2e4\uc74c \uc0ac\uc6a9\ud574\uc8fc\uc138\uc694."

    goto :goto_1

    .line 76
    nop

    :sswitch_data_0
    .sparse-switch
        0x3 -> :sswitch_1
        0x14 -> :sswitch_0
    .end sparse-switch

    .line 86
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method protected getDialogTitle(I)Ljava/lang/String;
    .locals 1
    .param p1, "errorCode"    # I

    .prologue
    .line 67
    const-string v0, "ARM \uc778\uc99d \uc2e4\ud328\n\uc5b4\ud50c\uc744 \uc885\ub8cc\ud569\ub2c8\ub2e4."

    return-object v0
.end method

.method public getVersion()I
    .locals 1

    .prologue
    .line 33
    const/16 v0, 0xca

    return v0
.end method

.method public onArmResult()V
    .locals 2

    .prologue
    .line 105
    iget-object v0, p0, Lcom/com2us/arm/CArmSKT;->mArmManager:Lcom/skt/arm/ArmManager;

    iget v0, v0, Lcom/skt/arm/ArmManager;->nNetState:I

    packed-switch v0, :pswitch_data_0

    .line 111
    const/4 v0, 0x0

    iget-object v1, p0, Lcom/com2us/arm/CArmSKT;->mArmManager:Lcom/skt/arm/ArmManager;

    iget v1, v1, Lcom/skt/arm/ArmManager;->nNetState:I

    invoke-virtual {p0, v0, v1}, Lcom/com2us/arm/CArmSKT;->onResult(ZI)V

    .line 114
    :goto_0
    return-void

    .line 108
    :pswitch_0
    const/4 v0, 0x1

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lcom/com2us/arm/CArmSKT;->onResult(ZI)V

    goto :goto_0

    .line 105
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method protected onRelease()V
    .locals 0

    .prologue
    .line 62
    return-void
.end method

.method protected setDialog(Landroid/app/AlertDialog$Builder;)V
    .locals 0
    .param p1, "dialogBuilder"    # Landroid/app/AlertDialog$Builder;

    .prologue
    .line 100
    return-void
.end method
