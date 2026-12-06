Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D4A27606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 09:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=EVA455hX
Received: by kanga.kvack.org (Postfix)
	id A47746B05B1; Sun,  6 Dec 2026 04:08:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A1F016B05B2; Sun,  6 Dec 2026 04:08:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 95C0D6B05B3; Sun,  6 Dec 2026 04:08:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 796286B05B1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 04:08:20 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 00FF91C3C64
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 09:08:19 +0000 (UTC)
X-FDA: 85512981960.28.0144BF0
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	by imf16.hostedemail.com (Postfix) with ESMTP id 1DDAF180005
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 09:08:18 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=EVA455hX;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf16.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.173 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796548098;
	b=q22xrP4PZ3fQ6O1P07iDHBh1zM7fpJb0d9pVjfgzMjEdSlWR/Ngl8xx0PVDAIM9KDUzv6s
	2ckvfyHJNliBsY2z536UjLignZoZrxF63ANTeiV4BTYsUvWU+APWQnyiVWMq4kyHSzg/Br
	a+QDWVs8wsPjdx9CYeIOQtESWThmYf8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796548098;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=my60IoKI8+po9XDYQ0qgSuTNMD8mNUrMju0PafUWP8Q=;
	b=LUCWzRoduUyPwBJ6U9sg9LGEFIaQncxDzSgyirOYzHGHwngfLjl5r1FX1v5bdTZntWPK+8
	kNxWRf+iERTI3+WdtPjK6PpH1GbM8LHvAM6Ae9A52QXQDuO7HBJeMkDPK5tH/TEMpzqcYq
	RMAxx4eUaZ8XYzhq0DtlrgztxL+SRTM=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=EVA455hX;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf16.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.173 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso3881850eec.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 01:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796548097; x=1797152897; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=my60IoKI8+po9XDYQ0qgSuTNMD8mNUrMju0PafUWP8Q=;
        b=EVA455hXhqTCXuZf0jepDSntwlw7g2I4VhJzQhx+12AsvuFpTNyV0F48gzJtPPH8/o
         JjzXOr01RNC3EaS3we8o3K+WdmzwWWmiGdHC8QD1BwBf/ufiR9GZyAARzHCJDrI2gOwy
         4cf+lXNP9Yq4mv78YNaYnHmZxsrshx7U4ALws=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796548097; x=1797152897;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=my60IoKI8+po9XDYQ0qgSuTNMD8mNUrMju0PafUWP8Q=;
        b=i/ELPPmeuFx+pqO8FIZ54G+N4jkRqpLpJRrSVyfkikqS75zhXHuSqqXu9/+TNeMSVY
         gyQi7g29PSLpVEDigzxTMX8q0VX5CdJO48QYa1I2SHUTWAKXOtwJpdeXVy4zpNt/jfjT
         72f7i1addKpgRMrfHTMbEwvIYT0Q7lihbG22ufd4Q224wDHvfWllDjo0tlhO1IrN/Vy2
         3BVv+nQs6oX8ofUaNyCkS+/RUnb+IKTnqH9HHMEe/psOOWWUnU/to9X8QAWTOF9vNiso
         uc2qJjzkMSV0If48PKYJtL9w6PX2E894yfSTSbcY5qF9HmzTIxca49tdi3LGeiJD/fy8
         jEnA==
X-Forwarded-Encrypted: i=1; AL+hErH1W0wiYeKKvZ9YI1HHFbUtXGAszlw0osh5rldK0C6d6+a40GvnxD/jUlaz61TMxkohcBdfhfpAew==@kvack.org
X-Gm-Message-State: AB4q+uFGGJz1b3+yy8OIPcdYX85dyPShK6/qMEYimrNVBhzNY0/rV0Q7
	5FhSf+HvZMvlg2REj+HoF/MPzm7edXyK9vdJKowVEz0PQL0+e5L1skeJAjV1D/mpeg==
