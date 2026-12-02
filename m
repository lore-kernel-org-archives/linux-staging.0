Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249343;
	b=Alhio3qMhaM3xvemswXTebf4cz7CBxISqo16wpM9X7LSVT9GZXjhtaRKo54MxEDTAcDW
	 GHW2q5+tzdWxPxkmJpErbmiz1JCqMGRO0SNaCi+MDk6pkjnGjtnqYV30lCDXPGUQvym51
	 ektKsbOOw+aSN6r8iuGuXTIktrOwQEyYhEaNNnESzNlj1k7kut/2LUYircZNw4E6Gvryl
	 dbp8oSHJzBzARiXdB7TdH10YUkOTCg1hMcJNmcPOTXtmVbvDUnjVrRwEW92CeFknIXZ0X
	 SsOEq1KupNlBeWHwgwf/u/QhBtre83kvMtXGxKj/TbLpMAlL6IfGCMzUVSPPNcTDJwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bJXqcOy14U1kKLB6YZUVJyaOt0NjPjfwbJv2Hd7NCqg=;
	b=lRn4gevoFeU4KDjR6BJ0VqTsloTH/M+QvkUtnDIXruq1hiWxP78M08JvgV98iK8a/siV
	 rec1h+TSjv/w30wMmZpz/qFgD6b4xCmsceYzTaiLFVgDcFh1LD+JQNT6E1HS2CMVddTfr
	 neB8NiQVjAaaT7NXjjvXuccx6SXoWIINdi6ECpvekKoDBykahI/+Cw3rP/bW4DtuCyfxw
	 OXNXN4Ue/h6rjWzXjM7eSrz+7axvUbVBik2IpsE+/t5hGxSUdsrvzw129gUTEZOKm6QLV
	 RRiGfqlWtR0CyK/zQp7vy854spNxK3Sgl05e/iuZB2CLAAezqdxlZSQ+IItBrNyjKng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddkpszny;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B7D606A322
	for <linux-staging@lists.linux.dev>; Wed,  2 Dec 2026 22:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94B7D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddkpszny
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4fb5d96b3so5566337b3.1
        for <linux-staging@lists.linux.dev>; Wed, 02 Dec 2026 14:09:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796249341; x=1796854141; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bJXqcOy14U1kKLB6YZUVJyaOt0NjPjfwbJv2Hd7NCqg=;
        b=ddkpsznyVc2vZIp/d6wJxcrH/kk0tLxMnU4epnD2y6i07GSXVBeG9c9VCKNox341Iu
         UHQuGc3dNDZKla2PNRdL8y6POJkInD3h02ieSVxemdcmkzJwwhu0R5DXdvxmPiTThQ26
         v0SzPclVbDveBCuOSA4ub9HsatJx12o+kx+3NBlWqCRo+VN8IhOm6g5C2EUHeQvWAswO
         mMlSCbhb1I2+l1cLxN+WvWsoqiKftv5W4yazS6IKh765N8Sa1fhO90ShpufebofK5zRY
         BDYF08UNv+T+jT4diUxb5+F5c03EzfS2nmGmjTCl91xZNt+Ds/poP5SYzTqTSqc6fnal
         q50A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796249341; x=1796854141;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bJXqcOy14U1kKLB6YZUVJyaOt0NjPjfwbJv2Hd7NCqg=;
        b=I/5yFu14TdC8OZB/jP+1Em8QNF9tjvQogor1lt9N9m1iMF4FwSk225r3VCvKLJuZXv
         Atz8orBWnWLEDZ/Wk7AlajXmrVuuhBIx4g1ESFql+xo9A7njM2C7/2r2HTNHuPlWwRKE
         ru1HK99wmouiWRyTyRIPR/LUgNl3Z1pAiOLozCPVoSjUn1/qejnutekAmmcLuJlk7NW3
         b7ANBk57IbY2FiN7UNMgRHbVDAfqTe9q/XWvJ1NE5/30vQleo6d2DEDcmyibtEDWKsKV
         nTQIsZVOuNxSlEU2KsIyv4na25IH0Cs+qeaQ6egbXpu7PcJdCSWiJMP0uV7K6urnsO6+
         x2og==
X-Forwarded-Encrypted: i=1; AL+hErEMhlgFBeHt5nMWwFplepeFB2hLfxtqx0plI9lzf9/ylrKutQTx7IA5YM9e36ZM5AaozOqEa567ni5ZuA9T@lists.linux.dev
X-Gm-Message-State: APuU4Z/cqBfqgF0pRu5/UT6xvh8G683Mjc7jhFEK8iDaf6CeuBby2lxQ
	I/W+zmuB9spP85v9LKpIEYLXQaBSViAO4ub9zWN9yPt0KhFpef1Tba0UfOAtx9Tt
