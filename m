Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427567;
	b=0f/VgYCbHR+OVaVgyuNYPzecNuq8TTgRw8pHNWs5P+sXrm29VzMKNOemafNtKuR3POi4
	 rs4O9DZDisSbRrpz7AXvzTvBxpvEzXwmRzTfWGaY2aLdj83Wv2lCVxo9h9KoaBtZCMzjM
	 T2a8WEpQwz7f0M3KL+7YZBWzRWUoJiP7P4vVcDConv1/FpRTZbg6mmVjOwBUORgPsn54J
	 NBavt76MMxXpZ4T8RzQgv1YuNBhCWyJurNtGSAvpI2C+Id0EB5/ayJc3fdqLKaUqJR2LF
	 Hsr4IBMLVY30rrpya2LKVDnjLKeQuyGzPZMi+maocy/gtUKKg/iLw/Slq4UFscSOEFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uc7b5OPh+97UFm6Q11r0yfKhXshES+lab0zEs0HwNhI=;
	b=vRyRAlicJ8eiU5OCOh7Rr67+I9Pv1LvII9eIsxDDbFxDnvfLqeRl3kcIhWa1iv4cpOEn
	 GUph2ph5Be/AlWwRHgcmQqQBVKwna7htUSiegrRNVzpPSRt6ZhRygLToSJu30Zm2qZhVk
	 FaXawX70ZaC4t++jkkGn/4aQ3lIyPmDxe7ZWpqC/IbZTHFG0AvQ9xe9ICsgw8s3IDAuKa
	 VGbTguUjoJhSOlnMyNDEWnukbyMJZfWtDtKvLMJpgeqc3jQAmSX0rtRv3+qvF56JeN16L
	 XpsSsarqm61kup1Ys85YsNSl873yelUMQazykYEFhajg1ik7U1r6NdrvoghzE/HejNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vzfdcRIF;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE8B606A324
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 13:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EE8B606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vzfdcRIF
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f0bb67c65eso556755b3a.3
        for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 05:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797427566; x=1798032366; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uc7b5OPh+97UFm6Q11r0yfKhXshES+lab0zEs0HwNhI=;
        b=vzfdcRIFP9mX68YShILgRaWsY/sBpH7hwbNbDGVEXWUs0ANBopIiFLe2VMaErHNDoK
         yOg7gO7rAIr3WTMDF5KIFPbj0/Mzv1WB2OO6427jUh+QXj1ij/MNSh3GPHC0/Kf1UHa7
         FPhlvvEXS5Xhl5E/mVQxlU1vWw8+GiNMQHanJn1lvmT1wf6778E63HPhaIaFVt+Dpg6A
         7xLUdIpp8WYg+SB/5SmleZTKseV5zLASRZqiJv1OUSBj70sTVsGFcSEXGxOcLaU+hxKE
         Q489Y3689DhCX7gXyiii5t9D/UqOG4nmV5jD9aIVFGSoMzNGzpk8r2Oto8zGFq1/8O2e
         njKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427566; x=1798032366;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uc7b5OPh+97UFm6Q11r0yfKhXshES+lab0zEs0HwNhI=;
        b=zBEe1CNsekD8c8VgBv3Qm+pySiWNj2VtiuDRtI/hxNz53+Xx2z6SNeLjxo9XQr2JC0
         nECg00YUhkNXBWJJ79T62BI+MCr8DkhWKMojEaDziZYDSkgmbfJSXXJa9t0JptwMI9zU
         v6lMr65GGynBxxiw4dQx0uQKw5a7QuRbGV2mATqX+zLdU3rqkIry6iaJPgh2LGV1tXkO
         mcu7TT7vY5RGQbVvvvDrB1FsTtlH1WoWNG6ZbYtMvHq38j7b9MrwNRJindOsxxJIuaBu
         mKDnU2fHBWJWlmxvYypHyNYW/2VwLs0ACbdjo4wyJLTd+IKwiPibChPy6ToNr6Wxvx2c
         RP7g==
X-Forwarded-Encrypted: i=1; AL+hErER/OzdE+TLJNuzQqIglxoC/W+UDNP7+pMPXyeK4vwyb7Sk2ZIqmAIIsoMDb7Z4P/FzCZ/PZQePfqmMuxT1@lists.linux.dev
X-Gm-Message-State: AB4q+uEOxC6www8RE8knB1+17vaofHquwaLWURMbV3tdYuH7wbqK8sFY
	34KJBPwa/2sNXSLP+US7yZxgA/Mk5hWg720elOQegm1VijMW/Kg/896gK0KPWHqbDc0=
