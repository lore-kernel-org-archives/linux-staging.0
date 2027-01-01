Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825662;
	b=OIDcmPkLzOuMgLUnA2mYT+IeoDmFSn+6/cy7qEu3fNrAJUjI5Lvi1iORLVxyU5h4EvuG
	 sHIkKWeUGcB4LjGIxnhq4c4qoCUOCXOzu/vmuMwBFhnh52/chl+EyzmpFbZc3qzKX51x2
	 I4Th70dIHolcbktODhoFbDf3dolmekBkuMMpCMeNB7Gft/+0jwCFZHD56tbBpUiFaMpZ8
	 7B7wTdJUZffgWeerxwzWD7cFh9/C+ITNrnDpGaHAjoIeEfC2q3EWGjLePc0sqvX7OoGIG
	 oX2GZeBnGTlvTDZnQgsGzKmXHi6JCpk4zyz6cLrV0tPBKKlscQT/57LuGx75zO6wWAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=W6hfgiSterTllrlqR75N3MxPrkacsH1Ghz6QuCCxujs=;
	b=N20ym9H8OAL9QjDrZmGgJJJPjVlf4ig4vBwjH0I0mDe1LM5b0Fmts9Nxk4KfiOO4yazB
	 tZWmZ984t4hWGB3Et6UmgzfyMalWuMXhbQYfjYHuwcIvW24m6TAFBgLyLybXpPGvjs1Ul
	 2oLpygJ/azYGKeZWuqWRtIiTVExw1r/wRgb6RyTFlXoIkAgGYb/Px7Z85nNBXFDr6b56t
	 5p1Ujr1yrziOTi0eaXE9C0bKg4WPBA/vO9iXapXgdOwQfrkPao3mxr7q8Gn1v+Lgq1EgL
	 Z6OgprS/IzXbtfddgXNeYFuWFHqGAjRJ3llbZed4ePiq/yKtZK3qhpDuMLnVxuv0zRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="x1/WG976";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E1D606A683
	for <linux-staging@lists.linux.dev>; Fri,  1 Jan 2027 17:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9E1D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x1/WG976
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so63728905e9.2
        for <linux-staging@lists.linux.dev>; Fri, 01 Jan 2027 09:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825660; x=1799430460; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W6hfgiSterTllrlqR75N3MxPrkacsH1Ghz6QuCCxujs=;
        b=x1/WG976xUH+ptPq0qKW0fq6Z6T8dArHC/g2wUZtwugwRJR42NcANGwifN9WzmX+JD
         Oe1hXrAQp8KhlioWAM09r0CSHv94whFPDko3wkQgHiLPRRW5hD7NcpXAfZF6uzXzGzbx
         XQhEAxwe+g/gv8lhXH9LpIYCIW9A/ivVuyu+J3ia0dq0fvvlDciirZ/t7WQf+qnOgt2L
         pqTJa3MrM+eVRLri0XlhVwEzMILN/VawTP2M2+YL7oAYJM5zyu32oRTUDU2r22x5YdRD
         NiNHgTVsoYyQtu5u1wKj6YvhjI3Rid1Vqz26WNE1BbQpDfwc37iy/lz2CiziMW64LKo5
         KunQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825660; x=1799430460;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W6hfgiSterTllrlqR75N3MxPrkacsH1Ghz6QuCCxujs=;
        b=Wz2gqilJ3JjXhRcsa0FBTyzyd3Y0nUBFBHdJ2GGC5K6KnhJ9RJbRjd3MZf8moi245E
         DGNFP5kdE5KgQRfDSw8N74itiyetBriv2nqVZ/Z4OXDnrdn3DcdAwvQ49w0ZhA10ik2a
         v0VzvCncKJnuDs1YNvCfgM/maTWGocbwltlj7cfr17AhR5QjfJZJbLpgUky05am+brrj
         A5mKLBQ2mgh0LtnOr5Lo2hlwcrPtptk2RBlEhkbL7HTHMJmNoxCl1jZuMEyFERch7qGO
         UAvODkrZAaj5Ib66MhE0MmRNmTkpTNIhNeIbOa9JU1QICEnbqA900ZjOIXG85YYcOz1U
         +MVQ==
