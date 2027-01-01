package org.libsdl.app;

import android.content.Context;
import android.media.AudioDeviceCallback;
import android.media.AudioDeviceInfo;
import android.media.AudioManager;
import android.media.AudioRecord;
import android.media.AudioTrack;
import android.os.Build;
import android.os.Process;
import android.util.Log;
import java.util.Arrays;
import java.util.function.Consumer;
import java.util.function.Predicate;

/* JADX INFO: loaded from: classes.dex */
public class SDLAudioManager {
    private static final int[] NO_DEVICES = new int[0];
    protected static final String TAG = "SDLAudio";
    private static AudioDeviceCallback mAudioDeviceCallback;
    protected static AudioRecord mAudioRecord;
    protected static AudioTrack mAudioTrack;
    protected static Context mContext;

    public static native void addAudioDevice(boolean z, int i);

    public static native int nativeSetupJNI();

    public static native void removeAudioDevice(boolean z, int i);

    public static void initialize() {
        mAudioTrack = null;
        mAudioRecord = null;
        mAudioDeviceCallback = null;
        if (Build.VERSION.SDK_INT >= 24) {
            mAudioDeviceCallback = new AnonymousClass1();
        }
    }

    /* JADX INFO: renamed from: org.libsdl.app.SDLAudioManager$1, reason: invalid class name */
    class AnonymousClass1 extends AudioDeviceCallback {
        AnonymousClass1() {
        }

        @Override // android.media.AudioDeviceCallback
        public void onAudioDevicesAdded(AudioDeviceInfo[] audioDeviceInfoArr) {
            Arrays.stream(audioDeviceInfoArr).forEach(new Consumer() { // from class: org.libsdl.app.SDLAudioManager$1$$ExternalSyntheticLambda2
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    AudioDeviceInfo audioDeviceInfo = (AudioDeviceInfo) obj;
                    SDLAudioManager.addAudioDevice(audioDeviceInfo.isSink(), audioDeviceInfo.getId());
                }
            });
        }

