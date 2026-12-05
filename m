Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453912;
	b=d8Vf5Iuw83QWCOtUl1HU0sitzfcCZoAR0ClZbc5s1eIOsos3QIW/PFvzbAYX6FNjENkN
	 sRVCn3kRaUR3mEl7NuX1C0/jrRGnLazqtTfX46kbtV/Zquk2q96dHzKY7aK/WuoIpWAAk
	 9sH6qNxJXxu5m6tqmhtleKWhlhiH7f1ckS/3T6aRYI2LJRV9HYFeTV4fKjOnZD6MlAmd/
	 5vT9DdGU7YHzbvA8rpux6GFGr/tPHhThAzlNVveUayU9EIkfqtk9n7BvvxmLedWyN28GI
	 PMDSSHSUAJApNIlODEiNefP0emk4dtk+Cn0EZG78fpF3darmEBc9vMrjCjWZ6sMeM1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4y7X1895vrSqteiR3TUFc6V19aP6fkqulI/d46KMmcs=;
	b=ZoGUsXuVxbOke/u05JrWW15b6vK3Kb6F/FnNNsTFtKAV9dJmbI823sKtYCJRAb4r2Fil
	 rBidf6qtJfRTu7u3nvQ3B97pz8P6VpMWnnEtND+hV8aSUBLSMcqL6/0dkM9Y20GesFqIi
	 p011i2U2mqt0VFpmDDe5gHoEd+6OHaAmtkC0K+W6++Y2xuplkBZAaNWTs+P8anJ41ec/i
	 3wnJUSCkh8gWs6ouXeyDKNrv7/SwjZEdtynlcuWdTCdjHee9waMdWlUBEyuNbj+ji3/Nq
	 9qQjO4ylQila/RdCChA/ozGfMxa8m6AWekFmtso0OPCNAavBE4UqwumPape4/c2uTdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fKNSlM/T";
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D4C606A330
	for <linux-staging@lists.linux.dev>; Sat,  5 Dec 2026 06:58:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D4C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKNSlM/T
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so1046705a91.2
        for <linux-staging@lists.linux.dev>; Fri, 04 Dec 2026 22:58:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453911; x=1797058711; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4y7X1895vrSqteiR3TUFc6V19aP6fkqulI/d46KMmcs=;
        b=fKNSlM/T6kKv+/biBPxmK93kPxobRnoIh9i145LjYaZhabEimTLEpfmJvqWhyko07i
         o5S+oMIXE9/OZViLxOhdPdQAFnfN8hpI5RDvhxWZuCXG/Cb/8RzSCcbZ4tiUnBtKup01
         PDTeiTV1MuUwRgNNLU7msZuw4ozVu+5+nJStBGITERJgiDPdgJzlAvM70sjs8Z3bIcFM
         0nHp1aySupEFQL3mvMmROWK3Lmpb7auposjjE6SeFNjSi+x4JAXyiMrXlKl3iJRyCSqy
         ipNaBrq3XgdxNbnv3IWYeY/TbhZihm2uYSIPW6v8y4TZX1g9wc9erINbNQqOxak+/mbU
         5rMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453911; x=1797058711;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4y7X1895vrSqteiR3TUFc6V19aP6fkqulI/d46KMmcs=;
        b=w5zT93vLa860M5kt9qzJYINuWqj5anU0lNWRXM6A0/RNvlRdV35Wu1aFQ/fkTzku9G
         nGtDSyd/w2G8e3t/i9Rn+DBB2Yhn6mebcXYvF/R4/5PwaJ30gvlisS0AG0mjuCLi/63D
         VexWC7u9ZWpKfRB6upQkUg6wcuwb4oruPrm8/I+Zzs7RxWf0VKd0m19wC5LOOdXVj25g
         9IJ/GSaOggTguyWChQDwZXThx7didm1zXySxLM6HSz6IdRVUNz66siOwFevYYoPx/rJh
         nJS34/wUd7YAIpU8L+q723pq0MKmzB7rNZyyUdiDTO5V1vp5R6VYx9rfZ01iRpEQSY4m
         wqkw==
X-Forwarded-Encrypted: i=1; AL+hErHHgBUq8dyvz7vesCx1Q+gBEODX7pKHighz1Jma97mVisJ5LMnoHwzow6cqUXSgq0XDMxp+CCe9p8pYeTsF@lists.linux.dev
X-Gm-Message-State: AB4q+uEAKZux+GQsPjFtlCleLFcqqxH/OJFJ0fV8W/aFYajcjDKe2ypJ
	loc0hrLfb3kjmHwMtd1gvyjgHPgmu67VI5myyR/3VuHpLvWJd0hWuFPX
