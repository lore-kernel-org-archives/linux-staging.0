Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825660;
	b=0HZYyPh+LAqdZIysy/3pD4f519BSIBvqjfw1V4tEIMIs/b254ExRdaAANIoiVSsV+fbh
	 /AjOJUWVpkEr/tdCXWhqwJmaQ1rmK28IUlvwmmbNGI+w84h8KmN0tAUMpO+C7ErR2U5GQ
	 Ttp5VCIVxZprCRbX52OEtn9x6UNlwElRm/3Y9h81o2iMN8GBvNzU1wO+EDV2wh3MVNjQj
	 /LxfYJCLUhVJN4Lx/Pv7T83KiLxM9p9/I9gorS9QfLw8jZ83m5/pbvG4ZJAPSKqTa2C1E
	 CQ/I9eCGqJdrqCqAh8lalU26pTTNYm941bHE0Q/O7yLUhC55ffx/j1d1BjIWgFzSGzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AXvbIRl61GhHqBCMN0C1QuBhuhxo1GTroMIhCzn6iJY=;
	b=PHPsZWsgevUxfa0SG7oNbc5PTEnXTJ+YL9o2i1dvzKocKwvpcE+xulCkaOwJOJxzIlpp
	 yyWr0/usExk4minUwxqKHKXJFN+r4Fv7WOVDKSqLI/rcPJCOgNx5Xz9rO8oJrjZs5duFN
	 wH/rNz7R3fMGIET2xFwhT+B8GDhgXKfjTS0Wqa6T6axn2LWPMqsbJD6+vZ7kNV9yXXsLW
	 Bqwq90DFqpeI1cFvGvE00APUTmhnj5PYKgc/iENEiRZEn+pYV8KDyy91wmD9k9WSOqc9+
	 WI1P5rFvkz4VnbUGb4KS4fPU+dT4QWwjCCY2oHbOQt9o3iPWWJRsN2AKwi5AhT4NA4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ohiD89aF;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF3A0606A68D
	for <linux-staging@lists.linux.dev>; Fri,  1 Jan 2027 17:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF3A0606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ohiD89aF
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso62661075e9.0
        for <linux-staging@lists.linux.dev>; Fri, 01 Jan 2027 09:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825658; x=1799430458; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AXvbIRl61GhHqBCMN0C1QuBhuhxo1GTroMIhCzn6iJY=;
        b=ohiD89aFUOOujJh6KPvWLXVBOvZWAZx0O70H9LPkI7jWG7JQi9iVF7/90KLzDnqQRW
         1Z+e+jE7adRukrwVgYOn0S5IdWAc6DIKgXBR7RCJLZPBdtR+f4Jq/5xtUYWQpz4AjAVF
         vklftL6ITn0F+Q0fpPFsEJZsxhc4mQm7eHKrPuAlKKiamUXBvvlvwl7SH/BdPY3b8+F5
         V350eLUP8lLn/7AJv973eSxsBUvW6IhZBSNW/du1eNDa8VcozNX4XtdlDghTlvUJnkYe
         lkhgPieetLTvz3agFAG69R2QmYwH3jArZ32wXFIdixIohFPJRCrdb/2tSjFXqyNH8Gjc
         5iSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825658; x=1799430458;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AXvbIRl61GhHqBCMN0C1QuBhuhxo1GTroMIhCzn6iJY=;
        b=pHwCnj/XKUcsPnD66O+9ESq5vDX52wgBxqb9SMXRKHAirWljLKfWVQwWd6MV2TquMu
         0SsT5emLnXz/J12vf1x1hVkMHgWebEjT90aCeMKJ7+T9eyDfLoV1PbuW6D6YHWgfTUDC
         2yNU7KhPMUTv653w3BHSL0hlBmymDXU9Ual9W0rfAN3Cz2ePuIzohfpkMuj4N1KrufIt
         BiCo7JkvkXLEPk1hPQMKxOwtdihanTTYrGEoESrJcfQCwhdkdj+n+bnF5FKL5BCEbUXs
         5J+zG2QuFH9VmISZKQB+OlxxPahIQkkGqKJYDyfZdwGdu0OfbM48Qi82/EANLAAx66mL
         KMBg==
