Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795904962;
	b=PfjOJoggGd28OcMaxjpktoXErfLQb6KutIptUDOL0MZeZWbENy4qkx1nF+xKWdLHo8J2
	 u6lE7M0llJpNvNTsTu8SB/4b5NevdY2vImj+S5y4kA+f9WMzRBXL9RU9SWm6mLFUJ2M1p
	 lT7EK7O2qz0Ft+3u7iQT+LmlEwWlHjQjMgbBp5KQYGC8h0aYdlibIwflPZOTSRoeG1I3X
	 k2R8Fkmjs/6Y8CxUrPoO4SRY1mbC9HvzFzGqKB1uf0OuwfEgokDRDfOOeKu5uvBW85qPx
	 ptbUPDuCdefUeBxHD9noYC0SOvfqmBdpvsCOaqCQKdra8ncIBLZy1SSoE9njwAZNBlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795904962;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=niZpSSzHuQSGIm3t9++75ZFOcGkVXxjeblTkzBhWAXQ=;
	b=S9bLUHRD1FTFFiELNZzhgJ0l3Gebd0/fxmsWd1kGtIzKiWFmFTkYrp568ZQL3EPrzpU/
	 RRWmwJWpYS5BV9DCT8rtqhDS2hEsyGAWiJuep1LAuobEJeNX+2o9V97Wi54tmXwSz+F7v
	 FuMG4EXsMqhVC4PFtthGLaAcZFyUcDDODmIPG54Un/KPk57++yqgrbMmxI5WNOXHt5HN4
	 Aa/mhUicM78vtwdVP550InNutha5kn+ecERC6NaRhUTqx6JOMZTeSmhzDl3EU/vouhbiO
	 WFixJasGgclhgjE8sNx7RXobhnzIs9E5NTAB4HaN+YgAdJbgEMmOBcUDIhl/iUALabg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X8dtkvGI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4128606A323;
	Sat, 28 Nov 2026 22:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X8dtkvGI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795904962;
	b=CBqWcFdeJ+pc+Clip/q4HRbcCythRG9rOmHej1VOcWPKQStzDXzW/cITY0wSqwEF/y0F
	 BJvyFk5B3Jr8htYoOClNvdYr/uO1vfJR+2qi0YIRIwP21FbFVsLAGaLt3dgadORLIbug5
	 kysw7Z2yIT82CaRBJvSRT7N2pvtWvNcEkio6ifOukF6SCmINS0io9atjHCuRMge0w+INt
	 p6IZoThr4EcRMcy2U9CA2WE0pwRFiSwZb4oO2GD6WifKwp+jgHES/ZBmQiRsclSWKcbky
	 +rmRjip+1As8ytw1evxbD7qQtXNBLMFBw/c4QrKTdlItazabnxro4XRyvosNprbQa8Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795904962;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=niZpSSzHuQSGIm3t9++75ZFOcGkVXxjeblTkzBhWAXQ=;
	b=jiCqNKVaCEIdvNkyRmBWwMrl9AaPAQQ/pdgdqsolJ31WxURZsbQw+Tfa/eecTPetLXWV
	 NX4NEp8RFuZMA16yx5p7SHnumGoIL/xWdFhu3tTBQfiO5zedHfOt9exHY+PykRaBA8qKN
	 FzhkXlVltqE+v2pPN1OeiHiOh0P6SajuY9zcI9S/VyCJgzbnUVEYLSgKltOVQSdpPix1T
	 pbUewCTF+YxWw59QbLubvHKQUcRo/TKdAs5OCe0u9qAnwnaK1fBWVAZxxurhmCmuEsDcZ
	 Jcg8jVmxYu93zpMbjkO/1SuVYjBIMV6vhACIxi1eGQjnzPPfTvMN2UgAhf4wdwyJMXw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D021A1F00897;
	Sat, 28 Nov 2026 22:29:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795904962;
	bh=niZpSSzHuQSGIm3t9++75ZFOcGkVXxjeblTkzBhWAXQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=X8dtkvGIghZd3Lo4zmXk7wh+57ugmRbxF78SfY/nHub/JmpgU3RwJIOMnpXkehFel
	 UfvZUYS83oEgcExXHts6i0B71D8QrR62uiwIKQPmghbVm2DC5P+ROO0a1Ab5Wq3LTy
	 PvIKnUb4D9HLy9DBOVm9e0MqKyfuwYoUr3YAGJ9+1wfhURW2j4p06y7UKRHUZcvmq8
	 kKjVWZbGH2lfT1XlMaNNkeHoTKL9eSPcff1uX+M2MMhuIDxStcmT+EjOHC/4quMzk/
	 AIEplE7UUtQ5vDEqI0RtfvHnSFSpztyoJXEgF3EK2f+0KWoavasgMzvHeK95/AZ0IR
	 Gch2V4X7A3H8w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 62AFA4E283;
	Sat, 28 Nov 2026 22:29:21 +0000 (UTC)
