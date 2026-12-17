Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495006;
	b=vfHT/WDh4MUT/90BuWQ4cbr6ibyRkOk/7y6QVVuIAvStgbNbmarK5TaELnD0Z4H0FU6E
	 pyJ7tuT79Kz7XJaTPouydcqFq+00RqxDJ70O8YvtdZeMWUe65Rb24OP48XEDeT2w423Nr
	 mqtYCBWz818zaHHDRa0/VyaSccIWDDu8VpebOlgOoN8+pZ+L33obD0rB0JM76hNK0nAEW
	 pkkpvJtfqU2BcOpAUTSK4+7ZjNc/T2TxvgeSvp/BhT4PEV+MwkijqRy7pBpy5uLfYZljw
	 oKtahXB9st5SGnPcnMAGtRogIoc4epypIB0KNMH6nj0G23+RLm/Y0P4Zdq1brgl3QRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495006;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=oBHK6p3Sn+bTI/6VOEUxpuLVLId+VPiZXBIunZGXS8Q=;
	b=O2N1cygucx1jm3um93FxJBYWU3S5yzR2yPfRznRNzWb2CmbyPfni+ALn4F3rX6pvR90C
	 gPkKaRW0uFN+Fs5F/B+v0BtGS3ViXFbUITLtMHieKkkGol0smenTmQLUHvEtXgk2Mz4DA
	 v4B8FIq90MPyqx/PSh1oM9kSv3H98rXU1ZSyO6FSlF0aR9BTxCyClV5viiPsu+kNR/ToI
	 +K4w2YG5QFtXaLcBgNpa6CTu6HjE+EWuRydai7+lc0FfVIZUULOqTYeQUougu/C24tGNh
	 +YzWT0uB3NwVTEHOL8ioDSIv0zmUHN/CqbGipOUYtSOBKeEBgHxiNSjsGougKR9pSBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tVgU8AhF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870D1606A31D
	for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 08:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tVgU8AhF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 940A51F00936;
	Thu, 17 Dec 2026 08:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797495006;
	bh=oBHK6p3Sn+bTI/6VOEUxpuLVLId+VPiZXBIunZGXS8Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=tVgU8AhF/fjbMSwHZ9fuASslX1uTRKbOAFOTN9YlUmyow2X1cpVdhsLsSy9r2E+K8
	 IKXhZW7KSRSj/usyyPmpwygv1M/TDh9QZiwS8JWyiA2NzuasfxglyRUjleW6Sl4ew+
	 iiiuIN6+ULEOeFHxi3q3md9osM+cezYkCUdqozVU=
Date: Thu, 17 Dec 2026 09:00:15 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Adarsh Chaudhary <adarshchahal5998@gmail.com>
Cc: linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: axis-fifo: use mutex_lock_interruptible() in
 read/write
Message-ID: <2026121707-much-numerator-b1e1@gregkh>
References: <20261209115827.17887-1-adarshchahal5998@gmail.com>
 <2026120953-blasphemy-pouring-30bd@gregkh>
 <CAL=2cVzZRVTLon5AbBVbZDq0nEzXYLrHY-dyPMi_SYxZfeDrKw@mail.gmail.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAL=2cVzZRVTLon5AbBVbZDq0nEzXYLrHY-dyPMi_SYxZfeDrKw@mail.gmail.com>

On Wed, Dec 09, 2026 at 06:44:22PM +0530, Adarsh Chaudhary wrote:
> On Wed, Dec 9, 2026 at 6:01 PM Greg Kroah-Hartman
> <gregkh@linuxfoundation.org> wrote:
> >
> > On Wed, Dec 09, 2026 at 11:58:27AM +0000, Adarsh Chaudhary wrote:
> > > Both axis_fifo_read() and axis_fifo_write() hold read_lock or write_lock
> > > across wait_event_interruptible(). Using uninterruptible mutex_lock()
> > > prevents concurrent blocking callers from being interrupted by signals
> > > while waiting to acquire the mutex.
> > >
> > > Switch to mutex_lock_interruptible() and return -ERESTARTSYS when
> > > interrupted.
> > >
> > > Signed-off-by: Adarsh Chaudhary <adarshchahal5998@gmail.com>
> > > ---
> > >  drivers/staging/axis-fifo/axis-fifo.c | 6 ++++--
> > >  1 file changed, 4 insertions(+), 2 deletions(-)
> >
> > How was this found and tested?
> >
> > thanks,
> >
> > greg k-h
> 
> 
> Found by code inspection of axis_fifo_read() and axis_fifo_write(),
> where mutex_lock() is followed by wait_event_interruptible(), leaving a
> second concurrent caller uninterruptible while waiting on the mutex.
> 
> It was compile-tested only (make W=1 drivers/staging/axis-fifo/axis-fifo.o
> on x86_64) and checked with scripts/checkpatch.pl; I don't have the
> Xilinx hardware to test at runtime.

This requires hardware to test, sorry.
