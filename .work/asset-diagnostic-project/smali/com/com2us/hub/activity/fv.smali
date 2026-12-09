.class Lcom/com2us/hub/activity/fv;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/widget/AdapterView$OnItemClickListener;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/fv;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/fv;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v0

    invoke-virtual {v0, p3}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v1, v0, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, v0, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    const-string v2, ""

    if-eq v1, v2, :cond_0

    iget-object v1, p0, Lcom/com2us/hub/activity/fv;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;

    invoke-static {v1, v0}, Lcom/com2us/hub/api/ui/Dashboard;->startProfilePage(Landroid/app/Activity;Lcom/com2us/hub/api/resource/User;)Z
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
