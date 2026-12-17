Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524074;
	b=KYhtbp0GyHVuMOVv7vvkLpm/xM6JfujqIwNGIMO3Iq2Bydj0GO5vYmaOw2AqndZS5Pon
	 G5LfqSlRe967r0IaoEbnqf9gbEKGeQ5el/+lvsA0DuPGl1BTEZlNwfZCjUPng2gRHxUtn
	 vF6uBRzkLHIcNbYhDKn7VfjCMGltQShCVNcqOLXpqA1+2Ni5vH6ZsNUlEUoTO5hOcApuK
	 jq2COAsSa2elMx9NZbZ218AX3MRYuieY8iSmRsqx9c0FLAS3nS3R+WZk0i1GhGVnjXYhp
	 /lSDg+U8sMGtfiToByPXXJyMo9NIW31lz860oP2f6ureualObUueM6+tFz8BJPHrH5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524074;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type;
	bh=vjpjiqeF3HOAdg6e+XQKgTaDG86YH9+8pvvE88+urzY=;
	b=Trtspzf9kd9lHzIq9rosWacQ2ROb0VfhhN9a5uohMOeNv7wrvG0w8wjpTFDzYqoNxE31
	 OukWPMKG0Kze1EUpmeSOTaOWamb+dRHhsf0834s7jhNAUsNQ3qXvOZ/N53hBvFl0SG6ur
	 QCS7z8wsJWWjsKToFdL1l+ujK9PUHh+xoXWH4n9eB87TQqiW4C3ytK0X2+eQb7o7rsPsN
	 +DUM6U01iuttthl3rAbcTXKRgmBtrNxiw8GXnozKgk1TyqUdBLXVOI5GzsvT9/oGnVfCa
	 2EFONRfItQJnrycyV2qqMsvy7hYjpz3at0cvGMAXuCvotCxnIzIWk3Ac+HPHtAknj/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gzffKJ2u;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25548606A31D
	for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 16:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25548606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gzffKJ2u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797524073;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=vjpjiqeF3HOAdg6e+XQKgTaDG86YH9+8pvvE88+urzY=;
	b=gzffKJ2uXVWD9WuLgHveZU0apobNIToNv8x2d7pvYI0GkZ6dZkO1lK7y2EbIWQ/w8dDf4C
	t6YIhjTDS+9BNpgT34/CCvwhVqCNwBMpFe7dWAY3ttS4aUfrxM+dGGPFKoDsIMv9NkI8h8
	nbL/mrLpsJEUtXoEXT9Lo4PYstnbtiA=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-10-u9hCllBgMmmnT8nrI5eJOQ-1; Thu,
 17 Dec 2026 16:14:28 +0000
X-MC-Unique: u9hCllBgMmmnT8nrI5eJOQ-1
X-Mimecast-MFC-AGG-ID: u9hCllBgMmmnT8nrI5eJOQ_1797524067
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 619C819560B2;
	Thu, 17 Dec 2026 16:14:26 +0000 (UTC)
Received: from aypatel-thinkpadp1gen8.rht.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id C57D91956086;
	Thu, 17 Dec 2026 16:14:24 +0000 (UTC)
From: Ayushi Patel <aypatel@redhat.com>
To: Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Tomasz Unger <tomasz.unger@yahoo.pl>,
	Nam Cao <namcao@linutronix.de>,
	dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Eddie Kovsky <ekovsky@redhat.com>
Subject: [PATCH] staging: fbtft: align continuation line with open parenthesis
Date: Thu, 17 Dec 2026 11:14:16 -0500
Message-ID: <20261217161416.4085215-1-aypatel@redhat.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: XZvF_YFUBKhe4xS1rTpjNmrbx7cajrxN8zUXeMMLDog_1797524067
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Silence the checkpatch warning:

	CHECK: Alignment should match open parenthesis

Signed-off-by: Ayushi Patel <aypatel@redhat.com>
---
 drivers/staging/fbtft/fb_tinylcd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/fbtft/fb_tinylcd.c b/drivers/staging/fbtft/fb_tinylcd.c
index afa8f1c740c5..d58b1247262b 100644
--- a/drivers/staging/fbtft/fb_tinylcd.c
+++ b/drivers/staging/fbtft/fb_tinylcd.c
@@ -38,7 +38,7 @@ static int init_display(struct fbtft_par *par)
 	write_reg(par, 0xE5, 0x00);
 	write_reg(par, 0xF0, 0x36, 0xA5, 0x53);
 	write_reg(par, 0xE0, 0x00, 0x35, 0x33, 0x00, 0x00, 0x00,
-		       0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
+		  0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
 	write_reg(par, MIPI_DCS_SET_PIXEL_FORMAT, 0x55);
 	write_reg(par, MIPI_DCS_EXIT_SLEEP_MODE);
 	fsleep(250);
-- 
2.55.0

