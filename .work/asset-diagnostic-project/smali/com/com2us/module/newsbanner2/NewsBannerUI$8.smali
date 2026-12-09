.class Lcom/com2us/module/newsbanner2/NewsBannerUI$8;
.super Ljava/lang/Object;
.source "NewsBannerUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/module/newsbanner2/NewsBannerUI;->show()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;


# direct methods
.method constructor <init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$8;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    .line 381
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 386
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$8;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v0, v2}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$6(Lcom/com2us/module/newsbanner2/NewsBannerUI;Z)V

    .line 387
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$8;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$14(Lcom/com2us/module/newsbanner2/NewsBannerUI;I)V

    .line 389
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$8;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$3(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 390
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$8;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$3(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 391
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$8;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$8;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v1}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$11(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$12(Lcom/com2us/module/newsbanner2/NewsBannerUI;Z)V

    .line 392
    return-void
.end method
