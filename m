Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825669;
	b=IELi7xlmOz7wFrGLo778TxAjHe/E0EFTxfdhtQtu6KgAxlvZU4rZS4mDnSBxGeyiW+N8
	 DEDP6UeH51SgQrtiTlAnYESu3uHaKiovOC6d3al94++sklWUumia2c0AQNSKM4N4NNfJk
	 GE345FARXD4WG4zSWN/CqYpD89qBKOkv67oLqi4uSd8guJhy43nmC+nn4UuwYnKlNWAnq
	 2jZUD5z979ufFNbstwDvceUIWN/qGKnl7eWcqfLVgmC691JwaLlrnDwKGkxipWhqKHUfm
	 t2AxbvotQWnjSRik1rga8WE+mXHyMf5BTpMPqdBiMc02N852pRzwFJ8YqdDXpAkTHrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=co4nmyPAfdPHMysXccKwfv2jauUc/sMTW8OF4R1CbKk=;
	b=p+F6vnrPyekQptgQRMVwruPxYkIq/2fxsb0FZ+DzsC09Ev5GJ2B0hNg/jXSm6BWESxg9
	 THjbcALJPpQls7/j4eRng6bfEbDSpSqCTFrYrdIXD/MKXWcNQt87Hh2E5K3+paCoX4Xsg
	 fUp/jDHRNfKw1ULI2GH2aSpDMhw/q1/9WhKhPgS505B5oXeFlkijQyZ4I4BJKtgrZV3lM
	 KKDQQJAzFjb3/LSAT+kozT4tpeedinHH2EnrXJGGNWhxINtsvjbZBYTHSHJJNmHxaJEJD
	 7aOhUGz2737+P0kgNAeTkBc4PeBbqeIjHu9it0C/+CLUVhIvbwROr3h76KpLOhq49Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y3hGD4Ht;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F6C9606A6AB
	for <linux-staging@lists.linux.dev>; Fri,  1 Jan 2027 17:47:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F6C9606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y3hGD4Ht
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so30053745e9.2
        for <linux-staging@lists.linux.dev>; Fri, 01 Jan 2027 09:47:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825668; x=1799430468; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=co4nmyPAfdPHMysXccKwfv2jauUc/sMTW8OF4R1CbKk=;
        b=Y3hGD4Ht2FoH1hRSkAb79+BTqUwT9UnqqGoflsJcFInnlRnB4se4kMRxngjNzV2aua
         kADPj8iqkYdbOBEWNhRqQe+q87kzq2T493TFy6W8EDD6o5fjXEv+BYwZJBIZiNrKki5I
         /klZeaJaSzO9BezOBvg668cT3vkgFpjOGU1AUNLFSqQrrj/wLmleeU0wmKKlvdtC4/H2
         ZZF/dYdrHgBEJUI+Tb7d/7EJVOxoIlQfMaqv/qwselUdfAT31NsDcxjxFhXcBdm3xAjn
         zfpeEorB+sn+j2zesiAceSFQnTiShixEn6ExZyYUcIaHTxOPlRs0c9s+ruitwxjyQUbi
         oNUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825668; x=1799430468;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=co4nmyPAfdPHMysXccKwfv2jauUc/sMTW8OF4R1CbKk=;
        b=cKLHcmYL2c24Zay7s6WYHvAm0oLhHdZbp8w2fE+6BgkdP/u471XKwKpCBFTjNhJ3KT
         UuF6nVy5nsfmZjsSDUmDUt5+7Zqv8UAIxLEv9sw9xVEmEbdbWRAwe7w48RIQfNg+96jL
         Vbd0yZndzqsr2/QOs+BYdVINkYZg7rz4PWrMirFnTAXSFJDvolEiKkvPJyxjsDyG6Ona
         aV3clakN/qymA5sBWTm0PPpSIXuI7t2PKLnM9WGoISvJxOA3m6s4I+D+f0L5i9xvORiK
         Xt1kHns4b7nBnYqpmfhdQnJiI/XwrW3nwT9WOKyHCLyMYgmZyinqTdrhwKdMtoLtXvtc
         T3FQ==
X-Forwarded-Encrypted: i=1; AL+hErEJeew2r8rHSrPKT0GU/48vX+EodT/EFUVbbrO9Hd3MhmnvJlKu44DkFMOlQb365lflnLB5mOFTdMN8skKv@lists.linux.dev
X-Gm-Message-State: AB4q+uE5ExSwsqXslfSDpTmYKMyL1MHTBzwKQnN2jPmf1FptM6qt3W4+
	6FEO8RUFKy5UxlHwHMiPFaYsk2hXNim0A3rPM9OZ+Sbf6PMRbIXfSk3C
