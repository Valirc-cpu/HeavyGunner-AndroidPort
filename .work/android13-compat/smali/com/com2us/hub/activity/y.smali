.class Lcom/com2us/hub/activity/y;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/widget/AdapterView$OnItemClickListener;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityDirectMessage;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityDirectMessage;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/y;->a:Lcom/com2us/hub/activity/ActivityDirectMessage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/y;)Lcom/com2us/hub/activity/ActivityDirectMessage;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/y;->a:Lcom/com2us/hub/activity/ActivityDirectMessage;

    return-object v0
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "\uc774\uce5c\uad6c\uc758\ud648\uc73c\ub85c"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "\ud3b8\uc9c0\ubcf4\ub0b4\uae30"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "\uc9c0\uc6b0\uae30"

    aput-object v2, v0, v1

    new-instance v1, Landroid/widget/ArrayAdapter;

    iget-object v2, p0, Lcom/com2us/hub/activity/y;->a:Lcom/com2us/hub/activity/ActivityDirectMessage;

    const v3, 0x1090011

    invoke-direct {v1, v2, v3, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/com2us/hub/activity/y;->a:Lcom/com2us/hub/activity/ActivityDirectMessage;

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v2, -0x1

    new-instance v3, Lcom/com2us/hub/activity/z;

    invoke-direct {v3, p0}, Lcom/com2us/hub/activity/z;-><init>(Lcom/com2us/hub/activity/y;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems(Landroid/widget/ListAdapter;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method
