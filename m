Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463749;
	b=cMiiAZVcwaINCMLPp2Iy3shZZPuCVnPnGeLQCF9kiGOCndZQfwGfvBK4m6tA4I7nfFHT
	 xNa80MK3M49Syxmi12DVSxpX4GGWRJkNCfv0GOC3Fa/LAaT4tk2MZopQUdEjHFzlDNqVN
	 LIkUaHKts3gTHpdluh43xLI65hjcdTd7GxkA6xz9f75v2yaJ2a3kcVmPrMmEDuMRTYVct
	 jFkTB9VhETqAfX+5lUiTVQ4xlcGcnX/LLW/pK5xCuhxu6prvY1oOOKu1GYOq69ThXIPWd
	 Wtdim73c7hqvgaxFY2DF5ik2N+Pn3wY8AOCcMihqgzpj0bz+vk0XYpI0z2gtGnki6Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463749;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=nKOiUITBfE6YFGkYvb+mHTvB4kUNNSOwqUoUlN8lr+8=;
	b=k2OCHkVAr1ZARFxPWtpbEFDHWV4jutGmvfaiWAD9SMsI7I7+ojF1XrQausYdP2EfYHe/
	 o11WWrcGfrgh+ev71yRdYnj39nORze1M9aqF6uRngw0J7TbREihRRGkF1MptovClmYr//
	 kbzbqri+qU+UVQ/PBjR7MlDyCjBfCnjgAn7yY3DofP4QaK1Ju0bW9ngiBN5eNfntqfeQ5
	 Y3w6nfIRL6OMRDcFNLSxvtWoMo6QbC5dt6XtNRCdD11Egx4w3Opoyd8ePm4HTXw6fOD7s
	 drhaaeUGoIunr4ukpDdohiFZfyupEWBKyd/Il0mSuoJnKIyEOSlEFGnxRE6k2rQ/m0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vDZ6ri3t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2110C60A3830;
	Mon, 28 Dec 2026 13:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vDZ6ri3t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CDA71F00AF2;
	Mon, 28 Dec 2026 13:15:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798463748;
	bh=nKOiUITBfE6YFGkYvb+mHTvB4kUNNSOwqUoUlN8lr+8=;
	h=Date:From:To:Cc:Subject;
	b=vDZ6ri3tNx0TPNsONTgORZpipq23u5buRk9QJlmQktaERL+DvnX6RdSDUoXbuTUJO
	 4QuZjpsbTo2heNMvQMWOjZ5/WOh6jqLCZL6A2Hep5l7hbkxyInxn4QuSyhPaCDepLB
	 OVy7vrLPGG1n4C5YR6gJ5IoaKVaJJsDMW5VQRVyw=
Date: Mon, 28 Dec 2026 14:16:22 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Linus Torvalds <torvalds@linux-foundation.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-staging@lists.linux.dev
Subject: [GIT PULL] Staging driver changes for 7.5-rc1
Message-ID: <azJhJrA1fXvcEpe_@kroah.com>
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

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/staging.git tags/staging-7.5-rc1

for you to fetch changes up to 56a798102047d888d67c291556c659daff140593:

  staging: fbtft: remove macro trailing semicolon (2026-12-17 09:09:44 +0100)

----------------------------------------------------------------
Staging driver changes for 7.5-rc1

Here is the "big" set of staging driver changes for 7.5-rc1.  I say it
in "" because it's really small, probably one of the smallest set of
staging driver -rc1 merges ever.  This is primarily due to all of the
low-hanging fruit in drivers/staging (excluding drivers/staging/media)
being fixed up now, combined with the removal of the "obviously broken"
drivers during the 7.4 cycle.

So this means we will probably have to reconsider the future of
drivers/staging/ going forward, either we take the code that is
currently in there and merge it to the "proper" place in the kernel tree
as it is good enough, or we delete the drivers as obviously no one cares
about them anymore.  Odds are it will be a mix of the two, and we'll
figure it out over the next development cycle...

Anyway, here's the highlights of this merge request:
  - sm750fb driver cleanups for fields and code that is not used at all
  - octeon driver cleanups for unused code
  - fbtft minor cleanups
  - greybus driver minor cleanups
  - other even more minor cleanups over many of the tiny staging
    drivers.

All of these have been in linux-next for weeks with no reported issues.

Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

----------------------------------------------------------------
Akito Nakano (1):
      staging: axis-fifo: flush the whole packet on RX read errors

Antonio Arias (1):
      staging: sm750fb: remove unused v_cursor field

Eileen Blessing Kabi (1):
      staging: fbtft: fix spelling mistake "writte" -> "written"

Gabriel Changamire (1):
      staging: sm750fb: clean up sm750_hw_imageblit() kernel-doc comment

Gleb Titov (1):
      staging: nvec: use dev_err_probe() for reset control error

Greg Kroah-Hartman (1):
      Merge tag 'v7.4-rc5' into staging-next

Haasham Khan (1):
      staging: sm750fb: remove unnecessary goto

