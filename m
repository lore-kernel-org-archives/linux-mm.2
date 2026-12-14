Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B160606A687
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 14:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmD7v/QQ
Received: by kanga.kvack.org (Postfix)
	id A046D6B05C6; Mon, 14 Dec 2026 09:07:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B4F36B05C7; Mon, 14 Dec 2026 09:07:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8CA796B05C8; Mon, 14 Dec 2026 09:07:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6809B6B05C6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:07:12 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6DFB0160371
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:07:11 +0000 (UTC)
X-FDA: 85542765462.29.3F47772
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	by imf08.hostedemail.com (Postfix) with ESMTP id 54264160026
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:07:09 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="jmD7v/QQ";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of caojunze424@gmail.com designates 209.85.210.179 as permitted sender) smtp.mailfrom=caojunze424@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797257229;
	b=BJ2VvJeCzxk+cFkYWd9rnpaAEKwTtKDq5Kdv1Yzh9OQ//Uj59w9o+y83h4nzKtUJjsCXhS
	Qmv+Wf4Qq2NvcNpGiUnYoy7uVOJijbrvqnw+qNpFMwmA8KrzPcVxq3xTZ3pkYZ1MzOgB6j
	Gg/hUCPpZ6pCIolWbyDxRnV+P9hxpNw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797257229;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hlE0PQBSrKZM4CI5doh4iG5i3J1vfiAWqZ9SsS0jJxM=;
	b=2AqFyvDQZuSbihlXAz7g8lzCEzy7ZsHel2yKhdQ5xDErN8Z1lSk/VN0DWikS8tquyGqNst
	50iqX9A03i3xHRjBWnYgLBx5lMNg6QW80ZiEzWr9YrxLJ94GA0I+xYKn2kWpig0hMB4why
	cbOQ9brZpzP1NS6WrUoW73F6qxI18kU=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="jmD7v/QQ";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of caojunze424@gmail.com designates 209.85.210.179 as permitted sender) smtp.mailfrom=caojunze424@gmail.com
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e12426e874so181048b3a.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:07:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257228; x=1797862028; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hlE0PQBSrKZM4CI5doh4iG5i3J1vfiAWqZ9SsS0jJxM=;
        b=jmD7v/QQ24SoiAUvTrz30ozAyDuanQ3coDN0nWvzA+tM95OyM2e7IFGhbL2cdNVTq2
         jsBg212F20/nhKJhUpF/R0I9Bg3xTLZjwV9BS3wCLsPOp9KMi6Nz8QTkk7Q4cDEzxUJi
         6fcT57mNWdlnZyYp6Uj6Yxx64gkXpa08d9Q4h5Jr2HuslWz95LmhwWZeq8FqbHODPqzn
         GQbs00llTDdkC2YLD8rSdeafs5iR1DasxHg3t7L2+W+3YrVr/2C0IFSIMC9d4DEyCqTS
         ZScmYGufUciHRnmTPwzM8fZ+dMVmT9OzOD9NK7oufZZk6DhfBcHUD3ZgTyUEiyp8nMF9
         uHOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257228; x=1797862028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hlE0PQBSrKZM4CI5doh4iG5i3J1vfiAWqZ9SsS0jJxM=;
        b=dPe8Au3MImv/j2o7DpT8uRONJIg0UfKY3QV5Cdi6Mef9pb+6aYXYmF11I0pu6vbWnV
         9eqzIPO0qK3Qjp5mTBnjtm3S/kbSEm803o4cKhP+1UVdJBcE+7IV0txBwvjJUkbzPYl4
         Pn2ECWCf/2/F6vS4Z9IE6MmiNoMWyJ/OOxg4+I4oSSJbfc6BoJGfqJi0dNeYWdE80hl/
         7+G5n8Kkz7i8h/Z790XzKsVS8wBePP/uwxZuRf5mc1Waz9wKBWO7pMSnWTfj9IpobVMd
         zhmE+noxqTy7aWkgh0vXyuWt8d2cgLNNJINvdeRo5KQnoETpL6V0p+matb1/ayjApZVB
         4EDw==
X-Forwarded-Encrypted: i=1; AL+hErEJSoF/385/Gh0SXzcuJQyxHdIDtx73qf4toutoaOT0/uwlCdkpmgVQw18Vcncck6s10RDPGqBLVQ==@kvack.org
X-Gm-Message-State: AB4q+uEUgUDcUl6x5FHbgSJ7rMQH2z3eRnzUjSnGdGEQh/1BvVSij0QN
	lT6wyIhKmb5MI/+AX5qh+ruMCB1+LAhmwc0dDpRVAK0RwzHJzQYTTEoc
