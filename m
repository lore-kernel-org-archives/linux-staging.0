Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825672;
	b=LG9fQw0ARr0fKAWhU0sYFVeg6NE4Jzc4uk4hfivS5u6uXhn8wFatbkQzi2oD2pkalX0p
	 F4RhYOivOL5CLZtjtLrdjWoo6g51veWSxs+ju6fqsYLq4Z/tIcLvpwOGQ8LUheJabY7Qm
	 24O+q9PgPs5QtQqyhNPP7cCer5ew23VArG9U0lhLfwrOyApOpn85RH39EGYtInIWSXeWH
	 9sdhW5YARk0p43LwGoBVeyoQJXlBNzY+gzIAHjKrmlfsq6KBSW6mNeN5eU8tpSvniq1bB
	 QLLniRwZGpDTWAzzI1cPB+sUU/QG/7vdW5ceGde/qB29ClQZfMvsiBRYIQt1Tf8zeNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3WuLDDwlYvMHJQMJKhbutYGo6ackS+XF963a5FPvnuA=;
	b=NmcbIgOwgCPZuXwAx5KfpDjg7XYrKkwZLWHBWEkbmw0kGdct23j36/8L3BwmS+LbmwNK
	 tG3SK+BSrYQ2YPKpplE+liHGoeMhdKrQ4wjds11aGZmdbE9jjg0eJp0/aaa4V9GeF/xFC
	 iXYmvvhPLaYbp6CGcNWpM6le6KccRd4kS44DuyFYiZTJ4jfeTq3YMJiqQvszPu0TeAL0b
	 DkZun0iNDaOY+e04qustwZrqE/w67zk23/nKAWw6ebaAxKgGhkmqD1YNlFMko6i1yVHnG
	 UnhFydqcbGo+Ky7cMeRJ8Zq8WohRNWdQxO0izOgNfJVSAUe24WGrYJpOrGeHAZ7ecRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GerhYlHu;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F684606A69A
	for <linux-staging@lists.linux.dev>; Fri,  1 Jan 2027 17:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F684606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GerhYlHu
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so56818935e9.3
        for <linux-staging@lists.linux.dev>; Fri, 01 Jan 2027 09:47:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825670; x=1799430470; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3WuLDDwlYvMHJQMJKhbutYGo6ackS+XF963a5FPvnuA=;
        b=GerhYlHuQxpPLBEHtnwG9w3wxYlDR120yI+d6BdiLLcyYX2X34oX2IEPqQczAuqw7V
         ToQpmRXUUjkhpt7Nt4kjdHJRzx0zG1ZBnXUeLs+AVvhEVzLm+PjmKIh3yMgXA5z6WRgs
         yyszxaiOpMY+JffyrDpx2bJ/NJ2fZJ2WE7B6dYwZvUwL2Et3ETVgdhEsQA08Y2S3/7Gw
         ODPaFIu+ATylMpJKxBOuDvwzuz0f6oO9jAThjV6XML03RY6qR0z1fZptH/SKkOUca3Y0
         E9gBn9ORk/MSaXaw18oL4hg9KLQIARBqtDTGe0tZ7ajcZNk0zZ2wwI9FuG9wplOJz/Q7
         cFcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825670; x=1799430470;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3WuLDDwlYvMHJQMJKhbutYGo6ackS+XF963a5FPvnuA=;
        b=LE13hNovT5Pp/dvXMxUinYF722gutHPQvFx0g9RL6RgKSWLiPNTNViNOafoYsG50fb
         Gm/DRu82bu7nrr6BpCPmWRGXFIeBMON8FnNQ6koRYqIhmEuVSr9oTYOGe34JUSnhGucl
         pA4w08NIMkFU/wbfAvlltSOeAYVd/3MVw2Hy2DlVVp3bFYmPcmOPBKV0PKxyh4Lfu0V8
         Mj39UVs31CBFH8LzCBwjA3XUO/AfSfvKDE5YpybgeMuz3cUkk0BYYy0hvKHiElM3KaO5
         f7ZuW8eRuD4Mpf+H8lSdb6JAc0oxK4qPjI8Bu66vyy95lBoiCcyVY8jGiI+s30BlwrBW
         NOow==
