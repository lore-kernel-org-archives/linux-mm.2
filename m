Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9B903606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=jSdgQd9l
Received: by kanga.kvack.org (Postfix)
	id 707106B05B9; Tue,  1 Dec 2026 21:09:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6DE606B05C4; Tue,  1 Dec 2026 21:09:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A6F56B05C8; Tue,  1 Dec 2026 21:09:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1F72C6B05B9
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:09:37 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 964E01C0FD4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:09:36 +0000 (UTC)
X-FDA: 85497411552.09.971AC53
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	by imf14.hostedemail.com (Postfix) with ESMTP id BADFC100013
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:09:34 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=jSdgQd9l;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf14.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.210.181 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796177374;
	b=g7R8Mf1behaFyhVabjnrdNeg9Ux2lih1ELv0rwDAAXIDRRzMCGkkjDznFHhHROf/MGTA0v
	L2u3UJdvWIEzsljRZfGaGfODgn/zrAk86HWOrz1LVnR6l0aKh9uWVxFjaKoJ8HV+/HpSUg
	yjLm+EwG4ynVFDF4wEms4VfoTG5lsAM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796177374;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ElEM7chwsEa5q0EC4j3jfejaW7yhBlWpBXfVm5YbK88=;
	b=queWR1rGk4CLAqdkAnvJ3JVDUwUbQijYsxQmqWZTd2MHTRvRmqQvsLi7Yw+ruW4DPgaLV+
	YfVpeAMOS0NNyk5BWoNNSpOu2QDVz6rsBQh/pn3D6HgWYvmsxIX3OJ59UyyFNuxe1XDeio
	VnTLRlFlvAVqrLZxp4CQn0uIUQFa5Cg=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=jSdgQd9l;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf14.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.210.181 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8d1aec63541so2346987b3a.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 18:09:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796177373; x=1796782173; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ElEM7chwsEa5q0EC4j3jfejaW7yhBlWpBXfVm5YbK88=;
        b=jSdgQd9lwqhKGlQGfxTAny6zcJUHwhg1y+4fAGz7/x7VC2f0jOOZXZVlELyROgKeLv
         ImwkQ7rhR8JVB3wyC481MsjOfXP4Og83pFO84jKeStGL9Ue7MnVf9BgPvetq0IRGT4+3
         F0gdBXRK61BoNukF69B6U00tHDGxy9LRXD1Xk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796177373; x=1796782173;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ElEM7chwsEa5q0EC4j3jfejaW7yhBlWpBXfVm5YbK88=;
        b=A7nsguu4J5Vrhi/NPXcxN9XGQpiyH36FwPjbOQlpQFUKxf43/nh4+u2gNKz+VFuSDJ
         YkbBsgKfJew3EE9cNiMEwEimlShcFAsLD8NnuWTALXyoGpB8j24G3vqXFQbazQOeWnwm
         9WXuLpVjIMgwJPTKXfWwrf+xPI5IGDp2JOFLC0uhYhYsHlgJQXJ626D5MstdUSFeyTDe
         4Dxpa18yTglg8TEjRn97s7IrEWI9nN/y4OyK6jC+N5+4AAVnaWJspaoTr0Eowd4hYOHy
         wPV4GujnRyJ6/ffq7I5O5/SqUEUQz3Y3GqzkM/XZOyOSxUc3S6iE07tJ4+nokowCzIhk
         cYCw==
X-Forwarded-Encrypted: i=1; AL+hErG0JfzO3Osal4+nQjXwWsl2yJJIVy4vVMt+/lJDvEZnomlFoG6sjOCgmfuRrz1LD8TZn8uwJOgs1A==@kvack.org
X-Gm-Message-State: APuU4Z8GmfO/SLHg5piP947oGF23vyhCyx6KIZjZOWqOlKeiKa81aYQd
	iBB+At/MJXTUGzJpXqQLW8PGPIo1Q+XzflWKbQKTuLyVudZmiM1xj/fjTeICD/Z33Q==
