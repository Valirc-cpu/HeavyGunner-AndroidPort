.class Lcom/com2us/game/MainActivity$20;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/game/MainActivity;->setEditTextFocusChangedListener(Landroid/widget/EditText;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/game/MainActivity;

.field private final synthetic val$index:I


# direct methods
.method constructor <init>(Lcom/com2us/game/MainActivity;I)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/game/MainActivity$20;->this$0:Lcom/com2us/game/MainActivity;

    iput p2, p0, Lcom/com2us/game/MainActivity$20;->val$index:I

    .line 1799
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 4
    .param p1, "view"    # Landroid/view/View;
    .param p2, "focused"    # Z

    .prologue
    .line 1803
    iget-object v0, p0, Lcom/com2us/game/MainActivity$20;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v0}, Lcom/com2us/game/MainActivity;->access$10(Lcom/com2us/game/MainActivity;)[Z

    move-result-object v0

    iget v1, p0, Lcom/com2us/game/MainActivity$20;->val$index:I

    aput-boolean p2, v0, v1

    .line 1804
    if-eqz p2, :cond_0

    .line 1805
    iget-object v0, p0, Lcom/com2us/game/MainActivity$20;->this$0:Lcom/com2us/game/MainActivity;

    check-cast p1, Landroid/widget/EditText;

    .end local p1    # "view":Landroid/view/View;
    invoke-static {v0, p1}, Lcom/com2us/game/MainActivity;->access$11(Lcom/com2us/game/MainActivity;Landroid/widget/EditText;)V

    .line 1808
    :goto_0
    iget-object v0, p0, Lcom/com2us/game/MainActivity$20;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v0}, Lcom/com2us/game/MainActivity;->access$8(Lcom/com2us/game/MainActivity;)Lcom/com2us/wrapper/WrapperJinterface;

    move-result-object v1

    iget-object v0, p0, Lcom/com2us/game/MainActivity$20;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v0}, Lcom/com2us/game/MainActivity;->access$12(Lcom/com2us/game/MainActivity;)[I

    move-result-object v0

    iget v2, p0, Lcom/com2us/game/MainActivity$20;->val$index:I

    aget v2, v0, v2

    .line 1809
    iget v3, p0, Lcom/com2us/game/MainActivity$20;->val$index:I

    if-eqz p2, :cond_1

    const/4 v0, 0x0

    .line 1808
    :goto_1
    invoke-virtual {v1, v2, v3, v0}, Lcom/com2us/wrapper/WrapperJinterface;->callNativeUserInput(III)V

    .line 1810
    return-void

    .line 1807
    .restart local p1    # "view":Landroid/view/View;
    :cond_0
    iget-object v0, p0, Lcom/com2us/game/MainActivity$20;->this$0:Lcom/com2us/game/MainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/com2us/game/MainActivity;->access$11(Lcom/com2us/game/MainActivity;Landroid/widget/EditText;)V

    goto :goto_0

    .line 1809
    .end local p1    # "view":Landroid/view/View;
    :cond_1
    const/4 v0, 0x1

    goto :goto_1
.end method
