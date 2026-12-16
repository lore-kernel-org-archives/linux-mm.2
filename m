Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C918606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=D4PA3XIa
Received: by kanga.kvack.org (Postfix)
	id 89B5E6B05C4; Wed, 16 Dec 2026 00:41:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 84C426B05C5; Wed, 16 Dec 2026 00:41:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6C6186B05C6; Wed, 16 Dec 2026 00:41:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 4A6DA6B05C4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:41:00 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 69ECAC036C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:40:59 +0000 (UTC)
X-FDA: 85548747438.21.9BC0E1F
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	by imf14.hostedemail.com (Postfix) with ESMTP id 8BCD4100010
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:40:57 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=D4PA3XIa;
	spf=pass (imf14.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.171 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399657;
	b=VmcDsVjFUlAdhtYDyeJ4U4Hu66gidsAdKpbY0K64ptsuf+JNF1g/qnhg/IqbhoxxUKwCTS
	JrIWnmDAIbsL+lGxaCNqexmwMvLsC+IGxtX6koDa4b0deP4a/4ocCTzhpFbHNRe9JWR165
	I5idmEAS9mnH3Z+ijIfznguE2vmODgw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399657;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ycKNSSrszf29b6i5UB3VrCwQilohi2qNf8Z9U6zQMxQ=;
	b=jioELb7XqRzuIxattr1svaWL5lDOBHoCoM/BpMfxPUlQumY1f4hJdJFOvpELO6fzamMfhS
	A+Zx78Fv9Pg5utwe9RaklJF+iyo8ojSlayCm0f+PxO8/iKfWiTqhsVmCNx2GDI3gC9Elr3
	VSxpZecLBGBkE4LsCa3wVTt7hM7aavo=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=D4PA3XIa;
	spf=pass (imf14.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.171 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso2354815eec.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:40:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797399656; x=1798004456; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ycKNSSrszf29b6i5UB3VrCwQilohi2qNf8Z9U6zQMxQ=;
        b=D4PA3XIaOSzNzfuViVqDN5QAqTZIGOXs39i1LB+6lZsPnaws9tN4b1zlJuwBl6qURy
         uaOJiruT14FTkEzzXSPtKzMd/tApqeyduv/Pf7GgcA7LOF7N5igwv2t9HRr4FOOmvOWW
         iPboRdLFfWURSpY59Ku+uS1jFNpOzCaZGlqrM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399656; x=1798004456;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ycKNSSrszf29b6i5UB3VrCwQilohi2qNf8Z9U6zQMxQ=;
        b=V1cTrdyDARC9vZkOUpZWePco0j6nXuRUtQlzWpfMF8EIHlZIMlnNFZixHRgsX5kmHf
         jLuPNl8vJVbxDxqQB0Yco5xoPs4LAZdeey6/WuE8xmpyd2oe8rnw0JEoC5Ti4UHJb3jD
         7tffF3CzAy3Cq7OiH/HT6jWgaTyey/FGo7Q19tPemJg2ZDZU8yKobhwYl468IeeBPQeG
         eWzPLubQKd4xpBJT6sgk3iHE+6geeI03ICygDWtuJMWPX9LB0aNg8/sBeVKACJCeeS4C
         W6WdSA3tc8/JBroZoUMhuWyZRkT0gJOEXkUS2PUli1N22F5uxj17R6/o+si6v7WpXMbo
         T2Pg==
X-Forwarded-Encrypted: i=1; AL+hErF/OnWQCRsfDkWHR1JAk15txs8gRJEPfnern19HE+D1SsUy+d/Iy6u2FBz9RoEiaDoUcthq3AP9sg==@kvack.org
X-Gm-Message-State: AB4q+uGToJxvpbdlGCvPQVQFwkBRIHEPr4/nhWGWuzaXBOPuK0+ynDhK
	Jt+bMWMhN/LvqqPm3cd5kEuqf5Oc09BrRQy6mxWnX8UTvDa6v3FLYZkLMvpNMJKwvg==
X-Gm-Gg: AZFdTZefqF1e6J/4W0TBbfSRzKXI0iTf4EfhBxEB1qe8BMPfCCRd4SgYnN2lodoaTOf
	d3mtC+VY0H24dhm5KtOeTvHdQrc5WT2dRZBifcY/lOp1CBIgKijKbOT0rcDb+7KUQ2o01Rx84Mj
	QKcLNlTFBX0mHQY8KVpezr0w4jRLdh2N6R/fDXcush4MvUDcjq2LXPyzDAUvi9BfWmSY39CFVia
	tuiaH8RsDFxw9iWq8uD5K3CeUy03HO0VRtrKsG2hWHKLk6IS6Muii6XMYGE3B1o1XJQ1jEII/Kb
	nvYTRyioMriy11tKTatn9jjJBf22UqM+1yIiX+yre9OdV52DMByR/QyeTIYxXcj0JU7gUfo5jRE
	7HUusY/g2/DjVfe0n7pwESlOJ15cyGA12uZBgKnF7LQpGIp6m0OosQlWLrgWQgiDP0jmcAAJwTX
	0QiF+3UJEgF3yq2048ZC6LYtqfA7OOwGLXLUu4UbaKRwKOeajuUvGjJTepK+CWbX9MM11+ke7I1
	bJ9hT0Hn/t5olL+J+I92slKZgmgxO4+f9DI6XNXrnzvlgD7mp5kkk1ATBDScDZ013mHHDuwAWjK
	EPaa4bEiyfbKUoxvdAymDG3+uQzVexzqbab9obcOxHBtdxLzysLM95453JMgZYjLtz0LfGNkQ7C
	GOcd0cnzbpr1agA==
X-Received: by 2002:a05:7300:30c8:b0:386:c3c2:a37b with SMTP id 5a478bee46e88-38a5744ff0fmr1441192eec.4.1797399656016;
        Tue, 15 Dec 2026 21:40:56 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:ae99:68d9:847:1034])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm10189184eec.10.2026.12.15.21.40.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:40:55 -0800 (PST)
