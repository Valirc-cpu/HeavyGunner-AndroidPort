.class Lcom/com2us/module/push/NotificationMessage$1;
.super Ljava/lang/Object;
.source "NotificationMessage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/module/push/NotificationMessage;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/module/push/NotificationMessage;

.field private final synthetic val$data:Landroid/os/Bundle;


# direct methods
.method constructor <init>(Lcom/com2us/module/push/NotificationMessage;Landroid/os/Bundle;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/module/push/NotificationMessage$1;->this$0:Lcom/com2us/module/push/NotificationMessage;

    iput-object p2, p0, Lcom/com2us/module/push/NotificationMessage$1;->val$data:Landroid/os/Bundle;

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 29
    iget-object v0, p0, Lcom/com2us/module/push/NotificationMessage$1;->val$data:Landroid/os/Bundle;

    const-string v1, "bulk_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v0, ""

    iget-object v1, p0, Lcom/com2us/module/push/NotificationMessage$1;->val$data:Landroid/os/Bundle;

    const-string v2, "bulk_id"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 30
    iget-object v0, p0, Lcom/com2us/module/push/NotificationMessage$1;->val$data:Landroid/os/Bundle;

    invoke-static {v0}, Lcom/com2us/module/push/PushConfig;->strPostDataBuilder(Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/module/push/PushConfig;->sendToServer(Ljava/lang/String;)Ljava/lang/String;

    .line 32
    :cond_0
    return-void
.end method
