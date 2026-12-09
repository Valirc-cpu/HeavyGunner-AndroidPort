.class Lcom/com2us/arm/CArmBase$3;
.super Ljava/lang/Object;
.source "CArmBase.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/arm/CArmBase;->onResult(ZI)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/arm/CArmBase;

.field private final synthetic val$errorCode:I


# direct methods
.method constructor <init>(Lcom/com2us/arm/CArmBase;I)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/arm/CArmBase$3;->this$0:Lcom/com2us/arm/CArmBase;

    iput p2, p0, Lcom/com2us/arm/CArmBase$3;->val$errorCode:I

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 109
    iget-object v0, p0, Lcom/com2us/arm/CArmBase$3;->this$0:Lcom/com2us/arm/CArmBase;

    iget-object v1, p0, Lcom/com2us/arm/CArmBase$3;->this$0:Lcom/com2us/arm/CArmBase;

    invoke-static {v1}, Lcom/com2us/arm/CArmBase;->access$1(Lcom/com2us/arm/CArmBase;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/com2us/arm/CArmBase;->setDialog(Landroid/app/AlertDialog$Builder;)V

    .line 111
    iget-object v0, p0, Lcom/com2us/arm/CArmBase$3;->this$0:Lcom/com2us/arm/CArmBase;

    iget-object v1, p0, Lcom/com2us/arm/CArmBase$3;->this$0:Lcom/com2us/arm/CArmBase;

    invoke-static {v1}, Lcom/com2us/arm/CArmBase;->access$1(Lcom/com2us/arm/CArmBase;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 112
    iget-object v2, p0, Lcom/com2us/arm/CArmBase$3;->this$0:Lcom/com2us/arm/CArmBase;

    iget v3, p0, Lcom/com2us/arm/CArmBase$3;->val$errorCode:I

    invoke-virtual {v2, v3}, Lcom/com2us/arm/CArmBase;->getDialogTitle(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 113
    iget-object v2, p0, Lcom/com2us/arm/CArmBase$3;->this$0:Lcom/com2us/arm/CArmBase;

    iget v3, p0, Lcom/com2us/arm/CArmBase$3;->val$errorCode:I

    invoke-virtual {v2, v3}, Lcom/com2us/arm/CArmBase;->getDialogMessage(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 114
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 111
    invoke-static {v0, v1}, Lcom/com2us/arm/CArmBase;->access$2(Lcom/com2us/arm/CArmBase;Landroid/app/AlertDialog;)V

    .line 115
    iget-object v0, p0, Lcom/com2us/arm/CArmBase$3;->this$0:Lcom/com2us/arm/CArmBase;

    invoke-static {v0}, Lcom/com2us/arm/CArmBase;->access$0(Lcom/com2us/arm/CArmBase;)Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 116
    return-void
.end method
