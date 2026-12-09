.class Lcom/com2us/hub/activity/gR;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/gP;

.field private final synthetic a:Ljava/util/HashMap;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/gP;Ljava/util/HashMap;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/gR;->a:Lcom/com2us/hub/activity/gP;

    iput-object p2, p0, Lcom/com2us/hub/activity/gR;->a:Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/gR;->a:Ljava/util/HashMap;

    const-string v1, "resultmsg"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "|"

    invoke-static {v0, v1}, Lcom/com2us/hub/util/Util;->stringToArrayListByToken(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {}, Lcom/com2us/hub/internal/UIAssistance;->dismissProgressDialog()V

    iget-object v1, p0, Lcom/com2us/hub/activity/gR;->a:Lcom/com2us/hub/activity/gP;

    invoke-static {v1}, Lcom/com2us/hub/activity/gP;->a(Lcom/com2us/hub/activity/gP;)Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
