Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 388DF606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 14:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=U9F7fTIe
Received: by kanga.kvack.org (Postfix)
	id 4344A6B05B6; Wed, 30 Dec 2026 09:02:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 40B416B05B7; Wed, 30 Dec 2026 09:02:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 321226B05B8; Wed, 30 Dec 2026 09:02:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 5B6C06B05B6
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:02:57 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 457C1A0B89
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:02:56 +0000 (UTC)
X-FDA: 85600815552.14.C938FCB
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	by imf28.hostedemail.com (Postfix) with ESMTP id 32B8DC001F
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:02:54 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=U9F7fTIe;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf28.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.47 as permitted sender) smtp.mailfrom=mhocko@suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798639374;
	b=k3u+n68aRtXWFr9CIs1pNhWfy0+36sOn1QpzTYnMs6GFM2ood1lBfwoAKCbPAxw3FzxvZQ
	VP2irqWicEymCrvzPno3Xsv8HGINq7QvKbCYXj1qYoT+9jU7+guwO1Gh0qE5009N7jsbp2
	HpsxXhRbN6i8G+BbET444QM9Or2CSHM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798639374;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=63TCJKiEtrVSDwM0HX6vdo3otD4CP05GZBRBzCR+Y0o=;
	b=R81rOSQMRpsn0f8mL30lteCI5KOZzZnfYxOmEtiL/CG2nX3T11B+wcCp8wu63IMkPdhqZo
	LNBfgWd6C5TCOfwOzeWctTmPaGQmUxX5dZnZwxpnjK073qaqbl/Lawh+ZL5UqmL1GqxaCH
	BONRfULanI8lijnh+RJSeh0XDxGLr60=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=U9F7fTIe;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf28.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.47 as permitted sender) smtp.mailfrom=mhocko@suse.com
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so4335398f8f.1
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 06:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798639373; x=1799244173; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=63TCJKiEtrVSDwM0HX6vdo3otD4CP05GZBRBzCR+Y0o=;
        b=U9F7fTIeTgsjpqVCA7doOjIfAUf8xGSsh3zDgw41vlkykiE0pqnRk6toUbaH1KM5lu
         N7rm1gw9+bByfPxNrd7mjbYsKuuBcZWKEx+zzU9aEx5uL9x1Usg2HApOZoxJ2Z8dVk8a
         XsQB4L26o08l7eY84LlTVWxXXMcOZ90Oak5eZwIsHzeIOJiNPS1aMPrFnvHW/UZxNUOP
         qzPrImN1fq/lTg3Q1hPxMVWtTegEYjnfJfo9bFDlWxtOSMMDH6szmFS5M2HJtE2RQVou
         9smtUkjMpJyCKNOjxDBuFVso1makJrxRR4ivKa27nT72LuUbEs93vueThkG4nnxjeAlG
         NioQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639373; x=1799244173;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=63TCJKiEtrVSDwM0HX6vdo3otD4CP05GZBRBzCR+Y0o=;
        b=Kz9Y2rXvgDOPU6Rzwz3KsidaNcqPhUb7H573nkhOQhKJFymnl9GYIPwBksvYq7jJfl
         7VNYiMMVifk75iiOH2iuN/xnygbhdH+LvmIcVKghweL9ZYrtO//pz5kJ+iiSsbLOyhhu
         wvrsExZxvqbVXWloKpanB4kFQQnngP0mTOWIUIKBZAlx4NxBj1a8OTLF0mB5WumSIONg
         5hn25yuAK18Xn4XJjO8wYYclFYDcKVXduGTKN/e72DuN5z0vqTV6sZZ/8YFK6bpIaBJm
         AwUu6sp1qHFYLSdsSfK4rAELNT7IAnFBg/uqJk91yjGKmqpSRQ+xUZXBtyXqXWjHSoc1
         XOIg==
X-Forwarded-Encrypted: i=1; AL+hErHCvHeanXqXftgc8TRxk2UX7sT7nJoeAWuHMI/0epfVUfw5tTZ2d2vSaYxZEHqyAi7DyLjs2Ton3A==@kvack.org
X-Gm-Message-State: AB4q+uFnhEgsNKQiJokm90cv8zk9ZMEQLhVorO+eZmCqYPAgl2+jCEM6
	UT9GfP+Nh/a9X1WFDc6o35tMU+4GJJdXlzQAmrxKwKrWAIJRQ6Y7aJ8AKW8BkB5DuYQ=
