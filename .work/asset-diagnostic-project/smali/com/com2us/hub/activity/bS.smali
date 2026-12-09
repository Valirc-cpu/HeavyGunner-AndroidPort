.class Lcom/com2us/hub/activity/bS;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/bS;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/bS;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/bS;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 6

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/com2us/hub/activity/bS;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    const-string v1, ""

    iget-object v2, p0, Lcom/com2us/hub/activity/bS;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    invoke-virtual {v2}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v4, "R.string.HUB_NETWORK_LOADING"

    invoke-static {v4}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lcom/com2us/hub/activity/bT;

    invoke-direct {v5, p0}, Lcom/com2us/hub/activity/bT;-><init>(Lcom/com2us/hub/activity/bS;)V

    move v4, v3

    invoke-static/range {v0 .. v5}, Landroid/app/ProgressDialog;->show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZZLandroid/content/DialogInterface$OnCancelListener;)Landroid/app/ProgressDialog;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/internal/UIAssistance;->showProgressDialog(Landroid/app/ProgressDialog;)Landroid/app/ProgressDialog;

    return-void
.end method