Himanshu Bakshi (2):
      staging: fbtft: remove unused fbtft_init_dbg()
      staging: fbtft: remove macro trailing semicolon

Hussain Sitamouwala (1):
      staging: sm750fb: fix spelling mistakes in readme

Jiaqi Shi (3):
      staging: sm750fb: remove unused MHZ macro
      staging: sm750fb: remove more unused struct fields
      staging: sm750fb: remove duplicate SM750LE_REVISION_ID definition

Kanishka Solanki (1):
      staging: sm750fb: remove redundant assignment to info->screen_size

Maria Sheikh (1):
      staging: most: dim2: fix non-kernel-doc comment in errors.h

Massi Djaiz (1):
      staging: octeon: Fix return value documentation warnings

Okhuomon Ajayi (1):
      staging: greybus: fw-management: fix argument alignment

Omar Yiğitcan Mengü (2):
      staging: most: dim2: remove unused sysfs.h and struct medialb_bus
      staging: greybus: bootrom: keep fw->size access under bootrom->mutex

Prapti Patra (1):
      staging: sm750fb: remove unused info field from struct lynxfb_par

Rareș-Mihai Vladu (1):
      staging: octeon: remove unused cvmx_pko_get_base_queue_per_core() stub

S Tarun Kumar Lywait (1):
      staging: octeon: Align function parameters

Svyatoslav Mikhailov (1):
      staging: sm750fb: rename p_PLL to pll in sm750_format_pll_reg()

Torra Sowmya (2):
      staging: greybus: fix loopback Kconfig help text
      staging: greybus: Use GFP_KERNEL for audio manager allocation

Vaibhav Chahar (1):
      staging: sm750fb: Use str_has_prefix instead of strncmp()

Yalagada Pavan Kumar (4):
      staging: greybus: remove redundant error message
      staging: greybus: loopback: Use fsleep() for delay
      staging: greybus: Replace format specifiers
      staging: greybus: bootrom: use firmware size for debug output

Yi-Feng Lin (1):
      staging: octeon: fix typo in comment

 drivers/staging/axis-fifo/axis-fifo.c          |  2 +-
 drivers/staging/fbtft/fb_st7789v.c             |  2 +-
 drivers/staging/fbtft/fbtft.h                  | 23 +++++++-----------
 drivers/staging/greybus/Kconfig                |  4 ++--
 drivers/staging/greybus/audio_codec.c          | 24 +++++++++----------
 drivers/staging/greybus/audio_manager_module.c |  2 +-
 drivers/staging/greybus/audio_topology.c       | 32 +++++++++++++-------------
 drivers/staging/greybus/bootrom.c              | 14 +++++------
 drivers/staging/greybus/fw-download.c          |  2 +-
 drivers/staging/greybus/fw-management.c        |  5 ++--
 drivers/staging/greybus/gbphy.c                |  2 +-
 drivers/staging/greybus/gpio.c                 |  2 +-
 drivers/staging/greybus/light.c                |  2 +-
 drivers/staging/greybus/log.c                  |  4 ++--
 drivers/staging/greybus/loopback.c             | 14 ++++-------
 drivers/staging/greybus/power_supply.c         |  2 +-
 drivers/staging/greybus/raw.c                  |  6 ++---
 drivers/staging/greybus/sdio.c                 |  4 ++--
 drivers/staging/greybus/spilib.c               |  2 +-
 drivers/staging/greybus/uart.c                 |  5 ++--
 drivers/staging/most/dim2/dim2.c               |  2 --
 drivers/staging/most/dim2/errors.h             |  4 +---
 drivers/staging/most/dim2/sysfs.h              | 19 ---------------
 drivers/staging/nvec/nvec.c                    |  7 +++---
 drivers/staging/octeon/ethernet-mdio.c         |  4 ++--
 drivers/staging/octeon/ethernet-mem.c          |  4 ++--
 drivers/staging/octeon/ethernet-rx.c           |  5 ++--
 drivers/staging/octeon/ethernet-tx.c           |  6 ++---
 drivers/staging/octeon/ethernet-util.h         |  6 ++---
 drivers/staging/octeon/ethernet.c              | 10 ++++----
 drivers/staging/octeon/octeon-stubs.h          | 11 ++++-----
 drivers/staging/sm750fb/ddk750_chip.c          | 10 ++++----
 drivers/staging/sm750fb/ddk750_chip.h          |  2 +-
 drivers/staging/sm750fb/ddk750_mode.h          |  2 --
 drivers/staging/sm750fb/readme                 |  4 ++--
 drivers/staging/sm750fb/sm750.c                | 28 +++++++++-------------
 drivers/staging/sm750fb/sm750.h                | 17 --------------
 drivers/staging/sm750fb/sm750_accel.h          |  6 ++---
 drivers/staging/sm750fb/sm750_hw.c             |  5 ++--
 39 files changed, 120 insertions(+), 185 deletions(-)
 delete mode 100644 drivers/staging/most/dim2/sysfs.h
