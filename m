Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13529606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 10:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0bvTSLi
Received: by kanga.kvack.org (Postfix)
	id 06D896B05B2; Mon,  7 Dec 2026 05:17:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 01E9C6B05B4; Mon,  7 Dec 2026 05:17:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E4F686B05B5; Mon,  7 Dec 2026 05:17:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BC76B6B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:17:12 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A4E25A77D9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:17:11 +0000 (UTC)
X-FDA: 85516784262.26.9364344
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	by imf10.hostedemail.com (Postfix) with ESMTP id C7471C0019
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:17:09 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=L0bvTSLi;
	spf=pass (imf10.hostedemail.com: domain of zhangbo0325@gmail.com designates 209.85.214.176 as permitted sender) smtp.mailfrom=zhangbo0325@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796638629;
	b=qvV+4akTug0K3legGVPiTNsjzjHqJciNavI39P8+w/1imeKX4iDK3BnLC49V6dJJkSrfhf
	qdcsHsH0hLT24GLcoytoqoT/IAF8cxt1xWxiUwG5e5Ve3wSubgndonE8//vI1bAa0LCYNU
	6UMYSW4YTGao/RiiKA4c5zCbLm6e1hI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796638629;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iw+75pZgRraV43KGyiKRsPwd6jvw9VWDffnqOhvCa3A=;
	b=RUPrGR7TcH2+0dxSQwSvJhUcCqAgKb717chWEeFbXzQ61x0Svk6/jCfmCEWzSW3tVgIBP9
	mW35/qxVs6Lx4UUiOuqHJI+x2kBA3uM1R0O0UscLi3BKtSgn7/8KwrQbawthA2PWiqHKDq
	oW0xD4WlrsULm4QBekr6Usxv2aNzoJM=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=L0bvTSLi;
	spf=pass (imf10.hostedemail.com: domain of zhangbo0325@gmail.com designates 209.85.214.176 as permitted sender) smtp.mailfrom=zhangbo0325@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f02f04a426so24327915ad.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 02:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796638628; x=1797243428; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iw+75pZgRraV43KGyiKRsPwd6jvw9VWDffnqOhvCa3A=;
        b=L0bvTSLi7BUrekp4FySlFg/8VQXdnX4hS3HxBfNcPDj3jdTs5TcSPRljyaR1Kx/XQn
         IFzllKUvAVbIiCOsuS77O+Ji4/rvHJB6libyImT8GpnLlTiSZgxNZ1P4c1sTSQfpK3jU
         SvMJcYxcK8DdQDeyTLSc/Nh8XNdHs49mEILdKypoQ0kWSHV9BE+I7DyOyYNfbG0qsRo6
         Ielo6PVRdattgQ5l73s+sEezV9jm65RwuyVbIvBJys6jfZjYTEPozJtuQYzbfBiPm3st
         kaGKrMvqFSyEPUH4w/CNY2xpAGQjUG2ZUm5IbGAcvbZsji9CKKbkuGnFnTaoSGEG5v2v
         G1FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638628; x=1797243428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iw+75pZgRraV43KGyiKRsPwd6jvw9VWDffnqOhvCa3A=;
        b=gCEMfm4htnFPSST3n15x9ujlAJzrdARFpoaCvXS93EyzCjy/cOxvhKIarFu5tJpVeR
         OuuoH7SISMDhp1AI8g/6oI0lXKkIp9rrWVkPsKZ27XmqY0pWKB9J0v/bG2BQfCKh0NP/
         4yYMZwAq0KAfzEhTqDt6F2DF8Q7GnCpHMF2W4WBwlCy84ObpNY8ddAEKeEODZLO0qeGX
         xLr0MN3j7QENYP8JldFKJeXMGvt6TVERRAuzxNo/F1B9p4as9GtpEkePg7+x531zR+F/
         DAYHlNVOwdv+VZYdJTY91+lVvBor2Fh4EKsa3+pRrENfWI2skIpJj+bXrAB+2AbV6yZp
         N1Gg==
X-Forwarded-Encrypted: i=1; AL+hErHajvpKotFtjHgKEjzZ0s55Cihzj7s9nY9W/6b4+k7GWXEEzdOrU6zHlTkv0ew3gqrF2km3A2wjfQ==@kvack.org
X-Gm-Message-State: AB4q+uHbopOkcqdvQ9PtV4TlFQwhhK2mvna63+5SQLZay12eZlriV9YN
	W1f0bGwrLT4Tqb1yFI/YVmBT6xoGvFlvM/RGa1ttMTwyGHh2k5gzA1tO
