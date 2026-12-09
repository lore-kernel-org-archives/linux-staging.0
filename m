Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819494;
	b=G5bF6TxkSO8G4rInqdpch5zVM4j0YDTBF+QXQ/vGskS24I6FtF0jsYtH5N6Fzg1aiZO0
	 pFgVAUvI7tL9WKbrsgkAeK7rR2FlJUFJKohtUX3WIKnFDSbIyxWDBrEEkmoTHiDf0Q2oc
	 K/pQb2RMKO8R2lM0cvKR4Hx6ITt5I8WFVYP8xFxdsse4BueFJX/8IYm9+JimJ8oVVRh8h
	 lVyjChxOLXkZsKLYl1dXerl0PVVaz9ciJClZayz5qzSoVi2OmDbmWCbJAL0bfo5bytskC
	 dqUY1PNfjNqIaE3Adzw7VIeRbd/85XSIrA2RxHSN+lIJInD44sJxouPYaEBfSsjZjWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819494;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kQKdSnFdDPtA0K8uMz0kqSd2NW6giU2DHC5qYieIBj4=;
	b=gh1wu3dvRrjyY5HPjNQbpHzkN1Zo0s+7Peb1ajZ+IOXH8s9FUEAaEor8kggG6W+ObEEP
	 poeBWmz8kDSFV7Vfzzi7sxGqH5MIqI7j4TSILC0vcdUZwNEKKEIZoUV7/kYWUFNwYVi5p
	 mUWq4I5fWlFri5Ck3nshnzZuhAqEyBHr0ASHM1qg952ENSw2nKpeQNz5fTlXnCXhK2HSn
	 J2/x6p3QWkmsYAiDIev0CHp3vhLarwaj8nCvN5EMQp8jGcbsbT4WTYP9FUlBkxFuXnHw0
	 LiQW7s0FIiJLY59C8+QP3POVR81U7eGgeVwKlYLB2mIzaQhmZAQEjrpH7kM0tQiPEKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=obMvU9ZT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB4B606A32D
	for <linux-staging@lists.linux.dev>; Wed,  9 Dec 2026 12:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=obMvU9ZT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14EAB1F00A04;
	Wed,  9 Dec 2026 12:31:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796819494;
	bh=kQKdSnFdDPtA0K8uMz0kqSd2NW6giU2DHC5qYieIBj4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=obMvU9ZTYtUwjxfLiTaOcY34ZnGU8Oy/gOturJTblln1hOWqSpZGrwajPCEKkU9/W
	 cdnJCB05DHFFtsfBvVrOX0nLtTjf6V/XFnyON570xgW/NgWEYAlzJrvWD5AbUz/6kA
	 HIWbDljRcFh1MmDIQqd/s3rtFsaJUYgjDO7zjLsY=
Date: Wed, 9 Dec 2026 21:31:29 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Adarsh Chaudhary <adarshchahal5998@gmail.com>
Cc: linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: axis-fifo: use devm_platform_ioremap_resource()
Message-ID: <2026120916-creme-imbecile-57a1@gregkh>
References: <20261209115538.16140-1-adarshchahal5998@gmail.com>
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
In-Reply-To: <20261209115538.16140-1-adarshchahal5998@gmail.com>

On Wed, Dec 09, 2026 at 11:55:37AM +0000, Adarsh Chaudhary wrote:
> In axis_fifo_probe(), the struct resource pointer passed to
> devm_platform_get_and_ioremap_resource() is never used. Switch to
> devm_platform_ioremap_resource() and remove the unused r_mem variable
> along with redundant local variable initializations.
> 
> Signed-off-by: Adarsh Chaudhary <adarshchahal5998@gmail.com>
> ---
>  drivers/staging/axis-fifo/axis-fifo.c | 7 +++----
>  1 file changed, 3 insertions(+), 4 deletions(-)

How was this found and tested?

thanks,

greg k-h
