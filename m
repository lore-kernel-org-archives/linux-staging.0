Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825655;
	b=zVRr7sEPrpl7C/PQ3+a3vbBDhx2TBCzPJtUMYAesXKq/4CH1eMBQq7wYLCHM8WWaYyt1
	 p/X2YIct7c0hnbqy+oCMFUwjFtuF52vpMVxvRPLd6DzQ2zFYyvcMu934niP3z1SwkQbaP
	 o7HtgQc4QT6zqms1wfSP/65hGpm9+Z0hGvcF9ZenRXzOJEaBTbpNP5IpyQ37ro8ucHraA
	 sbB592Joy9kZ3BIu5GOkiTUyTelm5upvfZuSq0N01TCNfeX+JgqsYP2E+w+TFqBptP1r0
	 IrcsPi08tzciIe4cUiyWQxOwq71A7goq8FCZvUN8bYu3rKkcoBwA24RoOutammsd3mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0HxnedjbfEhGiI75IvOo1mdJwQjybRMqXh92wkaMtys=;
	b=ejW90oJU9rmhsl/hS2ZSkWb6+YbZXLLwkSU5nkUc/vFveO8uRfSJMaCuJyBgCEe0vBG/
	 Gupuk6eZl5nI74IRoqH+BGlOJ/CoLNfE/3nSW6AM1bOLxTIGtcwlLPJ0M9dH9MsUz7g9y
	 qqYb8mtDDfsxYcLH8Todfz7onlUGTYcrWSUXbtb8K00M2XEH5eewmlIaRLFZ+u99prbw/
	 njekKGbMJJjYq197MS5FEqB2sp712REsYRu4Ma5X8oDR2NEYz8hwYgje7NdFhPZo4hhin
	 9VoEOnsf7lqxej7WRK4YrlInHpVsaMY3odoMlZ1kNKcJP8KEX+xUHISMvifm82G4u7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aZPDXnHo;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DAEC606A68E
	for <linux-staging@lists.linux.dev>; Fri,  1 Jan 2027 17:47:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DAEC606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aZPDXnHo
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso67339865e9.1
        for <linux-staging@lists.linux.dev>; Fri, 01 Jan 2027 09:47:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825653; x=1799430453; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0HxnedjbfEhGiI75IvOo1mdJwQjybRMqXh92wkaMtys=;
        b=aZPDXnHoXKRIY0ZSoJeMHz4ZICINJMx/FtAD25/AiQjFEmUoUqRkyY/3RsMm+38kQp
         Rw6daAp4NYbCLD8/QzZFRLXi6PJFysl8gGTKLVjt3hsYTUp/s7g1vmFpIukhyONW3Ya4
         WDyXjMEd1pUhvd486L3R2+L1jXNa6Q4MvK4EO27paQd4S/SVf4XmKL8cIiSey62oO7du
         jMGsJNAra6V889F2maElW9GGf1ezi21FN0PBZGqOCCSY4GwMG8o4IrwF+15xhDG4IWkZ
         LOHZXC0g6G0Dk7H/XjobK/TI0Hm3EyKXyVclJIh3gCDe1QSAXSCUzYaWQ5+fUbar601j
         eo0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825653; x=1799430453;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0HxnedjbfEhGiI75IvOo1mdJwQjybRMqXh92wkaMtys=;
        b=f1j3iP7ul3BTvZcmVET+bbbBIHevmNDggJuci8QhXI+VOgpylW2a/EYdZ0U20eyOkF
         2S7wd0tw/VTcgGES9tyRKyMToXKoSC1cQDBkd4GuFFipPL+lxr+TKM0zCW82VHpyauEH
         vn3gMpXxC5MqTS2kPpONoczju1cZq/3k0Xlt1qmjGmPdbYFzt0IhTwO4+tEdnqgxj7sB
         qXBoIgqDAQiJr0PW4xiwLrrkVvS9UCrNQdZBWxO3Vi5YT/YA/2ec/YdmXsm+KW5vS/w9
         +tkQBkOClVouW3WMIsqPe04co6Rnus8KMixcps84fl191lqNsaXVMGMt2sja3KcPPLun
         4L0Q==
X-Forwarded-Encrypted: i=1; AL+hErFRUm8nBR0MTYRZ0DkigMH3JhylLacelX4z5GWVBHutsFZs4QbARDYnwKlAeRZzjvFJh+rEwcdu41bR3OT6@lists.linux.dev
X-Gm-Message-State: AB4q+uFZ2WBn1QxW6SQ/vXBRoCRu3VXkvWhi/s0ueMtDAJ4ZLizrH/By
	3u6Nn3mdc4Pe8wTOsNJXsWJV+yE/t/xzO1hi2G+/zOpI/JKWO3w/3a7c
