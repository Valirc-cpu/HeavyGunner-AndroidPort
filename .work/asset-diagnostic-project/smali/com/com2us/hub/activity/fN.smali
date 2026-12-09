.class Lcom/com2us/hub/activity/fN;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;


# instance fields
.field private final synthetic a:I

.field private final synthetic a:Landroid/widget/ListView;

.field final synthetic a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

.field private final synthetic a:Lcom/com2us/hub/activity/gW;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;Lcom/com2us/hub/activity/gW;ILandroid/widget/ListView;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/fN;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    iput-object p2, p0, Lcom/com2us/hub/activity/fN;->a:Lcom/com2us/hub/activity/gW;

    iput p3, p0, Lcom/com2us/hub/activity/fN;->a:I

    iput-object p4, p0, Lcom/com2us/hub/activity/fN;->a:Landroid/widget/ListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAlreadyAcceptBeforeCancel(Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;Ljava/lang/String;)V
    .locals 5

    iget-object v0, p0, Lcom/com2us/hub/activity/fN;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/fP;

    iget-object v2, p0, Lcom/com2us/hub/activity/fN;->a:Lcom/com2us/hub/activity/gW;

    iget v3, p0, Lcom/com2us/hub/activity/fN;->a:I

    iget-object v4, p0, Lcom/com2us/hub/activity/fN;->a:Landroid/widget/ListView;

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/com2us/hub/activity/fP;-><init>(Lcom/com2us/hub/activity/fN;Lcom/com2us/hub/activity/gW;ILandroid/widget/ListView;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onAlreadyCancelBeforeAccept(Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    iget-object v0, p0, Lcom/com2us/hub/activity/fN;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/fQ;

    iget-object v2, p0, Lcom/com2us/hub/activity/fN;->a:Lcom/com2us/hub/activity/gW;

    iget v3, p0, Lcom/com2us/hub/activity/fN;->a:I

    iget-object v4, p0, Lcom/com2us/hub/activity/fN;->a:Landroid/widget/ListView;

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/com2us/hub/activity/fQ;-><init>(Lcom/com2us/hub/activity/fN;Lcom/com2us/hub/activity/gW;ILandroid/widget/ListView;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    iget-object v0, p0, Lcom/com2us/hub/activity/fN;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/fR;

    iget-object v2, p0, Lcom/com2us/hub/activity/fN;->a:Lcom/com2us/hub/activity/gW;

    iget v3, p0, Lcom/com2us/hub/activity/fN;->a:I

    iget-object v4, p0, Lcom/com2us/hub/activity/fN;->a:Landroid/widget/ListView;

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/com2us/hub/activity/fR;-><init>(Lcom/com2us/hub/activity/fN;Lcom/com2us/hub/activity/gW;ILandroid/widget/ListView;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;)V
    .locals 5

    iget-object v0, p0, Lcom/com2us/hub/activity/fN;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/fO;

    iget-object v2, p0, Lcom/com2us/hub/activity/fN;->a:Lcom/com2us/hub/activity/gW;

    iget v3, p0, Lcom/com2us/hub/activity/fN;->a:I

    iget-object v4, p0, Lcom/com2us/hub/activity/fN;->a:Landroid/widget/ListView;

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/com2us/hub/activity/fO;-><init>(Lcom/com2us/hub/activity/fN;Lcom/com2us/hub/activity/gW;ILandroid/widget/ListView;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
