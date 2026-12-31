Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739022;
	b=cB/PUGDpWbtem+5F7nU6Ll1pV9AZFtcbBn0OFB/43tcv+s6hqQbhwnjLlNyEpQCKMFGB
	 bly1uM9cySyy4yGrzAxMMhjHIfftpT+ygBUWFcrwcEPrmYAJOpXZ6v1fA1pmUNyDoavs0
	 7IJGQoLewdIFqS7BgIsY2DkQMKkiKIyPGAuLd8QKSQsFY2o1sAJop7j9w06b78pmbK2pB
	 pncaiBxDTDDYVhRWzpC1VfChAFngR3D71YhRr2+MiVI2PWQpzq9hWPh+n5sT4RN1XRNUe
	 e7Co0Lip2+qeg3jT1bU4CgR26zGPTpTDZTJErjFr4oJREEM1eYk28DGlUb9RXJGO8OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZGA1boMpqP0NaClrTcbssstQvXzve+ebzKLcrAi0GhY=;
	b=OZVsB08k4JtM/eNJTPpDw3GvsKJbzw89yYl+OHxC1xbyE9YP4e0rNOQlmQ0hPAtwOpu7
	 BifDuLec4dxkF07ojdqJm3sEN++FNhvwOvRFSjPnI+svqMuwZ3+eRd40jlL+K3wP2cXDt
	 k5NJnU5HMBpcRJjwbItjQgoL56vu33gajvZFGVSbglunIdG0W/OF9rISDg2vEMocjX8MY
	 Xn+CqxV+kFHiJ7UshaeiXOk2mUW16fjoSR+++41ss+H0Uirjf9wNfnI+y1R+1rq7bPnqq
	 BedyedEhA2K9xp6trWQzW/6tl4MNuw628sCQ0aNoF66Z5E7phlWJl06godIgzq8g0WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vsl7kgoL;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24CE7606A686
	for <linux-staging@lists.linux.dev>; Thu, 31 Dec 2026 17:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24CE7606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vsl7kgoL
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so54363795e9.1
        for <linux-staging@lists.linux.dev>; Thu, 31 Dec 2026 09:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798739020; x=1799343820; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGA1boMpqP0NaClrTcbssstQvXzve+ebzKLcrAi0GhY=;
        b=Vsl7kgoLqTHd1fiV+3V2O+EfPFzVmKty+KZFuOGkRhO1igprlYT+Yfg0We1EUfLr2e
         STNrTWc0pCvPWVboozSjofdXsIkOflscaCT4FbS9QBzzUU2l9bckZgAmiRwmoHEgqONm
         slmVayBjxeLiWZaSRe0ezmAJBLS/wy7gEAAS0zH8BZoQ4HxM0NvwLdDYZXgyEhEx8WrE
         Ahh9I2tztN4O5pwzsLknvRKQ3PLQMllhxJ1MY8SeAw7qwigwash+xTGmFNkoxU07uE1D
         wLKE+wIUi4yNSdRNsNZkWXccES7KyrEvxyQu4sgRYjeCIA4UtZGbmxs+Wj+aDe10iC5w
         sZag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739020; x=1799343820;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZGA1boMpqP0NaClrTcbssstQvXzve+ebzKLcrAi0GhY=;
        b=aO0l6T7vgxywTVBvVRpnEuhZSlKjmJm3JsFbM3H2UROavRg0EkZYiqT1wHEp4dp6pX
         JgzKZb8SvDypTjTO444gD6RthZNGHxAnjwBdd8sMsPA94P8lfUCV7YlGzMqZDV/WRZ6w
         eAULFDxU8S5Lcahsl7Uj0QvKmoGCWNlNYE0m6oYT4gtEebH8ZU473NhiCPLe/9IMtmY6
         HJKTxyTL0kdyErH6qPetwszyyqX54Sh80pV4wLrMhjd5b29UclTTZW4idahuPyS/66xV
         IT+RXFHAVInjRX2Df/hsWSQrGALTHPnxSuX/qx67qFHCEXwTD27w6TAiYlkcuIdkolIY
         REPw==
