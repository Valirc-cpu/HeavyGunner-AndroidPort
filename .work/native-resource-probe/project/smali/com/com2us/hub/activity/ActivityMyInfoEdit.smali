.class public Lcom/com2us/hub/activity/ActivityMyInfoEdit;
.super Landroid/app/Activity;


# static fields
.field public static final CODE_PRIVATE_AVATAR_CROP_FROM_CAMERA:I = 0x7

.field public static final CODE_PRIVATE_AVATAR_PICK_FROM_ALBUM:I = 0x6

.field public static final CODE_PRIVATE_AVATAR_PICK_FROM_CAMERA:I = 0x5

.field public static final CODE_PUBLIC_AVATAR_CROP_FROM_CAMERA:I = 0x4

.field public static final CODE_PUBLIC_AVATAR_PICK_FROM_ALBUM:I = 0x3

.field public static final CODE_PUBLIC_AVATAR_PICK_FROM_CAMERA:I = 0x2

.field public static final CODE_PUBLIC_AVATAR_PICK_FROM_GAME_CHARACTER:I = 0x1

.field private static a:I


# instance fields
.field private a:Landroid/net/Uri;

.field private a:Landroid/widget/ImageView;

.field private a:Landroid/widget/RelativeLayout;

.field private a:Landroid/widget/TextView;

.field private a:Ljava/lang/String;

.field private b:Landroid/widget/ImageView;

.field private b:Landroid/widget/TextView;

.field private b:Ljava/lang/String;

.field private c:Landroid/widget/TextView;

.field private c:Ljava/lang/String;

.field private d:Landroid/widget/TextView;

.field private e:Landroid/widget/TextView;

.field private f:Landroid/widget/TextView;

.field private g:Landroid/widget/TextView;

.field private h:Landroid/widget/TextView;

.field private i:Landroid/widget/TextView;

.field private j:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x4c

    sput v0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityMyInfoEdit;)Landroid/widget/ImageView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Landroid/widget/ImageView;

    return-object v0
.end method

