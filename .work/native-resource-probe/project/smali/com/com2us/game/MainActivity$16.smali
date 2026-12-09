.class Lcom/com2us/game/MainActivity$16;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/game/MainActivity;->setEditTextOnKeyListener(Landroid/widget/EditText;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/game/MainActivity;


# direct methods
.method constructor <init>(Lcom/com2us/game/MainActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/game/MainActivity$16;->this$0:Lcom/com2us/game/MainActivity;

    .line 1745
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 3
    .param p1, "v"    # Landroid/view/View;
    .param p2, "keyCode"    # I
    .param p3, "event"    # Landroid/view/KeyEvent;

    .prologue
    const v2, 0x7f0b00ca

    .line 1747
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-nez v1, :cond_1

    .line 1748
    const/16 v1, 0x42

    if-ne v1, p2, :cond_0

    .line 1749
    iget-object v1, p0, Lcom/com2us/game/MainActivity$16;->this$0:Lcom/com2us/game/MainActivity;

    invoke-virtual {v1, v2}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 1750
    .local v0, "editField":Landroid/widget/EditText;
    iget-object v1, p0, Lcom/com2us/game/MainActivity$16;->this$0:Lcom/com2us/game/MainActivity;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-interface {v2}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcom/com2us/game/MainActivity;->access$9(Lcom/com2us/game/MainActivity;Landroid/widget/EditText;Ljava/lang/String;)V

    .line 1752
    const/4 v1, 0x1

    .line 1759
    .end local v0    # "editField":Landroid/widget/EditText;
    :goto_0
    return v1

    .line 1753
    :cond_0
    const/4 v1, 0x4

    if-ne v1, p2, :cond_1

    .line 1754
    iget-object v1, p0, Lcom/com2us/game/MainActivity$16;->this$0:Lcom/com2us/game/MainActivity;

    invoke-virtual {v1, v2}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 1755
    .restart local v0    # "editField":Landroid/widget/EditText;
    iget-object v1, p0, Lcom/com2us/game/MainActivity$16;->this$0:Lcom/com2us/game/MainActivity;

    .line 1756
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->userInputStringOrigin:Ljava/lang/String;

    .line 1755
    invoke-static {v1, v0, v2}, Lcom/com2us/game/MainActivity;->access$9(Lcom/com2us/game/MainActivity;Landroid/widget/EditText;Ljava/lang/String;)V

    .line 1759
    .end local v0    # "editField":Landroid/widget/EditText;
    :cond_1
    const/4 v1, 0x0

    goto :goto_0
.end method
