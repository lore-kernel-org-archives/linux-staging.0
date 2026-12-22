Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934229;
	b=b/98uapsvOJA/FOllVG5+grNDJQbflH2Cl5kbz/fL2SrlstCyzXMJNIV9u5sFfEickIl
	 NG6IYUgsdgWFgEfTCvXyi8jvyS5QBvdFn9oE48yDn3N+PkUUmAhLxEYrm3JYx0r7d/+Ha
	 fgu96haCCF3dEe+D3TMYEpbVleYUKt51YL4+EKZwpbGCQ1oxjXh2kHViEwK9INpf+z8op
	 1PZLLIu3OjmI4tqwRGG1i4fXh5HO6VsUImAJmZZF4hKJeXcyREHZZS6MYXvpqliVGvsvw
	 sMX7Pb2N4yySvRtUO9CoKUHBDiDJZpEcsLk+VBNoYQobp/hpPFus8hS8C5F5tmXbuFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YWV0Ka3SYeOIKBZVHictOduk7Sp8fd8Iqw24LRZcq4o=;
	b=H6iRhmLgD+Z5ax4/uIUvvngR0heJMAGDr/b4fA6BB0HxyOVJKziTfyxbXXHxarXyfLAT
	 cwfrB3miNOTFmh45+/+XLNiBMTc2SVkuIBX8Fjgh0xc7j6S6JnnD/GOXxwWrRdFwNgqdh
	 o4WmVYDq03/51/3f2Q7/YqaS/TUuMtgLHm6OxlVHI6gTFXcUMYR36PF/4vGO/W18kUVUI
	 DMYcSg62xaYDXQjb2TioS65WxKJ22E/24u8oeoBWbkk4340M6mv9RpXUIBIw+yv0lwg4Q
	 anlaIIktveLt2Yq7y8iDvhrnVAClg2D8qIjWukCwGdTINd1szRc6wWaHd6A9NTdNJng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LPO4qagh;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B603606A334
	for <linux-staging@lists.linux.dev>; Tue, 22 Dec 2026 10:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B603606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LPO4qagh
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so284586f8f.2
        for <linux-staging@lists.linux.dev>; Tue, 22 Dec 2026 02:10:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797934228; x=1798539028; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YWV0Ka3SYeOIKBZVHictOduk7Sp8fd8Iqw24LRZcq4o=;
        b=LPO4qaghrDSHK7jb7E4pvWeomGezhcAPxm/stFSFYA90tHDaJJGZLMY3y6b8PAH3vt
         MyoSSmRUCZ3lHDB+D4lVvU7TLa/9jmZ+6xV5K73ZkIIqViJ/vcqieF92uoSt0iVBLFpR
         HRziuTCawOgvUiS2QoG55WtsDooZyaXNa1E4DSy3tmTp7cclklKFwILhtwFVMs8VVSfq
         ZqnyJMiRiUAbvEL/OiMMZLNkiXd2awLb4FX16kW0ijitxam3Nhpx2uXtzsHw6lu3y9S9
         bcd8Kz9vtOvB9I8uDr9RGHAdjy/n8bZbcwzFykMis/8VR50w4DcJ4XA+D1VVbQ41NMxx
         B3Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934228; x=1798539028;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YWV0Ka3SYeOIKBZVHictOduk7Sp8fd8Iqw24LRZcq4o=;
        b=1BAMn4p0cUbB8yjXaZt31qOS9fhuSevk5UZnreE0rBsSgA34hyzo7tJXCf87bKd3c1
         CJh3/0TCj0/be97DxG147NSbo8cFIaHHluAbz73UuBLxwNO80gA9Bu0OiY2qhzFlS5DF
         5UWMyureqlw08mrInhy1KiajkYw9Uz3oYyug85neL9zq/7fEKfremiISwKff2MTF+iRf
         8ToCQ+mSPuJ94d3IDYauaYwkuiFcPE6gcdgpeFcaXaOgJkxYQKvNukj7Aus1fWhg/Kfr
         fGZRXHlXbqQusasMHJes1O6G5J8wF2SrqDlb7q1ZuD6Cb1FF9mQhA6LRiBtOcIsNBpg3
         Nbeg==
X-Forwarded-Encrypted: i=1; AL+hErGXV4uZ1c2da6+R8H1IeDUgWWqSzAJd0k1jK76iFVVMSIVjfbd768ncbJcZf0oh+WdI6oxfzB6XffMHbMoW@lists.linux.dev
X-Gm-Message-State: AB4q+uE85iP2GusEyx8EBS320/7frxF4Kz7Id2bOPmD4RcAKVe2kaACX
	B9c264LHwqeUSJTsr6LNAOCEDOZ+Nq1dPaPNKxLJT6dwZQ0NKlX4/jX3
