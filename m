Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526494;
	b=rHlZ76WL0Qiy4pSbenW2fpSKeNIIfGojxc+RtJqURiN+vIoYNWpdDxfIKaUbCAi0qCmz
	 CRHQWjjtItu1sTKtTUbKATx0rzOsl4+c3yFh6kjHMAfdLBxGom8Y9JjaQy3z8J6W60p+F
	 6Kruw2Ohabb02bK7eZiktkuCM9ixrHHFvfUTqSUuB9ON4b21min1WoPeg3bZxi6P8ZYNW
	 +b2Gm/nkVpVV1lDz0X9AktMx297N0ov7k2ayy48zArqwYk0dIczBrtFwGj+0celn5eDWX
	 IZVn/zUG4uZfg+e4NfEGx3o5whtBHinu1WwBZpzE6mqHNJ+9EqcfBE1a55O2qT4Wn+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526494;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VTjl/t/n6dU5T+nEBRiCEY2QWu4/2G5MWFIUb+IqMwI=;
	b=E8FaSMON/xS8yOoKRFh9hs0pE0hPd9pF3jelW1AAkuplS8QhGiiL0+BFXS42C8YIUyeu
	 f2Z+sL1Df+7Gsfk4QBOREj4mhbkqUhPPgS+LX/6O5obHKsYdDdeDf8nmRJu96aaDpJTwq
	 bednD0J/91JI5JkT01OFCRKwECRtZzDSEntEs+3ujWME5kk9xkIwRlJGi7OFK637Miu5a
	 Sz3Yj0JmF4i4AF3qAjyqOsfb2tha65RJ76J538eZl1TreOfnofR1eXkU0G5nZgfyWq6pe
	 W5tIH9Dij66QIatAo/Dj7VxowgUfUK5Mzr0NQvppx0WRDJAf831q6/NvTJunStyFyjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X6UtpSTE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90508606A32E
	for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 16:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X6UtpSTE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80A3B1F000D9;
	Thu, 17 Dec 2026 16:54:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797526494;
	bh=VTjl/t/n6dU5T+nEBRiCEY2QWu4/2G5MWFIUb+IqMwI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=X6UtpSTEsbXihmBB/tz5jss3NOebhP6uPOUnga8cWwP+rHIRXlgYn7sq+S3irXfBH
	 kOl0yXMrnrN9Gjo78IQt/tM/dsOvjBg0estokY2zQ64msa8B9Gnp8VnVCPYzY6kMPz
	 CzON2GNzFl/1b2Vt6t2rfw+J4qT/WZqoKydiOdVw=
Date: Thu, 17 Dec 2026 17:52:29 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Petr Nemecek <petr.nemec11111@gmail.com>
Cc: linux-staging@lists.linux.dev
Subject: Re: [PATCH v4] staging: octeon: remove duplicate function "strscpy"
Message-ID: <2026121716-facebook-eldest-40d6@gregkh>
References: <20261217164503.53191-1-petr.nemec11111@gmail.com>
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
In-Reply-To: <20261217164503.53191-1-petr.nemec11111@gmail.com>