X-Forwarded-Encrypted: i=1; AL+hErGbUFJ1LJIHNUn5kHScRmasQ8adSrBuaFjKwhxRJ9Z2SttPPA6Be3eEd9r2kwoZo+dBMvEjKiVUQH/vqjOE@lists.linux.dev
X-Gm-Message-State: AB4q+uF/vO33DQc6sCebxTDZ9dKcsP2Up5cteJfIBbgtQZSRc9DuqdIL
	8VDdu8BzL3bw61zU+VaqkMOfSHvNULL4b7IIxGiQrWxZx3K1Hyv5/TiI
X-Gm-Gg: AZFdTZeOp1Tb29RlHCbud7+n+++HSlRj61mCs8J8ApsI50OLzC+2aWwCqQ76R7yC2tK
	ZgVm3YYXEPdcTXlaUhUdS3B6tpXz3SaMh8CUomjwd1GUOhTNhElgDcKFzRoAyZyNHHpspPBReXk
	A4t/r/BePOb0Nl1WOqNRB9iTD0fdCp2oYsywiV14akjTKWRL4f8PhWcsGpFPZEzE2Uqw83S3a/Q
	MzmfyyqJ0bmk0+uefunh9ezjXXHpfTAFgm95imwIlu51Dxy434JSOXOy0SwD9opVOhQPRwcNsS/
	BvscbRCRCWQVRSab7J7szvmpdvWbPn5na1zjugPyY18OCvDyFzZjVSoJep3+e7TIgxkNgoH3iQu
	3OC7xL3Wn3on0brp6NlCzckhxA62w8AEnjmND6LNq72KNi9H1PNEAxa5Zw5Lk0VDyFLKn/0w2ZZ
	aIbbYQk2UIM+S0KahqHIlv5Y5peMSNaf/rBHFO1Pk4sLJKE4YlpXp7DXAlzNxzYbJ0b72PYG53l
	36cM6qDnQLjrvqLyu4lKDFFcDMBrzbqu1A6I7zonzKTcD/i5QfUfvow+BvjFSS0HhfAeMDl8vhF
	Ap/nXtGBVLg+01bdjLaqjZKOAalvO2mAAU8h6yXox09Fr0x1FtD0OpR9pAIxi1tcGMoBlxou04b
	KQe+JM47Sai3byqyrEHA=
X-Received: by 2002:a05:600c:4ecd:b0:4bd:bb06:c608 with SMTP id 5b1f17b1804b1-4bdcf8b8dfemr545220195e9.27.1798825659936;
        Fri, 01 Jan 2027 09:47:39 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:39 -0800 (PST)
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
Subject: [PATCH 05/10] media: meson: vdec: vp9: handle show_existing_frame
Date: Fri,  1 Jan 2027 18:46:54 +0100
Message-ID: <20270101174659.883-6-sancelot88@gmail.com>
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

A header with show_existing_frame has no picture to decode: it shows a
frame that was decoded before, usually a hidden one. The driver only logs
it, then takes a new buffer and decodes into it with stale parameters. The
output is wrong, and so are the references of what follows.

Output the frame of the reference map instead, after the last decoded one,
and go to the next header. The references and the previous frame do not
change.

If the frame was already output, its buffer belongs to userspace and it is
not shown again. Drop the timestamp, so that the next pictures keep
theirs.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c  | 80 ++++++++++++++-----
 .../staging/media/meson/vdec/vdec_helpers.c   | 20 +++++
 .../staging/media/meson/vdec/vdec_helpers.h   |  7 ++
 3 files changed, 85 insertions(+), 22 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index 067c06fac..5dfd44e9e 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -1240,16 +1240,6 @@ static struct vp9_frame *codec_vp9_get_new_frame(struct amvdec_session *sess)
 	return new_frame;
 }
 
