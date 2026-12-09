.class public Lcom/com2us/hub/activity/ActivityAccountEditRegion;
.super Lcom/com2us/hub/activity/HubActivity;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/activity/ActivityAccountEditRegion$AsyncTaskForAccountEdit;
    }
.end annotation


# instance fields
.field private a:Landroid/os/Handler;

.field a:Landroid/widget/ImageView;

.field a:Landroid/widget/TextView;

.field a:Lcom/com2us/hub/activity/ActivityAccountEditRegion$AsyncTaskForAccountEdit;

.field private a:Lcom/com2us/hub/activity/CountryFlagAdapter;

.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/com2us/hub/activity/HubActivity;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->a:Lcom/com2us/hub/activity/ActivityAccountEditRegion$AsyncTaskForAccountEdit;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->a:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->b:Ljava/lang/String;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityAccountEditRegion;)Lcom/com2us/hub/activity/CountryFlagAdapter;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->a:Lcom/com2us/hub/activity/CountryFlagAdapter;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityAccountEditRegion;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->a:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityAccountEditRegion;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->a:Ljava/lang/String;

    return-void
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityAccountEditRegion;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->b:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityAccountEditRegion;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method a(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public clickBtnSave(Landroid/view/View;)V
    .locals 4

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->a:Lcom/com2us/hub/activity/ActivityAccountEditRegion$AsyncTaskForAccountEdit;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->a:Lcom/com2us/hub/activity/ActivityAccountEditRegion$AsyncTaskForAccountEdit;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityAccountEditRegion$AsyncTaskForAccountEdit;->getStatus()Landroid/os/AsyncTask$Status;

    move-result-object v0

    sget-object v1, Landroid/os/AsyncTask$Status;->RUNNING:Landroid/os/AsyncTask$Status;

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask$Status;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    new-instance v0, Lcom/com2us/hub/activity/ActivityAccountEditRegion$AsyncTaskForAccountEdit;

    invoke-direct {v0, p0, p1}, Lcom/com2us/hub/activity/ActivityAccountEditRegion$AsyncTaskForAccountEdit;-><init>(Lcom/com2us/hub/activity/ActivityAccountEditRegion;Landroid/view/View;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->a:Lcom/com2us/hub/activity/ActivityAccountEditRegion$AsyncTaskForAccountEdit;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->a:Lcom/com2us/hub/activity/ActivityAccountEditRegion$AsyncTaskForAccountEdit;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->a:Ljava/lang/String;

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityAccountEditRegion$AsyncTaskForAccountEdit;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0
.end method

.method public clickEditRegion(Landroid/view/View;)V
    .locals 4

    const/4 v3, 0x0

    invoke-virtual {p1, v3}, Landroid/view/View;->setEnabled(Z)V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Country"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Cancel"

    new-instance v2, Lcom/com2us/hub/activity/r;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/r;-><init>(Lcom/com2us/hub/activity/ActivityAccountEditRegion;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->a:Lcom/com2us/hub/activity/CountryFlagAdapter;

    new-instance v2, Lcom/com2us/hub/activity/s;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/s;-><init>(Lcom/com2us/hub/activity/ActivityAccountEditRegion;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->a:Landroid/os/Handler;

    invoke-static {v1, v3}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setDismissMessage(Landroid/os/Message;)V

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-static {}, Lcom/com2us/hub/api/resource/CountryFlag;->getInstance()Lcom/com2us/hub/api/resource/CountryFlag;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->b:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/com2us/hub/api/resource/CountryFlag;->getIndexByCountryname(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setSelection(I)V

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method public clickNavigationBack(Landroid/view/View;)V
    .locals 0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->onBackPressed()V

    return-void
.end method

.method public onBackPressed()V
    .locals 3

    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/com2us/hub/activity/ActivityMyInfoEdit;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x24000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->setTheme(I)V

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "R.layout.hub_activity_account_edit_region"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->setContentView(I)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    const-string v0, "R.id.editText_region"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->a:Landroid/widget/TextView;

    const-string v0, "R.id.nationImage"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->a:Landroid/widget/ImageView;

    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->countryCode:Ljava/lang/String;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->a:Ljava/lang/String;

    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->countryName:Ljava/lang/String;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->b:Ljava/lang/String;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->a:Landroid/widget/ImageView;

    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v3, v1, Lcom/com2us/hub/api/resource/CurrentUser;->bmp_flag:Landroid/graphics/Bitmap;

    invoke-direct {v2, v3}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->a:Landroid/widget/TextView;

    iget-object v1, v1, Lcom/com2us/hub/api/resource/CurrentUser;->countryName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v0, Lcom/com2us/hub/activity/CountryFlagAdapter;

    const-string v1, "R.layout.hub_item_country_flag"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-static {}, Lcom/com2us/hub/api/resource/CountryFlag;->getInstance()Lcom/com2us/hub/api/resource/CountryFlag;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/CountryFlag;->getArrayCountryname_SortedByCountryname()[Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, p0, v1, v2}, Lcom/com2us/hub/activity/CountryFlagAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->a:Lcom/com2us/hub/activity/CountryFlagAdapter;

    new-instance v0, Lcom/com2us/hub/activity/q;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/q;-><init>(Lcom/com2us/hub/activity/ActivityAccountEditRegion;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->a:Landroid/os/Handler;

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onDestroy()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->onBackPressed()V

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onNewIntent(Landroid/content/Intent;)V

    return-void
.end method

.method protected onPause()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onPause()V

    return-void
.end method

.method protected onRestart()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onRestart()V

    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Bundle;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onRestoreInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onResume()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onResume()V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onStart()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onStart()V

    return-void
.end method

.method protected onStop()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onStop()V

    return-void
.end method
