.class Lcom/com2us/hub/api/ui/quickaction/b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final synthetic a:I

.field final synthetic a:Lcom/com2us/hub/api/ui/quickaction/QuickAction;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/ui/quickaction/QuickAction;I)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/ui/quickaction/b;->a:Lcom/com2us/hub/api/ui/quickaction/QuickAction;

    iput p2, p0, Lcom/com2us/hub/api/ui/quickaction/b;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/b;->a:Lcom/com2us/hub/api/ui/quickaction/QuickAction;

    invoke-static {v0}, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a(Lcom/com2us/hub/api/ui/quickaction/QuickAction;)Lcom/com2us/hub/api/ui/quickaction/QuickAction$OnActionItemClickListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/b;->a:Lcom/com2us/hub/api/ui/quickaction/QuickAction;

    invoke-static {v0}, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a(Lcom/com2us/hub/api/ui/quickaction/QuickAction;)Lcom/com2us/hub/api/ui/quickaction/QuickAction$OnActionItemClickListener;

    move-result-object v0

    iget v1, p0, Lcom/com2us/hub/api/ui/quickaction/b;->a:I

    invoke-interface {v0, v1}, Lcom/com2us/hub/api/ui/quickaction/QuickAction$OnActionItemClickListener;->onItemClick(I)V

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/b;->a:Lcom/com2us/hub/api/ui/quickaction/QuickAction;

    invoke-virtual {v0}, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->dismiss()V

    return-void
.end method
