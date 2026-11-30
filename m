Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067359;
	b=kuB1teg99IKbr9xC3MH2UdEUgGgpm/G36svWXxjwOAzyCrqul0tgIh7FRfWgKmGcdcC7
	 RlHoWZt7ARNpG0BGwsCi9uCsWsWX209uJry4JSG4NM4RBfe59zKxo6lEDIRiFaPxqiiGf
	 IXn/7QryAKHETeKQzL1que4a+8PmNHRKCuFpSPFEwntWMAI8BhiFNIzWI7lGeqYBruP/1
	 FjzRhI8lsmeB8HFP5OjeubivlDNB/1EEQUfaY7Ub5bDgzthZGQH/r+ZTQ9NiEZHOmPsEy
	 GVwLd/bejxa5stACgfVpls09YcgyWFCn0vKU0hmkhI38IN2BSOam/kCBjRs3f8SWNaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tSSM6nht+NTGrM7GgLLS0Ld5+W7hdaa0w4dSxDY8SL8=;
	b=4IHQSqBUFWo855u+A/ckFhMSHwKUIcVH8YAQ57hvFp3MH5ldn7WSlHACa7+BAl/3cMRx
	 po4x01t9v8/a5UZcT465BRnCBPu/AVL09ZJVFxfNoF/11KiC0zUaMoXc1QETpal4z0P78
	 xPa6eWNt0HDUseSFPz/t9X1duJdEj4JR57RDWGIdqrAOkJMp0ussecmkLWxeACGyIMoxd
	 fxEWQj27rKhZZpRFJRBeiygP75UHY/FI61VJQMTihLCxxBxwWeXpxoYDT/MVz95fgZQnN
	 V8a1AN4Liz6AElFRMeoZy9Gu8WK6f85fCPNBHLVYge/PnhdWuEYbV/XdIc75awFnlzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=StwvcyZQ;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8EDD606A325
	for <linux-staging@lists.linux.dev>; Mon, 30 Nov 2026 19:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8EDD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=StwvcyZQ
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so139429255e9.1
        for <linux-staging@lists.linux.dev>; Mon, 30 Nov 2026 11:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796067357; x=1796672157; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tSSM6nht+NTGrM7GgLLS0Ld5+W7hdaa0w4dSxDY8SL8=;
        b=StwvcyZQZsAP5sb8KoxeOMbzbYQTaBmE889Ml1+X+uH4jujMMxhgN5GYUBMhlZh5Wr
         BCjj23Mpn99YlMLQMSQRHSmnsCtI1v/jEohbiSSrp4kojRWO3sQXUDzrxqPySWnkp3WF
         +YOEDzc7GZEO3MkXGGRWMWsDMrkCdERPps1CmzXlsd/H7lhMUT36829vynkM6o5BrrwG
         g3yRjEbUtm7SVJYxZJglVchg5wQ54nnnhraCEMJVtHHd5LJCYZXjL3nCX+UST3FQ15oO
         idOHlR1WeSr3Uh6mpsf3z8FF0cy0oBrPkVxk5lMMI2xcOTOZmZsSmYp09hTB2FXjyG55
         /iYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067357; x=1796672157;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tSSM6nht+NTGrM7GgLLS0Ld5+W7hdaa0w4dSxDY8SL8=;
        b=mWuT7OjbWfYKMtd5aUSK51MPSqnJ2us8XnnuDmVX7a8fsjCdp883qQCPbeQO5s8iKu
         a3pGrKBmc0pw3fYL6WGRUHWus9cIyTHM6i5gcwJydTEdV3E/JQhGpK/ZKiLNFgnJHNXG
         iNLwpsFKmkuApBJ7I3v3MhJdQVijpqlXDGDaeZePTZ5EipE1sCyqJKdJpJykKl4gBx7M
         6sUTfowuyjv55jtXD6cuAGRPpFa1Tg+bafJcayr4f8wlOSiqjCz+Z/qHPL3D8Wsg8JfD
         zjDjJ0Ywj7PL8ANw+UVnon5Ev0R/0JgOYdGVNKWfp9Dq4gg+a7wtWJUPe98fU3TkShhn
         zS4A==
