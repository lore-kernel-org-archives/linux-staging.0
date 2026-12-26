Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798281227;
	b=L4wXHHVbsILMUA2V1FjQSUTwglRwMXZKL1joSet3WLwRvyjNfQPlIO4YawKvS0r2hhuo
	 j/nxiv8c33uTIeQj5L76aPNirSHiRkQVpwiRK0bfP/Wgcq2g90UC4Dt7On2L9r1PC/l3j
	 xuQI5IK3hacaa1no9HxBy2b2xxGXUCyAEBsdqjrgtBQKb3Je1/GBH85f1FKEmRN6K6Y+o
	 gd7yxaKdiHRarKr8NWQVkBD6xgqbRLGouxrsAWbzq7Wqk4mssSQGtEbTpYP7UEDZAHghQ
	 0W5EvM+KgzHuPEoSng/MrcrlhiqU074xfShvN64krroOxdc/if9SRicgPQ8UKA3wdXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798281227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x4JrQtWC7rQCxoQPsCNXrMZ2SPH0MaPi/tnjiTJnNZg=;
	b=U80Cp6KfAU44VvL2PqZ9y3yiQxpLkZSbz0xKUY+eNQfs6zSfhUGA8nPVVhJSO+TaPgt6
	 X8c9yytXEHNML4YbDvXeijRtEItYf0+4CEFqGh63RuNJj1qPNvsuV64Y8MiG0mDpHVQY8
	 lC52R1jBx2+MaygrYvgItgYrZ3xMYmXQxyQoeULpuxzygbAxSt7Cu7aEarSM4JGonebhE
	 Q+vwnVKm/nlMhf9Qyor0AdlhSBG3Qr5G5YW34K/8ai24634jWBRWZ9oyqvIo//1Uac4Qw
	 nhuJbY98szaMYQNGpE0CtaqCN0xIj49//FqQYY78KZgTRYSSSc/3EE8+fxIcXT9hcFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=goomtiiO;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B9B606A31A
	for <linux-staging@lists.linux.dev>; Sat, 26 Dec 2026 10:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64B9B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=goomtiiO
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso2151703f8f.3
        for <linux-staging@lists.linux.dev>; Sat, 26 Dec 2026 02:33:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798281226; x=1798886026; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x4JrQtWC7rQCxoQPsCNXrMZ2SPH0MaPi/tnjiTJnNZg=;
        b=goomtiiObsLMTByYfh4r8pGCajkJAJ3j71+dAyC50alb4I/EakYrf7dDuNLZAoHcew
         gN8u8hGVGBJ7MXhdWBPrKQ3aiER7XaKwKpkHYmnteAiadCgMzrygA1f0hJVozCf7K/vi
         7HTkEofNrfG+IksREVp1nU5kuM799RUpwT571iuIh9hFb/96WVv3V6WOkRUCBlbtQCOA
         i5wXZZSEjzifv57qfAzqPoSw6NW7Q+8Hbpik19PZZpTYqZhnQdcycp0JtKeFOPNVmQKZ
         IJMuH1l3q0OyS9jKFsNNswKfmCYHyVNPaIPl6hXGTRSiT00qwQE8270lkmlf2qBp2fRy
         7dZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798281226; x=1798886026;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x4JrQtWC7rQCxoQPsCNXrMZ2SPH0MaPi/tnjiTJnNZg=;
        b=PilQqn0sFZUgCloPWCRymqYUi7f3NYxGLCOpCA1p7noTB4QRehGBobUfFmZCgh54fO
         3ptc8qSQVmpWiRz5PYkI8f1AmPTKh4OwQWkPruoXFcPoHB+U1SQb/MmWpMAQAps7nByx
         CXRwViJnkMX1KU5syYIHn6QbcX8lr5vsmjMnuCA7wC8rLzUI9KzNZjRlzvg2Fg/ngTg3
         I+5nJyuUNi9mh7lK/gsOrWRODFA6d271As9xtc3coQQ3iUKJyRiXX07QajPyt3ND1e2o
         IwZgeYLte/7Qh1qkv48+BPH5myGBU5N7gvXMxkMV6twhALI6K0Du9RGvW2DRHz+9vlkn
         nNww==
