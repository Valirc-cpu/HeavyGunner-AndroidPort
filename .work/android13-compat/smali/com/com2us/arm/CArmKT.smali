.class public Lcom/com2us/arm/CArmKT;
.super Lcom/com2us/arm/CArmBase;
.source "CArmKT.java"


# instance fields
.field private final ARM_KT_VERSION:I


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lcom/com2us/arm/CArmCreator$IArmCallback;)V
    .locals 1
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "armCallback"    # Lcom/com2us/arm/CArmCreator$IArmCallback;

    .prologue
    .line 15
    invoke-direct {p0, p1, p2}, Lcom/com2us/arm/CArmBase;-><init>(Landroid/app/Activity;Lcom/com2us/arm/CArmCreator$IArmCallback;)V

    .line 11
    const/16 v0, 0xca

    iput v0, p0, Lcom/com2us/arm/CArmKT;->ARM_KT_VERSION:I

    .line 16
    return-void
.end method


# virtual methods
.method public excute()V
    .locals 2

    .prologue
    .line 27
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/arm/CArmKT$1;

    invoke-direct {v1, p0}, Lcom/com2us/arm/CArmKT$1;-><init>(Lcom/com2us/arm/CArmKT;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 74
    .local v0, "delayThread":Ljava/lang/Thread;
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 75
    return-void
.end method

.method protected getDialogMessage(I)Ljava/lang/String;
    .locals 2
    .param p1, "errorCode"    # I

    .prologue
    .line 89
    packed-switch p1, :pswitch_data_0

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\uae30\ud0c0 \uc624\ub958\uc785\ub2c8\ub2e4.("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    .line 92
    :pswitch_0
    const-string v0, "\ubd88\ubc95 \ubcf5\uc81c \uc5b4\ud50c\ub9ac\ucf00\uc774\uc158\uc785\ub2c8\ub2e4."

    goto :goto_0

    .line 94
    :pswitch_1
    const-string v0, "\uc798\ubabb\ub41c Context\uc785\ub2c8\ub2e4. \ub2e4\uc2dc \uc2e4\ud589\ud574\uc8fc\uc138\uc694."

    goto :goto_0

    .line 96
    :pswitch_2
    const-string v0, "\uc62c\ub808 \ub9c8\ucf13\uc774 \uc124\uce58\ub418\uc9c0 \uc54a\uc558\uc2b5\ub2c8\ub2e4. \uc124\uce58 \ud6c4 \ub2e4\uc2dc \uc2e4\ud589\ud574\uc8fc\uc138\uc694."

    goto :goto_0

    .line 98
    :pswitch_3
    const-string v0, "\ubd88\ubc95 \ubcf5\uc81c \ubc29\uc9c0 \uae30\ub2a5 \ucd08\uae30\ud654\uc5d0 \uc2e4\ud328\ud588\uc2b5\ub2c8\ub2e4. \uc7a0\uc2dc \ud6c4 \ub2e4\uc2dc \uc2e4\ud589\ud574\uc8fc\uc138\uc694."

    goto :goto_0

    .line 100
    :pswitch_4
    const-string v0, "\uc54c \uc218 \uc5c6\ub294 \uc624\ub958\uc785\ub2c8\ub2e4."

    goto :goto_0

    .line 89
    :pswitch_data_0
    .packed-switch -0x5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected getDialogTitle(I)Ljava/lang/String;
    .locals 1
    .param p1, "errorCode"    # I

    .prologue
    .line 83
    const-string v0, "ARM \uc778\uc99d \uc2e4\ud328"

    return-object v0
.end method

.method public getVersion()I
    .locals 1

    .prologue
    .line 21
    const/16 v0, 0xca

    return v0
.end method

.method protected onRelease()V
    .locals 0

    .prologue
    .line 78
    return-void
.end method

.method protected setDialog(Landroid/app/AlertDialog$Builder;)V
    .locals 0
    .param p1, "dialogBuilder"    # Landroid/app/AlertDialog$Builder;

    .prologue
    .line 106
    return-void
.end method