X-Forwarded-Encrypted: i=1; AL+hErH1t7lrSOvdMB8ewHCqYvnHv4RPMUBAihD71Z8kOb8uvATZF2G8EnY2CqZsfHRVJldlS/9mXJp6W/X241FH@lists.linux.dev
X-Gm-Message-State: AB4q+uE41toCiCF8XkUMvJsgd3ZE63rltV646uMGXs4YrMa7UI1Ebz6n
	mAwGL4oO0PCl8nGxWBR1tg3AZuySYTLgfBOuvYbVsMsoZlTT0JyocExP
X-Gm-Gg: AZFdTZfsm/hc26g3I2rbzCdGa8jaj/19tIacgYK1R39yuQju00BTZ9mTFzwQYMSIGYO
	suc4Ts8w3EN7uZ3hMCN4FdEq31KXuG1xYhggGm9hFFM9Draxh1mXhdyKFfEvaLKTarpubYD+Sl5
	CkNwIx4SQT8uJrQzxAVpQZIvjBvKBhCdjbaiRyTKgLNOIDZIGjRnBOnsfP2Tg3XOjrXrlomJDyc
	+VEDhA+L40V7Nouvy3eFe2N9D0EtKOQI02yBWXdMPZNLQ3F5/GSIALuOtmaCpzQXoICopH6bjEK
	KQ2aXcE3K5wPSBD53J6LJGjxt4NjUSW9y1MLtu3knkq+w57A/zfGpWjAI/+9lbJZawVQNkMiKoH
	TCEWWsyqD33XhKb5kI0ysxCniE11/ov9Oz6/Wvr5F5kVVbLAJErGNvI/KZ7rLSXKvy47juyAXED
	q2pn8IaJ8pNLCSauJQBhcHPhdo1PelevHF4t38JGMRTXL9QhUXQI1/mU2UYLUVqOVAtCa+lzei7
	AAnO8Kx1LCrRtsrRaiOkei/3j8BP8m0cVpKZVX5M5WcQpTt0wuarsWM1gdq6rRTAN5dXTLZ6ztS
	iJpjooMQd8olJ2lpCZl7EYxtQzxAyjG+RmEttxtWwv5d0JcwJ3EKGf6idnsW0Gpevzjo6k304Kx
	NMCQgW4F59FWhcUTxGVI9bG+A/o/iOwGgk9koxAUH
X-Received: by 2002:a05:600c:a00e:b0:4bd:98d7:bc3e with SMTP id 5b1f17b1804b1-4bdcf8b222bmr542137275e9.24.1798825669581;
        Fri, 01 Jan 2027 09:47:49 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:49 -0800 (PST)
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
Subject: [PATCH 10/10] media: meson: vdec: vp9: show existing frames without the firmware
Date: Fri,  1 Jan 2027 18:46:59 +0100
Message-ID: <20270101174659.883-11-sancelot88@gmail.com>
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

A packet with show_existing_frame has a single byte, and nothing to
decode. The firmware often misses the header of the frame that follows:
that frame is lost, and the next ones are wrong up to the next key frame.
In 46 recorded runs of a clip with 279 such packets, 26 frames were lost,
21 of them right after such a packet. Why the firmware does this is not
known.

Do not send these packets to the firmware. Keep the reference to show with
the timestamp, which is in output order, and output the frame once all
that comes before it is complete. Do the same in a flush, where no header
follows, and forget the current and previous frames there: they are freed.

A show_existing_frame inside a larger packet still goes to the firmware.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c  | 60 ++++++++++++-------
 drivers/staging/media/meson/vdec/esparser.c   | 31 +++++++++-
 drivers/staging/media/meson/vdec/vdec.h       |  2 +
 .../staging/media/meson/vdec/vdec_helpers.c   | 21 ++++++-
 .../staging/media/meson/vdec/vdec_helpers.h   | 12 +++-
 5 files changed, 100 insertions(+), 26 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index 908de0e04..fb49c16b8 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -672,26 +672,30 @@ vp9_loop_filter_frame_init(struct amvdec_core *core, struct segmentation *seg,
 	}
 }
 