X-Forwarded-Encrypted: i=1; AL+hErEVdWH27vKHwAMZH6JLpI84AeRYYfNRtm9F3CWwQbScBdKuiUQ+nAZ9rmm3qy2Wg4pFIpP5dLWxNI5sBRTv@lists.linux.dev
X-Gm-Message-State: AB4q+uFxmJTiVxBdKi/sAGDAp3x6MqLwfAPKVz8Akyy+Uc/zG5GpHRHN
	wJYn4lK6hd4OnwbCe+6XO+XzsTt4oaAU23jfQ61rTMGt/AeZzFCuQi7S
X-Gm-Gg: AZFdTZe5pxA37Vg8tsHTgNpQj6q3bSxmKAWoZsWl7h226J6i1MwkFjPAmtqei0Y3JwQ
	qhMRl/7p+ALGvS137tqRzec+VMTB4Q8EnMBLLImToGgp+X1vusGPukUU1/lz2hdJyq/rYxV+WZu
	bfI8fTo0FHWqPIGotKVlEDtQ3bnLximecq0EKHS2+jr1uz8+SXBebp13Vnd2LZYUuO/zop3uc9j
	cFvhbDCZ9CIZ8u9wAWLLh2NUzc7aAkKaQVavgGbeeU9XiaU5vs5rEiuMTA/TtNWNYOjovDTi8C7
	ICy4Ac9djPgwr1+51x+QSnkd5CPWVfUIqY9fflPu7Wdf5SeD0IgJ5NKjw4yYr41th5b+RWmVg+U
	A4w2TMEC5UAADU0eOPhRy4Y8mVx384QhkzwjplGe4cUwANFPEFS51FxHKzLUS98x/wFpj+T4W0h
	fcl0SgKZBDtLZKvEk3D6gOIAGHFamJhmcvWVf9Jj58zwlX9dBZV3ClFkBz35ORN98/vBQIthKBS
	DXG0roxHUTKPY6fPgHVvCwUqbfmB7XcH2WuAu35njqZsTzE8+gj2OxCpCXCYbqfF1IC0gWLvT8W
	HARjzM7RbuyaRNR75bInUn3hZkzR9gneVH1ARb2r/JNNXtiYizb60N7kM68NHBcv+BwBGbCjlnA
	3BUJ2YM9qHFY5T/p0x0A=
X-Received: by 2002:a05:600c:4e41:b0:4bd:8bd5:f38a with SMTP id 5b1f17b1804b1-4bdcf892644mr474552715e9.10.1798825658055;
        Fri, 01 Jan 2027 09:47:38 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:37 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Cc: neil.armstrong@linaro.org,
	mchehab@kernel.org,
	gregkh@linuxfoundation.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	nicolas.dufresne@collabora.com,
	doruk@0sec.ai,
	linux.amoon@gmail.com,
	christianshewitt@gmail.com,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sancelot88@gmail.com
Subject: [PATCH 04/10] media: meson: vdec: vp9: give back every unused hidden frame
Date: Fri,  1 Jan 2027 18:46:53 +0100
Message-ID: <20270101174659.883-5-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

codec_vp9_rm_noshow_frame() returns after it freed one hidden frame. Now
that it skips the frames in use, it sometimes frees none and never catches
up: the CAPTURE buffers run out and the decoder stops. This happens in
less than 2 s in Kodi, with a clip that has many hidden frames.

Free all the unused ones.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index de7ccfb27..067c06fac 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -1255,9 +1255,9 @@ static bool codec_vp9_is_ref(struct codec_vp9 *vp9, struct vp9_frame *frame);
 static void codec_vp9_rm_noshow_frame(struct amvdec_session *sess)
 {
 	struct codec_vp9 *vp9 = sess->priv;
-	struct vp9_frame *tmp;
+	struct vp9_frame *tmp, *n;
 
-	list_for_each_entry(tmp, &vp9->ref_frames_list, list) {
+	list_for_each_entry_safe(tmp, n, &vp9->ref_frames_list, list) {
 		if (tmp->show)
 			continue;
 
@@ -1278,7 +1278,6 @@ static void codec_vp9_rm_noshow_frame(struct amvdec_session *sess)
 		list_del(&tmp->list);
 		kfree(tmp);
 		vp9->frames_num--;
-		return;
 	}
 }
 
-- 
2.43.0

