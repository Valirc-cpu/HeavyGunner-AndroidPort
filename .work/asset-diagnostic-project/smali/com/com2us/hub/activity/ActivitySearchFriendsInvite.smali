.class public Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;
.super Landroid/app/Activity;


# instance fields
.field a:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method public clickInvite(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;->a:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    :try_start_0
    invoke-static {v0}, Lcom/com2us/hub/activity/HubException;->getErrorCodeWithEmail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "00000"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v0, Lcom/com2us/hub/activity/HubException;

    invoke-direct {v0, v1}, Lcom/com2us/hub/activity/HubException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Lcom/com2us/hub/activity/HubException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/HubException;->getErrorCode()Ljava/lang/String;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/HubException;->getErrorMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/gN;

    invoke-direct {v1, p0, v0}, Lcom/com2us/hub/activity/gN;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_0
    return-void

    :cond_0
    new-instance v1, Lcom/com2us/hub/activity/gO;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/gO;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;)V

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/com2us/hub/activity/gP;

    invoke-direct {v2, p0, v0}, Lcom/com2us/hub/activity/gP;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto :goto_0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 4

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;->setTheme(I)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "R.layout.hub_activity_search_friends_invite"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;->setContentView(I)V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "email"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v0, "R.id.editText_email"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;->a:Landroid/widget/TextView;

    if-eqz v1, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;->a:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/gL;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/gL;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;->a:Landroid/widget/TextView;

    new-instance v1, Lcom/com2us/hub/activity/gM;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/gM;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    return-void
.end method

.method protected onStart()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    return-void
.end method
