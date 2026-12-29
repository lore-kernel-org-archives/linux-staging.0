Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562222;
	b=LH4GZ3IxmG8EcdDt79xZNw13hoNwyCtYZddCqyfZeRBh6nDccDMxiDWA4dU/9gPu2su2
	 MwXh+E9Y3oOpL0T9SA+ug7YlYhQ7gnYmlY0EWuxbOdhMm7Ty/lRFc44aXCEwUbQRz9J97
	 G0AlkPgXkt0EOXs6d/KVk9t9EZ0FsO5ecidPKdp0jxdC01cIgH0DToroKP0Wt1hFsn6lt
	 GLfBjXcpc2pVZnc+nwWdyEZhnPw7JGzXDn/qyQU1t4FC/eZzetGMjH1Nzbu22sRC7vhbC
	 hJGciJ6+FCaih/N3DUqWy2Q0xIx4MFIuk9JlHqCZG9a+4/eB/kYtf2fUYlz4wX4LYgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MMMdgqkFzyeHrDOu0zxH6Qptvtd5S1EYDhGi4ByUQoo=;
	b=l2kIZOiWTWTwTal8xvZMtcErO2+i4tVpy3bzo6PmjCKPFOJnoUlNugWNPLuxAksfIfT/
	 IeU5OHyQA4uwP0cfvyryl3VK196AchHgiMlSHH5GMS5INEZTYRebudJ3ABbnhN6iiVy1d
	 TrK9+Sa42uGPoN/69/4ef63KOYx5FE4zqaxrDs2AzugJpxr9El+PyOl4Yi+6x3SIJcFUZ
	 RxpF4zK4eejHQAgKNunsXL6YbaY30lzMJrXwCqCbEBDG8e3SgCqT/UXfyFxQJAv9PhIBC
	 mTOL//+WdfZcSObdShK0aNSaAOACof0h0H/s3QPD8oSpJQvyISI7IZpIfytk/4ifJbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IFVOhVfU;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF07606A335
	for <linux-staging@lists.linux.dev>; Tue, 29 Dec 2026 16:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CF07606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IFVOhVfU
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f721f49a7eso35351405ad.1
        for <linux-staging@lists.linux.dev>; Tue, 29 Dec 2026 08:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798562221; x=1799167021; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MMMdgqkFzyeHrDOu0zxH6Qptvtd5S1EYDhGi4ByUQoo=;
        b=IFVOhVfUVGLKy78arohqAdJ8JqFO/EUz5ByrAGlH5U1kruJ7g/mkCb5BrqbgVpBunU
         sp/B0YnTWQ3WleBYb0tJKVhu19OvxdvFsquAgqhqBfX8R8EfBuSWfAs5v4aQ9RgpgCLU
         WWeZtPXC66ZRScp95s5APw6RUkyJ5qKvJ9gFtFzV64+zaOaUYdjlRDcc4WNfC7LGn5cj
         Jl5UwLSXatgAO16Zy0iuKxEp7r1zsIhOlvH8PKNfWPNBzFMMdIufuNMpIBfF7gQer4br
         SDPwon/FlDnjej8N+kMdYF3VuL2NG8mCzFBR7G2o7/W2nDjT9/94XEIrlQwIgCch2YTs
         xGRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562221; x=1799167021;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MMMdgqkFzyeHrDOu0zxH6Qptvtd5S1EYDhGi4ByUQoo=;
        b=jPymvhnV7O8SnyPaO4xamrzRW2nTllPgIXBmWy75RhKIx1pTpHLxZJXKGsYgOYm/R8
         yKwnY9ylaqsSjRfDDq+Qj4a2DRv3HcyBnatHj/1srcfD+20Ipld0fBgr5AXNvoukchzA
         X2fUvlPbEAhFT/fNhahxZ6Y6lgs1kIbeeXdGbixNFyfntDMhXSdVZKZGj19hHPwrOIH4
         Ya4DN2s0o6P6qqv56dWCBDlt1PDBCrcnqMDFsD2uN3nMvNjp2y4gHU/HtiG+Q9ly/FDk
         VrK1COosdAzO2Cb0iHuwtqri6qNMSTrCYw+wsZoI3Y8+C9mm8T/rBiiraRY21AWF95c3
         /YuA==
X-Forwarded-Encrypted: i=1; AL+hErGQsc0tiITTkNlorg6ODV+n7p5mfSESpJpvLNBqym8K8YhIvPnFhf2QHEB3AXFuJ0JDPoo/8c+957nuIMds@lists.linux.dev
X-Gm-Message-State: AB4q+uETcJIG3RIe8jgCeUtU0p1tZxYo0Opg04qBy5t7UNu+kXQ8qW18
	bhzF0tTvQpxkMtD/iP2nsTUwDR1rBYSEu1cSywOADSiHE37l3/Apf2Od
