.class Lcom/com2us/hub/activity/z;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/y;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/y;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/z;->a:Lcom/com2us/hub/activity/y;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    packed-switch p2, :pswitch_data_0

    :goto_0
    return-void

    :pswitch_0
    const-string v0, "mj"

    const-string v1, "\ud648\uc73c\ub85c\uac00"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :pswitch_1
    const-string v0, "mj"

    const-string v1, "\ud3b8\uc9c0\ub97c \ubcf4\ub0b4\uc790"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/com2us/hub/activity/z;->a:Lcom/com2us/hub/activity/y;

    invoke-static {v1}, Lcom/com2us/hub/activity/y;->a(Lcom/com2us/hub/activity/y;)Lcom/com2us/hub/activity/ActivityDirectMessage;

    move-result-object v1

    const-class v2, Lcom/com2us/hub/activity/ActivityDirectMessageWrite;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/z;->a:Lcom/com2us/hub/activity/y;

    invoke-static {v1}, Lcom/com2us/hub/activity/y;->a(Lcom/com2us/hub/activity/y;)Lcom/com2us/hub/activity/ActivityDirectMessage;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/com2us/hub/activity/ActivityDirectMessage;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    :pswitch_2
    const-string v0, "mj"

    const-string v1, "\ud3b8\uc9c0\ub97c \uc9c0\uc6b0\uc790"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method
