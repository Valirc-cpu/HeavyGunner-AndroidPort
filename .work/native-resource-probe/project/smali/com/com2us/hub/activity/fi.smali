.class Lcom/com2us/hub/activity/fi;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/fh;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/fh;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/fi;->a:Lcom/com2us/hub/activity/fh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    iget-object v0, p0, Lcom/com2us/hub/activity/fi;->a:Lcom/com2us/hub/activity/fh;

    invoke-static {v0}, Lcom/com2us/hub/activity/fh;->a(Lcom/com2us/hub/activity/fh;)Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    move-result-object v0

    const-string v1, ""

    iget-object v2, p0, Lcom/com2us/hub/activity/fi;->a:Lcom/com2us/hub/activity/fh;

    invoke-static {v2}, Lcom/com2us/hub/activity/fh;->a(Lcom/com2us/hub/activity/fh;)Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "R.string.HUB_NETWORK_LOADING"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Landroid/app/ProgressDialog;->show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZZLandroid/content/DialogInterface$OnCancelListener;)Landroid/app/ProgressDialog;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/internal/UIAssistance;->showProgressDialog(Landroid/app/ProgressDialog;)Landroid/app/ProgressDialog;

    return-void
.end method
