Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825667;
	b=A6gbaTuHJ31mTsREGysKMocrVu8+bj6KXgC9HFrYHtv2BbxocExofwKrgOBDeFwFAk+2
	 7CKqbmJqB5QGWRIT1K8Bwf3Hdnv+E1+uRMAwvD8+/8hGD0bsGwOefJXde4CPa9/9DeESX
	 4GMXUffXlml20DNkmUcqGCKL0Njl8kBI1NmJgveJ4la30aFpXCh70gN4cZ0V/WMC6IWyo
	 cvCDBFWJ4IMkoVvVcshTm+dAscbFy4dGZ+KsYiOUZpv4DKb07aUQtqGwMp9sduKeD34Bi
	 yVSs9ZsSa5pPcEDEmn5Ge/VPsLVGdzefLqu/KCb5AA6A958VLKpsSzjMIqA+sSPac7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=oFpZLZwUMvAWBykU3dIlDrnrjdxSZZli8TdAIKFexf4=;
	b=fSGLshxt3qt9CIVIcFybowg62AXXsZ7epr7sdgR5k+cg30VzkXzU6f+U9a4bSrEMfY0p
	 f8DSjVNAQ9h83CYldo9tYZ7V+w63HWh/UMOTabrBS49iMMJFk9aVAdRs0ts/M08QIkZ39
	 Kk5Wdiq/84kMp12ZfjAoTCWunTUTLjDdaqa+QbqoEyNPFPzONgaqLQ5g1fyX5SsnjRaoc
	 1+0C0PAF2UpR73QpmQWA9ioMrrCldfoyv+sduYpIkd8fe7HZ1r9TAieWILkHF+vJ+CEr+
	 7g7iw3z2h5iVCzh+PIfwITs98MT71X+bwsbQO2dxFsbt80MFR3qLh36vQR5Ri30UJrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDPzpksn;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77636606A695
	for <linux-staging@lists.linux.dev>; Fri,  1 Jan 2027 17:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77636606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDPzpksn
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so58888655e9.3
        for <linux-staging@lists.linux.dev>; Fri, 01 Jan 2027 09:47:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825666; x=1799430466; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oFpZLZwUMvAWBykU3dIlDrnrjdxSZZli8TdAIKFexf4=;
        b=DDPzpksnq8JmPoi3FmkkBhlQwPlk+LqdhjLW27HEbsRDR1Yyc+2QE0+Mncdv3u99LD
         0SpsHxH4SmTA7R2NvwVz91Py2GpY8mzBFTHTnrBvqwweNaUy+zsDetKX3vnKZBawNeBP
         v0iLTJNkQ68MhXDGQbbHCShgKM/uNxzVi+ZtJKAWUK4n7m8Pdz/b5JkMj1rJZabSI9cj
         Lq08bjF2VhkdUlng/RuKebDfbLSZA3gviu0MwFer/JP0y+1uPtdBq7pgSV/jnRuwBC0C
         BsmbEMPcwED9hM9LGKS9AKkP49MswbyA3rqO72C4SQC7/ygg1XptI2vnwG1Gx3mhXft/
         SDCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825666; x=1799430466;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oFpZLZwUMvAWBykU3dIlDrnrjdxSZZli8TdAIKFexf4=;
        b=ex/HtFqf8K/5smdrAc3F1KVSoByy7zm6/oaedW6oTVBUkrfNKXOTAw2RmP8wQJjvy/
         ue1qGRcBEAWu2OI7bqrxvFNdbIahPcnGmaoAK+PVlJdHfHnvkaLfCoKRAmT/csAiruuV
         zRBSfV2RzAfNliTIO4wgvmn4puiQDj7ShLkLnzokd0YJRA8Tw5Wt5YqbcUf7hppmYUqG
         m3J4ysBl9mi1ifEc75z5/zh8MGeMeaTLXMAWpvJut2nzN33Rr6nnZS8HYKW/WOn9EEk9
         3YSBmXwFmHp4gmwUGIIqnGZdgWkvUVzZmD6YsnVucgOFig+LPsWs7ikrw40Eb2SrntnM
         jwGQ==
X-Forwarded-Encrypted: i=1; AL+hErHMf06VVFH6xzbhhQX9og5nmCQxZ9UmfOA4vuuN9Xy8I1eL+RiAlmRM0dcXzJ3IH8OcIO4GSgiDTWX0hQ/9@lists.linux.dev
X-Gm-Message-State: AB4q+uGdRHYokKZGim3vabfN6WWR2HJuoBZQk3pEhJFw5aMXasIYLJy7
	b13V3AWncqf6s7Hl+Sg4BD2LVzZHM8BcuuyXSWZqKpw8pG5qbOz2wFDFdHoAPVbSIZU=
