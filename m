Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462900;
	b=j+bGhNzSNzm63vD0xS64NjmTtbedRzFAC+HyCoONRzHf2sATVAHAKn9ra3/a7gbHHZUn
	 2yWk/lYzByY5BwEssNdvWZFM4ezfhHJ9usTQoxW3gPCpMmiKXeob4xQ1MvJICJ9nIhBJF
	 9sK8XInqWwt3XBeNQNoCMwNSA2tVN95Sn56AgK6u8dLYjG1p/DbuOzxJ85XT3j/FhWGJG
	 nr8S0anqahTd29CmymEWq8x5qA1wb/bAKcTTjNQG7mLL3g121J8eo6li/cdILbU62EjLQ
	 TStKxN8w9qQ5VQ9sWfubhNRfKUaySK/EOvsH+p6AJb4aohVchzfD/gq9as+ezEvomiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462900;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6IwDZt4O17KHw8sC9DaSxkSAtSqoXxS+8Zdd+i0W0eU=;
	b=z5RXgdc15EaZhHz6jx7EiOfsIcEUb4zKwXpVlkfIk4PiHlm5eb5+0t9+q4dCYT2NviD4
	 zRnXlEyH8BMN6xxVqu9yO7ENvirfbt+UzYF9pC0jUH7cXk+pgVSIUZGHx1QIbWRfIxs6C
	 7KS2W39evygfJ1x5pHcM439d8ojvv8QR/2OUJC24EMIo2RmQlyf7oYHy5cc52O8zJEjnG
	 XFIl+oXO6P94eJx36MJAJg2sz0lVk31FWSsPkOVGdDjjgC/WGTXajBD3csjcEIF49DMLt
	 zjPXISwuKAkQJJZSpx4U8fnwqWPz3IOMgoIkH0Ee5iU9+4C3CP/+PsXYorrhu/fpI8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=innora.ai;
	spf=pass smtp.mailfrom=innora.ai;
	dkim=pass header.d=innora.ai header.i=@innora.ai header.a=rsa-sha256 header.s=protonmail3 header.b=XgO7kVCv;
	arc=none smtp.remote-ip=109.224.244.20
Received: from mail-24420.protonmail.ch (mail-24420.protonmail.ch [109.224.244.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF90606A320
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 23:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEF90606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=innora.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=innora.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=innora.ai header.i=@innora.ai header.a=rsa-sha256 header.s=protonmail3 header.b=XgO7kVCv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=innora.ai;
	s=protonmail3; t=1797462896; x=1797722096;
	bh=6IwDZt4O17KHw8sC9DaSxkSAtSqoXxS+8Zdd+i0W0eU=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=XgO7kVCv9M3cszf/zPLc3cskCr/aCdR9eQ2Zhq6PIKpMKQWHg7kuZXAqtySxRdlOt
	 YpRs2cLcciUIvNGZ2OpnA0uVX5CDvcQRqWsYg/RE/BGuB49l4Gu19NPuT7fT+5m4WG
	 hdqc37wEgkUEmeF0VhHue4ouLrfqjaSA1/vEJpkl6zex5271Ku2C1L9OwTSCSbg+tF
	 Lm5CpgtmxqWEFgrS+DdNPzXfUMnJ9ZPg8vB/MU4M2Lsjd/9c7zknWyMqpp2OQu6I28
	 vz6vHp6HA4YmN0wnQSmLxMl60Vd9/0SlGBwqzaqp/yHtJ8zOiDf5tJdxr6zbPIjhbe
	 br+lyy0/8EEXw==
Date: Wed, 16 Dec 2026 23:14:51 +0000
To: Hans de Goede <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, Andy Shevchenko <andy@kernel.org>
From: Feng Ning <feng@innora.ai>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-media@vger.kernel.org, linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org, Rodrigo Gobbi <rodrigo.gobbi.7@gmail.com>, ~lkcamp/patches@lists.sr.ht, linux-kernel-mentees@lists.linux.dev
Subject: [PATCH v5 0/3] staging: media: atomisp: use kvmalloc_objs() and drop redundant OOM messages
Message-ID: <20261216231438.58998-1-feng@innora.ai>
Feedback-ID: 140578448:user:proton
X-Pm-Message-ID: a70579b03a2e16d8a91190db0b01003f5d36acb3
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

Several allocations in the atomisp driver still size their buffers with
open-coded multiplication, e.g. width * height * sizeof(*p). When the
dimensions are large the product can silently wrap, causing kvmalloc()
to allocate an undersized buffer.

Convert the sites in sh_css_metrics.c and sh_css_params.c that still
compute buffer sizes from run-time counts or dimensions this way to
kvmalloc_objs(), using array_size() where the element count is itself
a product. Both kvmalloc_objs() and array_size() use size_mul(), which
saturates to SIZE_MAX on overflow, so kvmalloc() returns NULL instead
of allocating too few bytes.

This continues the work started in commit d178c7ca8fef ("staging: media:
atomisp: use array3_size() for overflow-safe allocation"). 2/3 is my
earlier patch [1], which Rodrigo rebased to cover only the sites that
commit left open-coded.

While here, drop the redundant IA_CSS_ERROR("out of memory") messages in
alloc_dvs_6axis_table() (sh_css_param_dvs.c): the memory management core
already emits a far more detailed warning on allocation failure.

Rodrigo is short on time and agreed to let me take the series over [2],
so I am reposting it on top of the current media tree. There are no code
changes since v4, and all three patches carry Andy's Reviewed-by.

Compile-tested only (no atomisp hardware available): built
drivers/staging/media/atomisp/ under allmodconfig (x86_64 and i386 with
gcc 14.2, x86_64 with clang 19.1), and ran W=3D1, sparse and smatch on the
touched files before and after the series, with no new warnings.

[1] https://lore.kernel.org/all/20260413112904.98864-1-feng@innora.ai/
[2] https://lore.kernel.org/all/aa66ac2a-e51a-45eb-92a7-ec914eccb0c3@gmail.=
com/

Changes in v5:
- Rebased onto media-committers next (fe39b5f05004); the patches apply
  cleanly, with no code changes.
- Added my Signed-off-by as the submitter to all three patches. 2/3,
  which I wrote and Rodrigo then reworked, therefore carries it twice;
  checkpatch reports that as a duplicate signature.

v4: https://lore.kernel.org/all/20260714225235.47134-1-rodrigo.gobbi.7@gmai=
l.com/
v3: https://lore.kernel.org/all/20260623221028.40238-1-rodrigo.gobbi.7@gmai=
l.com/
v2: https://lore.kernel.org/all/20260622224402.34001-1-rodrigo.gobbi.7@gmai=
l.com/
v1: https://lore.kernel.org/all/20260609215110.118860-1-rodrigo.gobbi.7@gma=
il.com/

Feng Ning (1):
  staging: media: atomisp: use kvmalloc_objs() for overflow-safe
    allocation

Rodrigo Gobbi (2):
  staging: media: atomisp: use kvmalloc_objs() in make_histogram()
  staging: media: atomisp: drop redundant out-of-memory messages

 .../media/atomisp/pci/sh_css_metrics.c        |  11 +-
 .../media/atomisp/pci/sh_css_param_dvs.c      |   5 -
 .../staging/media/atomisp/pci/sh_css_params.c | 101 +++++++-----------
 3 files changed, 41 insertions(+), 76 deletions(-)


base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
--=20
2.55.0


