.class public Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;
.super Lcom/com2us/hub/facebook/BaseRequestListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "FriendsRequestListener"
.end annotation


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;


# direct methods
.method public constructor <init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    invoke-direct {p0}, Lcom/com2us/hub/facebook/BaseRequestListener;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    return-object v0
.end method


# virtual methods
.method public onComplete(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 5

    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const-string v0, ""

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lt v1, v3, :cond_0

    new-instance v1, Lcom/com2us/hub/api/async/AsyncFriendSearch;

    iget-object v3, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    invoke-static {v3}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/app/Activity;

    move-result-object v3

    new-instance v4, Lcom/com2us/hub/activity/gj;

    invoke-direct {v4, p0, v2, p1}, Lcom/com2us/hub/activity/gj;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;Lorg/json/JSONArray;Ljava/lang/String;)V

    invoke-direct {v1, v3, v4}, Lcom/com2us/hub/api/async/AsyncFriendSearch;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendSearch;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v2

    sget-object v3, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->Facebook:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    invoke-virtual {v1, v2, v0, v3}, Lcom/com2us/hub/api/async/AsyncFriendSearch;->request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;)V

    :goto_1
    return-void

    :cond_0
    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-lez v1, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "|"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "uid"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_1
.end method

.method public onFacebookError(Lcom/com2us/hub/facebook/FacebookError;)V
    .locals 0

    return-void
.end method
