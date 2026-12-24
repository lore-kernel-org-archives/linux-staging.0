Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105985;
	b=crVzMeRNe1aEI+vNdc0O7kDQoF0sKTayRmv/lPnktBVsM1vWOCAJjbwvxatF0HRlNnPT
	 eEEmPvT/bIxfaKqfcttmGL+hNdASSlHL2UxRgJS0cqytRYrD0O8GwfcDzbJ0fRn+6IPOd
	 8O3bJt9oBX4o9mMClcF8RCru84Xg/u471xE4XoEQr1F9EtUj4IvpNeY3fDOA8kg4VyvK4
	 UcehBacd+mpxwhArBpMNVV47rPupmuQIQBvkqu5p5bRXi26rIJAs1Hw4UmYoFh/Tzjwu9
	 bp4MZU4Tdjgzzpwq/FFElXpJU0LZvLYysjPlyhv4QumWyZv7TXHJtLIaoudkXF9uHww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pucrjNaU8RbiUrRO3ATObBTNTQ/jYIW+0U4ddwg9Sfs=;
	b=iX9HcmbnlraLzbyZMB+s/7iQumWI5pPRJ5fch8mLcV36IkGbvgkZSVfebFqdjgsCu8EA
	 D+qoWZP8iDOQXDVdpGdKBL01T5bKmC3XoAIgnXs7j3v7dLvSkDVBaPbyaltkBn/LT1xCN
	 g0bV6DoekZjGdNFzAfHmDW3LUuJaa57mnj7y85UMpkwO3jW0Z/gguDZO1KV1V31xAEsIN
	 zd4sezhs9nFWsZeocaikfLn6jmhSnwAjUDZGG8/xpKo3IwKuQz19v07GMbtk7lbpFMCxQ
	 e4F8K9JCcPnNuY/pKpp1RCiQ7mfodybh5ZrMLz8rko/ilHvQTsX4JmIz+Ros6trF6Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wV0I22Q6;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14AB6606A31A
	for <linux-staging@lists.linux.dev>; Thu, 24 Dec 2026 09:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14AB6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wV0I22Q6
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso21627675e9.1
        for <linux-staging@lists.linux.dev>; Thu, 24 Dec 2026 01:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798105983; x=1798710783; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pucrjNaU8RbiUrRO3ATObBTNTQ/jYIW+0U4ddwg9Sfs=;
        b=wV0I22Q6owf04P/vhF7GZqPXaBStxftJIotxl+XGlTGs4u2TlDzSBJduPFceLyC6Vk
         xwXpRMP6QndnRjzbCLtMbeeIk7mWnQbehszYK69dwpf4e7/wKb8cPhB/jJyVc+FCwxeq
         RDuwyVIBgoUTJURP4JppDydtKdqnnP0sn4O6wdsP5ZAxrjD0uuoT7WUG4puYTYOtd9fO
         6VpcJ4hMhhI1HdMbxrJOBvjLLinUICcrw2NmvMyDNi3MemeKRsafcn76gjYfaUPz45P4
         DeR0JBctSQP0HAWmC0rA0LM1pfB2vRhCYAt+hxYtVpUgrt9oBzhsbtDB6QNP3WcaI3D+
         ZwSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798105983; x=1798710783;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pucrjNaU8RbiUrRO3ATObBTNTQ/jYIW+0U4ddwg9Sfs=;
        b=zeYjF6hndfNx2zGmoAEQ8Vx2fPl5gdGw/fB8vWemld0y5R8e8I4VimBVvUheRyzoAU
         WFuDpoDp3Ty1kzddVD30SlPQYBkDCXujYU36sRnElebxP77kxElTcX1dZyT3KAF8srk5
         6HFnZmZRmjsGgtCCUAGtoyDM1tLMWY7w8We4o8cyGMzRhqZqS0YckWKlPkfMKTI8bk79
         ronxqU9S+54PA1POHSmnLVZVC8hbiHIce5+htLWcoe8Xeau04PwuCNzoZt4r1ww6NX8X
         zKqIMAJyDUAPU/0AzKFLRJ50KYr3xeG2uTe85cJZ5FCjFnzgzAWg2x8tniJZtG8VUKi2
         XlKQ==
