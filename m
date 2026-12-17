Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495015;
	b=jTbWfR2U5C+N4TBVPzcXVHuVjIx42ltsEcTRxPaf9F14jnEtutWNZNy7PUMICyWODyMz
	 hWY7wnuHiNg1aHI6Bw7PnmI+cKb6eFk3M9HlDv53xfjn9uXFGecuDBinn9LWRVlkQq5NB
	 2E+JPhCAIvlux6uRDHUT2+grAyOAxNvzW5LE1nJD2vWMYwC6oFV3BZhi1sxCk8887cQMQ
	 MLDi+KEfFgTXuYNxwhR5DtZORvyF9MtpMhTGin7HqJfuhBDq9V4t9ngdioBbH5ryLw3Lg
	 5SWrZTb5+wXM2O6/ebVYMb4YRCsArAapEwIWVj8eAvkMVZ0SBXbBjl0j3KKjxiThwgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495015;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=CbA0OaFjjWAlM/Ss0sVXCLe+OcgqTOptlvGBmOZNqME=;
	b=kr97YF1inggzEdb3evwGxF6bVk98k1nXShJ1v+t9R58nIsPs8v/4vt6inyToRj2I0y9l
	 wmcSZJemk+t1SExybLKTnG+/XRmN4+Fpfle5XBV8PteryiSl0YYlMLzKoA56t1hMrLuOM
	 Z5KAI9ZzZ+nxAxefk6MjFyIEhsHEbmnHfQ9+i8G4hIorSDKP/VHjdw1TBDLu9oT7jeD71
	 KVq7yOTRs+CEVYyUHT5dBYZJXkmmTuQaPlMwVjHqsdIv09b8DcQFGypJGiWiulapBoNgx
	 lmhMWPG/i4On3XdjElQ+yoOE28sGF6kKfG+A0M1bCe04qXfgl4HjxqsGRpt8Wuit3QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R6q30uTf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3623606A31D;
	Thu, 17 Dec 2026 08:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R6q30uTf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F55F1F01564;
	Thu, 17 Dec 2026 08:10:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797495014;
	bh=CbA0OaFjjWAlM/Ss0sVXCLe+OcgqTOptlvGBmOZNqME=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=R6q30uTfS1QV3APb8puz5KMlngYqYzI/usvkRZB9HEf8opMQJvhcLnu+i1ycqTgBJ
	 RZXKDmToNVcAcsyRexwOzTh0sAI3haiQDzJGOB3YfkJDVwBX+/wazGL7TyCzaYeOm8
	 hENa2dA76rO4pA0AbAN/SVUr+6klblYW0uePSpkg=
Date: Thu, 17 Dec 2026 09:03:33 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: =?iso-8859-1?Q?Vin=EDcius?= Bruno <vinibruno.dev@gmail.com>
Cc: Rui Miguel Silva <rmfrfs@gmail.com>, Johan Hovold <johan@kernel.org>,
	Alex Elder <elder@kernel.org>, greybus-dev@lists.linaro.org,
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] staging: greybus: light: use sysfs_emit() in show
 functions
Message-ID: <2026121713-impound-recreate-1334@gregkh>
References: <20261204202423.92623-1-vinibruno.dev@gmail.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204202423.92623-1-vinibruno.dev@gmail.com>

On Fri, Dec 04, 2026 at 05:24:23PM -0300, Vinícius Bruno wrote:
> Replace sprintf() with sysfs_emit() in the sysfs show callbacks
> for fade_in, fade_out, and color.
> 
> The sysfs_emit() function is the recommended way to format the output of
> sysfs attributes, as documented in Documentation/filesystems/sysfs.rst.
> It accounts for the PAGE_SIZE-sized buffer provided to show() callbacks
> and prevents buffer overflows.
> 
> No functional changes are intended.
> 
> The commit message was drafted with the help of an AI assistant
> (Claude) and reviewed by the author.

Please read:
	https://lore.kernel.org/r/2026080354-skater-urgent-31b2@gregkh
