Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233268;
	b=kuu31r9I/laGN5aw2rwu2+kuwJqFH6/qZNhLc8z4P5uSviodsiZngvgKViz+4MWv3Lfi
	 37mw1YqCriWnK7xWjh/2cCLLksrWH2dcsPt7CoxV8V71ZYqBwM6LXpRZVmUbiiHK6r3Jp
	 zmOkHM3hcNTmSFaWp/r6flrGNIJtURRtppX4743FxDmm6HW2K8Fakdg7jT8BEoV2iLgI5
	 Z4zLE3bcxMdITas7Sw7LN57bLULl9uXpSYwQ6eAy0UNOyDTRdh8oPIMavJ+WOV0435eVc
	 Rc96JGraskAthzpjI4S5xZA7AP0A15lKI2iZB3JMTiPYqNtQ4ehk19iz4kS3U4ww2AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=07Q+y+Cy68s5KUr2gO/ZlOsbo2PFfXqL4qEPSYXAbbQ=;
	b=H44RpdLTvGtrt6xd2+C6V9ZDRzGU2LeWKMF83uBkrPIi1zu1jyM4MrLAAZQ+YxAZGw5m
	 OI9ouEXyFLq1OocP2LmjkJbmky3HTlQjAoWS6togxklrkKlsTICbgA7f0J2p9w8BAG8NQ
	 fhNDwleBS5sKL36S3m7A0uAuFeoK1YdMTEgNi7WyK+05GTwnZ7W1aIVTh8XByMhahy7Jw
	 Y6iCRwBBZAmH0z8IWJ9OY52xFiBYN53eJqF30+Wfu5TznsGqZQsT3QgHMpsAbqrJDzSTC
	 EHRYxJZcO6r/duyw3FoamhvwU43S0x3/6lc9uSbBAR0FYZibDTbmq4ZqG6Fu3vob6yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s/yErNDb";
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 734AB606A327
	for <linux-staging@lists.linux.dev>; Wed,  2 Dec 2026 17:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 734AB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/yErNDb
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b589050416so6903182c88.0
        for <linux-staging@lists.linux.dev>; Wed, 02 Dec 2026 09:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796233267; x=1796838067; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=07Q+y+Cy68s5KUr2gO/ZlOsbo2PFfXqL4qEPSYXAbbQ=;
        b=s/yErNDbcNPI1Ymn8f61U21ODVAyOqu5aFKjhKlpa/7Z7sbBPldyQa2db3cahGdI5W
         WNUoR0u/aWwZMlBSfQhjrrRH9TevjGJkCn8f2l7c3FCTsSUPho2icd78vcVOHV+regTA
         sGAq9DNVuxizCwyVyroG+HouKu1lxDUeAjmDgawKj8+65qCNviZwnuIPkHeRwsIb6B31
         8QjsOnUN7LqbQLX2FlFMpqFjlz8sFE5m3uwf3CSFrpzxweMDIs+hxlGCBIOcd168PhKl
         YzTLequOmxc9ZBQzfvq150IUMKg02ExHnJRAv/At3ZptVWdjGfw4595fUrFA2vfqJ0mV
         0D4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233267; x=1796838067;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=07Q+y+Cy68s5KUr2gO/ZlOsbo2PFfXqL4qEPSYXAbbQ=;
        b=gzEKnRX2eT7aErWOt712h3GiUNzAgEy3xeoDyhSUaMT0AoK0lmVmrdjVAkr9cVU6YQ
         sdSO14T/oxmckBO3CnBV8vjNp2ybv1WuDouktpzKsbn1m+nxu5FKt9yz6R+RT3ZJV1fS
         LEjp2kMku3YfDe4yRMbqVlBACN9dxB14ou2yvoNVlkDln1bTQmrSWhx+YFeVnDweWHan
         uCci/uEZ63Yr+Zr8a0cSsqI54XtQdId6pVoF5CTeT7c/UzMZPUqJ3gdDksx/QX7AWhCs
         SCRjYXgyVCmor1smc8aUnGMD/y+s0Z52WtU7TxX02T7PIXJMexcaYVDedl625Ut77Rvp
         TXWg==
X-Forwarded-Encrypted: i=1; AL+hErESEJksiZ2HfCm5knY+NDDSV5rsdZgTXyoFG39fe77VpcAAAyOPZn+vYXDSAAGb1h0ZdMI9rDf6nmCZF/5i@lists.linux.dev
X-Gm-Message-State: APuU4Z/wjVWXoqEKXUHa00yY0oZsRVff9P6TsY5YSqXRttCKHPO+JQb3
	qhcouinex+ol3mqyRzQ9DN1utoH61BsiVnjedfWxo1X9aQNAjxaBkzU/
