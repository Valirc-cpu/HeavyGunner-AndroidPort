.class Lcom/com2us/hub/activity/ek;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLogout;


# instance fields
.field private final synthetic a:Landroid/app/Activity;

.field final synthetic a:Lcom/com2us/hub/activity/ActivityMyInfo;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityMyInfo;Landroid/app/Activity;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ek;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    iput-object p2, p0, Lcom/com2us/hub/activity/ek;->a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ek;)Lcom/com2us/hub/activity/ActivityMyInfo;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ek;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    return-object v0
.end method


# virtual methods
.method public onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/ek;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    new-instance v1, Lcom/com2us/hub/activity/em;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/em;-><init>(Lcom/com2us/hub/activity/ek;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityMyInfo;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onSuccess(Lcom/com2us/hub/api/resource/User;)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/ek;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    new-instance v1, Lcom/com2us/hub/activity/el;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/el;-><init>(Lcom/com2us/hub/activity/ek;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityMyInfo;->runOnUiThread(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ek;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/com2us/hub/facebook/SessionStore;->clear(Landroid/content/Context;)V

    return-void
.end method
