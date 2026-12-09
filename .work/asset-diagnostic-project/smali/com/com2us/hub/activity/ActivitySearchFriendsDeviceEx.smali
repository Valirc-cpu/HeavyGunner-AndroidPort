.class public Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;
.super Landroid/app/Activity;


# static fields
.field private static a:I


# instance fields
.field a:Landroid/database/Cursor;

.field a:Landroid/net/Uri;

.field a:Landroid/widget/ListView;

.field a:Landroid/widget/TextView;

.field private a:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

.field a:Lcom/com2us/hub/api/ui/ViewChanger;

.field private a:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

.field a:Ljava/lang/String;

.field b:Landroid/net/Uri;

.field b:Lcom/com2us/hub/api/ui/ViewChanger;

.field b:Ljava/lang/String;

.field c:Landroid/net/Uri;

.field c:Ljava/lang/String;

.field d:Ljava/lang/String;

.field e:Ljava/lang/String;

.field f:Ljava/lang/String;

.field g:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x4c

    sput v0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/net/Uri;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Ljava/lang/String;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->b:Ljava/lang/String;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->c:Ljava/lang/String;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->b:Landroid/net/Uri;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->d:Ljava/lang/String;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->e:Ljava/lang/String;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->c:Landroid/net/Uri;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->f:Ljava/lang/String;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->g:Ljava/lang/String;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/database/Cursor;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    return-object v0
.end method

