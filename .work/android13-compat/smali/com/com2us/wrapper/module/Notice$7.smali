.class Lcom/com2us/wrapper/module/Notice$7;
.super Ljava/lang/Object;
.source "Notice.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/module/Notice;->setLotate(III)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/wrapper/module/Notice;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/module/Notice;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice$7;->this$0:Lcom/com2us/wrapper/module/Notice;

    .line 848
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 852
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$7;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-virtual {v0}, Lcom/com2us/wrapper/module/Notice;->destroyNotice()V

    .line 853
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$7;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$26(Lcom/com2us/wrapper/module/Notice;)V

    .line 855
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$7;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-virtual {v0}, Lcom/com2us/wrapper/module/Notice;->showNotice()V

    .line 856
    return-void
.end method
