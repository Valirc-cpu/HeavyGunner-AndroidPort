.class Lcom/com2us/hub/activity/aC;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityFriendsEx;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityFriendsEx;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/aC;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/aC;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->a(Lcom/com2us/hub/activity/ActivityFriendsEx;)Lcom/com2us/hub/api/ui/ViewPagerGuide;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/ui/ViewPagerGuide;->startAnimation()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
