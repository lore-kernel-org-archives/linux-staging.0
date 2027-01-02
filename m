Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798866701;
	b=Se1ox1V/WGDJ1DrsvUAJcHk681URxzzBBNoSwLaA2E/6tgK0hvYpiCfvBOrSqhV1k5Yh
	 ABonzCVYJ0cUAdOBeiYhs8i7Gyz2OYCl1/Kbo+M5O47JHB0RMwGYIx4R+Tzec9QtuGgsn
	 xsfiHtmpujQl6VFkMLnRHA613v2XVd33W+pS70u9APsE9StTuERvVnQvFD2HGK015tqjT
	 LDy6uvrdJycvuuQoXbQtdbL7fQ0ZR0f73B44XiSPtvrbfoIbv9hbM+OCixbYxWpoUt5Hl
	 zqZ7Z/R800PgWrkN0wIw14W5LuSLi5+4baaIqNn9aik3sbzC6DuC8Xd8/Oi/8uioAVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798866701;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+Z4tJkXeAFu2Jvv2TRWVfB8ell+PW3JJK0JHGXJDezw=;
	b=1R3ZvbC1lG9iFw2CUqkfADGVJSOyRwnm4u6Ny3SeLRW4d23ZCbjZ43yVfl+YBLcw1oyI
	 LK3jR4nl7W+jqAfGDGBrvEo13zpYPWIHM+blxBndEgliqIjZvS6mdN1t2nQ7ek2sDdJBV
	 nmS8wqkUbHnVUXEcuSvngRqYxXApw8vV/wVUSSTEgbk/9MI1CScBdIwcaL5k7PzXaX5zD
	 CNApqlnCpTe1oPNH5RBImR83FJd17dC+RU8OpiJmXE4fzWoyKOuIIpY4NdUtjmqoP2JiW
	 2CUdsT6wLQ+ZjaowbzwZO5RkPjGMyHtmvUyDEJQaprx6XnQC/1j1j0uziECfkMrH8DQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LoFHBNSR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E7A606A31F
	for <linux-staging@lists.linux.dev>; Sat,  2 Jan 2027 05:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LoFHBNSR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798866700;
	b=D3/jWi5uXQf1tci/ufVo3gw2eeD6aXvkeEBpW2ch8jkc6k+j/d6n2RUOUYiQR4uLMEbs
	 9Z9yI6QvIu4cc4ssTWygO1V9xj+k68YU7g4kNrhPej6KF/2qSYprm5X20b2tY1rsZ1ONj
	 MU4cPTgWev+OLy1rdjYdhSB2p2T6WDYE5NARUZbujfCn+pBJy8nVNyaQVrn6cgipADPcF
	 UZCctXOLgoIEjHVd6RTBqX1alrE3PDUOeZ6T+ZoQ1xztAc1mMV+c/IKih4FyBbuw+AxDn
	 Ch7q6Jf4zT7J2S7LHmq/cNKO0hGqoEKe8cXkmT0w/ZCltRDXQ7eVTKsZOI0Qf/WvlJw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798866700;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+Z4tJkXeAFu2Jvv2TRWVfB8ell+PW3JJK0JHGXJDezw=;
	b=zxGye2PzGz7H1SpHQgTkKUKlRTrXrWnaeIlow63SlgnLFuW+2CLzFqBiIKny5B/ZslBa
	 OpkJuLcsG4cg4rcpJOZPJ2+4UPUblLbT7JkhEdRJHg6y2SOM1W6HnIj1S0yaPnlN3JAQl
	 02LI4AIdAmLGRQ6ZEg5zCawk92WMpAeToPR0Jd54RIbcDu2XpwIAs0lZvfH8t9d96lhTF
	 +MRA5PnztU00eUlGH9+2GbXcTgNCYButxn1zTUwld+woqGWuPBVOb9sCkwCJ0Wjy7uUIG
	 gQ1QD6BlZub4565XC6FzmpXQ0YRpEtREzp6jRlD4NLrh1D2I/8DQoQt9z1lKTQIOqDQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 279DE1F000CA;
	Sat,  2 Jan 2027 05:11:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798866700;
	bh=+Z4tJkXeAFu2Jvv2TRWVfB8ell+PW3JJK0JHGXJDezw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=LoFHBNSRgc/0SKFKMssvBa9AXz7nf2upCGTTPKUeRlDeV7+teMdf02jiOih8W1ZHe
	 /5YVDn1ZLnBqyog12+XKtBB5lfeX8WsGr2p18Mfnl380puXxm9pp7PqPXdSt+GnLyP
	 XwXqc4v7n0YVRFKXI9qgJ5nTpeESZ/XJqSFNV6KqOfmxx9TmPdr05HHZYVJm1dWF92
	 9bGhOKv/NUd2vt5dLF8rvFxa4Y9Wkm+Jx2y6fDDopLgXUiPAnPJkB9ZUO90hysQAAm
	 gZ4ZLmLA7UlzSV91pk2yY24auRhMTG3ziSoY33i+X5XAqndVw7kKWhcWmyXk84eOKi
	 zFLysE7SWLTdw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 789A85947A;
	Sat,  2 Jan 2027 05:11:39 +0000 (UTC)
