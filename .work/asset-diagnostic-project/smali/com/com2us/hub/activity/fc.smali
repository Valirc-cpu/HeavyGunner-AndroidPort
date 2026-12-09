.class Lcom/com2us/hub/activity/fc;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/activity/ActivitySearchFriends$Entry;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivitySearchFriends;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivitySearchFriends;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/fc;->a:Lcom/com2us/hub/activity/ActivitySearchFriends;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getIconWithDrawableResourceId()I
    .locals 1

    const-string v0, "R.drawable.hub_find_icon_facebook"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public getNameWithString()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/fc;->a:Lcom/com2us/hub/activity/ActivitySearchFriends;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivitySearchFriends;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "R.string.HUB_FINDFRIENDS_MENU_FACEBOOK"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public run()V
    .locals 3

    new-instance v0, Landroid/content/Intent;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getMainActivity()Landroid/app/Activity;

    move-result-object v1

    const-class v2, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/fc;->a:Lcom/com2us/hub/activity/ActivitySearchFriends;

    invoke-virtual {v1, v0}, Lcom/com2us/hub/activity/ActivitySearchFriends;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
