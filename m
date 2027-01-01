Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810574;
	b=mACUg2lVRbyguSTJnpU3V/jBCqRathNf4PttCWHCD5ZZCj46c7nBZvtW7Y+pfccgvQl8
	 ozmxgA0Q17dYnFzGFf6rn0tbOHglSioaBAjmQGxHfxufkFWbmOWA3TDickgq0W9a24FgK
	 7JYQBaCTmzIgOapRFgUV0Zk7y/oAWzAaoGjZA2V12dhOVqE1dQ9+ywomGI8wfBz8tNZgc
	 8w5dj4fJEPJkm60o/b2VlbuR6BOvqutXKNWGPqLMGEEJVMOQQPMB8iDelqSMKAf84hZL/
	 Mzdt3trOSwCLf736MU2yhrg/obhu3ExlIbGbkdqWMEaEN5ESHJinCE4DfUYyFdv76aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uzWWiE9e8Jv5LvdUtq38cTwk83IqI1wOTLj59JOq3kg=;
	b=sfVWTeiJLKiJEAg0z+rIWHRRqeTEM55fa851IZPYsqDVPdwTWGT5qL4s9Y+duQf2dSZi
	 cCG0jAIAhGFSZuc2DrfFsG2fUtBJc2m4gTnWJEIPuGQgRrxUiz1mqrOKXE+fcJcOVR+Kv
	 k+mkyXgsNeafgE/m5aLJZCN5LvMC+EAI5iaW9ubV+sUYsVUGMWgWDVnuL/s3TpCp+qV3P
	 em3MDzrMiAl+Wvpim9dGvx8jLicLy9wSV35n1cAQeyKVW//3qxZjVTWfbRZSQ6RA96dVt
	 Dl3SIIe305M6a++wyoEW5bxZbp5ytifrCpd0X8sriKVJXdza5veQokBoWxzWkjmI4/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZjXj/aAG";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6375D606A683
	for <linux-staging@lists.linux.dev>; Fri,  1 Jan 2027 13:36:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6375D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZjXj/aAG
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso66381135e9.1
        for <linux-staging@lists.linux.dev>; Fri, 01 Jan 2027 05:36:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810573; x=1799415373; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uzWWiE9e8Jv5LvdUtq38cTwk83IqI1wOTLj59JOq3kg=;
        b=ZjXj/aAGw+SC5MrVm7pY5/8qL533vg6Uhq4ZAgNsihWQgK3PXImHqQQnYgFLwiPBGi
         oGzBx5j/rX51T5vRUVfSOA2U37SSIn0PiqIr0ZDBseq0DQ8KlwzaPBOBda/un1Y9DpzM
         P70zVRfhT0eZ1FomQLpnVO5hFVJrGnKP0xHMJsu4Cw3FV9KbI5+r5mZhk619vOUmmNvF
         Ny2f7E+NLnV34en/vIHucHj37+pr8f4of+5ZdXfAYWlvdFQqOFXVnfmstpGrBPC3LLpF
         e8xMTkqJM86SNeqa96XCblK6f+nivCDB8rIcIEy7alhCzIdjPl1eL8MsWWpz0N94eXCg
         uTKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810573; x=1799415373;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uzWWiE9e8Jv5LvdUtq38cTwk83IqI1wOTLj59JOq3kg=;
        b=DYrAqK+0EunbJTUkE5aH+fObXorIlepriVXfkqnDRd4EBz2Sj7jIa0+4wRJHewewIl
         KhI5Ymac5KKl5QPRfraxVldnD8PJxq3gtGT/jZqCzvZDUPRpKeBwIiA2wMLDpHNujQSb
         vllumUg3IjhBXK8Bp965mbLGwNEMp+YSBYEOKq3+3O5AmTopJyhZG+cmq/vsm5/gaSTv
         0IpCGUkJgLTiSW+XiIndmvDm7MwGS7r534x+9iTZGtuEW3Ad0fXMDuxEbo0O4rfAEIIE
         /zL1RHUxSuc1EScfYlg/3rM+tamqNfAU2JdmHFMXOLbTEZjdQq3JDNrKm8vi1mvdXuCR
         qGDw==
X-Forwarded-Encrypted: i=1; AL+hErFC1vV80rPjSDDE+RwSchhIjXKFXvmU1IlKuIVuxyl6JBoZKJnIALTx7/ChkWb+olPPjleEjuQGZ1h5ZWXi@lists.linux.dev
X-Gm-Message-State: AB4q+uFn0xk2KgbxdxQKXYFMQFaPDhloAsP0pfcq+BhneTgs1dED5Sq1
	PoAg49zEj8E1M1/mSw5ZTe5fxnNb71+s6q4NGbWe/OD9X50XdpfN1KBU