X-Gm-Gg: AZFdTZd+VtOKxrWURw62kjxre3/Jh0sH8lnDAq42xz2145Y1u5+4b/CvsrMHhoSKeaj
	VCgP2mytCDtUyNETK5sOTpe64qjV3zeJj+K4BsCRrkM91ZTjUWg8TgsQQzcrqv1iDpX8q9Gvfk7
	GAsJoKfVU/Ka8ioNU6FRgV7GyDOHKQVAtODkcCFNHXEkKqQfOP6cRTFETK6iS5S0QGIXKpGn0qc
	yBZJ5NNceD3uOWIWVHNE3FqNvSBRmLMbX881lyZ6KtTkbMZnCM3HdboQV995++ziGpaGw+lGgHf
	01I/HmSw5p70C/OemsjzMn6idjGvPen2Wmsu7qLp1KAC6Vdx5FB5l7T6sXVvXlJdPNvETzJnshm
	savqp+lU70cojGM+jn8UsIyFwek+TELaUcUtvmDrzrUDQmnzpPNAKg2NBSVNOuPcLyk7qBCbMH2
	DRl4pOPEcDcKwcsWAzkugo40MSOXmfG36P2rklij5VdPkeJZkqEDGh5zAfwoQvK5DSbto5v5Sey
	IGM+WU2+C7hul1rkobVWJaqcJdaddiDuSHHKrYeD2RSTc3DszoXEE41o7opaYcd8yHEOyixpHWR
	AP2iaPWE0X9BXsUMT8ZDsaUUzu8ZzdKvMxsXlLIn4mABjBHMoyE04dTbX3NV5FLjUR1l
X-Received: by 2002:a05:7301:d806:b0:386:e571:4bb4 with SMTP id 5a478bee46e88-3875215ef99mr7174230eec.13.1796548096877;
        Sun, 06 Dec 2026 01:08:16 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm30668609eec.25.2026.12.06.01.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:08:16 -0800 (PST)
Date: Sun, 6 Dec 2026 18:08:11 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: sashiko-reviews@lists.linux.dev
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Nanzhe Zhao <nzzhao@126.com>, linux-mm@kvack.org, Chris Wiseman <chriswiseman@google.com>
Subject: Re: [RFC PATCH 1/4] mm/zsmalloc: remove shrinker
Message-ID: <axUls46RUkrE_fM6@google.com>
References: <20261203101411.3609533-1-senozhatsky@chromium.org>
 <20261203101411.3609533-2-senozhatsky@chromium.org>
 <sashiko-outbox-249579@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-249579@kernel.org>
