.class Lcom/com2us/hub/activity/fH;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequest;


# instance fields
.field private final synthetic a:I

.field private final synthetic a:Landroid/widget/ListView;

.field final synthetic a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

.field private final synthetic a:Lcom/com2us/hub/activity/gW;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;Lcom/com2us/hub/activity/gW;ILandroid/widget/ListView;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/fH;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    iput-object p2, p0, Lcom/com2us/hub/activity/fH;->a:Lcom/com2us/hub/activity/gW;

    iput p3, p0, Lcom/com2us/hub/activity/fH;->a:I

    iput-object p4, p0, Lcom/com2us/hub/activity/fH;->a:Landroid/widget/ListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAlreadyRequestFriendToMe(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    iget-object v0, p0, Lcom/com2us/hub/activity/fH;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/fJ;

    iget-object v2, p0, Lcom/com2us/hub/activity/fH;->a:Lcom/com2us/hub/activity/gW;

    iget v3, p0, Lcom/com2us/hub/activity/fH;->a:I

    iget-object v4, p0, Lcom/com2us/hub/activity/fH;->a:Landroid/widget/ListView;

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/com2us/hub/activity/fJ;-><init>(Lcom/com2us/hub/activity/fH;Lcom/com2us/hub/activity/gW;ILandroid/widget/ListView;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onAlreadyRequestFriendToYou(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    iget-object v0, p0, Lcom/com2us/hub/activity/fH;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/fK;

    iget-object v2, p0, Lcom/com2us/hub/activity/fH;->a:Lcom/com2us/hub/activity/gW;

    iget v3, p0, Lcom/com2us/hub/activity/fH;->a:I

    iget-object v4, p0, Lcom/com2us/hub/activity/fH;->a:Landroid/widget/ListView;

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/com2us/hub/activity/fK;-><init>(Lcom/com2us/hub/activity/fH;Lcom/com2us/hub/activity/gW;ILandroid/widget/ListView;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    iget-object v0, p0, Lcom/com2us/hub/activity/fH;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/fL;

    iget-object v2, p0, Lcom/com2us/hub/activity/fH;->a:Lcom/com2us/hub/activity/gW;

    iget v3, p0, Lcom/com2us/hub/activity/fH;->a:I

    iget-object v4, p0, Lcom/com2us/hub/activity/fH;->a:Landroid/widget/ListView;

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/com2us/hub/activity/fL;-><init>(Lcom/com2us/hub/activity/fH;Lcom/com2us/hub/activity/gW;ILandroid/widget/ListView;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;)V
    .locals 5

    iget-object v0, p0, Lcom/com2us/hub/activity/fH;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/fI;

    iget-object v2, p0, Lcom/com2us/hub/activity/fH;->a:Lcom/com2us/hub/activity/gW;

    iget v3, p0, Lcom/com2us/hub/activity/fH;->a:I

    iget-object v4, p0, Lcom/com2us/hub/activity/fH;->a:Landroid/widget/ListView;

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/com2us/hub/activity/fI;-><init>(Lcom/com2us/hub/activity/fH;Lcom/com2us/hub/activity/gW;ILandroid/widget/ListView;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
