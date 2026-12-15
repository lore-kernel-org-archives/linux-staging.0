Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377843;
	b=OhibSSi3qsaFLKzgGp7lhwpp0EBmuJMcqC34UtwTr3L6j+pI9k6c1iZGWgRXW8h/m8RF
	 yq2OkoRNAiYqK8iWLH07El/ygxuEYOJacNjCazmTzaeLhiPLTtHL2CrvLdjPdG6e6iysD
	 y0owLE42MBqwDwKTQAbEOE/PhW7IexL13xOQeM6BZJPtRn3HfYRzFOQFv3tyOuH/8PS4Q
	 DcRA9axr03QY3Ak5c1thwNut0fbELkbhLAgvy67Czir5qhqQRVvg7jYMOP/IAcYsyLLHX
	 3vok1LBPvg5udWLQTgHXdFxvlwMFersG+8rzyo3gbHpbPGdNkcsnmeYC76aLHlh+7gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377843;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=qt3aoacxCXsNB+MkSvVlXNAK2HPHr6e/jc9tcx+lsU4=;
	b=ZY3Dk2EBWvL8womRbP8TOSy04o4u5MNwu5ioZOe/32G0TefDpnAFtWq1lU5P3IIPuEa3
	 uqfZOhWxBh7j1f8sfICD4bH/er4EA5Pard0KHDtJ5n/EujPW1GtO+lksc3wYImGk9Z3pl
	 dCHIqvqvnbBrVF0Ep/DRzoNLcIV7cpRM4ZJfrgdY+/vs6LC8912wAnRqoAbtrSeKh18jS
	 +Lca1mAaeG8w6TfivyzoDX2ChpU8iYW5jhz5VkpTsVrcaoA/Whx8cwLlN7rzI0zQ9qAP4
	 r1FKOIHRqqOH7FCxtiEs0hppyGpfa6ZiJEwWpoE46HiH3FLh8Eo/lmtBqIjG6T1iLEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YN5wA4oN;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 007A9606A32D
	for <linux-staging@lists.linux.dev>; Tue, 15 Dec 2026 23:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 007A9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YN5wA4oN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797377842; x=1828913842;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=qt3aoacxCXsNB+MkSvVlXNAK2HPHr6e/jc9tcx+lsU4=;
  b=YN5wA4oNq+GR/jj7gDkBSJy83ULU/C7FDc4dZmyOuWPwqBLCidPq9piU
   4lfrUJD3c9yYzbU+nfgvDDCpapafxtrZblvS3mZb6tPxDP9h9+rIaqKTY
   MotE/1srXQXyk1hKatgDFtEXiQXMo8Le0KRdfhCdpPDYdYnNyguJhm3N8
   frNv1XfMTWMKBV7/0kHNObkdCxIGGVNfRlyZ/UIVy5Y0r1RYgtD1p0UJn
   wXD3gLGTrS1z0XD4kY19a4cZIvV5QzHqc0nO7lN/256+EcIryMHcW8Vez
   0fjDhSRL/BVv/Amv/ASYMoZjKZ8OmQ6b6UgR2Bnn8RUxXAcn2mIVWZfgf
   A==;
X-CSE-ConnectionGUID: ew9BSFnbRSmVx9zbfzpNjQ==
X-CSE-MsgGUID: pUvJX1a5SfSVBtYWL5fByQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6452149"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6452149"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 15:37:21 -0800
X-CSE-ConnectionGUID: cG4Hz7CXQ3mK58UFBL4YgQ==
X-CSE-MsgGUID: tF+1QKBGQ2ytK+YoWP5VrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17838515"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 15:37:18 -0800
Date: Wed, 16 Dec 2026 01:37:16 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Ashmit Kumar <work.ashmitkumar@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Dan Carpenter <error27@gmail.com>, Mark Brown <broonie@kernel.org>,
	linux@analog.com, linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] staging: iio: addac: adt7316-spi: Fix DMA-unsafe
 SPI transfers
Message-ID: <ayHPLEhiuwPidxwR@ashevche-desk.local>
References: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
 <20261215130347.3369-1-work.ashmitkumar@gmail.com>
 <ayFCjVtUqUwAv2_a@ashevche-desk.local>
 <CAPDQrT_EOyO1YrhV__qQs8Ht0dQBJO+UASe=GRFQeuxNrWX7cA@mail.gmail.com>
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
In-Reply-To: <CAPDQrT_EOyO1YrhV__qQs8Ht0dQBJO+UASe=GRFQeuxNrWX7cA@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 15, 2026 at 07:26:29PM +0530, Ashmit Kumar wrote:
> 
> I checked adt7316-i2c.c, adt7316-spi.c, and all chip->bus callers in
> adt7316.c:
> 
> - adt7316.c only uses single-byte bus.read and bus.write (multi_read
>   and multi_write are never called).
> - I2C uses standard 8-bit reg / 8-bit val SMBus transfers, so
>   regmap_init_i2c() fits cleanly.
> - SPI doesn't fit standard regmap_init_spi() directly because writes
>   prefix 0x90 ([0x90, reg, val]) and reads do a separate [0x90, reg]
>   write before [0x91] + read (plus the 3x probe writes to switch from
>   I2C to SPI mode). So SPI would need a custom regmap_bus with
>   reg_read/reg_write callbacks and a DMA-safe buffer, though regmap's
>   own lock would still replace the mutex and struct adt7316_bus.
> 
> Would you prefer I fix the stack-DMA bug first in v4 and then send
> regmap conversion as a follow-up, or replace this series with a regmap
> conversion?

Since it's a driver in staging, I would prefer conversion first.
Drivers in staging are not obliged to work properly all the way
back to stable kernels, so the fix will naturally come with regmap
conversion I believe.

> On Tue, Dec 15, 2026 at 7:07 PM Andy Shevchenko
> <andriy.shevchenko@intel.com> wrote:
> > On Tue, Dec 15, 2026 at 01:03:44PM +0000, Ashmit Kumar wrote:
> > > This 2-patch v3 series fixes DMA-unsafe stack-allocated SPI buffers in
> > > adt7316-spi.c and removes the remaining spi_write_then_read() call in
> > > favor of a per-device DMA-safe buffer.
> >
> > Can the driver be converted to use regmap APIs (SPI and I2C)?

-- 
With Best Regards,
Andy Shevchenko


