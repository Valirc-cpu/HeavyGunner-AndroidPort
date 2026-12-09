.class Lcom/com2us/hub/activity/dQ;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/dP;

.field private final synthetic a:Lcom/com2us/hub/api/resource/CurrentUser;

.field private final synthetic a:Ljava/util/HashMap;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/dP;Ljava/util/HashMap;Lcom/com2us/hub/api/resource/CurrentUser;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/dQ;->a:Lcom/com2us/hub/activity/dP;

    iput-object p2, p0, Lcom/com2us/hub/activity/dQ;->a:Ljava/util/HashMap;

    iput-object p3, p0, Lcom/com2us/hub/activity/dQ;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/com2us/hub/activity/dQ;->a:Ljava/util/HashMap;

    const-string v1, "result"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/dQ;->a:Ljava/util/HashMap;

    const-string v1, "result"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "100"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/dQ;->a:Lcom/com2us/hub/activity/dP;

    invoke-static {v0}, Lcom/com2us/hub/activity/dP;->a(Lcom/com2us/hub/activity/dP;)Lcom/com2us/hub/activity/ActivityMyInfo;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfo;->a(Lcom/com2us/hub/activity/ActivityMyInfo;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v1, p0, Lcom/com2us/hub/activity/dQ;->a:Lcom/com2us/hub/activity/dP;

    invoke-static {v1}, Lcom/com2us/hub/activity/dP;->a(Lcom/com2us/hub/activity/dP;)Lcom/com2us/hub/activity/ActivityMyInfo;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityMyInfo;->b(Lcom/com2us/hub/activity/ActivityMyInfo;)Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    const/high16 v3, 0x41300000    # 11.0f

    const/4 v4, 0x2

    invoke-static {v2, v3, v4}, Lcom/com2us/hub/util/Util;->setRoundedCornerBitmap(Landroid/graphics/Bitmap;FI)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object v2, p0, Lcom/com2us/hub/activity/dQ;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    iget-object v1, p0, Lcom/com2us/hub/activity/dQ;->a:Ljava/util/HashMap;

    const-string v3, "privavatar"

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, v2, Lcom/com2us/hub/api/resource/CurrentUser;->privavatar:Ljava/lang/String;

    iget-object v1, p0, Lcom/com2us/hub/activity/dQ;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->bmp_privavatar:Landroid/graphics/Bitmap;

    :goto_0
    invoke-static {}, Lcom/com2us/hub/internal/UIAssistance;->dismissProgressDialog()V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/dQ;->a:Ljava/util/HashMap;

    const-string v1, "result"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/dQ;->a:Ljava/util/HashMap;

    const-string v1, "result"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "240"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/dQ;->a:Lcom/com2us/hub/activity/dP;

    invoke-static {v0}, Lcom/com2us/hub/activity/dP;->a(Lcom/com2us/hub/activity/dP;)Lcom/com2us/hub/activity/ActivityMyInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityMyInfo;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/dQ;->a:Lcom/com2us/hub/activity/dP;

    invoke-static {v1}, Lcom/com2us/hub/activity/dP;->a(Lcom/com2us/hub/activity/dP;)Lcom/com2us/hub/activity/ActivityMyInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/activity/ActivityMyInfo;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "R.string.HUB_MYINFO_TEXT_NOT_PUBLIC_AVARTAR_URL"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/com2us/hub/activity/dQ;->a:Lcom/com2us/hub/activity/dP;

    invoke-static {v0}, Lcom/com2us/hub/activity/dP;->a(Lcom/com2us/hub/activity/dP;)Lcom/com2us/hub/activity/ActivityMyInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityMyInfo;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/dQ;->a:Lcom/com2us/hub/activity/dP;

    invoke-static {v1}, Lcom/com2us/hub/activity/dP;->a(Lcom/com2us/hub/activity/dP;)Lcom/com2us/hub/activity/ActivityMyInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/activity/ActivityMyInfo;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "R.string.HUB_ERRORMSG_NETWORK_OFFLINE"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0
.end method