X-Gm-Gg: AZFdTZfZ8JJ1oaVhn9mSez3INlbObyhVSr2IVbAEqgh5CfJRppfuNa6yQ1xFpIySQqX
	Aff8bbVKuhwLakWk0O4FbhBM5+Z0/wkULZoya3VLx2WT7O3OFh+dbYr/kvbD2C31QEFflywfXhC
	tF/kOhEfUewN+h6R3Io1J76eHBm1deVhyGSLSxl3y8NjrMfKmCVLkQSDPV+3ygzArAoy0Atc/6f
	KLUa3I6uxRmvZaXu36XuvQnmYfDpBN3HFyfcSZHk6ATNIqosRRxGDWlIyG3zkal17nABLMa1nc+
	Bmg53AD3fHCQ4ZOtQwPXGRzghtFDDvo5VADw34ORVzQZhyoO1qyZi0AWBbYpufEpamYucc5Khuf
	6Wsjq+JYmhQXH5Rr4tyOTZoiIodx42zH84stYFMuFEg4lwwGC7P0zuPb7v76W5hDW/zfoeqxJ1o
	tTbiP7pmYoChtlRSurArzO7w9i2rjOYTPBgTQRcH6fLBH91HyZKxesk44rVwEJ6biIdWN45zk5+
	2+TwheTo+vOIgMmX4WPzkCqlacriEFfEMac3qUfj3TB7pbJqIRBjvucFL4GjVMKSz4v+GJARq/M
	AFUugf/2pfPg+Mwpddj/uadeOxbz0Ya/ndRrDddKV+1txsOQfIybcPvmS2nVAYMPPM6c6lFx2kB
	a7wkZzo6hOergBWX7aRnSz4fK+5Vb5jAs3pJYGM2qWaShkDlgCxfiXzRZrin9xHi5LETS0tPPep
	RTKj3esTp8h3OGURCIVSQ=
X-Received: by 2002:a17:903:9cc:b0:2f7:3e9b:c618 with SMTP id d9443c01a7336-2f77237aea9mr228605675ad.14.1798562221197;
        Tue, 29 Dec 2026 08:37:01 -0800 (PST)
Received: from prim-reaper ([2405:201:4014:50a5:7421:b53f:4be7:fcb6])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm212571785ad.73.2026.12.29.08.36.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:37:00 -0800 (PST)
From: Tegan Jain <teganjain527@gmail.com>
To: andy@kernel.org,
	gregkh@linuxfoundation.org
Cc: dri-devel@lists.freedesktop.org,
	linux-staging@lists.linux.dev,
	linux-fbdev@vger.kernel.org,
	Tegan Jain <teganjain527@gmail.com>
Subject: [PATCH v2] staging: fbtft: fb_ra8875: fix newlines in dev_err() messages
Date: Tue, 29 Dec 2026 22:06:30 +0530
Message-ID: <20261229163630.17610-1-teganjain527@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Fix two missing backslashes and one missing newline in dev_err() messages.
Reduce an extra exclamation point in one of the messages.

Signed-off-by: Tegan Jain <teganjain527@gmail.com>
---
Changes in v2:
 - End sentences with a full stop.
 - Drop one of two exclamation marks in an error message.

v1: https://lore.kernel.org/linux-staging/20261223195533.698589-1-teganjain527@gmail.com/

 drivers/staging/fbtft/fb_ra8875.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/fbtft/fb_ra8875.c b/drivers/staging/fbtft/fb_ra8875.c
index 0ab1de6647d0..341d7a164ae5 100644
--- a/drivers/staging/fbtft/fb_ra8875.c
+++ b/drivers/staging/fbtft/fb_ra8875.c
@@ -143,7 +143,7 @@ static int init_display(struct fbtft_par *par)
 		write_reg(par, 0x1E, 0x00);
 		write_reg(par, 0x1F, 0x01);
 	} else {
-		dev_err(par->info->device, "display size is not supported!!");
+		dev_err(par->info->device, "display size is not supported!\n");
 		return -1;
 	}
 
@@ -204,7 +204,7 @@ static void write_reg8_bus8(struct fbtft_par *par, int len, ...)
 	ret = par->fbtftops.write(par, par->buf, 2);
 	if (ret < 0) {
 		va_end(args);
-		dev_err(par->info->device, "write() failed and returned %dn",
+		dev_err(par->info->device, "write() failed and returned %d\n",
 			ret);
 		return;
 	}
@@ -223,7 +223,7 @@ static void write_reg8_bus8(struct fbtft_par *par, int len, ...)
 		if (ret < 0) {
 			va_end(args);
 			dev_err(par->info->device,
-				"write() failed and returned %dn", ret);
+				"write() failed and returned %d\n", ret);
 			return;
 		}
 	}

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.98.0

