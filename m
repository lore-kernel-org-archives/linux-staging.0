Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797758745;
	b=d+G81SZiDF0SV6ljSq7OOJLzpSSAAn9WCIQxP1kWvKlQJ8lyc+N/bPS9Pnix6IR3Ls+k
	 PfIJwF/bNngYvHGpxHz/5O5Flj99rmzGfu71yvB24I7Kkn7Yy7dkdULcMg/B1g00FFxVK
	 rout8r8QaI9B7CiPe6EjqzLS3erSFDkBCZwEKFFlsPHPh7QcXdAO2XlN472Q+sB/TNOob
	 QFO5JKTrtTOeuIIJNElgq8X4+7Klx/2JgEf8ek5wRFUOIImIYW/DFVpVc3T/hwdtYTBxY
	 pRnsjzNIWaPWlq/1KzIqGT0PvVjPxFqbrsiiECFa9SfqZaqccxb9yD6FDn+1Uodrw3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797758745;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QWUcgEqUMnBsmiWcriZdswG5pualDk+HSaRcWyOkLUg=;
	b=jiYNzsJqhh91TSumA14ZvyprDkNsSUWXiwx7tpnx6ydtbAWv8ilQBygvETr2r/9HuSOe
	 BDhm3vIrOzmj2E/ZIMBg0ePKdQUIVR1xZ9umRwKwNXiN3ZTrb/EIKBNUOugUbAA2AUc93
	 KAoINVZtDSJftRkwarwNonLTEEp49BoMXou2TcAULtkJfjz1oRvsB7hanssr9D/JofSWJ
	 NLc6h3lwRbf1yZ/gLapBvqGtphygaB2tKTEptRr6M8MhyHqhzOD34UZgAjCLugelHEk11
	 TpD5lIf3eABM0JwZFfKJ0mMgh2RLY+PeZm/fQOh5POscBtY69j4J59W/zhqOUHO9Eng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RDlVFih5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA979606A31A;
	Sun, 20 Dec 2026 09:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RDlVFih5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58F3B1F000DC;
	Sun, 20 Dec 2026 09:25:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797758744;
	bh=QWUcgEqUMnBsmiWcriZdswG5pualDk+HSaRcWyOkLUg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RDlVFih5oXZEGChSzoKqmDg564NUIdCftKwHeJEw6x3X3GX+JY9JJ3Q/5olsKIl2L
	 K7K084tOtRN+GJ5cakPY1f9B9RLpAsCi/wZD/7g/YKRiigmh9JEXwGQSEpdQvQb0ar
	 7pd1Y+xvmX2ZbmpzHeRiqZcub1Jz7Vj9S40vkekk=
Date: Sun, 20 Dec 2026 10:24:59 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: dongdong Cao <dongdongcao84@gmail.com>
Cc: mripard@kernel.org, paulk@sys-base.io, mchehab@kernel.org,
	wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org,
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: Re: [PATCH] media: staging: sunxi: cedrus: Drop shadowed sps
 declaration
Message-ID: <2026122036-subwoofer-showgirl-0e07@gregkh>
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

Please do not use LLMs on drivers/staging/ code as it does not help
anyone out as stated in the past.
