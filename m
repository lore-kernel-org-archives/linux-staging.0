Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199187;
	b=DSLfB5qscbBRX8lHFD23f1t1sscOZ6q+XdciBWeM1QW+9NUF+LVLp7NtGA+ivkD1zRhP
	 vMn2yoEBwEniC/U+Q7/mtsM4kODdYP5hiZKaTQTTbO10iEYY8Rv2YJ16L+bEpU7KntXA6
	 IZ4UEOtThCuuaG7NZ2nKmLWwL45XYJkYMsqvNNalaZe5pD/xfbCL03O31Y7nXSus3TJIj
	 TF5fqIk8kQ7r2Lx/piESAXuWb9zjYC/IRFOz2TfnmoUspk05yNPDDDcNnzqpMnweas5B1
	 +wNVOQl5LEKN58QLRaageg7gR8IRfBI0g+Nxav99WR4ftwtChW78n8jAj4xNslN9tDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x2x5IDv++3Y83cK6jRY79K2de7S4aD3xKEVLyPlFjeA=;
	b=i5eFC7bVAOJkXhb7gjv6KewK5EnKRxaQt6u8Bp17WGetwgi3gfkOA83UHCeBF57djJ3h
	 A9ZGKFisYfDxo8++xKXkwheIiqv6Vgo/k9IT2cO6FneZzCERBsvpNm41CquOEdFRzoDEy
	 xbyX6DXvE/cUzUOYQ19nIUwXIMYd5g8t95jFZxTkSlOOYcIIO5+Wsbr17XxCxu7mFPss/
	 gGuhWfk1L77OSm9lBvwnqhSCs895YKnTOtsZMmIlfsKiC+2ta3Gq/6Vh1elZZWXVIs4N6
	 VMNvB/Z9HP/fiCXpyoA3uSKyqD3Olfi+WKok7s7uBwseKhU2AmMdffYCaLLccrRfT6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T8RAAl4B;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90678606A327
	for <linux-staging@lists.linux.dev>; Wed,  2 Dec 2026 08:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90678606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T8RAAl4B
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b2382bf051so6627524b3a.3
        for <linux-staging@lists.linux.dev>; Wed, 02 Dec 2026 00:13:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796199187; x=1796803987; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x2x5IDv++3Y83cK6jRY79K2de7S4aD3xKEVLyPlFjeA=;
        b=T8RAAl4BPp2uRCENP+aXsyx2qoKNS1Tpf46aJowBbruM2dUOzZRuTHH/dtg9uJwazZ
         y5qJOinng4GGCJ7/mCOyJidji3mFLf4aTK4JIKdNAeD0IEXB+MRyFVkbwnmlnWDa8DOg
         PCYwjw9MJ4ffSVhHRYHPMO4dbaPH8cOg4UjITuwKQj12o5gVzfkeBqlhlnhseyuGNVQb
         I1G4KpNW0quotazYLRzbeeRUQeGGhSpDwMDUvk1AwpMXgBxNRGYQZUZy1+5tFRIf+BVL
         3CWP2soq+/qyj6R5ALsSHiIEiMfOVNdgUmEaZrwgFjT82L1a3ZU/850Xyc34pP/9JgH7
         Lycw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199187; x=1796803987;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x2x5IDv++3Y83cK6jRY79K2de7S4aD3xKEVLyPlFjeA=;
        b=kGV8TRDm5BHkgtWy39T3UYFpP48gJ0AVpZ633S8cR2kUNRuuw0zsVfJ3sPmdEG+qAW
         5hQnfpYrvz9NsjjaNBYm0+A2yXkvbTuHqF8ZnQ7gvv6RNFb2OISpIE6oZY2URHm7/DjT
         wpN7jiFfPVhaT4f6kI2XUC8Lzx46cNUEXM0Kuz9afgklMAr+X8trqSnG73moh2iiXxWV
         R+rIsv1vHNfHzc821R/HxMn4V3BS+fbVT2Fkeo3HV+y974ZWjxigAGVjLhQSq12+aMbc
         WTQ0DRHzooy/Cz9aY99n2scQaLZwZJwT0pBdOWGkBqTOsU8r0xU6t9/ujFGAst0KOEJr
         oMIg==
X-Forwarded-Encrypted: i=1; AL+hErEBxnvKhjHceK66/vN9w6ulP1T9xmJZaGUnom5nTjUuolGt1v5AMIRj6dXl0eMBYHRdJmEvXyTlImbC1bjw@lists.linux.dev
X-Gm-Message-State: APuU4Z9G5WwTZSexcxtwdWG9lDIrycyxLP5E937ho2pbAupyQq1NsBfR
	O18YtHJNPy4b9YvRFWKn6HkkARXTLNG/IYgEgI3CqxsQjZvGQMm7vHao
