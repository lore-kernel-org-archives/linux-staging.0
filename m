Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796470043;
	b=hudP85f1/MiUQYJJhT5w4dg5e660GFmB3jvpfMs0V1zQnN24X3udNRtOp54ys0GIaOA+
	 vrJFzLUhk+8CaexasoFW1YaXNN+YhZgRMKzMKRdZGSatQlFtl56t5b3x1pw1IC+ymfbz4
	 OHxwziPXX7J5xXMzzw4MdbCByHCWZWkSCWWN2zgtT9vSl0gfNm4Ob37bNStCX1f7VQpaI
	 J9ZiMCMBbOAcoofjDUtDfgQZhBzSmKPYP3KvHRBRbbhExBAUdR4Q2VDIS/UNsf0WXH9+b
	 buJWq68/8SdWhbDTNCv+QE3NT88LsBa3ib+yiTt4iX8qOPUwo5iAXpuxms1PU9EU1Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796470043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=js1OAmP4Na0gtqg5kT+Q7US8w22Xwwx0af3JUF7f+bM=;
	b=2m/5OmAQj4WVcDi1ktMsYd47dj/TIFEFRmkz2hZGBF4LOnh46kx2IuxDP/eiLfcoPyLF
	 8Hl2rT+qHF0Q7EdMvB2wibS0aq9XJZZy1gjSgboyLUxsLRVitVrtmKb7FH0MrNzm+phMx
	 L2jjXYorOQqYO/viO/K7Kabo5WuC99omvyE3AoNHm36pVAjg0nBHFC2prJkGuKjVGR4Hc
	 6JVzx9j3FADh9mzok4YwrN+Q0T1Lm5sPUyZK8WnryenOQvaMmU0nK8nprqthbjxzHCI0d
	 xMAnL2d4ZF0nrJroDNocyp+SUXC1GqyIQENet8YASpJT2bK7izC+UsKP8l1zdTZkMaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ph0BEWRw;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63983606A322
	for <linux-staging@lists.linux.dev>; Sat,  5 Dec 2026 11:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63983606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ph0BEWRw
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso1097820a91.3
        for <linux-staging@lists.linux.dev>; Sat, 05 Dec 2026 03:27:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796470043; x=1797074843; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=js1OAmP4Na0gtqg5kT+Q7US8w22Xwwx0af3JUF7f+bM=;
        b=ph0BEWRwhukGWOTGEpJRU4/hSI2Jfs3PrNkgxdyFXSPelpCIQJcETa12eCRE0/0CNL
         Fq4pRRAQgwNBZdhfz0zL6dHWo3c26evaJQLPwW0U3ZQsnoWIl3RCE6B+CQAAbzohHIzi
         NZFIccklYiKnnoYAQUA/W6q7e+PSigioYey7ggSWBICIL/S57ZtlbOIWRSHTjt9cEav+
         niz4h1CBUWlZUN3YHi5JU6HpwmtaCHPuQKDFEDBYjzZTT5xfMNNV/ink5Mnh2O3Dk7r9
         XW8Ro3lVzVoQ3On+1c1rtBQ5gZx7QZnjPQneFx8Z11oygZVOPIO9+9wp1wn21V45kshR
         1yEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796470043; x=1797074843;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=js1OAmP4Na0gtqg5kT+Q7US8w22Xwwx0af3JUF7f+bM=;
        b=JFjcn74v2z7WNLIwrsmb0EVGKzmoJL5p1uMiW4sx8JqLvSug3Q1nb/ZgDujvGCtvGM
         u7vTwfdHKtrUCgtnBTnF8Ohs7wvPB2hRPULSMeB+FpEOCgXQC5pPhnQt967KD3FPjc0U
         c0lJOfyvZBYyRq/UaBjCY3dLpE44IPGnycaR8o8BNi6QORi0OFVgvy66T4qB2U4jBYmW
         +MdcU+WKydXMM6lFAhtBkNMGFASNbLtJZIypSFiE8Yl3NMhaOrU6T8iA4fxDHPJmOe+Q
         nclY61zuZ6416umj40IHgCVqQ3+WMieT1plL5Dw7Ujg+4kq+Ok1ScEWI1wQoTeyqz2Hl
         M+qw==