X-Gm-Gg: AZFdTZeJxJ5+K8oS0ORuhH9p8hV3+0z9J60Y66Tjnipi11lfr8BluR2bR80jlZwMPQp
	AdlMTRK+Mv968ddUzg7zf7tRGBb/wyqz/bNJjxC5hn4NUrkV97FdDnVFBH9VpSffhPr7HDs5Q6R
	c+3tsB9Eoc4QZv4BR408+KBVP/GIjhWdo/yKbzoP1FVus0PGGwBFGNPfipfUdJH8j+pGqP49amW
	cixur2+2LSPgMvxxzaUv3824Fdapg5zrxGriXGIh28SmmOt5xL0Imv+nMYg7Uv0LjEoJsO/vsdH
	q6mq9MB4nEYvQjbqf5EGFfOGVlN5U9JizFGycFDNN14p4CCQGBmycLRlE+tanTLb796GLjhslNO
	ebOMmmuysT1VV8bal1j3CzL/htipSuVGy02/Kp/Uyv6sMOyLvq5WFXrMoNkecTazh3uiN44dEmp
	gBPAt4Y++SMaNnna5UWdfuizRlF3w3/uLcx2YKxqVSoeJPI7cJD+RKINtw7JkmZkN4ibV53fE1a
	NSASO4mfl+0mPav26++z9FtoT74Zy3zXjAfvr79IT3Xco6kLiz5KONEgXrwbl6TeeXIM2WKcpr9
	iAyxz/fADEPG124vVe42344T1aEp/HBU2fbbw/k3Es/EYL4wUUno3xqmAykI
X-Received: by 2002:a17:90b:1846:b0:3b0:bd53:8e5d with SMTP id 98e67ed59e1d1-3b5e0659d08mr3113120a91.58.1796453911478;
        Fri, 04 Dec 2026 22:58:31 -0800 (PST)
Received: from shaunak ([103.48.102.122])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de121f321asm2885905b3a.15.2026.12.04.22.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:58:31 -0800 (PST)
From: Shaunak Datar <shaunakkdatar@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Shaunak Datar <shaunakkdatar@gmail.com>
Subject: [PATCH] staging: media: atomisp: use kvcalloc() in ia_css_refcount_init()
Date: Sat,  5 Dec 2026 12:27:35 +0530
Message-ID: <20261205065735.382138-1-shaunakkdatar@gmail.com>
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

ia_css_refcount_init() was using kvmalloc() and memset(), update that to
use kvcalloc() which returns zeroed memory.

Signed-off-by: Shaunak Datar <shaunakkdatar@gmail.com>
---
 .../atomisp/pci/base/refcount/src/refcount.c     | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/drivers/staging/media/atomisp/pci/base/refcount/src/refcount.c b/drivers/staging/media/atomisp/pci/base/refcount/src/refcount.c
index 168180f3873e..b4be21955245 100644
--- a/drivers/staging/media/atomisp/pci/base/refcount/src/refcount.c
+++ b/drivers/staging/media/atomisp/pci/base/refcount/src/refcount.c
@@ -59,8 +59,6 @@ static struct ia_css_refcount_entry *refcount_find_entry(ia_css_ptr ptr,
 
 int ia_css_refcount_init(uint32_t size)
 {
-	int err = 0;
-
 	if (size == 0) {
 		ia_css_debug_dtrace(IA_CSS_DEBUG_TRACE,
 				    "%s(): Size of 0 for Ref count init!\n", __func__);
@@ -71,16 +69,12 @@ int ia_css_refcount_init(uint32_t size)
 				    "%s(): Ref count is already initialized\n", __func__);
 		return -EINVAL;
 	}
-	myrefcount.items =
-	    kvmalloc(sizeof(struct ia_css_refcount_entry) * size, GFP_KERNEL);
+	myrefcount.items = kvcalloc(size, sizeof(struct ia_css_refcount_entry), GFP_KERNEL);
 	if (!myrefcount.items)
-		err = -ENOMEM;
-	if (!err) {
-		memset(myrefcount.items, 0,
-		       sizeof(struct ia_css_refcount_entry) * size);
-		myrefcount.size = size;
-	}
-	return err;
+		return -ENOMEM;
+
+	myrefcount.size = size;
+	return 0;
 }
 
 void ia_css_refcount_uninit(void)
-- 
2.53.0

