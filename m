Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819361;
	b=5SZB8cNYZNzxhiki1RHbMygabcanBGK2K6iPs43dX7Rt7UNwL4H3YXKm8TOZJ6Hmeo8x
	 qHyiQR9WdD0GD+FkXkkhcnNAfQwpa6kPBa6TRDmORpOetuwwLdgUMat+OlKs28lBJuE4x
	 jgueRcCQXo+s9wvc1afvI9SM81tEISIU5CwDRHJGoG2Mnrg13SpvtN9TMDU8iOTGMNBTn
	 rpvrcJ6A9HgKDQB/ywE1UiIzxYIaHsE9MlGP1RXmvXPmVFJN+V0lepRMyrvTJXhdW0tNU
	 O8AZlj7MS7Wo6NSZctVq+QxmnmXJirqhiYKF+KSkK/L+nYcugWwiE36aMJJ95Q6CY9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VmEBXoTTEuvqsyBJwV8KLUlUE/GerdP36/Ucr0jt1Zk=;
	b=rWnt3mMRhKrNLzXytQwMmtHJM2UymnjscU4DPQnCkK9u5AvOFuPDhpTXOArkrQ+0FSO3
	 zDF2tZ1T0J8MELlnKUXhzs0/jWLTmjLN3txZRDa9m7TPXTZyMp5cfjahUJE3GqDNOmfI5
	 y2dowIZtgcxi0VtvbOmavbtp6AqdiHbwUHLnQbzcrlbwviozxPceHwK9bSszl/9Jfl8O3
	 /C2aRcLiSjdfuB+xxATTca+KGnA3RVgM690nqWqPADBzKdmU7dloLLUjxEiAtowmDYS+p
	 XOpkaz1YMOFW7vX+T6o2XwNILjRrVD8H0hINzFGQ/jLOymiseffNHkVPcQPxLoDM7ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwo2kS9a;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A9B8606A330
	for <linux-staging@lists.linux.dev>; Wed,  9 Dec 2026 12:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A9B8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwo2kS9a
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387486ad5abso1632800eec.0
        for <linux-staging@lists.linux.dev>; Wed, 09 Dec 2026 04:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819361; x=1797424161; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VmEBXoTTEuvqsyBJwV8KLUlUE/GerdP36/Ucr0jt1Zk=;
        b=pwo2kS9a6X0CG4rSWOk4IKIVW0EeGD7MnAdYU1EDOjtx8XwL7tA1NJngiK6UoimDmY
         R02S8kqwQWl0VI7kYiPR58xiRYi0/IeBkG386kOD9VhclJCRpUa4ohxcoMSbz6haHUHV
         c4FLp6GGfxxlAUrBWFbAg3770wtbe+ogFSSDtUZZlV0ZcaDpzis9R5OVqYW5UbQb/NQu
         0/SR6w8xF3Y89AJqyCDbqtmHP/OpOByKFSbPYkpTlqgBfXuYE+WOheW/KMhdXl/pnTL8
         BDrn4uLHpvOcQYTyGhdERVAVW7hc6l8dh3vr84SkhI5VA+Cduq8a3Qmza/XenoXjE8RX
         JvUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819361; x=1797424161;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VmEBXoTTEuvqsyBJwV8KLUlUE/GerdP36/Ucr0jt1Zk=;
        b=Of7ooseOyNe3DArcFPKshb3D3/s4iC1vJ+OJHVZUQZjkC5pLuO6DfJGu44J1jECk33
         7hXl7NbBxS+/YSG8sy9fJlU9A997Q/IhRQGWTkw+lOf05rre1F/nV+lGQzVHk+dfxbZK
         ya4znaOQ2zZfKrho0DUjZzE8q8jqDSAgxCOEmPqUnwcpptDjASQy4LoESMJGCG8f5oUm
         BXylnfI23ukKuewWr3eNEHB1lztuEZHu1D2osyv7Hj9xh7zhRS1vpvFQBy22jCgx/Tjm
         QSN2ive8XxA7VcjFRSQUbC4VDrVClNuaE0tpc0iBwivebTdjHE4lzmVzKJDLwKDhx8mB
         AeEQ==
X-Forwarded-Encrypted: i=1; AL+hErFfOFVGEISxBw5Qslip1zv5RyiFgcm4qg0MZH1tjrWzsVbLgk3txDyFnx8VU6sBgIam+wIFiblvH0r3rqki@lists.linux.dev
X-Gm-Message-State: AB4q+uHv+BdoxU3gCWfdTAtMR/FMgkNSFp6x/CtKQfgiLTIcAoe4UK+O
	5j6J9D2RzTCTf4M9Q81fVzOlabuTpdAQ5J6D2oXKD8K1CBHF2g9aZQex
