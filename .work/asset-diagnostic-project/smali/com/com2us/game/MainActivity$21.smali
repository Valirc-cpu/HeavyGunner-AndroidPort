.class Lcom/com2us/game/MainActivity$21;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/game/MainActivity;->setEditTextTextChangedListener(Landroid/widget/EditText;I)V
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
    iput-object p1, p0, Lcom/com2us/game/MainActivity$21;->this$0:Lcom/com2us/game/MainActivity;

    iput p2, p0, Lcom/com2us/game/MainActivity$21;->val$index:I

    .line 1815
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0
    .param p1, "s"    # Landroid/text/Editable;

    .prologue
    .line 1839
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "count"    # I
    .param p4, "after"    # I

    .prologue
    .line 1836
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 4
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "before"    # I
    .param p4, "count"    # I

    .prologue
    const/4 v1, 0x0

    .line 1818
    iget-object v0, p0, Lcom/com2us/game/MainActivity$21;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v0}, Lcom/com2us/game/MainActivity;->access$13(Lcom/com2us/game/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/com2us/game/MainActivity$21;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v0}, Lcom/com2us/game/MainActivity;->access$14(Lcom/com2us/game/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1820
    iget-object v0, p0, Lcom/com2us/game/MainActivity$21;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v0}, Lcom/com2us/game/MainActivity;->access$15(Lcom/com2us/game/MainActivity;)[Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/com2us/game/MainActivity$21;->val$index:I

    iget-object v2, p0, Lcom/com2us/game/MainActivity$21;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$21;->val$index:I

    aget-object v2, v2, v3

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-interface {v2}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 1821
    iget-object v0, p0, Lcom/com2us/game/MainActivity$21;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v0}, Lcom/com2us/game/MainActivity;->access$8(Lcom/com2us/game/MainActivity;)Lcom/com2us/wrapper/WrapperJinterface;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/game/MainActivity$21;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$12(Lcom/com2us/game/MainActivity;)[I

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$21;->val$index:I

    aget v1, v1, v2

    .line 1822
    iget v2, p0, Lcom/com2us/game/MainActivity$21;->val$index:I

    const/4 v3, 0x2

    .line 1821
    invoke-virtual {v0, v1, v2, v3}, Lcom/com2us/wrapper/WrapperJinterface;->callNativeUserInput(III)V

    .line 1832
    :cond_0
    :goto_0
    return-void

    .line 1824
    :cond_1
    iget-object v0, p0, Lcom/com2us/game/MainActivity$21;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v0}, Lcom/com2us/game/MainActivity;->access$13(Lcom/com2us/game/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1825
    iget-object v0, p0, Lcom/com2us/game/MainActivity$21;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v0, v1}, Lcom/com2us/game/MainActivity;->access$17(Lcom/com2us/game/MainActivity;Z)V

    goto :goto_0

    .line 1827
    :cond_2
    iget-object v0, p0, Lcom/com2us/game/MainActivity$21;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v0}, Lcom/com2us/game/MainActivity;->access$14(Lcom/com2us/game/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1828
    iget-object v0, p0, Lcom/com2us/game/MainActivity$21;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v0, v1}, Lcom/com2us/game/MainActivity;->access$18(Lcom/com2us/game/MainActivity;Z)V

    goto :goto_0
.end method
