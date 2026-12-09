.class Lcom/com2us/wrapper/module/Notice$NoticeView$1;
.super Ljava/lang/Object;
.source "Notice.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/module/Notice$NoticeView;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/com2us/wrapper/module/Notice$NoticeView;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/module/Notice$NoticeView;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice$NoticeView$1;->this$1:Lcom/com2us/wrapper/module/Notice$NoticeView;

    .line 1683
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 1686
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$NoticeView$1;->this$1:Lcom/com2us/wrapper/module/Notice$NoticeView;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice$NoticeView;->access$0(Lcom/com2us/wrapper/module/Notice$NoticeView;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$3(Lcom/com2us/wrapper/module/Notice;)V

    .line 1687
    return-void
.end method
