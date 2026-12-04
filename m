Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356456;
	b=i7os68jBHsRQLl7W2L3DVWRczilIs6WIwIosMJ2rgL96gI37UKG5dAZfTf027uskc/9O
	 +YwFWdM2El/Kr4lJf67GlO5f6oZeLjx+z1ATQvdIaIa4cwkRgvKRQIWQAfgAGjqKfDwQJ
	 HSVsUkbHjXEgWu9RznfIaY6cz/gT/O7ZCSWMG3lJkbVLVIzazGZ9hOjeH+X+mcNYiV8sE
	 nH36xCz6IDWWoIOICs68i7n8pOZ9njBSpBFto2Sl9vYmCOPNg2uL8BlsaMKA583Zi144I
	 pVJnMTVPRjcXC8r9qjMrWBcqAjcFCXvZkmw5OEFlyTQvh5gZCs50hdgrYgfe0ugTpcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356456;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Y0NO7uFBLfy6fM5NXjzF/VjCNaTPe8XOMWLOdd3Bq5M=;
	b=bDvaHcYYt26WKRxSYXWVnu5dVWeDhtwYf6AzJjEQf7xrEb5Zcw1iXINZAQD7Y/78xBdj
	 hXpRxtmdIFnRgx2MgxN6HxhvEt4mXzWBnfbHdJJPpkYb+CYcL7qShcOmEI389qsm7IsRR
	 7mdZKGJCQG5/i2YPEM4Rcj8YlK30J052OzCn+ar4z/3gkFWuOegQUG4SVuvZZquO7yvpn
	 e4bwPc6DrhKhN6+pq6jZOb0pCy2eS3S/eRKfx4ovsnqcFnvqZHYJh3myx9EP7X9fJNl6L
	 0F7xzEKIuEvdoUseRyKVjqfcJ7m1JzhkS55hV04tyEC3Gobax5CJey3rq3AZvX9B8cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wbPd9cHJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35413606A333;
	Fri,  4 Dec 2026 03:54:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wbPd9cHJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69EF21F00933;
	Fri,  4 Dec 2026 03:54:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796356455;
	bh=Y0NO7uFBLfy6fM5NXjzF/VjCNaTPe8XOMWLOdd3Bq5M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=wbPd9cHJiZlOuzdH7Tj55rpgHlyfodTv81vfQj4xUSXA0M1uS0DrcPpPndZUjteBZ
	 6J4Gp/+h/MoHFAmo0briTG+koQ8I7e4INofcTg2d2Na+3cIgsUBVIdBWnHUKGbIrYp
	 C6An+dgtKprx47B9wmHyCuGptq6IStsnOY8JTSMY=
Date: Fri, 4 Dec 2026 04:47:13 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Andrii Hatsuk <andrii2014hatsuk@gmail.com>
Cc: johan@kernel.org, elder@kernel.org, dtwlin@gmail.com,
	greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] staging: greybus: uart: convert tty_minors IDR to XArray
Message-ID: <2026120433-ferris-scavenger-fc4d@gregkh>
References: <20261203144653.27577-1-andrii2014hatsuk@gmail.com>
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
In-Reply-To: <20261203144653.27577-1-andrii2014hatsuk@gmail.com>

On Thu, Dec 03, 2026 at 04:46:53PM +0200, Andrii Hatsuk wrote:
> IDR is deprecated in favor of XArray.

Not really.  Please look in the archives for why this type of patch
keeps getting rejected.

And where are you being told that this type of conversion is necessary
or wanted?  That needs to be changed.

thanks,

greg k-h
