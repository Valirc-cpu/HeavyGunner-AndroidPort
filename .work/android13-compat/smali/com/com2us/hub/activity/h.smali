.class Lcom/com2us/hub/activity/h;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/g;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/g;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/h;->a:Lcom/com2us/hub/activity/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/h;->a:Lcom/com2us/hub/activity/g;

    invoke-static {v0}, Lcom/com2us/hub/activity/g;->a(Lcom/com2us/hub/activity/g;)Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->finish()V

    return-void
.end method
