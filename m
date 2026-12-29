Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542730;
	b=c/nHd5o+12oZDjRI8rVuyreovX7CI7VsnlO/29Ks6dNpfWdm6mggtNGVtVWhx5hxO7WA
	 EhAjGMMEKRgV0tuAqAwbU0Jj26FiOf39TNeQZYlPagmmVgLfFIHHlgQwxaf0HWTsfa+lI
	 dYwopDVirDgqyFIYgbd1GPRjAEBoQee7rpyjZ9u/KBYKDBnracNB8eipWMLcW1CQozEE5
	 nyQ1GLTQT+mn65X1fenllaMSqBxwToK9n+MwGY8Nntd7NPzd0GVKgl3B5VEvUD7zteBuf
	 kYtVfIXYHxWn7tjd6cfyYUbg2sw0AJ8MeL1wolRxudWLECK1lD7FYc9ya4Lzqp42KwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542730;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=c0hKB7zyT1Iul2o44cI/aulpo+M/J0g3sQVPlo4Doew=;
	b=toKI+Nra3sj4tW9vHLKclq1VK0MSiJ9SyKuzb3qFx8SQuwiSwLsdtHtwFS1qIYPcUlBf
	 vE8KgOknYGLxioguyT9m4jfNh0c0pmYL6mQ0sq1hC/DukbUbQVQOVvfjRcSeR2SiV2S54
	 +j7v4cyOnqRcSImZez2QM9I/yLUyl11YYpeJoHktN3vY71TvwJTP5MyLnucwfmjgY9rsX
	 hgFPega3fZ2a4S4f55EG4rwJl99kJIHrKPMMIQXdK5YI3A8KJpJRSm0rMe/VIObayy/+w
	 4sG6ch9jxrNrCypom04ibOmt4msEaxmelKOeMwvPfs/gmimWRgehbaVYwG2dr3FiV4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E0AA606A31F
	for <linux-staging@lists.linux.dev>; Tue, 29 Dec 2026 11:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E0AA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 31F56100453; Tue, 29 Dec 2026 12:12:06 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 774C1C02A7; Tue, 29 Dec 2026 12:05:01 +0100 (CET)
Date: Tue, 29 Dec 2026 12:05:01 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-staging@lists.linux.dev, linux-mips@vger.kernel.org
Subject: Re: [PATCH 2/2] staging: octeon: set the port device-tree node on
 the net_device
Message-ID: <azOT3QEXEX8K3dZa@alpha.franken.de>
References: <20261223134155.26752-1-kaloz@kernel.org>
 <20261223134155.26752-3-kaloz@kernel.org>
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
In-Reply-To: <20261223134155.26752-3-kaloz@kernel.org>

On Wed, Dec 23, 2026 at 02:41:55PM +0100, Imre Kaloz wrote:
> A DSA switch whose CPU port names an octeon port as its "ethernet"
> conduit is matched against the net_device's device node, which the
> driver never sets. The switch then defers probing forever. Set it to
> the port's node.
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
>  drivers/staging/octeon/ethernet.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/staging/octeon/ethernet.c b/drivers/staging/octeon/ethernet.c
> index daf032709286..49de6f4cd1aa 100644
> --- a/drivers/staging/octeon/ethernet.c
> +++ b/drivers/staging/octeon/ethernet.c
> @@ -854,6 +854,8 @@ static int cvm_oct_probe(struct platform_device *pdev)
>  				free_netdev(dev);
>  				continue;
>  			}
> +			/* A DSA switch finds its conduit by the port node */
> +			dev->dev.of_node = priv->of_node;
>  
>  			INIT_DELAYED_WORK(&priv->port_periodic_work,
>  					  cvm_oct_periodic_worker);
> -- 
> 2.47.3

Tested-by: Thomas Bogendoerfer <tsbogend@alpha.franken.de>

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
