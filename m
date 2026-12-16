Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462914;
	b=koYvhX7us5cxGO4GKCkvtdP+PlTb3j9ZY5eIU9GbVr0TT5y2oRtp6V9Phri9NuODvuXj
	 tidY5sdOmoMPEeXjNNbh0a7WqKzR4/+on+ncRCgnSZ7f8xzP6JgJ4sC1Xl1cyYzR61caV
	 EKdjAdn3SylbiWnFas2/XbfCTdUkGGekGuix4SRSJtLVJASI+yIF/Q65n8OCP9uEnKt1e
	 gGbvXhHqqYWuSS5DudW7mvY3NNPZgt1vq0JvWgCStpYMO9OQFVMdVCvQwUt29ng0bjp3/
	 b+oGzBVNdetnt04uZN2ON9b1tDXvBrDOH8Oyr2a5AKwFjDQEtlXWtu1oZ/p5JppwhDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462914;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=tpN3q9PZxHIUsxx3L0pyxw6eBPWKlP9zOfGwMxkw9d4=;
	b=Eg5/qE19lUyqvxaKxOd47bwJVnomJ6MHCu26uNuTu+ANe1zmu1awX0WMqWkP4fApks78
	 pi7bhb8bvLXgkwXjges1T3Hqo0Kl/uaDO+y6zKTxRA19aNZjdEjVgLT+vCPKWEFXePbEJ
	 jLuWjR2BiO/yTNCHfAPbNh+yBdfWt8o1Dzxu2c2u41xMmAa3JGXAb8T+wHPvKK0metR2R
	 amK/s1ysMdIsvO7RpcY0FV+11SQuWRjbQ3uyR9VoQEcF3qWGzLDnFkD1la6bPheSJanP5
	 /kAOdQ0dEBLXtSTLJKpcg4JVONcoB6Ws6x6sQHdA0OqLErGMNYEkljORsBoFFJLgHbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=innora.ai;
	spf=pass smtp.mailfrom=innora.ai;
	dkim=pass header.d=innora.ai header.i=@innora.ai header.a=rsa-sha256 header.s=protonmail3 header.b=bYXUR57Q;
	arc=none smtp.remote-ip=185.70.43.97
