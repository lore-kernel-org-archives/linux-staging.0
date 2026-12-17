Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495017;
	b=ilkRNzwMozfa0f/1GolXqrHbaof7gOijwgcuXKWt5V6jlqAdhvhVFWoVAO0aVYYIMJNb
	 95fSOGzYwjY7bviAmZo7EMBwkFISPq4XMF44kZElOhzIA06yRd/rg6Py4NL+xyE1JqgFt
	 70ttRg6MbCXypmzT3HgiLh3689CgLInn5fN0B5D9/y3Taz6EGr3jV1s/228XrnfqSmWRa
	 olXB22TWf2mpoaUeNGKX6Z8svtFdOFlAIJ2xj4vuq2V9f0GdikSzCaYXhnMVKoj34gufw
	 CjPkIvK5c6Ys0iJP4/mJtgTlgIEKNEN0a6YBwsH2D8Ik0j7lTt6bO6RO3kwM8kvZv9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495017;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=RINQtEu80Bbl6mYJDIaRK9w2nqwLo3i8VIZTAiQq7o0=;
	b=3wFJBz0expWxE7z5khWXXjZaXpOvNb8PkJbumtUaQ5/AxuQdHFKh7bF0hAfWo8+16pIe
	 Bccvx+hs3wjWi+XOkAl5fi4QLzhhJSNL8kpqvXzi3JYTVl1LhDn54nJdDy1x0qFnVyp4H
	 XmZypWkBltSA/k5SWMlY0pzvoCox5dbXe75dlj095LvVYRzPdOsVjxNbSfwptAg7wyn8U
	 WNmECGkanCRVF76YTWacsl6FcYnHb2yC3a4YGfiDQB1WJgQUMu3mVtA1flSgDoGNUfeVW
	 2FlaEht2CK4i1aeLQtE1s0n0TZG8ItcNj+bQ8Jc/tFPjVHBhyURR5vSfVV6k0ufJ8ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yOQd2fIm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DF5F606A680
	for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 08:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yOQd2fIm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C647A1F01565;
	Thu, 17 Dec 2026 08:10:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797495017;
	bh=RINQtEu80Bbl6mYJDIaRK9w2nqwLo3i8VIZTAiQq7o0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=yOQd2fImEwbWF49fnK70R/S9N24zMHR7R1mEby17AZI7lyCsSCJdxxayskVGCKtK+
	 qD44a0JMf613qWsZhsDh/0+QAVt+QMWghRqRkaIwCNs9Yw7OU77PFI/+W1XNOASy7e
	 /k8Z5SxtKD8zWc4KJhVHnaXzM1M1iHtxuj91Ynzw=
Date: Thu, 17 Dec 2026 09:03:58 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Omar =?utf-8?Q?Yi=C4=9Fitcan_Meng=C3=BC?= <menguomary@gmail.com>
Cc: Viresh Kumar <vireshk@kernel.org>, Johan Hovold <johan@kernel.org>,
	Alex Elder <elder@kernel.org>, Dan Carpenter <error27@gmail.com>,
	greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH v2] staging: greybus: bootrom: fix firmware size
 endianness in debug log
Message-ID: <2026121752-squint-senator-4b58@gregkh>
References: <20261204182526.414-1-menguomary@gmail.com>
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
In-Reply-To: <20261204182526.414-1-menguomary@gmail.com>

On Fri, Dec 04, 2026 at 09:25:25PM +0300, Omar Yiğitcan Mengü wrote:
> In gb_bootrom_firmware_size_request(), size_response->size is a __le32
> field populated with cpu_to_le32(bootrom->fw->size). Printing
> size_response->size directly with %u outputs a byte-swapped value on
> big-endian hosts.
> 
> Print bootrom->fw->size directly with %zu instead so the logged size is
> always in host byte order.
> 
> Signed-off-by: Omar Yiğitcan Mengü <menguomary@gmail.com>
> ---
> 
> Changes in v2:
> - Resend using git send-email to avoid line wrapping.
> 
>  drivers/staging/greybus/bootrom.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/staging/greybus/bootrom.c b/drivers/staging/greybus/bootrom.c
> index fb1fbd3f7b9..4e225084851 100644
> --- a/drivers/staging/greybus/bootrom.c
> +++ b/drivers/staging/greybus/bootrom.c
> @@ -222,8 +222,8 @@ static int gb_bootrom_firmware_size_request(struct gb_operation *op)
>  	size_response = op->response->payload;
>  	size_response->size = cpu_to_le32(bootrom->fw->size);
>  
> -	dev_dbg(dev, "%s: firmware size %u bytes\n",
> -		__func__, size_response->size);
> +	dev_dbg(dev, "%s: firmware size %zu bytes\n",
> +		__func__, bootrom->fw->size);
>  
>  unlock:
>  	mutex_unlock(&bootrom->mutex);
> -- 
> 2.53.0
> 
> 

Does not apply to the tree :(
