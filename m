Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404123;
	b=lNfgy1yFwUj6MJcBj90Ij5CxlRBYesT3I6N++Bz+DI9jmLqK0b3FPpfwWP+vw3D5yCpA
	 ae7wmWrgW9AKbZnK2z0N1Kg2YQ2zZvNXbXn5xHJK7ItImOWhTOvQ+YcDFITM/6VE8rNb5
	 Y25nBj3/T/jDrnCVtxZxGvCvH0OpMx/kGsG332WnPS0xKCNpBJVjfe+6PVnO9twspB2FJ
	 1X+w8zZ2puSRqiUIeF+iSXXKDEPanb7uZt6dvyR7tDRqR0aS7WG9D3QO1QK4eVw7H8mZq
	 SFURUarS41Ye7XPvUfH/daFdl8Yo2SdhDjF5VwrxmaGTz/1BfhPnuA7KwP5V83BREiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404123;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=cviH7kTmkva+ogvbdJ3VRMEO/HJTSLelkNSeye1Z7mI=;
	b=idee15hTMp/thw+XvNkdW84tJgaRD9uFVp2p5pgFzmC89euPrV+v1ah2AXnz633FubH3
	 p9ukOr/7NUIHkbjW9YxdfEbeWKJZWZ2DQDairXQ4HGWZ5iTXjt+O3b2SQK1CAMBFeqgWz
	 AHlTs9K9gdVibytWFj29VcuJ6jybEOr6ntpHjq03NlivOrepPI7GCfdJp9w9UwyphAYs2
	 SNgD37p1R0uEtHK++RVhcKba3vjFOXh1IjVz54nxuNud0ITWLijkkr35cAErASXmtxFPu
	 tf8+nq/unBu+qzKQHCae2CeGvS3tAtEjYNnxXfKSLLvZxwrlDL334QI0Kf901Z+ed/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=enI7jOkx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 516DC606A31D
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 06:55:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=enI7jOkx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CB7A1F01562;
	Wed, 16 Dec 2026 06:55:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797404122;
	bh=cviH7kTmkva+ogvbdJ3VRMEO/HJTSLelkNSeye1Z7mI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=enI7jOkxZk4a9uvmCU6uA2UReD/tm3V4mXBRXzQfn0qaWK1gOGwMqVbQREwF9Ld8P
	 K3Bh1evqvqzpcxDOg+Zt8r2WFlY2Raue3D3WKcZ6H3/0/kKDGPa+kC51gLreWSrBba
	 Dx6WvY7EeHHk3PilhvXwuD2vgGe+94nm3yELpAGg=
Date: Wed, 16 Dec 2026 07:50:28 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: =?utf-8?B?TWF0xJtqIFDDoWNs?= <matej.pacl@gmail.com>
Cc: Johan Hovold <johan@kernel.org>, Alex Elder <elder@kernel.org>,
	greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: greybus: gbphy: add blank lines after struct
 declarations
Message-ID: <2026121608-tactful-cruelly-943d@gregkh>
References: <20261215203430.110683-1-matej.pacl@gmail.com>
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
In-Reply-To: <20261215203430.110683-1-matej.pacl@gmail.com>

On Tue, Dec 15, 2026 at 09:34:30PM +0100, Matěj Pácl wrote:
> Add a blank line after the struct gbphy_device and struct gbphy_driver
> declarations to satisfy checkpatch.pl LINE_SPACING checks and match
> kernel coding style.
> 
> Signed-off-by: Matěj Pácl <matej.pacl@gmail.com>
> ---
>  drivers/staging/greybus/gbphy.h | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/staging/greybus/gbphy.h b/drivers/staging/greybus/gbphy.h
> index d4a225b76..1de510499 100644
> --- a/drivers/staging/greybus/gbphy.h
> +++ b/drivers/staging/greybus/gbphy.h
> @@ -15,6 +15,7 @@ struct gbphy_device {
>  	struct list_head list;
>  	struct device dev;
>  };
> +
>  #define to_gbphy_dev(d) container_of(d, struct gbphy_device, dev)

Nope, the original is more correct as the macro is for the structure
right before it, right?

thanks,

greg k-h