X-Gm-Gg: AZFdTZe979DHL8wbYybO/LyHBVxhoRKHbnrZXRtFu5q4c+o5IaZcJydB9ja6qTTlPNd
	NjCt8ZavoB/Dvm2J4wqz1WtmSeh4oUeIlL58HFoazCEkXY9JefRuBYAgyLl0sfxH7IwIP0cJLWN
	MBx2I6AbtBHqWDfFTCVDCsnxXlOJVyMBlK99Xg6sFEhAlRLDbk07TsHtWeKZovDIebBJtHl9qIC
	7srDF21s7PYlPZvo1438zlVl+aBkNjDytdZGEmqXjOiyaX85rGB5ZeCDVLy1A/behlX4NsC9UZ9
	DVbtIDBK1ojtB9aHD91vVc5W8v/FEobhYQRZHXRFZkIdE1Dn9IV1wWD6dLgRmUD7j2YzFd8WMjb
	ICQFxgjrJa+IJwIAa6FyOWsw5tTHqEgKT6DyYPWfFq+nxFKixOaefH1rGtL5p7DMz0sFRXe1wtH
	L/OxDZUB9O/u8gvdxNtlo8Gwh2sXiLza6hUgsXEIukut1fG0b1cw55ibqh1J8vRsB9L8IVwXYtB
	yZuJhBuckEPoduGekbR587uXKM8f48wJzW2Dkxv1DldXGjicoctzn6prTVewUNl1obwRTtMhBac
	r1EZAIdwiMels+/J77nlIPxmh9vFaGAxiiGyBQY9YgDZN5S1HjuxUTaKxBTO0iNNt2MV9PsSn2j
	wgRUqTfrqd/EeuIEUp9w1FgHdU9DY5T8CP37k9XTXIcXcAXf3n5pqGykUWbUDKjY=
X-Received: by 2002:a17:90b:1fcf:b0:3b7:e55c:187a with SMTP id 98e67ed59e1d1-3b8dcdb783bmr9693666a91.2.1797257227792;
        Mon, 14 Dec 2026 06:07:07 -0800 (PST)
Received: from localhost.localdomain ([123.116.41.212])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5ee3ebsm50387a91.10.2026.12.14.06.07.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 06:07:07 -0800 (PST)
From: Junze Cao <caojunze424@gmail.com>
To: nzzhao.sigma@gmail.com
Cc: akpm@linux-foundation.org,
	axboe@kernel.dk,
	bala.seshasayee@linux.intel.com,
	baohua@kernel.org,
	chengming.zhou@linux.dev,
	chrisl@kernel.org,
	david@kernel.org,
	hannes@cmpxchg.org,
	kanchana.p.sridhar@intel.com,
	kasong@tencent.com,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	minchan@kernel.org,
	nphamcs@gmail.com,
	ryan.roberts@arm.com,
	senozhatsky@chromium.org,
	shakeel.butt@linux.dev,
	surenb@google.com,
	terrelln@fb.com,
	usama.arif@linux.dev,
	wajdi.k.feghali@intel.com,
	yosry@kernel.org,
	zhangbo56@xiaomi.com,
	zhaonanzhe@xiaomi.com,
	zhengtangquan@oppo.com
