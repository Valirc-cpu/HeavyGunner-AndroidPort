.class public Lcom/com2us/arm/CArmLGU;
.super Lcom/com2us/arm/CArmBase;
.source "CArmLGU.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# instance fields
.field private final ARM_LGU_VERSION:I

.field private final ERROR_ARM_ID_NOT_EXIST:I

.field private final ERROR_BIND_FAILED:I

.field private final ERROR_EXCUTE_FAILED:I

.field private mArmId:Ljava/lang/String;

.field private mArmInterface:Lcom/lgt/arm/ArmInterface;

.field private mIsCustomError:Z


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lcom/com2us/arm/CArmCreator$IArmCallback;Ljava/lang/String;)V
    .locals 3
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "armCallback"    # Lcom/com2us/arm/CArmCreator$IArmCallback;
    .param p3, "armId"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 27
    invoke-direct {p0, p1, p2}, Lcom/com2us/arm/CArmBase;-><init>(Landroid/app/Activity;Lcom/com2us/arm/CArmCreator$IArmCallback;)V

    .line 15
    const/16 v0, 0xca

    iput v0, p0, Lcom/com2us/arm/CArmLGU;->ARM_LGU_VERSION:I

    .line 17
    iput v1, p0, Lcom/com2us/arm/CArmLGU;->ERROR_BIND_FAILED:I

    .line 18
    const/4 v0, 0x1

    iput v0, p0, Lcom/com2us/arm/CArmLGU;->ERROR_EXCUTE_FAILED:I

    .line 19
    const/4 v0, 0x2

    iput v0, p0, Lcom/com2us/arm/CArmLGU;->ERROR_ARM_ID_NOT_EXIST:I

    .line 21
    iput-object v2, p0, Lcom/com2us/arm/CArmLGU;->mArmInterface:Lcom/lgt/arm/ArmInterface;

    .line 22
    iput-object v2, p0, Lcom/com2us/arm/CArmLGU;->mArmId:Ljava/lang/String;

    .line 23
    iput-boolean v1, p0, Lcom/com2us/arm/CArmLGU;->mIsCustomError:Z

    .line 28
    iput-object p3, p0, Lcom/com2us/arm/CArmLGU;->mArmId:Ljava/lang/String;

    .line 29
    return-void
.end method


