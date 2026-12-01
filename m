Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E65EE606A338
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kHfiqoBd
Received: by kanga.kvack.org (Postfix)
	id 9A3CF6B05BB; Tue,  1 Dec 2026 04:07:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 97BBC6B05BC; Tue,  1 Dec 2026 04:07:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 892446B05BD; Tue,  1 Dec 2026 04:07:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5F6F46B05BB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:07:21 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id BB2A6C0DF9
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:07:20 +0000 (UTC)
X-FDA: 85494835440.17.8CB2F9F
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	by imf15.hostedemail.com (Postfix) with ESMTP id D9F46A0012
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:07:18 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=kHfiqoBd;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf15.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.216.54 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796116039;
	b=Qca233ROWCeG9pc8gedjeglixAZYEL2wiXa+lq8lvsC/r8mRNZ8qoJ45vuYliG1EItseb1
	5gOERukR+77/9WIVddHg64RlkO+FDeHonV7Jjqn0izLSL8haUdi84u2EKlWjHmW298yJyS
	5+R8YSTrp0XJeN3+jdNVvjpzh9GVwHU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796116039;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zUxYcqv7fMM98JHKxsZdpe9x6fezVvP135kFeASS5Oo=;
	b=apL30tM5IKW5uZVSfZlcjbVqMBCbW0mcTfik+65HMJksswGtGzBbpS1s0FY/Vftb1Lkcn3
	nUY3IHo1AkJHJaw+dWfESzcaVFIBsPORncXBOoj79ZkQzxsoofmcdD9xF1TRSWidW1m/CQ
	OtoUkLYryN2gyc2u7EcLzR3sPJs06pE=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=kHfiqoBd;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf15.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.216.54 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so3402629a91.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 01:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796116038; x=1796720838; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zUxYcqv7fMM98JHKxsZdpe9x6fezVvP135kFeASS5Oo=;
        b=kHfiqoBdCc1CgWvWGH0lYNmn0l3FTdTcZOfT/bJrvgmwZsg6TgeICIzcaIrA0y1PaT
         FllML59wo667m48RiHXUSx52dFnHGfF8U4RAdtVCuFSCKcWtCUj3FoFoZYN2DivqH0c4
         0x/OutZ9u9QspiNLMCqeJGIoAK6FKpC+Qd/bg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116038; x=1796720838;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zUxYcqv7fMM98JHKxsZdpe9x6fezVvP135kFeASS5Oo=;
        b=GwHGJD4zjKtqwkTiE3aslp9A02XvMAZE1UbDrQaQWgAmmjaQzAvnXJxGngBp7/1R5F
         qOgdupF9YmIMlPOhxL+1AI9+eSJzSlXLSrcY7eFFrYM009MYmnhfWRTfkRZfxytZxwm3
         /4ydiBo6sQtHu5P7viIonQkHLI7GcPhLyfBRci5Bjp6J+9/czKSsQllS3XEPtnepgw53
         /MuJ+38YzVY8KcvzYi/wLYp6UpYXtXKA8A/wsfBF8ewe2L/ZJtVBher3kA0sDKeK1VR8
         95+y3QgnreqQI1NWCuFLZlRLnDxUYaGNS6VclyM8+LK9/1nwNGAm1dQwQX6bOMa2qxa7
         hG+g==
X-Forwarded-Encrypted: i=1; AL+hErGdXe5GFRjgJ+rUFJuQSjj95+ipQfpNPcgXWR4xhxPi/JnkCL4I/CCspDM2muwfEVjKigwwheU4aA==@kvack.org
X-Gm-Message-State: APuU4Z9eZpTMOG46/RZ+nS4dDAcqIri3SNY2cuVBP7k7zYyTx6lNaEBD
	LC86Uo467BNqU13Kpebl36V07qBdpHGv4EMKaO+PPZLE20fP3bPwXrKIqwi8JFlSkQ==