X-Stat-Signature: wfsct3ktnaue89bx3ompshawn49ukqtg
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 1DDAF180005
X-Rspamd-Server: rspam07
X-HE-Tag: 1796548098-398432
X-HE-Meta: U2FsdGVkX18mfDRJk/WyG86MahIn9r2v2Sl49BlA6d2deHeSFxI4aRGqOFBK/oHGhzAfJ9Jz0oDmwSzd0eHSI9Ju2ZN3Gl5Bj89/L3M377qWBt6fiL/kWnbQEOQ9L2eigdDNuLKldaYn0O+nfb6CmGpkhROssCs4htO49qJUZ+NjvihjuXqDkDEvKiM1lM7ew29LRg55u/WqxpafrQbbtGOm+r35WjhI55Kk7Ep4K+LWxlVhe/MJQQrNPM9gjYpr/4GNutVmGUM7FEjl2knXdAH9IgMHHYGzUIKq883FKwceIC+ZJjpBWo2XgMkL3jBQZ7Qs2/lbo7HT9D6y2XjOddygk7vf6L1oFCXj7BW4Jgzi/AsbFzymznPiN1xsmMn/3DKSEMEpyO0Z/2EZNGZQO0xlVT+LTLFFaHC3jdbIPwqmJVycPTc8yqh2TSQ9Xva7kMHVn+4mSlSCsDq3YHwfLOFGD+Ina696Tepd0s3YXNi2aKBDluMXPmDPqWrinX3dDN8Su/9L1qzoj7i8KKheRMRaBCd+RM5Js2UaWSO9Owkxh7mONKGqUYcpqSK5qQ151vKAUmcg51JPqp0pAUALcX4oDHRfjeZwYGw5gaKl++O8xrl3z50SFus+ge//hHfLAiseCdv/PWgjbO5a8sSK96hNTMqzunQtHjGunOGSByQCzMNp0Ep+fOCoGgtyqghqPMRTOZ9bgniYCCJ20sJomNsNslbQ7ZRhEnW9nBfzQaIX9DZ8ncPJNGsdLIGekJIF7widz0LrMO0irrEKPYH/rdrB3Utl2FyASklli3TAbR+Q1SMUS40+CoS8LFCAH2A/Ap/DsiyugUGgK2KDC4OfhYCbfGkvb9zH3TyeKUJH8rflJXlMSx3JC+/K4EU8XlGQwyrG+pHtXT73lrKUfKYVoCQK1UapF9IAhPAf95qbiV0H6342riAdppq/FN7fdWG8PwuT1OnRtc6V62wjAiZ
 3Dno1TiU
 i+llvJnsRCU18RkgJeaXmT1uEm/eRutPddmCoCXbtSUcdiYy4qAZlJjN7sDeGIMieSy2dNi9iBvPFNgvQQpr5V33QANgww6oOCkkgYhPmhn3S2mjvPcE8DJsZ1uPuZ4zQJkUn20SbEs3tDi5RzUzKdj9hY/LYJrAE9hHyuBUBpj8eLKX0nCtForB9Ss5s8S6vTz3o19RKS6QhuWEyW1KDN/hfnXIOnHwbFhu5vZlXJyKzJbZlPU0XruOHRLJRt+vJ7FAEb3/KLZJXGeDHmxjL8wtX0txyGn4lbat8xeztqMGfvewxTEqr4/O0tFZp10y5sJ59rn3/rOZg61sd0Z9E40LpjFk3a63J8LplaLkUv9JfH0yiqOUh5r07+o44/KYDIDvIMKJKe78+ccBZ41SAmCwYhfsGZXazNX9Ru1KH0upw4nKmHlSW1rGfyMUspAz9Pmy23uGkxhksqLjoD2Fsdhs8bvWgP0HHbl8c1U6onZev3HVHMiwJaTKs1aQP7CYEBNP4ElENub+4aP0b3+d+fzlyKXzp7ZLsxVrE+Kyo57Ilfl/5WKO37asw2PzrzWwaALrvQVw8Yl9RdiHxj7LewXGYRc1rdQuZ2/njYp9BLu3ukGbdMePjTswYttj4RC5vvhXQFgFQFVInv1oup+7hzUfoydxTrBaXGerMDXC9VE6I9/o=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/04 10:14), sashiko-bot@kernel.org wrote:
> [ ... ]
> 
> > @@ -270,17 +269,12 @@ struct link_free {
> >  static struct kmem_cache *zspage_cachep;
> >  
> >  struct zs_pool {
> > -	const char *name;
> > -
> >  	struct size_class *size_class[ZS_SIZE_CLASSES];
> >  
> >  	atomic_long_t pages_allocated;
> 
> [Severity: Medium]
> Does removing name introduce cacheline false sharing between size_class[]
> and pages_allocated?
> 
> On 4K-page 64-bit kernels, size_class[255] is 2040 bytes, so the 8-byte
> name pointer previously aligned it to offset 2048.  Without name,
> pages_allocated shifts to offset 2040 and shares cacheline 31 with
> read-only size_class[248..254], including the huge class at index 254.
> 
> Every zspage allocation in zs_store() and free in zs_free() updates
> pages_allocated atomically, bouncing that cacheline against concurrent
> hot-path reads of size_class[248..254] (such as huge-object lookups in
> zs_store(), zs_free(), and zs_obj_read_sg_begin()).
> 
> Since struct zs_pool allocates from kmalloc-4k at both 2128 and 2112
> bytes, this saves no slab memory.  Marking pages_allocated with
> ____cacheline_aligned_in_smp avoids the false sharing without changing
> the kmalloc bucket.

Wasn't able to see any difference on my QEMU x86_64 4096 PAGE_SIZE
test.