# virtual methods
.method public excute()V
    .locals 5

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 40
    iget-object v2, p0, Lcom/com2us/arm/CArmLGU;->mArmId:Ljava/lang/String;

    if-nez v2, :cond_1

    .line 42
    iput-boolean v4, p0, Lcom/com2us/arm/CArmLGU;->mIsCustomError:Z

    .line 43
    const/4 v2, 0x2

    invoke-virtual {p0, v3, v2}, Lcom/com2us/arm/CArmLGU;->onResult(ZI)V

    .line 61
    :cond_0
    :goto_0
    return-void

    .line 49
    :cond_1
    :try_start_0
    iget-object v2, p0, Lcom/com2us/arm/CArmLGU;->mActivity:Landroid/app/Activity;

    new-instance v3, Landroid/content/Intent;

    const-class v4, Lcom/lgt/arm/ArmInterface;

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x1

    invoke-virtual {v2, v3, p0, v4}, Landroid/app/Activity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v1

    .line 51
    .local v1, "isBinding":Z
    if-nez v1, :cond_0

    .line 53
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/com2us/arm/CArmLGU;->mIsCustomError:Z

    .line 54
    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Lcom/com2us/arm/CArmLGU;->onResult(ZI)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 57
    .end local v1    # "isBinding":Z
    :catch_0
    move-exception v0

    .line 59
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method protected getDialogMessage(I)Ljava/lang/String;
    .locals 2
    .param p1, "errorCode"    # I

    .prologue
    .line 79
    iget-boolean v0, p0, Lcom/com2us/arm/CArmLGU;->mIsCustomError:Z

    if-nez v0, :cond_0

    .line 81
    packed-switch p1, :pswitch_data_0

    .line 120
    :goto_0
    :pswitch_0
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

    .line 84
    :pswitch_1
    const-string v0, "\uc0ac\uc6a9\uad8c\ud55c\uc744 \ud655\uc778\ud560 \uc218 \uc5c6\uc2b5\ub2c8\ub2e4. \ud734\ub300\ud3f0\uc758 \ucee8\ud150\uce20\uad00\ub9ac\uc790->\uc5b4\ud50c\ub9ac\ucf00\uc774\uc158 \uba54\ub274\uc5d0\uc11c com.lgt.arm\uc744 \ub2e4\uc2dc \uc124\uce58\ud574 \uc8fc\uc138\uc694(4)"

    goto :goto_1

    .line 86
    :pswitch_2
    const-string v0, "\uc0ac\uc6a9\uad8c\ud55c\uc774 \ud655\uc778\ub418\uc9c0 \uc54a\uc558\uc2b5\ub2c8\ub2e4. \ub2e4\uc2dc \uc2dc\ub3c4\ud574 \uc8fc\uc138\uc694.(8)"

    goto :goto_1

    .line 88
    :pswitch_3
    const-string v0, "\uad6c\ub9e4\uc774\ub825\uc774 \ud655\uc778\ub418\uc9c0 \uc54a\uc558\uc2b5\ub2c8\ub2e4. \uace0\uac1d\uc13c\ud130(019114)\ub85c \ubb38\uc758\ud558\uc138\uc694(9)"

    goto :goto_1

    .line 90
    :pswitch_4
    const-string v0, "OZ \uc2a4\ud1a0\uc5b4 \uc0ac\uc6a9\uad8c\ud55c\uc774 \ub4f1\ub85d\ub418\uc9c0 \uc54a\uc558\uc2b5\ub2c8\ub2e4. \uac00\uc785 \ud6c4 \uc774\uc6a9\ud574\uc8fc\uc138\uc694(A)"

    goto :goto_1

    .line 92
    :pswitch_5
    const-string v0, " \uc0ac\uc6a9\uad8c\ud55c \ud655\uc778 \uc2dc\uac04\uc744 \ucd08\uacfc\ud558\uc600\uc2b5\ub2c8\ub2e4. \ub2e4\uc2dc \uc2dc\ub3c4\ud574\uc8fc\uc138\uc694(C)"

    goto :goto_1

    .line 94
    :pswitch_6
    const-string v0, "\uc5b4\ud50c\ub9ac\ucf00\uc774\uc158\uc758 \uc0ac\uc6a9\uad8c\ud55c\uc774 \ub4f1\ub85d\ub418\uc9c0 \uc54a\uc558\uc2b5\ub2c8\ub2e4. \uace0\uac1d\uc13c\ud130(019114)\ub85c \ubb38\uc758\ud558\uc138\uc694(D)"

    goto :goto_1

    .line 96
    :pswitch_7
    const-string v0, "\uc0ac\uc6a9\uad8c\ud55c\uc744 \ud655\uc778\ud560 \uc218 \uc5c6\uc2b5\ub2c8\ub2e4. \ub2e4\uc2dc \uc2dc\ub3c4\ud574 \uc8fc\uc138\uc694 (E)"

    goto :goto_1

    .line 98
    :pswitch_8
    const-string v0, "\ub2e8\ub9d0\uc758 \uc0ac\uc6a9\uad8c\ud55c\uc744 \ud655\uc778\ud560 \uc218 \uc5c6\uc2b5\ub2c8\ub2e4.(11)"

    goto :goto_1

    .line 100
    :pswitch_9
    const-string v0, "\uc5b4\ud50c\ub9ac\ucf00\uc774\uc158\uc758 \uc0ac\uc6a9\uad8c\ud55c\uc744 \ud655\uc778\ud560 \uc218 \uc5c6\uc2b5\ub2c8\ub2e4. \uace0\uac1d\uc13c\ud130(019114)\ub85c \ubb38\uc758\ud558\uc138\uc694(12)"

    goto :goto_1

    .line 102
    :pswitch_a
    const-string v0, "\uc11c\ube44\uc2a4 \uc5f0\uacb0\uc774 \uc5b4\ub835\uc2b5\ub2c8\ub2e4. \ub124\ud2b8\uc6cc\ud06c\ub97c \uc0ac\uc6a9 \uac00\ub2a5\ud558\ub3c4\ub85d \uc124\uc815\ud55c \ub2e4\uc74c \ub2e4\uc2dc \uc2dc\ub3c4\ud574\uc8fc\uc138\uc694(13)"

    goto :goto_1

    .line 104
    :pswitch_b
    const-string v0, "\uc0ac\uc6a9\uad8c\ud55c\uc744 \ud655\uc778\ud560 \uc218 \uc5c6\uc2b5\ub2c8\ub2e4. \ud734\ub300\ud3f0\uc758 \ucee8\ud150\uce20\uad00\ub9ac\uc790->\uc5b4\ud50c\ub9ac\ucf00\uc774\uc158 \uba54\ub274\uc5d0\uc11c com.lgt.arm\uc744 \ub2e4\uc2dc \uc124\uce58\ud574 \uc8fc\uc138\uc694(14)"

    goto :goto_1

    .line 109
    :cond_0
    packed-switch p1, :pswitch_data_1

    goto :goto_0

    .line 112
    :pswitch_c
    const-string v0, "ARM \uc5f0\ub3d9\uc5d0 \uc2e4\ud328\ud588\uc2b5\ub2c8\ub2e4. \uc7a0\uc2dc\ud6c4\uc5d0 \ub2e4\uc2dc \uc2dc\ub3c4\ud574 \uc8fc\uc2ed\uc2dc\uc694."

    goto :goto_1

    .line 114
    :pswitch_d
    const-string v0, "ARM \uc11c\ube44\uc2a4 \uc2e4\ud589\uc5d0 \uc2e4\ud328\ud588\uc2b5\ub2c8\ub2e4. \uc7a0\uc2dc\ud6c4\uc5d0 \ub2e4\uc2dc \uc2dc\ub3c4\ud574 \uc8fc\uc2ed\uc2dc\uc694."

    goto :goto_1

    .line 116
    :pswitch_e
    const-string v0, "ArmId\uac00 \uc785\ub825\ub418\uc9c0 \uc54a\uc558\uc2b5\ub2c8\ub2e4. \uc785\ub825\ud55c \ub2e4\uc74c \uc0ac\uc6a9\ud574\uc8fc\uc138\uc694."

    goto :goto_1

    .line 81
    nop

    :pswitch_data_0
    .packed-switch -0xffffffc
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_0
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_0
        :pswitch_0
        :pswitch_8
        :pswitch_9
        :pswitch_a
        :pswitch_b
    .end packed-switch

    .line 109
    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_c
        :pswitch_d
        :pswitch_e
    .end packed-switch