X-Forwarded-Encrypted: i=1; AL+hErE0rcmqSAAWgr7A4DkPeWrmYPmuffA0EAq2DGbIrOaIjmcAKz1ioiMZHpfgKkYTvO+8PCH3KRGVqUz9ATAU@lists.linux.dev
X-Gm-Message-State: AB4q+uH4UHJk7BN4EYU4xpYp+zjrYwvI1VNEkL+U/jClzdhESwoG3CUG
	oi2IOsXB1JVfc20R5b5S7/t45AksqyrNdpaVjUMeN1hINl9eeeRUkYih
X-Gm-Gg: AZFdTZfTMTrC6wgjTxPude/ry/YQnT+awqBynYcAffHo+Fovfk9VDTP20ww6BjJMD4k
	cShLuPxY0b5SZ50drnjAjrdPM4kAiOiyXu1x9eMbOO73sVWMTEZ0pkEncVEelG9AM8ZOi3KYBFt
	Rt/by++HIyYDyFuwHiNbJOgg5e1k3VyO2v0pDg+RjFfFuB005g+8yMP8+g0Yp9CzfXxP+ok9NWO
	yOYdtG80DkcaGKvqDo/SjS+ncjri1f4BcbvL1TLKny0+9NumTHHZAvUUngyaeiq+3o5VVLyW63B
	P63nCHOV3FXWBKQY2ZdoNo18yY1hegeOxNq8l9AbUtrsIS4BCsqovoSKrLILbgBTkmweQzU68Aj
	9swOP4xgfXRI4+xB8IFqO/VrIaZ7LIyNFxVuEZRR/iVwDVW6U8R4hmyG8wPvMkWQoF30beGZMuq
	qMNoL0Gaf0yowDzQpikIuh7y5K4nuhwJpo9Shxeukln5WHGWHIaqoA/PjB8gkdIfs4hp8tUEbry
	vAo/6N5S0dj5UX4rMq2ehkh4MQ3XbL3qwymYXjPS8QrqQH8GHhgT+fnc7rtA7+5QzXCko6tZKUh
	Ej1yojt1cl28pE4hcQ/kjXWg26wvjDPtlDFEMXiZzUu6dvpUQRiLFMZ+GpFHTbv9kwaKMPVkwfp
	w1/ysQMkICe3ztfTw9jERb6Vx6k4Qj6lPY1PTWgouOTUAXMiU3LYdfxIBL12rc7eY2rxyFzbW9Y
	h9qF36VZYE1+yD0Msu+xAqB0TP113qhPlJk6hLc6K+mruYKXWeLRX+o2IW
X-Received: by 2002:a05:600c:470a:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bdcf8beb35mr147867425e9.10.1798105983196;
        Thu, 24 Dec 2026 01:53:03 -0800 (PST)
Received: from localhost.localdomain ([2a00:102a:504f:7956:cdd4:6052:e04e:2b96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef405b942dsm38020291f8f.20.2026.12.24.01.52.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 01:53:02 -0800 (PST)
From: Petr Nemecek <petr.nemec11111@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sudip Mukherjee <sudipm.mukherjee@gmail.com>,
	Teddy Wang <teddy.wang@siliconmotion.com>
Cc: linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Petr Nemecek <petr.nemec11111@gmail.com>
Subject: [PATCH] staging: sm750fb: simplify sm750_set_current_gate()
Date: Thu, 24 Dec 2026 10:52:39 +0100
Message-ID: <20261224095239.46766-1-petr.nemec11111@gmail.com>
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

Both branches call poke32() with the same value and differ only in
the register. Use a conditional operator to select the register and
remove the duplicated call.

No functional change intended.

Signed-off-by: Petr Nemecek <petr.nemec11111@gmail.com>
---
 drivers/staging/sm750fb/ddk750_power.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/staging/sm750fb/ddk750_power.c b/drivers/staging/sm750fb/ddk750_power.c
index cd63f43283f7..01ac0ae5fe82 100644
--- a/drivers/staging/sm750fb/ddk750_power.c
+++ b/drivers/staging/sm750fb/ddk750_power.c
@@ -74,10 +74,7 @@ void sm750_set_power_mode(unsigned int mode)
 
 void sm750_set_current_gate(unsigned int gate)
 {
-	if (get_power_mode() == POWER_MODE_CTRL_MODE_MODE1)
-		poke32(MODE1_GATE, gate);
-	else
-		poke32(MODE0_GATE, gate);
+	poke32(get_power_mode() == POWER_MODE_CTRL_MODE_MODE1 ? MODE1_GATE : MODE0_GATE, gate);
 }
 
 /*
-- 
2.56.1

