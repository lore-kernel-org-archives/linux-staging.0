Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825657;
	b=Was+tdnO4bINU3VKUxSxyBYpCQIY/8DAAaoLjrPArUNqyJtnXDe4d2aG2eSS4AJC0ynN
	 8GqlQm/uJY+EFsfkCFIQSc4h4rbHPv1wAs37iBJHbgmdg0yRwOHj2HoiyVqjQv5u+4TRj
	 KlyoAHK27iaKWUrlYaFY8EkgQeF1leZyd5BVpz7kZFzbDZDaUvuClkrorEYY4YR9RYVE/
	 c4uc5ayMAwubSHiW4eUUu0RE4ooxT9q5YrHgm7sSY0CNdf0e20uwJSDh+7wt3Bo87isSm
	 iuDkBG5RjXgG7Om3V7PV9VxPJqIuf7G1Nn0b+o3Fxwf5XcNoTzIUTWh9pvOYHHm+JYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TU0NIg9kxMoNGa+T51WWoMH/8XqPtYzwMvBf/V21FtA=;
	b=4abvMZlfez3SPbRhIV2Fx04PLsE9xhCoX2ILeRAvA7etQTV2TK57RAGANdFFQ4fIxRH7
	 6BdM1Bs/RS8IYRVKOqWQstKJ8D0bYQhOtcYsiQsnUzSjZm6KcHqTkT93TYtGjQHaCKQMT
	 5EkevJDX7BEHi+T/jaq3c9iG3TVNZggbfhcYiYFhLh+oVXxFRVGjmVdr08AFo2KucKQYM
	 N8UgDsO1w4ulRWk3J1rtGLL/uneNxZWNiKKP9EjgUUHXoN2WX/iA5HE5YpDyNBVVnLQPD
	 mv516yvW5p6XCKj3EmJMYRFBy9ool9s7/IN8SzZRbaCL9gNOfTLMj0YZaLFatBEmX8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vWo/LxZR";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EBA1606A687
	for <linux-staging@lists.linux.dev>; Fri,  1 Jan 2027 17:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EBA1606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vWo/LxZR
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso62660975e9.0
        for <linux-staging@lists.linux.dev>; Fri, 01 Jan 2027 09:47:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825655; x=1799430455; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TU0NIg9kxMoNGa+T51WWoMH/8XqPtYzwMvBf/V21FtA=;
        b=vWo/LxZR5PNF77QQlar9pA409lk08X4yKsyvjaMEdg4FwePVsFiUhMDI8/vSmJcg+E
         HoVfuivZ9fjimXt25yPaJUIAP19g7QaljnY3wQoSdc6cjxB5wFOPCS37Ky0IH9u4YkbW
         ufZ4jVjLvzYvIqjcw5Ox6jL7wn07N7YRT7zN+VRqqQSsuyfuS5mIpO/loEh3ozlx3Iw6
         k9+mtZCoOrJj3iHxoa1JDZMfwPMNbso5xZlnCNlyLOlEMSWqi/z7Bip458phtbGe4Ffj
         kQJMmaPfADVa9rdezqnj1qfmEmrdIpNHlBw/YyUbMmzyRqk1eEcDugjnp20tyeuWU7D6
         35fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825655; x=1799430455;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TU0NIg9kxMoNGa+T51WWoMH/8XqPtYzwMvBf/V21FtA=;
        b=XD5uUT/JM1p+Geu98klIgov8InBtseRUEMovD3vLuX8lhrURKJ/QOxTYocxo2BFMo5
         v16k9B2PRC/Kr/IZ2zvFE9Ey6xbhYvy/klTnY8gKlKnmZ+SdX3eZJzNp9tstukkr0n6N
         KYNfjG+FrbTr8rebuyR5C2OTrm8a9wg7CNyTM4ovJsiNngmkkGxE9t7ZSLADf7bHbzku
         cgTGcpAL/IL/4eFU4UUB0E0uxxZq7I446jBR19t/8fz6ik2Ez2AezVnsjLLOSZi3Ygz+
         mRhUXhFSBkyMpePBw/vkWKgjIoWSdnR0QkrCu5MqdGyvfZy0bwIA7JGU9zT8vIqizvcG
         REjw==
X-Forwarded-Encrypted: i=1; AL+hErFvHMpw01pmfMBAT60Obu6AEHX2NmwCPlOAb6kAQ0/lRc7h6wk+5ngs4tTqsY3VW3U0R/4pFGiTM0ZVEaZi@lists.linux.dev
X-Gm-Message-State: AB4q+uGwlyw4g3wZ5AG8jHnfTgpEL08+9bmQLt7BFxe/etLYJTetBOJF
	9QvUQUrc3ZuUc10umK3/saRGF3souLv1lv7PtDsrnEMo+iohIT6eLz2w
