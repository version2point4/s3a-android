package org.eukaryot.sonic3air;

import android.app.DownloadManager;
import android.content.ContentResolver;
import android.content.Intent;
import android.database.Cursor;
import android.media.MediaScannerConnection;
import android.net.Uri;
import android.os.Bundle;
import android.provider.DocumentsContract;
import android.util.Log;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import org.libsdl.app.SDLActivity;

/* JADX INFO: loaded from: classes.dex */
public class GameActivity extends SDLActivity {
    private static final int REQUEST_CODE_FILE_EXPORT = 60931;
    private static final int REQUEST_CODE_FILE_SELECTION = 60930;
    private static final int REQUEST_CODE_FOLDER_SELECTION = 60932;
    private static final int REQUEST_CODE_ROM_FILE_SELECTION = 60929;
    public static GameActivity instance;
    private static byte[] mFileExportContent;
    private static String mFileExportName;
    private static byte[] mRomContent;

    public static native void grantedFolderAccess(boolean z, String str);

    public static native void receivedFileContent(boolean z, byte[] bArr, String str);

    public static native void receivedRomContent(boolean z, byte[] bArr);

    @Override // org.libsdl.app.SDLActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        instance = this;
        File file = new File(getExternalFilesDir(null).getAbsoluteFile(), "mods");
        if (!file.exists()) {
            Log.i("oxygen", "Creating files and mods directory: " + file.getAbsolutePath());
            file.mkdirs();
            MediaScannerConnection.scanFile(this, new String[]{file.toString()}, null, null);
        }
        if (getIntent().getType() != null) {
            Log.i("oxygen", "Create: Got an intent: type = " + getIntent().getType() + ", data = " + getIntent().getData());
            if (getIntent().getType().equals("application/octet-stream")) {
                mRomContent = readFileContentsFromUri(getIntent().getData(), getContentResolver(), 4194304);
            }
        }
    }

    @Override // org.libsdl.app.SDLActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
    }

    @Override // org.libsdl.app.SDLActivity, android.app.Activity
    protected void onDestroy() {
        instance = null;
        super.onDestroy();
    }

    @Override // android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) throws Throwable {
        Throwable th;
        super.onActivityResult(i, i2, intent);
        Log.i("oxygen", "Got activity result, request code = " + i + ", result code = " + i2);
        Cursor cursor = null;
        string = null;
        String string = null;
        switch (i) {
            case REQUEST_CODE_ROM_FILE_SELECTION /* 60929 */:
                if (intent != null && i2 == -1) {
                    Uri data = intent.getData();
                    Log.i("oxygen", "ROM path from intent = " + data.getPath());
                    byte[] fileContentsFromUri = readFileContentsFromUri(data, getContentResolver(), 4194304);
                    mRomContent = fileContentsFromUri;
                    receivedRomContent(fileContentsFromUri != null, fileContentsFromUri);
                    return;
                }
                receivedRomContent(false, null);
                return;
            case REQUEST_CODE_FILE_SELECTION /* 60930 */:
                if (intent != null && i2 == -1) {
                    Uri data2 = intent.getData();
                    String string2 = data2.toString();
                    File file = new File(string2);
                    file.getAbsolutePath();
                    if (string2.startsWith("content://")) {
                        try {
                            Cursor cursorQuery = getContentResolver().query(data2, null, null, null, null);
                            if (cursorQuery != null) {
                                try {
                                    if (cursorQuery.moveToFirst()) {
                                        string = cursorQuery.getString(cursorQuery.getColumnIndex("_display_name"));
                                    }
                                } catch (Throwable th2) {
                                    th = th2;
                                    cursor = cursorQuery;
                                    cursor.close();
                                    throw th;
                                }
                            }
                            cursorQuery.close();
                        } catch (Throwable th3) {
                            th = th3;
                        }
                        break;
                    } else if (string2.startsWith("file://")) {
                        string = file.getName();
                    } else {
                        string = data2.getPath();
                    }
                    Log.i("oxygen", "File path from intent = " + data2.getPath());
                    Log.i("oxygen", "Display name from intent = " + string);
                    byte[] fileContentsFromUri2 = readFileContentsFromUri(data2, getContentResolver(), 1073741824);
                    receivedFileContent(fileContentsFromUri2 != null, fileContentsFromUri2, string);
                    return;
                }
                receivedFileContent(false, null, "");
                return;
            case REQUEST_CODE_FILE_EXPORT /* 60931 */:
                if (intent == null || i2 != -1) {
                    return;
                }
                Uri data3 = intent.getData();
                Log.i("oxygen", "Selected export path from intent = " + data3.getPath());
                ContentResolver contentResolver = getContentResolver();
                try {
                    Uri uriCreateDocument = DocumentsContract.createDocument(contentResolver, DocumentsContract.buildDocumentUriUsingTree(data3, DocumentsContract.getTreeDocumentId(data3)), "application/octet-stream", mFileExportName);
                    if (uriCreateDocument != null) {
                        contentResolver.openOutputStream(uriCreateDocument).write(mFileExportContent);
                    } else {
                        Log.i("oxygen", "Failed to write file during export, invalid documentUri");
                    }
                    return;
                } catch (Exception e) {
                    Log.i("oxygen", "Failed to write file during export, with exception: " + e.toString());
                    return;
                }
            case REQUEST_CODE_FOLDER_SELECTION /* 60932 */:
                if (intent != null && i2 == -1) {
                    Uri data4 = intent.getData();
                    Log.i("oxygen", "Selected folder path from intent = " + data4.getPath());
                    grantedFolderAccess(true, data4.getPath());
                    return;
                }
                grantedFolderAccess(false, "");
                return;
            default:
                return;
        }
    }

    public static boolean openRomUri(Uri uri, ContentResolver contentResolver) {
        Log.i("oxygen", "ROM path from intent = " + uri.getPath());
        byte[] fileContentsFromUri = readFileContentsFromUri(uri, contentResolver, 4194304);
        if (fileContentsFromUri == null) {
            return false;
        }
        receivedRomContent(true, fileContentsFromUri);
        return true;
    }

    private static byte[] readFileContentsFromUri(Uri uri, ContentResolver contentResolver, int i) {
        try {
            InputStream inputStreamOpenInputStream = contentResolver.openInputStream(uri);
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            byte[] bArr = new byte[1024];
            int i2 = 0;
            do {
                int i3 = inputStreamOpenInputStream.read(bArr, 0, 1024);
                if (i3 != -1) {
                    byteArrayOutputStream.write(bArr, 0, i3);
                    i2 += i3;
                } else {
                    byteArrayOutputStream.flush();
                    return byteArrayOutputStream.toByteArray();
                }
            } while (i2 <= i);
            Log.e("oxygen", "File is too large");
            return null;
        } catch (FileNotFoundException e) {
            e.printStackTrace();
            return null;
        } catch (IOException e2) {
            e2.printStackTrace();
            return null;
        }
    }

    public boolean hasRomFileAlready() {
        byte[] bArr = mRomContent;
        if (bArr == null) {
            return false;
        }
        receivedRomContent(true, bArr);
        return true;
    }

    public void openRomFileSelectionDialog() {
        byte[] bArr = mRomContent;
        if (bArr != null) {
            receivedRomContent(true, bArr);
            mRomContent = null;
        } else {
            Intent intent = new Intent("android.intent.action.OPEN_DOCUMENT");
            intent.addCategory("android.intent.category.OPENABLE");
            intent.setType("application/octet-stream");
            startActivityForResult(intent, REQUEST_CODE_ROM_FILE_SELECTION);
        }
    }

    public void openFileSelectionDialog() {
        Intent intent = new Intent("android.intent.action.OPEN_DOCUMENT");
        intent.addCategory("android.intent.category.OPENABLE");
        intent.setType("*/*");
        startActivityForResult(intent, REQUEST_CODE_FILE_SELECTION);
    }

    public void openFileExportDialog(String str, byte[] bArr) {
        mFileExportName = str;
        mFileExportContent = bArr;
        Intent intent = new Intent("android.intent.action.OPEN_DOCUMENT_TREE");
        intent.addFlags(3);
        startActivityForResult(intent, REQUEST_CODE_FILE_EXPORT);
    }

    public void openFolderAccessDialog() {
        startActivityForResult(new Intent("android.intent.action.OPEN_DOCUMENT_TREE"), REQUEST_CODE_FOLDER_SELECTION);
    }

    public long startFileDownload(String str, String str2) {
        Log.i("oxygen", "Starting download from '" + str + "' to file '" + str2 + "'");
        DownloadManager.Request request = new DownloadManager.Request(Uri.parse(str));
        request.setNotificationVisibility(0);
        request.setAllowedOverMetered(true);
        request.setDestinationUri(Uri.fromFile(new File(getExternalFilesDir(null).getAbsoluteFile(), str2)));
        request.setVisibleInDownloadsUi(false);
        return ((DownloadManager) getSystemService("download")).enqueue(request);
    }

    public boolean stopFileDownload(long j) {
        return ((DownloadManager) getSystemService("download")).remove(j) > 0;
    }

    public int getDownloadStatus(long j) {
        Cursor downloadCursor = getDownloadCursor(j);
        if (downloadCursor != null) {
            return downloadCursor.getInt(downloadCursor.getColumnIndex("status"));
        }
        return 0;
    }

    public long getDownloadCurrentBytes(long j) {
        Cursor downloadCursor = getDownloadCursor(j);
        if (downloadCursor != null) {
            return downloadCursor.getLong(downloadCursor.getColumnIndex("bytes_so_far"));
        }
        return 0L;
    }

    public long getDownloadTotalBytes(long j) {
        Cursor downloadCursor = getDownloadCursor(j);
        if (downloadCursor != null) {
            return downloadCursor.getLong(downloadCursor.getColumnIndex("total_size"));
        }
        return 0L;
    }

    private Cursor getDownloadCursor(long j) {
        Cursor cursorQuery = ((DownloadManager) getSystemService("download")).query(new DownloadManager.Query().setFilterById(j));
        if (cursorQuery.moveToFirst()) {
            return cursorQuery;
        }
        return null;
    }
}
