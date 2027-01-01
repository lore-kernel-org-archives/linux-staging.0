Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825665;
	b=G5LeyNBMxz4ktr+PibqHNlwZVjg0vJpZwQrsA/OB4qTiU9KymKk0ViCQ/jf7N5/Ob8JP
	 s6AyGa01BzDHg7eCjG15v9y77xEqlQPSPDAOW0P3LNP9ti8FtPikicj9S/FqBWuCAKM5+
	 dhE/7GR8p3uzJ3SX0M7zXcm5qPJ7jXkXmkTH5sDdIjDAUQKghO+n7FBR44k0UoHsooz+1
	 UywR2A50/0+8iflXgRxJfaxLiCOkvmWRQjJPJ7LP8FkhT1AiZ5xN7IN6TN1Ul7qttlIHj
	 qk/LC4rk/Bz2/kxEol0C2N2tEO2pefhSspKeN1vK95hd53H2IhBEsWyGFRJt42kGQpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ERU0rXqvFzrGrmfDRA+7cLCwZ/73YDqhrSewkyWMWO4=;
	b=ZJL7XCvPH7Dz5Ptl0Mp6wdMF3xWQk3WO1EP6on6A637tbrFeCdcvNurCCbWNXvZfIXKP
	 9H29V9qrU/BM+Xa/LVIiAtMUJc4zlE6oBS4NaVM5HmZcNszuRKFV397Tiaz+9Ubt7JSaR
	 sLxexOSCijINYf7mXJoSbfpglF8Yhe9WQXu3v+nVVwbkFUKkMlW9BfTFGhTRyObfFLvix
	 dsGPdbN8XQTdFW5CcQYQdZayyRR7qBsskIrGQBIpqJ/mj3V/sxTOqonCxpbjpj3nDok9M
	 soL+jU0HsrOT+RC6QNfyYg3XmGtHppMGRdtQwCGIwqLDF4zCWdtQI3CYr2dz5PEoguw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SC/PHcAU";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92564606A689
	for <linux-staging@lists.linux.dev>; Fri,  1 Jan 2027 17:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92564606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SC/PHcAU
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so75957065e9.1
        for <linux-staging@lists.linux.dev>; Fri, 01 Jan 2027 09:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825664; x=1799430464; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ERU0rXqvFzrGrmfDRA+7cLCwZ/73YDqhrSewkyWMWO4=;
        b=SC/PHcAUgk/pUe6Gn9GMyHX1XRIVVY1jNFVZO1WyHwTEBMWIbo7QGLLlf6AETaW1OB
         OHa2lg5kBIOl64AfSUDCu50LT8Ux/FvzTDW83jbiC8O2rKIS1sZYGyb82qRZ2L8T6AZS
         05VRix1SrXJSuBcgvjXMVJ8JEd00PpoFM1yaOL8ZpwC7UfI4YXv6z3cxt2cVXO4kc/Bt
         Zx9ijx72yx4VBKpX6qq9969JHqfCOovC/sdjPZZfVRlo+2cples6R3pemwFdSECUiZom
         Ausu9LgHYKgqTBpBx7Ozmad+6jOQ4zlFQbP3euRFP/+IL8ZcTO6j6pB5f8SxBOF9tmr+
         N3/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825664; x=1799430464;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ERU0rXqvFzrGrmfDRA+7cLCwZ/73YDqhrSewkyWMWO4=;
        b=fJUalhJRKrmh2iZuePp3c9xgHWNZ21YEDqoANAqW1OLeCgi3goz23A7VBU9NUooUqT
         7GNh7cyUrSe0HIxMJgaRVVaskGmQYa+9oZl9UP0Hx+qEJWZ5kDoTMB0ce2q2vdevn6J4
         /4D6DWga49VAzxTm+UUvOMaqt1bV2P6VcX/fdVrdxHIbwETPoeCEryv+Cni4PTLP1KxE
         FgvZgxN5YLSBwvmp3iy4L3JBllsPZ7AJzkl22ZT+OMln4d2HSDVaJ6jJHFyJu//mkdpo
         JUmS1dgt8ocHJYVMwVwDPO/OBWyuIhvFkPJqCQMoUyyzctvpanJJfnT5QZFhowMufCye
         5vpQ==
