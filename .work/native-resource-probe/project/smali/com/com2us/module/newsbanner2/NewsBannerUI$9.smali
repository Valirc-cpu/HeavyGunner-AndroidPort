.class Lcom/com2us/module/newsbanner2/NewsBannerUI$9;
.super Ljava/lang/Object;
.source "NewsBannerUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/module/newsbanner2/NewsBannerUI;->startAnimation(ILcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

.field private final synthetic val$animation:I

.field private final synthetic val$listener:Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;


# direct methods
.method constructor <init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;ILcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$9;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    iput p2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$9;->val$animation:I

    iput-object p3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$9;->val$listener:Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;

    .line 416
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .prologue
    .line 421
    iget v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$9;->val$animation:I

    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$9;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v1}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$15(Lcom/com2us/module/newsbanner2/NewsBannerUI;)I

    move-result v1

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$9;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    iget-object v2, v2, Lcom/com2us/module/newsbanner2/NewsBannerUI;->setting:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;

    iget v2, v2, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;->animationPlayTime:I

    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$9;->val$listener:Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;

    iget-object v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$9;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v4}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$16(Lcom/com2us/module/newsbanner2/NewsBannerUI;)I

    move-result v4

    iget-object v5, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$9;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v5}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$9(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/graphics/Bitmap;

    move-result-object v5

    iget-object v6, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$9;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v6}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$17(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/graphics/Bitmap;

    move-result-object v6

    iget-object v7, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$9;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v7}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$3(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/widget/LinearLayout;

    move-result-object v7

    iget-object v8, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$9;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v8}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$7(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/widget/FrameLayout;

    move-result-object v8

    iget-object v9, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$9;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v9}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$8(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/widget/FrameLayout;

    move-result-object v9

    invoke-static/range {v0 .. v9}, Lcom/com2us/module/newsbanner2/NewsBannerAnimation;->start(IIILcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;ILandroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/view/View;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;)V

    .line 423
    return-void
.end method
