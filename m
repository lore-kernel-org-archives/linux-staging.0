Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592347;
	b=zbw2g8N0lCvAUBKO5tI59fFBD0XvXdtssmN+AxRWHDREEPofe175oOUuuwe0RaGbC1g+
	 oUNNttrdFEg20Chu/+lmmHK3FvXj+I0QFb2nmkgNWn4cnflMJQjodJxw8jXBKbhGSYnPr
	 5kLHMhqL14gB3+P5dZjwA3t9ueQOMp43regSWSDJCJsoOTQE7zA+tj9d2QgpL+S/a32yl
	 khn3kp4tHhEJlM49HpSN/MI/TWIQ+WNFbKjuQOoMPgzzAHOqiuyT1tWcW/yaqChKUkMCY
	 ZfeTH3LDCJMvBtdOfoILXEhZE2Vj4n/iiPvxcnBOArrtBo5MjYX5BB/KoBCz+4DzfYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VvzBHZ6NOkL9MPg16g0ZfzKSjEvw2jOB70ltWRgGHCQ=;
	b=Dm5zNWWe5TarJZD4uANGpwWfPOwg09Nfrb7npj3dVliGFOeqg5UnPTl+zdLJGH53ymbf
	 ZcsBoJ9xzg/Se1PmIzZeAchITAy2XCgZ/VJUu5lpTrROcuTDy2kBOFmXXD+4fBA4o+H39
	 mwUmT1iD6HC2NwpN4W0ljwfKCgeoD7GHxqaYLEVs/XSKRL87/sz/Eb1mOcf3ENaoUMW6Z
	 pBxBt5ijIuHImnJNYxFJ57/iNf0vy54iMj/hDLIu03KBoqhqOLCOBJW1EcBGX7atAdaMR
	 3sQ9nUswTjykhLFNzzeHeM/n3MLhxDmspuR0SJ7YoSqKCJm3+5EkWqO9F3WPF1m9g5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d42rVK88;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 930C0606A324
	for <linux-staging@lists.linux.dev>; Sun,  6 Dec 2026 21:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 930C0606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d42rVK88
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so2235292f8f.3
        for <linux-staging@lists.linux.dev>; Sun, 06 Dec 2026 13:25:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796592346; x=1797197146; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VvzBHZ6NOkL9MPg16g0ZfzKSjEvw2jOB70ltWRgGHCQ=;
        b=d42rVK88E3QKKEyQqkCNAmUVh/YlbgS7Whj8Qhvox4YkIC66gNgrPj4HyP8pAHyEgx
         iY1WfX8DnGM+37RZnJyqsWNDAKVPBlIig0pS17wMtK2xAPE/b/DBI0o6oCIZ2UkmXqva
         8IHhKbXRvNqJ0kA8TRRq75G9bR6rwDweTfjIOh8nELWGtU+P7GeZdY01uXzgMZQ6FoCQ
         40lR6x+7AYuBc1NecLU3lBIY/9BeXPv09djjxzMF8GaukWl7cYuU5xj/2Or9AghnIr7r
         KfWZ8RFGXsW1FNLHSEsawMmTLz+HhMaAsQrszUSyaJ7+B+P6YmqQ3LDf6muhHugUX6JD
         KZNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592346; x=1797197146;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VvzBHZ6NOkL9MPg16g0ZfzKSjEvw2jOB70ltWRgGHCQ=;
        b=C20O4XDhj+riC9wAf3AJxm4XpNAxg50V6AY6x59Hoo6kGKfkiJtmr8H7MAG4w4tJIm
         R0S7ILzQjX7ASjFgGCI0aLnX39IEX4j0ARtjZyzwqrV2Fh4Mh1S/SwF0Ma9PqdN2jrD3
         yl7J758ZqsTXnw2s0XvJVEMbr4sFefiADyJQdwFLz8aKuVMsllyP/IQ/bmmhG26PfKAp
         U+GRDcHZBTtIhIqSEoZ51hBmpv+LugcEf6GLEihkVN4dYw/XZM41DpGeCDWOoBUP2VcQ
         806VKn0ktscilXYQpVzSFGzouzofbF2Wo4+6T282wcZ1ORxkiXZLBbwuHRJybHcpkAsn
         tg/w==
