.class Lcom/com2us/module/push/ShowMsgActivity$3$1;
.super Ljava/lang/Object;
.source "ShowMsgActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/module/push/ShowMsgActivity$3;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/com2us/module/push/ShowMsgActivity$3;

.field private final synthetic val$intent:Landroid/content/Intent;


# direct methods
.method constructor <init>(Lcom/com2us/module/push/ShowMsgActivity$3;Landroid/content/Intent;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/module/push/ShowMsgActivity$3$1;->this$1:Lcom/com2us/module/push/ShowMsgActivity$3;

    iput-object p2, p0, Lcom/com2us/module/push/ShowMsgActivity$3$1;->val$intent:Landroid/content/Intent;

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 144
    iget-object v0, p0, Lcom/com2us/module/push/ShowMsgActivity$3$1;->val$intent:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/module/push/PushConfig;->strPostDataBuilder(Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/module/push/PushConfig;->sendToServer(Ljava/lang/String;)Ljava/lang/String;

    .line 145
    return-void
.end method
