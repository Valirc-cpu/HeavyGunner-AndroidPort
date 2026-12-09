.class Lcom/com2us/hub/activity/hA;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/hz;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/hz;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/hA;->a:Lcom/com2us/hub/activity/hz;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/hub/activity/hB;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/hB;-><init>(Lcom/com2us/hub/activity/hA;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
