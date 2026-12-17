Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516470;
	b=3f7mX3jF2vYRpvchc46XrvEaUGksMmVRyVUqq163BRpsMS5yU/oT/VSJzQm1lusQHF3e
	 2NGTYSoqK6+hC0PcGKPHcPId9rw+VwHtH2lzLNpRVfgB9XVwdM8gca9aRbRR43K4Ra1T7
	 3F1Jx2knd+9s3cMzDB6yS1CdseKDJlAwf+abU89c0NfcZZnU32zKh3euwIF9/QVstSdEB
	 yKVAQpSPOLVifC4q2vh0Cc32LeJugd849cgrMpmkQkFWORhNcz0ojKSXsCoBKWu4W9NOq
	 a2FbxK6StPo4jY391QDrAdbdXJx8cSU8Reo0KzVaQnk/B7q0gUK62jzfwU2+asfSKAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516470;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gnheyFcHtGiWriGoJhugTcRImToJb88Yrrj9oV9gWhw=;
	b=W1dSh66uFOdJRK28uj0c6qw1cR55lhrow8nfcXf/RP5vH3/qT8lF8qg7d0PFkI4nPx5b
	 XPkNRs9zRYnsHFLeyhZw52/DbmSgmMCMFBy27BxcdpHmYFsp2pTIrQr5wOYEogLG2S/k+
	 JuWyy3qyzH9VL8CLCYST9hQdBQcX6Ugjai15HqHBJQ7OqX1ICMPA44JPNGhQJN7JsxAVx
	 I9kBpm/tJlMuV2U1L9/P0Sa7vn2RFq4V8FbZ4IvnLvdwsjmJSJKmlMeFD+FuKjiMCtjtp
	 oUTcS2Ia1P1Wl/zqhdS+dZe/CGh/ZRJfJ3Eld7uKs2uvCn5iLNYz/+OTAtzrjTxqa1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i9difdpU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F180C606A31D
	for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 14:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i9difdpU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AB731F00936;
	Thu, 17 Dec 2026 14:07:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797516469;
	bh=gnheyFcHtGiWriGoJhugTcRImToJb88Yrrj9oV9gWhw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i9difdpUxItQuo99O0Z7pCYaZyJpyPqWkIryhztYzciAvp7/I2RAzpYClcb2d4Dcq
	 fJdmNtmkZ54Q3JiHgpvqYtVfJjQCeymptV8HGwtPlJm0xc+sU20R1cSSkl/+4xX2AA
	 T956PBNQEu6Daxeyj/mMEIUJ0o1PpXzzEiIJl3+I=
Date: Thu, 17 Dec 2026 15:04:54 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Petr Nemecek <petr.nemec11111@gmail.com>
Cc: linux-staging@lists.linux.dev
Subject: Re: [PATCH v2] staging: octeon: add interface registration helper
Message-ID: <2026121730-lankiness-pastime-fd02@gregkh>
References: <20261217133630.94763-1-petr.nemec11111@gmail.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217133630.94763-1-petr.nemec11111@gmail.com>

On Thu, Dec 17, 2026 at 02:36:30PM +0100, Petr Nemecek wrote:
> - Add a common helper for registering OCTEON network

Why?

> - interfaces to avoid duplicating registration logic.

Why?

> 
> Signed-off-by: Petr Nemecek <petr.nemec11111@gmail.com>
> ---
>  drivers/staging/octeon/ethernet.c | 34 +++++++++++++++++++++++--------
>  1 file changed, 26 insertions(+), 8 deletions(-)

You added more code than removed :(

How was this found and tested?

thanks,

greg k-h
