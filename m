Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419505;
	b=eJ+lc6QRDkuWZiURGlqP/81G7t4a+pIgAt73HHv1SkIxNs8uJ46kMXHjm3EF+tn3NE2M
	 n8Hm2cTuDZwm+Pf1jV12ojo3Onqq+vML50OYVW/zNP/nF5OTHrejgtt2v00LMpF3HIpLN
	 Vf0f7ga0X3XZqG2zDglUmsrn4CzHONPruXPx+C6XuFkPE1t4iAjcA0OSWrFiONQ+u3ity
	 Dj3e4P0Crwh2hpQWhnpEc9CX+yew7nLhAj+QZYqoWpky2ov9ybeLt9Qbj0vL1Mj8lR2Zh
	 lmVOvIktmwmgxav9xBtZSdzCBKKvTC0vpRUTPbTXw49d+VKsbfMYW4fbhms1hkE4p9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E3bVezgfbUj3NTQOC25P/spGqwlwkBCqGfYrKubkzFw=;
	b=2pMoRCaWD1AV3G8CpTJ/I5z8K/VxmFkClG6MHtB7YtiF8ItEEpf50sqF6arw+YyZwD+b
	 CNl2UXjyCM7nTzu9Nyu5GkOkoAk2g33U18xO4TR8I4gZ6sPlwjgj7iaj+ETIfylfsRCbi
	 wCTZ/eV+s0huEWrLNfTd3N6GwvrK6wIe2046BclDbdSV45jdPKSu2IIdsNGjHUK8iy1vA
	 0DTsNFsrs9bEPeFW2zN7zWDDXbfAggAD83uBqjgtlY/NNy6IBYnLoqgf/7J4fCJtZTlLs
	 pfbG5QN27uLGGmjkj7MqieOzyyc+MWQeX7Nq9G9TjqEp2Q0Qr46e91SA3JBf8yd51lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sa3KkigL;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB9E606A31F
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 11:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCB9E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sa3KkigL
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ccca948203aso890001a12.3
        for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 03:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797419504; x=1798024304; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E3bVezgfbUj3NTQOC25P/spGqwlwkBCqGfYrKubkzFw=;
        b=sa3KkigLttPHlH8twqaAyVhBAP0B9+o6hnjO6J2j5RWK0gv4l5ik1yQMiafN94yzj1
         U1H0QZZyoExLaLEL64gb2OIjFOd3qDTwHiy/YI9R0IrZlid1uPQEXUP3nuVd8uWjCVkx
         LGSSRooESt1bVehYdWnFPFbRI+9AUiBgwjCHL1XqqGs+XJ7R6/4WjlTDVgjKVMIlmE6+
         PTPUaKwz04IbKoRWQIFzmXrJqcGU1bhpcG6Gj8VNdDhMj5lJFDDeD7vKHDyLtXTER+kf
         YzBrfoOlnW+gwezmbk558yej+icjYzTj8CDR2RCbKj4cHJU0OhQ43HKP0w4vtV1B1SgN
         NUtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419504; x=1798024304;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E3bVezgfbUj3NTQOC25P/spGqwlwkBCqGfYrKubkzFw=;
        b=faC9X1aBvyeObczyRSZqg/gB2LoozPGPUskC7qRFpCZaJ0HRdQSbgQ6V9fWHVhDeYa
         bGKtjnynxNlp5/QMDvdsZJcqot3U8PuiBT0qHJzKZ+55oZKYyBvBpHmugPdmySMhVhBL
         f1bPU5/RPxJ4U7wIGVsi9b05cf0LItdo9NQc6NGIXit5SMmlAxtjhY0/u0bk5lDDEORN
         SqPbgqi7biAgzaYlRYSDayTmBc7kHlsrYbCvLs5yBQCIOWP/f+AYoEmRzhOwUS68oWWq
         hQLpQmJggiAVs9INzRB4Z2yP+NbJ7yJD7z1fe9dCUYZqVZgTBmDE31CZ0hECwDfGmnLY
         UNwQ==
