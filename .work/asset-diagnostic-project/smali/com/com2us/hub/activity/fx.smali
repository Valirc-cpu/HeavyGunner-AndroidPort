.class Lcom/com2us/hub/activity/fx;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;

.field private final synthetic a:Lcom/com2us/hub/api/resource/CurrentUser;

.field private final synthetic a:Ljava/lang/Integer;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;Ljava/lang/Integer;Lcom/com2us/hub/api/resource/CurrentUser;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/fx;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;

    iput-object p2, p0, Lcom/com2us/hub/activity/fx;->a:Ljava/lang/Integer;

    iput-object p3, p0, Lcom/com2us/hub/activity/fx;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/fx;)Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/fx;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/com2us/hub/activity/fx;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/fx;->a:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/rosemary/RosemaryWSFriend;

    invoke-direct {v1}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;-><init>()V

    iget-object v2, p0, Lcom/com2us/hub/activity/fx;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    iget-object v3, v0, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->requestfrom:Ljava/lang/String;

    invoke-static {v0}, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->getEnum(Ljava/lang/String;)Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    move-result-object v0

    invoke-virtual {v1, v2, v3, v0}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;->friendRequest(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;)Ljava/util/HashMap;

    move-result-object v1

    const-string v0, "result"

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "result"

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "100"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/fx;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;

    new-instance v1, Lcom/com2us/hub/activity/fy;

    iget-object v2, p0, Lcom/com2us/hub/activity/fx;->a:Ljava/lang/Integer;

    invoke-direct {v1, p0, v2}, Lcom/com2us/hub/activity/fy;-><init>(Lcom/com2us/hub/activity/fx;Ljava/lang/Integer;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    const-string v0, "result"

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "result"

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "300"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    :cond_2
    iget-object v0, p0, Lcom/com2us/hub/activity/fx;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;

    new-instance v1, Lcom/com2us/hub/activity/fz;

    iget-object v2, p0, Lcom/com2us/hub/activity/fx;->a:Ljava/lang/Integer;

    invoke-direct {v1, p0, v2}, Lcom/com2us/hub/activity/fz;-><init>(Lcom/com2us/hub/activity/fx;Ljava/lang/Integer;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method