X-Gm-Gg: AZFdTZc/ONfAszi6XVz6b6cP7+ZHSxGG0aC7aaxkC74riCyxPkUlH0Q0vQR9GtshAub
	+apOqjm7Shi8WPfR2ppYDw1OFUMeDq1G8NexTpeTESZjrNDmg5RpJWEQS30ijhnRt5/dtaYsR4h
	44EuHWtHNHUoAy8ig3VFK81r5NfOHJAaKP/hN57iju4RC83zi2AaW0Uk3/q5FCG7k+7+K9+RNHv
	T2gWaWo+XuelzJd3qeLOy3NSL2yDH1syyfrRJVWnXEGXtzjn78X0RX4PnFIs7/4pVfPLPhjQMhp
	OEwuXQSuQBD75N47jcqdRlVUR98LpiDntGOkvhxVexCieVUz9TEe3TwidH1sv9qHpZAa7mAd5mr
	G0CXQCzV+ICE1sc4rXgGUUPOcM+vXj2cfK3uazD2qmDtWY8QWBBH98cvLE2KWfeC4LcsboXcCZ2
	QFbA+Ujj0wa67fWulOCnf+q9iTV+JY3TIGJNmwWeRXkuFU0O3A4+3DoITnbLZrew/AFZA1nWr1b
	uwetvUmyYvUv20xtyN8nMcpN4VoapW596FoN4s6KV3vuEgG0YMciy5egWcag7ZcpPkCR47IArgv
	CEFQGPYJg1zUYzzuvJ1cMtub+9a6D/LvtR7w2bbY3UGGQBx2hLeoVvjnXGPba33GZqwfW349Dx0
	CKgSx+8Qq+ohGddpUTbUVgqs0PDGIrFOWpF9O1Pf7
X-Received: by 2002:a17:90b:2c87:b0:3ab:f2a9:cacd with SMTP id 98e67ed59e1d1-3b41c94df73mr38017149a91.49.1796116037735;
        Tue, 01 Dec 2026 01:07:17 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b627:1570:b7a8:70e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58688302a91.3.2026.12.01.01.07.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:17 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH 2/7] zram: validate level before allocation in zstd_setup_params()
Date: Tue,  1 Dec 2026 18:06:35 +0900
Message-ID: <20261201090703.1040645-3-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261201090703.1040645-1-senozhatsky@chromium.org>
References: <20261201090703.1040645-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: D9F46A0012
X-Stat-Signature: f956xtxbtz7n6p8rxgfbrqgg8e15yiod
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796116038-812131
X-HE-Meta: U2FsdGVkX18KLyMKjffKD7r21326qCXg+HRn8q+oTuNpe1u83NtAMNUM4uo4dLS6wRXPCNaVwlSFWQWQirGM3sYlRAX4KiKz8zrYY85RvYr9K5n7/AWNXrBCUGz8E2foRcdMxLjxUvOz3wJjGgzrrde4Sz+UC+Gz+KH8jROtsZtS7P/F+q0B0GwCIU7bejuzIalqmrRb3P6AlQz0Of52Ifr6kbe12sxZsuqBQB1gverxnNgTDc7qNujz4K8wqgyT68IVXfAsRPeiHkDb7kvexlV14zjeI0bMWyZj4DVe+Hk+gKpjTklzq/Cos2/Pe0L573PdQpulxkoupzbdqNdGEDXHw3lYTl8xhgIiNW5bqWyS0caDUYSbW0Av0ofq5+CWF/uVRq87otIfpFPeZd1B56mMMIvaMhCzNm1MU/yiDX0UyuZBd7nXQQgIv7c8ZASJIKq1etFwOV9HAVhaylMlzvboUMapUFSnOb9OcNJAGDoMLjQM5yWh8vsYEYAbBYGzykLXBrg9omKUcW1By4V+xDZ/ZepVTYQJ7seqMr08jctTYC++e/Ne4CuYPCKM6+17dKfwD3sDH0GIlzEAz6qkbn9/azl02xy8khYRn8UE5AjTgbwie4/AIji0ktzk41fb3Tp0rXttxtE0uN2qHgVcMsAG4gtQWds1oGqiOW7z6PTN2VmDlV7OFKPxWGlRws8ab2x/R/cMQZ++INrKJtQ2/RWoTnaVfxF7Ztah7plDEM7p7V0n3jGpGGFzZ1pcuY8viaGAdLYqQB6PkAlqIHaqqKo9rBXUbUvnnOrTj7sGnNZm2OeCsgxGE7TM1UdO4JnKm+StsHAKgti8IemioibX9LPLn1r0EgEyXMKJOH/NP8K+l9Bulw2metiNCK9DNq+M3I+Z4+WrkDr1IK8haPYJhKt4+JfN1vosPTqocIN+9EFFzr40UOCpIrtoUpQDmtGJvi8/i2apM80hSoQOkRx
 TH5D4Sh7
 57hpxVr7nc5W5zU5UV6fkrNLX3W6rzx3ByMV9ggR5MzGW4UKBbHqq4FchegSpy8ti2nFGXuIwpfUSC+Akdh+BE8jGIdx6WtZhUlKLeJTk1PV3sUlAAe9ht+FGpwEXmNUCJmM6Ytj7IUWArFsOUYOsyG+62SYOxiCZBsVllTzMm4zyy0lrzwDyJpBZWbVWt1ldQM89tkwSckJ2u0xifRkRpkL7qdkd5XwaLiHZlYRZ/MGIzFX9JwK9yb0/8+3K0fa0Wpjb+1GusXXyvE4m4ZUgv+d33dolbnVXvfZFHYDM++Nm+0aGV0yLjHRwVfXX13CNiUbD18+plkgwkIPjsDfTDt50XJ8z8fPrkroLdMbZaHX4nPRhWtz0UXN3hr95tZ9rzU9NpWTAg6GYZGIlZKk6wbYnNXSLcEyA88VyRndnFCDqnb4jxqOeaRY3UOsJ+iKvNg/3H3S2kJcVV1+H5x7JWLrxVuTK1+t7hBfLF6Zh7feJV1PmkgbOXq3W4g65MH1J8w9FxGbe6lmI931EsWid6nfh3oAMQotjLphx+uwFDMGMUy6bvc13LLgwc6Az1uEX2ysP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

