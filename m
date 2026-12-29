Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B1E1606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 08:42:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=KvRRJtSp
Received: by kanga.kvack.org (Postfix)
	id 5900D6B00EF; Tue, 29 Dec 2026 03:42:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 540996B05B0; Tue, 29 Dec 2026 03:42:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 430B36B05B2; Tue, 29 Dec 2026 03:42:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D14BF6B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 03:42:42 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id BACCB1C427C
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 08:42:40 +0000 (UTC)
X-FDA: 85596379680.07.A72AF59
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	by imf09.hostedemail.com (Postfix) with ESMTP id 9B024140013
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 08:42:38 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=KvRRJtSp;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf09.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.53 as permitted sender) smtp.mailfrom=mhocko@suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798533759;
	b=qO5jBGKRREU0HjFLt6crEiKaaB58dXPCAsDeWWJbhCzxHYeXNJhA60kL4e+JvO+RyZwKEk
	MaK9f6GyqH0nxkA269az+pbF5mYFmrHizcGLBBssYrkhDtG2B8ymHqThWyCX2uuzOlyZ42
	d2f1X3u4UHwM9KW7nb944N5+bHiyloY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798533759;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=H3x2DKv2LM0MRMSrVGStqt2GmcBvzo4j6OPgXiJRAUU=;
	b=qKStriPvKLagbJl9RLRc4laJ8PaFaUCd0H+7AwDjx/gSTodwQ1Kj2uXFAEIjkn+d3NxpgY
	g3twkCP17ukP63Uek2IzQMOgZS7Fo+VV1vjNnSaTwZYWshkQuy/wu2gOU+2GxTMe2l2RFG
	EFd4nmVo6rSfGek3Z8td8ppMiPWeZBQ=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=KvRRJtSp;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf09.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.53 as permitted sender) smtp.mailfrom=mhocko@suse.com
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f15bc78cabso1930682f8f.2
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 00:42:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798533757; x=1799138557; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H3x2DKv2LM0MRMSrVGStqt2GmcBvzo4j6OPgXiJRAUU=;
        b=KvRRJtSpB2Z0xMCQWFGOK1k2p5JZueeRoamnWvqNAvDk3BSZXyF0S+USK5VfPIF/u3
         3Z6MEcYwzK9UAe3FN0PFoCrOfzYUOtr0ftHqOb/m8yxJcTm4/FNJFUzU+O3ZZ47Y5yV1
         DWQu28SlmW0H/k2pn0cxlzaG3J0TQoaM4HLI/xA07v0tQ3yiztL5rsxQDagRkuXxgZAj
         5ZXU5hVYO4h0zdcO31kOEwDWJnOShcQ4YNc5L5lqIyegIV+r2pyMNGRoqaJ+4RpvHGFt
         +1zBkqPG+5p4t/2mX5najXW1fLg9+VNC9TzSDOWFbUQytIP6I+WCkdXBLfDyaOjkIS8M
         C18Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533757; x=1799138557;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H3x2DKv2LM0MRMSrVGStqt2GmcBvzo4j6OPgXiJRAUU=;
        b=xMJ3wl9yRc9r0sW+FOO4O9OiCtGNo3eh8oUTRdxJ3fXDaxsp2CCngazLPhk/1DdRtK
         g+F2uo1hjlXKI1PQL/AU+f3rULm6QlN2I9CnKvTKRg7xrFNI2zjbY1hIL5sQjIrFADgk
         kZfTpKVJMUKToyLpaYR0CH28p4PBy4JBAfsy0VYEtpzrjeAOLdabcdO0gxnB2Z4F2hm3
         PbKQ0xlnx1E6+VSdJr/WvTJpxNQE2Bd3Fq8nyIkIXjr9IH9SSNp3PfMFDYjghwg9cgvu
         anF26DKIzypbrbQrXJDYnyHfzlmiDduygQmJaec/5+qFHfbthneALc+nku9uysgiQIi0
         djGw==
X-Forwarded-Encrypted: i=1; AL+hErFyT1qg9CETqcQ7jabzujkYwAlJIPhUMSRkyCdSYYkX/nI/Ln+sjEVtoYRArK+2zJjwbLi4c6ehJA==@kvack.org
X-Gm-Message-State: AB4q+uGvBRyoBjOAw8eD9LIa9BFywt/BShkSyGSyZXgEWFdGZuhph2YZ
	SaFprfrZhGNFthUnPMLWz21ruXiKV4yZmUNh9c1S4NkbZtP4jyaYX3jMw7H3x2eAfMs=
