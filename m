Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797507711;
	b=toK0HVmBr9d+TBwEao1lxmQNqcZPa29pp8ctyIM+jW2zUgiGnzQ9ssM+wmqcsf4/fuQH
	 rLViCkdjTZlS1S5vG6HXM4WeYwyImYzDV9592i+665FacnUqplL3zq2A2T5ji78ev0wxv
	 I6ZgqZgD16VVBn0l35qxAiWw2t657sDLWNq2PXf3LNUAkXXO7Xshu2Ko6K5OWSVGQ1j7N
	 Sazrc/IFWbTuzU9C0hzLIaE3S/50gJKf8RnUPekl6v8XLAUiODF04KizOe2m13dSxU5Of
	 S9Ibk/Cv8uKUc0lmU3PAnZBvnH6R56RQNkNHULNtf7eJWLkhMJqcDqvVIpcyiNwhJpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507711;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q768FWqh9nMWXEf1EKJZ91F+GzjEeD3YDx+e7ZDxvKk=;
	b=2MG2IFhycc6vpgylUxxbZSkWcEXtrAfZhOAbPOhCdWWhKmeo0493CMijbXlPBfVg/GCo
	 zXy5sC4HcdKOia2YsVAMNbtJHZqe+C8X555olGzKSOpj5/2fj73+5lJ+dls+4SeWBKgrC
	 jWqdt7uMGOj9lbhy97gxchGed/XnClCwro2lfG9GkvxR4kJAbVXYXyEIA+sKmz3FP+0vF
	 cEs7ejCBZuPThHuqGdmZPIQ41XJ8nflYA63uN/QOf5UW4hsVMqdbLj9rZSE+b6NLEdNZm
	 0fAqsRxkahzxRWCCl3yYf1RG72zL1OeKGjFWVtKvzqPjtACFUmdiJUmPGXLJ+VhBIuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4y8SLdn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A594606A334;
	Thu, 17 Dec 2026 11:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4y8SLdn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797507710;
	b=ur/pf/XlWLik7IjIFn/kKsiVTSDnnswz74ykB/e1bEEFgVTt1r00H2gkgXsteAXcs4nL
	 eGeAqURQRtWRsguce5f02n0OwgeL+CUDO9xp50Si14PMWjpDVdNuzm5GB61i1GBFZNQKL
	 X5JskvtNBB/mb4ocWcVz/y+FnWre3HYjmasnKseKg7whQCkOPEWV7umQE+V2nQT+ehoYt
	 zrNngzL/QfYMQOARsR6Q8/f+cCH7Gr7fCyQao4uV6lsY0ED1bAHhD+q8dXIvG3RDJXV2A
	 cAEwBGo0/0rERxR68HHMtf4RGInlIQgq1ys9jxfYWjG75dHqligx7NsUxhPyLs8GdQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797507710;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q768FWqh9nMWXEf1EKJZ91F+GzjEeD3YDx+e7ZDxvKk=;
	b=BrTv5SIHxBEjfWkuF2aaxHiWFWr3I/nlmoU3kGwCrfBTE0DKOR+tpITEKE+nz6vsAfw2
	 ZDbU0XYSuYwmMW6wKsiKumYAHbEuR8nRyUU7kbM3kvffKvPcYjNHuqbrtQhS+g0kll6/F
	 DGaduhwf211hRNuPMUoeOtH9BTu3aFB0Ug+OsNwkNgfTEqdFZ441SEnlJSN8OlgjVRndG
	 JDthBCesuw/VplZ3utjjMMKDJEfvFEw7YpLa31OcY8PYRvmY75TOk73nhZzIdF0fmmmLt
	 R9eLgh6S3ndsoTxbU9R+nCu7EXn9N2ILj03hjQeyNcwla+7t3uSxOicXjm3/O3tGtWA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4F8B21F01567;
	Thu, 17 Dec 2026 11:41:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507710;
	bh=Q768FWqh9nMWXEf1EKJZ91F+GzjEeD3YDx+e7ZDxvKk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=c4y8SLdnk4s4w/Y8GasDj2Hd2fgSyrF9/x7LKvq/lRNfpzCHNYg62lKn4jQvGuf/E
	 CWR42O7ktPva1mKZapaHLk+96KYqHGdALF4PVdUgwecCBmLoBAH4pjzCzBKsM6zgtf
	 TqsZS8WQl7CoSKeJUkBISHWsELugjrSMCsGjR/rCr+G2yqgvH65qIFCADyZkKGY6WR
	 5xhkSDGSp74n3jUbm0LR1Ip/KOHBx1DNi4QKVaqjVIwtWPtvNIs7iCvY6lvGz2KuO3
	 oBa35nkWwwIdOzpYqORoouk20mEO3L9MO5owWrCnV4rpwbPBReR6wOcyjx8pfzMl66
	 uThxIMU0AzGcA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A656554BFB;
	Thu, 17 Dec 2026 11:41:49 +0000 (UTC)