X-Gm-Gg: AZFdTZfAfjSyMvhOVCTsu4HK2bKIPK1mqHFTml3f4Y2olHhG3Yhel3Vl6XMxJJ3Cmi3
	GI1CbF5iVGuDJYi1BuCzrt1pN+QW4IQUALuxUgNL3MPWBOYwzndXjLCPGHyep6pl/3v2wazF6lQ
	Ww5MPDDuU7QtnE/AZUbNmPX7qmTao++wlQEQzCyIebbPybOQmpHowykfrP+AZk1gevuaBzDtAd4
	WifPWzeEyideo8//x+tnxrVQYi2jExqJmgkc0PRnoDVY2jGEr0wwFJx+VREogKzZifLSLxt6l2m
	Nw9kmg/H4iXk87xkOYLbFGfED78AFRjCfOYiA6i3JDu2HOhQAtEO561b97Hm3EFfJpLEiUr7Ral
	d29NjeMZszxXyljSS45wF5GwMj4g6mWSMD+7uLbGZAMCiWkERpU5YvX7gxLKtnOI8KTX9RoqurL
	uNHr6v3v4EvwMHw/3lA8pkUmhGY85HGms6s8aLi1kYj3aCMLfXHi/uHkCFj5ktMJ6RLeFqpEsdZ
	6xmvSjEQOpu0AOo91UUWkmBM3eQ3jh+iqY+9VUGy8mT/ITb3zE2bXV2jxaQHpmDk+rIMK2CEN/m
	/tPV9RBeH2/L+RAiujxy5LdkE7HhO4Zhu5cteEefvH71Ruw=
X-Received: by 2002:a17:903:178e:b0:2f1:aae1:6e15 with SMTP id d9443c01a7336-2f1ba232233mr89695635ad.60.1796638628539;
        Mon, 07 Dec 2026 02:17:08 -0800 (PST)
