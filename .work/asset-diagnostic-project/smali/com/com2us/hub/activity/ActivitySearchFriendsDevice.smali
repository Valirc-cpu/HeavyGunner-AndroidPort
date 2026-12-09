.class public Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;
.super Landroid/app/Activity;


# static fields
.field private static a:I


# instance fields
.field a:Landroid/widget/ListView;

.field a:Landroid/widget/TextView;

.field private a:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

.field a:Lcom/com2us/hub/api/ui/ViewChanger;

.field b:Landroid/widget/ListView;

.field private b:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

.field b:Lcom/com2us/hub/api/ui/ViewChanger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x4c

    sput v0, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->a:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic a()I
    .locals 1

    sget v0, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->a:I

    return v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->a:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    return-object v0
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->b:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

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
.method public clickAcceptToYou(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public clickCancelToYou(Landroid/view/View;)V
    .locals 4

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    new-instance v2, Lcom/com2us/hub/activity/fo;

    invoke-direct {v2, p0, v0}, Lcom/com2us/hub/activity/fo;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;Ljava/lang/Integer;)V

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/com2us/hub/activity/fp;

    invoke-direct {v3, p0, v0, v1}, Lcom/com2us/hub/activity/fp;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;Ljava/lang/Integer;Lcom/com2us/hub/api/resource/CurrentUser;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public clickDenyToYou(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public clickInviteToYou(Landroid/view/View;)V
    .locals 2

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->b:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/fs;

    invoke-direct {v1, p0, v0}, Lcom/com2us/hub/activity/fs;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;Lcom/com2us/hub/api/resource/User;)V

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->runOnUiThread(Ljava/lang/Runnable;)V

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

    new-instance v2, Lcom/com2us/hub/activity/fk;

    invoke-direct {v2, p0, v0}, Lcom/com2us/hub/activity/fk;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;Ljava/lang/Integer;)V

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/com2us/hub/activity/fl;

    invoke-direct {v3, p0, v0, v1}, Lcom/com2us/hub/activity/fl;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;Ljava/lang/Integer;Lcom/com2us/hub/api/resource/CurrentUser;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public clickSearch(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->a:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {p0, p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->getContacts(Landroid/content/Context;)Ljava/util/ArrayList;

    return-void
.end method

.method public getContacts(Landroid/content/Context;)Ljava/util/ArrayList;
    .locals 20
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

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    sget-object v2, Landroid/provider/ContactsContract$Contacts;->CONTENT_URI:Landroid/net/Uri;

    const-string v8, "display_name"

    const-string v9, "_id"

    const-string v10, "has_phone_number"

    sget-object v11, Landroid/provider/ContactsContract$CommonDataKinds$Phone;->CONTENT_URI:Landroid/net/Uri;

    const-string v12, "contact_id"

    const-string v13, "data1"

    sget-object v14, Landroid/provider/ContactsContract$CommonDataKinds$Email;->CONTENT_URI:Landroid/net/Uri;

    const-string v15, "contact_id"

    const-string v16, "data1"

    const/4 v1, 0x2

    :try_start_0
    new-array v1, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v8, v1, v3

    const/4 v3, 0x1

    aput-object v9, v1, v3

    invoke-virtual/range {p0 .. p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v17

    const-string v1, "mj"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Count : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface/range {v17 .. v17}, Landroid/database/Cursor;->getCount()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-interface/range {v17 .. v17}, Landroid/database/Cursor;->moveToFirst()Z

    invoke-interface/range {v17 .. v17}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v1

    if-nez v1, :cond_3

    :cond_0
    new-instance v18, Lcom/com2us/hub/api/resource/User;

    invoke-direct/range {v18 .. v18}, Lcom/com2us/hub/api/resource/User;-><init>()V

    move-object/from16 v0, v17

    invoke-interface {v0, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    move-object/from16 v0, v17

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v0, v18

    iput-object v1, v0, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    move-object/from16 v0, v17

    invoke-interface {v0, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    move-object/from16 v0, v17

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v19

    move-object/from16 v0, v17

    invoke-interface {v0, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    move-object/from16 v0, v17

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    invoke-virtual/range {p0 .. p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    move-object/from16 v0, p1

    invoke-static {v0, v3, v1, v2}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->loadContactPhoto(Landroid/content/Context;Landroid/content/ContentResolver;J)Landroid/graphics/Bitmap;

    move-result-object v1

    move-object/from16 v0, v18

    iput-object v1, v0, Lcom/com2us/hub/api/resource/User;->bmp_pubavatar:Landroid/graphics/Bitmap;

    move-object/from16 v0, v18

    iget-object v1, v0, Lcom/com2us/hub/api/resource/User;->bmp_pubavatar:Landroid/graphics/Bitmap;

    move-object/from16 v0, v17

    invoke-interface {v0, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    move-object/from16 v0, v17

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "1"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual/range {p0 .. p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v3, 0x0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v12}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, " = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, v19

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v11

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-nez v2, :cond_4

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_1
    invoke-virtual/range {p0 .. p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v3, 0x0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v15}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, " = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, v19

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v14

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_2

    move-object/from16 v0, v16

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, v18

    iput-object v2, v0, Lcom/com2us/hub/api/resource/User;->email:Ljava/lang/String;

    move-object/from16 v0, v18

    iput-object v2, v0, Lcom/com2us/hub/api/resource/User;->comment:Ljava/lang/String;

    :cond_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    move-object/from16 v0, v18

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface/range {v17 .. v17}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-nez v1, :cond_0

    :cond_3
    invoke-interface/range {v17 .. v17}, Landroid/database/Cursor;->close()V

    move-object v1, v7

    :goto_1
    return-object v1

    :catch_0
    move-exception v1

    const-string v1, "mj"

    const-string v2, "<uses-permission android:name=android.permission.READ_CONTACTS/>"

    invoke-static {v1, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    move-object v1, v7

    goto :goto_1

    :cond_4
    invoke-interface {v1, v13}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    goto :goto_0
.end method

.method public getContactsDeprecated()V
    .locals 6

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Landroid/provider/Contacts$People;->CONTENT_URI:Landroid/net/Uri;

    const-string v5, "name ASC"

    move-object v3, v2

    move-object v4, v2

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->startManagingCursor(Landroid/database/Cursor;)V

    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    const-string v1, "_id"

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const-string v2, "name"

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    const-string v3, "number"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    const-string v4, "primary_email"

    invoke-interface {v0, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    invoke-interface {v0, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    goto :goto_0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->setTheme(I)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 v0, 0x1

    const/high16 v1, 0x42500000    # 52.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    add-int/lit8 v0, v0, 0x3

    sput v0, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->a:I

    const-string v0, "R.layout.hub_activity_search_friends_device"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->setContentView(I)V

    const-string v0, "R.id.hub_lv_friend_member"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->a:Landroid/widget/ListView;

    const-string v0, "R.id.hub_lv_friend_invite"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->b:Landroid/widget/ListView;

    const-string v0, "R.id.vf_friend_member"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    const-string v0, "R.id.vf_friend_invite"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->b:Lcom/com2us/hub/api/ui/ViewChanger;

    new-instance v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    sget v1, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_REQUEST:I

    const-string v2, "R.layout.hub_item_friend_request_to_you_cell"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, p0, v1, v2}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;-><init>(Landroid/app/Activity;II)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->a:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    new-instance v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    sget v1, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_INVITE:I

    const-string v2, "R.layout.hub_item_friend_request_to_you_cell"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, p0, v1, v2}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;-><init>(Landroid/app/Activity;II)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->b:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->a:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->a:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->b:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->b:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->a:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/ff;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/ff;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->b:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/fg;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/fg;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/activity/fh;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/fh;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method protected onStart()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    return-void
.end method
