Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907405;
	b=zRpzfzYVrKWB1KwPqaBI7Kym/kXRCXSyHnO/2cjk6qvsnMsVxRhtEP7+t3zWPoms3xPu
	 9wh24PBgcb8T7XAbYYHiL5X1f4qFks2vuDoGcDAanYKfiwvKQxo/u0r3m/Z3op6CX4DN4
	 qH5Vbsh7hl7Yp+jTNqoSlqVBBOhXoyPC/Xmz4oFBXaobdMbJKwNNtx5622DHE6HwYvNCd
	 S+eHeVtBub6l7vtYcGSMauZkteL6yZtq2LaCLXEo38yxKZ38m+1Fm1iOR13O9xQOVN2CG
	 nZrZZAAD7FkqcepK2PmKoM0gKLRmG2bVHz8jvf679wIkwgPMqjgHTlwmukjO1E1rnbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907405;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Qsg3p6ZH6RqoiP8bPlxn31KYs0db8zg25du5RvWTVBg=;
	b=ykjQ166XksalbwlpVrY6B60wUIn3q18nNoaPj5SbjrSboAbZ7U9qocGkYfV7FN+35yb1
	 J5ROWnGTmybJp08KxbOvMEN4sIMP3VxYi970TDT6uYmll/+erXDsMAHK4rYnVyzDNIdG3
	 6yxa4nn1xkLkYjPG6+OqrYOm6y/oaljEReweNQFlfTsVysrbdVyON6sysPw+5wJS4uHa9
	 VhRCX0+RriG7KHjGZoeLAbhjDaLSbt3lEEKbuJfXvdLXGGukuG+6mfOPnluZAPVsl+jEu
	 7LH9lu/c6ciks6wSZhxe6Mo3EaRWDUVSqNDpmhy0Lx7TK1PG7uM4yXQiIUNQU0How/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2gL3Jhih;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C393C606A31A;
	Thu, 10 Dec 2026 12:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2gL3Jhih
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C215D1F0092B;
	Thu, 10 Dec 2026 12:56:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796907405;
	bh=Qsg3p6ZH6RqoiP8bPlxn31KYs0db8zg25du5RvWTVBg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=2gL3JhihILsrmthhK3YdBv6oIhfFmxmZFg5F6RStZ+01krJbRDvP6lXRfZ1Z/7tbs
	 q2cyjFgFYHur8bLT4PbwASHlqJrPxSVeP49cyfKpMLNxB3rJD7PVKNEDnefcLZk6Br
	 ur6rjS0WlZBakcK/jFuJWw9m95i9PdSqEoXp3CeY=
Date: Thu, 10 Dec 2026 13:56:42 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Cc: Chandana Priya Salva <salvachandanapriya91@gmail.com>,
	Vaibhav Agarwal <vaibhav.sr@gmail.com>,
	Mark Greer <mgreer@animalcreek.com>,
	Johan Hovold <johan@kernel.org>, Alex Elder <elder@kernel.org>,
	greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] staging: greybus: audio_manager_module: add trailing
 newline to sysfs_emit output
Message-ID: <2026121011-legged-reverend-a393@gregkh>
References: <20261207-first-fix-v1-1-1c4c61683355@gmail.com>
 <20261210104056.3921088-1-ajay.nandam@oss.qualcomm.com>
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
In-Reply-To: <20261210104056.3921088-1-ajay.nandam@oss.qualcomm.com>

On Thu, Dec 10, 2026 at 04:10:56PM +0530, Ajay Kumar Nandam wrote:
> This exact change has already been rejected a few times before.

<snip>

Please do not let a LLM drive git-send-email to send out patch reviews
as you lost all context by doing so :(

