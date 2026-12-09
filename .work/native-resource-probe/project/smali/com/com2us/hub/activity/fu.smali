.class Lcom/com2us/hub/activity/fu;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ft;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ft;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/fu;->a:Lcom/com2us/hub/activity/ft;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/fu;->a:Lcom/com2us/hub/activity/ft;

    invoke-static {v0}, Lcom/com2us/hub/activity/ft;->a(Lcom/com2us/hub/activity/ft;)Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->notifyDataSetChanged()V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
