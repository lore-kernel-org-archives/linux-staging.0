Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825664;
	b=q6ri2zRUPj3GERdfD89m3qkZTQjoBYQ3mOtsivdPZbsrIlq1YiP42jZCLCTDNgAg9u2Q
	 efAOIDYz0dnGxuoRu17EvYH7vJbvHpkm9S771+EuedszjNuuxyccMdwW9fnTW70VN1yVx
	 khHboEbnQ+9rMmRMOJ4w0dGFKi6fwnmrimJUbmXbFH6xohjwj4UglEePjHw7OB9xn49JU
	 IECjfufsEBb9rR8MgtZOuIH8xhx6zEG7XOwjZQ9Udhfrzm4amfy2CMk8N3kIwL/BY+klr
	 0mW8mlvx7qzwZpb7z33a5heaEiZqoox4PoCZj7jbClF8+pHk9vzqpzSCtmSU0CZvDvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1QAn7ES5FSlQp68SGfRkbuU5FqhKQ/cVgaP95H3E+XI=;
	b=HVXJQfhNGqo/dHQOp4XK5R7LFYvseWgUlFW2Nh/UUloG18kFqXsAFR04c2b3OCkF1443
	 3+YBD245tbPqjn4AYvG/Gb+3r3TVnT4eUEfB/Z1pg+p3nEOQBM6ffUnrUmyU9aWk3gaDo
	 o5aTwl4wQz1OSdgLSXYHVu0SiyDZeBpwDioyUWyboq2Ob5n/UWWEnFLbmlBuEA4HnkSdt
	 8JI5qq6xm1hG2VwT2sjd0MXgYhM7e/cYGdEeprc+a0xIeL5fKhKLdSW4DLkDA2OUefkFK
	 YUWszLdqkb5nVVQ+WT7GEkJVH40P29yLnpon6+M91wBZ8km+/LsFitqwDFcLJyOViDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pjW71k7P;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9F1606A689
	for <linux-staging@lists.linux.dev>; Fri,  1 Jan 2027 17:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE9F1606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pjW71k7P
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso3175165f8f.1
        for <linux-staging@lists.linux.dev>; Fri, 01 Jan 2027 09:47:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825662; x=1799430462; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1QAn7ES5FSlQp68SGfRkbuU5FqhKQ/cVgaP95H3E+XI=;
        b=pjW71k7Pb7/d3sIo0SsRXQ1sG70Bd4TgQyzPdvJ1CMyv0COr7dcxDYpLFDstOKyOC+
         hfulXg2wEl9IprgsRqp/cTEW9NeW84nJabpw4DZPNxa0hR4tBaBG5fGUZjtd4YHBUH1b
         A/h/91QQi2SJzG6crI6VeGSk7Mm9rStZJlM0RqfuLqmNsClx9/u/pCuXZMA175qsqRcq
         iUzojTj0RuxOzUBQ4q8fpJfwdMJD3aB7XjqyLAtl+Pw659q78aFuYUrsttqtQozzKpe6
         /wOI8wYJk28VaO7eNhblGB2VJokJL5DCvLV3USozP8+M9b1MiWBGN4Hd51iM9uaywvSk
         OUGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825662; x=1799430462;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1QAn7ES5FSlQp68SGfRkbuU5FqhKQ/cVgaP95H3E+XI=;
        b=wlHWDXDMB/8mqs41AUwy3KO04MQmZvkfsNLa8Tvq4i0yGn6ZA7e3ryyYbteLekXcUe
         DbVqIKq5RstEwVdDnjDpfxFLcmmX9ldd8mAQ52fAQCHHgo/p14F/KdTvTFKk77DJtdOB
         XZnpH4n4hzEkzphgeyKqvkWef2QK7M0UJ8QHkApIKZY6gcV2+nH/f/rw/NQzQwiyxwc3
         4NAS5JapY1zul58ZKZa8YWUxNYwN7+/WDMEcjp9mbrHMlIFgtA69HtVL2M8783pyYoIX
         pOZzJ2melh0eQx+XL6ui86lPeAi0jhvbiqBDj4CcaTpAJnyOEfuTA7dfj+1rUZ82aZgb
         fscw==
X-Forwarded-Encrypted: i=1; AL+hErF7TZjeLafgkVm74BP8tKQ8e5iFRo+KFUTBiUW7xOF4JtGQ6dbPkMC9xRoVQOUPx2YpW5zxYijT14iFh52l@lists.linux.dev
X-Gm-Message-State: AB4q+uEWHRbReNZ2PPVfx43BkRVJoOPmPmpLMt4ArjI8oXmDZAXmdpQe
	lfVvWsB/8fg6YWEoTOe066VwQAGFP1gYKLed20IyaNkgKmbB4zBNoaA9