Received: from mail-4397.protonmail.ch (mail-4397.protonmail.ch [185.70.43.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2340606A6A4
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 23:15:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2340606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=innora.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=innora.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=innora.ai header.i=@innora.ai header.a=rsa-sha256 header.s=protonmail3 header.b=bYXUR57Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=innora.ai;
	s=protonmail3; t=1797462911; x=1797722111;
	bh=tpN3q9PZxHIUsxx3L0pyxw6eBPWKlP9zOfGwMxkw9d4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=bYXUR57QCV27iVvxVSGi2rt9uhUopayvG3+Jn1iJ0pFhsnfcgajLsiDAfaOoXisiE
	 ILPgFGQ8X1GGVsJch++2vJTDoL2rkUONCrarxTExtTYnjB6MCJfbpUkeCEtMGhAEDx
	 czDXfwlIutvE/rSUVdW8XptttRGrRkX3JcI8RLRlPdpRnqzOmPxetiSr5t1eQw5vYg
	 pBn9rZ9W6e/59LaK6XnNkL0w7jlerujiMkimVyOTGp/Ks3/Ose2FyubUKCEVPiStSo
	 V6mzBhUWEF7Hd4YOK4DR8Xk3udcfXImA55Lg33DjhY+UfT2UbvjCdffJgvmppqIFH5
	 yCnmCIVQIYmhw==
Date: Wed, 16 Dec 2026 23:15:07 +0000
To: Hans de Goede <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, Andy Shevchenko <andy@kernel.org>
From: Feng Ning <feng@innora.ai>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-media@vger.kernel.org, linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org, Rodrigo Gobbi <rodrigo.gobbi.7@gmail.com>, ~lkcamp/patches@lists.sr.ht, linux-kernel-mentees@lists.linux.dev, Andy Shevchenko <andy.shevchenko@gmail.com>, Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v5 2/3] staging: media: atomisp: use kvmalloc_objs() for overflow-safe allocation
Message-ID: <20261216231438.58998-3-feng@innora.ai>
In-Reply-To: <20261216231438.58998-1-feng@innora.ai>
References: <20261216231438.58998-1-feng@innora.ai>
Feedback-ID: 140578448:user:proton
X-Pm-Message-ID: 00b7672c52271103624e696fa37a81896c1c71c1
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

Replace open-coded width * height * sizeof() multiplications with
kvmalloc_objs() and array_size() to prevent integer overflow in buffer
allocations.

The atomisp driver computes DVS and statistics buffer sizes using
unchecked arithmetic.  When dimensions are large, the product can
silently wrap, causing kvmalloc() to allocate an undersized buffer.

kvmalloc_objs() uses size_mul() internally, which saturates to SIZE_MAX
on overflow, so kvmalloc() returns NULL instead of succeeding with too
few bytes.  array_size() provides the same overflow protection for the
two-factor dimension products.

Suggested-by: Andy Shevchenko <andy.shevchenko@gmail.com>
Signed-off-by: Feng Ning <feng@innora.ai>
[rodrigo: rebased; convert only the sites left open-coded after
 commit d178c7ca8fef ("staging: media: atomisp: use array3_size()
 for overflow-safe allocation")]
Signed-off-by: Rodrigo Gobbi <rodrigo.gobbi.7@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Feng Ning <feng@innora.ai>
---
 .../staging/media/atomisp/pci/sh_css_params.c | 101 +++++++-----------
 1 file changed, 36 insertions(+), 65 deletions(-)

diff --git a/drivers/staging/media/atomisp/pci/sh_css_params.c b/drivers/st=
aging/media/atomisp/pci/sh_css_params.c
index 8420a22fd8f0..adc329be8b0b 100644
--- a/drivers/staging/media/atomisp/pci/sh_css_params.c
+++ b/drivers/staging/media/atomisp/pci/sh_css_params.c
@@ -6,6 +6,7 @@
=20
 #include <linux/overflow.h>
 #include <linux/math.h>
+#include <linux/slab.h>
=20
 #include "gdc_device.h"=09=09/* gdc_lut_store(), ... */
 #include "isp.h"=09=09=09/* ISP_VEC_ELEMBITS */
@@ -4151,7 +4152,7 @@ struct ia_css_3a_statistics *
 ia_css_3a_statistics_allocate(const struct ia_css_3a_grid_info *grid)
 {
 =09struct ia_css_3a_statistics *me;
-=09int grid_size;
+=09size_t grid_size;
=20
 =09IA_CSS_ENTER("grid=3D%p", grid);
=20
@@ -4162,8 +4163,8 @@ ia_css_3a_statistics_allocate(const struct ia_css_3a_=
grid_info *grid)
 =09=09goto err;
=20
 =09me->grid =3D *grid;
-=09grid_size =3D grid->width * grid->height;
-=09me->data =3D kvmalloc(grid_size * sizeof(*me->data), GFP_KERNEL);
+=09grid_size =3D array_size(grid->width, grid->height);
+=09me->data =3D kvmalloc_objs(*me->data, grid_size);
 =09if (!me->data)
 =09=09goto err;
 =09/* No weighted histogram, no structure, treat the histogram data as a b=
yte dump in a byte array */
@@ -4236,6 +4237,7 @@ struct ia_css_dvs_coefficients *
 ia_css_dvs_coefficients_allocate(const struct ia_css_dvs_grid_info *grid)
 {
 =09struct ia_css_dvs_coefficients *me;
+=09size_t cnt;
=20
 =09assert(grid);
=20
@@ -4245,15 +4247,13 @@ ia_css_dvs_coefficients_allocate(const struct ia_cs=
s_dvs_grid_info *grid)
=20
 =09me->grid =3D *grid;
=20
-=09me->hor_coefs =3D kvmalloc(grid->num_hor_coefs *
-=09=09=09=09 IA_CSS_DVS_NUM_COEF_TYPES *
-=09=09=09=09 sizeof(*me->hor_coefs), GFP_KERNEL);
+=09cnt =3D array_size(grid->num_hor_coefs, IA_CSS_DVS_NUM_COEF_TYPES);
+=09me->hor_coefs =3D kvmalloc_objs(*me->hor_coefs, cnt);
 =09if (!me->hor_coefs)
 =09=09goto err;
=20
-=09me->ver_coefs =3D kvmalloc(grid->num_ver_coefs *
-=09=09=09=09 IA_CSS_DVS_NUM_COEF_TYPES *
-=09=09=09=09 sizeof(*me->ver_coefs), GFP_KERNEL);
+=09cnt =3D array_size(grid->num_ver_coefs, IA_CSS_DVS_NUM_COEF_TYPES);
+=09me->ver_coefs =3D kvmalloc_objs(*me->ver_coefs, cnt);
 =09if (!me->ver_coefs)
 =09=09goto err;
=20
@@ -4277,6 +4277,7 @@ struct ia_css_dvs2_statistics *
 ia_css_dvs2_statistics_allocate(const struct ia_css_dvs_grid_info *grid)
 {
 =09struct ia_css_dvs2_statistics *me;
+=09size_t cnt;
=20
 =09assert(grid);
=20
@@ -4286,59 +4287,37 @@ ia_css_dvs2_statistics_allocate(const struct ia_css=
_dvs_grid_info *grid)
=20
 =09me->grid =3D *grid;
=20
-=09me->hor_prod.odd_real =3D kvmalloc(grid->aligned_width *
-=09=09=09=09=09 grid->aligned_height *
-=09=09=09=09=09 sizeof(*me->hor_prod.odd_real),
-=09=09=09=09=09 GFP_KERNEL);
+=09cnt =3D array_size(grid->aligned_width, grid->aligned_height);
+
+=09me->hor_prod.odd_real =3D kvmalloc_objs(*me->hor_prod.odd_real, cnt);
 =09if (!me->hor_prod.odd_real)
 =09=09goto err;
=20
-=09me->hor_prod.odd_imag =3D kvmalloc(grid->aligned_width *
-=09=09=09=09=09 grid->aligned_height *
-=09=09=09=09=09 sizeof(*me->hor_prod.odd_imag),
-=09=09=09=09=09 GFP_KERNEL);
+=09me->hor_prod.odd_imag =3D kvmalloc_objs(*me->hor_prod.odd_imag, cnt);
 =09if (!me->hor_prod.odd_imag)
 =09=09goto err;
=20
-=09me->hor_prod.even_real =3D kvmalloc(grid->aligned_width *
-=09=09=09=09=09  grid->aligned_height *
-=09=09=09=09=09  sizeof(*me->hor_prod.even_real),
-=09=09=09=09=09  GFP_KERNEL);
+=09me->hor_prod.even_real =3D kvmalloc_objs(*me->hor_prod.even_real, cnt);
 =09if (!me->hor_prod.even_real)
 =09=09goto err;
=20
-=09me->hor_prod.even_imag =3D kvmalloc(grid->aligned_width *
-=09=09=09=09=09  grid->aligned_height *
-=09=09=09=09=09  sizeof(*me->hor_prod.even_imag),
-=09=09=09=09=09  GFP_KERNEL);
+=09me->hor_prod.even_imag =3D kvmalloc_objs(*me->hor_prod.even_imag, cnt);
 =09if (!me->hor_prod.even_imag)
 =09=09goto err;
=20
-=09me->ver_prod.odd_real =3D kvmalloc(grid->aligned_width *
-=09=09=09=09=09 grid->aligned_height *
-=09=09=09=09=09 sizeof(*me->ver_prod.odd_real),
-=09=09=09=09=09 GFP_KERNEL);
+=09me->ver_prod.odd_real =3D kvmalloc_objs(*me->ver_prod.odd_real, cnt);
 =09if (!me->ver_prod.odd_real)
 =09=09goto err;
=20
-=09me->ver_prod.odd_imag =3D kvmalloc(grid->aligned_width *
-=09=09=09=09=09 grid->aligned_height *
-=09=09=09=09=09 sizeof(*me->ver_prod.odd_imag),
-=09=09=09=09=09 GFP_KERNEL);
+=09me->ver_prod.odd_imag =3D kvmalloc_objs(*me->ver_prod.odd_imag, cnt);
 =09if (!me->ver_prod.odd_imag)
 =09=09goto err;
=20
-=09me->ver_prod.even_real =3D kvmalloc(grid->aligned_width *
-=09=09=09=09=09  grid->aligned_height *
-=09=09=09=09=09  sizeof(*me->ver_prod.even_real),
-=09=09=09=09=09  GFP_KERNEL);
+=09me->ver_prod.even_real =3D kvmalloc_objs(*me->ver_prod.even_real, cnt);
 =09if (!me->ver_prod.even_real)
 =09=09goto err;
=20
-=09me->ver_prod.even_imag =3D kvmalloc(grid->aligned_width *
-=09=09=09=09=09  grid->aligned_height *
-=09=09=09=09=09  sizeof(*me->ver_prod.even_imag),
-=09=09=09=09=09  GFP_KERNEL);
+=09me->ver_prod.even_imag =3D kvmalloc_objs(*me->ver_prod.even_imag, cnt);
 =09if (!me->ver_prod.even_imag)
 =09=09goto err;
=20
@@ -4377,51 +4356,43 @@ ia_css_dvs2_coefficients_allocate(const struct ia_c=
ss_dvs_grid_info *grid)
=20
 =09me->grid =3D *grid;
=20
-=09me->hor_coefs.odd_real =3D kvmalloc(grid->num_hor_coefs *
-=09=09=09=09=09  sizeof(*me->hor_coefs.odd_real),
-=09=09=09=09=09  GFP_KERNEL);
+=09me->hor_coefs.odd_real =3D kvmalloc_objs(*me->hor_coefs.odd_real,
+=09=09=09=09=09       grid->num_hor_coefs);
 =09if (!me->hor_coefs.odd_real)
 =09=09goto err;
=20
-=09me->hor_coefs.odd_imag =3D kvmalloc(grid->num_hor_coefs *
-=09=09=09=09=09  sizeof(*me->hor_coefs.odd_imag),
-=09=09=09=09=09  GFP_KERNEL);
+=09me->hor_coefs.odd_imag =3D kvmalloc_objs(*me->hor_coefs.odd_imag,
+=09=09=09=09=09       grid->num_hor_coefs);
 =09if (!me->hor_coefs.odd_imag)
 =09=09goto err;
=20
-=09me->hor_coefs.even_real =3D kvmalloc(grid->num_hor_coefs *
-=09=09=09=09=09   sizeof(*me->hor_coefs.even_real),
-=09=09=09=09=09   GFP_KERNEL);
+=09me->hor_coefs.even_real =3D kvmalloc_objs(*me->hor_coefs.even_real,
+=09=09=09=09=09=09grid->num_hor_coefs);
 =09if (!me->hor_coefs.even_real)
 =09=09goto err;
=20
-=09me->hor_coefs.even_imag =3D kvmalloc(grid->num_hor_coefs *
-=09=09=09=09=09   sizeof(*me->hor_coefs.even_imag),
-=09=09=09=09=09   GFP_KERNEL);
+=09me->hor_coefs.even_imag =3D kvmalloc_objs(*me->hor_coefs.even_imag,
+=09=09=09=09=09=09grid->num_hor_coefs);
 =09if (!me->hor_coefs.even_imag)
 =09=09goto err;
=20
-=09me->ver_coefs.odd_real =3D kvmalloc(grid->num_ver_coefs *
-=09=09=09=09=09  sizeof(*me->ver_coefs.odd_real),
-=09=09=09=09=09  GFP_KERNEL);
+=09me->ver_coefs.odd_real =3D kvmalloc_objs(*me->ver_coefs.odd_real,
+=09=09=09=09=09       grid->num_ver_coefs);
 =09if (!me->ver_coefs.odd_real)
 =09=09goto err;
=20
-=09me->ver_coefs.odd_imag =3D kvmalloc(grid->num_ver_coefs *
-=09=09=09=09=09  sizeof(*me->ver_coefs.odd_imag),
-=09=09=09=09=09  GFP_KERNEL);
+=09me->ver_coefs.odd_imag =3D kvmalloc_objs(*me->ver_coefs.odd_imag,
+=09=09=09=09=09       grid->num_ver_coefs);
 =09if (!me->ver_coefs.odd_imag)
 =09=09goto err;
=20
-=09me->ver_coefs.even_real =3D kvmalloc(grid->num_ver_coefs *
-=09=09=09=09=09   sizeof(*me->ver_coefs.even_real),
-=09=09=09=09=09   GFP_KERNEL);
+=09me->ver_coefs.even_real =3D kvmalloc_objs(*me->ver_coefs.even_real,
+=09=09=09=09=09=09grid->num_ver_coefs);
 =09if (!me->ver_coefs.even_real)
 =09=09goto err;
=20
-=09me->ver_coefs.even_imag =3D kvmalloc(grid->num_ver_coefs *
-=09=09=09=09=09   sizeof(*me->ver_coefs.even_imag),
-=09=09=09=09=09   GFP_KERNEL);
+=09me->ver_coefs.even_imag =3D kvmalloc_objs(*me->ver_coefs.even_imag,
+=09=09=09=09=09=09grid->num_ver_coefs);
 =09if (!me->ver_coefs.even_imag)
 =09=09goto err;
=20
--=20
2.55.0