X-Gm-Gg: AZFdTZf9CBqsmZdZfwmdXflV1IIXtT62CFqkE4ZkykHBDzt4Z72lpMEFLoKlE5n2SEa
	ODkt6BYJLZ79W2EK56ywCfD4a77s5xLJi1q14a3OCVW6IaVzZX3AmrAfiopUdnXJGfBDpsdOMVP
	eBz87xKQXJ/5s7qTAcJkG3Tfd+owDPY5mxMh/CD7Kirc08GodcvprFEZA2Hv8wajtZN1i8Tujna
	B7qkBhndFE0Og4UEFHkopX/TM2MHvUv1FXMXLNg0A6r2Rf+ljQ08BihsDn0NCkrpjlvfTmvL+0G
	4Q7Qjw+vnAuq0cayv9E1zh0kbfQDZp3n0Wl88Z3sTOSiLSe0CRDTHfI/OuXio1fTmod4BwHpGTn
	OFVtEIarOjYV44s9d+Nm9DaT1AezVtVbKyuTuSX8tFGDJPSK/TOFKHnEJWduzGPaTJCTfM0/Sn7
	0Kl7SijC/EnGFBoc7PHWSno8SVYlrB3CJ0SE72XH7MDfz+ImZ4em3PKXmI4/ZvhdUIEGLsh9aUt
	UrzsHNjr1CTPFhemLLe5NGeUqwEt8jYJ74QzYJkDIYcFKIVJdXfkLGwWgNmuT4GUpNI41njnnQ7
	bmEGBjBEXcQTPlgH5nUXGOhP/1qz1c/UmLfCL6pNtLrvB1i/qzLqXQD9Q/daCh7GAFC7QCJUypQ
	/8ZDOUG7iXy1wHrSw7VU=
X-Received: by 2002:a05:600c:a08b:b0:4bc:9068:fc5a with SMTP id 5b1f17b1804b1-4bdcf8d692bmr465285425e9.19.1798810572735;
        Fri, 01 Jan 2027 05:36:12 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm76961960f8f.1.2027.01.01.05.36.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:36:12 -0800 (PST)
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
Subject: [PATCH v2] media: meson: vdec: ignore the IRQ while a session is torn down
Date: Fri,  1 Jan 2027 14:35:54 +0100
Message-ID: <20270101133554.1956-1-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

vdec_poweroff() waits for 50 ms without an IRQ, then the codec and its
buffers are freed. Nothing stops an IRQ from coming after that wait. Its
thread then works on a codec that is being freed: it can take a CAPTURE
buffer after the last drain and read sess->priv once it is NULL. With an
HEVC stream stopped right after a seek:

  videobuf2_common: driver bug: stop_streaming operation is leaving buffer 6 in active state
  Unable to handle kernel read from unreadable memory at virtual address 0000000000000490

0x490 is the offset of a list head in the private data of the codec.

Give the IRQ handlers their own session pointer. Clear it after the wait,
then wait for a handler that may be running. Any later IRQ is ignored.
cur_sess is still set until the end, so no other session can start before.

The bug was found by a player stress test on a X96 Mini (Amlogic S905W).
The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 3e7f51bd9607 ("media: meson: add v4l2 m2m video decoder driver")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---

Notes:
    v2: After the automatic review of v1:
      - Ignore the IRQ instead of turning it off and on. In v1, cur_sess was
        cleared before enable_irq(), so a late IRQ could reach a session that had
        just started on another file. Now an IRQ that comes during the teardown
        is delivered and ignored before cur_sess is cleared.
      - No disable_irq()/enable_irq() on an IRQ that is already freed when the
        device is unbound with an open file. The rest of the teardown already
        uses freed data in that case; this patch does not change that.
      - Not changed: two sessions that start at the same time can still race on
        cur_sess in vdec_start_streaming(). That was there before.
    v1: https://lists.infradead.org/pipermail/linux-amlogic/2026-December/032576.html
    
    The oops was seen once, after about 30 min of a stress run, on 6.12.122 with
    local meson-vdec patches: seek fixes and the HEVC codec, which is not in
    mainline. The teardown and the IRQ handlers are the same in mainline, and
    the VP9 codec uses its private data in the IRQ thread in the same way, but I
    have not seen this oops with a mainline codec.
    
    v2 was tested on 6.12.122 with those patches: 107 HEVC streams (1080p and
    2160p) stopped 0 to 600 ms after a seek, and about 1 min of sessions started
    while another one stops, gave no oops. An added message showed no late IRQ
    in these runs, so the new check itself was not exercised. With v1, the same
    HEVC test ignored 2 of them. I did not reproduce the oops with this test
    before the change.
    
    On mainline (f69035c81d74), it was only built, for arm64 with W=1 and no
    warning. It was not run there.
    
    Patch 04/19 of Anand Moon's series covers the same race, but calls
    synchronize_irq() before vdec_poweroff(), so an IRQ can still come after it:
    https://lore.kernel.org/linux-media/20260713120840.17427-5-linux.amoon@gmail.com/
    This patch is independent of that series, and small enough to go in first.
    Anand, feel free to take it into your series instead.

 drivers/staging/media/meson/vdec/vdec.c | 21 +++++++++++++++++++--
 drivers/staging/media/meson/vdec/vdec.h |  4 ++++
 2 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/vdec.c b/drivers/staging/media/meson/vdec/vdec.c