+static void codec_vp9_update_ref(struct codec_vp9 *vp9);
+static void codec_vp9_show_refs(struct amvdec_session *sess);
+
 static void codec_vp9_flush_output(struct amvdec_session *sess)
 {
 	struct codec_vp9 *vp9 = sess->priv;
 	struct vp9_frame *tmp, *n;
 
 	mutex_lock(&vp9->lock);
+	/* No header follows the last frame: it may still have to be shown */
+	codec_vp9_update_ref(vp9);
+	codec_vp9_show_refs(sess);
+
 	list_for_each_entry_safe(tmp, n, &vp9->ref_frames_list, list) {
 		if (!tmp->done) {
-			if (tmp->show)
-				amvdec_dst_buf_done(sess, tmp->vbuf,
-						    V4L2_FIELD_NONE);
-			else
-				v4l2_m2m_buf_queue(sess->m2m_ctx, tmp->vbuf);
-
+			v4l2_m2m_buf_queue(sess->m2m_ctx, tmp->vbuf);
 			vp9->frames_num--;
 		}
 
 		list_del(&tmp->list);
 		kfree(tmp);
 	}
+	vp9->cur_frame = NULL;
+	vp9->prev_frame = NULL;
 
 	/* The references are gone: do not start the picture that waits */
 	vp9->wait_buf = false;
@@ -1496,23 +1500,13 @@ static void codec_vp9_show_frame(struct amvdec_session *sess)
 	}
 }
 
