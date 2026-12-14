Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262136;
	b=AJIB8cTFgyfgDyP3Egs4fiFY2T/3rRQRlQkS0ItOzvsFEoWYY1SAYlh6daKeke5I8EHr
	 4ozvB35Nggq9UmujMfpwP2xk0QpBNrzQHoswYMLxvr43DcF2IGgJT6TJa1U6hjto+y+7o
	 3kAHtsDYE5SUd5zuPd2E5K/n42ULEmrp0wV5JDD3M0mUL+J+MKuqhLGUv+33NLZS70cez
	 xepBKjK2dEDsDtNYZyUMJ8Nf+Pz+5RCPugOWn4eDwV1Hfsn9Cis0mxLZ2H2PR5kF2Mng+
	 ogXGQnhkrhFWJnYMARPtC7IyaAiZHXEnMpmc0sC6VPp/PVL3MfqwiaP60Ay+jKHUPFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262136;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=IUo/yXWFA6aWm36eOLDqXVP1AijB/ErdVUdWpuCwy7c=;
	b=uq/r4hKBSMhb3ObpPj/lkVEBjRd7HDsMbM56KrG1VKjuSs1rsC4Hfr78eap/9NPeZ5UL
	 2HehTukodbUqB2DaPFLrv4sdrBWWZHtbdtZV15g+gayFyazSUuQuneQ26pWwBP5x57/nR
	 8l/0OyA/wIES7eOEOfQMkl6uTQvTGdvkHuLp7QsTaWre932hg6RQWyW9nTRnshFojuN5g
	 TZspe8M22Mg92I1aRT+seZaQaQvv0QpdyAJQy7IsAutY0Ndwi2fiHjhAYOIgX2hQq6znt
	 FXpSogHlcs90f8sO4OWX9iq3hsgyTbEW7hZge7MEXO/67Oz1jpQCS/xqH32uDFwA0Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BBcetOvz;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89CE1606A31D
	for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 15:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89CE1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BBcetOvz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797262135; x=1828798135;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=IUo/yXWFA6aWm36eOLDqXVP1AijB/ErdVUdWpuCwy7c=;
  b=BBcetOvzrsvpKCg2RYmVmY1jN9XY/5JEI8tuzcXjNCCqHFooR4FTO2ZF
   kySoEapeqZNdNhdWqdZSkIPQsWCH6Bb90IHFeJ4IElDzTbMxXhPnMl7VH
   QP0k+axtG2F0WBId8BObN9/tKCV43LawkI62wRzVlo0SyLCpJ/KlR5fmd
   ACdMEM378PPbvr17sati995Bz+W9Et59HprKnb+JOH/3voBSebPnKEwl5
   EfE+SkNd+xPVV8gNeO0qsOIvrBQ6uFcK+sOpvGVL3N7S8sL/e9OjSea5v
   lp14TwHygW18xDq0u55LvodRpx445e++zNMjYcU2s3cmfsX9xWMTbyV0j
   w==;
X-CSE-ConnectionGUID: dNF19GnOSbeDuwyM+71LRQ==
X-CSE-MsgGUID: 4ZGHQAPrTkeixEEFlL/d6A==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6311726"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6311726"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:28:55 -0800
X-CSE-ConnectionGUID: k8w8XPccRbm8erRrgN9iFA==
X-CSE-MsgGUID: E2s6blbbTWezz3zknIazYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16878825"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:28:52 -0800
Date: Mon, 14 Dec 2026 17:28:50 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Ashmit Kumar <work.ashmitkumar@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, linux@analog.com,
	linux-iio@vger.kernel.org, linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] staging: iio: addac: adt7316-spi: Fix DMA-unsafe stack
 buffers in SPI transfers
Message-ID: <ayALMunRgiV-kpcb@ashevche-desk.local>
References: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
 <ax23xaxI3gyR3EDr@ashevche-desk.local>
 <CAPDQrT_L4ipO14A5G1W+t1tqmdC0xd23YhOZzV4hDL7etmiJjw@mail.gmail.com>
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
In-Reply-To: <CAPDQrT_L4ipO14A5G1W+t1tqmdC0xd23YhOZzV4hDL7etmiJjw@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 14, 2026 at 07:38:29PM +0530, Ashmit Kumar wrote:
> On Sat, Dec 12, 2026, Andy Shevchenko wrote:
> > But is it just about memory? The new call is asynchronous, right? It doesn't
> > fill the buffer while sending data.
> 
> Both spi_write() and spi_write_then_read() are synchronous: spi_write() calls
> spi_sync_transfer(), and spi_write_then_read() copies txbuf into its internal
> DMA-safe local_buf via memcpy() and then calls spi_sync() before returning.
> 
> > Alternatively we can guarantee the buffer to be from a heap, then no problem
> > with spi_write(), right?
> 
> Yes, using a heap-allocated (or DMA-aligned) buffer with spi_write() would also
> be DMA-safe. I used spi_write_then_read(..., NULL, 0) because
> adt7316_spi_multi_read() already uses spi_write_then_read(), and it avoids
> extra kmalloc/kfree boilerplate for small transfers (<= SPI_BUFSIZ).
> 
> If you and Jonathan prefer switching to a heap-allocated buffer for spi_write()
> instead, I am happy to send a v2.

If there is a private data structure that is allocated on per-device basis,
it makes sense to use part of that to be used as a buffer. There is a twist
with spi_write_then_read(). It's a single operations for *all* devices in
the system. It doesn't scale, it will have a local lock contention. So, its
preferred not to use that API.

> On Sun, Dec 13, 2026 at 2:38 AM Andy Shevchenko
> <andriy.shevchenko@intel.com> wrote:
> >
> > On Sat, Dec 12, 2026 at 12:01:43PM +0000, Ashmit Kumar wrote:
> > > In adt7316_spi_multi_read() and adt7316_spi_multi_write(), stack-allocated
> > > buffers (cmd and buf) are passed directly to spi_write(). Because SPI
> > > controllers may perform DMA directly on spi_write() buffers, passing stack
> > > memory is not DMA-safe and can trigger DMA-API warnings or corrupt memory
> > > when CONFIG_VMAP_STACK is enabled.
> > >
> > > Replace both spi_write() calls with spi_write_then_read(), which uses an
> > > internal DMA-safe bounce buffer.
> >
> > But is it just about memory? The new call is asynchronous, right? It doesn't
> > fill the buffer while sending data.
> >
> > Alternatively we can guarantee the buffer to be from a heap, then no problem
> > with spi_write(), right?

-- 
With Best Regards,
Andy Shevchenko