From: Joseph Morse via B4 Relay <devnull+still_.mailum.com@kernel.org>
Date: Sat, 02 Jan 2027 00:11:18 -0500
Subject: [PATCH] staging: greybus: audio: use guard(mutex) for codec->lock
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-cat1-audio-codec-l537-v1-1-97a3a147c55d@mailum.com>
X-B4-Tracking: v=1; b=H4sIAPWGOGsC/x3MQQqAIBBA0avErBtwypC6SrQwnWogMrQiiO6et
 HyL/x9IHIUTdMUDkS9JErYMKgtwi91mRvHZUKnKKFKEzh6E9vQS0AXPDtemNkhNrVlbbdrRQ27
 3yJPc/7cf3vcDMQ5IZmcAAAA=
X-Change-ID: 20270101-cat1-audio-codec-l537-1534e4a479bd
To: Vaibhav Agarwal <vaibhav.sr@gmail.com>, 
 Mark Greer <mgreer@animalcreek.com>, Johan Hovold <johan@kernel.org>, 
 Alex Elder <elder@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev, 
 Joseph Morse <still_@mailum.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798866698; l=8459;
 i=still_@mailum.com; h=from:subject:message-id;
 bh=g0zNujpwMw+7sHAAUnDRv6pl6A9IbUV2GkUkc2Z6g54=;
 b=G7My/E+vxWnqyWFgls04ilRmTSAvWiGLkH6i/LVoAlXoYDVMJWxQmSBVf56FLyvsZdWWTuvTO
 aK+L7WLwkV5Ds1lhJVEGkNvR8Fmju9lhLgMWEmSrhmjwvM99oHWILq8
X-Developer-Key: i=still_@mailum.com; a=ed25519;
 pk=d7bcGc+qnTDxWd1aJoR3V3NFdLQI+2CPCFcfY0+641o=
X-Endpoint-Received: by B4 Relay for still_@mailum.com/default with
 auth_id=2077
X-Original-From: Joseph Morse <still_@mailum.com>
Reply-To: still_@mailum.com
Content-Transfer-Encoding: 7bit

From: Joseph Morse <still_@mailum.com>

Let guard(mutex) handle unlocking codec->lock automatically instead
of babysitting 26 manual mutex_unlock() calls on every exit path.

Signed-off-by: Joseph Morse <still_@mailum.com>
---
 drivers/staging/greybus/audio_codec.c | 49 +++++++----------------------------
 1 file changed, 10 insertions(+), 39 deletions(-)

diff --git a/drivers/staging/greybus/audio_codec.c b/drivers/staging/greybus/audio_codec.c
index 209e5550ec3040a1297ade18a4d4b7a6c594dd57..e3d9271ece78d16640b67023ae6061c3a1dee34a 100644
--- a/drivers/staging/greybus/audio_codec.c
+++ b/drivers/staging/greybus/audio_codec.c
@@ -4,6 +4,7 @@
  * Copyright 2016 Google Inc.
  * Copyright 2016 Linaro Ltd.
  */
+#include <linux/cleanup.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/pm_runtime.h>
@@ -316,7 +317,7 @@ int gbaudio_module_update(struct gbaudio_codec_info *codec,
 		return -EINVAL;
 	}
 
-	mutex_lock(&codec->lock);
+	guard(mutex)(&codec->lock);
 	if (w->id == snd_soc_dapm_aif_in) {
 		if (enable)
 			ret = gbaudio_module_enable_tx(codec, module, dai_id);
@@ -329,8 +330,6 @@ int gbaudio_module_update(struct gbaudio_codec_info *codec,
 			ret = gbaudio_module_disable_rx(module, dai_id);
 	}
 
-	mutex_unlock(&codec->lock);
-
 	return ret;
 }
 EXPORT_SYMBOL(gbaudio_module_update);
