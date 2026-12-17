Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495012;
	b=0y75P3LOhVGL1DhuXeUR7P5oYQw+igEm2NkbwZHnMpAp4J4A8+t8x3uGRmOG+q99BC8R
	 z6dzLt4/Vh+wOaN7RKDaHV0kHjYha9U+rrgppVG0nAGY+K0YByP4owz+lZ/FdFONJnVNS
	 jURB8elhcwtTIvridpcfykPzo2b9r8IOKmKX+u1PKaWx2rmayfCS6jWhg+Hfbxclyzg90
	 5rgGFvegApCuBy1jevwgcKMl1CvmZDni0BDS9UrxWjwyb1qr7/ThSKyOa1sy1uV4jhlw+
	 TeAi7b3TgPealPD8OGTkP0Tits/4hy77TmxbYOaE5Q6OlUIE+lNKjnwOXNNP2Y/eaTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495012;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=u1fH3O6aDIQT41w2NCG8fq8LEO/qNKoli7su876OXvU=;
	b=E5c2zJhm0XlTiFRPcR2f91f+tvEyswx4xU/30ICIfcHolXpz7Je60CIPhMWomiyZugBC
	 2zf/cvZn2x+FmhCFLTSN/3IIRx03t6cEnMdL0A8gA7rRb1H8moz5pUjHcFmIXNwH7eKyj
	 P/8U4jnEjoS9tzclyBSwvXFj6DbIY/ir5yHgh+kdBDp78vgWtV4Ma4d6kU/w4nRaw9QD4
	 ZSX3Icm99+RcQfkQnWlDDvG6b1uubcSanMBHMSPM2xPy6GPnLWboc32wE3mYigxoBEY+R
	 TWOqhXRbsSoTqgPvT7/8WdLuPXvZZcw+alKmQRy+3v4/JY2XDvl6lIyiIYkGgjkhM9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2YM2E7y4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 474E2606A31D
	for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 08:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2YM2E7y4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47E8A1F01566;
	Thu, 17 Dec 2026 08:10:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797495011;
	bh=u1fH3O6aDIQT41w2NCG8fq8LEO/qNKoli7su876OXvU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=2YM2E7y4H6T52POlJbz27G3KRV/b3BrPkEUahX6CTITtUnv6TKrdBUDalTpGbXd8U
	 pULx3Jghc+CwVN34M3xD6Clz6m5kvXTdUFca7s47JhYzA9syjiRS+NmpOzTVX2i5+B
	 OT37aIKpkQKtfjsVDU3EvzyFUEg94Q4PqfeJUXBU=
Date: Thu, 17 Dec 2026 09:02:14 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: aleksandarovcharovcorpo@gmail.com
Cc: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>,
	Christian Gromm <christian.gromm@microchip.com>,
	linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: most: video: add comments for lock definitions
Message-ID: <2026121758-rebuff-enrich-c0a2@gregkh>
References: <20261206-staging-cleanup-v1-1-2461396736b2@gmail.com>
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
In-Reply-To: <20261206-staging-cleanup-v1-1-2461396736b2@gmail.com>

On Sun, Dec 06, 2026 at 10:43:22PM +0200, Aleksandar Ovcharov via B4 Relay wrote:
> From: Aleksandar Ovcharov <aleksandarovcharovcorpo@gmail.com>
> 
> Document what the spinlock and the mutex in struct most_video_dev
> protect, as reported by checkpatch.pl --strict. No functional change.
> 
> Signed-off-by: Aleksandar Ovcharov <aleksandarovcharovcorpo@gmail.com>
> ---
> Add comments describing what list_lock and lock protect in
> struct most_video_dev, as flagged by checkpatch.pl --strict.
> No functional change. Build-tested only (W=1, x86_64 defconfig
> with MOST_VIDEO enabled), no hardware available.

See the archives for why this type of change needs more than just this.