X-Gm-Gg: AZFdTZfpMDKTlbIRmcT8ME3AlXp98Uabz9iEIQYzz1IhJadWeerPC8UqlVcTf9dZ93g
	czczHlTX/oSt0mMrOc/xm+7kt7jJQc99a2TJwswaW1O2ZPnsVFehkeZcyw+w50It9jHTrZqMD9q
	6MdTtzhIF4/nV2m9iIZPVmmAX3FK31Xj39xhfJ4RysCqoKHZ3o9U4yTqVUY0wtiP8y+BJoCwaFL
	pBuuxO89wRirHQX3fSjNLOBzsmjuh3Z6G4plb+2rlt8/dfV9HTn+ia8Xj12c3DO4IlU/Ot/QisK
	QSu+t88F+fjK1tTYQ26NabeGU8mZw3z6fRL6PqstOEco1+nnFqgk8/7DODxnjr6fr45bqJ5xh1h
	V/LM3h6OoZT8Zu/SkLC+QeQx6DcQUxq/Ko+uyHJyLMbQkXIDdI5lLb4MBHdkW0Uzmaai28bDKRh
	RzQJXEKu9jByxCLW/1PhWNdE3zG/o+lXs0bPASfxjwy21sKOnMftkav9OXlO1GVEPx9oOCTBdf5
	nS07ZP9+Je72M9o5qQRSXEmPQ8tIHvdZAP8fIlzJK7y3VBylaR5XueR622QTjlqFJ7vLJyrX+2A
	AY1vli3qHM5GvVxcmOsvb0ObIa/oeLdkk5H/Ejwo8E7wH0Ky2Q9PDP18s2cLAkadxBGY83S0gvV
	Klkyx+I7Gb47pEDpWBc9dDPsRy7qu2WXuzDgNF/mMuzOAN8WMXR7AkDiQ1yVO7+ZpbzRbiki8ur
	wDuSK5SsqBM9SgXC/9yyh/XSJxbxB5
X-Received: by 2002:a05:6a00:2e04:b0:8e4:311f:4f3e with SMTP id d2e1a72fcca58-8f0a45af29amr2079973b3a.52.1797427566076;
        Wed, 16 Dec 2026 05:26:06 -0800 (PST)
Received: from archlinux.am.students.amrita.edu ([202.164.151.178])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a2b0f34sm5407089b3a.41.2026.12.16.05.26.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:26:05 -0800 (PST)
From: AnandajithS <anandajiths2006@gmail.com>
To: hansg@kernel.org,
	mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	andy@kernel.org,
	gregkh@linuxfoundation.org
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-staging@lists.linux.dev,
	AnandajithS <anandajiths2006@gmail.com>
Subject: [PATCH] media: atomisp: Remove unused version header
Date: Wed, 16 Dec 2026 18:55:14 +0530
Message-ID: <20261216132522.10586-1-anandajiths2006@gmail.com>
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

Remove the unused version.h header and its include from hive_types.h

Signed-off-by: AnandajithS <anandajiths2006@gmail.com>
---
 drivers/staging/media/atomisp/pci/hive_types.h |  2 --
 drivers/staging/media/atomisp/pci/version.h    | 12 ------------
 2 files changed, 14 deletions(-)
 delete mode 100644 drivers/staging/media/atomisp/pci/version.h

diff --git a/drivers/staging/media/atomisp/pci/hive_types.h b/drivers/staging/media/atomisp/pci/hive_types.h
index c5c5ce3f2228..471b09bf391f 100644
--- a/drivers/staging/media/atomisp/pci/hive_types.h
+++ b/drivers/staging/media/atomisp/pci/hive_types.h
@@ -7,8 +7,6 @@
 #ifndef _HRT_HIVE_TYPES_H
 #define _HRT_HIVE_TYPES_H
 
-#include "version.h"
-
 /* boolean data type */
 typedef unsigned int hive_bool;
 #define hive_false 0
diff --git a/drivers/staging/media/atomisp/pci/version.h b/drivers/staging/media/atomisp/pci/version.h
deleted file mode 100644
index 90688034c491..000000000000
--- a/drivers/staging/media/atomisp/pci/version.h
+++ /dev/null
@@ -1,12 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-/*
- * Support for Intel Camera Imaging ISP subsystem.
- * Copyright (c) 2015, Intel Corporation.
- */
-
-#ifndef HRT_VERSION_H
-#define HRT_VERSION_H
-#define HRT_VERSION_MAJOR 1
-#define HRT_VERSION_MINOR 4
-#define HRT_VERSION 1_4
-#endif

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.56.1

