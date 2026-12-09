.class Lcom/com2us/module/push/ShowMsgActivity$pushDialog$1;
.super Ljava/lang/Object;
.source "ShowMsgActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/module/push/ShowMsgActivity$pushDialog;->onTouchEvent(Landroid/view/MotionEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/com2us/module/push/ShowMsgActivity$pushDialog;


# direct methods
.method constructor <init>(Lcom/com2us/module/push/ShowMsgActivity$pushDialog;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/module/push/ShowMsgActivity$pushDialog$1;->this$1:Lcom/com2us/module/push/ShowMsgActivity$pushDialog;

    .line 232
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 235
    iget-object v0, p0, Lcom/com2us/module/push/ShowMsgActivity$pushDialog$1;->this$1:Lcom/com2us/module/push/ShowMsgActivity$pushDialog;

    iget-object v0, v0, Lcom/com2us/module/push/ShowMsgActivity$pushDialog;->dialogIntent:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/module/push/PushConfig;->strPostDataBuilder(Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/module/push/PushConfig;->sendToServer(Ljava/lang/String;)Ljava/lang/String;

    .line 236
    return-void
.end method