        @Override // android.media.AudioDeviceCallback
        public void onAudioDevicesRemoved(AudioDeviceInfo[] audioDeviceInfoArr) {
            Arrays.stream(audioDeviceInfoArr).forEach(new Consumer() { // from class: org.libsdl.app.SDLAudioManager$1$$ExternalSyntheticLambda1
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    AudioDeviceInfo audioDeviceInfo = (AudioDeviceInfo) obj;
                    SDLAudioManager.removeAudioDevice(audioDeviceInfo.isSink(), audioDeviceInfo.getId());
                }
            });
        }
    }

    public static void setContext(Context context) {
        mContext = context;
        if (context != null) {
            registerAudioDeviceCallback();
        }
    }

    public static void release(Context context) {
        unregisterAudioDeviceCallback(context);
    }

    protected static String getAudioFormatString(int i) {
        if (i == 2) {
            return "16-bit";
        }
        if (i == 3) {
            return "8-bit";
        }
        if (i == 4) {
            return "float";
        }
        return Integer.toString(i);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    protected static int[] open(boolean z, int i, int i2, int i3, int i4, int i5) {
        int i6;
        int i7;
        int i8;
        int i9;
        int minBufferSize;
        int[] iArr;
        char c;
        int i10;
        int i11 = i3;
        StringBuilder sb = new StringBuilder("Opening ");
        String str = "capture";
        sb.append(z ? "capture" : "playback");
        sb.append(", requested ");
        sb.append(i4);
        sb.append(" frames of ");
        sb.append(i11);
        sb.append(" channel ");
        sb.append(getAudioFormatString(i2));
        sb.append(" audio at ");
        sb.append(i);
        sb.append(" Hz");
        Log.v(TAG, sb.toString());
        if (i2 == 2) {
            i6 = i2;
            i7 = 2;
        } else if (i2 == 3) {
            i6 = i2;
            i7 = 1;
        } else if (i2 != 4) {
            Log.v(TAG, "Requested format " + i2 + ", getting ENCODING_PCM_16BIT");
            i7 = 2;
            i6 = 2;
        } else {
            i6 = i2;
            i7 = 4;
        }
        int i12 = 12;
        if (!z) {
            i8 = 1;
            switch (i11) {
                case 1:
                    i9 = 4;
                    break;
                case 2:
                    i9 = i12;
                    break;
                case 3:
                    i12 = 28;
                    i9 = i12;
                    break;
                case 4:
                    i12 = 204;
                    i9 = i12;
                    break;
                case 5:
                    i12 = 220;
                    i9 = i12;
                    break;
                case 6:
                    i12 = 252;
                    i9 = i12;
                    break;
                case 7:
                    i12 = 1276;
                    i9 = i12;
                    break;
                case 8:
                    i12 = 6396;
                    i9 = i12;
                    break;
                default:
                    Log.v(TAG, "Requested " + i11 + " channels, getting stereo");
                    i9 = 12;
                    i11 = 2;
                    break;
            }
        } else {
            if (i11 != 1) {
                i8 = 1;
                if (i11 != 2) {
                    Log.v(TAG, "Requested " + i11 + " channels, getting stereo");
                    i9 = 12;
                    i11 = 2;
                }
            } else {
                i8 = 1;
                i12 = 16;
            }
            i9 = i12;
        }
        int i13 = i7 * i11;
        if (z) {
            minBufferSize = AudioRecord.getMinBufferSize(i, i9, i6);
        } else {
            minBufferSize = AudioTrack.getMinBufferSize(i, i9, i6);
        }
        int iMax = Math.max(i4, ((minBufferSize + i13) - 1) / i13);
        int[] iArr2 = new int[4];
        if (z) {
            if (mAudioRecord == null) {
                c = 2;
                AudioRecord audioRecord = new AudioRecord(0, i, i9, i6, i13 * iMax);
                mAudioRecord = audioRecord;
                if (audioRecord.getState() != i8) {
                    Log.e(TAG, "Failed during initialization of AudioRecord");
                    mAudioRecord.release();
                    mAudioRecord = null;
                    return null;
                }
                if (Build.VERSION.SDK_INT >= 24 && i5 != 0) {
                    mAudioRecord.setPreferredDevice(getOutputAudioDeviceInfo(i5));
                }
                mAudioRecord.startRecording();
            } else {
                c = 2;
            }
            iArr2[0] = mAudioRecord.getSampleRate();
            iArr2[1] = mAudioRecord.getAudioFormat();
            iArr2[c] = mAudioRecord.getChannelCount();
            str = "capture";
            i10 = 1;
            iArr = iArr2;
        } else {
            int i14 = i9;
            iArr = iArr2;
            c = 2;
            if (mAudioTrack == null) {
                i10 = i8;
                AudioTrack audioTrack = new AudioTrack(3, i, i14, i6, i13 * iMax, 1);
                mAudioTrack = audioTrack;
                if (audioTrack.getState() != i10) {
                    Log.e(TAG, "Failed during initialization of Audio Track");
                    mAudioTrack.release();
                    mAudioTrack = null;
                    return null;
                }
                if (Build.VERSION.SDK_INT >= 24 && i5 != 0) {
                    mAudioTrack.setPreferredDevice(getInputAudioDeviceInfo(i5));
                }
                mAudioTrack.play();
            } else {
                i10 = i8;
            }
            iArr[0] = mAudioTrack.getSampleRate();
            iArr[i10] = mAudioTrack.getAudioFormat();
            iArr[2] = mAudioTrack.getChannelCount();
        }
        iArr[3] = iMax;
        StringBuilder sb2 = new StringBuilder("Opening ");
        sb2.append(z ? str : "playback");
        sb2.append(", got ");
        sb2.append(iArr[3]);
        sb2.append(" frames of ");
        sb2.append(iArr[c]);
        sb2.append(" channel ");
        sb2.append(getAudioFormatString(iArr[i10]));
        sb2.append(" audio at ");
        sb2.append(iArr[0]);
        sb2.append(" Hz");
        Log.v(TAG, sb2.toString());
        return iArr;
    }

    private static AudioDeviceInfo getInputAudioDeviceInfo(final int i) {
        if (Build.VERSION.SDK_INT >= 24) {
            return (AudioDeviceInfo) Arrays.stream(((AudioManager) mContext.getSystemService("audio")).getDevices(1)).filter(new Predicate() { // from class: org.libsdl.app.SDLAudioManager$$ExternalSyntheticLambda8
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return SDLAudioManager.lambda$getInputAudioDeviceInfo$0(i, (AudioDeviceInfo) obj);
                }
            }).findFirst().orElse(null);
        }
        return null;
    }

    static /* synthetic */ boolean lambda$getInputAudioDeviceInfo$0(int i, AudioDeviceInfo audioDeviceInfo) {
        return audioDeviceInfo.getId() == i;
    }

    private static AudioDeviceInfo getOutputAudioDeviceInfo(final int i) {
        if (Build.VERSION.SDK_INT >= 24) {
            return (AudioDeviceInfo) Arrays.stream(((AudioManager) mContext.getSystemService("audio")).getDevices(2)).filter(new Predicate() { // from class: org.libsdl.app.SDLAudioManager$$ExternalSyntheticLambda7
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return SDLAudioManager.lambda$getOutputAudioDeviceInfo$1(i, (AudioDeviceInfo) obj);
                }
            }).findFirst().orElse(null);
        }
        return null;
    }

    static /* synthetic */ boolean lambda$getOutputAudioDeviceInfo$1(int i, AudioDeviceInfo audioDeviceInfo) {
        return audioDeviceInfo.getId() == i;
    }

    private static void registerAudioDeviceCallback() {
        if (Build.VERSION.SDK_INT >= 24) {
            ((AudioManager) mContext.getSystemService("audio")).registerAudioDeviceCallback(mAudioDeviceCallback, null);
        }
    }

    private static void unregisterAudioDeviceCallback(Context context) {
        if (Build.VERSION.SDK_INT >= 24) {
            ((AudioManager) context.getSystemService("audio")).unregisterAudioDeviceCallback(mAudioDeviceCallback);
        }
    }

    public static int[] getAudioOutputDevices() {
        if (Build.VERSION.SDK_INT >= 24) {
            return Arrays.stream(((AudioManager) mContext.getSystemService("audio")).getDevices(2)).mapToInt(new SDLAudioManager$$ExternalSyntheticLambda6()).toArray();
        }
        return NO_DEVICES;
    }

    public static int[] getAudioInputDevices() {
        if (Build.VERSION.SDK_INT >= 24) {
            return Arrays.stream(((AudioManager) mContext.getSystemService("audio")).getDevices(1)).mapToInt(new SDLAudioManager$$ExternalSyntheticLambda6()).toArray();
        }
        return NO_DEVICES;
    }

    public static int[] audioOpen(int i, int i2, int i3, int i4, int i5) {
        return open(false, i, i2, i3, i4, i5);
    }

    public static void audioWriteFloatBuffer(float[] fArr) {
        if (mAudioTrack == null) {
            Log.e(TAG, "Attempted to make audio call with uninitialized audio!");
            return;
        }
        int i = 0;
        while (i < fArr.length) {
            int iWrite = mAudioTrack.write(fArr, i, fArr.length - i, 0);
            if (iWrite > 0) {
                i += iWrite;
            } else if (iWrite == 0) {
                try {
                    Thread.sleep(1L);
                } catch (InterruptedException unused) {
                }
            } else {
                Log.w(TAG, "SDL audio: error return from write(float)");
                return;
            }
        }
    }

    public static void audioWriteShortBuffer(short[] sArr) {
        if (mAudioTrack == null) {
            Log.e(TAG, "Attempted to make audio call with uninitialized audio!");
            return;
        }
        int i = 0;
        while (i < sArr.length) {
            int iWrite = mAudioTrack.write(sArr, i, sArr.length - i);
            if (iWrite > 0) {
                i += iWrite;
            } else if (iWrite == 0) {
                try {
                    Thread.sleep(1L);
                } catch (InterruptedException unused) {
                }
            } else {
                Log.w(TAG, "SDL audio: error return from write(short)");
                return;
            }
        }
    }

    public static void audioWriteByteBuffer(byte[] bArr) {
        if (mAudioTrack == null) {
            Log.e(TAG, "Attempted to make audio call with uninitialized audio!");
            return;
        }
        int i = 0;
        while (i < bArr.length) {
            int iWrite = mAudioTrack.write(bArr, i, bArr.length - i);
            if (iWrite > 0) {
                i += iWrite;
            } else if (iWrite == 0) {
                try {
                    Thread.sleep(1L);
                } catch (InterruptedException unused) {
                }
            } else {
                Log.w(TAG, "SDL audio: error return from write(byte)");
                return;
            }
        }
    }

    public static int[] captureOpen(int i, int i2, int i3, int i4, int i5) {
        return open(true, i, i2, i3, i4, i5);
    }

    public static int captureReadFloatBuffer(float[] fArr, boolean z) {
        return mAudioRecord.read(fArr, 0, fArr.length, !z ? 1 : 0);
    }

    public static int captureReadShortBuffer(short[] sArr, boolean z) {
        return mAudioRecord.read(sArr, 0, sArr.length, !z ? 1 : 0);
    }

    public static int captureReadByteBuffer(byte[] bArr, boolean z) {
        return mAudioRecord.read(bArr, 0, bArr.length, !z ? 1 : 0);
    }

    public static void audioClose() {
        AudioTrack audioTrack = mAudioTrack;
        if (audioTrack != null) {
            audioTrack.stop();
            mAudioTrack.release();
            mAudioTrack = null;
        }
    }

    public static void captureClose() {
        AudioRecord audioRecord = mAudioRecord;
        if (audioRecord != null) {
            audioRecord.stop();
            mAudioRecord.release();
            mAudioRecord = null;
        }
    }

    public static void audioSetThreadPriority(boolean z, int i) {
        try {
            if (z) {
                Thread.currentThread().setName("SDLAudioC" + i);
            } else {
                Thread.currentThread().setName("SDLAudioP" + i);
            }
            Process.setThreadPriority(-16);
        } catch (Exception e) {
            Log.v(TAG, "modify thread properties failed " + e.toString());
        }
    }
}
