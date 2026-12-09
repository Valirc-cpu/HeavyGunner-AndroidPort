.class Lcom/com2us/hub/activity/hB;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/hA;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/hA;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/hB;->a:Lcom/com2us/hub/activity/hA;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/com2us/hub/api/ui/Dashboard;->open(I)Z

    return-void
.end method
