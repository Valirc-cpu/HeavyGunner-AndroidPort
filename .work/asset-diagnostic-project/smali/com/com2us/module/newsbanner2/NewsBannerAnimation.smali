.class public Lcom/com2us/module/newsbanner2/NewsBannerAnimation;
.super Ljava/lang/Object;
.source "NewsBannerAnimation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;
    }
.end annotation


# static fields
.field public static final CLOSE_BANNER_TO_TAB_ANIMATION:I = -0x1

.field public static final OPEN_BANNER_ANIMATION:I = 0x2

.field public static final OPEN_TAB_ANIMATION:I = 0x1

.field public static final OPEN_TAB_TO_BANNER_ANIMAITON:I = -0x2


# instance fields
.field private closeAni:Landroid/view/animation/Animation;

.field private openAni:Landroid/view/animation/Animation;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static closeBannerToTabAnimation(IIILandroid/graphics/Bitmap;Landroid/view/View;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;)V
    .locals 9
    .param p0, "position"    # I
    .param p1, "duration"    # I
    .param p2, "offset"    # I
    .param p3, "bitmap"    # Landroid/graphics/Bitmap;
    .param p4, "mainLayout"    # Landroid/view/View;
    .param p5, "bannerLayout"    # Landroid/widget/FrameLayout;
    .param p6, "tabLayout"    # Landroid/widget/FrameLayout;

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x0

    .line 100
    const/4 v8, 0x0

    .line 102
    .local v8, "animation":Landroid/view/animation/Animation;
    packed-switch p0, :pswitch_data_0

    .line 120
    :goto_0
    new-instance v0, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$1;

    move-object v1, p5

    move-object v2, p6

    move-object v3, p3

    move v4, p0

    move-object v5, p4

    move v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$1;-><init>(Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Landroid/graphics/Bitmap;ILandroid/view/View;I)V

    move-object v1, v8

    move v2, p1

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    move-object v7, v0

    invoke-static/range {v1 .. v7}, Lcom/com2us/module/newsbanner2/NewsBannerAnimation;->setAnimation(Landroid/view/animation/Animation;ILandroid/graphics/Bitmap;Landroid/view/View;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Landroid/view/animation/Animation$AnimationListener;)V

    .line 159
    invoke-virtual {p4, v8}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 160
    return-void

    .line 104
    :pswitch_0
    invoke-virtual {p4, v0, p2, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 105
    new-instance v8, Landroid/view/animation/TranslateAnimation;

    .end local v8    # "animation":Landroid/view/animation/Animation;
    invoke-virtual {p5}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-direct {v8, v1, v0, v1, v1}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 106
    .restart local v8    # "animation":Landroid/view/animation/Animation;
    goto :goto_0

    .line 108
    :pswitch_1
    invoke-virtual {p4, v0, p2, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 109
    new-instance v8, Landroid/view/animation/TranslateAnimation;

    .end local v8    # "animation":Landroid/view/animation/Animation;
    invoke-virtual {p5}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    invoke-direct {v8, v1, v0, v1, v1}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 110
    .restart local v8    # "animation":Landroid/view/animation/Animation;
    goto :goto_0

    .line 112
    :pswitch_2
    invoke-virtual {p4, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 113
    new-instance v8, Landroid/view/animation/TranslateAnimation;

    .end local v8    # "animation":Landroid/view/animation/Animation;
    invoke-virtual {p5}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    invoke-direct {v8, v1, v1, v1, v0}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 114
    .restart local v8    # "animation":Landroid/view/animation/Animation;
    goto :goto_0

    .line 116
    :pswitch_3
    invoke-virtual {p4, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 117
    new-instance v8, Landroid/view/animation/TranslateAnimation;

    .end local v8    # "animation":Landroid/view/animation/Animation;
    invoke-virtual {p5}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-direct {v8, v1, v1, v1, v0}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .restart local v8    # "animation":Landroid/view/animation/Animation;
    goto :goto_0

    .line 102
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_3
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public static openBannerAnimation(IILcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;ILandroid/graphics/Bitmap;Landroid/view/View;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;)V
    .locals 7
    .param p0, "position"    # I
    .param p1, "duration"    # I
    .param p2, "listener"    # Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;
    .param p3, "offset"    # I
    .param p4, "bitmap"    # Landroid/graphics/Bitmap;
    .param p5, "mainLayout"    # Landroid/view/View;
    .param p6, "bannerLayout"    # Landroid/widget/FrameLayout;
    .param p7, "tabLayout"    # Landroid/widget/FrameLayout;

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 46
    const/4 v0, 0x0

    .line 47
    .local v0, "animation":Landroid/view/animation/Animation;
    packed-switch p0, :pswitch_data_0

    .line 67
    :goto_0
    if-eqz p2, :cond_0

    move-object v6, p2

    :goto_1
    move v1, p1

    move-object v2, p4

    move-object v3, p5

    move-object v4, p6

    move-object v5, p7

    .line 66
    invoke-static/range {v0 .. v6}, Lcom/com2us/module/newsbanner2/NewsBannerAnimation;->setAnimation(Landroid/view/animation/Animation;ILandroid/graphics/Bitmap;Landroid/view/View;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Landroid/view/animation/Animation$AnimationListener;)V

    .line 68
    invoke-virtual {p5, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 69
    return-void

    .line 49
    :pswitch_0
    invoke-virtual {p5, v1, p3, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 50
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    .end local v0    # "animation":Landroid/view/animation/Animation;
    invoke-virtual {p5}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-direct {v0, v1, v2, v2, v2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 51
    .restart local v0    # "animation":Landroid/view/animation/Animation;
    goto :goto_0

    .line 53
    :pswitch_1
    invoke-virtual {p5, v1, p3, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 54
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    .end local v0    # "animation":Landroid/view/animation/Animation;
    invoke-virtual {p5}, Landroid/view/View;->getWidth()I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    invoke-direct {v0, v1, v2, v2, v2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 55
    .restart local v0    # "animation":Landroid/view/animation/Animation;
    goto :goto_0

    .line 57
    :pswitch_2
    invoke-virtual {p5, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 58
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    .end local v0    # "animation":Landroid/view/animation/Animation;
    invoke-virtual {p5}, Landroid/view/View;->getHeight()I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    invoke-direct {v0, v2, v2, v1, v2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 59
    .restart local v0    # "animation":Landroid/view/animation/Animation;
    goto :goto_0

    .line 61
    :pswitch_3
    invoke-virtual {p5, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 62
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    .end local v0    # "animation":Landroid/view/animation/Animation;
    invoke-virtual {p5}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-direct {v0, v2, v2, v1, v2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .restart local v0    # "animation":Landroid/view/animation/Animation;
    goto :goto_0

    .line 67
    :cond_0
    new-instance v6, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;

    invoke-direct {v6, p6, p7, p4}, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;-><init>(Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Landroid/graphics/Bitmap;)V

    goto :goto_1

    .line 47
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_3
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public static openTabAnimation(IIILandroid/graphics/Bitmap;Landroid/view/View;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;)V
    .locals 7
    .param p0, "position"    # I
    .param p1, "duration"    # I
    .param p2, "offset"    # I
    .param p3, "bitmap"    # Landroid/graphics/Bitmap;
    .param p4, "mainLayout"    # Landroid/view/View;
    .param p5, "bannerLayout"    # Landroid/widget/FrameLayout;
    .param p6, "tabLayout"    # Landroid/widget/FrameLayout;

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 164
    const/4 v0, 0x0

    .line 166
    .local v0, "animation":Landroid/view/animation/Animation;
    packed-switch p0, :pswitch_data_0

    .line 186
    :goto_0
    new-instance v6, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;

    invoke-direct {v6, p5, p6, p3}, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;-><init>(Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Landroid/graphics/Bitmap;)V

    move v1, p1

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    move-object v5, p6

    invoke-static/range {v0 .. v6}, Lcom/com2us/module/newsbanner2/NewsBannerAnimation;->setAnimation(Landroid/view/animation/Animation;ILandroid/graphics/Bitmap;Landroid/view/View;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Landroid/view/animation/Animation$AnimationListener;)V

    .line 187
    invoke-virtual {p4, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 188
    return-void

    .line 168
    :pswitch_0
    invoke-virtual {p5}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    neg-int v1, v1

    invoke-virtual {p4, v3, p2, v1, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 169
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    .end local v0    # "animation":Landroid/view/animation/Animation;
    invoke-virtual {p6}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-direct {v0, v1, v2, v2, v2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 170
    .restart local v0    # "animation":Landroid/view/animation/Animation;
    goto :goto_0

    .line 172
    :pswitch_1
    invoke-virtual {p5}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    neg-int v1, v1

    invoke-virtual {p4, v1, p2, v3, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 173
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    .end local v0    # "animation":Landroid/view/animation/Animation;
    invoke-virtual {p6}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    invoke-direct {v0, v1, v2, v2, v2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 174
    .restart local v0    # "animation":Landroid/view/animation/Animation;
    goto :goto_0

    .line 177
    :pswitch_2
    invoke-virtual {p5}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    neg-int v1, v1

    invoke-virtual {p4, v3, v1, v3, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 178
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    .end local v0    # "animation":Landroid/view/animation/Animation;
    invoke-virtual {p6}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    invoke-direct {v0, v2, v2, v1, v2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 179
    .restart local v0    # "animation":Landroid/view/animation/Animation;
    goto :goto_0

    .line 182
    :pswitch_3
    invoke-virtual {p5}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    neg-int v1, v1

    invoke-virtual {p4, v3, v3, v3, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 183
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    .end local v0    # "animation":Landroid/view/animation/Animation;
    invoke-virtual {p6}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-direct {v0, v2, v2, v1, v2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .restart local v0    # "animation":Landroid/view/animation/Animation;
    goto :goto_0

    .line 166
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_3
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public static openTabToBannerAnimation(IIILandroid/graphics/Bitmap;Landroid/view/View;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;)V
    .locals 7
    .param p0, "position"    # I
    .param p1, "duration"    # I
    .param p2, "offset"    # I
    .param p3, "bitmap"    # Landroid/graphics/Bitmap;
    .param p4, "mainLayout"    # Landroid/view/View;
    .param p5, "bannerLayout"    # Landroid/widget/FrameLayout;
    .param p6, "tabLayout"    # Landroid/widget/FrameLayout;

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 75
    const/4 v0, 0x0

    .line 77
    .local v0, "animation":Landroid/view/animation/Animation;
    packed-switch p0, :pswitch_data_0

    .line 95
    :goto_0
    new-instance v6, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;

    invoke-direct {v6, p5, p6, p3}, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;-><init>(Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Landroid/graphics/Bitmap;)V

    move v1, p1

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    move-object v5, p6

    invoke-static/range {v0 .. v6}, Lcom/com2us/module/newsbanner2/NewsBannerAnimation;->setAnimation(Landroid/view/animation/Animation;ILandroid/graphics/Bitmap;Landroid/view/View;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Landroid/view/animation/Animation$AnimationListener;)V

    .line 96
    invoke-virtual {p4, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 97
    return-void

    .line 79
    :pswitch_0
    invoke-virtual {p4, v1, p2, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 80
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    .end local v0    # "animation":Landroid/view/animation/Animation;
    invoke-virtual {p5}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-direct {v0, v1, v2, v2, v2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 81
    .restart local v0    # "animation":Landroid/view/animation/Animation;
    goto :goto_0

    .line 83
    :pswitch_1
    invoke-virtual {p4, v1, p2, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 84
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    .end local v0    # "animation":Landroid/view/animation/Animation;
    invoke-virtual {p5}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    invoke-direct {v0, v1, v2, v2, v2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 85
    .restart local v0    # "animation":Landroid/view/animation/Animation;
    goto :goto_0

    .line 87
    :pswitch_2
    invoke-virtual {p4, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 88
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    .end local v0    # "animation":Landroid/view/animation/Animation;
    invoke-virtual {p5}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    invoke-direct {v0, v2, v2, v1, v2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 89
    .restart local v0    # "animation":Landroid/view/animation/Animation;
    goto :goto_0

    .line 91
    :pswitch_3
    invoke-virtual {p4, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 92
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    .end local v0    # "animation":Landroid/view/animation/Animation;
    invoke-virtual {p5}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-direct {v0, v2, v2, v1, v2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .restart local v0    # "animation":Landroid/view/animation/Animation;
    goto :goto_0

    .line 77
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_3
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private static setAnimation(Landroid/view/animation/Animation;ILandroid/graphics/Bitmap;Landroid/view/View;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Landroid/view/animation/Animation$AnimationListener;)V
    .locals 2
    .param p0, "animation"    # Landroid/view/animation/Animation;
    .param p1, "duration"    # I
    .param p2, "bitmap"    # Landroid/graphics/Bitmap;
    .param p3, "mainLayout"    # Landroid/view/View;
    .param p4, "bannerLayout"    # Landroid/widget/FrameLayout;
    .param p5, "tabLayout"    # Landroid/widget/FrameLayout;
    .param p6, "listener"    # Landroid/view/animation/Animation$AnimationListener;

    .prologue
    .line 233
    int-to-long v0, p1

    invoke-virtual {p0, v0, v1}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 234
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 240
    invoke-virtual {p0, p6}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 241
    return-void
.end method

.method public static start(IIILcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;ILandroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/view/View;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;)V
    .locals 8
    .param p0, "animation"    # I
    .param p1, "position"    # I
    .param p2, "duration"    # I
    .param p3, "listener"    # Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;
    .param p4, "offset"    # I
    .param p5, "inTabBitmap"    # Landroid/graphics/Bitmap;
    .param p6, "outBitmap"    # Landroid/graphics/Bitmap;
    .param p7, "mainLayout"    # Landroid/view/View;
    .param p8, "bannerLayout"    # Landroid/widget/FrameLayout;
    .param p9, "tabLayout"    # Landroid/widget/FrameLayout;

    .prologue
    .line 28
    packed-switch p0, :pswitch_data_0

    .line 42
    :goto_0
    :pswitch_0
    return-void

    :pswitch_1
    move v0, p1

    move v1, p2

    move v2, p4

    move-object v3, p6

    move-object v4, p7

    move-object/from16 v5, p8

    move-object/from16 v6, p9

    .line 30
    invoke-static/range {v0 .. v6}, Lcom/com2us/module/newsbanner2/NewsBannerAnimation;->openTabAnimation(IIILandroid/graphics/Bitmap;Landroid/view/View;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;)V

    goto :goto_0

    :pswitch_2
    move v0, p1

    move v1, p2

    move-object v2, p3

    move v3, p4

    move-object v4, p5

    move-object v5, p7

    move-object/from16 v6, p8

    move-object/from16 v7, p9

    .line 33
    invoke-static/range {v0 .. v7}, Lcom/com2us/module/newsbanner2/NewsBannerAnimation;->openBannerAnimation(IILcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;ILandroid/graphics/Bitmap;Landroid/view/View;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;)V

    goto :goto_0

    :pswitch_3
    move v0, p1

    move v1, p2

    move v2, p4

    move-object v3, p5

    move-object v4, p7

    move-object/from16 v5, p8

    move-object/from16 v6, p9

    .line 36
    invoke-static/range {v0 .. v6}, Lcom/com2us/module/newsbanner2/NewsBannerAnimation;->openTabToBannerAnimation(IIILandroid/graphics/Bitmap;Landroid/view/View;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;)V

    goto :goto_0

    :pswitch_4
    move v0, p1

    move v1, p2

    move v2, p4

    move-object v3, p6

    move-object v4, p7

    move-object/from16 v5, p8

    move-object/from16 v6, p9

    .line 39
    invoke-static/range {v0 .. v6}, Lcom/com2us/module/newsbanner2/NewsBannerAnimation;->closeBannerToTabAnimation(IIILandroid/graphics/Bitmap;Landroid/view/View;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;)V

    goto :goto_0

    .line 28
    nop

    :pswitch_data_0
    .packed-switch -0x2
        :pswitch_3
        :pswitch_4
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method