X-Gm-Gg: AZFdTZdWAbNjze+VyCAspB8Nm9AgFqMW1Daii5kQaWICXm0O82ZnApUrDjG2qxMMc4a
	KUEGBHreiW60bbm2Wxcob9v6qdoxyYuLvSISoDP8t5ZwYB8LQ49romERt2E89+Bx9LD7mkZWApg
	b8qF9nM6WbkDcVTZkJzyi92WGFt+KmQ9VWgRX//vVogULBXEx8PX17LJEAECNd6vmS8LJASVcPc
	odCNGFSX1Yk0cBx64Ttfp6iuE8XgnYI+oCVK/p23HBgPiuKl6nDfsWNmHv2/W1QOWWVPPKGSdYx
	+agQw7Alp3oMiafyeL7gynlrTKNhgPuLATef1gHyY/4HfstNx13+mageemrKcDXiX9Mvw/4vNDd
	oHQB4sdXgrxeOyGfFYkmaG+YBqJutWmPA2P6WrogHHtmYhSzzepW+M2gsjn+RTGFktZVkKIohg7
	ni26NF78duET1YUZ7qvn2iSt4DTlHVEsZOsOictUBv7Kz7tNSgO77p5YbNvoKwCNUs2FF7uYt7k
	MVOmqk88nq66Yo7y5M6Qk7PcimailcVrYgV4MdvUWH43zD7Deih5cnHAitpRgPZdXh7lX65On/k
	2T4KZ9P6nXkc2sjCEQdyZ8laI4XVe6ehi6BJE/4YjZKp3cQut8HlVQUlnRUmTw==
X-Received: by 2002:a05:6000:3104:b0:4f1:4499:54e1 with SMTP id ffacd0b85a97d-4f1449955e6mr35559747f8f.19.1798639372806;
        Wed, 30 Dec 2026 06:02:52 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm69723813f8f.50.2026.12.30.06.02.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:02:52 -0800 (PST)
Date: Wed, 30 Dec 2026 15:02:51 +0100
From: Michal Hocko <mhocko@suse.com>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org,
	Hui Zhu <zhuhui@kylinos.cn>
Subject: Re: [PATCH v2] mm: vmscan: fix overflow in proportional reclaim
 protection
Message-ID: <azUPC9OSv3YkQx0r@tiehlicka>
References: <20261230073135.92372-1-hui.zhu@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230073135.92372-1-hui.zhu@linux.dev>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: g1hxh8a3ano84hujwnkxuiqjasht8n37
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 32B8DC001F
X-HE-Tag: 1798639374-733718
X-HE-Meta: U2FsdGVkX18HovqX7KqwaFettwiIFL3E6JiYBy3dvKQe4fKoNFdWRfZKhilXvvZQqquEDPGU2Sm9OIiC30+l23LVpt5X8x2lNPvur42wQ8zr49TXQFasB3YBYM/6ugdGBPGoqGT2KEtMt5P+Mjn3i5qf9zhDFxzwdjgJGY7RQhDeLJvKIwLcFRKXXTmPWysfqDkQ8wdQpF/YR2t3xneVokfqfvcNp/xzuY3JClRmryBT7GgYZ4f2vMZpK4emTtga3P0LY1QHeuqDPaMYOhdvQK1Zh1ikyoxl9LQFmsXDJo2bOEc3NW4TyGC6N5CAEmyzJKrbYet9iK6WMzM0HImMvUFZXKz9d2Go1cqYfgl/C5vKLgjTPmSc7z1ofiTw32PrgZAgW+/8fjSq35S61am++gu9gi79AJtjwd6cj1HRckPB4pBsC32/CDARg16roBPEq+JeilGGMuWmcBZA3/6Vm0ENLpC7wdutHYdRVpzgYoXD84dPhO7FSSOSnYH3ECmQBPvGs7cLwO/fEfGobl23tGy6ju7qCStT0Q9VaDN/MRpFqh8iQVEk8psWgBBJ20QbIzFnpQhhHCeOtnOyd9xYG82u3D9POsZ3PThbgfsi1woOkrMTNJSE8bF45tPSX3xYOuUnabtufT07NLdxdqpTpaqn37MYbqj4XgYU8g2QGXvlTUgXezUFb/CNEurihVwppOosuR/HrS0ZRC3ZhQYFtAT9rFeoRtsQuVK9ATYLl4T6/HUv7nWgFKbC8/4oHxo/FY5tf1hBewXmyn7PbH9h66rVvKKOlB97ogENOOhFBnz3ief69s5730yzuumNYcetFfMMl1by7iUKvTCAMsJ9LqBTb1qOJFrOMk14c0eSrgWDJHkOq7FJC/QE71kH+cKUV7kinTJJUeoQ1X1CCA/zcSwyYpVGtXZlDtEcAIMctkVQMUJiBZ1qVZGPnisZmqji4awIs5VCnE+TYGH9Ccg
 EMYsRTPY
 48UqGrPITaa/+jnmb2y1vehf0YJpb0VJSXMcpnsHJgEDZAVVBFlZMT53mN1t+dg5869X9BMlGijftNrutlA+r2zycGzfbGLzHITka4iqmMioa+1J28qCtxMZl4BeCVjrdY5gdN2V5G70Qil0FsjpPaS9mNjiEuUarVtM0MsBacHUCwYUgQ1ybuYjRMKR1+D9WLq/TPWjGO38dtEirvws0sptxvpfGWF9yWnmayAD24NWDr8sClixNuwo0pXyP9bT5A87vVUXfG5TWqMKPltE8AHEF+ltAUkEa0znZE0vZOKR+eQdbBt5y4eRosBpJRsVz+4CX15PTlNSqJtYYUv9Azu2pUvPgOsZGPJRwsXvQy0HpOPfpkK+2x/xC2/U+Bq2P547FGKjB8Q4jgcw6uPRgGFTzY9GNk3qxoy3lFyXphanQp014WZBaz/3wdV3FZpqzl8u/OtAdYTAYpfVG5H3XI5VxK/ur4G4NMRihCb1ElPJPgxPNk1W7ODQab7bd0+4mnM3p0asBoFm8eb7ABYguRPDpRo6insxzf9f+e+vIXRXn1umB8GNzZfZhj677sZrkph3KcqDqVumbQwshHBhu3T4+Q2UVcOnAHvnKYMAo01JiepBpV5BlJ20f1oERLMkt6tVe1Tdbm1CeO66hkrnIEFuviVfRJ+CAeKXPzf3wtd0TyrkviuPJb2mzAahOgRTGsosLJZNzPi26byH5eQ7Jv60KuA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed 30-12-26 15:31:35, Hui Zhu wrote:
