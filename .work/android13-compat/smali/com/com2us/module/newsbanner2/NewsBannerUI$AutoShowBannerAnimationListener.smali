.class Lcom/com2us/module/newsbanner2/NewsBannerUI$AutoShowBannerAnimationListener;
.super Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;
.source "NewsBannerUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/module/newsbanner2/NewsBannerUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AutoShowBannerAnimationListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;


# direct methods
.method public constructor <init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Landroid/graphics/Bitmap;)V
    .locals 0
    .param p2, "bannerLayout"    # Landroid/widget/FrameLayout;
    .param p3, "tabLayout"    # Landroid/widget/FrameLayout;
    .param p4, "bitmap"    # Landroid/graphics/Bitmap;

    .prologue
    .line 580
    iput-object p1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$AutoShowBannerAnimationListener;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    .line 581
    invoke-direct {p0, p2, p3, p4}, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;-><init>(Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Landroid/graphics/Bitmap;)V

    .line 583
    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 1
    .param p1, "paramAnimation"    # Landroid/view/animation/Animation;

    .prologue
    .line 591
    invoke-super {p0, p1}, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;->onAnimationEnd(Landroid/view/animation/Animation;)V

    .line 592
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$AutoShowBannerAnimationListener;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-virtual {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->startCloseBannerThread()V

    .line 593
    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 0
    .param p1, "paramAnimation"    # Landroid/view/animation/Animation;

    .prologue
    .line 586
    invoke-super {p0, p1}, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;->onAnimationStart(Landroid/view/animation/Animation;)V

    .line 587
    return-void
.end method
