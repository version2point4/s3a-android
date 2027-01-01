###### Class org.eukaryot.sonic3air.GameActivity (org.eukaryot.sonic3air.GameActivity)
.class public Lorg/eukaryot/sonic3air/GameActivity;
.super Lorg/libsdl/app/SDLActivity;
.source "GameActivity.java"


# static fields
.field private static final REQUEST_CODE_FILE_EXPORT:I = 0xee03

.field private static final REQUEST_CODE_FILE_SELECTION:I = 0xee02

.field private static final REQUEST_CODE_FOLDER_SELECTION:I = 0xee04

.field private static final REQUEST_CODE_ROM_FILE_SELECTION:I = 0xee01

.field public static instance:Lorg/eukaryot/sonic3air/GameActivity;

.field private static mFileExportContent:[B

.field private static mFileExportName:Ljava/lang/String;

.field private static mRomContent:[B


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Lorg/libsdl/app/SDLActivity;-><init>()V

    return-void
.end method

.method private getDownloadCursor(J)Landroid/database/Cursor;
    .registers 7

    .line 388
    const-string v0, "download"

    invoke-virtual {p0, v0}, Lorg/eukaryot/sonic3air/GameActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/DownloadManager;

    .line 389
    new-instance v1, Landroid/app/DownloadManager$Query;

    invoke-direct {v1}, Landroid/app/DownloadManager$Query;-><init>()V

    const/4 v2, 0x1

    new-array v2, v2, [J

    const/4 v3, 0x0

    aput-wide p1, v2, v3

    invoke-virtual {v1, v2}, Landroid/app/DownloadManager$Query;->setFilterById([J)Landroid/app/DownloadManager$Query;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/DownloadManager;->query(Landroid/app/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object p1

    .line 390
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p2

    if-eqz p2, :cond_22

    return-object p1

    :cond_22
    const/4 p1, 0x0

    return-object p1
.end method

.method public static native grantedFolderAccess(ZLjava/lang/String;)V
.end method

.method public static openRomUri(Landroid/net/Uri;Landroid/content/ContentResolver;)Z
    .registers 4

    .line 225
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ROM path from intent = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "oxygen"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/high16 v0, 0x400000

    .line 226
    invoke-static {p0, p1, v0}, Lorg/eukaryot/sonic3air/GameActivity;->readFileContentsFromUri(Landroid/net/Uri;Landroid/content/ContentResolver;I)[B

    move-result-object p0

    if-eqz p0, :cond_24

    const/4 p1, 0x1

    .line 229
    invoke-static {p1, p0}, Lorg/eukaryot/sonic3air/GameActivity;->receivedRomContent(Z[B)V

    return p1

    :cond_24
    const/4 p0, 0x0

    return p0
.end method

.method private static readFileContentsFromUri(Landroid/net/Uri;Landroid/content/ContentResolver;I)[B
    .registers 10

    const/4 v0, 0x0

    .line 240
    :try_start_1
    invoke-virtual {p1, p0}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0

    .line 241
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x400

    .line 245
    new-array v2, v1, [B

    const/4 v3, 0x0

    move v4, v3

    .line 246
    :cond_10
    invoke-virtual {p0, v2, v3, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_25

    .line 248
    invoke-virtual {p1, v2, v3, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    add-int/2addr v4, v5

    if-le v4, p2, :cond_10

    .line 252
    const-string p0, "oxygen"

    const-string p1, "File is too large"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 256
    :cond_25
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->flush()V

    .line 258
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_2c
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_2c} :catch_32
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_2c} :catch_2d

    return-object p0

    :catch_2d
    move-exception p0

    .line 266
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_36

    :catch_32
    move-exception p0

    .line 262
    invoke-virtual {p0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    :goto_36
    return-object v0
.end method

.method public static native receivedFileContent(Z[BLjava/lang/String;)V
.end method

.method public static native receivedRomContent(Z[B)V
.end method


# virtual methods
.method public getDownloadCurrentBytes(J)J
    .registers 3

    .line 375
    invoke-direct {p0, p1, p2}, Lorg/eukaryot/sonic3air/GameActivity;->getDownloadCursor(J)Landroid/database/Cursor;

    move-result-object p1

    if-eqz p1, :cond_11

    .line 376
    const-string p2, "bytes_so_far"

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p2

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide p1

    return-wide p1

    :cond_11
    const-wide/16 p1, 0x0

    return-wide p1
.end method

.method public getDownloadStatus(J)I
    .registers 3

    .line 368
    invoke-direct {p0, p1, p2}, Lorg/eukaryot/sonic3air/GameActivity;->getDownloadCursor(J)Landroid/database/Cursor;

    move-result-object p1

    if-eqz p1, :cond_11

    .line 369
    const-string p2, "status"

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p2

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getInt(I)I

    move-result p1

    return p1

    :cond_11
    const/4 p1, 0x0

    return p1
.end method

.method public getDownloadTotalBytes(J)J
    .registers 3

    .line 382
    invoke-direct {p0, p1, p2}, Lorg/eukaryot/sonic3air/GameActivity;->getDownloadCursor(J)Landroid/database/Cursor;

    move-result-object p1

    if-eqz p1, :cond_11

    .line 383
    const-string p2, "total_size"

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p2

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide p1

    return-wide p1

    :cond_11
    const-wide/16 p1, 0x0

    return-wide p1
.end method

.method public hasRomFileAlready()Z
    .registers 3

    .line 277
    sget-object v0, Lorg/eukaryot/sonic3air/GameActivity;->mRomContent:[B

    if-eqz v0, :cond_9

    const/4 v1, 0x1

    .line 279
    invoke-static {v1, v0}, Lorg/eukaryot/sonic3air/GameActivity;->receivedRomContent(Z[B)V

    return v1

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 16

    .line 94
    invoke-super {p0, p1, p2, p3}, Lorg/libsdl/app/SDLActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 95
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Got activity result, request code = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", result code = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "oxygen"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    const-string v0, ""

    const/4 v2, 0x1

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    packed-switch p1, :pswitch_data_17c

    goto/16 :goto_17a

    :pswitch_29
    if-eqz p3, :cond_4e

    if-ne p2, v3, :cond_4e

    .line 207
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 208
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Selected folder path from intent = "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lorg/eukaryot/sonic3air/GameActivity;->grantedFolderAccess(ZLjava/lang/String;)V

    return-void

    .line 214
    :cond_4e
    invoke-static {v5, v0}, Lorg/eukaryot/sonic3air/GameActivity;->grantedFolderAccess(ZLjava/lang/String;)V

    return-void

    :pswitch_52
    if-eqz p3, :cond_17a

    if-ne p2, v3, :cond_17a

    .line 175
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 176
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Selected export path from intent = "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    invoke-virtual {p0}, Lorg/eukaryot/sonic3air/GameActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    .line 182
    :try_start_73
    invoke-static {p1}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 183
    const-string p3, "application/octet-stream"

    sget-object v0, Lorg/eukaryot/sonic3air/GameActivity;->mFileExportName:Ljava/lang/String;

    invoke-static {p2, p1, p3, v0}, Landroid/provider/DocumentsContract;->createDocument(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_90

    .line 186
    invoke-virtual {p2, p1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p1

    .line 187
    sget-object p2, Lorg/eukaryot/sonic3air/GameActivity;->mFileExportContent:[B

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V

    goto/16 :goto_17a

    .line 191
    :cond_90
    const-string p1, "Failed to write file during export, invalid documentUri"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_95
    .catch Ljava/lang/Exception; {:try_start_73 .. :try_end_95} :catch_97

    goto/16 :goto_17a

    :catch_97
    move-exception v0

    move-object p1, v0

    .line 196
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Failed to write file during export, with exception: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_17a

    :pswitch_b0
    if-eqz p3, :cond_142

    if-ne p2, v3, :cond_142

    .line 122
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v7

    .line 127
    invoke-virtual {v7}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    .line 128
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 129
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 131
    const-string p3, "content://"

    invoke-virtual {p1, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_f9

    .line 136
    :try_start_cc
    invoke-virtual {p0}, Lorg/eukaryot/sonic3air/GameActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v6 .. v11}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_d8
    .catchall {:try_start_cc .. :try_end_d8} :catchall_f3

    if-eqz p1, :cond_ef

    .line 137
    :try_start_da
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p2

    if-eqz p2, :cond_ef

    .line 139
    const-string p2, "_display_name"

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p2

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4
    :try_end_ea
    .catchall {:try_start_da .. :try_end_ea} :catchall_eb

    goto :goto_ef

    :catchall_eb
    move-exception v0

    move-object p2, v0

    move-object v4, p1

    goto :goto_f5

    .line 144
    :cond_ef
    :goto_ef
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    goto :goto_10a

    :catchall_f3
    move-exception v0

    move-object p2, v0

    :goto_f5
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    .line 145
    throw p2

    .line 147
    :cond_f9
    const-string p3, "file://"

    invoke-virtual {p1, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_106

    .line 149
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    goto :goto_10a

    .line 153
    :cond_106
    invoke-virtual {v7}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v4

    .line 157
    :goto_10a
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "File path from intent = "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Display name from intent = "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    invoke-virtual {p0}, Lorg/eukaryot/sonic3air/GameActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const/high16 p2, 0x40000000    # 2.0f

    invoke-static {v7, p1, p2}, Lorg/eukaryot/sonic3air/GameActivity;->readFileContentsFromUri(Landroid/net/Uri;Landroid/content/ContentResolver;I)[B

    move-result-object p1

    if-eqz p1, :cond_13d

    goto :goto_13e

    :cond_13d
    move v2, v5

    .line 160
    :goto_13e
    invoke-static {v2, p1, v4}, Lorg/eukaryot/sonic3air/GameActivity;->receivedFileContent(Z[BLjava/lang/String;)V

    return-void

    .line 165
    :cond_142
    invoke-static {v5, v4, v0}, Lorg/eukaryot/sonic3air/GameActivity;->receivedFileContent(Z[BLjava/lang/String;)V

    return-void

    :pswitch_146
    if-eqz p3, :cond_177

    if-ne p2, v3, :cond_177

    .line 104
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 105
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "ROM path from intent = "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    invoke-virtual {p0}, Lorg/eukaryot/sonic3air/GameActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    const/high16 p3, 0x400000

    invoke-static {p1, p2, p3}, Lorg/eukaryot/sonic3air/GameActivity;->readFileContentsFromUri(Landroid/net/Uri;Landroid/content/ContentResolver;I)[B

    move-result-object p1

    sput-object p1, Lorg/eukaryot/sonic3air/GameActivity;->mRomContent:[B

    if-eqz p1, :cond_172

    goto :goto_173

    :cond_172
    move v2, v5

    .line 107
    :goto_173
    invoke-static {v2, p1}, Lorg/eukaryot/sonic3air/GameActivity;->receivedRomContent(Z[B)V

    return-void

    .line 112
    :cond_177
    invoke-static {v5, v4}, Lorg/eukaryot/sonic3air/GameActivity;->receivedRomContent(Z[B)V

    :cond_17a
    :goto_17a
    return-void

    nop

    :pswitch_data_17c
    .packed-switch 0xee01
        :pswitch_146
        :pswitch_b0
        :pswitch_52
        :pswitch_29
    .end packed-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 6

    .line 50
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->onCreate(Landroid/os/Bundle;)V

    .line 53
    sput-object p0, Lorg/eukaryot/sonic3air/GameActivity;->instance:Lorg/eukaryot/sonic3air/GameActivity;

    .line 56
    new-instance p1, Ljava/io/File;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/eukaryot/sonic3air/GameActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v1

    const-string v2, "mods"

    invoke-direct {p1, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 57
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    const-string v2, "oxygen"

    if-nez v1, :cond_40

    .line 59
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Creating files and mods directory: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 63
    invoke-virtual {p1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0, v0}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V

    .line 66
    :cond_40
    invoke-virtual {p0}, Lorg/eukaryot/sonic3air/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_97

    .line 68
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Create: Got an intent: type = "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/eukaryot/sonic3air/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", data = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/eukaryot/sonic3air/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    invoke-virtual {p0}, Lorg/eukaryot/sonic3air/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object p1

    const-string v0, "application/octet-stream"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_97

    .line 73
    invoke-virtual {p0}, Lorg/eukaryot/sonic3air/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0}, Lorg/eukaryot/sonic3air/GameActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/high16 v1, 0x400000

    invoke-static {p1, v0, v1}, Lorg/eukaryot/sonic3air/GameActivity;->readFileContentsFromUri(Landroid/net/Uri;Landroid/content/ContentResolver;I)[B

    move-result-object p1

    sput-object p1, Lorg/eukaryot/sonic3air/GameActivity;->mRomContent:[B

    :cond_97
    return-void
.end method

.method protected onDestroy()V
    .registers 2

    const/4 v0, 0x0

    .line 87
    sput-object v0, Lorg/eukaryot/sonic3air/GameActivity;->instance:Lorg/eukaryot/sonic3air/GameActivity;

    .line 88
    invoke-super {p0}, Lorg/libsdl/app/SDLActivity;->onDestroy()V

    return-void
.end method

.method protected onResume()V
    .registers 1

    .line 81
    invoke-super {p0}, Lorg/libsdl/app/SDLActivity;->onResume()V

    return-void
.end method

.method public openFileExportDialog(Ljava/lang/String;[B)V
    .registers 3

    .line 317
    sput-object p1, Lorg/eukaryot/sonic3air/GameActivity;->mFileExportName:Ljava/lang/String;

    .line 318
    sput-object p2, Lorg/eukaryot/sonic3air/GameActivity;->mFileExportContent:[B

    .line 320
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.OPEN_DOCUMENT_TREE"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 p2, 0x3

    .line 321
    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const p2, 0xee03

    .line 322
    invoke-virtual {p0, p1, p2}, Lorg/eukaryot/sonic3air/GameActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public openFileSelectionDialog()V
    .registers 3

    .line 307
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 308
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 309
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const v1, 0xee02

    .line 310
    invoke-virtual {p0, v0, v1}, Lorg/eukaryot/sonic3air/GameActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public openFolderAccessDialog()V
    .registers 3

    .line 329
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT_TREE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const v1, 0xee04

    .line 330
    invoke-virtual {p0, v0, v1}, Lorg/eukaryot/sonic3air/GameActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public openRomFileSelectionDialog()V
    .registers 3

    .line 289
    sget-object v0, Lorg/eukaryot/sonic3air/GameActivity;->mRomContent:[B

    if-eqz v0, :cond_c

    const/4 v1, 0x1

    .line 291
    invoke-static {v1, v0}, Lorg/eukaryot/sonic3air/GameActivity;->receivedRomContent(Z[B)V

    const/4 v0, 0x0

    .line 292
    sput-object v0, Lorg/eukaryot/sonic3air/GameActivity;->mRomContent:[B

    return-void

    .line 296
    :cond_c
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 297
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 298
    const-string v1, "application/octet-stream"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const v1, 0xee01

    .line 299
    invoke-virtual {p0, v0, v1}, Lorg/eukaryot/sonic3air/GameActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public startFileDownload(Ljava/lang/String;Ljava/lang/String;)J
    .registers 6

    .line 337
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Starting download from \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' to file \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "oxygen"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 339
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 340
    new-instance v0, Landroid/app/DownloadManager$Request;

    invoke-direct {v0, p1}, Landroid/app/DownloadManager$Request;-><init>(Landroid/net/Uri;)V

    const/4 p1, 0x0

    .line 341
    invoke-virtual {v0, p1}, Landroid/app/DownloadManager$Request;->setNotificationVisibility(I)Landroid/app/DownloadManager$Request;

    const/4 v1, 0x1

    .line 342
    invoke-virtual {v0, v1}, Landroid/app/DownloadManager$Request;->setAllowedOverMetered(Z)Landroid/app/DownloadManager$Request;

    .line 343
    new-instance v1, Ljava/io/File;

    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lorg/eukaryot/sonic3air/GameActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/app/DownloadManager$Request;->setDestinationUri(Landroid/net/Uri;)Landroid/app/DownloadManager$Request;

    .line 344
    invoke-virtual {v0, p1}, Landroid/app/DownloadManager$Request;->setVisibleInDownloadsUi(Z)Landroid/app/DownloadManager$Request;

    .line 346
    const-string p1, "download"

    invoke-virtual {p0, p1}, Lorg/eukaryot/sonic3air/GameActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/DownloadManager;

    .line 347
    invoke-virtual {p1, v0}, Landroid/app/DownloadManager;->enqueue(Landroid/app/DownloadManager$Request;)J

    move-result-wide p1

    return-wide p1
.end method

.method public stopFileDownload(J)Z
    .registers 7

    .line 354
    const-string v0, "download"

    invoke-virtual {p0, v0}, Lorg/eukaryot/sonic3air/GameActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/DownloadManager;

    const/4 v1, 0x1

    .line 355
    new-array v2, v1, [J

    const/4 v3, 0x0

    aput-wide p1, v2, v3

    invoke-virtual {v0, v2}, Landroid/app/DownloadManager;->remove([J)I

    move-result p1

    if-lez p1, :cond_15

    return v1

    :cond_15
    return v3
.end method