X-Forwarded-Encrypted: i=1; AL+hErG2MiEQZLoEc8+CEgaEfgcnjnrN63Vd6Pe84hTpJsQwC7d2mySONNl6+nZyYpj27Jjon6M0Am3kmV91bCoz@lists.linux.dev
X-Gm-Message-State: AB4q+uESnBNgJBDRYSuztIu8z5o4DaDjSKmrxGo+OwLq9bJGunC06rf3
	WMO5kILNdGVavdiFywA6zb2uMNRZ5jsX0hG0xSSoeO4N8vz8yhXJ47vU
X-Gm-Gg: AZFdTZdQsxxSh7MSvQDl1XMRlhKGOJC/EWLtFOzhW+zORHuDPND6KxCtPnlvgmPuRrL
	2U6RrhSOM53/ytKDtWLsCBXZTV7BWQD6s5lZ+chCEyJUtiQ1JrokRBkQdrFw3AB4r1h/ajKt/dZ
	phC0U6qSopgoC+P0sOwA4w5qh+27AEOF2yFtuoDMdGkHPK3obWsNrwiSkkkpdu/236FW8wlUQ4O
	9jJZk1I3XGDutfcEPI8fbCyYm0BDAInd/QZ4lg0rvQ9LLX320p4DDa2dzNgIhHQNHIIjf5OpvPv
	Vk3NIZ/fptBTZVOGZLs8ejM2JT2OajsDzHm8vIUtz2k92hyqenUHAHj8MpnPj2cgPzhR/zCmCLW
	gOt5xYECLOiqk1SEaP3KpzBBUpKOtAf10QKneh/lFCmVsATUMPC9d+vPd3ksJ2S0xs3uR2P08os
	wk6lkYTc/JgP3ZzeodlHF6Rwwhk+J7J3ErOZcec9v3Uafq+Suv53CRTVg0alg4H1+of3TsC953n
	bmgO+zJ/T4Znytn8N1RlHvzaHIDHi5UBUeN2MSCaSHMvsUAR4/2ifRaBjdxvvpisXJWFgSWIExF
	tdrdCJJMJXkK+o5/EzGQSlE63CSCYw2fx2HGAvXUrO2rQR8vRPT905Nc0UKanTJ/eEbaqVp89x+
	/VR4vxeuweitCM75bIY+9NUUb0SM2jGU=
X-Received: by 2002:a05:6000:2f86:b0:4eb:b9bb:6c48 with SMTP id ffacd0b85a97d-4effe8b8679mr22589497f8f.33.1798281225626;
        Sat, 26 Dec 2026 02:33:45 -0800 (PST)
Received: from Laboratory.akhuwat.edu.pk ([103.209.76.242])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f15dfa20e7sm6352976f8f.4.2026.12.26.02.33.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 02:33:45 -0800 (PST)
From: Abdul Wahab Akbar <wahabkhan00119@gmail.com>
To: greybus-dev@lists.linaro.org,
	linux-staging@lists.linux.dev
Cc: Abdul Wahab Akbar <wahabkhan00119@gmail.com>,
	Viresh Kumar <vireshk@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Alex Elder <elder@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: [PATCH] staging: greybus: fw-management: align function arguments to open parenthesis
Date: Sat, 26 Dec 2026 11:33:38 +0100
Message-ID: <20261226103339.13429-1-wahabkhan00119@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Align wrapped function arguments in fw_mgmt_ioctl() with the opening
parenthesis to resolve a checkpatch.pl alignment check.

Signed-off-by: Abdul Wahab Akbar <wahabkhan00119@gmail.com>
---
 drivers/staging/greybus/fw-management.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/staging/greybus/fw-management.c b/drivers/staging/greybus/fw-management.c
index 5d01da6b6..e20e9136c 100644
--- a/drivers/staging/greybus/fw-management.c
+++ b/drivers/staging/greybus/fw-management.c
@@ -434,7 +434,8 @@ static int fw_mgmt_ioctl(struct fw_mgmt *fw_mgmt, unsigned int cmd,
 			return -EFAULT;
 
 		ret = fw_mgmt_load_and_validate_operation(fw_mgmt,
-				intf_load.load_method, intf_load.firmware_tag);
+							  intf_load.load_method,
+							  intf_load.firmware_tag);
 		if (ret)
 			return ret;
 
-- 
2.53.0

