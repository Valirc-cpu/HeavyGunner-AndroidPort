.class Lcom/com2us/module/newsbanner2/NewsBannerAnimation$1;
.super Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;
.source "NewsBannerAnimation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/module/newsbanner2/NewsBannerAnimation;->closeBannerToTabAnimation(IIILandroid/graphics/Bitmap;Landroid/view/View;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$mainLayout:Landroid/view/View;

.field private final synthetic val$offset:I

.field private final synthetic val$position:I


# direct methods
.method constructor <init>(Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Landroid/graphics/Bitmap;ILandroid/view/View;I)V
    .locals 0
    .param p1, "$anonymous0"    # Landroid/widget/FrameLayout;
    .param p2, "$anonymous1"    # Landroid/widget/FrameLayout;
    .param p3, "$anonymous2"    # Landroid/graphics/Bitmap;

    .prologue
    .line 1
    iput p4, p0, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$1;->val$position:I

    iput-object p5, p0, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$1;->val$mainLayout:Landroid/view/View;

    iput p6, p0, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$1;->val$offset:I

    .line 120
    invoke-direct {p0, p1, p2, p3}, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;-><init>(Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Landroid/graphics/Bitmap;)V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 4
    .param p1, "paramAnimation"    # Landroid/view/animation/Animation;

    .prologue
    const/4 v3, 0x0

    .line 129
    iget v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$1;->val$position:I

    packed-switch v0, :pswitch_data_0

    .line 150
    :goto_0
    invoke-super {p0, p1}, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;->onAnimationEnd(Landroid/view/animation/Animation;)V

    .line 151
    return-void

    .line 131
    :pswitch_0
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$1;->val$mainLayout:Landroid/view/View;

    iget v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$1;->val$offset:I

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$1;->bannerLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v2

    neg-int v2, v2

    invoke-virtual {v0, v3, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_0

    .line 134
    :pswitch_1
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$1;->val$mainLayout:Landroid/view/View;

    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$1;->bannerLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    neg-int v1, v1

    iget v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$1;->val$offset:I

    invoke-virtual {v0, v1, v2, v3, v3}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_0

    .line 137
    :pswitch_2
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$1;->val$mainLayout:Landroid/view/View;

    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$1;->bannerLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    neg-int v1, v1

    invoke-virtual {v0, v3, v1, v3, v3}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_0

    .line 140
    :pswitch_3
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$1;->val$mainLayout:Landroid/view/View;

    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$1;->bannerLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    neg-int v1, v1

    invoke-virtual {v0, v3, v3, v3, v1}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_0

    .line 129
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_3
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0
    .param p1, "paramAnimation"    # Landroid/view/animation/Animation;

    .prologue
    .line 155
    invoke-super {p0, p1}, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;->onAnimationRepeat(Landroid/view/animation/Animation;)V

    .line 157
    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 0
    .param p1, "paramAnimation"    # Landroid/view/animation/Animation;

    .prologue
    .line 122
    invoke-super {p0, p1}, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;->onAnimationStart(Landroid/view/animation/Animation;)V

    .line 123
    return-void
.end method