X-Gm-Gg: AZFdTZf2u4rCo3Xcyu1yKS0Ro8jyA5+aseaqDsiuX5PmwCm/KBFFk4Ura0vt870/9sR
	UEbfbfzNTEsWQjTV3i8T7ohTIi7eDXznoGt2WAcU5U4dfLDlAlk15oSNOVHTsIOjiVKgUKcjP4g
	MAJ0/8ljKn9TtsIMw8LC10DOO3cUaeB5XkI/SwWq/g7oCWPqtvvO3bPu5HpX6H70AYQtwyuL1+Y
	gAYt0yRh8p6UX134OEQ8NMGuBVFMBTj9bQCRIynDOUEuBobH8iP6Qj+bCttEqrycGmSlESrUzGG
	W+1t3J+S/Ey0mMTO2vWfFVAYnPXC0rJInWsDlVROJetIb4CpTf04nK8dEdqJ3rzfWSM/ZMFbqko
	A2HcHSp/8KTuItwmjrJD8n9WKq5EsI4xES8/2UpEyYYzqBv6UlSgOT04eY6utI7JqzrbGZfz0jE
	GL5m+w8qsaaVGFEfYiD/1/5jOH9tF8IqHMzbgFVp4mwSWDGQA4KAW0reW3xonQ0lb8BSUJhOLpc
	V93oP+eH733NANrL5dNQinmt0gNvn7GNP6R8rjiQoPZmBB3VoPoZ6Cjxgrn6EpjrFjMKCq14SS0
	my2Udm7fQRhFG7EsceAI13cB4fEJEjd595IPit/b1XYMPcHget8EEQixUC7SBv5DJpL8yVgcodp
	ZvWrqY6ntcvYpfgdMPmk=
X-Received: by 2002:a05:600c:83c4:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bdcf8a0addmr477189585e9.18.1798825665851;
        Fri, 01 Jan 2027 09:47:45 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:45 -0800 (PST)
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
Subject: [PATCH 08/10] media: meson: vdec: vp9: wait for a key frame
Date: Fri,  1 Jan 2027 18:46:57 +0100
Message-ID: <20270101174659.883-9-sancelot88@gmail.com>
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

When the stream starts on another frame, as after two quick seeks, its
references do not exist. It is decoded anyway ("couldn't find VP9 ref -1")
and playback often freezes.

Discard everything up to the first key frame. The value that tells the
firmware to skip a frame comes from the Amlogic vendor driver, where it is
VP9_10B_DISCARD_NAL too.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c | 31 ++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index d1028ce6b..e49b259d1 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -16,6 +16,7 @@
 /* HEVC reg mapping */
 #define VP9_DEC_STATUS_REG	HEVC_ASSIST_SCRATCH_0
 	#define VP9_10B_DECODE_SLICE	5
+	#define VP9_10B_DISCARD_NAL	6
 	#define VP9_HEAD_PARSER_DONE	0xf0
 #define VP9_RPM_BUFFER		HEVC_ASSIST_SCRATCH_1
 #define VP9_SHORT_TERM_RPS	HEVC_ASSIST_SCRATCH_2
@@ -445,6 +446,9 @@ struct codec_vp9 {
 	/* The decoder is paused until a CAPTURE buffer is free */
 	bool wait_buf;
 
+	/* A key frame was found: the references are valid */
+	bool has_keyframe;
+
 	/* Common part with the HEVC decoder */
 	struct codec_hevc_common common;
 
@@ -2148,6 +2152,27 @@ static void adapt_coef_probs(int prev_kf, int cur_kf, int pre_fc,
 	}
 }
 
+static bool codec_vp9_is_keyframe(struct codec_vp9 *vp9)
+{
+	union rpm_param *param = &vp9->rpm_param;
+
+	return !param->p.show_existing_frame &&
+	       param->p.frame_type == KEY_FRAME;
+}
+
+/* The stream starts on a frame that lacks its references, as after a seek */
+static void codec_vp9_discard_frame(struct amvdec_session *sess)
+{
+	struct codec_vp9 *vp9 = sess->priv;
+	union rpm_param *param = &vp9->rpm_param;
+
+	/* Hidden frames have no timestamp of their own */
+	if (param->p.show_existing_frame || param->p.show_frame)
+		amvdec_drop_ts(sess);
+
+	amvdec_write_dos(sess->core, VP9_DEC_STATUS_REG, VP9_10B_DISCARD_NAL);
+}
+
 static irqreturn_t codec_vp9_threaded_isr(struct amvdec_session *sess)
 {
 	struct amvdec_core *core = sess->core;
@@ -2202,6 +2227,12 @@ static irqreturn_t codec_vp9_threaded_isr(struct amvdec_session *sess)
 	codec_vp9_update_ref(vp9);
 
 	codec_vp9_fetch_rpm(sess);
+	if (!vp9->has_keyframe && !codec_vp9_is_keyframe(vp9)) {
+		codec_vp9_discard_frame(sess);
+		goto unlock;
+	}
+	vp9->has_keyframe = true;
+
 	if (vp9->rpm_param.p.show_existing_frame) {
 		codec_vp9_show_existing_frame(sess);
 		goto unlock;
-- 
2.43.0

