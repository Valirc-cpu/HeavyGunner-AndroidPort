.class Lcom/com2us/hub/activity/q;
.super Landroid/os/Handler;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityAccountEditRegion;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityAccountEditRegion;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/q;->a:Lcom/com2us/hub/activity/ActivityAccountEditRegion;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    :goto_0
    return-void

    :pswitch_0
    iget-object v0, p0, Lcom/com2us/hub/activity/q;->a:Lcom/com2us/hub/activity/ActivityAccountEditRegion;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->a(Lcom/com2us/hub/activity/ActivityAccountEditRegion;)Lcom/com2us/hub/activity/CountryFlagAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/CountryFlagAdapter;->recycle()V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
