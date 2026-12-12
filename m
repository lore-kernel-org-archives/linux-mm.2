Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ACFBF606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:06:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ovm+CMEC
Received: by kanga.kvack.org (Postfix)
	id A04BB6B05B5; Sat, 12 Dec 2026 06:06:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B6E76B05B6; Sat, 12 Dec 2026 06:06:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8A4176B05B7; Sat, 12 Dec 2026 06:06:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4E2A66B05B5
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:06:18 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4DB6340A57
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:06:17 +0000 (UTC)
X-FDA: 85535051994.17.520AC48
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	by imf07.hostedemail.com (Postfix) with ESMTP id 791D540010
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:06:15 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ovm+CMEC;
	spf=pass (imf07.hostedemail.com: domain of nzzhao.sigma@gmail.com designates 74.125.227.130 as permitted sender) smtp.mailfrom=nzzhao.sigma@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797073575;
	b=kaVrZifRIt+Xs+ZUHL7f0HVEVEVEKRL2wvyiwk5fJlkS/Ey1LGNbjTX9oOjwmGyZAifZpV
	mjsdjKCYLTy4OLrKNqsVuBU1aSZ41zhwca0C9XyDQHE2KqwAuoG00CG9nZ2grBHG8UGGZT
	u+OQElfWFKRhyGlaMekfseCeqNbeAv8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797073575;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KV8Ek9nLMYO0aNIIqA1vUz7zCtf6Q8tONGAECKpRB4U=;
	b=DdwHN7ByElv8Pg3FMvj/+0Tl03HAMUZ1QMpSBAgil4iInYzfbx4rVYmJ5dvyz2KSrX//Di
	qglPbGWGNeesBdBc0H2dOYm4MjKxDw/l2QQGRMLRD+lXJ/JTdS4JMJV33JAWtaYmL0mctP
	Uzv4gCQZx5lI/GivNSGYzAlTJiuaj6o=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ovm+CMEC;
	spf=pass (imf07.hostedemail.com: domain of nzzhao.sigma@gmail.com designates 74.125.227.130 as permitted sender) smtp.mailfrom=nzzhao.sigma@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b542ebfbf1so564970a91.0
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 03:06:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073574; x=1797678374; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KV8Ek9nLMYO0aNIIqA1vUz7zCtf6Q8tONGAECKpRB4U=;
        b=ovm+CMECLiHg/z2BdT1bu8vlbybRxi8+CfDbKMQ9MFdQAHz2EpwXvGD70agHVlkD5X
         cJCR5IFiG0hxOW2nH7IEXdqwEMzaIGta23dvHsrVsrHhPhMGcCQgnXEvLZ6GWNg5PX1x
         qWLbYAxBoGfHTPJkFqy2aVJELWFrfOgDAK6Z4Zl9FuHhFdH0OqX1Z38GCdYTLxpS2MUj
         fQtSj2EkII3sv+/tmEoMsnNPwRNLghBw3O1EvdPbVyJF93UZZJIRxjBfC0Fhgoka2Svc
         49lKmAMpBbOG/kyudzJsgUOtrlkoogp+WADJnvzRdUxL0suZMc+BmeRY4SCp84Aip++G
         SJiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073574; x=1797678374;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KV8Ek9nLMYO0aNIIqA1vUz7zCtf6Q8tONGAECKpRB4U=;
        b=TC/KzFSkKE4bvfS9NzJZKyfiyTFWmA7maMwvIWHxOkIFMjDs5N49DbONgnnHRr7Yqk
         RZGuZ00Luy0L9Ec0Yt88B18Ri3675ucNhCvz2kqhoKpuWYjBKD5A/Vir4gQaFyAjgsqG
         +WewGjVI4BpZ6CvoYx4CbmwIO3UmJCbDijWp/57ePzrHxByeN+eOd5TOyxy+GS4bpW7K
         xX08ES3FGYEJAdX4Mx7TH/9baf6BorbKM5JeiRIQm9SSjoZFCNpx+SZGkDDLJFLKhPtt
         V1Z9IxNg+wWS2JcnJiE3Svs258WgjWOySh0FYm1PXeOqz8MXhYzBm40bwsOiWsC8foCp
         N3hw==
X-Forwarded-Encrypted: i=1; AL+hErFofOrU69A11TbW31xeSwBsLDpB35gNsECZbYhO03nWZvhtabU4LmD+Ad6/i16nLCLWQoe0P6lJdQ==@kvack.org
X-Gm-Message-State: AB4q+uHClxh4aOfJcMW6n7pCNMpnSNC4iKLmosEhmvM0f5Ok5QZ2lslK
	FYuSLH5ehU2bOfDmEzrEvy0JhTqvXoE6Q3H6TxGj+39hd4I9mo5zZPSA
