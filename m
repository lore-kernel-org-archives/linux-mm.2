Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C0C8606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 00:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ruNSephz
Received: by kanga.kvack.org (Postfix)
	id 4A2AD6B061F; Tue,  1 Dec 2026 19:46:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 42C826B0623; Tue,  1 Dec 2026 19:46:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 31C666B0625; Tue,  1 Dec 2026 19:46:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E88C86B061F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:46:57 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5221116014B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:46:57 +0000 (UTC)
X-FDA: 85497203274.16.FF0D8E8
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	by imf11.hostedemail.com (Postfix) with ESMTP id 709CA40009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:46:55 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ruNSephz;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of xueyuan.chen21@gmail.com designates 74.125.82.180 as permitted sender) smtp.mailfrom=xueyuan.chen21@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796172415;
	b=5ofXgZSYZqN98nUr1L07q/CtKZVN1u8iBHnQrM74wWfojgRq3mQK6QqPzwKkeNPixftGMd
	RanccA9Is/+80jVnRTPZbYU5Kp7Vaf2uCg3PYpzjSEdp4NMv5rIQFMghO7b0AImJrilDje
	VhZXYmsuJQiMmmINZ015GFnHBT+15CM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796172415;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=URAVPnTob0i9dBxyjUFed2iDrMYVnSKUOXIxKjlPS1U=;
	b=SR6l+VGswez6bBmcIAbc8U4nH905INEbqIbDEDiNWvXJnT2BfsfeLQm1uUWIS2dfK6NQ5H
	YmHh15laKVXWnZ/0Rl5UDif26jcLsqxBPMVz9IecKrS4ENLT/1p/MEbNEvz6npMl30SWna
	b1tkAs4FYt/OUcmsjHMmp6YElDWIMus=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ruNSephz;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of xueyuan.chen21@gmail.com designates 74.125.82.180 as permitted sender) smtp.mailfrom=xueyuan.chen21@gmail.com
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386d36ac055so1139119eec.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 16:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796172414; x=1796777214; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=URAVPnTob0i9dBxyjUFed2iDrMYVnSKUOXIxKjlPS1U=;
        b=ruNSephzkX1B9Ialdd6tl55aY0GQbL3nbHiZCgW5t+Mrmwjp1xxJ1ySnIpv9JoBcMB
         LqeHxT6J0LMsTv69dKZ7Bl/EsQdXmr/SXYMMMW4+myZ77B0KBTRzn2sgxNAvh2REmfuv
         3I+R54DtTQierkN2JVAiR75IdCEGKEQyfvS2tcm1ZrCzytR44OLNTsjCP16ySqJd8zlQ
         S8jkRi0PDbvuORyCPwykifivLz2e+9+rg7geG+/Z2dx9NPCsLA+im2sNRlCED4i7EoEc
         jcjdzPtoiFyqARCj/JZlBtMMfGM0n79U4ArnU4PxHKGE8zcLqeNKZo+kBs93xlfpPDnc
         v4mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172414; x=1796777214;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=URAVPnTob0i9dBxyjUFed2iDrMYVnSKUOXIxKjlPS1U=;
        b=OLS98YrTve3CxzDUYJdzzLj9tyjayOir24kvwQG7XyWfl+koG+z80mn6C7QpYeHZtA
         L+o9LIz6EtP+xTq4wBLgtar7RdYukwZCWWxh4NzqYgPxxmXN+fuyulnW4iBofh+N6FRZ
         VuXtgGu+HSU6lh0dgMN5fPUYXvz5QkDvQBFL7vZhTPiXDJ3iBCMcb8yQtwOYo+g5hbez
         ULleUWo3p67V5v93M3peui1NV0v+hcxmeYSfQqy+5+iFdGB22GWnmXRt2tQQw14fe5JT
         Kdg80l3rsGaBJuaoIhURdheV/zmPRYxb+ngRuBPsG385HLULSth5GymH7u8v/NcaRgTd
         nTiQ==
X-Forwarded-Encrypted: i=1; AL+hErGjBbib/fkEkMBa6f/9Bnpg0WZYRct91bJZjNjimbBXZjdIL+UtE4XztTD0vThPE9M/84jW8CiDKg==@kvack.org
X-Gm-Message-State: APuU4Z+sg9vFBwHmLiCIhN0mDm/Yxxh6RAWPLtDFt7mD6f85R3Ozs5oW
	IZDs3b18AE3HaY6DC8ZbHJkqfgxmB500pKiJSN5+ltkL8YfrPpkLmNht