-static void codec_vp9_show_existing_frame(struct codec_vp9 *vp9)
-{
-	union rpm_param *param = &vp9->rpm_param;
-
-	if (!param->p.show_existing_frame)
-		return;
-
-	pr_debug("showing frame %u\n", param->p.frame_to_show_idx);
-}
-
 static bool codec_vp9_is_ref(struct codec_vp9 *vp9, struct vp9_frame *frame);
 
 static void codec_vp9_rm_noshow_frame(struct amvdec_session *sess)
@@ -1258,7 +1248,8 @@ static void codec_vp9_rm_noshow_frame(struct amvdec_session *sess)
 	struct vp9_frame *tmp, *n;
 
 	list_for_each_entry_safe(tmp, n, &vp9->ref_frames_list, list) {
-		if (tmp->show)
+		/* Userspace has the buffer if it was shown later on */
+		if (tmp->show || tmp->done)
 			continue;
 
 		/*
@@ -1295,15 +1286,13 @@ static void codec_vp9_process_frame(struct amvdec_session *sess)
 	if (!vp9->cur_frame)
 		return;
 
-	pr_debug("frame %d: type: %08X; show_exist: %u; show: %u, intra_only: %u\n",
-		 vp9->cur_frame->index,
-		 param->p.frame_type, param->p.show_existing_frame,
+	pr_debug("frame %d: type: %08X; show: %u, intra_only: %u\n",
+		 vp9->cur_frame->index, param->p.frame_type,
 		 param->p.show_frame, param->p.intra_only);
 
 	if (param->p.frame_type != KEY_FRAME)
 		codec_vp9_sync_ref(vp9);
 	codec_vp9_update_next_ref(vp9);
-	codec_vp9_show_existing_frame(vp9);
 
 	if (codec_hevc_use_mmu(core->platform->revision, sess->pixfmt_cap,
 			       vp9->is_10bit))
@@ -1452,21 +1441,34 @@ static bool codec_vp9_is_ref(struct codec_vp9 *vp9, struct vp9_frame *frame)
 	return false;
 }
 
+static void codec_vp9_frame_done(struct amvdec_session *sess,
+				 struct vp9_frame *frame)
+{
+	struct codec_vp9 *vp9 = sess->priv;
+
+	if (frame->done)
+		return;
+
+	pr_debug("Doning %u\n", frame->index);
+	amvdec_dst_buf_done(sess, frame->vbuf, V4L2_FIELD_NONE);
+	frame->done = 1;
+	vp9->frames_num--;
+}
+
 static void codec_vp9_show_frame(struct amvdec_session *sess)
 {
 	struct codec_vp9 *vp9 = sess->priv;
 	struct vp9_frame *tmp, *n;
 
 	list_for_each_entry_safe(tmp, n, &vp9->ref_frames_list, list) {
-		if (!tmp->show || tmp == vp9->cur_frame)
+		if (tmp == vp9->cur_frame)
 			continue;
 
-		if (!tmp->done) {
-			pr_debug("Doning %u\n", tmp->index);
-			amvdec_dst_buf_done(sess, tmp->vbuf, V4L2_FIELD_NONE);
-			tmp->done = 1;
-			vp9->frames_num--;
-		}
+		if (tmp->show)
+			codec_vp9_frame_done(sess, tmp);
+
+		if (!tmp->done)
+			continue;
 
 		if (codec_vp9_is_ref(vp9, tmp) || tmp == vp9->prev_frame)
 			continue;
@@ -1477,6 +1479,35 @@ static void codec_vp9_show_frame(struct amvdec_session *sess)
 	}
 }
 
+/*
+ * Nothing to decode: output a frame that was hidden so far. The references and
+ * the previous frame stay the same for the next frame.
+ */
+static void codec_vp9_show_existing_frame(struct amvdec_session *sess)
+{
+	struct codec_vp9 *vp9 = sess->priv;
+	union rpm_param *param = &vp9->rpm_param;
+	int idx = vp9->ref_frame_map[param->p.frame_to_show_idx & 0x7];
+	struct vp9_frame *tmp, *frame;
+
+	/* The last decoded frame is complete, and comes first */
+	list_for_each_entry(tmp, &vp9->ref_frames_list, list)
+		if (tmp->show)
+			codec_vp9_frame_done(sess, tmp);
+
+	frame = codec_vp9_get_frame_by_idx(vp9, idx);
+	if (frame && !frame->done) {
+		codec_vp9_frame_done(sess, frame);
+	} else {
+		/* Missing, or already given to userspace: one output less */
+		dev_dbg(sess->core->dev, "Can't show frame %d\n", idx);
+		amvdec_drop_ts(sess);
+	}
+
+	/* Go to the next frame */
+	amvdec_write_dos(sess->core, VP9_DEC_STATUS_REG, VP9_10B_DECODE_SLICE);
+}
+
 static void vp9_tree_merge_probs(unsigned int *prev_prob,
 				 unsigned int *cur_prob,
 				 int coef_node_start, int tree_left,
@@ -2167,6 +2198,11 @@ static irqreturn_t codec_vp9_threaded_isr(struct amvdec_session *sess)
 	codec_vp9_update_ref(vp9);
 
 	codec_vp9_fetch_rpm(sess);
+	if (vp9->rpm_param.p.show_existing_frame) {
+		codec_vp9_show_existing_frame(sess);
+		goto unlock;
+	}
+
 	if (codec_vp9_process_rpm(vp9)) {
 		vp9->resume_now = false;
 		WRITE_ONCE(vp9->src_change_task, current);
diff --git a/drivers/staging/media/meson/vdec/vdec_helpers.c b/drivers/staging/media/meson/vdec/vdec_helpers.c
index f02c21d5a..633d04f62 100644
--- a/drivers/staging/media/meson/vdec/vdec_helpers.c
+++ b/drivers/staging/media/meson/vdec/vdec_helpers.c
@@ -270,6 +270,26 @@ void amvdec_remove_ts(struct amvdec_session *sess, u64 ts)
 }
 EXPORT_SYMBOL_GPL(amvdec_remove_ts);
 
+void amvdec_drop_ts(struct amvdec_session *sess)
+{
+	struct amvdec_timestamp *tmp;
+	unsigned long flags;
+
+	spin_lock_irqsave(&sess->ts_spinlock, flags);
+	tmp = list_first_entry_or_null(&sess->timestamps,
+				       struct amvdec_timestamp, list);
+	if (tmp)
+		list_del(&tmp->list);
+	spin_unlock_irqrestore(&sess->ts_spinlock, flags);
+
+	if (!tmp)
+		return;
+
+	kfree(tmp);
+	atomic_dec(&sess->esparser_queued_bufs);
+}
+EXPORT_SYMBOL_GPL(amvdec_drop_ts);
+
 static void dst_buf_done(struct amvdec_session *sess,
 			 struct vb2_v4l2_buffer *vbuf,
 			 u32 field, u64 timestamp,
diff --git a/drivers/staging/media/meson/vdec/vdec_helpers.h b/drivers/staging/media/meson/vdec/vdec_helpers.h
index 4bf3e61d0..8f53c11dc 100644
--- a/drivers/staging/media/meson/vdec/vdec_helpers.h
+++ b/drivers/staging/media/meson/vdec/vdec_helpers.h
@@ -60,6 +60,13 @@ int amvdec_add_ts(struct amvdec_session *sess, u64 ts,
 		  struct v4l2_timecode tc, u32 offset, u32 flags);
 void amvdec_remove_ts(struct amvdec_session *sess, u64 ts);
 
+/**
+ * amvdec_drop_ts() - Forget the oldest timestamp, no picture comes out for it
+ *
+ * @sess: current session
+ */
+void amvdec_drop_ts(struct amvdec_session *sess);
+
 /**
  * amvdec_set_par_from_dar() - Set Pixel Aspect Ratio from Display Aspect Ratio
  *
-- 
2.43.0