X-Gm-Gg: AZFdTZdwr0D5uFqwuaYuxD7RxANRqQznXYETPPy7hjpZoJnNOtAAFEXx7CdrhlyY1KF
	KHiUpI1wePa6oeu8eCGkcIr55ExARV860bC2q0SkptqTJ+Kf3m3WBXtqpkPtYBhYghBbZrwY3jw
	4+ElW1grFWR6mkYpg/a9uTY6CQpyNdy1u5Kes69rf9RgmKaqxJJeipHRfqvn12/vAufAoJLv2ks
	j84p/v69S2ubfE+U5XHCj7Kdj/F7GvfJSUI4106yBEcnPRsJEsgB3vIIdw5tLSkOFCFfNARhUgB
	jLaYdj1XYqEfh1XmrdhC9/rb2O1o5xrOHRTl38dEoC5aX5NJ9FBnRjYeWY8/9gJVaAY1XSWZiuu
	mQ1IpWDoe27xPocOdh24pi+0JXNiUGSatIXI6lfTUqZ/Akpn3ryIEJyKca74L/Xsr3Pg6XzyC6f
	coiFAbB5lm7piMgYk85eIpm49SCfmjZjgef+BihSI8tnqm2/fDNDUNdJL5lkTzi+sU704Hw0082
	VS5u3KsCtMIogZuDGQ4szFcPIw9DO8fUoXEsVLxGuovtAq1lCBVMuU7X/1eLdkH1gl9sodI+251
	G8BSXvAJGTNn5GeDaFDkaFhIFmTeL2f6UKXhya+g7vCFdpArT84IqW7ykAxgex2NmTYy+Ks+9WX
	9H3JSr5TpAlxn7eHsL6w=
X-Received: by 2002:a05:600c:45c3:b0:4bd:ab80:92f5 with SMTP id 5b1f17b1804b1-4bdcf8aa30bmr489715925e9.15.1798825667760;
        Fri, 01 Jan 2027 09:47:47 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:47 -0800 (PST)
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
Subject: [PATCH 09/10] media: meson: vdec: vp9: decode the last picture completely
Date: Fri,  1 Jan 2027 18:46:58 +0100
Message-ID: <20270101174659.883-10-sancelot88@gmail.com>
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

V4L2_DEC_CMD_STOP waits for the decoder to be idle, then returns the last
picture. But the end of its data is still in the input FIFO of the
decoder, as nothing comes after it: the picture is returned partly
decoded.

Send 4 KiB of zeros before the drain. The end of stream sequence was only
used by codecs without a drain op. VP9 now needs both.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c | 10 ++++++++++
 drivers/staging/media/meson/vdec/vdec.c      | 12 +++++++-----
 drivers/staging/media/meson/vdec/vdec.h      |  2 +-
 3 files changed, 18 insertions(+), 6 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index e49b259d1..908de0e04 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -698,6 +698,15 @@ static void codec_vp9_flush_output(struct amvdec_session *sess)
 	mutex_unlock(&vp9->lock);
 }
 
+/* VP9 has no end of stream code: only push the last picture through the FIFO */
+static const u8 *codec_vp9_eos_sequence(u32 *len)
+{
+	static const u8 eos_sequence[SZ_4K];
+
+	*len = ARRAY_SIZE(eos_sequence);
+	return eos_sequence;
+}
+
 static u32 codec_vp9_num_pending_bufs(struct amvdec_session *sess)
 {
 	struct codec_vp9 *vp9 = sess->priv;
@@ -2291,6 +2300,7 @@ struct amvdec_codec_ops codec_vp9_ops = {
 	.threaded_isr = codec_vp9_threaded_isr,
 	.num_pending_bufs = codec_vp9_num_pending_bufs,
 	.drain = codec_vp9_flush_output,
+	.eos_sequence = codec_vp9_eos_sequence,
 	.resume = codec_vp9_resume,
 	.dst_buf_queued = codec_vp9_dst_buf_queued,
 };
diff --git a/drivers/staging/media/meson/vdec/vdec.c b/drivers/staging/media/meson/vdec/vdec.c
index 7c7c8331b..fd4c9769a 100644
--- a/drivers/staging/media/meson/vdec/vdec.c
+++ b/drivers/staging/media/meson/vdec/vdec.c
@@ -751,17 +751,19 @@ vdec_decoder_cmd(struct file *file, void *fh, struct v4l2_decoder_cmd *cmd)
 
 	v4l2_m2m_mark_stopped(sess->m2m_ctx);
 
-	if (codec_ops->drain) {
-		vdec_wait_inactive(sess);
-		codec_ops->drain(sess);
-	} else if (codec_ops->eos_sequence) {
+	if (codec_ops->eos_sequence) {
 		u32 len;
 		const u8 *data = codec_ops->eos_sequence(&len);
 
 		esparser_queue_eos(sess->core, data, len);
-		vdec_wait_inactive(sess);
 	}
 
+	if (codec_ops->drain || codec_ops->eos_sequence)
+		vdec_wait_inactive(sess);
+
+	if (codec_ops->drain)
+		codec_ops->drain(sess);
+
 	return ret;
 }
 
diff --git a/drivers/staging/media/meson/vdec/vdec.h b/drivers/staging/media/meson/vdec/vdec.h
index 978c5d212..d692da9ec 100644
--- a/drivers/staging/media/meson/vdec/vdec.h
+++ b/drivers/staging/media/meson/vdec/vdec.h
@@ -124,7 +124,7 @@ struct amvdec_ops {
  * @resume: optional call to resume after a resolution change
  * @dst_buf_queued: optional call to go on if the decoder lacked a dst buffer
  * @eos_sequence: optional call to get an end sequence to send to esparser
- *		  for flush. Mutually exclusive with @drain.
+ *		  for flush. Sent before @drain is called.
  * @isr: mandatory call when the ISR triggers
  * @threaded_isr: mandatory call for the threaded ISR
  */
-- 
2.43.0