-/*
- * Nothing to decode: output a frame that was hidden so far. The references and
- * the previous frame stay the same for the next frame.
- */
-static void codec_vp9_show_existing_frame(struct amvdec_session *sess)
+/* Output a frame that was hidden so far */
+static void codec_vp9_show_ref(struct amvdec_session *sess, int ref)
 {
 	struct codec_vp9 *vp9 = sess->priv;
-	union rpm_param *param = &vp9->rpm_param;
-	int idx = vp9->ref_frame_map[param->p.frame_to_show_idx & 0x7];
-	struct vp9_frame *tmp, *frame;
-
-	/* The last decoded frame is complete, and comes first */
-	list_for_each_entry(tmp, &vp9->ref_frames_list, list)
-		if (tmp->show)
-			codec_vp9_frame_done(sess, tmp);
+	int idx = vp9->ref_frame_map[ref & 0x7];
+	struct vp9_frame *frame = codec_vp9_get_frame_by_idx(vp9, idx);
 
-	frame = codec_vp9_get_frame_by_idx(vp9, idx);
 	if (frame && !frame->done) {
 		codec_vp9_frame_done(sess, frame);
 	} else {
@@ -1520,9 +1514,25 @@ static void codec_vp9_show_existing_frame(struct amvdec_session *sess)
 		dev_dbg(sess->core->dev, "Can't show frame %d\n", idx);
 		amvdec_drop_ts(sess);
 	}
+}
+
+/*
+ * The last decoded frame is complete. Output it, then the references that the
+ * packets right after it ask to show: these never went to the firmware. The
+ * references and the previous frame stay the same for the next frame.
+ */
+static void codec_vp9_show_refs(struct amvdec_session *sess)
+{
+	struct codec_vp9 *vp9 = sess->priv;
+	struct vp9_frame *tmp;
+	int ref;
+
+	list_for_each_entry(tmp, &vp9->ref_frames_list, list)
+		if (tmp->show)
+			codec_vp9_frame_done(sess, tmp);
 
-	/* Go to the next frame */
-	amvdec_write_dos(sess->core, VP9_DEC_STATUS_REG, VP9_10B_DECODE_SLICE);
+	while ((ref = amvdec_next_show_ref(sess)) >= 0)
+		codec_vp9_show_ref(sess, ref);
 }
 
 static void vp9_tree_merge_probs(unsigned int *prev_prob,
@@ -2234,6 +2244,7 @@ static irqreturn_t codec_vp9_threaded_isr(struct amvdec_session *sess)
 
 	vp9->prev_frame = vp9->cur_frame;
 	codec_vp9_update_ref(vp9);
+	codec_vp9_show_refs(sess);
 
 	codec_vp9_fetch_rpm(sess);
 	if (!vp9->has_keyframe && !codec_vp9_is_keyframe(vp9)) {
@@ -2243,7 +2254,10 @@ static irqreturn_t codec_vp9_threaded_isr(struct amvdec_session *sess)
 	vp9->has_keyframe = true;
 
 	if (vp9->rpm_param.p.show_existing_frame) {
-		codec_vp9_show_existing_frame(sess);
+		/* Not a packet of its own. Show it, and go to the next frame */
+		codec_vp9_show_ref(sess, vp9->rpm_param.p.frame_to_show_idx);
+		amvdec_write_dos(core, VP9_DEC_STATUS_REG,
+				 VP9_10B_DECODE_SLICE);
 		goto unlock;
 	}
 
diff --git a/drivers/staging/media/meson/vdec/esparser.c b/drivers/staging/media/meson/vdec/esparser.c
index 4a3a892ec..7d320d99e 100644
--- a/drivers/staging/media/meson/vdec/esparser.c
+++ b/drivers/staging/media/meson/vdec/esparser.c
@@ -287,6 +287,27 @@ static u32 esparser_get_offset(struct amvdec_session *sess)
 	return offset;
 }
 
+/*
+ * A VP9 packet of a single byte has show_existing_frame set: there is nothing
+ * to decode. The firmware often misses the header that follows such a packet,
+ * so the driver shows the frame itself. Returns the reference, or -1.
+ */
+static int esparser_vp9_show_ref(struct amvdec_session *sess,
+				 struct vb2_buffer *vb, u32 payload_size)
+{
+	const u8 *vaddr;
+
+	if (sess->fmt_out->pixfmt != V4L2_PIX_FMT_VP9 || payload_size != 1)
+		return -1;
+
+	/* frame_marker = 2, profile 0 to 2, show_existing_frame = 1 */
+	vaddr = vb2_plane_vaddr(vb, 0);
+	if (!vaddr || (*vaddr & 0xc8) != 0x88 || (*vaddr & 0x30) == 0x30)
+		return -1;
+
+	return *vaddr & 0x7;
+}
+
 static int
 esparser_queue(struct amvdec_session *sess, struct vb2_v4l2_buffer *vbuf)
 {
@@ -297,6 +318,7 @@ esparser_queue(struct amvdec_session *sess, struct vb2_v4l2_buffer *vbuf)
 	u32 payload_size = vb2_get_plane_payload(vb, 0);
 	dma_addr_t phy = vb2_dma_contig_plane_dma_addr(vb, 0);
 	u32 num_dst_bufs = 0;
+	int show_ref = esparser_vp9_show_ref(sess, vb, payload_size);
 	u32 offset;
 	u32 pad_size;
 
@@ -322,7 +344,8 @@ esparser_queue(struct amvdec_session *sess, struct vb2_v4l2_buffer *vbuf)
 
 	offset = esparser_get_offset(sess);
 
-	ret = amvdec_add_ts(sess, vb->timestamp, vbuf->timecode, offset, vbuf->flags);
+	ret = amvdec_add_ts(sess, vb->timestamp, vbuf->timecode, offset,
+			    vbuf->flags, show_ref);
 	if (ret) {
 		v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_ERROR);
 		return ret;
@@ -335,6 +358,12 @@ esparser_queue(struct amvdec_session *sess, struct vb2_v4l2_buffer *vbuf)
 	vbuf->field = V4L2_FIELD_NONE;
 	vbuf->sequence = sess->sequence_out++;
 
+	if (show_ref >= 0) {
+		atomic_inc(&sess->esparser_queued_bufs);
+		v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_DONE);
+		return 0;
+	}
+
 	if (sess->fmt_out->pixfmt == V4L2_PIX_FMT_VP9) {
 		payload_size = vp9_update_header(core, vb);
 
diff --git a/drivers/staging/media/meson/vdec/vdec.h b/drivers/staging/media/meson/vdec/vdec.h
index d692da9ec..61bd6c77c 100644
--- a/drivers/staging/media/meson/vdec/vdec.h
+++ b/drivers/staging/media/meson/vdec/vdec.h
@@ -34,6 +34,7 @@ struct amvdec_buffer {
  * @offset: offset in the VIFIFO where the associated packet was written
  * @flags: flags from the v4l2 buffer
  * @used_count: times this timestamp was checked for a match with a dst buffer
+ * @show_ref: VP9 reference to show again, or -1 for a packet to decode
  */
 struct amvdec_timestamp {
 	struct list_head list;
@@ -42,6 +43,7 @@ struct amvdec_timestamp {
 	u32 offset;
 	u32 flags;
 	u32 used_count;
+	int show_ref;
 };
 
 struct amvdec_session;
diff --git a/drivers/staging/media/meson/vdec/vdec_helpers.c b/drivers/staging/media/meson/vdec/vdec_helpers.c
index 633d04f62..824134b87 100644
--- a/drivers/staging/media/meson/vdec/vdec_helpers.c
+++ b/drivers/staging/media/meson/vdec/vdec_helpers.c
@@ -228,7 +228,8 @@ int amvdec_set_canvases(struct amvdec_session *sess,
 EXPORT_SYMBOL_GPL(amvdec_set_canvases);
 
 int amvdec_add_ts(struct amvdec_session *sess, u64 ts,
-		  struct v4l2_timecode tc, u32 offset, u32 vbuf_flags)
+		  struct v4l2_timecode tc, u32 offset, u32 vbuf_flags,
+		  int show_ref)
 {
 	struct amvdec_timestamp *new_ts;
 	unsigned long flags;
@@ -241,6 +242,7 @@ int amvdec_add_ts(struct amvdec_session *sess, u64 ts,
 	new_ts->tc = tc;
 	new_ts->offset = offset;
 	new_ts->flags = vbuf_flags;
+	new_ts->show_ref = show_ref;
 
 	spin_lock_irqsave(&sess->ts_spinlock, flags);
 	list_add_tail(&new_ts->list, &sess->timestamps);
@@ -249,6 +251,23 @@ int amvdec_add_ts(struct amvdec_session *sess, u64 ts,
 }
 EXPORT_SYMBOL_GPL(amvdec_add_ts);
 
+int amvdec_next_show_ref(struct amvdec_session *sess)
+{
+	struct amvdec_timestamp *tmp;
+	unsigned long flags;
+	int ret = -1;
+
+	spin_lock_irqsave(&sess->ts_spinlock, flags);
+	tmp = list_first_entry_or_null(&sess->timestamps,
+				       struct amvdec_timestamp, list);
+	if (tmp)
+		ret = tmp->show_ref;
+	spin_unlock_irqrestore(&sess->ts_spinlock, flags);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(amvdec_next_show_ref);
+
 void amvdec_remove_ts(struct amvdec_session *sess, u64 ts)
 {
 	struct amvdec_timestamp *tmp;
diff --git a/drivers/staging/media/meson/vdec/vdec_helpers.h b/drivers/staging/media/meson/vdec/vdec_helpers.h
index 8f53c11dc..761513ceb 100644
--- a/drivers/staging/media/meson/vdec/vdec_helpers.h
+++ b/drivers/staging/media/meson/vdec/vdec_helpers.h
@@ -55,9 +55,19 @@ void amvdec_dst_buf_done_offset(struct amvdec_session *sess,
  * @tc: timecode to add
  * @offset: offset in the VIFIFO where the associated packet was written
  * @flags: the vb2_v4l2_buffer flags
+ * @show_ref: VP9 reference to show again, or -1 for a packet to decode
  */
 int amvdec_add_ts(struct amvdec_session *sess, u64 ts,
-		  struct v4l2_timecode tc, u32 offset, u32 flags);
+		  struct v4l2_timecode tc, u32 offset, u32 flags, int show_ref);
+
+/**
+ * amvdec_next_show_ref() - Reference that the next output has to show again
+ *
+ * @sess: current session
+ *
+ * Returns -1 if the next output comes from a decoded packet.
+ */
+int amvdec_next_show_ref(struct amvdec_session *sess);
 void amvdec_remove_ts(struct amvdec_session *sess, u64 ts);
 
 /**
-- 
2.43.0