Subject: Re: [RFC PATCH v6 3/4] zram: backend_zstd: use multi-page size for zstd parameter setup
Date: Mon, 14 Dec 2026 22:06:56 +0800
Message-ID: <20261214140656.40383-1-caojunze424@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212110548.2540976-4-nzzhao.sigma@gmail.com>
References: <20261212110548.2540976-1-nzzhao.sigma@gmail.com> <20261212110548.2540976-4-nzzhao.sigma@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 54264160026
X-Stat-Signature: 9adi3fnwkta3cgwhsfkjgem1cpfq51ec
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797257229-606069
X-HE-Meta: U2FsdGVkX1/7VqvlNUgWJWcETzWwtYe9ftxjOtQ1QmF6lzAIonZOSZuj9B9zAx15gEqQkVL6hS7H32qPGVt1icAt+h96kLQSSA1UMDhqGkYsOs+OKQLqQwYXCHTtwpQ6sHUT4hi8TXCZCfkYmsEatYAwcQuhkO8+sSf7GrptrN2US7lJg46o4AxklBKgCJ7rUgURj8aU4U2g8QLCFjtyZMfdgTM72z45U6EOTTg/NqPgMqC9WH1hglthgcTLjV+FpOd8JWdGAKFkdVcIvhjGywAKwFsJdzeiV8QhFcsISKuhevYPiehocQEYhhQmdHzeCze1I2KhzH/vtODeZ3ZXYmt97gomH4zGAv6mt6sZ3vZDEV8DVeQ2JCM67v2vh/UYjwgDmbhxYA3gvS/qmJp+47OOERMZLG6YGrQ5OoQ2dprVIjowLyYkXXAPNZAGy54ikvsl2+3jVwtjGWfU7jMss/z3pLrfph/8XY2cfQpgyvRAleG3wItm0R45uWzsgL1IWkoyC9ZaIzQbUCpTEjxFKDdRkfSPTdtVYwt7m14cE1rZVUOWvJC6KYdqQEj/i5Wog8yrCWVtyQfYVuaD2KbtNSJzOG/gIcW+qnyksv8hNyocb4iXpZkvMiiqhOUGcmYbO/o05h45/7eI19tDWqOFMF/XXfDCns8PPYnaWbOe74S6Xl5gIVxUKZCZjm1M2De33r2X6+t4fWP4u5pPz5HxxLsQ23RbfU1YVNHDiadQhEZBnNcAN0qxewsClcv0EoN7StvigF+vSaeuj9YTp7D8h4qUlfY6XqYFsFafd0kvvkdYLd1DJZrGMN/wJ0pZf3pFdIpPxd+26pb4cl40kXOchx9gDF8O//0a7jXEAE8loinyrr/BMTl9ztjouAUA3Fh78m+Dc0Kadq0MYP4LV/C/us9fyVQ66YgVJRkYbRPUjdSwiP8VC4ZzLi+sHAPHRUyk5Og7KZBGGZsCIYWXlS6
 8z4tGQ0Z
 OIJXrN9LXvucL0+r6jWhppQNAQNqizo+7EZ2FfxVVXYO9e57jAgTdi7Nhln4v29MBDEZMsAege85WB//oB64X/8TM/s4yHbxxN5fNmjK6MRPOpt7RF2VXs7GIwHPiwHYkAlArpdbDCXub1glK951uE+C38aQR/E6EM+rzV8Ci+YXHMdWjOOFZMweQnc9Iqsm2vAn7N0CRf9Ylyn0DbCQQxp+HKm8b4jXYa73+igoypah5meMj7/FtR5o0cho0HXONJepuHWIsm3CbqpxpK9JiMq11M0bImMliGXhmQ3PL8dlI8ihyDSP5wQ1j9AQjqNC2QEN2JhezRehWTKYYjeVvcqABV44LRwOZgkizm8KmJZQtozOUwpNHZoc7luGJwS33h0w1ZJRYDj0bI6kOKioCOx1i/M2LwpUm/e3DVfiTPKZtn249PVuecbq1Usr4N8D2aILz8W9gtXhvVrYzlNvg6FXzVfLYca40WnadWrB1Vbp+KTmFwZlbhlVKvs6BeZo/a1bcjJCo6m3k/AqPUb1AUck1T3l2u8PdanZ6Ai0nle8I2kKbb2vmhA0LuUbeGXLLroYagKpE2zscu8fd0HXTg2dA2SIvsCSank9gIRoaXmRTZDrqHWBq991PCIlKxN41eJtB3AN4ZaiW9+9++DtmWGxvEgFa7KZnTRC5DfTVoXvg/5aMa35/f1Hx5W5X8zV8aYmVCr0G/s35reG2q+heZ2RRXxs32kORrUCgVv/Or1BvKTN7iAnaUumH7lJSwJAyGIxU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 07:05:47PM +0800, Nanzhe Zhao wrote:
> diff --git a/drivers/block/zram/backend_zstd.c b/drivers/block/zram/backend_zstd.c
> index 824174815ddf..63f133fcb4b3 100644
> --- a/drivers/block/zram/backend_zstd.c
> +++ b/drivers/block/zram/backend_zstd.c
> @@ -73,7 +73,7 @@ static int zstd_setup_params(struct zcomp_params *params)
>  		return -ENOMEM;
>  
>  	params->drv_data = zp;
> -	zp->cprm = zstd_get_params(params->level, PAGE_SIZE);
> +	zp->cprm = zstd_get_params(params->level, ZCOMP_MULTI_PAGES_SIZE);
>  
>  	zp->custom_mem.customAlloc = zstd_custom_alloc;
>  	zp->custom_mem.customFree = zstd_custom_free;
> @@ -81,7 +81,7 @@ static int zstd_setup_params(struct zcomp_params *params)
>  	if (!params->dict || !params->dict_sz)
>  		return 0;
>  
> -	prm = zstd_get_cparams(params->level, PAGE_SIZE,
> +	prm = zstd_get_cparams(params->level, ZCOMP_MULTI_PAGES_SIZE,
>  			       params->dict_sz);
>  	zp->cdict = zstd_create_cdict_byreference(params->dict,
>  						  params->dict_sz,

Hi Nanzhe, Barry, and all,

This is a very interesting piece of work. Nanzhe mentioned it to me a
while ago and pointed out that the current bottleneck is L1D cache
misses, mainly because zstd's match tables at 16 KiB far exceed the
L1D cache capacity. Following this direction, I found that simply
tuning zstd's parameters yields a substantial speedup. Below are my
measurements on Pixel 6 (4-app anonymous memory corpus, 795.29 MiB):

Metric       4K (13/12)      16K (15/14)     16K tuned (13/12)
-----------  --------------  --------------  -----------------------------
Pageout      3.626s (1.00x)  3.039s (1.19x)  2.577s (1.41x, -15.2% vs 16K)
Comp. Ratio  3.967           4.444           4.438 (-0.13%)

With hashLog=13 and chainLog=12, the match tables take only 48 KiB.
Since most platforms where zram is widely deployed have 32-64 KiB
L1D caches, I think this could serve as a general optimization for
16 KiB multi-page compression.

I also noticed that if the kernel sets default level=1 for multi-page
zstd under the same parameter cap (shrinking the single hash table
from 128 KiB to 32 KiB), pageout time drops to 2.385s (1.52x speedup
over 4K), with compression ratio dropping by only 0.062 (4.444 -> 4.382).

Below is a minimal diff in backend_zstd.c capping hashLog/chainLog
and defaulting multi-page zstd to level=1 (while still respecting an
explicitly configured level via algorithm_params):

--- a/drivers/block/zram/backend_zstd.c
+++ b/drivers/block/zram/backend_zstd.c
@@ -10,6 +10,17 @@
 
 #include "backend_zstd.h"
 
+#define ZRAM_ZSTD_MAX_HASH_LOG	13
+#define ZRAM_ZSTD_MAX_CHAIN_LOG	12
+
+static void zstd_cap_cparams(zstd_compression_parameters *cparams)
+{
+	if (cparams->hashLog > ZRAM_ZSTD_MAX_HASH_LOG)
+		cparams->hashLog = ZRAM_ZSTD_MAX_HASH_LOG;
+	if (cparams->chainLog > ZRAM_ZSTD_MAX_CHAIN_LOG)
+		cparams->chainLog = ZRAM_ZSTD_MAX_CHAIN_LOG;
+}
+
 struct zstd_ctx {
 	void *ctx;
 	void *mem;
@@ -61,7 +72,8 @@ static int zstd_setup_params(struct zcomp_params *params)
 	struct zstd_params *zp;
 
 	if (params->level == ZCOMP_PARAM_NOT_SET) {
-		params->level = zstd_default_clevel();
+		params->level = IS_ENABLED(CONFIG_ZRAM_MULTI_PAGES) ?
+				1 : zstd_default_clevel();
 	} else if (params->level < zstd_min_clevel() ||
 		   params->level > zstd_max_clevel()) {
 		pr_err("invalid compression level %d\n", params->level);
@@ -74,6 +86,7 @@ static int zstd_setup_params(struct zcomp_params *params)
 
 	params->drv_data = zp;
 	zp->cprm = zstd_get_params(params->level, ZCOMP_MULTI_PAGES_SIZE);
+	zstd_cap_cparams(&zp->cprm.cParams);
 
 	zp->custom_mem.customAlloc = zstd_custom_alloc;
 	zp->custom_mem.customFree = zstd_custom_free;
@@ -83,6 +96,7 @@ static int zstd_setup_params(struct zcomp_params *params)
 
 	prm = zstd_get_cparams(params->level, ZCOMP_MULTI_PAGES_SIZE,
 			       params->dict_sz);
+	zstd_cap_cparams(&prm);
 	zp->cdict = zstd_create_cdict_byreference(params->dict,
 						  params->dict_sz,
 						  prm,

Would you consider folding this into v7 (either the 13/12 cap alone,
or together with default level=1 for multi-page)?

Best regards,
Junze Cao

