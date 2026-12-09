.class Lcom/com2us/hub/activity/gN;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;

.field private final synthetic a:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/gN;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;

    iput-object p2, p0, Lcom/com2us/hub/activity/gN;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/gN;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/gN;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