.end method

.method protected getDialogTitle(I)Ljava/lang/String;
    .locals 1
    .param p1, "errorCode"    # I

    .prologue
    .line 73
    const-string v0, "ARM \uc778\uc99d \uc2e4\ud328"

    return-object v0
.end method

.method public getVersion()I
    .locals 1

    .prologue
    .line 34
    const/16 v0, 0xca

    return v0
.end method

.method protected onRelease()V
    .locals 1

    .prologue
    .line 66
    iget-object v0, p0, Lcom/com2us/arm/CArmLGU;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0, p0}, Landroid/app/Activity;->unbindService(Landroid/content/ServiceConnection;)V

    .line 67
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/arm/CArmLGU;->mArmInterface:Lcom/lgt/arm/ArmInterface;

    .line 68
    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 6
    .param p1, "name"    # Landroid/content/ComponentName;
    .param p2, "boundService"    # Landroid/os/IBinder;

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 132
    invoke-static {p2}, Lcom/lgt/arm/ArmInterface$Stub;->asInterface(Landroid/os/IBinder;)Lcom/lgt/arm/ArmInterface;

    move-result-object v2

    iput-object v2, p0, Lcom/com2us/arm/CArmLGU;->mArmInterface:Lcom/lgt/arm/ArmInterface;

    .line 136
    :try_start_0
    iget-object v2, p0, Lcom/com2us/arm/CArmLGU;->mArmInterface:Lcom/lgt/arm/ArmInterface;

    iget-object v3, p0, Lcom/com2us/arm/CArmLGU;->mArmId:Ljava/lang/String;

    invoke-interface {v2, v3}, Lcom/lgt/arm/ArmInterface;->executeArm(Ljava/lang/String;)I

    move-result v1

    .line 137
    .local v1, "resultCode":I
    if-ne v1, v4, :cond_0

    .line 140
    const/4 v2, 0x1

    const/4 v3, -0x1

    invoke-virtual {p0, v2, v3}, Lcom/com2us/arm/CArmLGU;->onResult(ZI)V

    .line 155
    .end local v1    # "resultCode":I
    :goto_0
    return-void

    .line 145
    .restart local v1    # "resultCode":I
    :cond_0
    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Lcom/com2us/arm/CArmLGU;->onResult(ZI)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 148
    .end local v1    # "resultCode":I
    :catch_0
    move-exception v0

    .line 150
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 152
    iput-boolean v4, p0, Lcom/com2us/arm/CArmLGU;->mIsCustomError:Z

    .line 153
    invoke-virtual {p0, v5, v4}, Lcom/com2us/arm/CArmLGU;->onResult(ZI)V

    goto :goto_0
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1
    .param p1, "name"    # Landroid/content/ComponentName;

    .prologue
    .line 160
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/arm/CArmLGU;->mArmInterface:Lcom/lgt/arm/ArmInterface;

    .line 161
    return-void
.end method

.method protected setDialog(Landroid/app/AlertDialog$Builder;)V
    .locals 0
    .param p1, "dialogBuilder"    # Landroid/app/AlertDialog$Builder;

    .prologue
    .line 127
    return-void
.end method