X-Forwarded-Encrypted: i=1; AL+hErGkw3RGw/vVvIKZtnvw8H5bF3v+ChlnGozN79tKo7jEhgjMsGmcPziKp94XRv0y2WwTh5/R8aUWUOokW1sy@lists.linux.dev
X-Gm-Message-State: AB4q+uFd/9mbUfcdEzWsYwJBiBgdGp2zluK1nmCSvdA1Nl7TfoCdcTaI
	nc9Z+ULYHzrYfKrSbU5CkijUVz2JIzxKwPtOOLivbdqcMVuxNJ1XAJrH
X-Gm-Gg: AZFdTZfk/aMVdysAQ67AnY0u170xNQXii84kxiPr5sYBAAclxWFepVHFUeB1jfDEgQx
	qoL2K7fcHIqOWVm1r2ksrkeICmyGmFcSTUo+XBYJ4gPpjSUF9GmG4jY7MsbstpTborMpt3KfQ9N
	rMeoGXP94EdoqI7V938Vqshgi+O/eThlckH+Hn9uG2dJGD/UMEdAK3B+HSjRi7bBU7D9OTIXrFz
	Y+k4cvaUjyB5f/NqOQFGfKFbqEVtKSoMaywgNLWi4unaLoGwSWB56dX7EbMpqsALTtaBbIHPNz2
	HqafisvC3MF/Ye2lCjaYFqfsM/3J2ygRQudga83mQGj+RgDQr3cQFlHZjWEmOGGzIoz7i++VfY/
	nXm/iK3hBe5OvXVv72e0jUWWo607PNr+Ck/Huu1IIZDObJd5vwQ25Qj7/9ru5lX0oMqWg4OIGCR
	SejLAma/OjT3QYFl8O+8jzJ3oc6AMK4kbpt2sM2DYz0rxW+0x5/1PDqUkYqpH0L3X0dmMfJbWeK
	WnEk8lsENOGwrcK/iiuuCARCl4lOLdHXoSwf5+J9Ca6fpSH0jA5HjkdOy/b6MOY/BeKL1naUOqJ
	KHUkEuNS81nCROEK59mCTBqwkvFjYnctGidyD3zcW5vFV0H4QiTMLmnLM8e7hXJZRiLFUu3K7jj
	UXRrZxBHAEQAWo4yblWE=
X-Received: by 2002:a05:600c:1d04:b0:4bf:41d3:7491 with SMTP id 5b1f17b1804b1-4bf41d37500mr122799675e9.11.1798739020417;
        Thu, 31 Dec 2026 09:43:40 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:200c:fdec:fc4d:f3db])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf4a7bb2dcsm13669065e9.2.2026.12.31.09.43.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:43:40 -0800 (PST)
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
Subject: [PATCH] media: meson: vdec: keep the IRQ off while a session is torn down
Date: Thu, 31 Dec 2026 18:43:19 +0100
Message-ID: <20261231174319.1579-1-sancelot88@gmail.com>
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

Disable the IRQ after the wait, which also waits for a running thread, and
enable it again once there is no session. An IRQ raised in between is
delivered at that point: ignore it when there is no session.

The bug was found by a player stress test on a X96 Mini (Amlogic S905W).
The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 3e7f51bd9607 ("media: meson: add v4l2 m2m video decoder driver")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---