X-Gm-Gg: AZFdTZecxWlEa2Y9e6JDMTvIqZA2zmcOsyVamsvwHQjdgMrlgjAuTfS+DmM8VS1QPSn
	qW9EZK06fOfqL1VAq5FVKwCr/rmhIuXSIiJ8s3Ehuq3RbVNfiUdstnI4gKh1E4ldvWlre10AX1P
	qMkVVS4QE9PNnB5YTmFmGHuIiPuFa3eHkuzNtTyH9ycd6Z57VOtNIBQk/6kVd0kMJVh9ISuvLjS
	UgNT1rEf0Wvb3xbaQo6+a+zxmYuJatmWvnjU1xrrE1MqWpbwNfUgbnClviCakPv7zMvT4cWFmr0
	dd78Tv6+kshr82FiPV5TMgKdt2F+RQEjds6kC1fdSkNqTzCVQ4ebwovfLPiyh200Z/c7qcIgpZJ
	qUkS7O0I52TluS9O2PFn8kHDWAdp3FdczdUmaATXf5YWLbnoNPFM2jK0eOD4rH1Xt/+t/5bS6K0
	/eUJVGUE8gSzyDN8mfsUgPBPRgxSpEUrhT1ZbXwJ30855VUUoyrIKaOttrpG+dCli/tl18wrI7K
	xnPKuCsXMhHtfOwzWF4KxSUcDNDI/u8qJFrZpUCbOrzxjziJXe1RaGzZ1ooPHTQZDWcWiuLSAw1
	+mOZzYJj5ihkyoPBz81DXKoyZNn5jm6Mhk7FwjGxAqgHWexN1pE0omp5LE9BqhUUkIx9uzYQvHP
	6K4V2H0LO4p3h
X-Received: by 2002:a17:90b:568f:b0:3a2:b16d:928b with SMTP id 98e67ed59e1d1-3b8ea02f374mr355073a91.46.1797073574158;
        Sat, 12 Dec 2026 03:06:14 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71a0esm964145ad.51.2026.12.12.03.06.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:06:13 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Nanzhe Zhao <zhaonanzhe@xiaomi.com>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Minchan Kim <minchan@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Usama Arif <usama.arif@linux.dev>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Chris Li <chrisl@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kanchana P Sridhar <kanchana.p.sridhar@intel.com>,
	Wajdi K Feghali <wajdi.k.feghali@intel.com>,
	Bala Seshasayee <bala.seshasayee@linux.intel.com>,
	Nick Terrell <terrelln@fb.com>,
	Barry Song <baohua@kernel.org>,
	Tangquan Zheng <zhengtangquan@oppo.com>,
	Bo Zhang <zhangbo56@xiaomi.com>
