Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654343;
	b=QboQTpUwcBCEHwMZF/i7jLusVDPfmPd7/f5eROveGWLgtORn11FwNOVsWx0zZP5XGoXX
	 QaUmGnBhwAbYU8lFHFxNvbVs3PkthBWqxNkeO34znyrvgUCQkXaU3/jqVNc/emwdQl0rc
	 z1JFQuqAoCT2rQBzLADtKvSNBoVMm149pPVPYEttX16rQcl74SrpHQqBuSeirt1HeEsAE
	 /vLSs4dM/tH87HHmhqb/7Jqetmr+DYc1A6ZQuWaPIrRW5v5yFxfWGBB2Lscr2HyxBd7jQ
	 oQWDNda5W8jS4hDSB5B2CVaUty727KQ2qjOxrvr4C0bM2flt/FSwUzRTxRHaqOEZf9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654343;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=b2M7+LTA4Bg8wdUK7GmxOdgA3BCbC4F5tueuGey0peg=;
	b=23r7Sy3SkRyc/xd4BgkIShXIzxDTREoC7WOFO2S3BE7hL4Oi3j6kgKNjsYUmds3i2ybo
	 KpkRU/jVXpiqGpVgOkrdgopehlDCwdAjp9ng6wHZjtVGSegWGp8KOA23BiTSV9pJQHX0q
	 azao6Ni5U97Jv4RVSNqpO3/zXztmuHy70LhioyLtyQvEVJCapiT/sEUPy/sll9XpOJbRz
	 AN2IfeyDeSdkdrdz/CND0UFxuHNpvL81iD50u9ugNd16mdwRESkG9SwLChqzO5es0QwqE
	 j1wbSkYVdHF5lJTVYMfvwtxnufRclF2gs2TbJ0QDJoTZ4DYSsrNWpbDb0LPmDXSNVdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVsTgHvA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 261A2606A31D
	for <linux-staging@lists.linux.dev>; Mon,  7 Dec 2026 14:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVsTgHvA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F40681F00A11;
	Mon,  7 Dec 2026 14:39:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654343;
	bh=b2M7+LTA4Bg8wdUK7GmxOdgA3BCbC4F5tueuGey0peg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VVsTgHvAPNnlxLWbKRtiPgFl2QDqHsr3Ln8WIQd3Launm4Kr02ONL7ePJjmt72ZJX
	 qTNKcx/xIuTP5e9PGrO+QUOIBK20J9nDQNAQZJL/+axr0ghr8kmMwL3/FZ0lhRuizl
	 CWxC7ZKnGsIr7cPD8bcf+6At0ERQIb3VDN1OBVXrKPt51L/Mg8JEapdPuQNIQ/qr0a
	 jbtKvWsHhCnXyUL4zErcy05M7hnUCz5yD95H4z02de9An0nYwYLX761sHlWWXcC030
	 uENToj1ezdU7CHueVR1wZt0KcmllcFWeDI+MmvDSFfOfnqpkWfSSJ40WwKwJJA0dcg
	 xEbq6OL7upwcw==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xaZro-00000007NVp-2niu;
	Mon, 07 Dec 2026 15:39:00 +0100
Date: Mon, 7 Dec 2026 15:39:00 +0100
From: Johan Hovold <johan@kernel.org>
To: Omar =?utf-8?Q?Yi=C4=9Fitcan_Meng=C3=BC?= <menguomary@gmail.com>
Cc: vireshk@kernel.org, elder@kernel.org, gregkh@linuxfoundation.org,
	greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: greybus: bootrom: keep fw->size access under
 bootrom->mutex
Message-ID: <axbFBNY59tBnQ-yx@hovoldconsulting.com>
References: <CAE5crmTiX4GJ+BHry3G017r4U2t9VWT9Gw-cAyX13ZUrxDOkxw@mail.gmail.com>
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
In-Reply-To: <CAE5crmTiX4GJ+BHry3G017r4U2t9VWT9Gw-cAyX13ZUrxDOkxw@mail.gmail.com>

On Fri, Dec 04, 2026 at 05:08:09PM +0000, Omar Yiğitcan Mengü wrote:
> bootrom->mutex is documented to protect bootrom->fw, but
> gb_bootrom_get_firmware() dereferences fw->size after releasing
> bootrom->mutex when selecting the next expected request type. This
> breaks the locking invariant for bootrom->fw and also triggers a
> Coccinelle deref_null.cocci error on the error-exit path where fw is
> NULL.
> 
> Initialize next_request to NEXT_REQ_GET_FIRMWARE and evaluate
> offset + size == fw->size while still holding bootrom->mutex.
> 
> Signed-off-by: Omar Yiğitcan Mengü <menguomary@gmail.com>
> ---
>  drivers/staging/greybus/bootrom.c | 10 ++++------
>  1 file changed, 4 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/staging/greybus/bootrom.c
> b/drivers/staging/greybus/bootrom.c
> index fb1fbd3f7b9..ed8e974c622 100644
> --- a/drivers/staging/greybus/bootrom.c
> +++ b/drivers/staging/greybus/bootrom.c
> @@ -245,7 +245,7 @@ static int gb_bootrom_get_firmware(struct gb_operation *op)
>  	struct gb_bootrom_get_firmware_request *firmware_request;
>  	struct device *dev = &op->connection->bundle->dev;
>  	unsigned int offset, size;
> -	enum next_request_type next_request;
> +	enum next_request_type next_request = NEXT_REQ_GET_FIRMWARE;
>  	u8 *firmware_response;
>  	int ret = 0;
> 
> @@ -293,16 +293,14 @@ static int gb_bootrom_get_firmware(struct
> gb_operation *op)

This patch is also corrupt (linewrapped).

Try sending to yourself first using git-send-email and make sure you can
apply the result with git-am.

Johan