X-Gm-Gg: AZFdTZdcnc6dtejqThJfeEM3oyR/UM5qIrLmdVY1Nm+B7qnwXt6jwYjb7swB0X95s1T
	dZhxqS7e4rCMMTiTCPmryrsEHdWrRuCTIuCqm4FIH6yyaA0f74CGO+tr0olR23OnwvEvnyW95+o
	D7932rZPhWzBxDdf07HRa0hXwct5Df62XzUiappkf6vrPQGnUzqMuCucHP7XuT3vTRwYRK82yGz
	wB5oGB8SKek7fKuBGjB3SCXS+ukh+nauAdjF+cfwlfJWM/klQFGV7qm7JLZ+dJxeXFS3x+UqCdi
	j7cafC69zHKaisGXMF22chyricllbtg3g1fEgBOI4Fq/QfaGPPvx7PPCcNnYY++ZIDr5d18taSd
	29eG4jdzzUbgw8nBmgNuKavpTuNWCLIl130JuqN0Ig7MAT4+fmy/1XJWvqrk+zO+udA3rmaIRQv
	UPiwfcCZLeKJEOWFjY9qFSFu0uJN1Rx5TleAqEJeTWvJbMwDim+9Ae9bgljTDbMClF/5ootI9/d
	9xU0CYsRVnvLqnaVkZdxgCwxwmV1PonElFO+BqVR7gGOl9QXofbgBUafvHm8VPmY9mXBikGmLu2
	4023zuB9vsXpv9Z8oFhV6NvHoGvsN6rJBovMMmF78Y8rmABXvu48SQ3il8s/cdEDK4fxywctSSW
	NhfnMd++B67ohXZqbfH8=
X-Received: by 2002:a05:600c:470a:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bdcf8beb35mr516137205e9.10.1798825653305;
        Fri, 01 Jan 2027 09:47:33 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:32 -0800 (PST)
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
Subject: [PATCH 02/10] media: meson: vdec: vp9: do not deadlock when the buffers already fit
Date: Fri,  1 Jan 2027 18:46:51 +0100
Message-ID: <20270101174659.883-3-sancelot88@gmail.com>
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

codec_vp9_threaded_isr() calls amvdec_src_change() with vp9->lock held. If
the CAPTURE queue already streams with buffers that fit, that function
calls the resume op at once, which takes the same lock: the IRQ thread
waits for itself, and no picture is decoded.

Note that the resume was asked for, and do it at the end of the source
change, once the previous frames are cleaned up.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c | 29 ++++++++++++++++++--
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index 263744f5d..de7ccfb27 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -438,6 +438,10 @@ struct codec_vp9 {
 	/* VP9 context lock */
 	struct mutex lock;
 
+	/* Set while the IRQ thread, which holds the lock, reports a change */
+	struct task_struct *src_change_task;
+	bool resume_now;
+
 	/* Common part with the HEVC decoder */
 	struct codec_hevc_common common;
 
@@ -1359,13 +1363,13 @@ static void codec_vp9_process_lf(struct codec_vp9 *vp9)
 				: (param->p.seg_lf_info[i] & 0x3f);
 }
 
-static void codec_vp9_resume(struct amvdec_session *sess)
+static void codec_vp9_do_resume(struct amvdec_session *sess)
 {
 	struct codec_vp9 *vp9 = sess->priv;
 
-	mutex_lock(&vp9->lock);
+	lockdep_assert_held(&vp9->lock);
+
 	if (codec_hevc_setup_buffers(sess, &vp9->common, vp9->is_10bit)) {
-		mutex_unlock(&vp9->lock);
 		amvdec_abort(sess);
 		return;
 	}
@@ -1374,7 +1378,20 @@ static void codec_vp9_resume(struct amvdec_session *sess)
 	codec_hevc_setup_decode_head(sess, vp9->is_10bit);
 	codec_vp9_process_lf(vp9);
 	codec_vp9_process_frame(sess);
+}
+
+static void codec_vp9_resume(struct amvdec_session *sess)
+{
+	struct codec_vp9 *vp9 = sess->priv;
 
+	/* Called back by our own amvdec_src_change(): finish there first */
+	if (READ_ONCE(vp9->src_change_task) == current) {
+		vp9->resume_now = true;
+		return;
+	}
+
+	mutex_lock(&vp9->lock);
+	codec_vp9_do_resume(sess);
 	mutex_unlock(&vp9->lock);
 }
 
@@ -2152,7 +2169,10 @@ static irqreturn_t codec_vp9_threaded_isr(struct amvdec_session *sess)
 
 	codec_vp9_fetch_rpm(sess);
 	if (codec_vp9_process_rpm(vp9)) {
+		vp9->resume_now = false;
+		WRITE_ONCE(vp9->src_change_task, current);
 		amvdec_src_change(sess, vp9->width, vp9->height, 16);
+		WRITE_ONCE(vp9->src_change_task, NULL);
 
 		/* No frame is actually processed */
 		vp9->cur_frame = NULL;
@@ -2164,6 +2184,9 @@ static irqreturn_t codec_vp9_threaded_isr(struct amvdec_session *sess)
 		if (vp9->frames_num)
 			codec_vp9_save_refs(vp9);
 
+		if (vp9->resume_now)
+			codec_vp9_do_resume(sess);
+
 		goto unlock;
 	}
 
-- 
2.43.0