X-Gm-Gg: AZFdTZfGkWD6m43+HRPgT6Y6CXKm3raNNlaLGpuRVlx0DS4AYyaVp73mwZ4JPRFZLie
	lq8ylJWjBni2TT03BRgM7SiS+y5kJJdiNVRTukp2oFwLPwJZYURxV9oexqy9QBVVuAvrC7F/wdH
	r2NXOq4iGJwtipKDuu1R8MQK4FZFVF8uJCSvaVsGq5fr84Nku7HQqHzfdFuKAcpUZJoN9Tg8kCN
	g9xPfSwrrOk2xLcI8LH3QxGxY8W7Z0+Kw/gpoWsGbCdOF+p5V+JVML4N+d5MbTzvt3ZsEnHJy6S
	HOQI2opZJznz5RIXl9u5tsHK0Mp2oS4RGH0oQC82Sr6p19IhjJb0D4AuRwOiLqKpDsOjEVZP/oK
	HqAESLck6v+pp/nbxzoYNy1oKGsfUiBW0imrwniu3tj5lrsXZVO2XtMZ9ga1zEtQR6cm7s/5KuB
	dnywFIjJi2Al6680Fa0rE/kqQSp83op9JqzK9O+badjYA1GsK6JAORoF800dVCGmo1ahr41A+oM
	79aZ8nXXDJHx3WepmOgeu8dqBzSqln+H1qOg2iSlv9Xomh4nT1Kol0LIdgEPgyj0f11gDcUReBb
	FfZxtyyLNQFiNYFiFdJY+fx0EEnynDJa/VGF/PCHDr10VnBixr2Aj1ooIMv4vwPAVqw=
X-Received: by 2002:a05:7022:f516:b0:17f:641e:7f6b with SMTP id a92af1059eb24-1b556850c86mr49698871c88.1.1796172413957;
        Tue, 01 Dec 2026 16:46:53 -0800 (PST)
Received: from o6.lan ([2602:fce1:44f:115e::])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm87300204c88.1.2026.12.01.16.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:46:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
From: Xueyuan Chen <xueyuan.chen21@gmail.com>
To: Chris Wiseman <chriswiseman@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Minchan Kim <minchan@kernel.org>, 
 Sergey Senozhatsky <senozhatsky@chromium.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
 Nhat Pham <nphamcs@gmail.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
 Xueyuan Chen <xueyuan.chen21@gmail.com>, 
 Xueyuan Chen <xueyuan.chen@vivo.com>, Barry Song <baohua@kernel.org>, 
 Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
