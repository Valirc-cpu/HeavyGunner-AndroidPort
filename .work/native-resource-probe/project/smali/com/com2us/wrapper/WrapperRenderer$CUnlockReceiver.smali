.class Lcom/com2us/wrapper/WrapperRenderer$CUnlockReceiver;
.super Landroid/content/BroadcastReceiver;
.source "WrapperRenderer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/wrapper/WrapperRenderer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CUnlockReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/wrapper/WrapperRenderer;


# direct methods
.method private constructor <init>(Lcom/com2us/wrapper/WrapperRenderer;)V
    .locals 0

    .prologue
    .line 554
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperRenderer$CUnlockReceiver;->this$0:Lcom/com2us/wrapper/WrapperRenderer;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/com2us/wrapper/WrapperRenderer;Lcom/com2us/wrapper/WrapperRenderer$CUnlockReceiver;)V
    .locals 0

    .prologue
    .line 554
    invoke-direct {p0, p1}, Lcom/com2us/wrapper/WrapperRenderer$CUnlockReceiver;-><init>(Lcom/com2us/wrapper/WrapperRenderer;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 559
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 560
    .local v0, "action":Ljava/lang/String;
    const-string v1, "android.intent.action.USER_PRESENT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 562
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer$CUnlockReceiver;->this$0:Lcom/com2us/wrapper/WrapperRenderer;

    invoke-virtual {v1}, Lcom/com2us/wrapper/WrapperRenderer;->onResumeClet()V

    .line 564
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer$CUnlockReceiver;->this$0:Lcom/com2us/wrapper/WrapperRenderer;

    iget-object v1, v1, Lcom/com2us/wrapper/WrapperRenderer;->unlockReceiver:Lcom/com2us/wrapper/WrapperRenderer$CUnlockReceiver;

    if-eqz v1, :cond_0

    .line 566
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer$CUnlockReceiver;->this$0:Lcom/com2us/wrapper/WrapperRenderer;

    iget-object v1, v1, Lcom/com2us/wrapper/WrapperRenderer;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v2, p0, Lcom/com2us/wrapper/WrapperRenderer$CUnlockReceiver;->this$0:Lcom/com2us/wrapper/WrapperRenderer;

    iget-object v2, v2, Lcom/com2us/wrapper/WrapperRenderer;->unlockReceiver:Lcom/com2us/wrapper/WrapperRenderer$CUnlockReceiver;

    invoke-virtual {v1, v2}, Lcom/com2us/wrapper/WrapperActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 567
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer$CUnlockReceiver;->this$0:Lcom/com2us/wrapper/WrapperRenderer;

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/com2us/wrapper/WrapperRenderer;->unlockReceiver:Lcom/com2us/wrapper/WrapperRenderer$CUnlockReceiver;

    .line 570
    :cond_0
    return-void
.end method
