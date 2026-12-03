Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796257319;
	b=tYwY7q5OmEM1qcQZUHQg0lZ1URoNvjEk8F0kmzwOSt/1w3V/GuiYJ4rRLkNG4P2MrcVe
	 Zdsq2i42tGCJOY85KxJ5KHKLTV5l+CbFLrBADt4EzWEgYCNHRN1XJ2N+lnE3V4mAHyxzv
	 C7fQMkfG9Pi1Yl7MJrXhVvxagH1KBUlzFjHnbiZiafDAO4XkhyeNfRpmthDg3bK/0q06m
	 gyiPuEwKtUqj2SVgIfKFmpL3KuxBeO9OjqSoxHWgrRewvBnPOUE4XEJA6OphrTBwvmCqy
	 4v5wRF2+Hk5ynSZSWZxF7Xl9MHELO9E7CoTVVVxkgi9xjDsIpAZtdt03drZxcME1m0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257319;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vFuJQwclftjDZ/z2ifuLm3GdZWzFvZD6dhR4JtTq2uA=;
	b=iuWPjONKxNw0cftg/a4dYlyrasibLDV3yBe5dovw9bvdmUHqyCl55ScrUHzYcjEKRHXk
	 krUyo1YSjQLjuQ/mYbrwHfa+OZR22eqBjV3VXYKfZ81E4w3gIh+dilRbEkXBmjsyohu12
	 xmuUnyF9WtuOcWIArNmN68IT64OojeUnL2EVfUF5UPDGTLBqROmJ5gkT63gFuhSGzZenB
	 1vDvwkYsdXDayOWxm7OIKnovtj6CZUuRtWnD7EkRD3HsxKWwWufhdx0gQ9PP6tA3amm05
	 iADBfOOlEozKVIYBRNiAlKaXCol3zsLkgUXOYK4Ypc8sH9ETDFxNkkzF1Kl414+WSBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPEsapUR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E10ED606A322;
	Thu,  3 Dec 2026 00:21:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPEsapUR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C27A61F00893;
	Thu,  3 Dec 2026 00:21:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796257318;
	bh=vFuJQwclftjDZ/z2ifuLm3GdZWzFvZD6dhR4JtTq2uA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=nPEsapURMxbQd855WABJ/u19UhEm2uUNNjNhDRdjJ4JQmbYvr/86sNNNA7daD82Z2
	 GZ0v8EOrTO1b++xWhrf167sT56warXBVoQGznut9LIn21Yg9AkbMa3fmKaWrrFyOsX
	 FKwbCajQX8vRqhvZonz957cB4zs+Fc2M3EGsa1xZQaWxzgix7Df0zQd7cqox+i3143
	 M03sI48csUDrMfBZDSL5S+abqFMQlX6i/eJVtK6mPiuR40MVazy/Exz1IxEwiggQXA
	 nPt35uJ0FTJ097aCPnS/AL7taSacnXKoNG6xUuBM3aY0FWDCfC0Ncj3tIWcFjU/li/
	 Pdp6jCNRSWtnA==
Message-ID: <46bf7d8b-04fa-4438-8eb7-0ccc340f4e90@kernel.org>
Date: Thu, 3 Dec 2026 02:21:42 +0200
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 0/3] media: imx: staging cleanup
To: Frank Li <Frank.li@oss.nxp.com>, Jiaqi Shi <shijiaqi_develop@163.com>
Cc: linux-media@vger.kernel.org, imx@lists.linux.dev,
 linux-staging@lists.linux.dev, slongerbeam@gmail.com,
 p.zabel@pengutronix.de, mchehab@kernel.org, gregkh@linuxfoundation.org,
 Frank.Li@nxp.com, kernel@pengutronix.de, festevam@gmail.com
References: <20261202171827.867089-1-shijiaqi_develop@163.com>
 <axB4IN9AfrGH2ivr@SMW015318>
From: Vladimir Zapolskiy <vz@kernel.org>
In-Reply-To: <axB4IN9AfrGH2ivr@SMW015318>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 21:57, Frank Li wrote:
> On Thu, Dec 03, 2026 at 01:18:24AM +0800, Jiaqi Shi wrote:
>> Changes in v9:
>> - Split the previous cleanup into three smaller patches as requested by
>>    Frank: control inheritance removal, format handling rework, and FIM
>>    removal.
>> - imx_media_capture_device_remove() removal is a consequence of dropping
>>    the per-video-device control handler, not a separate bug fix; the
>>    original error paths had no leak.
>>
>> The result is identical to v8 apart from the commit split.
>>
>> Validation:
>> - builds on media-committers next; applies cleanly with git am
>> - checkpatch.pl --strict is clean
>> - i.MX register-level and hardware DMA paths remain untested
>>
>> Jiaqi Shi (3):
>>    media: imx: remove subdev control inheritance to capture video nodes
>>    media: imx: drop legacy capture format handling and validate formats
>>    media: imx: remove frame interval monitor
>>
> 
> Basic look good, I need some time to find a board to run a test for it.
> 
> I hope more peoples can join review.
> 

I do have an i.MX6 SabreLite board with the OV5640 sensor, and I can
ressurect it for testing the series on the weekend. Is it known, if
this changeset has been tested on some hardware?

-- 
Best wishes,
Vladimir