X-Gm-Gg: AZFdTZd8wcXjziZkQgcPWVBKY4YDbquLNpd4paqr89TvOqk9rA3VgZoLl4ZhoCcB4vm
	Q5KMTTiPFU85YNIfosq4MyiW08/I+ZTtJ4jhIlCjV4kBExtJYgX+Atr4feeEvgGHxGGVK4borZY
	3NI8SYPovbQ/9v9TRW3G3WdTSc8P0umSD7hEk9BgAptmFivztP9zniS9BHbXlDeCovAEg+qdWVM
	dCnCQlZkShRKqUF4N4QgLfnrg4l2AnIRuR0XfVPj3hBAlMpjv7aM1iWZpl4GKPbZ8ayFOn0qV/8
	t8sVALc/B8r8qwZpSRm5x/NYydrsp9iIol8GIUPKQtzDYJfgIUxkptmwyf0oAM13ql/rb7XJBgG
	ZxTDfOnoWCniXXgitYkbi+CQjp/nXyVgfm7+0j7LSWUleXC+dgbD9oj1HfNuLK4SC4qnrF3aBwQ
	jwnbV4JY09IP8UBoy8EoiA40m3oF7SiOGs9XOMkY4dlPV96rl1o3UJe5fGa+t6Vj+NkmOeYldZR
	UG89Wl87l8X9VZZTZ4Ba+sd0EZb1msBsRQ4Yc7CcaAF3qZxRxEhXCdPxuq3IXBUvwSe/HVXYzFF
	LD+zZmvCcNHPh+gDNDpUB6PtJPUJmFYJkQYs7mmE3XNqBSaaowv5iRQl8levqg==
X-Received: by 2002:a05:600c:3507:b0:4bd:93a4:5101 with SMTP id 5b1f17b1804b1-4bdcf8b9125mr359305455e9.28.1798533756928;
        Tue, 29 Dec 2026 00:42:36 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm409627575e9.3.2026.12.29.00.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 00:42:36 -0800 (PST)
Date: Tue, 29 Dec 2026 09:42:35 +0100
From: Michal Hocko <mhocko@suse.com>
To: Roman Gushchin <roman@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	David Rientjes <rientjes@google.com>, cgroups@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH] mm/memcontrol: cap mem_cgroup_get_max() and fix v1
 underflow
Message-ID: <azNye9WykvCsSPzI@tiehlicka>
References: <20261228233155.4193992-1-roman@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228233155.4193992-1-roman@kernel.org>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: dohbdnkih9mggkdz9wt47ph4ts9d5uu6
X-Rspamd-Queue-Id: 9B024140013
X-HE-Tag: 1798533758-136215
X-HE-Meta: U2FsdGVkX19yjLXixBtFyS8ilKCD7++0V12j/JXaVxzW8bIG9XcioLQTRsKN+wIkTRdL+ncLSikwNBKQTcTSWacT6nTA4N/CDaLmrUNQu0cjx5Sb6AKszI8d1XFzTE/LjSUsaIDQMe0hsj13Tuz2VmsSRnj4Pv62CovIiRpCA57+wU6E+tLfRHh0KXL++CsWDx+FVJv/NvcKKd8lbbfCS0QHK6to6w7dLrcq9EfFLABIcNxInqG5bSHrKVzsse5dK+EyU3WdRo0dIsriti4xqy3bLAgwh1UC7uCNdNxwOtP8a9Q1H3AIjbseRiab68TvU3nIoMlqbellYJF0cAXWGqIMtqaS8xpHjIW6lMfkR04e84CpnSBq5hh/4VQQNbZE1pTQ4EaIpvNmioK2vnP4SjmkVcT+fw7pvgwgJdahKDD479rSoKCGAeO7e+/J6O6MiuWvI0WumSrWmCTP+Yp7/2Slh30ADlPEYEftV71YQFJ8g6CKJyVE8tZiQIPta+rojVVgDG0D+2b3ECzg2VpSDQg6sIhGF8J9tXjaN8TyS/qg9jp7Td23xmmZ2Bm27ubpQdXVFHEd+h845ln0qo4egw6Rc3neKOPxB3w7E0ERlbXIyM/8W+5RZHqgvIVYH5IaRbGZ7CzDZMtgIK73KVbsvk9GLXu7NM1pW4mDbe3ZD3ihuy6j/2hF2cnpmGX75qKNJ2QM2JRwepCNX1yl318K+3TJ9e/TidoMNA0ZThIg1fAAbfHRDZO6f/3XuRWnug/tnycwW9sHVkXrcS2Y4LNewR1d/8tUn7aXYeJtfI6fa2e7iWA7nDUXD/xB3H+slLYEqkfc44M3Ct1ERuY37v7GPALTOBO4Js0eNjSS6n3tMxFsKNlQwmDluaY8ikhEpEdAeOE1Rx4p11INEnqoCsbYUrJJzGsh5zFPVvpKqbF8mYSSG35DyTrey/hSsGkIT/8huH0CZaVwBaB71TL+632
 jJ08T8Mk
 vH49CAQVjnMnA6mCgVlVzdiVPdkNx1XHZbW06PM7vxF5mtHIQVw3ts0NhGOECgNGLfVOL3E7w+pL45f3L2Y+hOeDXDcuSNv2g0DEWXs7Hu+2YAjNO5JjeIrgac1vAoxcHg63gaitNhVTaGgkF6GCs+Zaz03ZL3k7472/7CWCZmy79YZnmXzeZ49MzuoXXfWPrI0yIET2MoRaMafPxuKH2eGmx+bckqDMNTTugjKQBF//Qh1GCtZ6M4DZ8DOloLiWdjxX7qjLbG7LsP75LXUKdkH18Y1Yi8jYdLaK/uUSNnhfDKf7iTGWMJ9qli2tawAVH9JdlI7DYedeL4XKqOiavN+qay6aaTAWF5q/wv7I9Bsp+DTKxQM2qVIGqTND1Q12ybAc6np/KXm94JGE+ReRDsdX7UP/dfSDXiJwmkugJ3yi3YCgKmcI0G18rDIpgfBFGlLqFv9J37Ikbixwte1cH18VlUGCKGXRwceAkzgrqw0x4rboswfnLq05pErQnA6ElmjT+yRq2YGGgntmtPy2jkPpjE1Z5z4lcifaqlcY88rX4G8ssOYaOGxh1Z30b+wODayaMCYYtUqWEuy8JVB+7njn1IcMA8DVy9KF/lKn1Z5soJVHG4IBzazbkUSipIVfyYWzLwPqiRVB9Dgt391yZ8w168yDnm+EM26aOWRmRj9rjAV+oz2OBLf3iesuJEH/4sXUExgqc7O5P8ZA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon 28-12-26 23:31:49, Roman Gushchin wrote:
> A concurrent memory_max_write() setting memory.max to "max" without
> oom_lock lets mem_cgroup_get_max() return PAGE_COUNTER_MAX plus swap.
> On 32-bit, PAGE_COUNTER_MAX is LONG_MAX, so totalpages exceeds
> LONG_MAX and oom_badness() can overflow signed long or wrap negative.
> On cgroup v1, READ_ONCE(memcg->memsw.max) - max can also underflow if
> memory.max and memsw.max are concurrently lowered.
> 
> Clamp memory.max to totalram_pages() upfront and use
> min(memsw.max, max + total_swap_pages) for memsw accounting, matching
> constrained_alloc() without counting unusable host swap.
> 
> Fixes: 8d387a5f172f ("mm/memcg: simplify mem_cgroup_get_max()")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/r/sashiko-outbox-290723@kernel.org
> Signed-off-by: Roman Gushchin <roman@kernel.org>

LGTM
Acked-by: Michal Hocko <mhocko@suse.com>

I will push it to the memcg tree in comming days.
Thanks!

> ---
>  mm/memcontrol.c | 16 ++++++----------
>  1 file changed, 6 insertions(+), 10 deletions(-)
> 
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index d2f747b0c561..def1a3e93376 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -1930,17 +1930,13 @@ void mem_cgroup_print_oom_meminfo(struct mem_cgroup *memcg)
>   */
>  unsigned long mem_cgroup_get_max(const struct mem_cgroup *memcg)
>  {
> -	unsigned long max = READ_ONCE(memcg->memory.max);
> +	unsigned long max = min(READ_ONCE(memcg->memory.max), totalram_pages());
>  
> -	if (do_memsw_account()) {
> -		if (mem_cgroup_swappiness(memcg)) {
> -			/* Calculate swap excess capacity from memsw limit */
> -			unsigned long swap = READ_ONCE(memcg->memsw.max) - max;
> -
> -			max += min(swap, (unsigned long)total_swap_pages);
> -		}
> -	} else {
> -		if (mem_cgroup_swappiness(memcg))
> +	if (mem_cgroup_swappiness(memcg)) {
> +		if (do_memsw_account())
> +			max = min(READ_ONCE(memcg->memsw.max),
> +				  max + (unsigned long)total_swap_pages);
> +		else
>  			max += min(READ_ONCE(memcg->swap.max),
>  				   (unsigned long)total_swap_pages);
>  	}
> 
> base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
> -- 
> 2.98.0.rc2.307.g244b56dba8-goog

-- 
Michal Hocko
SUSE Labs

