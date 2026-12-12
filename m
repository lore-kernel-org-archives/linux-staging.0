Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109708;
	b=ZghCNgJX4TMRjHsK1pldquj9GBCSdsnHQfq6jdS1aCFxNIxkUnKIjDDVSXlOki5VHMfV
	 KdpoU6IZS2rjbmS/6iwR1poPLGSW73/J7ZMpOAPYRq3O87AihPu7dy1TmmC0oOGRZDGl4
	 tNYHSdiT9D6HwCywy9jk//TyYP9l0r5HysVut8dtnflbIVOgyIvTs/xuJCYYfbiIAclRS
	 Q5AwglQzflQPYglqhW6iJfUKJz7gt1AHWNOq6YpA2IFa/lUJTyiGOqFm3gs9ah7pifXvV
	 yooGBFjpBEDDMORBk9USJZT3yiq3EZY39jA1cjHzH2i0wMd+5q4JZejFk7916lqGeQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109708;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=tqwRruveUtErniV19U8wmlrfTsSleINX15dOSDqf9cQ=;
	b=oLDcTbXeJflJaUlggHuo8yLkjka0QYSanXXALvZoOOyxNtYBKrsAx9jGRT2VNQrNFMqn
	 AziNlxoZgZ2jt9AF2jPcX4ynABv+nezFn9Y3YmhtI4vL9Ljo6E15pHlSxEgTl3f9fIml0
	 QFE2IkYVChcdwYHqerbI0yigVZVFatEvzLTsm1MzWDpB5d/H5pAHz22C7ImJsKlofnrJr
	 bb01+CtPhlS/w/ADzwOIAPHEUXN6PLjw2BYV4hhOZ4xNiQvYqj+oBA7AfNW2vPEFzt4Gx
	 i3iV5V74QaMLiXtr7kBjZg3oP5UkLDzlH9wRt75crS1qC0pEUC7X7tq3ne1DgY4U6pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eZdl1E0c;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A91A606A31A
	for <linux-staging@lists.linux.dev>; Sat, 12 Dec 2026 21:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A91A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eZdl1E0c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797109707; x=1828645707;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=tqwRruveUtErniV19U8wmlrfTsSleINX15dOSDqf9cQ=;
  b=eZdl1E0cR5WnnIwZA9MQM/eM+Dr7Q6GSUZlEubyYaAz4TSehrTf2zI4u
   19B7O/1WkiDlXBCVoEEuJnF9AUyBsDehVBFoqKn5h9/UFbWlUjz2XRLTs
   dg/4lGxq3I/3lUDyUVg0CGMS7F+VCSNZm5IATCDusbmKGKVRlPir2BTVf
   n/Jw/5jnP2bRTW66WwdlX8vzbaoOBu3eByTIFIVOU80I0Tys+LtE4IjrI
   /7tSl6kcCxQnfHuMJzm8ftvN05U2eq9PgweT6K/TIIBVNJQSdyX/afDZz
   yK7qu5jvPOL8D0Yj8RvJMTEJyXRsMvxtf77owk4ihrcV4zOTEY1Bf/SdM
   w==;
X-CSE-ConnectionGUID: BCbY3hgdRHiOvdgABd8vgQ==
X-CSE-MsgGUID: Vmw7/7ZLQvayX+g2xZxLlg==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6171539"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6171539"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 13:08:27 -0800
X-CSE-ConnectionGUID: YKkVOnxfQJ6lKSobKYVlzw==
X-CSE-MsgGUID: 3BxZ4y+MSLSrpxhSqpvZPQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="17850282"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 13:08:24 -0800
Date: Sat, 12 Dec 2026 23:08:21 +0200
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
Message-ID: <ax23xaxI3gyR3EDr@ashevche-desk.local>
References: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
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
In-Reply-To: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 12, 2026 at 12:01:43PM +0000, Ashmit Kumar wrote:
> In adt7316_spi_multi_read() and adt7316_spi_multi_write(), stack-allocated
> buffers (cmd and buf) are passed directly to spi_write(). Because SPI
> controllers may perform DMA directly on spi_write() buffers, passing stack
> memory is not DMA-safe and can trigger DMA-API warnings or corrupt memory
> when CONFIG_VMAP_STACK is enabled.
> 
> Replace both spi_write() calls with spi_write_then_read(), which uses an
> internal DMA-safe bounce buffer.

But is it just about memory? The new call is asynchronous, right? It doesn't
fill the buffer while sending data.

Alternatively we can guarantee the buffer to be from a heap, then no problem
with spi_write(), right?

-- 
With Best Regards,
Andy Shevchenko