X-Forwarded-Encrypted: i=1; AL+hErHPBulceVu4fOpND8PVGIFBuCQlm+IrlPLMAJEGNuEwAT8lYePUJ86IKRV0fVEe0pS/abAKW+m1GE3TFJZm@lists.linux.dev
X-Gm-Message-State: AB4q+uFjoMXr3iNPIw890aHu/NOvpSYBpTWKSk8idvaTZZ9azxeHGc+J
	eFbHiWP8ysxasb5p6XAWBl9MmimWkPdrmdFlmfDYvSpYZYkFrJlvNiPb
X-Gm-Gg: AZFdTZeyLU4hBLlH9dQSjYYYysHAPENn0/N3ldwVrHCTWwEJyJxOUANEQbFYz1WFR6h
	wtIVnxj5w+cILDBH9wzMqzKAwFxKxPsIO38P0Rkx94tE+NQIDIWi4pGVFLEJG7hnviepYwQ8uyo
	l/9fh4yUnxhdDomDb0/IGMZgpVAGe+T7WQovk13es8LgLr53FnCsQKXFrx9mkHKYVKpMTK5vRGR
	k1HdjZ3p3GXNTMe71NvFVyu7+e+ptaWElI3uI1bKLddkS0GYLnTlIsBgm33uKX3/ryCTntizfLb
	ZXske+VkOtNkNnF7hylPXqnOYbml7k5XQaB0iqwhVEhXC/0DFb/IT6JDUJnpYyzLeuHRfCPzS6h
	u+2uhnHLpxTepqBU4NnmT3whjMI0sZsUokr1qSe4IpuZu+TUEr1x8n92gL/xY5OCw6TqSxNaN1j
	WseSJJ9I9NBd409n+sDR5yLt0N1/q7bgJKyzAHbw+wu5KQdOL7jgCvthbeE0c+Dxa+bvO/CDAyo
	6P4VBX3Vt61EiDN/sdIPPvI2AgnJXvHoidmeaeQLKzwME/I8sITvTL5H8dw7300wrENygKE6niy
	b1O3BhoCc2r52dZdL9MGgySrn1rPmAXMhBthowaZZbvatemfTXpl5FTL58wWLVNyFsONO+OJY2l
	RguwJVTse0tFRfmoUiFvaA3DppA==
X-Received: by 2002:a5d:5847:0:b0:48e:870:7791 with SMTP id ffacd0b85a97d-4d1ea1d5a56mr18855903f8f.26.1796592345480;
        Sun, 06 Dec 2026 13:25:45 -0800 (PST)
Received: from localhost.localdomain (55.red-83-35-21.dynamicip.rima-tde.net. [83.35.21.55])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm20031651f8f.59.2026.12.06.13.25.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:25:44 -0800 (PST)
From: Antonio Arias <antonio.arias@gmail.com>
To: Sudip Mukherjee <sudipm.mukherjee@gmail.com>,
	Teddy Wang <teddy.wang@siliconmotion.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev
Cc: Antonio Arias <antonio.arias@gmail.com>
Subject: [PATCH] staging: sm750fb: remove unused v_cursor field
Date: Sun,  6 Dec 2026 21:11:59 +0000
Message-ID: <20261206211226.40162-1-antonio.arias@gmail.com>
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

The v_cursor field of struct lynxfb_crtc is never assigned or read.

This is part of the "refine the code and remove unused code" item
in drivers/staging/sm750fb/TODO.

No functional change.

Signed-off-by: Antonio Arias <antonio.arias@gmail.com>
---
Compile-tested only; no SM750 hardware available.

I am working on my first contribution, I appreciate any feedback, thanks!
---
 drivers/staging/sm750fb/sm750.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/staging/sm750fb/sm750.h b/drivers/staging/sm750fb/sm750.h
index 32f58bd7b547..e6dbaa153120 100644
--- a/drivers/staging/sm750fb/sm750.h
+++ b/drivers/staging/sm750fb/sm750.h
@@ -110,7 +110,6 @@ struct lynx_cursor {
 };
 
 struct lynxfb_crtc {
-	unsigned char __iomem *v_cursor; /* virtual address of cursor */
 	unsigned char __iomem *v_screen; /* virtual address of on_screen */
 	int o_screen; /* onscreen address offset in vidmem */
 	int channel;/* which channel this crtc stands for*/
-- 
2.47.3

