.class Lcom/com2us/hub/activity/gw;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/gv;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/gv;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/gw;->a:Lcom/com2us/hub/activity/gv;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const/4 v4, 0x0

    iget-object v0, p0, Lcom/com2us/hub/activity/gw;->a:Lcom/com2us/hub/activity/gv;

    invoke-static {v0}, Lcom/com2us/hub/activity/gv;->a(Lcom/com2us/hub/activity/gv;)Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    move-result-object v0

    const-string v1, ""

    iget-object v2, p0, Lcom/com2us/hub/activity/gw;->a:Lcom/com2us/hub/activity/gv;

    invoke-static {v2}, Lcom/com2us/hub/activity/gv;->a(Lcom/com2us/hub/activity/gv;)Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "R.string.HUB_NETWORK_LOADING"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Landroid/app/ProgressDialog;->show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZZLandroid/content/DialogInterface$OnCancelListener;)Landroid/app/ProgressDialog;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/internal/UIAssistance;->showProgressDialog(Landroid/app/ProgressDialog;)Landroid/app/ProgressDialog;

    iget-object v0, p0, Lcom/com2us/hub/activity/gw;->a:Lcom/com2us/hub/activity/gv;

    invoke-static {v0}, Lcom/com2us/hub/activity/gv;->a(Lcom/com2us/hub/activity/gv;)Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, p0, Lcom/com2us/hub/activity/gw;->a:Lcom/com2us/hub/activity/gv;

    invoke-static {v1}, Lcom/com2us/hub/activity/gv;->a(Lcom/com2us/hub/activity/gv;)Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getApplicationWindowToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1, v4}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    return-void
.end method
