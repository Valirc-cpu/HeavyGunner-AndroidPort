.class Lcom/com2us/module/newsbanner2/NewsBannerUI$1;
.super Ljava/lang/Object;
.source "NewsBannerUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/module/newsbanner2/NewsBannerUI;-><init>(Lcom/com2us/module/newsbanner2/NewsBanner;Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

.field private final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;Landroid/app/Activity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$1;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    iput-object p2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$1;->val$activity:Landroid/app/Activity;

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 117
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$1;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$3(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 118
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$1;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$1;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v1}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$3(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/widget/LinearLayout;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$1;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    iget-object v2, v2, Lcom/com2us/module/newsbanner2/NewsBannerUI;->mainParam:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 119
    return-void
.end method
