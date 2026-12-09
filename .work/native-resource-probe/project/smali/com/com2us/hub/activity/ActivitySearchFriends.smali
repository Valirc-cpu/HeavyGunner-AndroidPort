.class public Lcom/com2us/hub/activity/ActivitySearchFriends;
.super Landroid/app/Activity;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/activity/ActivitySearchFriends$Entry;,
        Lcom/com2us/hub/activity/ActivitySearchFriends$a;
    }
.end annotation


# static fields
.field private static final a:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected getEntries()[Lcom/com2us/hub/activity/ActivitySearchFriends$Entry;
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/com2us/hub/activity/ActivitySearchFriends$Entry;

    const/4 v1, 0x0

    new-instance v2, Lcom/com2us/hub/activity/fb;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/fb;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriends;)V

    aput-object v2, v0, v1

    const/4 v1, 0x1

    new-instance v2, Lcom/com2us/hub/activity/fc;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/fc;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriends;)V

    aput-object v2, v0, v1

    const/4 v1, 0x2

    new-instance v2, Lcom/com2us/hub/activity/fd;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/fd;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriends;)V

    aput-object v2, v0, v1

    return-object v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    const/4 v0, -0x1

    if-ne p2, v0, :cond_5

    packed-switch p1, :pswitch_data_0

    :cond_0
    :goto_0
    return-void

    :pswitch_0
    const/4 v1, 0x0

    const-string v2, ""

    :try_start_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_1
    invoke-static {p0, v2}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "No email found for contact."

    invoke-static {p0, v0}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    :catch_0
    move-exception v0

    if-eqz v1, :cond_2

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_2
    invoke-static {p0, v2}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "No email found for contact."

    invoke-static {p0, v0}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    :catchall_0
    move-exception v0

    if-eqz v1, :cond_3

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_3
    invoke-static {p0, v2}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "No email found for contact."

    invoke-static {p0, v1}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    :cond_4
    throw v0

    :cond_5
    const-string v0, "Warning: activity result not ok"

    invoke-static {p0, v0}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public onBackPressed()V
    .locals 0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivitySearchFriends;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriends;->setTheme(I)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "R.layout.hub_activity_search_friends"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriends;->setContentView(I)V

    const-string v0, "R.id.hub_lv_find_friends"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriends;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivitySearchFriends;->getEntries()[Lcom/com2us/hub/activity/ActivitySearchFriends$Entry;

    move-result-object v1

    new-instance v2, Lcom/com2us/hub/activity/ActivitySearchFriends$a;

    const-string v3, "R.layout.hub_item_find_friends_cell"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    invoke-direct {v2, p0, p0, v3, v1}, Lcom/com2us/hub/activity/ActivitySearchFriends$a;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriends;Landroid/content/Context;I[Lcom/com2us/hub/activity/ActivitySearchFriends$Entry;)V

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    new-instance v2, Lcom/com2us/hub/activity/fe;

    invoke-direct {v2, p0, v1}, Lcom/com2us/hub/activity/fe;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriends;[Lcom/com2us/hub/activity/ActivitySearchFriends$Entry;)V

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivitySearchFriends;->onBackPressed()V

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method protected onResume()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method
