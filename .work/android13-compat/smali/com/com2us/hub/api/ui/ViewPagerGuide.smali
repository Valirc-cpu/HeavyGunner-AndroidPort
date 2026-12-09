.class public Lcom/com2us/hub/api/ui/ViewPagerGuide;
.super Ljava/lang/Object;


# instance fields
.field private a:Landroid/app/Activity;

.field private a:Landroid/support/v4/view/ViewPager;

.field private a:Landroid/widget/ImageView;

.field private a:Landroid/widget/LinearLayout;

.field private a:Landroid/widget/PopupWindow;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Landroid/support/v4/view/ViewPager;)V
    .locals 5

    const/4 v4, 0x1

    const/4 v3, -0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/support/v4/view/ViewPager;

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/widget/LinearLayout;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/widget/LinearLayout;

    const-string v1, "#66000000"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v1, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/com2us/hub/api/ui/g;

    invoke-direct {v1, p0, p2}, Lcom/com2us/hub/api/ui/g;-><init>(Lcom/com2us/hub/api/ui/ViewPagerGuide;Landroid/support/v4/view/ViewPager;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/widget/ImageView;

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v3, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/widget/ImageView;

    const-string v1, "R.drawable.hub_icon_swipe"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v0, 0x2

    new-array v0, v0, [I

    invoke-virtual {p2, v0}, Landroid/support/v4/view/ViewPager;->getLocationOnScreen([I)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x1e

    invoke-virtual {v0, v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/PopupWindow;

    iget-object v1, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/widget/LinearLayout;

    invoke-direct {v0, v1, v3, v3}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;II)V

    iput-object v0, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/widget/PopupWindow;

    iget-object v0, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/widget/PopupWindow;

    const-string v1, "R.style.PopupWindowSwipeAnimationFromRightToLeft"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v4}, Landroid/widget/PopupWindow;->setTouchable(Z)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/widget/PopupWindow;

    new-instance v1, Lcom/com2us/hub/api/ui/h;

    invoke-direct {v1, p0, p1}, Lcom/com2us/hub/api/ui/h;-><init>(Lcom/com2us/hub/api/ui/ViewPagerGuide;Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setTouchInterceptor(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/api/ui/ViewPagerGuide;)Landroid/app/Activity;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/api/ui/ViewPagerGuide;)Landroid/widget/PopupWindow;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/widget/PopupWindow;

    return-object v0
.end method


# virtual methods
.method public destroy()V
    .locals 2

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    :cond_0
    iput-object v1, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/app/Activity;

    iput-object v1, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/support/v4/view/ViewPager;

    iput-object v1, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/widget/PopupWindow;

    return-void
.end method

.method public isWillShow()Z
    .locals 4

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/app/Activity;

    sget-object v2, Lcom/com2us/hub/api/resource/LocalStorage;->HUB_SharedPreferences:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "viewpagerguidecount"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    const/4 v3, 0x2

    if-le v2, v3, :cond_0

    :goto_0
    return v0

    :cond_0
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "viewpagerguidecount"

    add-int/lit8 v2, v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    const/4 v0, 0x1

    goto :goto_0
.end method

.method public startAnimation()V
    .locals 2

    invoke-virtual {p0}, Lcom/com2us/hub/api/ui/ViewPagerGuide;->isWillShow()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/hub/api/ui/i;

    invoke-direct {v1, p0}, Lcom/com2us/hub/api/ui/i;-><init>(Lcom/com2us/hub/api/ui/ViewPagerGuide;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method public stopAnimation()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/hub/api/ui/j;

    invoke-direct {v1, p0}, Lcom/com2us/hub/api/ui/j;-><init>(Lcom/com2us/hub/api/ui/ViewPagerGuide;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
