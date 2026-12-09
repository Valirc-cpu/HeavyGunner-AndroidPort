.class Lcom/com2us/hub/activity/ea;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityMyInfo;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityMyInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ea;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    packed-switch p2, :pswitch_data_0

    :goto_0
    :pswitch_0
    return-void

    :pswitch_1
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/com2us/hub/activity/ea;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    const-class v2, Lcom/com2us/hub/activity/ActivityDirectMessage;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/ea;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    invoke-virtual {v1, v0}, Lcom/com2us/hub/activity/ActivityMyInfo;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