X-Gm-Gg: AZFdTZeF2UB3tPGO+7ANMIqTv2pQy4ajF5dX2t+oBiZS2ErfIyUCv0QmnpEszcRGSfk
	hvZnubyeqPY2Qd0g/EEIVoeQNb5fRVCedWnBn208Wn+whTxLIKLg2Fz7+GKrjK5D69SuijYZUz6
	r3Asd28NzhNZwkChOHTduUjcviCcKZ5y4PUV5J+TCnH1Z4sJjENBDurlThi4St1x0gvxw2llwGq
	eIxP5mQAcic2jKqkP7GNe2/fG/Cnkwg5bhusoWDxO4/Jw4IdjhTB4VEJ2YpminnDaYO9dcCC4hh
	+l0aS0gxeencE1camKoRHHPlTWMdsDFNABhlaxMYoVu5w5xn2uBEIGFI+afoBA/wL+zo6EJXVmS
	wW9eJIcj2VGNXSXEpMayl0D5F4pYcl0Mys9LS9mUMJC3Hl0Kh/l3bkBznmIvpvMhGQ5ESNNKdt6
	w+cE8OqeD5Yo+/xjMiNJumw7DHykict4QjEuGmadH7a+l98jJ5w6yheaYEGGGay8JWoSwVPdvmx
	tz+3oq1u4HGc8DdwHVI3CaQaIkcImX9IZOxmQGa0CGWpxQwY0d2je5WfKJ2pgnxe2AnZJFSSRMn
	CEfaS6b/ygXO0qZ8kLEQqxB/0quB/NwE4QK5+viRxNBlE31Fjat+MTXU6HYU7v0XVXNbhB4Sgw=
	=
X-Received: by 2002:a05:6000:2210:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4effe7bd249mr2891831f8f.29.1797934227504;
        Tue, 22 Dec 2026 02:10:27 -0800 (PST)
Received: from mimi-cachy-NB.fritz.box ([147.78.241.59])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0307sm22415707f8f.43.2026.12.22.02.10.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:10:27 -0800 (PST)
From: Mia Kehl <miasophie.kehl@gmail.com>
To: gregkh@linuxfoundation.org
Cc: sudipm.mukherjee@gmail.com,
	teddy.wang@siliconmotion.com,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Mia Kehl <miasophie.kehl@gmail.com>
Subject: [PATCH] staging: sm750fb: clear old address when panning the display
Date: Tue, 22 Dec 2026 11:10:15 +0100
Message-ID: <20261222101015.21416-1-miasophie.kehl@gmail.com>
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

hw_sm750_pan_display() ORs the new start address into the value read
back from the framebuffer address register without clearing the old
address first. Bits from the previous position stay set, so panning
ends up at a wrong address. Panning back to offset 0 has no effect.

The FIELD_VALUE() macro used to clear the address field. This was lost
when the macro was replaced by open-coded register accesses. Clear the
field again before setting the new address.

This was found by code review with the help of Claude Code, which also
wrote the fix. Compile-tested only.

Fixes: 4463690afc06 ("staging: sm750fb: change definition of PANEL_FB_ADDRESS fields")
Fixes: 7ea833df30ad ("staging: sm750fb: change definition of CRT_FB_ADDRESS fields")
Signed-off-by: Mia Kehl <miasophie.kehl@gmail.com>
---
 drivers/staging/sm750fb/sm750_hw.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/sm750fb/sm750_hw.c b/drivers/staging/sm750fb/sm750_hw.c
index 4dfa1cb6b352..468ae39673bc 100644
--- a/drivers/staging/sm750fb/sm750_hw.c
+++ b/drivers/staging/sm750fb/sm750_hw.c
@@ -518,11 +518,13 @@ int hw_sm750_pan_display(struct lynxfb_crtc *crtc,
 	total += crtc->o_screen;
 	if (crtc->channel == sm750_primary) {
 		poke32(PANEL_FB_ADDRESS,
-		       peek32(PANEL_FB_ADDRESS) |
+		       (peek32(PANEL_FB_ADDRESS) &
+			~PANEL_FB_ADDRESS_ADDRESS_MASK) |
 			       (total & PANEL_FB_ADDRESS_ADDRESS_MASK));
 	} else {
 		poke32(CRT_FB_ADDRESS,
-		       peek32(CRT_FB_ADDRESS) |
+		       (peek32(CRT_FB_ADDRESS) &
+			~CRT_FB_ADDRESS_ADDRESS_MASK) |
 			       (total & CRT_FB_ADDRESS_ADDRESS_MASK));
 	}
 	return 0;
-- 
2.56.1

