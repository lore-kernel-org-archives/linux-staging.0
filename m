Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450868;
	b=Dy5s6fXH5rEx9CqvoNVAHVZjkHdksknPfq4ZG/SeUPWAXfMA8TYW2Tpw6vOPMhKV/a6e
	 lAkIfa7u8jogG21s9smSvCETEXvM5CmJseFQr7QQbfNsRgkMHU8/8tY3yE1rDHqvq1sGe
	 DsKyxFSHVH+WN/DxdfnOzVIvjatZebffEelCf7sLHWUYY5AJ5OYYhSXHQWOGQX4Z+0DlO
	 mQsQKMzX4H8LD5MFTvq0wgcOrtY/ULHFrsAmDofGf3RWp3uToWJj4Tvzx6PQ+Jf5oU1OD
	 ASC20qkhf/SxCqHsVtt8SVrjFTchlgIVMr8CaXKa3PS6JIZAXqZGToCQi63bgKMbi+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sf4P2B0vdYKCCXFZyHfNZfM+nu6LxZBcVEEbqHd6kWY=;
	b=hkjmC+P4jqYw7TvnuALVpIHQBEAtY5aG6Jt9ZjbgwwgvnPnq037FcKUZzFrPuDMNFrQS
	 IOI0CmYgcGUM8EjhKgigKoCQInDxtcXhFFnfr/PzAHv/u2e7gUBiCkzNT6pM14k87O2ei
	 /IkFxQGpHt/hcqb2Ki016wMP1pogR4pC2XDOjuu+GTN/134h28zLbDSN1H4BUSGkr2iAO
	 e0Itt7w4OlFlhvPBjmSGzgAOCeU9sLuCewdqfPuiJLj8d/1Nxp+OqgwYmKFk95K5brphh
	 AwbkoiGEXcE/c0BO9eugSYEzyZFPsuiTJmLPJB8iOpsZ/T2JUwYkQ9AsGr9EJAfOLWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cSu1+OOU;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80669606A31D
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 19:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80669606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cSu1+OOU
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so1106021b3a.0
        for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 11:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797450868; x=1798055668; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sf4P2B0vdYKCCXFZyHfNZfM+nu6LxZBcVEEbqHd6kWY=;
        b=cSu1+OOUV+BdPZPGN9DKGlEIwMPh+6nqKUwe9t0Uh8m/ibzEc7nTQq4tTDq4pmPy2U
         LoZ4C9sEKsJvxPJD1nxfhWshFyH5HDeKd6NhoT5FeWvFYHTBe+2ZGVaQ5NSTXEWt1jex
         LGFt4CfTGFLvyft57liaAd/A6uTqYmTEWdpkHVU+ltSgDTsT6nwf+zp2xwtLLPf/pp4R
         aTleF4rgJcPR11qPBOy0F66Nctbi1kBN3DH44z9CutD1vC5FG0X8LiTSetP2NVerYlym
         bG9oufwMOC+8ndL//ILkFTnu9uD0wYhzs1lkGIg7oPBpYI0lwRWY1pCaL5nlzbAHxS8k
         OpRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450868; x=1798055668;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sf4P2B0vdYKCCXFZyHfNZfM+nu6LxZBcVEEbqHd6kWY=;
        b=1sLp+9gHppR27mYwEAX3zF62wkVEmCFQ4+DyWPO7ZQAfu3sLipRXAfifYRUmDjY24M
         ADwTHHc7gCFk+iS99w5AXQHnMjxBlUIzOYa1ECXP9FKAVg+7mAphrx7RLrcy2KPUxQls
         v0/u+rcDIUQQbLW1TBTiskZv1BreMI7oi4rhfXAIlQNDSTXtsZpUo3g93NIXP+C8wcvH
         UZJ15wzIsepUlayfwhk9NWtx3pVGuu2FKZzLsZfyvCekK/M3aVeXN2jEITIvx2xzjVOd
         2JFcSloV+eGSg3jRJOnFbPtqgPR4BRW24TCq3X6vndS0tTrgDGEjvrBxMpFOAtNKuWvn
         Ck1w==
X-Forwarded-Encrypted: i=1; AL+hErGnye3NfrzaKkhcbipDLmssIXC6pA2cRJ5vFaE962MAN0S6ubpdS/hrJwCu5TNyt9A/qcChV7UQFTHvnzsQ@lists.linux.dev
X-Gm-Message-State: AB4q+uHhzTMnYNwr7z/0FlY+acYKcGnq6xWyhjya9H+Dv1icnLGF8SQi
	1SsYfD/tzxTtXO8ZdG+5dasDimj5Ul+JgxhRkOOxvzYotGEtJtvsx6Wb
X-Gm-Gg: AZFdTZendpdPjzHlHchJzb+YiNvaYAMNQRrjE77TuD+U6MwOSWZ3RVciq6kU3gMHbEE
	492trJfwvPJxS6W9mmni/p426EfT6I31AAYkyb3mSttc9nt5NhH2U5MYVyrZLYTmVnwryGf/r/H
	Pc4+eF0raq9lsAeKxfjtwdlKf12dF3kRCH6u7HJVUT595eE7p2s3ZjWnK1n3ZVGiGYBKzp8JLFK
	6K6+c51aopnyf4rweX155WodCteeaiINl6zKtkWntAJ0owRA0BxhuBvjD6Ibm5r9l5oFYIFpre0
	cAAid7nVBltrF56wFQBERKUyl9onXbsH71C8K3eh7g1JsypqjSoFRo27DZ4ECR81CPWpRM59rca
	evXqWKCY0p5ZYGQEKhlDwJG70F3RjjqlSZCttTOtfDyUWJgcOS27nvlP9ZEuTC0IfETbdAh3RTp
	uzgKWQdeC76bkvi+wWR0hsaA8JgIO/5ddCdgXV+tjo1pj+wgtZUbbL4nrRFpxQemliOVkOJ0BiM
	U6QSTdXJ+LgqN/vNNkEvgaQk3WPXgFYNg2Unb7DwastBbjJH8hwq5Fcnm+RdxBMESumZWd4NBJE
	oSs4E0dUWtkjhBbJ7rsLnq5fMbEhA8j7SVIZH9ypL2Y+HB9HF/4Q9Gm41SBRZovkEhMC/k8O25D
	RQ7YODX6S2g7KWUkeDPI3MK5vM13TtBQrnYJaaPQAuJBbPwduOGS8ysVwCfowPGhZLMc/jk3s4J
	w1P6w1Y3sKEtuz8w==
X-Received: by 2002:a17:90b:2645:b0:3b3:b92a:aff9 with SMTP id 98e67ed59e1d1-3b94ca418c3mr2921655a91.56.1797450867770;
        Wed, 16 Dec 2026 11:54:27 -0800 (PST)
Received: from archlinux.localdomain ([223.188.117.216])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563b0sm54106225ad.29.2026.12.16.11.54.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:54:27 -0800 (PST)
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
Subject: [PATCH v2] media: atomisp: Remove unused version header
Date: Thu, 17 Dec 2026 01:24:05 +0530
Message-ID: <20261216195414.7382-1-anandajiths2006@gmail.com>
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

Remove the unused version.h header and its include from hive_types.h.

Reviewed-by: Andy Shevchenko <andy@kernel.org>
Signed-off-by: AnandajithS <anandajiths2006@gmail.com>
---
Changes in v2:
- Add the missing period to the commit message.

v1: https://lore.kernel.org/r/20261216132522.10586-1-anandajiths2006@gmail.com/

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

