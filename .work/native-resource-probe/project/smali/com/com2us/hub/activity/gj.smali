.class Lcom/com2us/hub/activity/gj;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendSearch;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

.field private final synthetic a:Ljava/lang/String;

.field private final synthetic a:Lorg/json/JSONArray;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;Lorg/json/JSONArray;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/gj;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    iput-object p2, p0, Lcom/com2us/hub/activity/gj;->a:Lorg/json/JSONArray;

    iput-object p3, p0, Lcom/com2us/hub/activity/gj;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/gj;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/gj;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    return-object v0
.end method


# virtual methods
.method public onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onSuccess(Ljava/util/ArrayList;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/com2us/hub/api/resource/User;",
            ">;)V"
        }
    .end annotation

    const/4 v6, -0x1

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/com2us/hub/activity/gj;->a:Lorg/json/JSONArray;

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    new-array v3, v0, [I

    iget-object v0, p0, Lcom/com2us/hub/activity/gj;->a:Lorg/json/JSONArray;

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    new-array v5, v0, [I

    iget-object v0, p0, Lcom/com2us/hub/activity/gj;->a:Lorg/json/JSONArray;

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    new-array v4, v0, [Lcom/com2us/hub/api/resource/User;

    move v0, v1

    :goto_0
    array-length v2, v3

    if-lt v0, v2, :cond_0

    move v0, v1

    :goto_1
    array-length v2, v5

    if-lt v0, v2, :cond_1

    move v0, v1

    :goto_2
    array-length v2, v4

    if-lt v0, v2, :cond_2

    move v2, v1

    move v6, v1

    move v7, v1

    :goto_3
    iget-object v0, p0, Lcom/com2us/hub/activity/gj;->a:Lorg/json/JSONArray;

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lt v7, v0, :cond_3

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/gj;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/app/Activity;

    move-result-object v6

    new-instance v0, Lcom/com2us/hub/activity/gk;

    iget-object v2, p0, Lcom/com2us/hub/activity/gj;->a:Ljava/lang/String;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/com2us/hub/activity/gk;-><init>(Lcom/com2us/hub/activity/gj;Ljava/lang/String;[I[Lcom/com2us/hub/api/resource/User;[I)V

    invoke-virtual {v6, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :goto_4
    return-void

    :cond_0
    aput v6, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    aput v6, v5, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    aput-object v2, v4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_3
    move v8, v1

    move v9, v1

    :goto_5
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v9, v0, :cond_4

    :goto_6
    if-eqz v8, :cond_5

    aput v7, v3, v6

    add-int/lit8 v6, v6, 0x1

    move v0, v2

    move v2, v6

    :goto_7
    add-int/lit8 v6, v7, 0x1

    move v7, v6

    move v6, v2

    move v2, v0

    goto :goto_3

    :cond_4
    :try_start_1
    invoke-virtual {p1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->email:Ljava/lang/String;

    iget-object v10, p0, Lcom/com2us/hub/activity/gj;->a:Lorg/json/JSONArray;

    invoke-virtual {v10, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    const-string v11, "uid"

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 v8, 0x1

    invoke-virtual {p1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    aput-object v0, v4, v6
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_6

    :catch_0
    move-exception v0

    move v0, v8

    :goto_8
    add-int/lit8 v8, v9, 0x1

    move v9, v8

    move v8, v0

    goto :goto_5

    :cond_5
    aput v7, v5, v2

    add-int/lit8 v0, v2, 0x1

    move v2, v6

    goto :goto_7

    :catch_1
    move-exception v0

    goto :goto_4

    :cond_6
    move v0, v8

    goto :goto_8
.end method
