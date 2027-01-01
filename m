Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798787806;
	b=d3W99l5YD8+JytiC8pCrMYHC/nD+WEIUr9KfKPsF+t4WYt0819GNrRy9lRYdaB2Td1dw
	 HJDAaDXQsu0YjGax8Grpy5saR9aWalzfmfahYbV02eOM7Gae5Awbrt3RK/coi7i0kXB9i
	 RyDWBzLahFJ2GQEYn6cWVhMlWwfTcZvuqWpI+GfOUSw6ex8KR1gowNa4pBMcX2r7Olm1r
	 4PJltZmOPL98kQuS9feeRl1JDdbvjElUNl9Mhlj1+NOAjMw3vKZt0uyOkD/bw/VKFzZ7V
	 s/tWkFyj6u1bHC4inNpOi6z35ta4eCW//NUW/zx+KFD6PbzFdym7USS9Y/rPWW2yZmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798787806;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bRtifgFzCG2EsubUtv4NCV1Akan1/FKCx18DiihijgY=;
	b=Ole/vq4AldDJ1puwEvnuZ+r8z9uMcayfHeqEOb/AbkMtdlMUY51M4zUouFOyz9qc4VNl
	 DBdg7FCyU3gf1PEvmxSh8ed/nbXWcoKQ+iFfq/PaFMqaGKiv2oTrtSq/qZtfL4H3XXCOD
	 yf3crabaCsnYdTuI8b16YLvHt5OmRDFWT+sgyP3EVVZbpau0C2HFJZRiR0lt/iY7F2aDV
	 DBelNhxUcz7mPhcDLieEZ6S3E4UjozbUpApRVCel+0BKsM0LoZO+gKKD7QEgARsmj8lT7
	 vrYzeAXNq/eukgdBg19kxb2jDcm78CNlya9mBhjkQ6Z4V734F7k1HexZw+Ijaltv/Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="v/0trFSO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00BF0606A683;
	Fri,  1 Jan 2027 07:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v/0trFSO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10BF11F000D1;
	Fri,  1 Jan 2027 07:16:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798787805;
	bh=bRtifgFzCG2EsubUtv4NCV1Akan1/FKCx18DiihijgY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=v/0trFSOLBmo68QZqIWtyswqfrSFaSWkmlbV5Y2WTdWTDdz+8MjrseiIf2B89vQVK
	 QZZd/aWC8DdgwYWXjJXPormsOmPZJ08KeG5uJpnK85s0MTSIrHx1JMyKkvFZL0Ozri
	 oSTReMu48+LoJiZEwqS5kcuqLT31j6MMSFQ+ciuo=
Date: Fri, 1 Jan 2027 08:16:31 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: rogue <walkerffx@gmail.com>
Cc: linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [BUG] staging: static review findings in nvec, most, sm750fb,
 and axis-fifo (7.4.0)
Message-ID: <2027010158-error-bulge-5779@gregkh>
References: <CAD1RACTYhH0CbpB36GoovS32kt9pdV8eiZ0kz9K48OVPcGL_Fw@mail.gmail.com>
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
In-Reply-To: <CAD1RACTYhH0CbpB36GoovS32kt9pdV8eiZ0kz9K48OVPcGL_Fw@mail.gmail.com>

On Fri, Jan 01, 2027 at 12:39:10PM +0530, rogue wrote:
> Hello,
> 
> I ran a static source code review on four drivers under drivers/staging/
> in torvalds/linux commit 4282ca8 (7.4.0) and have attached the full
> report (linux_staging_bug_report.md) with exact line references, root
> causes, and suggested fixes.

Nice, but was this really all that helpful to anyone?  Please just send
real fixes, we all have access to free tokens, no need for you to "burn"
your own for no real result :(

greg k-h