Subject: [RFC PATCH v6 3/4] zram: backend_zstd: use multi-page size for zstd parameter setup
Date: Sat, 12 Dec 2026 19:05:47 +0800
Message-ID: <20261212110548.2540976-4-nzzhao.sigma@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212110548.2540976-1-nzzhao.sigma@gmail.com>
References: <20261212110548.2540976-1-nzzhao.sigma@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: jxk8jzxt6uircocxugj3jt51kugfk1p5
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 791D540010
X-Rspamd-Server: rspam01
X-HE-Tag: 1797073575-159512
X-HE-Meta: U2FsdGVkX1/3zc6VniSORdAS8ogWB6jBZVQQz02iI6I+I4eziwIPugeU0lrXaw/iD/YjZDnYwrOsiRMRirlsob5vO7MKtbhJGdKW7FcLvu4NNuwJJEPiU56bZx2sspX9zYBHkEsNKmr7Nvfw4KBdE5YbwbNutD/6jbptO6NSYTrUHQn5douacgH+xK762biS4TEaXF699Ls06kEiXWmK1LygQfo85fkXSOQ6sh6Ct2m55n9RyyYlqpy9TcXk8XrsyfQXRQ7zwwVnkzdrMRr9B2CI73yexNEIzYF/8jJgS+uxD2lYieX7ULzq21U2SEHboWPw87BPx70niI6+MvrUcalQ5HZvr1pqFQuiEGLLZJzv0Su3MragnILaF0aGnr6SI5WBl0L4wGNh+fRpVP12oMmtFTUF75o+HJqkoszxuiK/5XB/6yalcL9oBVsYai0MSWdUMYTAjEu0TufIrmJGiVA6Ll4vmkQMkll+xSbeXRn4Tsm5YMXOs0vq6i3yCAbQ0oQ1feCBlbGU7D7h9zlvxfOtauMjmc4gBaxxPfxLkSGqhfgNFDAcccMWQikvJpmrHkBbLLUJRwsHtj6N7Pf1ha4IU4Guwgx8ZdQGUp4aDEDFYtHDhEVul9FTFzBFrVlOGdif8sKs0uvK8WLK6zjdf05X3+TZjg9Hdk7+8Pm5spSWbKP/mc5s2iXns5S7knfnAwAuD0VicPNtnVOIfWq0+Gaej5UMWTsP3zxi5zxjBwRInH0IaNYE99uAnj/XuyHT/1DM3dp/djfzBLBcJypSD7G18ftXrKjlNnyunzCEsAusPBCTk5rTv4jnExtFO0ggqJJe6Q6QtvL4i78QOAzUK6xCUBoSKYXrJ4tlt0d98KVqxnUt2LHaGxEAlvZpyFWCsyWsjuuVOIj+RWdF28ZoJyjlK+SpVcdzI24jvDeuURg8EHb6k07cLcNEbagS9iQolTW1FHxBXaOZILBDVA/
 lfWVThXQ
 50UofiB7cYmHoyVxSCxPC24dZAmRrXmjH/Y6S74+LsMkIXsoQPFw1jZxNxd0f0mk75vEInFuVpQ1x0Z3axUuAI5xfK9r58+/tTmWGtLpbv/vKJ/J0or31Ry6OEFxX1pjV6H5qduaF4HpfvsdeiL3Ph+4MFrJ9Fh4D4BaXuM/tGP9FF1nqJ8VO32l9wZzmn7rvA0/IF+XRA4CJ5Fgean75v1CpkVFtdoPD6NMTIv+kvMqgZilbTVJteXzLOXDQgGas5Ml0vNWJFVy/Ft217R2P9T5FfQAITO39sdSgCD/kdzc6ZxqkdVNPsssolHJjApe7FGYMMgSU7ecFN6Ifs9GWj414vFm8nInOJa4RoYdTs2Yza9eVtHZnUFwjhVsEqqYcPW55Q7YE/srJJ9KmMcIGuL3Oy3DhbRgjP6lGiZUS9MLn4KXb3eq2mU8UlzbvjxkBTRzFw9XnWkoWbD6ypCvhiujacu65cnuZmDoyPSbQ8EDFzuFyrtIYo/cVaURCC7SwGvtBn00V3h0JypExkiHQn9GAJ0IzKheknBRbceuBK8ohlvUYkGfvUpAW1x/NxzyIQOZql+cNqsMz8NmlUwv0XUdxbxPZM3RFJ5tDwlgNQ0TMozHztP+gW84UXBR0R8IW3xiM9tBHjGPAqo9vBfHDk4YmEtHZLtQLp7cobCfNFqugzHsQMS2/GjALiEl2pNtnAxNKIPMAs1Y+xZcn3FszvmzjxwF3ffS+gapO5Z0QktA/rmw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Barry Song <baohua@kernel.org>

zstd_setup_params() passes PAGE_SIZE to zstd_get_params() and
zstd_get_cparams() as the source size hint. When multi-page compression
is enabled, compressing 16 KiB blocks with 4 KiB-tuned parameters limits
zstd's match window to a single page and prevents it from finding
cross-page redundancy.

Pass ZCOMP_MULTI_PAGES_SIZE instead of PAGE_SIZE so that zstd configures
its parameters for the multi-page block size.

Signed-off-by: Barry Song <baohua@kernel.org>
Co-developed-by: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
Signed-off-by: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
---
 drivers/block/zram/backend_zstd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/block/zram/backend_zstd.c b/drivers/block/zram/backend_zstd.c
index 824174815ddf..63f133fcb4b3 100644
--- a/drivers/block/zram/backend_zstd.c
+++ b/drivers/block/zram/backend_zstd.c
@@ -73,7 +73,7 @@ static int zstd_setup_params(struct zcomp_params *params)
 		return -ENOMEM;
 
 	params->drv_data = zp;
-	zp->cprm = zstd_get_params(params->level, PAGE_SIZE);
+	zp->cprm = zstd_get_params(params->level, ZCOMP_MULTI_PAGES_SIZE);
 
 	zp->custom_mem.customAlloc = zstd_custom_alloc;
 	zp->custom_mem.customFree = zstd_custom_free;
@@ -81,7 +81,7 @@ static int zstd_setup_params(struct zcomp_params *params)
 	if (!params->dict || !params->dict_sz)
 		return 0;
 
-	prm = zstd_get_cparams(params->level, PAGE_SIZE,
+	prm = zstd_get_cparams(params->level, ZCOMP_MULTI_PAGES_SIZE,
 			       params->dict_sz);
 	zp->cdict = zstd_create_cdict_byreference(params->dict,
 						  params->dict_sz,