Notes:
    The oops was seen once, after about 30 min of a stress run, on 6.12.122 with
    local meson-vdec patches: seek fixes and the HEVC codec, which is not in
    mainline. The teardown and the IRQ handlers are the same in mainline, and
    the VP9 codec uses its private data in the IRQ thread in the same way, but I
    have not seen this oops with a mainline codec.
    
    With the same change on 6.12.122, 92 HEVC streams (1080p and 2160p) stopped
    0 to 600 ms after a seek gave no oops. An added message showed that an IRQ
    was ignored for lack of a session 2 times. I did not reproduce the oops with
    this test before the change.
    
    On mainline (f69035c81d74), it was only built, for arm64 with W=1 and no
    warning. It was not run there.
    
    Patch 04/19 of Anand Moon's series covers the same race, but calls
    synchronize_irq() before vdec_poweroff(), so an IRQ can still come after it:
    https://lore.kernel.org/linux-media/20260713120840.17427-5-linux.amoon@gmail.com/
    This patch is independent of that series, and small enough to go in first.
    Anand, feel free to take it into your series instead.

 drivers/staging/media/meson/vdec/vdec.c | 16 ++++++++++++++++
 drivers/staging/media/meson/vdec/vdec.h |  2 ++
 2 files changed, 18 insertions(+)

diff --git a/drivers/staging/media/meson/vdec/vdec.c b/drivers/staging/media/meson/vdec/vdec.c
index c7c755ea9..1e0c71d4e 100644
--- a/drivers/staging/media/meson/vdec/vdec.c
+++ b/drivers/staging/media/meson/vdec/vdec.c
@@ -119,6 +119,13 @@ static void vdec_poweroff(struct amvdec_session *sess)
 
 	sess->should_stop = 1;
 	vdec_wait_inactive(sess);
+
+	/*
+	 * An IRQ can still come. Its thread would run on what is freed from
+	 * here on: wait for it, and keep the IRQ off until there is no session.
+	 */
+	disable_irq(sess->core->vdec_irq);
+
 	if (codec_ops->drain)
 		codec_ops->drain(sess);
 
@@ -417,6 +424,7 @@ static void vdec_stop_streaming(struct vb2_queue *q)
 		sess->priv = NULL;
 		core->cur_sess = NULL;
 		sess->status = STATUS_STOPPED;
+		enable_irq(core->vdec_irq);
 	}
 
 	if (q->type == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE) {
@@ -953,6 +961,10 @@ static irqreturn_t vdec_isr(int irq, void *data)
 	struct amvdec_core *core = data;
 	struct amvdec_session *sess = core->cur_sess;
 
+	/* Raised while the decoder was being stopped */
+	if (!sess)
+		return IRQ_HANDLED;
+
 	sess->last_irq_jiffies = get_jiffies_64();
 
 	return sess->fmt_out->codec_ops->isr(sess);
@@ -963,6 +975,9 @@ static irqreturn_t vdec_threaded_isr(int irq, void *data)
 	struct amvdec_core *core = data;
 	struct amvdec_session *sess = core->cur_sess;
 
+	if (!sess)
+		return IRQ_HANDLED;
+
 	return sess->fmt_out->codec_ops->threaded_isr(sess);
 }
 
@@ -1048,6 +1063,7 @@ static int vdec_probe(struct platform_device *pdev)
 	irq = platform_get_irq_byname(pdev, "vdec");
 	if (irq < 0)
 		return irq;
+	core->vdec_irq = irq;
 
 	ret = devm_request_threaded_irq(core->dev, irq, vdec_isr,
 					vdec_threaded_isr, IRQF_ONESHOT,
diff --git a/drivers/staging/media/meson/vdec/vdec.h b/drivers/staging/media/meson/vdec/vdec.h
index 7a5d8e871..0a00e7572 100644
--- a/drivers/staging/media/meson/vdec/vdec.h
+++ b/drivers/staging/media/meson/vdec/vdec.h
@@ -66,6 +66,7 @@ struct amvdec_session;
  * @v4l2_dev: v4l2 device
  * @cur_sess: current decoding session
  * @lock: video device lock
+ * @vdec_irq: decoder interrupt, off while a session is torn down
  */
 struct amvdec_core {
 	void __iomem *dos_base;
@@ -91,6 +92,7 @@ struct amvdec_core {
 
 	struct amvdec_session *cur_sess;
 	struct mutex lock;
+	int vdec_irq;
 };
 
 /**

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.43.0

