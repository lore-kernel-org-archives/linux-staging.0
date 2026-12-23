Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798052521;
	b=V6GzlBH9SasUkEFva0Zm+ViGkwKk0U9pW6tcjCUOv7ZIMAEmUsCOUF0RU/xp/tiJ5GPB
	 5ZxHhTI2DpC0Larw3fV8cNkQSWKxZJpsxbz6mxEWIGETTk0SrSQwdk+5nu5FTVKc9xFy1
	 s22Wp6BFTsCFww3dRRN9IrQNMxb5Ghpmb+aBlrOY3swMer5whP8ChifYnBfTWjcy2G4Tn
	 RmUpdq32VpZGsKBGdp6wUgwTZZLpxALwKVWV8X7vM1Mfq7I+YvRAiPY0bk/TH5HDlmvt3
	 mg5cXuosS0Y/48nRr95c0eExFoTlPwUXVW4CMAzyBdMLi9IACihu/x8nHYOfJdsss7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nTjYOoq5v4gv7lczArKkpaCztpC1CnBKSYCXwTH4hRE=;
	b=0JKmGQ8aCY2nl3sqVU0eKGIRw1HOI8x335K4ydu/xdf+gEg53dACBm7gq2KfFJ44lMfd
	 74fRuz90mxnamP3iHFa6MsAJeX6AjOuh/2Fv7m2J56MgWkh8prSwqohjxxtBt6Z75DaTL
	 7OmJAPCxPt7eDTLzmIGegnKXCDvEXPPfPTPryeM4FUfWVku6PdIpWN3PnEEL4xw1U56HF
	 C0apuySeF3DKIMCKrjjFjZtyvJzb/Z3zGlQTgq9hM4Bott/IH92+B9TjAoQPDXcmG7JKo
	 fYQ58kJerZD+RQW0xCH+Gd3rAvLa4l0Lrz+4lmukmd7Hby2txbGZIZlQoclkOfAgAww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHzE940R;
	arc=none smtp.remote-ip=74.125.227.199
