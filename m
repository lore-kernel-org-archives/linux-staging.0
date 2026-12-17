Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526487;
	b=urB8ZdZWM5+7U1y+J8dDe68nWU+BB9YcR1h4O51xoqKr6j599GyzQGOk07CLSzono+YY
	 iJP0co8ubv5e5ZF1ydnGCTUm/IGymTDjrapVSBuRQeO7emVTg3EIPgA6a0dG7p1zIoNH5
	 466INzlGclZlxr2Am/FcToHXbO62utmSiaU/zuLKrU+hmsqPQd8BEnDIvmzEY82XV+tVJ
	 TbwM3GV+8REvZqZmBaZciq4+4uE4qSdszWoUxAAf2Hw52SdXqDQ6T3L1T7RKyaByXdYmO
	 Rh+vWmYRP0XcSDWepuVCMfIL/3NfI96/mfuQDSrvawNVZbWewEd8K9K4mUp0qfTLXQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526487;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=bTH6s9qwHFm8DOEVlQAM9vnWA/3P1T30B+QYmbgDwEE=;
	b=cd7lFpSvqp80DtMuptI9IuWsNfax3M66obnGhtgiwIPt11hbn412A7gDuDODKJG4eL2L
	 qM+yT6adn1fqDe63gGjTFc3TaEPNxNVoRDHJcKUlkX04SEKHx9MNN0ZhnheNSzEdoZmeV
	 EZUfcw8OJXpUetupn2tHGnsj8PGPW/yWM6cHc/lzcb1SQqsSy9zSFlo1dHsoNFtb1iScp
	 hin4BO3m11a2+OMo9ZN5xoTOlZqIaWCXgPXSEh9l7kqh1peADD8yfRTRI49Zi+xnEDMtu
	 nsgcqqamkh1honhR958/2hUzqfe2qiMOXmcrRDK9FGSwP71Cp4PwUt3PMoS6OanTJFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yMfGPZH1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8CC8606A32C
	for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 16:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yMfGPZH1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B97511F000D9;
	Thu, 17 Dec 2026 16:54:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797526487;
	bh=bTH6s9qwHFm8DOEVlQAM9vnWA/3P1T30B+QYmbgDwEE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=yMfGPZH1gaLRU00y8arT1GvYp7D8MbMO9qBa2SU4AipcG9SjYjC8fV6nW2DI/IEiu
	 aXiFYBmPz2dgmCRfvCZ0a3d1Y8l8hO9LpuxjSIrsZ+jVh0gyVMYUyO0o2FytUmKkwW
	 qRM3YXrfoUbim/DhWqFahp4ngxLnn5wwSG889VS8=
Date: Thu, 17 Dec 2026 17:49:46 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Petr Nemecek <petr.nemec11111@gmail.com>
Cc: linux-staging@lists.linux.dev
Subject: Re: [PATCH v3] staging: octeon: add interface registration helper
Message-ID: <2026121726-rehire-unblock-c3a7@gregkh>
References: <20261217161710.34714-1-petr.nemec11111@gmail.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217161710.34714-1-petr.nemec11111@gmail.com>

On Thu, Dec 17, 2026 at 05:17:10PM +0100, Petr Nemecek wrote:
> - Removed the duplicate “strscpy” function

Why?  Doesn't look "duplicated" to me.  The function you removed looked
incorrectly named, that's about it.

How was this found and tested?


> 
> Signed-off-by: Petr Nemecek <petr.nemec11111@gmail.com>
> ---
>  drivers/staging/octeon/ethernet.c | 22 +++-------------------
>  1 file changed, 3 insertions(+), 19 deletions(-)
> 
> diff --git a/drivers/staging/octeon/ethernet.c b/drivers/staging/octeon/ethernet.c
> index fcaf78e84a20..f7083a1eccdd 100644
> --- a/drivers/staging/octeon/ethernet.c
> +++ b/drivers/staging/octeon/ethernet.c
> @@ -684,15 +684,6 @@ static void cvm_set_rgmii_delay(struct octeon_ethernet *priv, int iface,
>  		priv->phy_mode = PHY_INTERFACE_MODE_RGMII;
>  }
>  
> -static int cmv_oct_register_interface(struct net_device *pdevice, char *pname)
> -{
> -	if (!pdevice || !pname)
> -		return -EINVAL;
> -
> -	strscpy(dev->name, pname, sizeof(dev->name));
> -	return 0;
> -}
> -
>  static int cvm_oct_probe(struct platform_device *pdev)
>  {
>  	int num_interfaces;
> @@ -809,10 +800,7 @@ static int cvm_oct_probe(struct platform_device *pdev)
>  			priv->imode = CVMX_HELPER_INTERFACE_MODE_DISABLED;
>  			priv->port = CVMX_PIP_NUM_INPUT_PORTS;
>  			priv->queue = -1;
> -
> -			if (cmv_oct_register_interface(dev, "pow%d") < 0)
> -				netdev_err(dev, "Failed to register interface name for device");
> -
> +			strscpy(dev->name, "pow%d", sizeof(dev->name));
>  			for (qos = 0; qos < 16; qos++)
>  				skb_queue_head_init(&priv->tx_free_list[qos]);
>  			dev->min_mtu = VLAN_ETH_ZLEN - mtu_overhead;
> @@ -875,8 +863,7 @@ static int cvm_oct_probe(struct platform_device *pdev)
>  			dev->min_mtu = VLAN_ETH_ZLEN - mtu_overhead;
>  			dev->max_mtu = OCTEON_MAX_MTU - mtu_overhead;
>  
> -			char *dev_interfce = NULL;
> -
> +			char dev_interfce[IFNAMSIZ] = {0};

Odd change, why?  You didn't document that.  And why is a new variable
in the middle of the function?

thanks,

greg k-h