X-Gm-Message-State: APuU4Z/he2YLToO0+Q0KEYJmbitstgbcwG8qHKkhcJ+25VFainVSp2hJ
	MLnfaVGuW5crY8TBB6SP7Zxr/2hvUrQbnX2W3OZXw7uebtVp00ARX1Cm
X-Gm-Gg: AZFdTZckJy6Gr/V6OzjE4+ASZsCefwdgIV2CCTAya6yQrnDPvaGB7d0ndEbica0GclQ
	O9DdDU7fYCRNtOwzdx467gMPvKr2RsePx4uX0W1sEe1mf7mDmDUKIgwSnevTBIaG56C8Yd3v1mb
	9yo3MVbBkGhCp55fiV5T4Ydkag1utmiiVLgqsRGnGfSSm/iKh/UMZHXBG1oPLiKMpAFfNrfx5ci
	CPVwxzvJbny55jHdwSaJbc4+7+DQU0QVtG2RV3LQ6vESGh8iSaAQxcPKNi2qGVPl4Nsi8W1Ggel
	BeRQcBFaIlW2Fus7JEAKERtdqydA5ArYnQGIALV1zh7+0OhtwK2KSP1JSRkGR2UV1WUaqewshH8
	vsF0gxEP0EF/RWFwcXIbN8HYSkWsftHqVBnPyPBDn2Z5Fo1i8h3gWVJn2qBqXBzVnpXc7pmi8ED
	sE2vXslM/t21fe3KkN8xmZ20Q4HI8LCMGj/lmURD93OCQuE07nUfMRb4A3TKTGLn8doLiWk3D1R
	xKKMTt1H+kCdjS2Gl1RyBwdyovqqS3URmaO37OFPRCQDJt+s7ZgMzOKuu1j1R5dlfkaTDiEeTxw
	2803cn/vZiuRoDCTaebctjhyUNOeiKgIoXddfMHjq4lQg9EXaNDwWlxDC7MFVfXyqvKZYUSPyHc
	fYgMw6Pl2H69AiuNTHDhmLv6g+PNj0GzSuYFy6Tt1Ew6BDg==
X-Received: by 2002:a05:600c:e553:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bb94573c9amr478676045e9.2.1796067356839;
        Mon, 30 Nov 2026 11:35:56 -0800 (PST)
Received: from windows (mm-184-41-213-37.mogilev.dynamic.pppoe.byfly.by. [37.213.41.184])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1731150645e9.4.2026.11.30.11.35.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:35:56 -0800 (PST)
From: Gleb Titov <dexield.community@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	ac100@lists.launchpad.net,
	Gleb Titov <dexield.community@gmail.com>
Subject: [PATCH] staging: nvec: use dev_err_probe() for reset control error
Date: Mon, 30 Nov 2026 22:35:40 +0300
Message-ID: <20261130193540.1510-1-dexield.community@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.4
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Signed-off-by: Gleb Titov <dexield.community@gmail.com>
---
 drivers/staging/nvec/nvec.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/staging/nvec/nvec.c b/drivers/staging/nvec/nvec.c
index b4ad6cb27..7f3b39e7a 100644
--- a/drivers/staging/nvec/nvec.c
+++ b/drivers/staging/nvec/nvec.c
@@ -823,10 +823,9 @@ static int tegra_nvec_probe(struct platform_device *pdev)
 				     "failed to get controller clock\n");
 
 	nvec->rst = devm_reset_control_get_exclusive(dev, "i2c");
-	if (IS_ERR(nvec->rst)) {
-		dev_err(dev, "failed to get controller reset\n");
-		return PTR_ERR(nvec->rst);
-	}
+	if (IS_ERR(nvec->rst))
+		return dev_err_probe(dev, PTR_ERR(nvec->rst),
+				     "failed to get controller reset\n");
 
 	nvec->base = base;
 	nvec->i2c_clk = i2c_clk;
