.class public Lcom/com2us/hub/api/ui/quickaction/QuickAction;
.super Lcom/com2us/hub/api/ui/quickaction/PopupWindows;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/api/ui/quickaction/QuickAction$OnActionItemClickListener;
    }
.end annotation


# static fields
.field protected static final ANIM_AUTO:I = 0x5

.field protected static final ANIM_GROW_FROM_CENTER:I = 0x3

.field protected static final ANIM_GROW_FROM_LEFT:I = 0x1

.field protected static final ANIM_GROW_FROM_RIGHT:I = 0x2

.field protected static final ANIM_REFLECT:I = 0x4


# instance fields
.field private a:I

.field private a:Landroid/view/LayoutInflater;

.field private a:Landroid/view/View;

.field private a:Landroid/view/ViewGroup;

.field private a:Landroid/widget/ImageView;

.field private a:Landroid/widget/ScrollView;

.field private a:Lcom/com2us/hub/api/ui/quickaction/QuickAction$OnActionItemClickListener;

.field private b:I

.field private b:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0, p1}, Lcom/com2us/hub/api/ui/quickaction/PopupWindows;-><init>(Landroid/content/Context;)V

    const-string v0, "layout_inflater"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:Landroid/view/LayoutInflater;

    const-string v0, "R.layout.popup"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->setRootViewId(I)V

    const/4 v0, 0x5

    iput v0, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->b:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:I

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/api/ui/quickaction/QuickAction;)Lcom/com2us/hub/api/ui/quickaction/QuickAction$OnActionItemClickListener;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:Lcom/com2us/hub/api/ui/quickaction/QuickAction$OnActionItemClickListener;

    return-object v0
.end method

.method private a(II)V
    .locals 4

    const-string v0, "R.id.arrow_up"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:Landroid/widget/ImageView;

    :goto_0
    const-string v1, "R.id.arrow_up"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    if-ne p1, v1, :cond_1

    iget-object v1, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->b:Landroid/widget/ImageView;

    :goto_1
    iget-object v2, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getMeasuredWidth()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    div-int/lit8 v2, v2, 0x2

    sub-int v2, p2, v2

    iput v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    const/4 v0, 0x4

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->b:Landroid/widget/ImageView;

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:Landroid/widget/ImageView;

    goto :goto_1
.end method

.method private a(IIZ)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getMeasuredWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int v0, p2, v0

    iget v1, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->b:I

    packed-switch v1, :pswitch_data_0

    :goto_0
    return-void

    :pswitch_0
    iget-object v1, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->mWindow:Landroid/widget/PopupWindow;

    if-eqz p3, :cond_0

    const-string v0, "R.style.Animations_PopUpMenu_Left"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    :goto_1
    invoke-virtual {v1, v0}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    goto :goto_0

    :cond_0
    const-string v0, "R.style.Animations_PopDownMenu_Left"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    goto :goto_1

    :pswitch_1
    iget-object v1, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->mWindow:Landroid/widget/PopupWindow;

    if-eqz p3, :cond_1

    const-string v0, "R.style.Animations_PopUpMenu_Right"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    :goto_2
    invoke-virtual {v1, v0}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    goto :goto_0

    :cond_1
    const-string v0, "R.style.Animations_PopDownMenu_Right"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    goto :goto_2

    :pswitch_2
    iget-object v1, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->mWindow:Landroid/widget/PopupWindow;

    if-eqz p3, :cond_2

    const-string v0, "R.style.Animations_PopUpMenu_Center"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    :goto_3
    invoke-virtual {v1, v0}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    goto :goto_0

    :cond_2
    const-string v0, "R.style.Animations_PopDownMenu_Center"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    goto :goto_3

    :pswitch_3
    iget-object v1, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->mWindow:Landroid/widget/PopupWindow;

    if-eqz p3, :cond_3

    const-string v0, "R.style.Animations_PopUpMenu_Reflect"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    :goto_4
    invoke-virtual {v1, v0}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    goto :goto_0

    :cond_3
    const-string v0, "R.style.Animations_PopDownMenu_Reflect"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    goto :goto_4

    :pswitch_4
    div-int/lit8 v1, p1, 0x4

    if-gt v0, v1, :cond_5

    iget-object v1, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->mWindow:Landroid/widget/PopupWindow;

    if-eqz p3, :cond_4

    const-string v0, "R.style.Animations_PopUpMenu_Left"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    :goto_5
    invoke-virtual {v1, v0}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    goto :goto_0

    :cond_4
    const-string v0, "R.style.Animations_PopDownMenu_Left"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    goto :goto_5

    :cond_5
    div-int/lit8 v1, p1, 0x4

    if-le v0, v1, :cond_7

    div-int/lit8 v1, p1, 0x4

    mul-int/lit8 v1, v1, 0x3

    if-ge v0, v1, :cond_7

    iget-object v1, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->mWindow:Landroid/widget/PopupWindow;

    if-eqz p3, :cond_6

    const-string v0, "R.style.Animations_PopUpMenu_Center"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    :goto_6
    invoke-virtual {v1, v0}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    goto/16 :goto_0

    :cond_6
    const-string v0, "R.style.Animations_PopDownMenu_Center"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    goto :goto_6

    :cond_7
    iget-object v1, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->mWindow:Landroid/widget/PopupWindow;

    if-eqz p3, :cond_8

    const-string v0, "R.style.Animations_PopUpMenu_Right"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    :goto_7
    invoke-virtual {v1, v0}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    goto/16 :goto_0

    :cond_8
    const-string v0, "R.style.Animations_PopDownMenu_Right"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    goto :goto_7

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method


