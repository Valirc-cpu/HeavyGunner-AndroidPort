.class Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;
.super Ljava/lang/Object;
.source "NewsBannerAnimation.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/module/newsbanner2/NewsBannerAnimation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "BannerAnimationListener"
.end annotation


# instance fields
.field bannerLayout:Landroid/widget/FrameLayout;

.field bitmap:Landroid/graphics/Bitmap;

.field tabLayout:Landroid/widget/FrameLayout;


# direct methods
.method public constructor <init>(Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Landroid/graphics/Bitmap;)V
    .locals 0
    .param p1, "bannerLayout"    # Landroid/widget/FrameLayout;
    .param p2, "tabLayout"    # Landroid/widget/FrameLayout;
    .param p3, "bitmap"    # Landroid/graphics/Bitmap;

    .prologue
    .line 196
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 197
    iput-object p1, p0, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;->bannerLayout:Landroid/widget/FrameLayout;

    .line 198
    iput-object p2, p0, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;->tabLayout:Landroid/widget/FrameLayout;

    .line 199
    iput-object p3, p0, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;->bitmap:Landroid/graphics/Bitmap;

    .line 201
    return-void
.end method

.method private setClickable(Z)V
    .locals 7
    .param p1, "clickable"    # Z

    .prologue
    const/4 v6, 0x1

    const/4 v3, 0x0

    .line 203
    const/4 v4, 0x3

    new-array v2, v4, [Landroid/view/View;

    .line 204
    iget-object v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;->tabLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v4, v3}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    aput-object v4, v2, v3

    .line 205
    iget-object v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;->bannerLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v4, v3}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    aput-object v4, v2, v6

    const/4 v4, 0x2

    .line 206
    iget-object v5, p0, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;->bannerLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v5, v6}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    aput-object v5, v2, v4

    .line 208
    .local v2, "views":[Landroid/view/View;
    array-length v4, v2

    :goto_0
    if-lt v3, v4, :cond_0

    .line 210
    return-void

    .line 208
    :cond_0
    aget-object v1, v2, v3

    .line 209
    .local v1, "view":Landroid/view/View;
    :try_start_0
    invoke-virtual {v1, p1}, Landroid/view/View;->setClickable(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 208
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 209
    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 3
    .param p1, "paramAnimation"    # Landroid/view/animation/Animation;

    .prologue
    .line 221
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;->setClickable(Z)V

    .line 222
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    .line 223
    :try_start_0
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;->tabLayout:Landroid/widget/FrameLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 225
    :cond_0
    :goto_0
    return-void

    .line 223
    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0
    .param p1, "paramAnimation"    # Landroid/view/animation/Animation;

    .prologue
    .line 230
    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 1
    .param p1, "paramAnimation"    # Landroid/view/animation/Animation;

    .prologue
    .line 216
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;->setClickable(Z)V

    .line 217
    return-void
.end method
