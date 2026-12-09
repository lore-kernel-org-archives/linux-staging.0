Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819470;
	b=yH61BnSH+OeGriXbS6K8ys5mmUxxbJTAfuuygcJVkKkgxLir79IYwnQ9oVEsaVCXayRN
	 B7zzuWpbb0+5bvZ/5uUR1T52QUZ6DzZZjIgnxjKQRz7Ip+4VvuC0FakvcwGRwabsq1TEg
	 oVDvXn4up100vH0uxIVjq4/Uus3mPfGn6uVyHjdPMKT9SpNn/RsgHUFsVIFs96zag6JRc
	 rA1mCNTFyI5IzEda8jEtjpZs3YdxZNNm7Kze7h/1KSBOIy2BkGQGFJwoDlWOZFa3094kW
	 IMF4aBmAjEKRVHBGDfBTB8EDrknMmgIx2U2VLJrIcq/w2CDVPUHfCOx3TiLvflm+aAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819470;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wGQC4Jn/LoOFMHFQOUyVHZFvlcI5RtIUmX7AZgVQqDk=;
	b=YiFiRHHOW2b5VBGoNspE7XMHwg0EJ2JbvawKR28acjf04A2YMzxLSE3MLAjYf0TuDlbs
	 GJU4YbLyJLsQqNNKmEqlpu98QFTZfsT529EWKvDfr4LzwGRBkFNgy1Q4QjiSD0tNxrsKi
	 nMHZnxLx+mi8+SAVSguJQWfjQwGBlGaQbbeTiTAzEkTsvW8xbJDU1i7Ms+YaZvrKMVjF0
	 xw+LivrNgU+d3l5jNp+Eurs0au+f/JO725q6QnVErkJCAAwNVBaKG0+zcnpkQIm56ZtB+
	 7YBDXkMbJ2dDVdWakRC/T9RotkcL9Utrz6jDc5sKMExKcbQ2z7AUSEiY/WUrcPSjXyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aDblDqaw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B02B3606A32F
	for <linux-staging@lists.linux.dev>; Wed,  9 Dec 2026 12:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aDblDqaw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16E911F00A06;
	Wed,  9 Dec 2026 12:31:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796819470;
	bh=wGQC4Jn/LoOFMHFQOUyVHZFvlcI5RtIUmX7AZgVQqDk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aDblDqawzgMz05/v7tGctFWpaXQNs6N29Kx3gA3LlMWF35noSPMZfuIFqjTavPBRY
	 cNm44u3JQTmjDsgjsVZFNkBjkXJZZ2lXtyyAY9OBp2nni2ko9eksmZeYYaDq0+PIFc
	 5StmXgar+opPq6Kaj4Wi5qqXil3WVDINGkBR90rY=
Date: Wed, 9 Dec 2026 21:31:07 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Adarsh Chaudhary <adarshchahal5998@gmail.com>
Cc: linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: axis-fifo: use mutex_lock_interruptible() in
 read/write
Message-ID: <2026120953-blasphemy-pouring-30bd@gregkh>
References: <20261209115827.17887-1-adarshchahal5998@gmail.com>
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
In-Reply-To: <20261209115827.17887-1-adarshchahal5998@gmail.com>

On Wed, Dec 09, 2026 at 11:58:27AM +0000, Adarsh Chaudhary wrote:
> Both axis_fifo_read() and axis_fifo_write() hold read_lock or write_lock
> across wait_event_interruptible(). Using uninterruptible mutex_lock()
> prevents concurrent blocking callers from being interrupted by signals
> while waiting to acquire the mutex.
> 
> Switch to mutex_lock_interruptible() and return -ERESTARTSYS when
> interrupted.
> 
> Signed-off-by: Adarsh Chaudhary <adarshchahal5998@gmail.com>
> ---
>  drivers/staging/axis-fifo/axis-fifo.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)

How was this found and tested?

thanks,

greg k-h