X-Forwarded-Encrypted: i=1; AL+hErHcgtqhquF6yCGK3FPoGvfteRIR6PSWV/Sgo3n1x41AQSJiRe72+5fOYDa/5zIeJSs1NdggLS436jSFTLzN@lists.linux.dev
X-Gm-Message-State: AB4q+uFatQXzuZQ3G6fIPgcgTPZifaTEHQUjUmb38XneBYMsjdjzK10e
	uYVUEgVQ8WpS/ExjcDoPRiY7qoogs/VZ17/LJyTKX+jvsSC+ed90LfUm
X-Gm-Gg: AZFdTZfq89ulI8a48um+G0z66G+0MWSP6Jtu2rpdVnIW4N96URK3SP7vaNsZBz+Ntfx
	f/MTzyi4dJvDesg04cVSr7v1Z8owiprpX2bydtyAHVpnm4bSJGpcu562vpX2rce8D1MPg4q/xiE
	MLKTPkF7WdkixbUEbqve5/pefQkK94VwwuRGesIkADa/WZKTdoMjKyBhaCWB0bIbgF+AeSHztAb
	nfz7fFGtOARpzkO231ZZzsd6jN1zXYlb/uZb4x0kWVMokw8Xe8nHkbcmZj2w3+nz1ACYdj1/hjk
	cyy4ecEAAdv+cVbVIa4cIIGAKS8gsvD5e8MlOuJJ2RumR4AQOL8GvCTXeNpyeSS0YI/xRPuocyp
	/aLH6szjTTqrujHo7d3TQPRrZi6xNQdrMsKBKnW3Rg5/X7vYSLQ5eiz3rpKiXgKW8l033uREO+Y
	JOlBkP7MBNvjYlqDJrL8fDqARIDCDIYp3CexJP5Wx4J8cmk3Ww8bNdhcmF0ByDHkq0Ibe7le3mj
	LuJhpR6Mp4P+vThzBPH4Z9SF/RIZOMdZkqR5AOPQA0Rc7UwZ7Ud9NATxTLtp/jxk3hr5Fr1v+k4
	Dbe4tbUgWmqFdYAVEYmSlqKBRZ+di6aUMTvbgkRmMo0HoUspVONePkPIbTd3DsM5yUmuxLFOsuW
	rNSkz2YBxPYlbFKbk1IoX4RllvbNnVAlWuUHunGMz
X-Received: by 2002:a05:600c:3baa:b0:4bd:d328:83d4 with SMTP id 5b1f17b1804b1-4bdd3288777mr472339375e9.3.1798825663874;
        Fri, 01 Jan 2027 09:47:43 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:43 -0800 (PST)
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
Subject: [PATCH 07/10] media: meson: vdec: vp9: wait for a CAPTURE buffer
Date: Fri,  1 Jan 2027 18:46:56 +0100
Message-ID: <20270101174659.883-8-sancelot88@gmail.com>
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

Without a free CAPTURE buffer the next picture is not started, and nothing
starts it later: playback freezes.

Remember it, and start the picture when userspace queues a buffer. The
esparser work does this: it runs for each queued buffer, under the session
lock. Forget it in a flush, as the references are freed there.

This is no longer an error: lower the message to dev_dbg().

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c | 20 +++++++++++++++++++-
 drivers/staging/media/meson/vdec/esparser.c  |  9 +++++----
 drivers/staging/media/meson/vdec/vdec.h      |  2 ++
 3 files changed, 26 insertions(+), 5 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index 33f2a65af..d1028ce6b 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -442,6 +442,9 @@ struct codec_vp9 {
 	struct task_struct *src_change_task;
 	bool resume_now;
 
+	/* The decoder is paused until a CAPTURE buffer is free */
+	bool wait_buf;
+
 	/* Common part with the HEVC decoder */
 	struct codec_hevc_common common;
 
@@ -685,6 +688,9 @@ static void codec_vp9_flush_output(struct amvdec_session *sess)
 		list_del(&tmp->list);
 		kfree(tmp);
 	}
+
+	/* The references are gone: do not start the picture that waits */
+	vp9->wait_buf = false;
 	mutex_unlock(&vp9->lock);
 }
 
@@ -1218,7 +1224,7 @@ static struct vp9_frame *codec_vp9_get_new_frame(struct amvdec_session *sess)
 	}
 
 	if (!vbuf) {
-		dev_err(sess->core->dev, "No dst buffer available\n");
+		dev_dbg(sess->core->dev, "No dst buffer available\n");
 		kfree(new_frame);
 		return NULL;
 	}