On Thu, Dec 17, 2026 at 05:45:03PM +0100, Petr Nemecek wrote:
> - Remove duplicated function "strscpy"
> - Create array of char with length 16 and set interface name by switch case
>   and then execute "strscpy" function
> 
> Signed-off-by: Petr Nemecek <petr.nemec11111@gmail.com>
> ---
>  drivers/staging/octeon/ethernet.c | 16 +++++++++-------
>  1 file changed, 9 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/staging/octeon/ethernet.c b/drivers/staging/octeon/ethernet.c
> index dea5696a6642..96c19d8524b1 100644
> --- a/drivers/staging/octeon/ethernet.c
> +++ b/drivers/staging/octeon/ethernet.c
> @@ -863,6 +863,7 @@ static int cvm_oct_probe(struct platform_device *pdev)
>  			dev->min_mtu = VLAN_ETH_ZLEN - mtu_overhead;
>  			dev->max_mtu = OCTEON_MAX_MTU - mtu_overhead;
>  
> +			char dev_interface[IFNAMSIZ] = {0};
>  			switch (priv->imode) {
>  			/* These types don't support ports to IPD/PKO */
>  			case CVMX_HELPER_INTERFACE_MODE_DISABLED:
> @@ -872,43 +873,44 @@ static int cvm_oct_probe(struct platform_device *pdev)
>  
>  			case CVMX_HELPER_INTERFACE_MODE_NPI:
>  				dev->netdev_ops = &cvm_oct_npi_netdev_ops;
> -				strscpy(dev->name, "npi%d", sizeof(dev->name));
> +				dev_interface = "npi%d";
>  				break;
>  
>  			case CVMX_HELPER_INTERFACE_MODE_XAUI:
>  				dev->netdev_ops = &cvm_oct_xaui_netdev_ops;
> -				strscpy(dev->name, "xaui%d", sizeof(dev->name));
> +				dev_interface = "xaui%d";
>  				break;
>  
>  			case CVMX_HELPER_INTERFACE_MODE_LOOP:
>  				dev->netdev_ops = &cvm_oct_npi_netdev_ops;
> -				strscpy(dev->name, "loop%d", sizeof(dev->name));
> +				dev_interface = "loop%d";
>  				break;
>  
>  			case CVMX_HELPER_INTERFACE_MODE_SGMII:
>  				priv->phy_mode = PHY_INTERFACE_MODE_SGMII;
>  				dev->netdev_ops = &cvm_oct_sgmii_netdev_ops;
> -				strscpy(dev->name, "eth%d", sizeof(dev->name));
> +				dev_interface = "loop%d";
>  				break;
>  
>  			case CVMX_HELPER_INTERFACE_MODE_SPI:
>  				dev->netdev_ops = &cvm_oct_spi_netdev_ops;
> -				strscpy(dev->name, "spi%d", sizeof(dev->name));
> +				dev_interface = "spi%d";
>  				break;
>  
>  			case CVMX_HELPER_INTERFACE_MODE_GMII:
>  				priv->phy_mode = PHY_INTERFACE_MODE_GMII;
>  				dev->netdev_ops = &cvm_oct_rgmii_netdev_ops;
> -				strscpy(dev->name, "eth%d", sizeof(dev->name));
> +				dev_interface = "eth%d";
>  				break;
>  
>  			case CVMX_HELPER_INTERFACE_MODE_RGMII:
>  				dev->netdev_ops = &cvm_oct_rgmii_netdev_ops;
> -				strscpy(dev->name, "eth%d", sizeof(dev->name));
> +				dev_interface = "eth%d";
>  				cvm_set_rgmii_delay(priv, interface,
>  						    port_index);
>  				break;
>  			}
> +			strscpy(dev->name, dev_interface, sizeof(dev->name));
>  
>  			if (priv->of_node && of_phy_is_fixed_link(priv->of_node)) {
>  				if (of_phy_register_fixed_link(priv->of_node)) {
> -- 
> 2.56.1
> 
> 

Hi,

This is the friendly patch-bot of Greg Kroah-Hartman.  You have sent him
a patch that has triggered this response.  He used to manually respond
to these common problems, but in order to save his sanity (he kept
writing the same thing over and over, yet to different people), I was
created.  Hopefully you will not take offence and will fix the problem
in your patch and resubmit it so that it can be accepted into the Linux
kernel tree.

You are receiving this message because of the following common error(s)
as indicated below:

- This looks like a new version of a previously submitted patch, but you
  did not list below the --- line any changes from the previous version.
  Please read the section entitled "The canonical patch format" in the
  kernel file, Documentation/process/submitting-patches.rst for what
  needs to be done here to properly describe this.

If you wish to discuss this problem further, or you have questions about
how to resolve this issue, please feel free to respond to this email and
Greg will reply once he has dug out from the pending patches received
from other developers.

thanks,

greg k-h's patch email bot