zstd_setup_params() currently allocates ->drv_data before checking
params->level.  Validate params->level before allocating zstd_params
and compute zstd_get_cparams() only when a dictionary is present,
so that we can drop the error label.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/backend_zstd.c | 24 ++++++++++--------------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/drivers/block/zram/backend_zstd.c b/drivers/block/zram/backend_zstd.c
index d55615f34300..824174815ddf 100644
--- a/drivers/block/zram/backend_zstd.c
+++ b/drivers/block/zram/backend_zstd.c
@@ -60,47 +60,43 @@ static int zstd_setup_params(struct zcomp_params *params)
 	zstd_compression_parameters prm;
 	struct zstd_params *zp;
 
-	zp = kzalloc_obj(*zp);
-	if (!zp)
-		return -ENOMEM;
-
-	params->drv_data = zp;
 	if (params->level == ZCOMP_PARAM_NOT_SET) {
 		params->level = zstd_default_clevel();
 	} else if (params->level < zstd_min_clevel() ||
 		   params->level > zstd_max_clevel()) {
 		pr_err("invalid compression level %d\n", params->level);
-		goto error;
+		return -EINVAL;
 	}
 
+	zp = kzalloc_obj(*zp);
+	if (!zp)
+		return -ENOMEM;
+
+	params->drv_data = zp;
 	zp->cprm = zstd_get_params(params->level, PAGE_SIZE);
 
 	zp->custom_mem.customAlloc = zstd_custom_alloc;
 	zp->custom_mem.customFree = zstd_custom_free;
 
-	prm = zstd_get_cparams(params->level, PAGE_SIZE,
-			       params->dict_sz);
-
 	if (!params->dict || !params->dict_sz)
 		return 0;
 
+	prm = zstd_get_cparams(params->level, PAGE_SIZE,
+			       params->dict_sz);
 	zp->cdict = zstd_create_cdict_byreference(params->dict,
 						  params->dict_sz,
 						  prm,
 						  zp->custom_mem);
 	if (!zp->cdict)
-		goto error;
+		return -EINVAL;
 
 	zp->ddict = zstd_create_ddict_byreference(params->dict,
 						  params->dict_sz,
 						  zp->custom_mem);
 	if (!zp->ddict)
-		goto error;
+		return -EINVAL;
 
 	return 0;
-
-error:
-	return -EINVAL;
 }
 
 static void zstd_destroy_cctx(struct zcomp_ctx *ctx)
-- 
2.56.1.839.g22a8290db9-goog


