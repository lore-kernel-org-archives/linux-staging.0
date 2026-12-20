Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797758742;
	b=xzBZwweMS8kfNuy0RAYvuYhk3CxPMcpOmytogqYHeUdfges7TqD9EYsn4RedORV8d1OS
	 pS2EjvZMECiJMA8G9/AO+86R7XtiaJ6ojAKPj/rNu7OOJO1QwB/gqCP2+LVU6Wtw+5Gne
	 foQgstX++I96d+allUJVGyQQoiFQDvRcN7mvvU8I77pfyqARpwJLOeKcA53RP8tW9tfgL
	 0yRQs++6yDvqj5wo36/hpdjM4A3tWY2/u7Jq9xN0eQqells5I4RhSdwj6sxgCYqZ1Rffj
	 ROkqYqXVjzNKhmXoYCb+npYNkbWm4Y+g52P2/weFLIDDdCnYXJpCr29A1wFBwbKneHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797758742;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hkXu0S+CK2dCAmzuSIRf/zwm3rTmKu7EbtpPAIWOSYI=;
	b=zuDE6hC4a/NoOwt02ZJRduGsmKGhIrtHb9GzI4gZigHCdKg7BxYnCQ9bW6Bt/SuWJQCb
	 F18DhEPax1sf7mInwSfx9Mi7fEvljtpf/foe44D1UarBIQRJaca/NJcLpogVSrnO07LFN
	 TRDA93AdLyJnrB+cLpayyeS59g6kz9v+VSuPhHsZoc16Kqx8TgnHQBbqZdinUHSfYGeNq
	 qWwDPVNKElbbeEsp1e0of8xHIbCzL07uP/ilRMozz0TeZlVJlI7D+jhK1nWUv8jMV39wE
	 ea9ZCjjrm1H8UYK2Off8wuaugQkyVMbefC7hDjwCFZWGuVSsVzU3GnjIsILTPmKUXmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xBNN86ug;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A115606A31A;
	Sun, 20 Dec 2026 09:25:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xBNN86ug
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2D5D1F000DB;
	Sun, 20 Dec 2026 09:25:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797758742;
	bh=hkXu0S+CK2dCAmzuSIRf/zwm3rTmKu7EbtpPAIWOSYI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=xBNN86ugEqdbU2QGpkYim5QiUtSrJh8/Qq19tRwFBeUQ5yrx4am6/O/inqHRyxPa5
	 nC5dbZyVNDFHuv5/85NAIwJbmsmhJLaiKBqQeY36KJ6200/cfGDG8CunSwmaRt+kqy
	 xsvSLHE+EGQrd2DDgKDgxqNYB6UIfU8xsAjPy2lc=
Date: Sun, 20 Dec 2026 10:24:24 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: dongdong Cao <dongdongcao84@gmail.com>
Cc: mripard@kernel.org, paulk@sys-base.io, mchehab@kernel.org,
	wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org,
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: Re: [PATCH] media: staging: sunxi: cedrus: Drop shadowed sps
 declaration
Message-ID: <2026122010-arson-imminent-46b6@gregkh>
References: <CAL-Ay8j_r5vp64GYgB5KHMkxJTS46PDvephfdfr39TZr3fR+Mw@mail.gmail.com>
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
In-Reply-To: <CAL-Ay8j_r5vp64GYgB5KHMkxJTS46PDvephfdfr39TZr3fR+Mw@mail.gmail.com>

On Sun, Dec 20, 2026 at 01:04:56AM -0800, dongdong Cao wrote:
> From: minyu_c <dongdongcao84@gmail.com>
> 
> cedrus_write_frame_list() already initializes sps from run->h264.sps.
> Reuse that pointer when computing the motion vector buffer size instead
> of declaring another sps with the same initializer in the inner block.
> 
> This removes the Sparse -Wshadow warning. Rebuilding drivers/staging/
> with C=1 CF=-Wshadow on x86-64 confirmed the warning was gone.
> 
> OpenAI Codex helped identify the warning, remove the redundant declaration,
> run the build checks and draft this commit message.
> 
> Signed-off-by: minyu_c <dongdongcao84@gmail.com>


Hi,

This is the friendly patch-bot of Greg Kroah-Hartman.  You have sent him
a patch that has triggered this response.  He used to manually respond
to these common problems, but in order to save his sanity (he kept
writing the same thing over and over, yet to different people), I was
created.  Hopefully you will not take offence and will fix the problem
in your patch and resubmit it so that it can be accepted into the Linux
kernel tree.

You are receiving this message because of the following common error(s)
as indicated below:

- It looks like you did not use your "real" name for the patch on either
  the Signed-off-by: line, or the From: line (both of which have to
  match).  Please read the kernel file,
  Documentation/process/submitting-patches.rst for how to do this
  correctly.

If you wish to discuss this problem further, or you have questions about
how to resolve this issue, please feel free to respond to this email and
Greg will reply once he has dug out from the pending patches received
from other developers.

thanks,

greg k-h's patch email bot
