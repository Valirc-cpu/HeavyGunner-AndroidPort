.class Lcom/com2us/hub/activity/i;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/i;->a:Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/i;)Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/i;->a:Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 2

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/j;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/j;-><init>(Lcom/com2us/hub/activity/i;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
