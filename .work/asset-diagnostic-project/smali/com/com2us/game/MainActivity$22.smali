.class Lcom/com2us/game/MainActivity$22;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/game/MainActivity;->setEditTextEditorActionListener(Landroid/widget/EditText;I)V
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
    iput-object p1, p0, Lcom/com2us/game/MainActivity$22;->this$0:Lcom/com2us/game/MainActivity;

    iput p2, p0, Lcom/com2us/game/MainActivity$22;->val$index:I

    .line 1845
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 6
    .param p1, "v"    # Landroid/widget/TextView;
    .param p2, "actionId"    # I
    .param p3, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v5, 0x5

    const/4 v0, 0x0

    .line 1849
    const/4 v1, 0x6

    if-eq p2, v1, :cond_0

    .line 1850
    const/4 v1, 0x2

    if-eq p2, v1, :cond_0

    .line 1851
    const/4 v1, 0x4

    if-eq p2, v1, :cond_0

    .line 1852
    if-ne p2, v5, :cond_1

    .line 1854
    :cond_0
    iget-object v1, p0, Lcom/com2us/game/MainActivity$22;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$8(Lcom/com2us/game/MainActivity;)Lcom/com2us/wrapper/WrapperJinterface;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/game/MainActivity$22;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$12(Lcom/com2us/game/MainActivity;)[I

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$22;->val$index:I

    aget v2, v2, v3

    .line 1855
    iget v3, p0, Lcom/com2us/game/MainActivity$22;->val$index:I

    const/4 v4, 0x3

    .line 1854
    invoke-virtual {v1, v2, v3, v4}, Lcom/com2us/wrapper/WrapperJinterface;->callNativeUserInput(III)V

    .line 1856
    iget-object v1, p0, Lcom/com2us/game/MainActivity$22;->this$0:Lcom/com2us/game/MainActivity;

    iget v2, p0, Lcom/com2us/game/MainActivity$22;->val$index:I

    invoke-virtual {v1, v2, v0}, Lcom/com2us/game/MainActivity;->UicSetTextInputProperty_FOCUS(IZ)I

    .line 1857
    if-ne p2, v5, :cond_1

    .line 1858
    const/4 v0, 0x1

    .line 1861
    :cond_1
    return v0
.end method