Received: from zhangbo56-PC.mioffice.cn ([43.224.245.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78faa28sm46593155ad.19.2026.12.07.02.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:17:08 -0800 (PST)
From: Bo Zhang <zhangbo0325@gmail.com>
X-Google-Original-From: Bo Zhang <zhangbo56@xiaomi.com>
To: zhaonanzhe@xiaomi.com
Cc: sashiko-reviews@lists.linux.dev,
	akpm@linux-foundation.org,
	axboe@kernel.dk,
	senozhatsky@chromium.org,
	minchan@kernel.org,
	kasong@tencent.com,
	hannes@cmpxchg.org,
	nphamcs@gmail.com,
	usama.arif@linux.dev,
	yosry@kernel.org,
	chengming.zhou@linux.dev,
	chrisl@kernel.org,
	david@kernel.org,
	ying.huang@intel.com,
	surenb@google.com,
	ryan.roberts@arm.com,
	kanchana.p.sridhar@intel.com,
	wajdi.k.feghali@intel.com,
	bala.seshasayee@linux.intel.com,
	terrelln@fb.com,
	baohua@kernel.org,
	zhengtangquan@oppo.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RESEND RFC PATCH v5 4/4] mm: swap: allow direct reclaim for synchronous multi-page swapin
Date: Mon,  7 Dec 2026 18:17:00 +0800
Message-Id: <20261207101700.2842745-1-zhangbo56@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-252069@kernel.org>
References: <sashiko-outbox-252069@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: C7471C0019
X-Stat-Signature: 1aqzt79nnaofb8bedg4e9tkm3n3hxzzi
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796638629-536063
X-HE-Meta: U2FsdGVkX1+0Nhg6wn+z1MTQT8upthW611eJraGBKe61ez5LcVCB4E/aIqHjJP99PXzlMtBqQXx1WGseez1xZVqLpDyQDDTiidS5AhxafUc1hfF70e4WQMJMdJK1W7sMd/c3MRYK4/e+uZZhxHwycGR1rByRTGHEpsdrMCs91OHJwJoCcKtSiQ1wkTObeOGdOXy2jylR4eCuDenzGTmhd/uJnVfAriM/7kGQYqOZj7VWjxYJLd93sisXGqGWhDMcBIjxSrqLf266tnrKPOSj4+qDzG3DbZmWatutymjN14o64ipbxx8j28PvbxE4Udf1k2u6aXZ74/w9GBhrWzK7YDV2gv+ecUVFQVhh3WmHKs74gdtXOke/KbA6xUy4ys23XHH/ug05YoS70fbRWUSWQddJnk9pzoqxT0AXvMC6XwKRf3kgnjmGptrHFpO4eXw8RLPP1sVDg0sl2swxebdPJWSyJ8zCrit9BL6/7UzUeCwkbKf0J2iUFeogdAM7YLvXuaGKv0ULOq7krZ/ZKtdP/I7YtvgrZxjMrLsxM5AgnKD4pLg7XPGQNEys70EQEHa0W+gwO91FXhQOLMwoUfx/p9DZAMpZTJu/8mJUdoNCELj3hIwxEtLEv6YkD+nZbM5CI5Yaif24qTg9aNhQSGUmf6OK1th2jxo/mLqL1VXiZU2bVOpuqARwLVCCrubp5cXJTWluaS06L+yandcd98O8Z7lOJk7emuoCkPG8Zns55GhBpJyEJDKfiTX39hE1tbpG0E1Sb+s/Exoj5pMRUQG7AoArvcElwWtfRdbye426JccUbJ6aTJkPklI+IfTNJJWI0zy7Zed8QM5VqdmHU0uXQ6+kgB0e+69XOAyznq+eCKkt9YiaC1dhUuGgx5WVTEbpqsdOOiZ5hAc4X7/SYaTYiqXBg9PFqlxGzAI8YRheZ2Fo4NWpjMRJZvE3A2L/9lWGhbIKbr/6mLd8xONUO0+
 vXGnf0V5
 V5Ffz3pHGnV/wl9FEBsqHDYp17F0ZICJWszE3hORUTgrE6jDhSS43RGEgYZh15tZQ0iK0PR/vin15RXbpHuzAOzyt+l+o5VQuB9Qcrx8zt86mb610fSC4pbJiLb/FmgdIwkVrFpqCz7FwllyGP0g0NTp6w6gtanb1s1XObZtIUcd1uortHLGPrNnsmTXHs8x1FicDPHfTJY1OgGgnAP370v1nsK3be+pQfjze280OL1oACArS/hE4/flVEnvR2MowuHeYlKZQV2gCic74BEnuoUC6LtwMPtaBgu756USqOOWW/PBWpY1EHg4QtIgs2m0n/nonK+TacZLeiHskmi80RXlnArjcdvRfq896Lfan3Vvm40bm0uh+Lsz6hBK3bJZ7fcZnqUy++o82MzTfQTAKzP1XO0Cd+uSP4Gu/JU5rKIZQuUCLNAQG9H465RxgKQEELN4KbHbSQFrcUXLNHHs5RhouP+i3fdmfNIMT19uHplYgejMPo3YZAHD3Cu++ddyXvaKio5y4Czm9ePlWLDIzO4QCkAAayXZNGVtZKUXQrVZwJEKx3hkt74UKU/+WDY5zH13VebfLgDKNNeKv8g94cHu1HblfPM+I/Vot4Z0OWoBYuWw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Does setting __GFP_RECLAIM here override the THP defrag policy?
> With defrag=never or default defrag=madvise on non-MADV_HUGEPAGE VMAs,
> vma_thp_gfp_mask() returns GFP_TRANSHUGE_LIGHT to avoid stalling.  Adding
> __GFP_RECLAIM enables both direct reclaim and kswapd wakeups, running
> synchronous reclaim and direct compaction in the fault path.
[ ... ]
> Can unconditionally ORing __GFP_NORETRY regress order-2 swap-in for
> MADV_HUGEPAGE VMAs?
[ ... ]

Yes, this overrides the THP defrag policy, and that is intended. When a
large folio swap-in falls back to smaller folios, the data compressed as one
multi-page object can only be read or written partially, which is costly in
zram. So for these orders we want the allocation to succeed, and that needs
both direct reclaim and kswapd, hence __GFP_RECLAIM.

__GFP_NORETRY is not needed, so Nanzhe, I suggest dropping it. This also
avoids the regression for MADV_HUGEPAGE VMAs that the review points out.

> Should generic swap cache code hardcode order == 2 for zsmalloc multi-page
> compression?
[ ... ]

The swap layer cannot see the zram/zsmalloc macro. Nanzhe, I suggest using
"order <= PAGE_ALLOC_COSTLY_ORDER" instead of "order == 2", which matches
the maximum order zsmalloc supports.

> Why is the order-2 adjustment inside the else branch of if (mpol || !vmf)?
[ ... ]

This is only meant for anonymous memory. Nanzhe, I suggest stating that
explicitly in the comment and commit message. shmem is left unchanged, so
the NUMA=y / NUMA=n difference does not matter.