# virtual methods
.method public addActionItem(Lcom/com2us/hub/api/ui/quickaction/ActionItem;)V
    .locals 7

    const/16 v6, 0x8

    const/4 v5, 0x1

    invoke-virtual {p1}, Lcom/com2us/hub/api/ui/quickaction/ActionItem;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/com2us/hub/api/ui/quickaction/ActionItem;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    iget-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:Landroid/view/LayoutInflater;

    const-string v1, "R.layout.action_item"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v4

    const-string v0, "R.id.iv_icon"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v4, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    const-string v1, "R.id.tv_title"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v4, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-eqz v3, :cond_0

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :goto_0
    if-eqz v2, :cond_1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    iget v0, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:I

    new-instance v1, Lcom/com2us/hub/api/ui/quickaction/b;

    invoke-direct {v1, p0, v0}, Lcom/com2us/hub/api/ui/quickaction/b;-><init>(Lcom/com2us/hub/api/ui/quickaction/QuickAction;I)V

    invoke-virtual {v4, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setClickable(Z)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:Landroid/view/ViewGroup;

    iget v1, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:I

    invoke-virtual {v0, v4, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    iget v0, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:I

    return-void

    :cond_0
    invoke-virtual {v0, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    :cond_1
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1
.end method

.method public setAnimStyle(I)V
    .locals 0

    iput p1, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->b:I

    return-void
.end method

.method public setOnActionItemClickListener(Lcom/com2us/hub/api/ui/quickaction/QuickAction$OnActionItemClickListener;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:Lcom/com2us/hub/api/ui/quickaction/QuickAction$OnActionItemClickListener;

    return-void
.end method

.method public setRootViewId(I)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:Landroid/view/LayoutInflater;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:Landroid/view/View;

    iget-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:Landroid/view/View;

    const-string v1, "R.id.tracks"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:Landroid/view/ViewGroup;

    iget-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:Landroid/view/View;

    const-string v1, "R.id.arrow_down"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->b:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:Landroid/view/View;

    const-string v1, "R.id.arrow_up"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:Landroid/view/View;

    const-string v1, "R.id.scroller"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    iput-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:Landroid/widget/ScrollView;

    iget-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:Landroid/view/View;

    invoke-virtual {p0, v0}, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method public show(Landroid/view/View;)V
    .locals 9

    const/4 v1, 0x1

    const/4 v4, 0x0

    const/4 v8, -0x2

    invoke-virtual {p0}, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->preShow()V

    const/4 v0, 0x2

    new-array v0, v0, [I

    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    new-instance v5, Landroid/graphics/Rect;

    aget v2, v0, v4

    aget v3, v0, v1

    aget v6, v0, v4

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v7

    add-int/2addr v6, v7

    aget v0, v0, v1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v7

    add-int/2addr v0, v7

    invoke-direct {v5, v2, v3, v6, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:Landroid/view/View;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v2, v8, v8}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:Landroid/view/View;

    invoke-virtual {v0, v8, v8}, Landroid/view/View;->measure(II)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    iget-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    iget-object v3, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->mWindowManager:Landroid/view/WindowManager;

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Display;->getWidth()I

    move-result v6

    iget-object v3, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->mWindowManager:Landroid/view/WindowManager;

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Display;->getHeight()I

    move-result v3

    iget v7, v5, Landroid/graphics/Rect;->left:I

    add-int/2addr v7, v0

    if-le v7, v6, :cond_0

    iget v7, v5, Landroid/graphics/Rect;->left:I

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v8

    sub-int/2addr v0, v8

    sub-int v0, v7, v0

    :goto_0
    iget v7, v5, Landroid/graphics/Rect;->top:I

    iget v8, v5, Landroid/graphics/Rect;->bottom:I

    sub-int v8, v3, v8

    if-le v7, v8, :cond_2

    move v3, v1

    :goto_1
    if-eqz v3, :cond_4

    if-le v2, v7, :cond_3

    const/16 v1, 0xf

    iget-object v2, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:Landroid/widget/ScrollView;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v8

    sub-int/2addr v7, v8

    iput v7, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    move v2, v1

    :goto_2
    if-eqz v3, :cond_6

    const-string v1, "R.id.arrow_down"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    :goto_3
    invoke-virtual {v5}, Landroid/graphics/Rect;->centerX()I

    move-result v7

    sub-int/2addr v7, v0

    invoke-direct {p0, v1, v7}, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a(II)V

    invoke-virtual {v5}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    invoke-direct {p0, v6, v1, v3}, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a(IIZ)V

    iget-object v1, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->mWindow:Landroid/widget/PopupWindow;

    invoke-virtual {v1, p1, v4, v0, v2}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    return-void

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v7

    if-le v7, v0, :cond_1

    invoke-virtual {v5}, Landroid/graphics/Rect;->centerX()I

    move-result v7

    div-int/lit8 v0, v0, 0x2

    sub-int v0, v7, v0

    goto :goto_0

    :cond_1
    iget v0, v5, Landroid/graphics/Rect;->left:I

    goto :goto_0

    :cond_2
    move v3, v4

    goto :goto_1

    :cond_3
    iget v1, v5, Landroid/graphics/Rect;->top:I

    sub-int/2addr v1, v2

    move v2, v1

    goto :goto_2

    :cond_4
    iget v1, v5, Landroid/graphics/Rect;->bottom:I

    if-le v2, v8, :cond_5

    iget-object v2, p0, Lcom/com2us/hub/api/ui/quickaction/QuickAction;->a:Landroid/widget/ScrollView;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iput v8, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_5
    move v2, v1

    goto :goto_2

    :cond_6
    const-string v1, "R.id.arrow_up"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    goto :goto_3
.end method
