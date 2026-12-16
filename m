Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462911;
	b=Ek3XzxOC9NwBvueBOATci7vVgyzgqbeFJjgBxQljEwAETd5rIDv7mF6eO0cXUZfxA2Xj
	 B2endk3dDGe26QD4Hevr7n8bLrEPPJd/qcbMXQEc5O6K9QjDF/6G19DJ0oDjeJM6+OVzJ
	 jU18zCAwmNGNNZlRbFtV22c76H4FAzK7Oi7jtPZJyvwfoe+G/aFe+uz/4pPbdCoGV5gkc
	 mwUFWBcwNk+3xBWBmGoMmeQHdsFYtEEJHJtB2EPAtyda3vWO9qFAZNiS5rOse4FxS9OG+
	 J0P716ur2AzfE7bNsTiq8HtkCaZ8PRWA6IgOMEKKt8vL4c95uD0/YtxO3OAGl6QKHcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462911;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=t/M6A6CfDIg99lx8fDF+M2SENXUDmfOE+qJgZob5+CI=;
	b=ORWF6iV4mJtRH6VJEv0zf6KE1jhIJbf1OJEJ44Lcm54B5R67LNY2cndIusBweb8GoftP
	 he+phTzjyqu5Vkx6qUz7se5K69qTUOR0cgk/540hfN9cv3lgmd0yl1FZkHiHJCq4QtH1Z
	 1wZQlYy1eF8S2iU5ut9GRcykoiv7BaciLu8vdqmn1lm6p/KpPXPCImo9I9xMIuMIiZ/QE
	 gN/Ah/n7vQK6FqGmh8wr/zW0kz2BPYH8+OsdC8ql8E1isbQu75ya4sdZlRpmPRANgdw5R
	 D5hB/IN9QrbVcNAaXO0hAgi+vhLEkJD2eozfsKXIxrl7+Uk10IMoNr70tQDaCFqBudg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=innora.ai;
	spf=pass smtp.mailfrom=innora.ai;
	dkim=pass header.d=innora.ai header.i=@innora.ai header.a=rsa-sha256 header.s=protonmail3 header.b=S+OC89td;
	arc=none smtp.remote-ip=79.135.106.24
Received: from mail-10624.protonmail.ch (mail-10624.protonmail.ch [79.135.106.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8459F606A332
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 23:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8459F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=innora.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=innora.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=innora.ai header.i=@innora.ai header.a=rsa-sha256 header.s=protonmail3 header.b=S+OC89td
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=innora.ai;
	s=protonmail3; t=1797462908; x=1797722108;
	bh=t/M6A6CfDIg99lx8fDF+M2SENXUDmfOE+qJgZob5+CI=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=S+OC89tdr0fHWGvnoqBaW9rg4LRdkGHqvs1sr5uqIuml8cPYS391hDZCm9jUFOMvU
	 dz5Fa0jVxwGlz5qc+UT4bdGCdtqcRybtig9PK757eJYiG9CTD8vjZM+3wD4qsDvLMv
	 7YN3XFUZh0hQA+31GVJzJFYvBbRbM1pU0uX5fDNzd2FMcjRik2ZFh/N1WsJHgemNIV
	 SlMuoqmLLrah7IQbRAvCwumIfxJe2TZBmLojF7Mq5AhD+L9+VaBEvUcFHTJOkeueQN
	 6NEQmxkyVSU2JmWXeQmWJ3aqj/Ne3l/AodDu7MW3xtb3Zz72Z70gaFrpCS0Hx243po
	 6HcpXJ1FriNWg==
Date: Wed, 16 Dec 2026 23:15:00 +0000
To: Hans de Goede <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, Andy Shevchenko <andy@kernel.org>
From: Feng Ning <feng@innora.ai>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-media@vger.kernel.org, linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org, Rodrigo Gobbi <rodrigo.gobbi.7@gmail.com>, ~lkcamp/patches@lists.sr.ht, linux-kernel-mentees@lists.linux.dev, Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v5 1/3] staging: media: atomisp: use kvmalloc_objs() in make_histogram()
Message-ID: <20261216231438.58998-2-feng@innora.ai>
In-Reply-To: <20261216231438.58998-1-feng@innora.ai>
References: <20261216231438.58998-1-feng@innora.ai>
Feedback-ID: 140578448:user:proton
X-Pm-Message-ID: 09efd72a96f4a5540d77b87f0156fa7003366f7d
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

From: Rodrigo Gobbi <rodrigo.gobbi.7@gmail.com>

Replace kvmalloc() with multiply with kvmalloc_objs(), which handles
the size multiplication internally with overflow checking, silenting
checkpatch warn.

Signed-off-by: Rodrigo Gobbi <rodrigo.gobbi.7@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Feng Ning <feng@innora.ai>
---
 drivers/staging/media/atomisp/pci/sh_css_metrics.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/staging/media/atomisp/pci/sh_css_metrics.c b/drivers/s=
taging/media/atomisp/pci/sh_css_metrics.c
index edf473dd86ca..90d92ab8d52b 100644
--- a/drivers/staging/media/atomisp/pci/sh_css_metrics.c
+++ b/drivers/staging/media/atomisp/pci/sh_css_metrics.c
@@ -4,6 +4,8 @@
  * Copyright (c) 2015, Intel Corporation.
  */
=20
+#include <linux/slab.h>
+
 #include "assert_support.h"
 #include "sh_css_metrics.h"
=20
@@ -59,16 +61,13 @@ make_histogram(struct sh_css_pc_histogram *histogram, u=
nsigned int length)
 =09=09return;
 =09if (histogram->run)
 =09=09return;
-=09histogram->run =3D kvmalloc(length * sizeof(*histogram->run),
-=09=09=09=09  GFP_KERNEL);
+=09histogram->run =3D kvmalloc_objs(*histogram->run, length);
 =09if (!histogram->run)
 =09=09return;
-=09histogram->stall =3D kvmalloc(length * sizeof(*histogram->stall),
-=09=09=09=09    GFP_KERNEL);
+=09histogram->stall =3D kvmalloc_objs(*histogram->stall, length);
 =09if (!histogram->stall)
 =09=09return;
-=09histogram->msink =3D kvmalloc(length * sizeof(*histogram->msink),
-=09=09=09=09    GFP_KERNEL);
+=09histogram->msink =3D kvmalloc_objs(*histogram->msink, length);
 =09if (!histogram->msink)
 =09=09return;
=20
--=20
2.55.0