X-Gm-Gg: AZFdTZdcRrX5SSyU5qACIahXOgqb1N7xmUVJdmloWFPjqkEJxOklWJ6MC3l2lyol+N3
	drXLgji5M0iQb72X5+qa12USSzER4/MGaqE/WUtbqJERAuSNZGsTMNL9R8W2iwoQ8ZpY44c+a2z
	+b7gPoZLQUOmx47GWO+GycuUlwR1qEwkL1bceSgdNvbjiAOImy5Yt+X2//14Q1dV+LZruIMP90W
	AsTvz9lRYf4j2GH8dG+kKv0Eq3Sl6Hfef79WOZs7nfTwf5lWRbrQWcB5XuUhpJEl3C3lc23B/zJ
	c7X7n5k2pQuCRfooDxj3KILz9Lo57vz4tgTjmAUAJwe+qv5RSVod5KUxXaBWO+1s1T+mOqLaeA0
	17uRMCEuVCy1ugupbSusCfsrkD/KLKYGUreBRzo+MtM1RnfWSaCLMR0anNjaEP6E++VnR2tiXiK
	UMN3JDIllgY04M0z1nKsxVWBbJdNQ1JMhgCv/e6U+KVOd5Of61jRGzOcZWJFhfIjFAbbFxqOf6M
	EOkG8f88SA2deW38nB//1F5tFizUXEOBl4Et0Bp8I5s5vJwVQM/oJsqxJPM32ADgiBgkO9D7KWP
	ggQdLTv4c49A7YZ5A7JZvdA1AzMlIWT/owY/998jgX1n5mmPCa+RXEYhRCphSaLPwatcgP0zfxy
	13bHtcCuy+4zOARxskEA=
X-Received: by 2002:a05:600c:3111:b0:4bc:1dce:fa57 with SMTP id 5b1f17b1804b1-4bdcf8c1317mr508411015e9.35.1798825655315;
        Fri, 01 Jan 2027 09:47:35 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:35 -0800 (PST)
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
Subject: [PATCH 03/10] media: meson: vdec: resume if the CAPTURE buffers already fit
Date: Fri,  1 Jan 2027 18:46:52 +0100
Message-ID: <20270101174659.883-4-sancelot88@gmail.com>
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

The firmware can parse the stream header after userspace allocated its
CAPTURE buffers, but before it starts the queue. amvdec_src_change() then
clears changed_format and waits for new buffers. If the old ones fit,
userspace has no reason to change them: STREAMON does not resume the
decoder, and no picture ever comes. With ffmpeg this happens at random
when a video starts.

Remember the resolution the buffers were allocated for, and resume at
STREAMON if it is still the right one and there are enough of them.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 3e7f51bd9607 ("media: meson: add v4l2 m2m video decoder driver")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/vdec.c | 17 ++++++++++++++++-
 drivers/staging/media/meson/vdec/vdec.h |  4 ++++
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/staging/media/meson/vdec/vdec.c b/drivers/staging/media/meson/vdec/vdec.c
index c7c755ea9..7c7c8331b 100644
--- a/drivers/staging/media/meson/vdec/vdec.c
+++ b/drivers/staging/media/meson/vdec/vdec.c
@@ -250,6 +250,8 @@ static int vdec_queue_setup(struct vb2_queue *q, unsigned int *num_buffers,
 		}
 
 		process_num_buffers(q, sess, num_buffers, true);
+		sess->cap_width = sess->width;
+		sess->cap_height = sess->height;
 		break;
 	default:
 		return -EINVAL;
@@ -278,6 +280,19 @@ static void vdec_vb2_buf_queue(struct vb2_buffer *vb)
 	schedule_work(&sess->esparser_queue_work);
 }
 
+/*
+ * The stream header can be parsed while userspace allocates its buffers. If
+ * they fit anyway, userspace has no reason to change them.
+ */
+static bool vdec_cap_fits(struct amvdec_session *sess)
+{
+	return sess->changed_format ||
+	       (sess->cap_width == sess->width &&
+		sess->cap_height == sess->height &&
+		sess->num_dst_bufs >=
+			v4l2_ctrl_g_ctrl(sess->ctrl_min_buf_capture));
+}
+
 static int vdec_start_streaming(struct vb2_queue *q, unsigned int count)
 {
 	struct amvdec_session *sess = vb2_get_drv_priv(q);
@@ -301,7 +316,7 @@ static int vdec_start_streaming(struct vb2_queue *q, unsigned int count)
 
 	if (sess->status == STATUS_NEEDS_RESUME &&
 	    q->type == V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE &&
-	    sess->changed_format) {
+	    vdec_cap_fits(sess)) {
 		codec_ops->resume(sess);
 		sess->status = STATUS_RUNNING;
 		return 0;
diff --git a/drivers/staging/media/meson/vdec/vdec.h b/drivers/staging/media/meson/vdec/vdec.h
index 7a5d8e871..9af51da76 100644
--- a/drivers/staging/media/meson/vdec/vdec.h
+++ b/drivers/staging/media/meson/vdec/vdec.h
@@ -209,6 +209,8 @@ enum amvdec_status {
  * @keyframe_found: flag set once a keyframe has been parsed
  * @num_dst_bufs: number of destination buffers
  * @changed_format: the format changed
+ * @cap_width: width when the destination buffers were allocated
+ * @cap_height: height when the destination buffers were allocated
  * @canvas_alloc: array of all the canvas IDs allocated
  * @canvas_num: number of canvas IDs allocated
  * @vififo_vaddr: virtual address for the VIFIFO
@@ -258,6 +260,8 @@ struct amvdec_session {
 	unsigned int keyframe_found;
 	unsigned int num_dst_bufs;
 	unsigned int changed_format;
+	u32 cap_width;
+	u32 cap_height;
 
 	u8 canvas_alloc[MAX_CANVAS];
 	u32 canvas_num;
-- 
2.43.0