Date: Wed, 16 Dec 2026 14:40:51 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, Minchan Kim <minchan@kernel.org>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Hongfeng Chen <chenhongfeng0212@gmail.com>, Barry Song <baohua@kernel.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when
 freeing
Message-ID: <ayIjmOQFqxfKdU8x@google.com>
References: <20261211163954.2782889-1-yosry@kernel.org>
 <20261211163954.2782889-10-yosry@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211163954.2782889-10-yosry@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 8BCD4100010
X-Stat-Signature: 7j19ddxew7358rasws8s3j7ger7xtctj
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797399657-870971
X-HE-Meta: U2FsdGVkX1/nd89xE9z2UbVWalG5x0Gdv8Z2GKtiHSnOqeA6A62mHIXtEZQXMtayJB0t5qI60Q0AdFSABcTffrUEXYsGSWt3R6By0DUtbFx1XpIuBHWxXGjqmM5SFif49pVNfED2LzgEfGtUNpjayPbLUCQ5yILclF7Out1qxts/WBzhY9wjw/Pfn9yUT3yDlG2zo1G5aRmoPiJ4GJAjpaAr6JtelS8CxYN683KNuA2vdatCCgSTkUquLJ1pZ2mOZhwU0McNOaAhevXuupCHaQYYLiWY0vK5kAu0kdXV/sepX6EIYo6pz5XgXx19gHlRmDYxy+YOTSvvyFpQaBzMTuC1n4/ObKQFQ2dO3RaM22LX+STjMHQqbP9BmeiNAWwRY7pwB6YW6exIxgDuLHRjrrsXl2HyxYDiG5AODhwAliXpVrEr+ik2Zb08fdfphF29Uqo6T1hMBFuMbDrmoqOklIiEREHsGOgJk9boWJIyLEPq7VscqyaLesrYfY1Dx8cKd3mbwGueRoILocdtGEn8oOa6eJzDsW/BGGVg51qOI10byyHGldTs8K9YHDyoNySBYLJT8TqJDHmMpJbrDwyRVAfzYMAyA9gnLCvyOVYPp+YX+cZGlYh+b9+raFAjQcbcgQVA0uEJup0AO2jyOaNL6NkaoKgC8fBhTfKQvs+AEXG08U6t9EJHdWQ0614Cny+Bc6fYQKdBszLsjy877Tmo4rwQLs15Ll0e437rCyxlBHXbuQUnok7muVSzvQNFLnUksVZVKDCL+zN7P3oJK2buB/fozp6BhuMV8EjfdH8fC0QCotcCbNgpiQP2BhLqCBdIQt7EQBl1DZHOy8M5nEr5EtfyXudCMZdJl01rDI+XXfgyMQ7osPCivuA8EQi0fdGThFqhw2H4NQA50uYCH9hBMOfqqOwv/HJ30/W8lYbyymHPRCwihSDbZ0sG2IDskJMOC5PmlsSV9+TkhQq4k/y
 /n6WQ0xU
 GyDPKafaqSVyn6aiKfRfX/zMZo0p+1b7mNyG+G5qyUW0f5zWDXXQjf73/kckwY8OqJHP3bgNUaLBj5IcIwM4vqhax9ytNQXIfhzZfEBpgTFHTzfQ+E4hy3QAZ4o2RmRiqMhjN6M/ahXW/Q2qSfvUT1CMzAB0dj+3Vz5Eu+dwYmAYjvhH+PU6zuFAPz+NBul9y9W5XnXGWxDCIkJ4y8j0+cXRV+dHPam54AVKy4ZOHoZwy+DalsAqFFq6LQKrb+ljUsQNbM5PvYK3fbtHyFitu6E6QGzHkbabNfp99XfaXomNAmoTw9O4/hAaM38aJbxLnUsywqwA34LbdoEiBndXqnvG+Nk5ZObapeweW0XZBjx6dA61qPUvanUuS9ao0tq0u4lW+vagCcaT2TzdlElZ8GoQ+smMWO8eJ2ibmG0tdTmksMvgNUNxMfaotAdxyJeDl9zcJ+1iI4fcdQW4fo2K1ZdpcEF6af+QRgiq9BTgMdkXgjUw9c0wmaMnuZ6SsSV1zQjaySp3IOiuXUwULJvv9zSuunqrH7PR0ydV8lNHQkMojVu31emOrwQHmElixQvlD1Q+caH2jEk+50k4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/11 16:39), Yosry Ahmed wrote:
> Currently, zs_free() acquires and releases class->lock for every handle
> in the batch, even when multiple handles belong to the same size class.
> 
> Group handles by size class in zs_free() so handles sharing a class are
> freed under a single class->lock acquisition:
> 
> 1. Resolve each allocated handle's class index into a local array under
>    a single zs_class_lookup_lock() / zs_class_lookup_unlock() scope.
> 2. Sort the array by class index unless it is already non-decreasing.
> 3. Walk contiguous runs of the same class index, acquiring class->lock
>    once per run and freeing each handle via zs_free_obj_locked().
> 
> When freeing a single handle, call __zs_free() directly with a single
> item. Otherwise, process chunks of ZS_FREE_BATCH_MAX (32) via a new
> helper, __zs_free_many(). Mark __zs_free_many() noinline so the 128-byte
> batch buffer is kept off the single-handle stack frame, avoiding
> unnecessary stack usage and regressions from zero-initializing the
> buffer (e.g. under CONFIG_INIT_STACK_ALL_ZERO), and is popped before
> __free_zspage_lockless() calls into the page allocator.
> 
> Measured with batched zswap freeing enabled on a 48-vCPU Sapphire Rapids
> VM (2 MiB THP, zstd), comparing against batched zs_free() without
> size-class lock batching:
> 
> - 16-class munmap microbenchmark [1] (256 MiB/proc), plus a modified
>   variant placing each process in a separate memcg:
>   - shared memcg:
>     - 1 proc wall time: +8.5% (13.39 -> 14.53 ms)
>     - 16 procs wall time: -10.0% (109.23 -> 98.28 ms)
>     - 16 procs sys time: -15.6% (1441.6 -> 1216.8 ms)
>     - 32 procs wall time: -8.4% (207.34 -> 189.92 ms)
>     - 32 procs sys time: -10.8% (5921.0 -> 5282.3 ms)
>     - 48 procs wall time: -3.8% (301.45 -> 290.00 ms)
>     - 48 procs sys time: -4.2% (13422.4 -> 12859.5 ms)
>   - per-process memcgs:
>     - 1 proc wall time: +8.5% (14.77 -> 16.03 ms)
>     - 16 procs wall time: -19.6% (80.41 -> 64.66 ms)
>     - 16 procs sys time: -31.4% (1116.7 -> 766.0 ms)
>     - 32 procs wall time: -34.9% (152.81 -> 99.51 ms)
>     - 32 procs sys time: -44.9% (4511.9 -> 2487.5 ms)
>     - 48 procs wall time: -37.8% (226.28 -> 140.84 ms)
>     - 48 procs sys time: -44.9% (10178.5 -> 5610.1 ms)

Folks, I'm traveling next few weeks so don't expect much from me
in 2026.

[..]
> On an uncontended single process with 16 interleaved size classes,
> sorting adds +8.5% overhead, trading part of the single-process batched
> zspage freeing gain for the multi-process contention wins above.

That's painful :)