X-Gm-Gg: AZFdTZePkj4MPIr4s6SgxdQLdQfPOPLTzmeaOHXkYu34UHzvX3VxmdJTFu6yz0QTIrj
	47eOVQiAIWOaKacggVOPmp+fbE3mWz/2fYUf0AE5iGsM9uwHpbwdm2E0NeOh1XAkci2GoHJeUVY
	hsDBfvXDjWyUzpAO+bidqSIVB1UIOAnt7yAaZvNutHJupvNFiguiy4uk/O9raydrS2IQ/tgxo78
	p3cduRD6xRXtpROWTlsCZEDoHrGYTqsuSfhdRg3f5449p86WL9E87Nqxvi2UV9bAGtLNz2+8sis
	FdcxvB1N0Yxjw7ZT+ESb+nI2i+Qz5gDnaWPiYT8cyd+4kh1n85BEUEk+sJWcpr3zZwuKFGtuLPD
	CujFE4hcBGpKvRVrRrWDq6VIbHwAjUs6TJMvsVHMzCxNNXOouDictltPvNd5LZLbBteTrF4a/gp
	EZcSN1c8uWbMmBlZWEdQxol8SMhB2DGUp0mBDb/bj3AidZflgWF4dU29UOV/bEcoqN010xn/77e
	/5gESN3qtSR0EOzwSDgujhC3Z3zBMVd2OJMk2HxyDqqMcCzKwCRMIJcRDCCvB5yoZCdWRBVXoeh
	YDphIqbxishXGc2L3+p/E7eEOfZCvvXzENp8rniV2aPghe3WEaMubtT/8lAZfUhsXz4=
X-Received: by 2002:a05:6a00:4405:b0:880:e4a7:b1aa with SMTP id d2e1a72fcca58-8c87daf2130mr38743970b3a.55.1796177373501;
        Tue, 01 Dec 2026 18:09:33 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:8ebb:4c5:27ad:b8d0])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm21603764b3a.36.2026.12.01.18.09.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:09:33 -0800 (PST)
Date: Wed, 2 Dec 2026 11:09:24 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Chris Wiseman <chriswiseman@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Minchan Kim <minchan@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Barry Song <baohua@kernel.org>, 
	Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
Message-ID: <aw99Yd_HQpv42lbT@google.com>
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
X-Stat-Signature: imitd5s8a47n55jumaxudff9fj5zksi7
X-Rspam-User:
X-Rspamd-Queue-Id: BADFC100013
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796177374-522734
X-HE-Meta: U2FsdGVkX1/LQZkxMg5JP5dV1anQewINIg9M7NocCQdWu+OfxXJbP3clFGE56eKlj85NYwt5iF6P+YHOrbdntvIolFuFjrHS0xSrGenX9ud/z5k7R2aCFN0BrdRg0IMoqXVRbh9lLCVq90+9BkchlF7WFYKZU3kN8n3TbgjkuhHoPruDD/6QC+gOZ2hGjt8IY7YlXbcrMuUUw+qhXkpyumfWD1P+kFSjne3NFnf2Zi/DmEFKFWtCAtqyvTOTdzLywHL7A1DSMtLHuT756Pu3PUvB0y1FvEmGaMEGSooYfFSjphWOvYO2/roM0p6Y8+bLR0TWDy8Hzlc5DZbRqAtT63Djm416ixSvztOPJQCDsSsi+YhPpAbRCOF4FxOBsrgZqWMP46y531HpACOJYqI3QHu6Y0R8QFUOZVHoGRzpq2pgumJjwUK5pDZ5r/48GuimvuUSCWm/tjHKHBf2SQ4Ri5y2MbOtBRaA1lUF8XdLtfHkZ3izycpJi8Xiy498eDdrBgrSG86U2KJSErJbVCCKJcjaCxjiTCPH5xsVePGdnopZjqOCEnPyrC+e9kMK2M/vPSGLh68b/lxlgongfAGVhrLjzjDpGT0LUvNnLr1DlEmIKDFRQgwEtPWPipBwg464j3yxE8ZNRNNeWyqVMvRvT7uTE5JCdnujGytpHrQEF8bdXcF/OxB+4R+3Xjl+rTItDqkr0aQ/O0nLwqsMbiHFYfKbuu3p2ECLip5m94q1u+MQeK5JokU1JXDwG7RNdtjQtO7jzz5eBJLmxJAWgm4yv3vobRqHGVc3xb3BmN6f1NfeNu0ZwXeI7oygd1lW3ycqurXy07SXtAiqZDMTJtQyOvubYxSSqqclo7yHJLI2+K9nVOHAagvACkSvJMBpKVuBSzLLwq+EWoheBObboI61qOKHvZaT6eJeVTGO/yCcVwUKk7TJAGyCC+za+Jum5exiPFY9Bs6uKkAtm9n9YQQ
 j3o++cWl
 3HKsp3sXEFS7mB+ldOJBVhWCCoyAtybGcOhrPiL1C+xvAr+joTezENolbDkL4aZI+G1WHRvt1s1ZRMo2/MmX3RqF7Xwm0++CuOAkIrgbZUyLPH0IIzfUL3lueFT5HDsXc+cozi2IaUrGhN4OPKEmIvhwMYD4gKyW5nIkH54K2xeluMQM+qBJY58zxBNeqonxLly0R6EXX6Grft/BRbF9vcGtZcWbkaTowZZm57lpNf2Q2m6rroEOXH36RFy/HrJfStIxK/BwiPngH+JqDj3NumFjaY0GR3YA4LlsyiQJXFMwcL1ze+9g5qFLZKZZqEExBLiVqDnHkQXYz1pQqp97u5je1c9LaWv4whQGu3UBSIIct4rmJ9nS2oOdWqGm/yS2ip3+dkimdo9Rn0cgSQoBxyHwRDwQjm6hE2A826uQNm3n2Bl2r4WZWXf1n8CJx0ecWr3KrweHQoy5y6MYsnwpFD1Hj8gnzJLYsodi16X5ctGocTPzW7qLsMxhXhEXHMlf2twKQiWRZa8krA3kbhiBJ+FwdhFY3jNSItDwPTQJBVv4QK2CwERWaLDZHu5Hfg3ZvoPjk5v5ejBY/zb8gi37wZrCyvQml0n6vF3rZA5RWmkVvgVrn6RiO/N3SHd2rd7QGIaKwwp4qLxd80bgFx8ZPd/VZskvNCGwPpFvGMFbnEAQB73ri9YTzdWeLW3adglIaAM811KzaENoWSKhbnmsYeykGRQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/01 15:02), Chris Wiseman wrote:
> zsmalloc registers a shrinker to run automatic pool compaction under
> memory pressure.  Because zs_shrinker_scan() calls zs_compact(), it
> ignores sc->nr_to_scan and compacts every size class, taking
> write_lock(&pool->lock) and per-class locks (dropping them only when a
> destination zspage fills or pool->lock is contended).  During active
> memory pressure, swap-out allocates concurrently from the same size
> classes, so physical pages freed by mid-swap compaction are immediately
> reallocated.  Incoming swap-out refills free slots on its own, while
> shrinker compaction contends with page faults and swap-out.
> 
> In the RFC discussion, Xueyuan Chen reported compaction stalls up to
> 269.68 ms (p95 38.86 ms) on a 12 GB Android device.  Testing on ARM64
> QEMU shows that removing the shrinker eliminates mid-swap compaction
> churn without increasing active pool memory usage for either zram or
> zswap, and cuts zswap page-fault latency under active swap-out:
> 
> ARM64 QEMU (Linux 7.3.0+, zram0, 16 boots per config, ~240 MB swap-out):
> 
>                                        Before      After
>   Pages compacted mid-swap              2,218          0
>   zram mem_used_total (mid-swap)     121.0 MB   120.9 MB
>   zram mem_used_total (post-compact) 111.2 MB   110.9 MB
> 
> ARM64 QEMU (Linux 7.3.0+, 4 vCPUs, zswap lz4):
> 
>                                        Before      After
>   Active swap-out pool size           95.9 MB    95.1 MB
>   Active swap-out p50 fault          3,262 us   2,414 us (-26%)
>   After swap-out stops (holes held)   44.2 MB    65.1 MB (+20.9 MB)
> 
> For zram, userspace can still trigger compaction explicitly via
> /sys/block/zram<id>/compact (zs_compact()), and mm_stat's
> pages_compacted now reflects manual compaction only.  For zswap, the
> shrinker only reduced pool size after new swap-outs stopped; as
> discussed on the RFC thread, reclaim-time compaction hurts active fault
> latency without reducing active pool size, and any proactive compaction
> interface for zswap can be evaluated separately.
> 
> Remove the zsmalloc shrinker callbacks, registration, and header
> include.  Because zs_register_shrinker() was the only remaining reader
> of pool->name (zs_pool_stat_create() passes the name parameter directly
> to debugfs), also remove pool->name and its kstrdup()/kfree()
> allocation.
> 
> On arm64 defconfig (4K pages, Clang), this shrinks struct zs_pool from
> 2128 bytes (34 cachelines) to 2112 bytes (33 cachelines) via pahole and
> reduces mm/zsmalloc.o object size (scripts/bloat-o-meter):
> 
>   arm64 defconfig (Clang):   30684 -> 30127 bytes (-557 bytes, -1.82%)
>   x86_64 minimal (GCC):      12584 -> 12169 bytes (-415 bytes, -3.30%)
> 
> Link: https://lore.kernel.org/cover.1786003779.git.xueyuan.chen@vivo.com
> Suggested-by: Sergey Senozhatsky <senozhatsky@chromium.org>
> Suggested-by: Yosry Ahmed <yosry@kernel.org>
> Signed-off-by: Chris Wiseman <chriswiseman@google.com>

Acked-by: Sergey Senozhatsky <senozhatsky@chromium.org>