Received: from mail-pi2-f7.google.com (mail-pi2-f7.google.com [74.125.227.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD47A606A31F
	for <linux-staging@lists.linux.dev>; Wed, 23 Dec 2026 19:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD47A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHzE940R
Received: by mail-pi2-f7.google.com with SMTP id 41be03b00d2f7-ce1babedddaso930999a12.1
        for <linux-staging@lists.linux.dev>; Wed, 23 Dec 2026 11:02:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798052520; x=1798657320; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nTjYOoq5v4gv7lczArKkpaCztpC1CnBKSYCXwTH4hRE=;
        b=uHzE940R/WsFnNW81gJJY7jzBtfJiJ38azCiBiDE56bI0YeGfc6LL2O1PDErv1y5jC
         LPlPFwTEvGK0JgLPo29SbFBJMoGbwYa/2YMRcs52JA93Al3zu3nqQnWY8uLNbuCgspQt
         cu6O+x5Y8VoO1Be5m/daLYhBSM3boKsuhtZhQlxTKv7T7v4tkMu3QXzRUDddWI8krQfV
         8x8mYT1cSBL9wXUJDW8CdUEsNEreQu39ePkadlbNgAwOl1pYNC0scJq7aySwrV/cNOCL
         fiuxmgdmqt4oMq7lAmSFnn4Y+mykRBCg+RTMdhZ1JT7FMj/80cE7C/YLIl1U9ghesRXp
         vwXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798052520; x=1798657320;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nTjYOoq5v4gv7lczArKkpaCztpC1CnBKSYCXwTH4hRE=;
        b=dSFxURjjvft0IU/RU1FvckOlv2/qL6/ft1ad3RBHjihfCFyyG1ef/qlKGDBsfD+9zn
         hg/7xmqjlGIqKZ877ukmPwd/5kv4YM1I+Bc4M/ExjbQdMwc/b9bHEMRPKGhFDLINpOSh
         npoYnDOJTeDsaB0aVG2K3FnH65ToBtlaprTYmXOQLfI9iNIRALk+N44Z05eRPIflbo5q
         un+mtwh2RC37tAGWNBT3h4vi+T1pz1Vc+dH72oDpHKPenyl56GPycwcNdRgtTLvFBBVT
         gzRJvdJ8+2+fyXHYAH/c5CdnonSytXoQzK0eO1NIzdUuX4mLbywCxP20iDSuspDvp0qT
         nFAg==
X-Forwarded-Encrypted: i=1; AL+hErGJ3eawoiZea+Ah15uiFTXEdyd2GwqzWvUFOzL6LGwkEdj5zz8On52+dtfJp2bavO+8XHCwBFeR1/c4sJew@lists.linux.dev
X-Gm-Message-State: AB4q+uGbMkpstVyM7XcevJL1mCa/tHg/03L7yR5zHc7wxEsENljftckk
	x5UjpcNud0iE6KQvsa7Zvd/kg+zf+M4TH4sZNZCtaOVm6AIwlZGKQcn3
X-Gm-Gg: AZFdTZfyEjDiCVhwjcQXvwBXUyn4dAShEH6sIk/O1UoN6EPt6yl9CB/E83e8ni+o3cy
	5PdEt+2ajA6sv49loEo/6TOYNlLE3mSgYmVntrx73kpncMk10eqJ2hfIvAJ+WbKJpIIf6X1PKpW
	kQyWo3rqCBVRkOdgPSZyhjDYgsPt+nCAbqHpVfCTBCVzhXd/HOOeoP54LoZS0NAMRlSB4GwVwOY
	Cdb7njtTFjPf9IQrCPv4wx8uxGgyutf1hwKNiaXVOtb/bmN/Lcfe7+rEla7+jaqOql/Py+w4n9q
	8A9FD0YhDplQ0Fk6aHKBJAkJLYuYmiWpeqAofmJ6pRgcg9oJpjW9cqBvCnumTUNrJmkUnAg5Hpj
	2zCveGwRL/hBz37hQ8+yiJ16VJ364cSmD/S5KrBowiM9qcbBP0Ud8a6dxN1u7iGVHz3VtL9FhOE
	WNogzG9IfCdOxhyVywdu7VtVSvOH/UoXU1seiLwAH2+74+oYZTO2u3/EMHSbgFD+UqzjUH+g9iU
	kspJe34wXYGSug2ZKDj1jG/MdA+Du/93QOvl7XuQhmXhspscYLq6OPHBTPVchJwSUjl9HejoWf3
	LIeaLyauw+Q5xLTxCNUL2M/RZuKDegH/SHwpOBFbwBqwT4tocb+xvE9cHoOWjR36ptg6H8yuZ1r
	BVfpG
X-Received: by 2002:a05:6300:218d:b0:42f:2fca:38c4 with SMTP id adf61e73a8af0-430de5e70a0mr6276380637.70.1798052520062;
        Wed, 23 Dec 2026 11:02:00 -0800 (PST)
Received: from MacBook-Air ([2401:4900:1c07:41b9:9d44:6cc3:4457:3955])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143aa9sm12182019a12.13.2026.12.23.11.01.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 11:01:59 -0800 (PST)
From: Damian <contribd@gmail.com>
To: sudipm.mukherjee@gmail.com,
	teddy.wang@siliconmotion.com,
	gregkh@linuxfoundation.org
Cc: linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Damian <contribd@gmail.com>
Subject: [PATCH] staging: sm750fb: Document drawing engine operations and return values
Date: Thu, 24 Dec 2026 00:30:11 +0530
Message-ID: <20261223190011.77151-1-contribd@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The kernel-doc comments for sm750_hw_copyarea() and
sm750_hw_imageblit() lack short descriptions and return value
documentation in both sm750_accel.c and sm750_accel.h.

Add short descriptions and document the return values for successful
operations and drawing engine timeouts.

This resolves eight distinct warnings reported by scripts/kernel-doc
-Wall. No functional changes.

Signed-off-by: Damian <contribd@gmail.com>
---
 drivers/staging/sm750fb/sm750_accel.c | 8 ++++++--
 drivers/staging/sm750fb/sm750_accel.h | 8 ++++++--
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/staging/sm750fb/sm750_accel.c b/drivers/staging/sm750fb/sm750_accel.c
index bac9a209899..493ca375ee7 100644
--- a/drivers/staging/sm750fb/sm750_accel.c
+++ b/drivers/staging/sm750fb/sm750_accel.c
@@ -117,7 +117,7 @@ int sm750_hw_fillrect(struct lynx_accel *accel,
 }
 
 /**
- * sm750_hw_copyarea
+ * sm750_hw_copyarea() - Copy a rectangle within the framebuffer
  * @accel: Acceleration device data
  * @source_base: Address of source: offset in frame buffer
  * @source_pitch: Pitch value of source surface in BYTE
@@ -131,6 +131,8 @@ int sm750_hw_fillrect(struct lynx_accel *accel,
  * @width: width of rectangle in pixel value
  * @height: height of rectangle in pixel value
  * @rop2: ROP value
+ *
+ * Return: 0 on success or -ETIMEDOUT if the drawing engine stays busy.
  */
 int sm750_hw_copyarea(struct lynx_accel *accel,
 		      unsigned int source_base, unsigned int source_pitch,
@@ -285,7 +287,7 @@ static unsigned int de_get_transparency(struct lynx_accel *accel)
 }
 
 /**
- * sm750_hw_imageblit
+ * sm750_hw_imageblit() - Draw a monochrome bitmap in the framebuffer
  * @accel: Acceleration device data
  * @src_buf: pointer to start of source buffer in system memory
  * @start_bit: Mono data can start at any bit in a byte, this value should be
@@ -300,6 +302,8 @@ static unsigned int de_get_transparency(struct lynx_accel *accel)
  * @fg_color: Foreground color (corresponding to a 1 in the monochrome data
  * @bg_color: Background color (corresponding to a 0 in the monochrome data
  * @rop2: ROP value
+ *
+ * Return: 0 on success or -ETIMEDOUT if the drawing engine stays busy.
  */
 int sm750_hw_imageblit(struct lynx_accel *accel, const char *src_buf,
 		       u32 start_bit, u32 dest_base, u32 dest_pitch,
diff --git a/drivers/staging/sm750fb/sm750_accel.h b/drivers/staging/sm750fb/sm750_accel.h
index a0fda56d955..cd3e3b8204c 100644
--- a/drivers/staging/sm750fb/sm750_accel.h
+++ b/drivers/staging/sm750fb/sm750_accel.h
@@ -195,7 +195,7 @@ int sm750_hw_fillrect(struct lynx_accel *accel,
 		      u32 color, u32 rop);
 
 /**
- * sm750_hw_copyarea
+ * sm750_hw_copyarea() - Copy a rectangle within the framebuffer
  * @accel: Acceleration device data
  * @source_base: Address of source: offset in frame buffer
  * @source_pitch: Pitch value of source surface in BYTE
@@ -209,6 +209,8 @@ int sm750_hw_fillrect(struct lynx_accel *accel,
  * @width: width of rectangle in pixel value
  * @height: height of rectangle in pixel value
  * @rop2: ROP value
+ *
+ * Return: 0 on success or -ETIMEDOUT if the drawing engine stays busy.
  */
 int sm750_hw_copyarea(struct lynx_accel *accel,
 		      unsigned int source_base, unsigned int source_pitch,
@@ -219,7 +221,7 @@ int sm750_hw_copyarea(struct lynx_accel *accel,
 		      unsigned int rop2);
 
 /**
- * sm750_hw_imageblit
+ * sm750_hw_imageblit() - Draw a monochrome bitmap in the framebuffer
  * @accel: Acceleration device data
  * @src_buf: pointer to start of source buffer in system memory
  * @start_bit: Mono data can start at any bit in a byte, this value should be
@@ -234,6 +236,8 @@ int sm750_hw_copyarea(struct lynx_accel *accel,
  * @fg_color: Foreground color (corresponding to a 1 in the monochrome data)
  * @bg_color: Background color (corresponding to a 0 in the monochrome data)
  * @rop2: ROP value
+ *
+ * Return: 0 on success or -ETIMEDOUT if the drawing engine stays busy.
  */
 int sm750_hw_imageblit(struct lynx_accel *accel, const char *src_buf,
 		       u32 start_bit, u32 dest_base, u32 dest_pitch,
-- 
2.56.1

