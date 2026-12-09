.class Lcom/com2us/hub/activity/eq;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityMyInfoEdit;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityMyInfoEdit;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/eq;->a:Lcom/com2us/hub/activity/ActivityMyInfoEdit;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    packed-switch p2, :pswitch_data_0

    :goto_0
    :pswitch_0
    return-void

    :pswitch_1
    iget-object v0, p0, Lcom/com2us/hub/activity/eq;->a:Lcom/com2us/hub/activity/ActivityMyInfoEdit;

    const/4 v1, 0x5

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a(Lcom/com2us/hub/activity/ActivityMyInfoEdit;I)V

    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/com2us/hub/activity/eq;->a:Lcom/com2us/hub/activity/ActivityMyInfoEdit;

    const/4 v1, 0x6

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->b(Lcom/com2us/hub/activity/ActivityMyInfoEdit;I)V

    goto :goto_0

    :pswitch_3
    iget-object v0, p0, Lcom/com2us/hub/activity/eq;->a:Lcom/com2us/hub/activity/ActivityMyInfoEdit;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a(Lcom/com2us/hub/activity/ActivityMyInfoEdit;)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_0
    .end packed-switch
.end method
