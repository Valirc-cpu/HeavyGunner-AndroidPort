.class Lcom/com2us/hub/facebook/d;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/facebook/FbDialog;


# direct methods
.method constructor <init>(Lcom/com2us/hub/facebook/FbDialog;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/facebook/d;->a:Lcom/com2us/hub/facebook/FbDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/facebook/d;->a:Lcom/com2us/hub/facebook/FbDialog;

    invoke-static {v0}, Lcom/com2us/hub/facebook/FbDialog;->a(Lcom/com2us/hub/facebook/FbDialog;)Lcom/com2us/hub/facebook/Facebook$DialogListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/com2us/hub/facebook/Facebook$DialogListener;->onCancel()V

    iget-object v0, p0, Lcom/com2us/hub/facebook/d;->a:Lcom/com2us/hub/facebook/FbDialog;

    invoke-virtual {v0}, Lcom/com2us/hub/facebook/FbDialog;->dismiss()V

    return-void
.end method