From: TAKANO Mitsuhiro via B4 Relay <devnull+takano32.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 22:29:21 +0000
Subject: [PATCH] staging: greybus: loopback: change async field type from
 int to u32
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261128-b4-greybus-loopback-async-type-v1-1-62d4f672376b@gmail.com>
X-B4-Tracking: v=1; b=H4sIAMBVC2sC/yXNQQ7CIBBG4as0s3YSwaYSr2JcAP5W1ABh2kbS9
 O6iLr/NeysJSoDQqVupYAkSUmxQu4783cYRHK7NpPd6UEobdj2PBdXNwq+UsrP+yVZq9DzVDD4
 YowZtLI7oqUVywS28f4Pz5W+Z3QN++lZp2z4CbCOiggAAAA==
X-Change-ID: 20261128-b4-greybus-loopback-async-type-3881628ae7e4
To: Bryan O'Donoghue <pure.logic@nexus-software.ie>, 
 Johan Hovold <johan@kernel.org>, Alex Elder <elder@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev, 
 linux-kernel@vger.kernel.org, TAKANO Mitsuhiro <takano32@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795904960; l=1577;
 i=takano32@gmail.com; s=20261128; h=from:subject:message-id;
 bh=hEIHRl+yDwUff6IBCu0V1F6pBTI5WLE8GFz/BWgIh9w=;
 b=3nMnKGx25fvIwZbHBMU0IY1wYVZ8/QXwesEghotsqeAXvR+4P+L0epQc2G6V7dPlW4RYgurNH
 R2RPGoo/hwLAL0tmq0RWeInaiMdkAVyleUW+rpxRoFanILFi95jESWK
X-Developer-Key: i=takano32@gmail.com; a=ed25519;
 pk=TRagOzwhUH617+mf3t6zOBDec87yxkHafrF76srBcI8=
X-Endpoint-Received: by B4 Relay for takano32@gmail.com/20261128 with
 auth_id=1682
X-Original-From: TAKANO Mitsuhiro <takano32@gmail.com>
Reply-To: takano32@gmail.com
Content-Transfer-Encoding: 7bit

From: TAKANO Mitsuhiro <takano32@gmail.com>

The sysfs attribute for async is defined with
gb_dev_loopback_rw_attr(async, u), which uses "%u" in both
sysfs_emit() and sscanf(..., &gb->async). However, struct gb_loopback
declares async as int rather than an unsigned type.

Change async to u32 to match the "%u" format specifier and the other
unsigned attributes in struct gb_loopback.

Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
Verification: compile-tested on x86_64 with CONFIG_GREYBUS_LOOPBACK=m
(make W=1 drivers/staging/greybus/loopback.o; 0 warnings) and checked
with scripts/checkpatch.pl --strict. Checked against linux-next
(next-20261127) and lore.kernel.org for duplicates. Not runtime-tested on
Greybus hardware.

The change and the changelog text were produced with an AI coding
assistant (Gemini) working from the tree; I reviewed the diff and the
reasoning, and I am responsible for the submission.
---
 drivers/staging/greybus/loopback.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/greybus/loopback.c b/drivers/staging/greybus/loopback.c
index efc69c10c..02bd8261b 100644
--- a/drivers/staging/greybus/loopback.c
+++ b/drivers/staging/greybus/loopback.c
@@ -77,7 +77,7 @@ struct gb_loopback {
 	struct gb_loopback_stats gbphy_firmware_latency;
 
 	int type;
-	int async;
+	u32 async;
 	int id;
 	u32 size;
 	u32 iteration_max;

---
base-commit: f93eb7cfc4bfa5d46340f360873726e3e77f2365
change-id: 20261128-b4-greybus-loopback-async-type-3881628ae7e4

Best regards,
--  
TAKANO Mitsuhiro <takano32@gmail.com>