@@ -1280,6 +1286,7 @@ static void codec_vp9_process_frame(struct amvdec_session *sess)
 		codec_vp9_rm_noshow_frame(sess);
 
 	vp9->cur_frame = codec_vp9_get_new_frame(sess);
+	vp9->wait_buf = !vp9->cur_frame;
 	if (!vp9->cur_frame)
 		return;
 
@@ -2236,6 +2243,16 @@ static irqreturn_t codec_vp9_isr(struct amvdec_session *sess)
 	return IRQ_WAKE_THREAD;
 }
 
+static void codec_vp9_dst_buf_queued(struct amvdec_session *sess)
+{
+	struct codec_vp9 *vp9 = sess->priv;
+
+	mutex_lock(&vp9->lock);
+	if (vp9->wait_buf)
+		codec_vp9_process_frame(sess);
+	mutex_unlock(&vp9->lock);
+}
+
 struct amvdec_codec_ops codec_vp9_ops = {
 	.start = codec_vp9_start,
 	.stop = codec_vp9_stop,
@@ -2244,4 +2261,5 @@ struct amvdec_codec_ops codec_vp9_ops = {
 	.num_pending_bufs = codec_vp9_num_pending_bufs,
 	.drain = codec_vp9_flush_output,
 	.resume = codec_vp9_resume,
+	.dst_buf_queued = codec_vp9_dst_buf_queued,
 };
diff --git a/drivers/staging/media/meson/vdec/esparser.c b/drivers/staging/media/meson/vdec/esparser.c
index 4632346f0..4a3a892ec 100644
--- a/drivers/staging/media/meson/vdec/esparser.c
+++ b/drivers/staging/media/meson/vdec/esparser.c
@@ -303,10 +303,6 @@ esparser_queue(struct amvdec_session *sess, struct vb2_v4l2_buffer *vbuf)
 	/*
 	 * When max ref frame is held by VP9, this should be -= 3 to prevent a
 	 * shortage of CAPTURE buffers on the decoder side.
-	 * For the future, a good enhancement of the way this is handled could
-	 * be to notify new capture buffers to the decoding modules, so that
-	 * they could pause when there is no capture buffer available and
-	 * resume on this notification.
 	 */
 	if (sess->fmt_out->pixfmt == V4L2_PIX_FMT_VP9) {
 		if (codec_ops->num_pending_bufs)
@@ -374,8 +370,13 @@ void esparser_queue_all_src(struct work_struct *work)
 	struct v4l2_m2m_buffer *buf, *n;
 	struct amvdec_session *sess =
 		container_of(work, struct amvdec_session, esparser_queue_work);
+	struct amvdec_codec_ops *codec_ops;
 
 	mutex_lock(&sess->lock);
+	codec_ops = sess->fmt_out->codec_ops;
+	if (sess->priv && codec_ops->dst_buf_queued)
+		codec_ops->dst_buf_queued(sess);
+
 	v4l2_m2m_for_each_src_buf_safe(sess->m2m_ctx, buf, n) {
 		if (sess->should_stop)
 			break;
diff --git a/drivers/staging/media/meson/vdec/vdec.h b/drivers/staging/media/meson/vdec/vdec.h
index 9af51da76..978c5d212 100644
--- a/drivers/staging/media/meson/vdec/vdec.h
+++ b/drivers/staging/media/meson/vdec/vdec.h
@@ -122,6 +122,7 @@ struct amvdec_ops {
  *	     in pair with @can_recycle
  * @drain: optional call if the codec has a custom way of draining
  * @resume: optional call to resume after a resolution change
+ * @dst_buf_queued: optional call to go on if the decoder lacked a dst buffer
  * @eos_sequence: optional call to get an end sequence to send to esparser
  *		  for flush. Mutually exclusive with @drain.
  * @isr: mandatory call when the ISR triggers
@@ -137,6 +138,7 @@ struct amvdec_codec_ops {
 	void (*recycle)(struct amvdec_core *core, u32 buf_idx);
 	void (*drain)(struct amvdec_session *sess);
 	void (*resume)(struct amvdec_session *sess);
+	void (*dst_buf_queued)(struct amvdec_session *sess);
 	const u8 * (*eos_sequence)(u32 *len);
 	irqreturn_t (*isr)(struct amvdec_session *sess);
 	irqreturn_t (*threaded_isr)(struct amvdec_session *sess);
-- 
2.43.0