.method public static loadContactPhoto(Landroid/content/Context;Landroid/content/ContentResolver;J)Landroid/graphics/Bitmap;
    .locals 7

    const/4 v1, 0x0

    :try_start_0
    const-string v0, "android.provider.ContactsContract$Contacts"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v0, "CONTENT_URI"

    invoke-virtual {v2, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    const-string v3, "openContactPhotoInputStream"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    const-class v6, Landroid/content/ContentResolver;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    const-class v6, Landroid/net/Uri;

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-static {v0, p2, p3}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    const/4 v3, 0x0

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    const/4 v5, 0x1

    aput-object v0, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/InputStream;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "R.drawable.state_games_gameicon_onload"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_1
    return-object v0

    :catch_0
    move-exception v0

    move-object v0, v1

    goto :goto_0

    :cond_0
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_1
.end method


# virtual methods
.method public clickCancelToYou(Landroid/view/View;)V
    .locals 4

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    new-instance v2, Lcom/com2us/hub/activity/fA;

    invoke-direct {v2, p0, v0}, Lcom/com2us/hub/activity/fA;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;Ljava/lang/Integer;)V

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/com2us/hub/activity/fB;

    invoke-direct {v3, p0, v0, v1}, Lcom/com2us/hub/activity/fB;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;Ljava/lang/Integer;Lcom/com2us/hub/api/resource/CurrentUser;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public clickInviteToYou(Landroid/view/View;)V
    .locals 2

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/fE;

    invoke-direct {v1, p0, v0}, Lcom/com2us/hub/activity/fE;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;Lcom/com2us/hub/api/resource/User;)V

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public clickRequestToYou(Landroid/view/View;)V
    .locals 4

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    new-instance v2, Lcom/com2us/hub/activity/fw;

    invoke-direct {v2, p0, v0}, Lcom/com2us/hub/activity/fw;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;Ljava/lang/Integer;)V

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/com2us/hub/activity/fx;

    invoke-direct {v3, p0, v0, v1}, Lcom/com2us/hub/activity/fx;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;Ljava/lang/Integer;Lcom/com2us/hub/api/resource/CurrentUser;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public getContacts(Landroid/content/Context;)Ljava/util/ArrayList;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/com2us/hub/api/resource/User;",
            ">;"
        }
    .end annotation

    const/4 v8, 0x0

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    :try_start_0
    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/net/Uri;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/database/Cursor;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v0

    if-nez v0, :cond_2

    :cond_0
    new-instance v7, Lcom/com2us/hub/api/resource/User;

    invoke-direct {v7}, Lcom/com2us/hub/api/resource/User;-><init>()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/database/Cursor;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/database/Cursor;

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Ljava/lang/String;

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v7, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/database/Cursor;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/database/Cursor;

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->b:Ljava/lang/String;

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/database/Cursor;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/database/Cursor;

    iget-object v3, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->b:Ljava/lang/String;

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-static {p1, v3, v0, v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->loadContactPhoto(Landroid/content/Context;Landroid/content/ContentResolver;J)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v7, Lcom/com2us/hub/api/resource/User;->bmp_pubavatar:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->c:Landroid/net/Uri;

    new-instance v3, Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->f:Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, " = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v2, v8

    move-object v4, v8

    move-object v5, v8

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->g:Ljava/lang/String;

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v7, Lcom/com2us/hub/api/resource/User;->email:Ljava/lang/String;

    iput-object v1, v7, Lcom/com2us/hub/api/resource/User;->comment:Ljava/lang/String;

    :cond_1
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-nez v0, :cond_0

    :cond_2
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    move-object v0, v6

    :goto_0
    return-object v0

    :catch_0
    move-exception v0

    const-string v0, "mj"

    const-string v1, "<uses-permission android:name=android.permission.READ_CONTACTS/>"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v6

    goto :goto_0
.end method

.method public getContacts(Landroid/content/Context;II)Ljava/util/ArrayList;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "II)",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/com2us/hub/api/resource/User;",
            ">;"
        }
    .end annotation

    const/4 v2, 0x0

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/database/Cursor;

    invoke-interface {v0, p2}, Landroid/database/Cursor;->moveToPosition(I)Z

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/database/Cursor;

    invoke-interface {v1}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v1

    if-nez v1, :cond_2

    :cond_0
    move v6, v0

    new-instance v8, Lcom/com2us/hub/api/resource/User;

    invoke-direct {v8}, Lcom/com2us/hub/api/resource/User;-><init>()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/database/Cursor;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/database/Cursor;

    iget-object v3, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Ljava/lang/String;

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/database/Cursor;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/database/Cursor;

    iget-object v3, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->b:Ljava/lang/String;

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/database/Cursor;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/database/Cursor;

    iget-object v4, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->b:Ljava/lang/String;

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-static {p1, v4, v0, v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->loadContactPhoto(Landroid/content/Context;Landroid/content/ContentResolver;J)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v8, Lcom/com2us/hub/api/resource/User;->bmp_pubavatar:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->c:Landroid/net/Uri;

    new-instance v4, Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->f:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, " = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v4, v2

    move-object v5, v2

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->g:Ljava/lang/String;

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v8, Lcom/com2us/hub/api/resource/User;->email:Ljava/lang/String;

    iput-object v1, v8, Lcom/com2us/hub/api/resource/User;->comment:Ljava/lang/String;

    :cond_1
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_2

    add-int/lit8 v0, v6, 0x1

    if-lt v0, p3, :cond_0

    :cond_2
    return-object v7
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 6

    const/4 v2, 0x0

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->setTheme(I)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 v0, 0x1

    const/high16 v1, 0x42500000    # 52.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    invoke-static {v0, v1, v3}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    add-int/lit8 v0, v0, 0x3

    sput v0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:I

    const-string v0, "R.layout.hub_activity_search_friends_device_ex"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->setContentView(I)V

    const-string v0, "R.id.hub_lv_contacts"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/widget/ListView;

    new-instance v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    sget v1, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_INVITE:I

    const-string v3, "R.layout.hub_item_friend_request_to_you_cell"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    invoke-direct {v0, p0, v1, v3}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;-><init>(Landroid/app/Activity;II)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    new-instance v0, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/widget/ListView;

    new-instance v3, Lcom/com2us/hub/activity/ft;

    invoke-direct {v3, p0}, Lcom/com2us/hub/activity/ft;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;)V

    invoke-direct {v0, p0, v1, v3}, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;-><init>(Landroid/app/Activity;Landroid/widget/ListView;Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListViewDelegate;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    sget-object v0, Landroid/provider/ContactsContract$Contacts;->CONTENT_URI:Landroid/net/Uri;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/net/Uri;

    const-string v0, "display_name"

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Ljava/lang/String;

    const-string v0, "_id"

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->b:Ljava/lang/String;

    const-string v0, "has_phone_number"

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->c:Ljava/lang/String;

    sget-object v0, Landroid/provider/ContactsContract$CommonDataKinds$Phone;->CONTENT_URI:Landroid/net/Uri;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->b:Landroid/net/Uri;

    const-string v0, "contact_id"

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->d:Ljava/lang/String;

    const-string v0, "data1"

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->e:Ljava/lang/String;

    sget-object v0, Landroid/provider/ContactsContract$CommonDataKinds$Email;->CONTENT_URI:Landroid/net/Uri;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->c:Landroid/net/Uri;

    const-string v0, "contact_id"

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->f:Ljava/lang/String;

    const-string v0, "data1"

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->g:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/net/Uri;

    move-object v3, v2

    move-object v4, v2

    move-object v5, v2

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/database/Cursor;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/fv;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/fv;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method