Date: Wed, 02 Dec 2026 08:46:47 +0800
Message-Id: <179617240731.1264751.12816850511510649606.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Rspamd-Queue-Id: 709CA40009
X-Stat-Signature: 9jkcxe6di8n7re1gqzu6zwkekcxjf8an
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796172415-157409
X-HE-Meta: U2FsdGVkX19u8ZoyzVN5RLfHJhjshxQyBxdV5IIFkJS0YyWQrQnu3QzWuKQBzmRttS/bjKsa03bgBL8956czVfXbob22MEX1BloI0YgE+nZfvn9UZsGc84VhKSfl5eHBJgEtY3xocNQd4ojABfSejJKcNHiEwVRQP5v5Mr+FfDbBzgdXZu44j6yoJhvQZiSWJotp1UsP7B1OuqNPQj46PZQvGIP2harw5+y6vKv1ATiAgp7BW6OxxdkE0lsE3IrIHYfMakgcJjmGq/9RLd5UBs16JUM+s4jP/hf1Hjcc4MReap8XjFkW9t5/HnmkUUAmxgdDjbrFvadD0XOSb4cDfdurQWBuFIk6I83WUmbTAQDImosuGA0pCkoMLZO80WWzzvc+/3aWcH3lwJAsFJFrUsRO9RguMwnjLqbCYb0tq1/Lh+aKamXVFv4HpL11UZgsXRzirVZAng5cm2KiScjGrOoGqOUOvcsKO3xAuu1hynNy+enMmZwZOmiAcMEMGhzTy1As1r+GXWOlStS9O4o8NUTON+2I9trNrM41Q0oT/PSRq8LzG+LIifr++xDOl5SJb3G1LCI1pEfzKDuyv5Cz22/FvxT2x6I6GqYswIdUNpNqO/16vBVn4DI4C6rvFxUx/063EtLnJaXp85mF7mwdZvPAEZtIUCGB7McCh3nzoCfhcyo7NLZKdNah/OK6le56JDOtEJ6t+K123fVuyT8xgmDN9NIaIehlIgJLMLzvdYVwbwnW2AhdKNFXkLLIAanHFXH6pMv1ZKV8pw63dc+tThCGUAbdkn992jMMaLxHWyoKvYUV+ABxPB+vbkOISHA3bbEUPpDnXzoPXL2tZR9RjMPiMvosbQ0U8I49v2LlXFODurdYc2VQ4KVw+Zkbljtow6voXPyKkbsWsZBjt5AkSeMDrlLx+sbVL2Su8mCVzDPgGh07u9onxXOQ9dgTARc2kaoPKF0YIxw4eLUnQgg
 8OFhG0Zd
 NgDvNNLN1EIGzZwp8Zir6FkZJp5uiIspKVCRFN72OAz6v7TTco8GMf6PfR3vD37kAyf5hoK8CENGGvQMuqc3p7hkRGPr/TVeZoQGJkAL5Xf6YcLxWurAyDjtEw4fO17KDvqcE0zEPEIB+8U6bCpD8xvF5wGseBvrikEYf1b7Wp4hNsqTZfKKavnnAN6sj9mezc6X5jYqM01HUGBVhO7HtCp++9hbSwAiciqJZErJN58zZ/7DO6k4jM3xckeEZ2HLG9+vOWzRX2ClcOzS9RztPQbH/TVaYrOFxB4GgEnyh3boASCDU5PAx4svjGFYUnjgBQ/1bPvTYBsSZEKa1VYyGe6288WW1M3/m8BpPOGZtntoMMXPrX1wBcRRYZ59TuaMutnQoaU36FkZpyKnHs46X491xqennNHz9UWsf87gmc8KMAGqEfFp2SsPMkRVcbo08FF8svomPF2G0ST58rdW7x/WgDciqakXKgwRLSfU9QcJyWKje0aefHZS1RMpdDUjSOALJmBlX4gCAj5FaaUP4aL4OS9cEQ5Zfj7JBCeJzYl379Af/+tUkbzYBaDDb5DW8C8r8F+8m9P8OkzeOnrCjfTlS/HAzSJ/7+HABBUeNTemfQw6zihAZrV3Y+sZTEUB6JHRPTycxQytO3sx1LHnoesNGwgIrSV9t5BOhI9Ux3PMVGccvOPewbiR8zfxfLRwQPb0cobBW3ZEreItgimAOWVk6oe5+2Y6s0um8UDj2TScWZgprRBa8mK5vPuP1h1AoEhdmSKxRzabSGkZ1TEAocXbytJu/Qv6hQxEOInaIk65HpkprcEAUfZ575w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-01 15:02 +0000, Chris Wiseman wrote:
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
> ---
>  mm/zsmalloc.c | 76 ---------------------------------------------------
>  1 file changed, 76 deletions(-)
> 
> diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
> index f263bd2b8d46..17ef924f748b 100644
> --- a/mm/zsmalloc.c
> +++ b/mm/zsmalloc.c
> @@ -38,7 +38,6 @@
>  #include <linux/scatterlist.h>
>  #include <linux/spinlock.h>
>  #include <linux/sprintf.h>
> -#include <linux/shrinker.h>
>  #include <linux/types.h>
>  #include <linux/debugfs.h>
>  #include <linux/zsmalloc.h>
> @@ -270,17 +269,12 @@ struct link_free {
>  static struct kmem_cache *zspage_cachep;
>  
>  struct zs_pool {
> -	const char *name;
> -
>  	struct size_class *size_class[ZS_SIZE_CLASSES];
>  
>  	atomic_long_t pages_allocated;
>  
>  	struct zs_pool_stats stats;
>  
> -	/* Compact classes */
> -	struct shrinker *shrinker;
> -
>  	struct dentry *stat_dentry;
>  #ifdef CONFIG_COMPACTION
>  	struct work_struct free_work;
> @@ -2115,62 +2109,6 @@ void zs_pool_stats(struct zs_pool *pool, struct zs_pool_stats *stats)
>  }
>  EXPORT_SYMBOL_GPL(zs_pool_stats);
>  
> -static unsigned long zs_shrinker_scan(struct shrinker *shrinker,
> -		struct shrink_control *sc)
> -{
> -	unsigned long pages_freed;
> -	struct zs_pool *pool = shrinker->private_data;
> -
> -	/*
> -	 * Compact classes and calculate compaction delta.
> -	 * Can run concurrently with a manually triggered
> -	 * (by user) compaction.
> -	 */
> -	pages_freed = zs_compact(pool);
> -
> -	return pages_freed ? pages_freed : SHRINK_STOP;
> -}
> -
> -static unsigned long zs_shrinker_count(struct shrinker *shrinker,
> -		struct shrink_control *sc)
> -{
> -	int i;
> -	struct size_class *class;
> -	unsigned long pages_to_free = 0;
> -	struct zs_pool *pool = shrinker->private_data;
> -
> -	for (i = ZS_SIZE_CLASSES - 1; i >= 0; i--) {
> -		class = pool->size_class[i];
> -		if (class->index != i)
> -			continue;
> -
> -		pages_to_free += zs_can_compact(class);
> -	}
> -
> -	return pages_to_free;
> -}
> -
> -static void zs_unregister_shrinker(struct zs_pool *pool)
> -{
> -	shrinker_free(pool->shrinker);
> -}
> -
> -static int zs_register_shrinker(struct zs_pool *pool)
> -{
> -	pool->shrinker = shrinker_alloc(0, "mm-zspool:%s", pool->name);
> -	if (!pool->shrinker)
> -		return -ENOMEM;
> -
> -	pool->shrinker->scan_objects = zs_shrinker_scan;
> -	pool->shrinker->count_objects = zs_shrinker_count;
> -	pool->shrinker->batch = 0;
> -	pool->shrinker->private_data = pool;
> -
> -	shrinker_register(pool->shrinker);
> -
> -	return 0;
> -}
> -
>  static int calculate_zspage_chain_size(int class_size)
>  {
>  	int i, min_waste = INT_MAX;
> @@ -2216,10 +2154,6 @@ struct zs_pool *zs_create_pool(const char *name)
>  	rwlock_init(&pool->lock);
>  	atomic_set(&pool->compaction_in_progress, 0);
>  
> -	pool->name = kstrdup(name, GFP_KERNEL);
> -	if (!pool->name)
> -		goto err;
> -
>  	/*
>  	 * Iterate reversely, because, size of size_class that we want to use
>  	 * for merging should be larger or equal to current size.
> @@ -2297,14 +2231,6 @@ struct zs_pool *zs_create_pool(const char *name)
>  	/* debug only, don't abort if it fails */
>  	zs_pool_stat_create(pool, name);
>  
> -	/*
> -	 * Not critical since shrinker is only used to trigger internal
> -	 * defragmentation of the pool which is pretty optional thing.  If
> -	 * registration fails we still can use the pool normally and user can
> -	 * trigger compaction manually. Thus, ignore return code.
> -	 */
> -	zs_register_shrinker(pool);
> -
>  	return pool;
>  
>  err:
> @@ -2317,7 +2243,6 @@ void zs_destroy_pool(struct zs_pool *pool)
>  {
>  	int i;
>  
> -	zs_unregister_shrinker(pool);
>  	zs_flush_migration(pool);
>  	zs_pool_stat_destroy(pool);
>  
> @@ -2341,7 +2266,6 @@ void zs_destroy_pool(struct zs_pool *pool)
>  		kfree(class);
>  	}
>  
> -	kfree(pool->name);
>  	kfree(pool);
>  }
>  EXPORT_SYMBOL_GPL(zs_destroy_pool);
Reviewed-by: Xueyuan Chen <xueyuan.chen21@gmail.com>
> 
> base-commit: d2e5fd43304200927d92c50ffa8bbe8420753f88
> -- 
> 2.47.0
> 
> 