.method private a()V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private a(I)V
    .locals 4

    new-instance v1, Landroid/content/Intent;

    const-string v0, "android.media.action.IMAGE_CAPTURE"

    invoke-direct {v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "tmp_"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ".jpg"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getMainActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->sdcardReady(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "mj"

    const-string v3, "sdcardReady true"

    invoke-static {v0, v3}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    invoke-direct {v0, v3, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Landroid/net/Uri;

    :goto_0
    const-string v0, "mj"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "doTakePhotoAction : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Landroid/net/Uri;

    invoke-virtual {v3}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "output"

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Landroid/net/Uri;

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    invoke-virtual {p0, v1, p1}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    :cond_0
    const-string v0, "mj"

    const-string v3, "sdcardReady flase"

    invoke-static {v0, v3}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x3

    :try_start_0
    invoke-virtual {p0, v2, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    :goto_1
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getFilesDir()Ljava/io/File;

    move-result-object v3

    invoke-direct {v0, v3, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Landroid/net/Uri;

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    goto :goto_1

    :catch_1
    move-exception v0

    goto :goto_1
.end method

.method private a(Landroid/graphics/Bitmap;)V
    .locals 2

    new-instance v0, Lcom/com2us/hub/activity/ev;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/ev;-><init>(Lcom/com2us/hub/activity/ActivityMyInfoEdit;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/activity/ew;

    invoke-direct {v1, p0, p1}, Lcom/com2us/hub/activity/ew;-><init>(Lcom/com2us/hub/activity/ActivityMyInfoEdit;Landroid/graphics/Bitmap;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityMyInfoEdit;)V
    .locals 0

    invoke-direct {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->b()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityMyInfoEdit;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a(I)V

    return-void
.end method

.method private b()V
    .locals 2

    new-instance v0, Lcom/com2us/hub/activity/es;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/es;-><init>(Lcom/com2us/hub/activity/ActivityMyInfoEdit;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/activity/et;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/et;-><init>(Lcom/com2us/hub/activity/ActivityMyInfoEdit;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private b(I)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.PICK"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "vnd.android.cursor.dir/image"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v0, p1}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityMyInfoEdit;)V
    .locals 0

    invoke-direct {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a()V

    return-void
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityMyInfoEdit;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->b(I)V

    return-void
.end method

.method private c()V
    .locals 3

    const-string v0, "mj"

    const-string v1, "callbackForJNI"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v1}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    sget-object v2, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParamAvatar:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    invoke-virtual {v1, v2}, Lcom/com2us/hub/jni/HubParamFactory;->AddParamType(Lcom/com2us/hub/jni/HubParamFactory$ParamType;)V

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/com2us/hub/api/resource/CurrentUser;->uid:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubUserAvatarSize;->HubUserAvatarSize_100px:Lcom/com2us/hub/api/CSHubType$HubUserAvatarSize;

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$HubUserAvatarSize;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginAvatarDownload:Lcom/com2us/hub/api/CSHubType$HubEventType;

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/HubConstant;->HubEventCallback(Lcom/com2us/hub/api/CSHubType$HubEventType;Lcom/com2us/hub/jni/HubParamFactory;)V

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubCommandType;->HubCommandType_PublicAvatarModify:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/HubConstant;->postHandlerForCallback(Lcom/com2us/hub/api/CSHubType$HubCommandType;I)V

    return-void
.end method

.method static synthetic c(Lcom/com2us/hub/activity/ActivityMyInfoEdit;)V
    .locals 0

    invoke-direct {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->c()V

    return-void
.end method


# virtual methods
.method public clickEditAuth(Landroid/view/View;)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/com2us/hub/activity/ActivityAccountEditAuth;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public clickEditBirthday(Landroid/view/View;)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public clickEditBloodtype(Landroid/view/View;)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public clickEditComment(Landroid/view/View;)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/com2us/hub/activity/ActivityAccountEditComment;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public clickEditEmail(Landroid/view/View;)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/com2us/hub/activity/ActivityAccountEditEmail;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public clickEditGender(Landroid/view/View;)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/com2us/hub/activity/ActivityAccountEditGender;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public clickEditPassword(Landroid/view/View;)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/com2us/hub/activity/ActivityAccountEditPassword;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public clickEditPhone(Landroid/view/View;)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/com2us/hub/activity/ActivityAccountEditPhone;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public clickEditPrivateAvatar(Landroid/view/View;)V
    .locals 4

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "R.string.HUB_MYINFO_TEXT_TAKE_A_PHOTO"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "R.string.HUB_MYINFO_TEXT_TAKE_A_GALLERY"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "R.string.HUB_MYINFO_TEXT_USE_PUBLIC"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    new-instance v1, Landroid/widget/ArrayAdapter;

    const v2, 0x1090011

    invoke-direct {v1, p0, v2, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "R.string.HUB_MYINFO_TEXT_SELECT_PRIVATE"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const/4 v2, -0x1

    new-instance v3, Lcom/com2us/hub/activity/eq;

    invoke-direct {v3, p0}, Lcom/com2us/hub/activity/eq;-><init>(Lcom/com2us/hub/activity/ActivityMyInfoEdit;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems(Landroid/widget/ListAdapter;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public clickEditPublicAvatar(Landroid/view/View;)V
    .locals 4

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "R.string.HUB_MYINFO_TEXT_TAKE_A_PHOTO"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "R.string.HUB_MYINFO_TEXT_TAKE_A_GALLERY"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "R.string.HUB_MYINFO_TEXT_SELECT_CHARACTER"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    new-instance v1, Landroid/widget/ArrayAdapter;

    const v2, 0x1090011

    invoke-direct {v1, p0, v2, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "R.string.HUB_MYINFO_TEXT_PUBLIC_AVATAR"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const/4 v2, -0x1

    new-instance v3, Lcom/com2us/hub/activity/er;

    invoke-direct {v3, p0}, Lcom/com2us/hub/activity/er;-><init>(Lcom/com2us/hub/activity/ActivityMyInfoEdit;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems(Landroid/widget/ListAdapter;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public clickEditRegion(Landroid/view/View;)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/com2us/hub/activity/ActivityAccountEditRegion;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public clickEditUsername(Landroid/view/View;)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/com2us/hub/activity/ActivityAccountEditUsername;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 6

    const/4 v5, 0x4

    const/16 v4, 0x1f4

    const/4 v3, 0x1

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const-string v0, "mj"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ActivityMyInfoEdit handleActivityResult : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "mj"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ActivityMyInfoEdit resultCode : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    if-eq p2, v0, :cond_0

    const-string v0, "mj"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ActivityMyInfoEdit resultCode : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    packed-switch p1, :pswitch_data_0

    :cond_1
    :goto_0
    return-void

    :pswitch_0
    :try_start_0
    const-string v0, "url"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    const-string v0, "icon"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->getByteArrayExtra(Ljava/lang/String;)[B

    move-result-object v0

    const-string v1, "mj"

    const-string v2, "CODE_PUBLIC_AVATAR"

    invoke-static {v1, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Landroid/widget/ImageView;

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->getBitmapFromByteArr([B)Landroid/graphics/Bitmap;

    move-result-object v0

    const/high16 v2, 0x41300000    # 11.0f

    const/4 v3, 0x2

    invoke-static {v0, v2, v3}, Lcom/com2us/hub/util/Util;->setRoundedCornerBitmap(Landroid/graphics/Bitmap;FI)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    invoke-direct {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->c()V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0

    :pswitch_1
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Landroid/net/Uri;

    if-nez v0, :cond_2

    const-string v0, "mj"

    const-string v1, "CODE_PUBLIC_AVATAR_CROP_FROM_CAMERA mImageCaptureUri is null"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    const-string v0, "mj"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CODE_PUBLIC_AVATAR_CROP_FROM_CAMERA mImageCaptureUri is "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Landroid/net/Uri;

    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    :try_start_1
    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Landroid/net/Uri;

    invoke-static {v0, v2}, Landroid/provider/MediaStore$Images$Media;->getBitmap(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-ne p1, v5, :cond_4

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-le v2, v4, :cond_3

    const/16 v2, 0x1f4

    const/16 v3, 0x1f4

    const/4 v4, 0x1

    invoke-static {v0, v2, v3, v4}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    :cond_3
    invoke-direct {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a(Landroid/graphics/Bitmap;)V

    :cond_4
    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3

    goto/16 :goto_0

    :catch_1
    move-exception v0

    goto/16 :goto_0

    :pswitch_2
    :try_start_2
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Landroid/net/Uri;
    :try_end_2
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_2

    :pswitch_3
    const-string v0, "mj"

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.android.camera.action.CROP"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Landroid/net/Uri;

    const-string v2, "image/*"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "aspectX"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "aspectY"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "scale"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    invoke-virtual {p0, v1, v5}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->startActivityForResult(Landroid/content/Intent;I)V

    goto/16 :goto_0

    :catch_2
    move-exception v0

    goto/16 :goto_0

    :catch_3
    move-exception v0

    goto/16 :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public onBackPressed()V
    .locals 0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->finish()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 4

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->setTheme(I)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "R.layout.hub_activity_my_info_edit"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->setContentView(I)V

    const-string v0, "R.string.HUB_ACCOUNTEDIT_GENDER_TEXT_MAN"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Ljava/lang/String;

    const-string v0, "R.string.HUB_ACCOUNTEDIT_GENDER_TEXT_WOMAN"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->b:Ljava/lang/String;

    const-string v0, "R.string.HUB_ACCOUNTEDIT_GENDER_TEXT_NOT"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->c:Ljava/lang/String;

    const/4 v0, 0x1

    const/high16 v1, 0x42500000    # 52.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    add-int/lit8 v0, v0, 0x3

    sput v0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:I

    const-string v0, "mj"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cell height is :"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v2, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    const-string v0, "R.id.navigationTitle"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->i:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->i:Landroid/widget/TextView;

    iget-object v2, v1, Lcom/com2us/hub/api/resource/CurrentUser;->nickname:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "R.id.editText_username"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Landroid/widget/TextView;

    const-string v0, "R.id.editText_email"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->b:Landroid/widget/TextView;

    const-string v0, "R.id.editText_gender"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->c:Landroid/widget/TextView;

    const-string v0, "R.id.editText_region"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->d:Landroid/widget/TextView;

    const-string v0, "R.id.editText_phonenumber"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->e:Landroid/widget/TextView;

    const-string v0, "R.id.editText_birthday"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->f:Landroid/widget/TextView;

    const-string v0, "R.id.editText_auth"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->g:Landroid/widget/TextView;

    const-string v0, "R.id.editText_bloodtype"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->h:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->b:Landroid/widget/TextView;

    iget-object v2, v1, Lcom/com2us/hub/api/resource/CurrentUser;->email:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->gender:Ljava/lang/String;

    const-string v2, "M"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->c:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Landroid/widget/TextView;

    iget-object v2, v1, Lcom/com2us/hub/api/resource/CurrentUser;->nickname:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->d:Landroid/widget/TextView;

    iget-object v2, v1, Lcom/com2us/hub/api/resource/CurrentUser;->countryName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->e:Landroid/widget/TextView;

    iget-object v2, v1, Lcom/com2us/hub/api/resource/CurrentUser;->phonenumber:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->f:Landroid/widget/TextView;

    iget-object v2, v1, Lcom/com2us/hub/api/resource/CurrentUser;->birthday:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "R.id.hub_myinfo_cell_gender"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Landroid/widget/RelativeLayout;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Landroid/widget/TextView;

    const-string v2, "#FFFFFF"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->gender:Ljava/lang/String;

    const-string v2, "M"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->gender:Ljava/lang/String;

    const-string v2, "F"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Landroid/widget/RelativeLayout;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout;->setClickable(Z)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->c:Landroid/widget/TextView;

    const-string v2, "#FFFFFF"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_1
    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->auth:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->auth:Ljava/lang/String;

    const-string v2, "0"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    :cond_2
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->g:Landroid/widget/TextView;

    const-string v2, "R.string.HUB_MYINFO_TEXT_AUTH_EVERYONE"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    :goto_1
    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->bloodtype:Ljava/lang/String;

    if-eqz v0, :cond_4

    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->bloodtype:Ljava/lang/String;

    const-string v2, "U"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    :cond_4
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->h:Landroid/widget/TextView;

    const-string v2, "R.string.HUB_MYINFO_TEXT_BLOODTYPE_NONE"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_5
    :goto_2
    const-string v0, "R.id.nationImage"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->b:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->b:Landroid/widget/ImageView;

    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v3, v1, Lcom/com2us/hub/api/resource/CurrentUser;->bmp_flag:Landroid/graphics/Bitmap;

    invoke-direct {v2, v3}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const-string v0, "R.id.iv_public"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Landroid/widget/ImageView;

    const-string v0, "R.id.tv_comment"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->j:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->j:Landroid/widget/TextView;

    iget-object v1, v1, Lcom/com2us/hub/api/resource/CurrentUser;->comment:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/activity/en;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/en;-><init>(Lcom/com2us/hub/activity/ActivityMyInfoEdit;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Landroid/widget/ImageView;

    new-instance v1, Lcom/com2us/hub/activity/ep;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/ep;-><init>(Lcom/com2us/hub/activity/ActivityMyInfoEdit;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    :cond_6
    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->gender:Ljava/lang/String;

    const-string v2, "F"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->c:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->b:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    :cond_7
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->c:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->c:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    :cond_8
    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->auth:Ljava/lang/String;

    const-string v2, "1"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->g:Landroid/widget/TextView;

    const-string v2, "R.string.HUB_MYINFO_TEXT_AUTH_FRIENDONLY"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_1

    :cond_9
    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->auth:Ljava/lang/String;

    const-string v2, "2"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->g:Landroid/widget/TextView;

    const-string v2, "R.string.HUB_MYINFO_TEXT_AUTH_NONE"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_1

    :cond_a
    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->bloodtype:Ljava/lang/String;

    const-string v2, "A"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->h:Landroid/widget/TextView;

    const-string v2, "R.string.HUB_MYINFO_TEXT_BLOODTYPE_A"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_2

    :cond_b
    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->bloodtype:Ljava/lang/String;

    const-string v2, "B"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->h:Landroid/widget/TextView;

    const-string v2, "R.string.HUB_MYINFO_TEXT_BLOODTYPE_B"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_2

    :cond_c
    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->bloodtype:Ljava/lang/String;

    const-string v2, "AB"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->h:Landroid/widget/TextView;

    const-string v2, "R.string.HUB_MYINFO_TEXT_BLOODTYPE_AB"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_2

    :cond_d
    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->bloodtype:Ljava/lang/String;

    const-string v2, "O"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->h:Landroid/widget/TextView;

    const-string v2, "R.string.HUB_MYINFO_TEXT_BLOODTYPE_O"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_2
.end method

.method protected onDestroy()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Ljava/lang/String;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->b:Ljava/lang/String;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->c:Ljava/lang/String;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->b:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->c:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->d:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->e:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->f:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->g:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->h:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->i:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->b:Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->j:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Landroid/net/Uri;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->recursiveRecycle(Landroid/view/View;)V

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->onBackPressed()V

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 4

    const/4 v3, 0x0

    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    const-string v0, "refresh"

    invoke-virtual {p1, v0, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    const-string v0, "target"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "email"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->b:Landroid/widget/TextView;

    iget-object v1, v1, Lcom/com2us/hub/api/resource/CurrentUser;->email:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    const-string v2, "phone"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->e:Landroid/widget/TextView;

    iget-object v1, v1, Lcom/com2us/hub/api/resource/CurrentUser;->phonenumber:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_2
    const-string v2, "region"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->d:Landroid/widget/TextView;

    iget-object v2, v1, Lcom/com2us/hub/api/resource/CurrentUser;->countryName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "R.id.nationImage"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v1, v1, Lcom/com2us/hub/api/resource/CurrentUser;->bmp_flag:Landroid/graphics/Bitmap;

    invoke-direct {v2, v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_3
    const-string v2, "password"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "birthday"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->f:Landroid/widget/TextView;

    iget-object v1, v1, Lcom/com2us/hub/api/resource/CurrentUser;->birthday:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_4
    const-string v2, "gender"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->gender:Ljava/lang/String;

    const-string v2, "M"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->c:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->gender:Ljava/lang/String;

    const-string v2, "M"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->gender:Ljava/lang/String;

    const-string v1, "F"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    :cond_5
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->a:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout;->setClickable(Z)V

    goto/16 :goto_0

    :cond_6
    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->gender:Ljava/lang/String;

    const-string v2, "F"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->c:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->b:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_7
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->c:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->c:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_8
    const-string v2, "comment"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->j:Landroid/widget/TextView;

    iget-object v1, v1, Lcom/com2us/hub/api/resource/CurrentUser;->comment:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    :cond_9
    const-string v2, "auth"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->auth:Ljava/lang/String;

    const-string v2, "0"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->g:Landroid/widget/TextView;

    const-string v1, "R.string.HUB_MYINFO_TEXT_AUTH_EVERYONE"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    :cond_a
    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->auth:Ljava/lang/String;

    const-string v2, "1"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->g:Landroid/widget/TextView;

    const-string v1, "R.string.HUB_MYINFO_TEXT_AUTH_FRIENDONLY"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    :cond_b
    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->auth:Ljava/lang/String;

    const-string v1, "2"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->g:Landroid/widget/TextView;

    const-string v1, "R.string.HUB_MYINFO_TEXT_AUTH_NONE"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    :cond_c
    const-string v2, "bloodtype"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->bloodtype:Ljava/lang/String;

    const-string v2, "U"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->h:Landroid/widget/TextView;

    const-string v1, "R.string.HUB_MYINFO_TEXT_BLOODTYPE_NONE"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    :cond_d
    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->bloodtype:Ljava/lang/String;

    const-string v2, "A"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->h:Landroid/widget/TextView;

    const-string v1, "R.string.HUB_MYINFO_TEXT_BLOODTYPE_A"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    :cond_e
    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->bloodtype:Ljava/lang/String;

    const-string v2, "B"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->h:Landroid/widget/TextView;

    const-string v1, "R.string.HUB_MYINFO_TEXT_BLOODTYPE_B"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    :cond_f
    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->bloodtype:Ljava/lang/String;

    const-string v2, "AB"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->h:Landroid/widget/TextView;

    const-string v1, "R.string.HUB_MYINFO_TEXT_BLOODTYPE_AB"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    :cond_10
    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->bloodtype:Ljava/lang/String;

    const-string v1, "O"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->h:Landroid/widget/TextView;

    const-string v1, "R.string.HUB_MYINFO_TEXT_BLOODTYPE_O"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0
.end method

.method protected onRestoreInstanceState(Landroid/os/Bundle;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Activity;->onRestoreInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method
