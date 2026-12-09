.class Lcom/com2us/hub/activity/ic;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:J


# direct methods
.method constructor <init>(J)V
    .locals 0

    iput-wide p1, p0, Lcom/com2us/hub/activity/ic;->a:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    new-instance v0, Lcom/com2us/hub/api/resource/User;

    invoke-direct {v0}, Lcom/com2us/hub/api/resource/User;-><init>()V

    iget-wide v1, p0, Lcom/com2us/hub/activity/ic;->a:J

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    sget-object v1, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/com2us/hub/api/ui/Dashboard;->startProfilePage(Landroid/app/Activity;Lcom/com2us/hub/api/resource/User;)Z

    return-void
.end method