X-Gm-Gg: AZFdTZes/XVSTKqtzBSlfu2FxEp2AIB5fnf4fSffpAld+oyDtFfIi7iqoFu52sbUFFO
	WlC1kDsdiuozvtNOF5EzmI8L4+rU/LXqgbXASLXcpwVpncBk/4VeqLsoKUDS85RkIKXgCvC/WY5
	hD2gLsLa/pCPp1f18g1rGMDDD7BeG5YVdOKD8cO8qhogVM3bqP78DkDUy3HDUGXdzv1t5csp+x0
	f3Gm8/f3tbqb6MBX6FLOyhnZA0blGTPRcJS0L0QHHn1zwgIVeX97e5s/tal7L4zyfe1hETqrXxR
	rIbzBIqPOwHPhzp2rpdhWtWKNlwJLaq6qGZ/VJmBOe6GomRzOPoIXD1T+l15KIGV0cCgVCeaj3k
	YkTxHCUvbLUWN0x8hxCh3LeQJqXexuPoXeBsdZ7tJRia9lQXxmEardD/7T8yR0ve3woXONJVGn1
	mnapdoAsnccqjX3RE3J28z56x6CI9qJXSTmTDTqhgnkb7UEO+y8Br4x9WsI0BIH8lpCUrpqhXnk
	ghVha2QYRI9/j91dqAuw36JIanhE2C5jNomjU/lANVHHcOBAYv4R+PJTS1q+/cMrwEWk1EabDLM
	vwoTFS/atCP4zmD9V6fvumv+m4RHk3y9dzhPHUj8cuzAeQvEysG+UXNrB0HUyB0ArTReO6x0YTO
	sVGdmHgP21ojqSWRvMgq6mfSUpMWIS2ftHdwAXsPzoyGkA04=
X-Received: by 2002:a05:690c:c4f9:b0:8b1:533a:e19 with SMTP id 00721157ae682-8b5f636af91mr874687b3.35.1796249341409;
        Wed, 02 Dec 2026 14:09:01 -0800 (PST)
Received: from DESKTOP-CCCBR7P.localdomain (99-107-70-189.lightspeed.miamfl.sbcglobal.net. [99.107.70.189])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b520c5b6f7sm164826497b3.9.2026.12.02.14.09.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:09:01 -0800 (PST)
From: Liam Georgiou <epikman20@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Liam Georgiou <epikman20@gmail.com>
Subject: [PATCH] media: atomisp: Removed unused custom V4L2 control IDs
Date: Wed,  2 Dec 2026 17:08:48 -0500
Message-ID: <20261202220848.76736-1-epikman20@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Removed IDs:

  V4L2_CID_ENABLE_VFPP
  V4L2_CID_ATOMISP_CONTINUOUS_MODE
  V4L2_CID_START_ZSL_CAPTURE
  V4L2_CID_EXPOSURE_ZONE_NUM
  V4L2_CID_ATOMISP_SELECT_ISP_VERSION

This works towards the "Remove/disable custom v412-ctrls" TODO Items
"
* Remove/disable custom v4l2-ctrls
"

Nothing was using the IDs so I removed them.
So they are currently missing
if it is perferred I can come back and re-add
them and just comment them out.

Signed-off-by: Liam Georgiou <epikman20@gmail.com>

Date:      Wed Dec 2 16:47:12 2026 -0500
---
 drivers/staging/media/atomisp/include/linux/atomisp.h | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/staging/media/atomisp/include/linux/atomisp.h b/drivers/staging/media/atomisp/include/linux/atomisp.h
index 7d7f57c2d..18a0c9684 100644
--- a/drivers/staging/media/atomisp/include/linux/atomisp.h
+++ b/drivers/staging/media/atomisp/include/linux/atomisp.h
@@ -855,8 +855,6 @@ enum atomisp_burst_capture_options {
 #define ATOMISP_RUN_MODE_MIN			1
 #define ATOMISP_RUN_MODE_MAX			3
 
-#define V4L2_CID_ENABLE_VFPP			(V4L2_CID_CAMERA_LASTP1 + 21)
-#define V4L2_CID_ATOMISP_CONTINUOUS_MODE	(V4L2_CID_CAMERA_LASTP1 + 22)
 #define V4L2_CID_ATOMISP_CONTINUOUS_RAW_BUFFER_SIZE \
 						(V4L2_CID_CAMERA_LASTP1 + 23)
 #define V4L2_CID_ATOMISP_CONTINUOUS_VIEWFINDER \
@@ -867,16 +865,12 @@ enum atomisp_burst_capture_options {
 #define ATOMISP_VFPP_DISABLE_SCALER		1
 #define ATOMISP_VFPP_DISABLE_LOWLAT		2
 
-#define V4L2_CID_START_ZSL_CAPTURE	(V4L2_CID_CAMERA_LASTP1 + 28)
 /* Lock and unlock raw buffer */
 #define V4L2_CID_ENABLE_RAW_BUFFER_LOCK (V4L2_CID_CAMERA_LASTP1 + 29)
 
-#define V4L2_CID_EXPOSURE_ZONE_NUM	(V4L2_CID_CAMERA_LASTP1 + 31)
 /* Disable digital zoom */
 #define V4L2_CID_DISABLE_DZ		(V4L2_CID_CAMERA_LASTP1 + 32)
 
-#define V4L2_CID_ATOMISP_SELECT_ISP_VERSION	(V4L2_CID_CAMERA_LASTP1 + 38)
-
 #define V4L2_BUF_FLAG_BUFFER_INVALID       0x0400
 #define V4L2_BUF_FLAG_BUFFER_VALID         0x0800
 
-- 
2.53.0