> From: Hui Zhu <zhuhui@kylinos.cn>
> 
> apply_proportional_protection() computes the scan deduction as
> scan * protection / (usage + 1) in unsigned long.  On 32-bit kernels the
> product wraps once it reaches 2^32, so raising protection can increase
> the scan budget instead of lowering it: with scan and usage both 131072
> pages, going from 32767 to 32768 pages of protection jumps the pre-shift
> budget from 98306 to 131072, while the correct value is 98305.
> 
> The userspace-visible effect is that on 32-bit kernels a cgroup which is
> above its memory.low or memory.min can be reclaimed harder than its
> protection calls for, up to the pressure an unprotected cgroup gets.
> 
> Use div64_ul() so the multiplication is carried out in u64 while the
> division stays native.  Since protection <= usage, the deduction never
> exceeds scan and the result still fits in unsigned long.  On 64-bit
> kernels this generates the same code as the original expression.
> 
> Fixes: 9783aa9917f8 ("mm, memcg: proportional memory.{low,min} reclaim")
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
> Acked-by: Qi Zheng <qi.zheng@linux.dev>
> Reviewed-by: Barry Song <baohua@kernel.org>
> Suggested-by: Andrew Morton <akpm@linux-foundation.org>

Acked-by: Michal Hocko <mhocko@suse.com>

I will wait couple of more days and then push it through memcg tree.
Thanks!

> ---
> Changelog:
> v2:
> Use div64_ul((u64)scan * protection, usage + 1) so 64-bit code
> generation stays unchanged, and add the worst-case userspace-visible
> runtime effect to the changelog.(Andrew Morton)
> 
>  mm/vmscan.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index bd966d911f04..b2bd22250724 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -17,6 +17,7 @@
>  #include <linux/module.h>
>  #include <linux/gfp.h>
>  #include <linux/kernel_stat.h>
> +#include <linux/math64.h>
>  #include <linux/swap.h>
>  #include <linux/pagemap.h>
>  #include <linux/init.h>
> @@ -3003,7 +3004,7 @@ static unsigned long apply_proportional_protection(struct mem_cgroup *memcg,
>  		/* Avoid TOCTOU with earlier protection check */
>  		usage = max(usage, protection);
>  
> -		scan -= scan * protection / (usage + 1);
> +		scan -= div64_ul((u64)scan * protection, usage + 1);
>  
>  		/*
>  		 * Minimally target SWAP_CLUSTER_MAX pages to keep
> -- 
> 2.53.0

-- 
Michal Hocko
SUSE Labs

