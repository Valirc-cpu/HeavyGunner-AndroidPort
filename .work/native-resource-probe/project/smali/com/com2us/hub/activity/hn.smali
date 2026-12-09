.class Lcom/com2us/hub/activity/hn;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:I

.field private final synthetic a:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;)V
    .locals 0

    iput p1, p0, Lcom/com2us/hub/activity/hn;->a:I

    iput-object p2, p0, Lcom/com2us/hub/activity/hn;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget v0, p0, Lcom/com2us/hub/activity/hn;->a:I

    packed-switch v0, :pswitch_data_0

    :goto_0
    :pswitch_0
    return-void

    :pswitch_1
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/com2us/hub/api/ui/Dashboard;->open(I)Z

    goto :goto_0

    :pswitch_2
    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/com2us/hub/api/ui/Dashboard;->startSearchFriendsPage(Landroid/app/Activity;)Z

    goto :goto_0

    :pswitch_3
    new-instance v0, Lcom/com2us/hub/api/resource/User;

    invoke-direct {v0}, Lcom/com2us/hub/api/resource/User;-><init>()V

    iget-object v1, p0, Lcom/com2us/hub/activity/hn;->a:Ljava/lang/String;

    iput-object v1, v0, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    sget-object v1, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/com2us/hub/api/ui/Dashboard;->startProfilePage(Landroid/app/Activity;Lcom/com2us/hub/api/resource/User;)Z

    goto :goto_0

    :pswitch_4
    const/4 v0, 0x2

    invoke-static {v0}, Lcom/com2us/hub/api/ui/Dashboard;->open(I)Z

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method