X-Forwarded-Encrypted: i=1; AL+hErEBJ7w3lFDKa6KQ94mPov7eNRKFQdcwuOvOq5vx6tk0b8gN9F8H5DuX+QcLXMIFV0UIEorkzsjCBPA3TPnW@lists.linux.dev
X-Gm-Message-State: AB4q+uFriCY9ZElkgvKUD56yU7graLtu40PQThJfHlzIU28V5pZdlBNc
	ZL3xMo2KAWcYbdjmGgb6O6CahBl6K9tdaPgsOnS5KknvPBkkNfYfqHCf
X-Gm-Gg: AZFdTZcvyOCq8iCYygfIclQwF4BXghndjV3jznhWOOPfhz7cP0KED69fgA6GPs6IQf5
	gOm4iis4veYp7Pk0apP8ajndg/ONCQm0+SWEzn8vQoLifuVXREF19bGTiEbWPAEkxcao8PS2B8U
	43k1zCxsShta47k1whyEhcK6dl3TJfJ4HQwO1mtwZlgxLghmHz9ZOUCRJrrsgye02pHyKZDhAdR
	pkusH0t0SDlK4kCkzoRbGmofUiu8zSFWY2C2y3XH0ztZc/EQ6o9DN3shFXvXAosdu9yhYFWpzi0
	TVKMAjFTXasGOLKaoRxe2uY0jziRVPN0c57VAnajTzTk+9OI1mHE/sefYVmu20v1RNsmZfibS7q
	GCI1Q7hE2Lqf6sDbc6KhX0C6xzTxRbj2hLg9qzW/6I7llKTsoRZ3jQLxlAkHkU0XJB3RxdvvQ6X
	oZ3NN3JeOdba7C1PVhMpcbUcZvKEPohvM0A/FmjBfUH3wCIJ8KqeSuyTTWKgpKJGGwReEYKGZm0
	fxP7iohGN9wGsyIiUkVaBITC8A/1pLarhg/CfUbXY0XZ1V5MeOzgv0mvUpNGcp3nhS6dyc+1aaW
	n98CAIsDNYnjTpyyU3s3IPUUR5+UdMJIwXMxy0rb3pJpb4dCqn2YLrybWwBKqlnLAhkPGoct8vZ
	h9sre7gjW+jK6G5NsNKUO9eoii7UTxghyq1F6axU+
X-Received: by 2002:a05:6a20:a10f:b0:424:ca6:f932 with SMTP id adf61e73a8af0-428300ffc15mr2277767637.23.1797419503860;
        Wed, 16 Dec 2026 03:11:43 -0800 (PST)
Received: from fedora (ec2-13-214-30-162.ap-southeast-1.compute.amazonaws.com. [13.214.30.162])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8b2f9sm2441963a12.23.2026.12.16.03.11.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:11:43 -0800 (PST)
From: nihil-sum <pxyforeverlove1314@gmail.com>
X-Google-Original-From: nihil-sum <dylanliu050903@protonmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>
Cc: David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Mike Frysinger <vapier@gentoo.org>,
	Sonic Zhang <sonic.zhang@analog.com>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	nihil-sum <dylanliu050903@protonmail.com>
Subject: [PATCH v1 0/2] staging: iio: adt7316: fix interrupt mask and add locking
Date: Wed, 16 Dec 2026 19:11:20 +0800
Message-ID: <20261216111122.166865-1-dylanliu050903@protonmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This two-patch series addresses the highest-priority correctness and
concurrency issues in the adt7316 staging IIO driver:

1. Fix adt7316_set_int_mask() mask calculation (including ADT75xx AIN2-AIN4
   bits and combined 0..0x1FF masks), avoid stale INT_MASK2 values being
   written to INT_MASK1, propagate write failures, and preserve active-high
   logical state in chip->int_mask.
2. Add struct mutex lock to struct adt7316_chip_info (initialized via
   devm_mutex_init()) and protect shadow register updates, multi-register
   ADC/DAC accesses, PM callbacks, and the threaded IRQ handler with
   guard(mutex)(&chip->lock).

Compile-tested only with make W=1 C=1; no physical hardware attached.

nihil-sum (2):
  staging: iio: adt7316: fix adt7316_set_int_mask() mask and error
    handling
  staging: iio: adt7316: protect chip state and bus ops with mutex

 drivers/staging/iio/addac/adt7316.c | 149 +++++++++++++++++++++++++---
 1 file changed, 133 insertions(+), 16 deletions(-)

-- 
2.56.1