X-Gm-Gg: AZFdTZcVlin5p1WuyFv1UMG0n6GcpwBDCIFQWaZG3DPWUEh6FHVs8UfsQCbhkTpMRBE
	cbEXpB7louKeZz3gcDnAlq+IbXF4sI5ttinMLzBPPuYbUAdUJjQzGl4vIHXJiA/d3BzFiax++Pw
	7OHYkP8iVzAJVp8jK2zR/nfiFd5mvPAGCjlsgVEB3p0Rh+hNkgx2xNNvR0gUpMKCH35nJraCdxK
	ksZ9e8Ud8DDWA1VDrxB83jqIfxR71Zus8KfEiWEVp+SmhNgOVot4d2tyF1KB6cbjPBKWNThHFZB
	SaX1IQIblObNAritTqqGKXGVBJG8CyYGsXwBg8r+knnZDoXC2w16atqmJ8l6CJZcIdPbJqQi6Uv
	pIKahLR2Nfmujx+TPLqgvYWAt2PceBa2rk5qpK8KN91jkGZCtuCue/m+9wuwV+uCnz6UnFnpc0m
	/XFzzp+XDrnXerng0iN0U0qqJgOrS0L8mt+yg5oVQiOAUrC33HktYaZuDXE5a5Gi2l+U/CXAN8m
	ANy9alRd/dWEvqmUVLGAjRTO/BV+aBPiJ3dRmwTzy1T4D7ut2oY5W9nilPO+EJPom1x9kNXAvck
	M9hiRMWUM+jWLqQvPHhlqWLvwmynYY/ESWnPIjKfeYQrPXRzorHMNbOYgttDDd2riihT0j6EXjL
	ss9cYgrIl5ktp1uRH+cwY/JBeLat2ShLPwi0IjqnunHy6Nhm3rWUlPtT5AE8r0CWZ7Kf/gcAcMf
	mqWoHVemKrMJiySjbWnIuK6+V4ZeykeYxtrqDa
X-Received: by 2002:a17:90b:388c:b0:3b4:1877:8d35 with SMTP id 98e67ed59e1d1-3b41c975320mr41068214a91.52.1796199186594;
        Wed, 02 Dec 2026 00:13:06 -0800 (PST)
Received: from localhost.localdomain (c-67-170-60-64.hsd1.wa.comcast.net. [67.170.60.64])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm65002888a91.16.2026.12.02.00.13.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:13:06 -0800 (PST)
From: Gabriel Changamire <gaberashawn@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Dan Carpenter <error27@gmail.com>,
	Sudip Mukherjee <sudipm.mukherjee@gmail.com>,
	Teddy Wang <teddy.wang@siliconmotion.com>,
	linux-staging@lists.linux.dev,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gabriel Changamire <gaberashawn@gmail.com>
Subject: [PATCH v2] staging: sm750fb: clean up sm750_hw_imageblit() kernel-doc comment
Date: Wed,  2 Dec 2026 08:12:48 +0000
Message-ID: <20261202081249.9303-1-gaberashawn@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The @start_bit description contains a stray ">-----" artifact -- a
literal copy of an editor tab marker -- that leaves the continuation
line "0 to 7" garbled. The @fg_color and @bg_color descriptions are
also missing their closing parentheses.

Replace the artifact with a plain indented continuation line and close
the parentheses. Comment change only; no functional change.

Signed-off-by: Gabriel Changamire <gaberashawn@gmail.com>
Acked-by: Dan Carpenter <error27@gmail.com>
---
Changes in v2:
- Resend as a standalone patch; patch 2/2 of v1 (removal of unused
  ddk750_reg.h definitions) was dropped after review.
- Collect Acked-by from Dan Carpenter.
- Rebase onto current staging-testing.

v1: https://lore.kernel.org/all/20260913040140.4517-1-gaberashawn@gmail.com/

 drivers/staging/sm750fb/sm750_accel.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/sm750fb/sm750_accel.h b/drivers/staging/sm750fb/sm750_accel.h
index 6db54c6526dc..a0fda56d955e 100644
--- a/drivers/staging/sm750fb/sm750_accel.h
+++ b/drivers/staging/sm750fb/sm750_accel.h
@@ -223,7 +223,7 @@ int sm750_hw_copyarea(struct lynx_accel *accel,
  * @accel: Acceleration device data
  * @src_buf: pointer to start of source buffer in system memory
  * @start_bit: Mono data can start at any bit in a byte, this value should be
- *>-----      0 to 7
+ *             0 to 7
  * @dest_base: Address of destination: offset in frame buffer
  * @dest_pitch: Pitch value of destination surface in BYTE
  * @byte_per_pixel: Color depth of destination surface
@@ -231,8 +231,8 @@ int sm750_hw_copyarea(struct lynx_accel *accel,
  * @dy: Starting y coordinate of destination surface
  * @width: width of rectangle in pixel value
  * @height: height of rectangle in pixel value
- * @fg_color: Foreground color (corresponding to a 1 in the monochrome data
- * @bg_color: Background color (corresponding to a 0 in the monochrome data
+ * @fg_color: Foreground color (corresponding to a 1 in the monochrome data)
+ * @bg_color: Background color (corresponding to a 0 in the monochrome data)
  * @rop2: ROP value
  */
 int sm750_hw_imageblit(struct lynx_accel *accel, const char *src_buf,
-- 
2.47.3