X-Forwarded-Encrypted: i=1; AL+hErGvFca4+i/INL6qTkUp692WJw+HOuS4gWwmsDv7S4EeEg14Oa+YltZRtuu9XMMK7DUA8vYd/e/d8MyGqusZ@lists.linux.dev
X-Gm-Message-State: AB4q+uHMxV9iQvHrEDqwbx+o2LWFWeVU1tVIys8yzxalu2GRVCmtLoUl
	OKwsN/qtqbfjN01daNg86ciJpjX1b4PwoZiMwu05rak3zyzryaEq63WI
X-Gm-Gg: AZFdTZdjsZXYH9EDhdoegneul+DwblZ4N/6aSrpGguKbgaDHBSd2hLU4LWOItruEuSy
	H/BNj8VIWcSc0TdHFeli9yUQdRNVM3Hv9bqZONXUWigl3srfIUSliIAG8wXrEFTSnxaUKNG1Ug+
	+dh5qAccVTTyVS4wzPTCGPfTTeYitrOPjBKc1svxmjf1RW8IcgaIUpEVIX3qevKMNmRBc3GolH7
	842xUGGTB0PCDsgPKsPN3Q4IHNHUFWLiYkHSZ9Ys5p64OOpv5p2Cetm/TM8zYzNIdqYyDuLUGMY
	8aIlmFVdcESWjhzzOUqBqvjpZA+6gTls2i3xjPN80zZmQQxUbdOAGu/5wKE7ChCI+j2hEm5V73R
	7YFiVgeICddotCsLU4kPdbbwnai757OJ4ttO76aD/wrkCDbGluQlS1IZuCDstuaCvCWvJrq8wiP
	zY23kqBAQACnQnwr64e/X6rtpcBaqK2f7pfxEjYYZzB/SBfTsl481At83JLwkWuhC/jCZTAgiSL
	UxQ6+3FPRmIOTGBCGoLnm21fEM2DxsV67Yxs9XfWaWlj4P0IuxINricuvr2opwQCFaj9BcjCOCm
	FxKfsO+hhhwMDOGyeNk7MHR7i+Um2A==
X-Received: by 2002:a17:90b:4f88:b0:3b5:348b:9322 with SMTP id 98e67ed59e1d1-3b5e0605411mr4439773a91.30.1796470042702;
        Sat, 05 Dec 2026 03:27:22 -0800 (PST)
Received: from archterra ([123.201.215.116])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm738836a91.0.2026.12.05.03.27.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:27:22 -0800 (PST)
From: Arihan Bhor <dogestad24@gmail.com>
To: gregkh@linuxfoundation.org
Cc: ovidiu.panait.oss@gmail.com,
	error27@gmail.com,
	gustavopiazdasilva2102@gmail.com,
	singhigeet1729@gmail.com,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Arihan Bhor <dogestad24@gmail.com>
Subject: [PATCH] drivers/staging/axis-fifo: fix formatting issue
Date: Sat,  5 Dec 2026 16:57:09 +0530
Message-ID: <20261205112709.106964-1-dogestad24@gmail.com>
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

The issue as reported by checkpatch -

	CHECK: Alignment should match open parenthesis

	#249: FILE: drivers/staging/axis-fifo/axis-fifo.c:249:
	+		ret = wait_event_interruptible(fifo->write_queue,
	+			ioread32(fifo->base_addr + XLLF_TDFV_OFFSET) >= words_to_write);

Signed-off-by: Arihan Bhor <dogestad24@gmail.com>
---
 drivers/staging/axis-fifo/axis-fifo.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/staging/axis-fifo/axis-fifo.c b/drivers/staging/axis-fifo/axis-fifo.c
index 3aa2aa870ea9..13a4f329a2e3 100644
--- a/drivers/staging/axis-fifo/axis-fifo.c
+++ b/drivers/staging/axis-fifo/axis-fifo.c
@@ -246,7 +246,8 @@ static ssize_t axis_fifo_write(struct file *f, const char __user *buf,
 		mutex_lock(&fifo->write_lock);
 
 		ret = wait_event_interruptible(fifo->write_queue,
-			ioread32(fifo->base_addr + XLLF_TDFV_OFFSET) >= words_to_write);
+					       ioread32(fifo->base_addr +
+							XLLF_TDFV_OFFSET) >= words_to_write);
 		if (ret)
 			goto end_unlock;
 	}
-- 
2.56.1