@@ -344,22 +343,19 @@ static int gbcodec_startup(struct snd_pcm_substream *substream,
 	struct gbaudio_codec_info *codec = dev_get_drvdata(dai->dev);
 	struct gbaudio_stream_params *params;
 
-	mutex_lock(&codec->lock);
+	guard(mutex)(&codec->lock);
 
 	if (list_empty(&codec->module_list)) {
 		dev_err(codec->dev, "No codec module available\n");
-		mutex_unlock(&codec->lock);
 		return -ENODEV;
 	}
 
 	params = find_dai_stream_params(codec, dai->id, substream->stream);
 	if (!params) {
 		dev_err(codec->dev, "Failed to fetch dai_stream pointer\n");
-		mutex_unlock(&codec->lock);
 		return -EINVAL;
 	}
 	params->state = GBAUDIO_CODEC_STARTUP;
-	mutex_unlock(&codec->lock);
 	/* to prevent suspend in case of active audio */
 	pm_stay_awake(dai->dev);
 
@@ -372,7 +368,7 @@ static void gbcodec_shutdown(struct snd_pcm_substream *substream,
 	struct gbaudio_codec_info *codec = dev_get_drvdata(dai->dev);
 	struct gbaudio_stream_params *params;
 
-	mutex_lock(&codec->lock);
+	guard(mutex)(&codec->lock);
 
 	if (list_empty(&codec->module_list))
 		dev_info(codec->dev, "No codec module available during shutdown\n");
@@ -380,11 +376,9 @@ static void gbcodec_shutdown(struct snd_pcm_substream *substream,
 	params = find_dai_stream_params(codec, dai->id, substream->stream);
 	if (!params) {
 		dev_err(codec->dev, "Failed to fetch dai_stream pointer\n");
-		mutex_unlock(&codec->lock);
 		return;
 	}
 	params->state = GBAUDIO_CODEC_SHUTDOWN;
-	mutex_unlock(&codec->lock);
 	pm_relax(dai->dev);
 }
 
@@ -401,11 +395,10 @@ static int gbcodec_hw_params(struct snd_pcm_substream *substream,
 	struct gbaudio_codec_info *codec = dev_get_drvdata(dai->dev);
 	struct gbaudio_stream_params *params;
 
-	mutex_lock(&codec->lock);
+	guard(mutex)(&codec->lock);
 
 	if (list_empty(&codec->module_list)) {
 		dev_err(codec->dev, "No codec module available\n");
-		mutex_unlock(&codec->lock);
 		return -ENODEV;
 	}
 
@@ -416,7 +409,6 @@ static int gbcodec_hw_params(struct snd_pcm_substream *substream,
 	if (params_channels(hwparams) != 2) {
 		dev_err(dai->dev, "Invalid channel count:%u\n",
 			params_channels(hwparams));
-		mutex_unlock(&codec->lock);
 		return -EINVAL;
 	}
 	channels = params_channels(hwparams);
@@ -424,14 +416,12 @@ static int gbcodec_hw_params(struct snd_pcm_substream *substream,
 	if (params_rate(hwparams) != 48000) {
 		dev_err(dai->dev, "Invalid sampling rate:%u\n",
 			params_rate(hwparams));
-		mutex_unlock(&codec->lock);
 		return -EINVAL;
 	}
 	rate = GB_AUDIO_PCM_RATE_48000;
 
 	if (params_format(hwparams) != SNDRV_PCM_FORMAT_S16_LE) {
 		dev_err(dai->dev, "Invalid format:%d\n", params_format(hwparams));
-		mutex_unlock(&codec->lock);
 		return -EINVAL;
 	}
 	format = GB_AUDIO_PCM_FMT_S16_LE;
@@ -445,23 +435,19 @@ static int gbcodec_hw_params(struct snd_pcm_substream *substream,
 
 	if (!data) {
 		dev_err(dai->dev, "DATA connection missing\n");
-		mutex_unlock(&codec->lock);
 		return -EINVAL;
 	}
 
 	params = find_dai_stream_params(codec, dai->id, substream->stream);
 	if (!params) {
 		dev_err(codec->dev, "Failed to fetch dai_stream pointer\n");
-		mutex_unlock(&codec->lock);
 		return -EINVAL;
 	}
 
 	bundle = to_gb_bundle(module->dev);
 	ret = gb_pm_runtime_get_sync(bundle);
-	if (ret) {
-		mutex_unlock(&codec->lock);
+	if (ret)
 		return ret;
-	}
 
 	ret = gb_audio_apbridgea_set_config(data->connection, 0,
 					    AUDIO_APBRIDGEA_PCM_FMT_16,
@@ -471,7 +457,6 @@ static int gbcodec_hw_params(struct snd_pcm_substream *substream,
 		dev_err_ratelimited(dai->dev, "%d: Error during set_config\n",
 				    ret);
 		gb_pm_runtime_put_noidle(bundle);
-		mutex_unlock(&codec->lock);
 		return ret;
 	}
 
@@ -488,7 +473,6 @@ static int gbcodec_hw_params(struct snd_pcm_substream *substream,
 	params->channels = channels;
 	params->sig_bits = sig_bits;
 
-	mutex_unlock(&codec->lock);
 	return 0;
 }
 
@@ -502,11 +486,10 @@ static int gbcodec_prepare(struct snd_pcm_substream *substream,
 	struct gbaudio_codec_info *codec = dev_get_drvdata(dai->dev);
 	struct gbaudio_stream_params *params;
 
-	mutex_lock(&codec->lock);
+	guard(mutex)(&codec->lock);
 
 	if (list_empty(&codec->module_list)) {
 		dev_err(codec->dev, "No codec module available\n");
-		mutex_unlock(&codec->lock);
 		return -ENODEV;
 	}
 
@@ -520,23 +503,19 @@ static int gbcodec_prepare(struct snd_pcm_substream *substream,
 	}
 	if (!data) {
 		dev_err(dai->dev, "DATA connection missing\n");
-		mutex_unlock(&codec->lock);
 		return -ENODEV;
 	}
 
 	params = find_dai_stream_params(codec, dai->id, substream->stream);
 	if (!params) {
 		dev_err(codec->dev, "Failed to fetch dai_stream pointer\n");
-		mutex_unlock(&codec->lock);
 		return -EINVAL;
 	}
 
 	bundle = to_gb_bundle(module->dev);
 	ret = gb_pm_runtime_get_sync(bundle);
-	if (ret) {
-		mutex_unlock(&codec->lock);
+	if (ret)
 		return ret;
-	}
 
 	switch (substream->stream) {
 	case SNDRV_PCM_STREAM_PLAYBACK:
@@ -548,7 +527,6 @@ static int gbcodec_prepare(struct snd_pcm_substream *substream,
 	}
 	if (ret) {
 		gb_pm_runtime_put_noidle(bundle);
-		mutex_unlock(&codec->lock);
 		dev_err_ratelimited(dai->dev, "set_data_size failed:%d\n", ret);
 		return ret;
 	}
@@ -556,7 +534,6 @@ static int gbcodec_prepare(struct snd_pcm_substream *substream,
 	gb_pm_runtime_put_noidle(bundle);
 
 	params->state = GBAUDIO_CODEC_PREPARE;
-	mutex_unlock(&codec->lock);
 	return 0;
 }
 
@@ -572,12 +549,11 @@ static int gbcodec_mute_stream(struct snd_soc_dai *dai, int mute, int stream)
 	dev_dbg(dai->dev, "Mute:%d, Direction:%s\n", mute,
 		stream ? "CAPTURE" : "PLAYBACK");
 
-	mutex_lock(&codec->lock);
+	guard(mutex)(&codec->lock);
 
 	params = find_dai_stream_params(codec, dai->id, stream);
 	if (!params) {
 		dev_err(codec->dev, "Failed to fetch dai_stream pointer\n");
-		mutex_unlock(&codec->lock);
 		return -EINVAL;
 	}
 
@@ -589,7 +565,6 @@ static int gbcodec_mute_stream(struct snd_soc_dai *dai, int mute, int stream)
 		} else {
 			ret = -ENODEV;
 		}
-		mutex_unlock(&codec->lock);
 		return ret;
 	}
 
@@ -604,16 +579,13 @@ static int gbcodec_mute_stream(struct snd_soc_dai *dai, int mute, int stream)
 	if (!data) {
 		dev_err(dai->dev, "%s DATA connection missing\n",
 			dai->name);
-		mutex_unlock(&codec->lock);
 		return -ENODEV;
 	}
 
 	bundle = to_gb_bundle(module->dev);
 	ret = gb_pm_runtime_get_sync(bundle);
-	if (ret) {
-		mutex_unlock(&codec->lock);
+	if (ret)
 		return ret;
-	}
 
 	if (!mute && !stream) {/* start playback */
 		ret = gb_audio_apbridgea_prepare_tx(data->connection, 0);
@@ -646,7 +618,6 @@ static int gbcodec_mute_stream(struct snd_soc_dai *dai, int mute, int stream)
 				    stream ? "Capture" : "Playback", ret);
 
 	gb_pm_runtime_put_noidle(bundle);
-	mutex_unlock(&codec->lock);
 	return ret;
 }
 

---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270101-cat1-audio-codec-l537-1534e4a479bd

Best regards,
-- 
Joseph Morse <still_@mailum.com>