X-Gm-Gg: AZFdTZf1FwPbF5O2p9JSSNJVm3AQaoncxGPiz66/RWtxffp8Hp71C9OL+I20XGRUG0E
	Q+Vf5nrO7kOkXdVc0EVx8tvbq6/4st+6ybNm8InPnS5WSMxf0FTN4YZgALtQVadEA+bTX6d7gzF
	q1smcyeM9f8FHMtzpeYl2//F/fje5wVgl3wP4FnW8FV1T3/AiNIFh3yVM6HXnGIaRA8ytlBXA9m
	cKLd+D5EAuoeYsgfy+VqMS002izl/WITTUKRXqpaYvdCjCNmC8GG4wTVnbvoOc6rqJhLiwWvUAc
	pjBLl2M4Rkx2OKVIKd7Lnzdjl1+9w+uhbdgr6Gz8n8/N3/NHIGiJpiXrL4BpgIYdt8dOSLwO+qx
	OE1+KNu9vHYx3V1LmRmJfBBonrgfdhWv8+FoGBvProvftCVQ/KtJacMXVSWekuAOX8GMXee0DRz
	WEmThms1yrHyhZoVrA8JtlIcFTjeD/mTR+dv3Quk3FESQpACLoZMLcktMyP8NMtp5KgLnCzGzho
	rkG7oWlRIAnUs8nLQbFGU2bM8dvimQOy2NX27jpp10XMGa2buo8OvtHexLxl5d5GNUBLOmUcy5e
	GswqaJh1Bmy5YAO00z5lEs51RfiDLt+vkyDewkPS7je1qG1leA==
X-Received: by 2002:a05:7022:3c14:b0:16f:c9db:c5af with SMTP id a92af1059eb24-1b5568a16c2mr34010229c88.11.1796233267230;
        Wed, 02 Dec 2026 09:41:07 -0800 (PST)
Received: from avisirs-lap ([2a09:bac5:3af9:a8c::10d:37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55ff0e4e6sm86478413c88.11.2026.12.02.09.41.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:41:06 -0800 (PST)
From: Atulya Vats <coffeeisworking2409@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Atulya Vats <coffeeisworking2409@gmail.com>
Subject: [PATCH] staging: media: atomisp: replace leading spaces with tabs
Date: Wed,  2 Dec 2026 23:10:38 +0530
Message-ID: <20261202174038.33789-1-coffeeisworking2409@gmail.com>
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

Replace leading spaces with tabs in function parameter lists in
atomisp_cmd.c to fix checkpatch.pl warnings.

Signed-off-by: Atulya Vats <coffeeisworking2409@gmail.com>
---
 drivers/staging/media/atomisp/pci/atomisp_cmd.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/staging/media/atomisp/pci/atomisp_cmd.c b/drivers/staging/media/atomisp/pci/atomisp_cmd.c
index e66a7d1c7..525694646 100644
--- a/drivers/staging/media/atomisp/pci/atomisp_cmd.c
+++ b/drivers/staging/media/atomisp/pci/atomisp_cmd.c
@@ -1884,8 +1884,8 @@ int atomisp_calculate_real_zoom_region(struct atomisp_sub_device *asd,
  * Function to check the zoom region whether is effective
  */
 static bool atomisp_check_zoom_region(
-    struct atomisp_sub_device *asd,
-    struct ia_css_dz_config *dz_config)
+	struct atomisp_sub_device *asd,
+	struct ia_css_dz_config *dz_config)
 {
 	struct atomisp_resolution  config;
 	bool flag = false;
@@ -1919,8 +1919,8 @@ static bool atomisp_check_zoom_region(
 }
 
 void atomisp_apply_css_parameters(
-    struct atomisp_sub_device *asd,
-    struct atomisp_css_params *css_param)
+	struct atomisp_sub_device *asd,
+	struct atomisp_css_params *css_param)
 {
 	if (css_param->update_flag.wb_config)
 		asd->params.config.wb_config = &css_param->wb_config;
@@ -3900,9 +3900,9 @@ enum mipi_port_id atomisp_port_to_mipi_port(struct atomisp_device *isp,
 }
 
 static inline int atomisp_set_sensor_mipi_to_isp(
-    struct atomisp_sub_device *asd,
-    enum atomisp_input_stream_id stream_id,
-    struct camera_mipi_info *mipi_info)
+	struct atomisp_sub_device *asd,
+	enum atomisp_input_stream_id stream_id,
+	struct camera_mipi_info *mipi_info)
 {
 	struct v4l2_control ctrl;
 	struct atomisp_device *isp = asd->isp;
-- 
2.56.1