index c7c755ea9..e2562d132 100644
--- a/drivers/staging/media/meson/vdec/vdec.c
+++ b/drivers/staging/media/meson/vdec/vdec.c
@@ -119,6 +119,14 @@ static void vdec_poweroff(struct amvdec_session *sess)
 
 	sess->should_stop = 1;
 	vdec_wait_inactive(sess);
+
+	/*
+	 * An IRQ can still come. Its thread would run on what is freed from
+	 * here on: ignore it, and wait for the one that may be running.
+	 */
+	WRITE_ONCE(sess->core->irq_sess, NULL);
+	synchronize_irq(sess->core->vdec_irq);
+
 	if (codec_ops->drain)
 		codec_ops->drain(sess);
 
@@ -343,6 +351,7 @@ static int vdec_start_streaming(struct vb2_queue *q, unsigned int count)
 
 	sess->status = STATUS_INIT;
 	core->cur_sess = sess;
+	WRITE_ONCE(core->irq_sess, sess);
 	schedule_work(&sess->esparser_queue_work);
 	return 0;
 
@@ -951,7 +960,11 @@ static const struct v4l2_file_operations vdec_fops = {
 static irqreturn_t vdec_isr(int irq, void *data)
 {
 	struct amvdec_core *core = data;
-	struct amvdec_session *sess = core->cur_sess;
+	struct amvdec_session *sess = READ_ONCE(core->irq_sess);
+
+	/* Raised while the decoder is being stopped */
+	if (!sess)
+		return IRQ_HANDLED;
 
 	sess->last_irq_jiffies = get_jiffies_64();
 
@@ -961,7 +974,10 @@ static irqreturn_t vdec_isr(int irq, void *data)
 static irqreturn_t vdec_threaded_isr(int irq, void *data)
 {
 	struct amvdec_core *core = data;
-	struct amvdec_session *sess = core->cur_sess;
+	struct amvdec_session *sess = READ_ONCE(core->irq_sess);
+
+	if (!sess)
+		return IRQ_HANDLED;
 
 	return sess->fmt_out->codec_ops->threaded_isr(sess);
 }
@@ -1048,6 +1064,7 @@ static int vdec_probe(struct platform_device *pdev)
 	irq = platform_get_irq_byname(pdev, "vdec");
 	if (irq < 0)
 		return irq;
+	core->vdec_irq = irq;
 
 	ret = devm_request_threaded_irq(core->dev, irq, vdec_isr,
 					vdec_threaded_isr, IRQF_ONESHOT,
diff --git a/drivers/staging/media/meson/vdec/vdec.h b/drivers/staging/media/meson/vdec/vdec.h
index 7a5d8e871..ecca719a0 100644
--- a/drivers/staging/media/meson/vdec/vdec.h
+++ b/drivers/staging/media/meson/vdec/vdec.h
@@ -66,6 +66,8 @@ struct amvdec_session;
  * @v4l2_dev: v4l2 device
  * @cur_sess: current decoding session
  * @lock: video device lock
+ * @vdec_irq: decoder interrupt
+ * @irq_sess: session the decoder interrupt works on, NULL once it is torn down
  */
 struct amvdec_core {
 	void __iomem *dos_base;
@@ -91,6 +93,8 @@ struct amvdec_core {
 
 	struct amvdec_session *cur_sess;
 	struct mutex lock;
+	int vdec_irq;
+	struct amvdec_session *irq_sess;
 };
 
 /**
-- 
2.43.0