X-Gm-Gg: AZFdTZch0GPfJzrlLiWQGwUzLVqh6vegYa61S8AUX7KxlX2GZKKR42z5811VLlZ+lxl
	+YOACnoWVklHp0zRbCXjE0P72paD8EuwC96KagQb93qCMeZXnE1pQC8gt0oV4NmmFLejqjBmN1i
	U2e4j+w8X7bDOnIOZCsuGq/s8lBgpijJbgeqEdNAFyRa7nVaVzFgdxOhjSu69HdvyXpmJFlG41E
	V/OB4u9mFeLWhk6z+4+RlyyAVq+zyY7e9F2jjgCHgYfS052ufDi2xV8oiDCHOsQdTdLZkc7x4l9
	fMvtL2n6xuwZfsr1L5T2rTsyed8NTtHgf7PupmMHY8uTswsp/4N/I19Lwhs4TXNqchjzbp0lfQB
	xbrw0Ev763rktZRwZsslS0ghf7QnYhi9c8acL264AlLOH5MnW7qrG5aKbTvu5aX9ZZtvqvHjroT
	cJEIkzFIX0nZewe0lZC5mViZlYMeozn16Q9F54V9h3+sYX56eVfVoVJxOlS9tWb70jBDCEXp8ma
	ZTNqbtuFH+iTSXJrRhw2MsVRikOzG+H5NdEVxTyAMx0oy9HBua+FqzS4G6fG2vbJTqV93ltoSg3
	p+EtK9F3vnkn1qRnkQM7NPmuZAKW3lsB0XjRh2+86KAFVEFdDkZ02Lpi+oEQKeqAg1JWedc=
X-Received: by 2002:a05:7301:348f:b0:387:47d9:aa0e with SMTP id 5a478bee46e88-389bc5d9c59mr2607424eec.31.1796819360520;
        Wed, 09 Dec 2026 04:29:20 -0800 (PST)
Received: from localhost ([2401:4900:1c6f:9276:7ac0:1dad:83db:ca84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm8806498eec.2.2026.12.09.04.29.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:29:20 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux@analog.com,
	Marcelo Schmitt <marcelo.schmitt1@gmail.com>,
	Punnay Sharma <punnaysharma805@gmail.com>
Subject: [PATCH v3 1/6] staging: iio: impedance-analyzer: ad5933: fix swapped real and imag data
Date: Wed,  9 Dec 2026 17:58:56 +0530
Message-ID: <20261209122901.168754-2-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209122901.168754-1-punnaysharma805@gmail.com>
References: <20261209122901.168754-1-punnaysharma805@gmail.com>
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

Fix inverted choice between REAL and IMAG when reading channels.
REAL has scan index 0, IMAG scan index 1, but the code assumes they
are the other way around.

Fixes: 32b5eecab0f2 ("staging:iio: Switch the channel masks to bitmaps so as to allow for more channels.")
Cc: stable@vger.kernel.org
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v3: shorter commit message, mostly Jonathan's wording. Code unchanged.
    
    Tested in a virtme-ng VM with i2c-stub. I have no AD5933 hardware, so
    there is no real sweep and no real ADC data here. The stub holds 0x1234
    in REAL_DATA and 0x5678 in IMAG_DATA.
    
    Before: with only real enabled, the sample is 0x5678. With only imag
    enabled, it is 0x1234.
    
    After: only real gives 0x1234, and only imag gives 0x5678. Both enabled
    gives 0x1234 0x5678, before and after.

 drivers/staging/iio/impedance-analyzer/ad5933.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index 51d73c5ab9a1..bd85cb37ca4b 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -624,7 +624,7 @@ static void ad5933_work(struct work_struct *work)
 		int scan_count = bitmap_weight(indio_dev->active_scan_mask,
 					       iio_get_masklength(indio_dev));
 		ret = ad5933_i2c_read(st->client,
-				      test_bit(1, indio_dev->active_scan_mask) ?
+				      test_bit(0, indio_dev->active_scan_mask) ?
 				      AD5933_REG_REAL_DATA : AD5933_REG_IMAG_DATA,
 				      scan_count * 2, (u8 *)buf);
 		if (ret)
-- 
2.56.1

