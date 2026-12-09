.class Lcom/com2us/hub/activity/dp;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field private final synthetic a:Landroid/view/View;

.field final synthetic a:Lcom/com2us/hub/activity/ActivityJoin;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityJoin;Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/dp;->a:Lcom/com2us/hub/activity/ActivityJoin;

    iput-object p2, p0, Lcom/com2us/hub/activity/dp;->a:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/dp;->a:Landroid/view/View;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    return-void
.end method
