.class Lcom/com2us/game/MainActivity$17;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/game/MainActivity;->setButtonOnClickListener()V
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
    iput-object p1, p0, Lcom/com2us/game/MainActivity$17;->this$0:Lcom/com2us/game/MainActivity;

    .line 1766
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 1768
    iget-object v1, p0, Lcom/com2us/game/MainActivity$17;->this$0:Lcom/com2us/game/MainActivity;

    const v2, 0x7f0b00ca

    invoke-virtual {v1, v2}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 1769
    .local v0, "editField":Landroid/widget/EditText;
    iget-object v1, p0, Lcom/com2us/game/MainActivity$17;->this$0:Lcom/com2us/game/MainActivity;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-interface {v2}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcom/com2us/game/MainActivity;->access$9(Lcom/com2us/game/MainActivity;Landroid/widget/EditText;Ljava/lang/String;)V

    .line 1770
    return-void
.end method