From: =?utf-8?q?Jessica_H=C3=B6ck_via_B4_Relay?= <devnull+thedirtypanda001.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 12:41:40 +0100
Subject: [PATCH] media: av7110: rename SendDAC() to av7110_send_dac()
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
Message-Id: <20261217-kernel-fix-av7110-send-dac-v1-1-13cd0ca1705d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAHPKI2sC/yXMQQrCMBBG4auUWTvQiWiJVxEXafKrY0uUTFuE0
 rsbdfnB461kKAqjU7NSwaKmz1whu4biPeQbWFM1udYdxUnHA0rGyFd9c1g6kZYNOXEKkcMheS/
 e7yX2VAevgpr95ufL3zb3D8Tpe6Rt+wBDkB1OfgAAAA==
X-Change-ID: 20261217-kernel-fix-av7110-send-dac-a5d9919931cb
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
 =?utf-8?q?Jessica_H=C3=B6ck?= <thedirtypanda001@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797507708; l=1864;
 i=thedirtypanda001@gmail.com; h=from:subject:message-id;
 bh=B1kiXU83ZrMT3mkoKUkz/CgeG8ahoKosDi0DGs1nt9A=;
 b=LdraWI5m/vfLtHy3jGyqCxMbPIW7KlxM/UtcmtnBZHu3waQu99o6YffgZvNlhGByXsSw8rlvV
 Ikh2pBuZGsEA8nM/IBVbfVhTN8vy/JcNCfi0QKF48uv5cHAZIacGmM1
X-Developer-Key: i=thedirtypanda001@gmail.com; a=ed25519;
 pk=r3RWSQDcZ1ZPSZzOZaryoWMxxfJPBDViV6zfaRNeO6Q=
X-Endpoint-Received: by B4 Relay for thedirtypanda001@gmail.com/default
 with auth_id=1840
X-Original-From: =?utf-8?q?Jessica_H=C3=B6ck?= <thedirtypanda001@gmail.com>
Reply-To: thedirtypanda001@gmail.com
Content-Transfer-Encoding: 8bit

From: Jessica Höck <thedirtypanda001@gmail.com>

Rename SendDAC() to av7110_send_dac() to follow the kernel coding style
and avoid CamelCase warnings reported by checkpatch.pl.

Signed-off-by: Jessica Höck <thedirtypanda001@gmail.com>
---
 drivers/staging/media/av7110/av7110_av.c | 4 ++--
 drivers/staging/media/av7110/av7110_hw.h | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/media/av7110/av7110_av.c b/drivers/staging/media/av7110/av7110_av.c
index 22f1335d371b..6840a0085581 100644
--- a/drivers/staging/media/av7110/av7110_av.c
+++ b/drivers/staging/media/av7110/av7110_av.c
@@ -304,10 +304,10 @@ int av7110_set_volume(struct av7110 *av7110, unsigned int volleft,
 			volleft = 0x3f;
 		if (volright > 0x3f)
 			volright = 0x3f;
-		err = SendDAC(av7110, 3, 0x80 + volleft);
+		err = av7110_send_dac(av7110, 3, 0x80 + volleft);
 		if (err)
 			return err;
-		return SendDAC(av7110, 4, volright);
+		return av7110_send_dac(av7110, 4, volright);
 
 	case DVB_ADAC_CRYSTAL:
 		volleft = 127 - volleft / 2;
diff --git a/drivers/staging/media/av7110/av7110_hw.h b/drivers/staging/media/av7110/av7110_hw.h
index 3afe474da871..a2706a5d3dbc 100644
--- a/drivers/staging/media/av7110/av7110_hw.h
+++ b/drivers/staging/media/av7110/av7110_hw.h
@@ -445,7 +445,7 @@ static inline void ARM_ClearIrq(struct av7110 *av7110)
  * Firmware commands
  ****************************************************************************/
 
-static inline int SendDAC(struct av7110 *av7110, u8 addr, u8 data)
+static inline int av7110_send_dac(struct av7110 *av7110, u8 addr, u8 data)
 {
 	return av7110_fw_cmd(av7110, COMTYPE_AUDIODAC, AudioDAC, 2, addr, data);
 }

---
base-commit: 75ac49dbd67ae4054bc6e9ec7174b1fa9f0372b2
change-id: 20261217-kernel-fix-av7110-send-dac-a5d9919931cb

Best regards,
--  
Jessica Höck <thedirtypanda001@gmail.com>


