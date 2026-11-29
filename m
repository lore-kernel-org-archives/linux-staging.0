Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795955822;
	b=ziqmsAlWgr4Nuh6Do0w5QiwMn9S1jvMrV88+a+ecSLTACmbRtibCwwM3MlfhwrjDskUL
	 wjJL6l8jyiJkJAb8jrLIpIqTc8QOiVZAaBBlpDOx+6NbayWHx0bfRRqgTUFgCPr/GDAUY
	 G2XNIJl4bRUREi1YQwN6YMSSg1yxKiYOhP8o0Z1vadEy8F7CQTw9Z0VhMNvmJ7E9rmAHJ
	 +YZ4G2sBWPuUtpQsstVElwLyitLW+T4j5cA/gbMpTI8lNQknFzHktQ7b4ue8UzUUPnzyh
	 CNlb1DwhcSwJiV2WuuQvHmhvhFVcQe8rqgsi0WUcIeb/qI95AgcixsbKE9jf3MdQ/5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955822;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TPt5OK/vAHQNFfyV2w2mEiNukgPSwLY8xg+aSN42nyc=;
	b=Ri45GJCYrX9u2QmcLYx3bQ1d/vHZjdzKfyabl7MAQ01+vv0fo9+cYsXU0vurVdoMHsQ3
	 pSuf99wnMk5jeWgkQ3JNUYc69acyRlxFa5gfIIaaZIgtPSzkIlMGRfyV2c/2nU984Qu9p
	 TeeJIubW2cjAR16q0xElHDCCuaVho9UJiJclSeELVif0/AJi8ihW0GJjoqzHdTQCI7QTn
	 ct7HfD3lpUtgo+yjKcjXU6/3LgXMWxu/xp0vrvxtDPSHZWNMKO0Co6qPfYT7FIHCJt8dr
	 DENiqgZ7b27poA0/Fb7TmLHwUPiO1pvkPDj4yjyB4+J95V6F5SkZOuxpVdYS9+/mYGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sebyxo7+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D586606A31C;
	Sun, 29 Nov 2026 12:37:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sebyxo7+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E9EC1F000C1;
	Sun, 29 Nov 2026 12:37:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1795955822;
	bh=TPt5OK/vAHQNFfyV2w2mEiNukgPSwLY8xg+aSN42nyc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=sebyxo7+81Ss2iJUHIRoRCdpIk4/eSPFn+lAQJ+Y0vpGeMQvBLiNbVpsiGV5fa1vf
	 CG/W0Ny6sSGUnsgYSObEb76Z2ehdFvWWPtNF6PDemDsmTdSMRWf3x6Yu7q3vJMdZb7
	 6zmAgK0/8lxOBcyDPCPzsynCkQAqzdeNWzSIS3+c=
Date: Sun, 29 Nov 2026 13:36:59 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: takano32@gmail.com
Cc: Bryan O'Donoghue <pure.logic@nexus-software.ie>,
	Johan Hovold <johan@kernel.org>, Alex Elder <elder@kernel.org>,
	greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] staging: greybus: loopback: change async field type from
 int to u32
Message-ID: <2026112931-unbeaten-wrongness-de23@gregkh>
References: <20261128-b4-greybus-loopback-async-type-v1-1-62d4f672376b@gmail.com>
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
In-Reply-To: <20261128-b4-greybus-loopback-async-type-v1-1-62d4f672376b@gmail.com>

On Sat, Nov 28, 2026 at 10:29:21PM +0000, TAKANO Mitsuhiro via B4 Relay wrote:
> From: TAKANO Mitsuhiro <takano32@gmail.com>
> 
> The sysfs attribute for async is defined with
> gb_dev_loopback_rw_attr(async, u), which uses "%u" in both
> sysfs_emit() and sscanf(..., &gb->async). However, struct gb_loopback
> declares async as int rather than an unsigned type.
> 
> Change async to u32 to match the "%u" format specifier and the other
> unsigned attributes in struct gb_loopback.
> 
> Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
> ---
> Verification: compile-tested on x86_64 with CONFIG_GREYBUS_LOOPBACK=m
> (make W=1 drivers/staging/greybus/loopback.o; 0 warnings) and checked
> with scripts/checkpatch.pl --strict. Checked against linux-next
> (next-20261127) and lore.kernel.org for duplicates. Not runtime-tested on
> Greybus hardware.
> 
> The change and the changelog text were produced with an AI coding
> assistant (Gemini) working from the tree; I reviewed the diff and the
> reasoning, and I am responsible for the submission.

Odd your LLM didn't read:
	https://lore.kernel.org/r/2026080354-skater-urgent-31b2@gregkh
:(

