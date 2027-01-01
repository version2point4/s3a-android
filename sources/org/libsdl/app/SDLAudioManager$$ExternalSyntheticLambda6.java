package org.libsdl.app;

import android.media.AudioDeviceInfo;
import java.util.function.ToIntFunction;

/* JADX INFO: compiled from: D8$$SyntheticClass */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class SDLAudioManager$$ExternalSyntheticLambda6 implements ToIntFunction {
    @Override // java.util.function.ToIntFunction
    public final int applyAsInt(Object obj) {
        return ((AudioDeviceInfo) obj).getId();
    }
}