X-Gm-Gg: AZFdTZcragxgoa66niInURGWaiskEuwFSqj5QGSuFvaBR8SldWX02YMViCfbK0eB6/t
	eU0tQ1Uo0Gjbm6L1Yjem9BraVAmpGJQL7T+wCYve83rKkqUZqy7cQTWGv6EDGugnwI/uWANx7P4
	kau8sRb5gW8NJAqS+CVi+O57oNSmSkzWcI/vd5vbKnAd0ZPwDmU7sfgGnBJazlIVJ8Gk1qVmpah
	830i9RuIYGOfI5K4OFQziFiEG2ptBbbRpEnemmH7mlTKLCOgQ6cM7O7rpWuPsHTjV5t6s6FXxKX
	pmHe4fbLkIL05mbjzBJNOTdQTcWiyo/ncjmZyxL3g4HWqtwEd/n80crtrKGWe4wkTOfgKQAbCM5
	twKNM7wolvrrffQx2a6/GqXQnzpmPdnV+Vhs7ZCUFP/1WhvUzjs6OxMDIF4g2/qm6oNZplhX1ZX
	ZSZgvT+dr/n8H8p40mY7l6CFU/82SMK67TxdALR/4Z0P8cL3U/GAqjIZSIh8h0w34yUV4UhZyov
	mCFAe0hLq4ui/KKNz3Dpr9zwNBL1thNTLefWOagN6zui+VovpkzV25lDygj316rk4itpiS1/94T
	QrGZ46r68OoaAf6fKtbV9oduozdz0eNTIwHRYfBISML/sgY7ZCwtkxgDpdjKKl/J37uS029P0R0
	63snBam/AEFr019vEy6U=
X-Received: by 2002:a05:600d:1c:b0:4bd:bed9:22ab with SMTP id 5b1f17b1804b1-4bdcf85bce6mr397382025e9.1.1798825662071;
        Fri, 01 Jan 2027 09:47:42 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:41 -0800 (PST)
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
Subject: [PATCH 06/10] media: meson: vdec: vp9: do not loop over the buffers in use
Date: Fri,  1 Jan 2027 18:46:55 +0100
Message-ID: <20270101174659.883-7-sancelot88@gmail.com>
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

Userspace may queue a buffer that is still a reference. When two or more
of them are queued and no other, codec_vp9_get_new_frame() swaps them
forever, in the IRQ thread. This was found by reading the code.

Look for an unused buffer once instead.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c | 25 +++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index 5dfd44e9e..33f2a65af 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -1201,31 +1201,28 @@ static struct vp9_frame *codec_vp9_get_new_frame(struct amvdec_session *sess)
 {
 	struct codec_vp9 *vp9 = sess->priv;
 	union rpm_param *param = &vp9->rpm_param;
-	struct vb2_v4l2_buffer *vbuf;
+	struct vb2_v4l2_buffer *vbuf = NULL;
+	struct v4l2_m2m_buffer *buf, *n;
 	struct vp9_frame *new_frame;
 
 	new_frame = kzalloc_obj(*new_frame);
 	if (!new_frame)
 		return NULL;
 
-	vbuf = v4l2_m2m_dst_buf_remove(sess->m2m_ctx);
+	/* Userspace also queues buffers that are still used as references */
+	v4l2_m2m_for_each_dst_buf_safe(sess->m2m_ctx, buf, n) {
+		if (!codec_vp9_get_frame_by_idx(vp9, buf->vb.vb2_buf.index)) {
+			vbuf = &buf->vb;
+			break;
+		}
+	}
+
 	if (!vbuf) {
 		dev_err(sess->core->dev, "No dst buffer available\n");
 		kfree(new_frame);
 		return NULL;
 	}
-
-	while (codec_vp9_get_frame_by_idx(vp9, vbuf->vb2_buf.index)) {
-		struct vb2_v4l2_buffer *old_vbuf = vbuf;
-
-		vbuf = v4l2_m2m_dst_buf_remove(sess->m2m_ctx);
-		v4l2_m2m_buf_queue(sess->m2m_ctx, old_vbuf);
-		if (!vbuf) {
-			dev_err(sess->core->dev, "No dst buffer available\n");
-			kfree(new_frame);
-			return NULL;
-		}
-	}
+	v4l2_m2m_dst_buf_remove_by_buf(sess->m2m_ctx, vbuf);
 
 	new_frame->vbuf = vbuf;
 	new_frame->index = vbuf->vb2_buf.index;
-- 
2.43.0

