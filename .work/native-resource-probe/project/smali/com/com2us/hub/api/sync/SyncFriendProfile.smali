.class public Lcom/com2us/hub/api/sync/SyncFriendProfile;
.super Ljava/lang/Object;


# instance fields
.field a:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/com2us/hub/api/sync/SyncFriendProfile;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;)Lcom/com2us/hub/api/resource/User;
    .locals 3

    const/4 v1, 0x0

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryWSFriend;

    invoke-direct {v0}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;-><init>()V

    invoke-virtual {v0, p1, p2, v1, v1}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;->friendProfile(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;II)Ljava/util/HashMap;

    move-result-object v2

    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "100"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v1, Lcom/com2us/hub/api/resource/User;

    invoke-direct {v1}, Lcom/com2us/hub/api/resource/User;-><init>()V

    const-string v0, "opponentuid"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    const-string v0, "nickname"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    const-string v0, "pubavatar"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    const-string v0, "privavatar"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/User;->privavatar:Ljava/lang/String;

    const-string v0, "friendtype"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/User;->friendtype:Ljava/lang/String;

    const-string v0, "status"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    const-string v0, "comment"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/User;->comment:Ljava/lang/String;

    const-string v0, "country"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/User;->countryCode:Ljava/lang/String;

    const-string v0, "gender"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/User;->gender:Ljava/lang/String;

    const-string v0, "bloodtype"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/User;->bloodtype:Ljava/lang/String;

    move-object v0, v1

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
