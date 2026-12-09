.class Lcom/com2us/HG/MainActivityTStore$ArmServiceListener;
.super Ljava/lang/Object;
.source "MainActivityTStore.java"

# interfaces
.implements Lcom/skt/arm/ArmListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/HG/MainActivityTStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ArmServiceListener"
.end annotation


# instance fields
.field private arm:Lcom/skt/arm/ArmManager;

.field final synthetic this$0:Lcom/com2us/HG/MainActivityTStore;


# direct methods
.method public constructor <init>(Lcom/com2us/HG/MainActivityTStore;)V
    .locals 0

    .prologue
    .line 75
    iput-object p1, p0, Lcom/com2us/HG/MainActivityTStore$ArmServiceListener;->this$0:Lcom/com2us/HG/MainActivityTStore;

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    return-void
.end method


# virtual methods
.method public onArmResult()V
    .locals 3

    .prologue
    .line 98
    const-string v0, "KDW"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onArmResult : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/com2us/HG/MainActivityTStore$ArmServiceListener;->arm:Lcom/skt/arm/ArmManager;

    iget v2, v2, Lcom/skt/arm/ArmManager;->nNetState:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    iget-object v0, p0, Lcom/com2us/HG/MainActivityTStore$ArmServiceListener;->arm:Lcom/skt/arm/ArmManager;

    iget v0, v0, Lcom/skt/arm/ArmManager;->nNetState:I

    sparse-switch v0, :sswitch_data_0

    .line 116
    const-string v0, "\uc608\uc0c1\uce58 \ubabb\ud55c \uc624\ub958\uc785\ub2c8\ub2e4. \ub2e4\uc2dc \uc2dc\ub3c4\ud574 \uc8fc\uc138\uc694."

    invoke-static {v0}, Lcom/com2us/HG/MainActivityTStore;->access$1(Ljava/lang/String;)V

    .line 117
    invoke-static {}, Lcom/com2us/HG/MainActivityTStore;->access$2()V

    .line 120
    :goto_0
    :sswitch_0
    return-void

    .line 106
    :sswitch_1
    const-string v0, "\uc11c\ube44\uc2a4 \uc5f0\uacb0\uc774 \uc5b4\ub835\uc2b5\ub2c8\ub2e4. \ub124\ud2b8\uc6cc\ud06c \uc124\uc815\uc744 WiFi \ub610\ub294 3G\ub85c \uc124\uc815\ud558\uc2dc\uace0 \uc7a0\uc2dc \ud6c4 \ub2e4\uc2dc \uc2dc\ub3c4\ud574\uc8fc\uc138\uc694."

    invoke-static {v0}, Lcom/com2us/HG/MainActivityTStore;->access$1(Ljava/lang/String;)V

    .line 107
    invoke-static {}, Lcom/com2us/HG/MainActivityTStore;->access$2()V

    goto :goto_0

    .line 112
    :sswitch_2
    const-string v0, "ARM Service\uac00 \uc874\uc7ac\ud558\uc9c0 \uc54a\uc2b5\ub2c8\ub2e4. \uc124\uce58 \ud6c4 \ub2e4\uc2dc \uc2dc\ub3c4\ud574 \uc8fc\uc138\uc694."

    invoke-static {v0}, Lcom/com2us/HG/MainActivityTStore;->access$1(Ljava/lang/String;)V

    .line 113
    invoke-static {}, Lcom/com2us/HG/MainActivityTStore;->access$2()V

    goto :goto_0

    .line 99
    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_0
        0x3 -> :sswitch_2
        0x14 -> :sswitch_1
    .end sparse-switch
.end method

.method public runArmService()Z
    .locals 2

    .prologue
    .line 81
    const-string v0, "KDW"

    const-string v1, "runArmService"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    iget-object v0, p0, Lcom/com2us/HG/MainActivityTStore$ArmServiceListener;->this$0:Lcom/com2us/HG/MainActivityTStore;

    invoke-static {v0}, Lcom/com2us/HG/MainActivityTStore;->access$0(Lcom/com2us/HG/MainActivityTStore;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 84
    const-string v0, "KDW"

    const-string v1, "AppID\uac00 NULL"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    const-string v0, "AppID\uac00 NULL\uc785\ub2c8\ub2e4."

    invoke-static {v0}, Lcom/com2us/HG/MainActivityTStore;->access$1(Ljava/lang/String;)V

    .line 86
    invoke-static {}, Lcom/com2us/HG/MainActivityTStore;->access$2()V

    .line 87
    const/4 v0, 0x0

    .line 93
    :goto_0
    return v0

    .line 89
    :cond_0
    const-string v0, "KDW"

    const-string v1, "runArmService 2"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    new-instance v0, Lcom/skt/arm/ArmManager;

    sget-object v1, Lcom/com2us/HG/MainActivityTStore;->mainactivity:Lcom/com2us/game/MainActivity;

    invoke-direct {v0, v1}, Lcom/skt/arm/ArmManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/com2us/HG/MainActivityTStore$ArmServiceListener;->arm:Lcom/skt/arm/ArmManager;

    .line 91
    iget-object v0, p0, Lcom/com2us/HG/MainActivityTStore$ArmServiceListener;->arm:Lcom/skt/arm/ArmManager;

    invoke-virtual {v0, p0}, Lcom/skt/arm/ArmManager;->setArmListener(Lcom/skt/arm/ArmListener;)V

    .line 92
    iget-object v0, p0, Lcom/com2us/HG/MainActivityTStore$ArmServiceListener;->arm:Lcom/skt/arm/ArmManager;

    iget-object v1, p0, Lcom/com2us/HG/MainActivityTStore$ArmServiceListener;->this$0:Lcom/com2us/HG/MainActivityTStore;

    invoke-static {v1}, Lcom/com2us/HG/MainActivityTStore;->access$0(Lcom/com2us/HG/MainActivityTStore;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/skt/arm/ArmManager;->ARM_Plugin_ExecuteARM(Ljava/lang/String;)V

    .line 93
    const/4 v0, 0x1

    goto :goto_0
.end method
