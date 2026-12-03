Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9F0B606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 16:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R3jaDqR0
Received: by kanga.kvack.org (Postfix)
	id ECF5D6B00EF; Thu,  3 Dec 2026 11:32:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E7EA46B05B1; Thu,  3 Dec 2026 11:32:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D1FFE6B05B3; Thu,  3 Dec 2026 11:32:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A85686B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:32:18 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3410DA80B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:32:18 +0000 (UTC)
X-FDA: 85503214356.10.5AC5AB0
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	by imf05.hostedemail.com (Postfix) with ESMTP id 2821610000D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:32:16 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=R3jaDqR0;
	spf=pass (imf05.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.218.49 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796315536;
	b=pprygv6Fqc3bJXqj6yA6whVDqNzw9yE/Rnn5NOMIq0eYMcNrDtnH+RpTzc4y+CTWQHlUwl
	DI2o09JlwM9vfyGCX0y4zQNbVLWc/U0sOSV51kgpMLMsggXki1hpiskTBjGof/upS8m61t
	vxlvr+Gjh6S2kjQTaYeMMGGBrbP2WdE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796315536;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7SUzx3D7meoveTDVf90yOHv62F+8qbOcodwoKguj9+s=;
	b=E2xvH9bIciN/u5UpsV8ocPcBh5Kwv+k50wEbhsbEqssUUlT1DKzA5sNAaZHA16faHUaqnh
	rKsXjb+gJuOR8SefZeGB0HkG2JceXyOIRVlS1HpjXZYU9yDszPEzJkBR5jCXIasCZUzQ5N
	BFFHs38rdV/+3R6cis/uZRrIKNzabSY=
ARC-Authentication-Results: i=2;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=R3jaDqR0;
	spf=pass (imf05.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.218.49 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c521de65d01so9005766b.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 08:32:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796315535; cv=none;
        d=google.com; s=arc-20260327;
        b=qdCB546vc5RbPzYu/I997cb6c/WzHuiFeGMAaFJH77o3rAprmnvCsVurLUTtolNI4G
         Sah2XxsE0z9Qvt6ibetvcicGe7wPrRtY1giiBcNG4xT6Lo+2Yd7SmY38mwZRI3LgqaDU
         mHWmEJd+p8yQLG7q4pxXig2Br5jo3K6pz13uMuVUa2x/KE6FedluWPhjs7BVqCJ8jeE9
         DJSz+Um92qafQEyi2bwUhBCN+2iaaJalPZmYOaO7rrwMslZX6rbKG6XNDDVp/WQuEWce
         5eu0zqB0MKHW8Plv6B9RHa7Hcijr6sn4HBRCDEcc4ZxAZBcAumPNxwAPrEUMmrk+wEFH
         V0kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7SUzx3D7meoveTDVf90yOHv62F+8qbOcodwoKguj9+s=;
        fh=rkTUw+xFr+WWmRGA+0zk6qxKJIMNv8pyB/XW2xHSzTk=;
        b=f3AN8pMQq5y10l28M0PXFH4iJnrd9FfwOT1RJzDZq51bQTsvnh0r/rSw5lJE/sirjK
         ekFndSJZpKoL5xmEYeRPAdI+9sxyjmgEZb+aXdVeI3pxsXY8w20j34tEASSiBeQT/pNU
         3d/tZLY0F207N/JsFYIAJ+pa1WYdoJCUkLRhYgPmJW3LBnOMO33CLBsTAqclv2McavmP
         nXUcoKxvuugSFIr5DdqZPCXwmFfsdPIKOORkOdV95rZpcN6XgjR4bG2HQXbcTi8DMXdk
         CKrYs6U77zw7GK2JEOD1TJs7mi0c3itwFbCORhXar82iHIo1QVI8QL1Nk3uHZODYJKfA
         KPWg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315535; x=1796920335; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7SUzx3D7meoveTDVf90yOHv62F+8qbOcodwoKguj9+s=;
        b=R3jaDqR0YTE9/LS7suco5AxAjP4gRspPf9fJ6cXX9Fvqb3/hNJVdP4DqrWowKlkBA2
         tOVMUNmgN6ikyguvaGAR7GxXsfVtawfdSoilccK3I628N9touGtv9LLlfjdT27KgT9cM
         TbLiCQnQ8bKhTyQjhJ8NflgInkaYgiWP4oipGiu8ffnuSL7ZabhfB45UjUPvO66LT+3e
         wctZW16vPYw38vROw7Z1hY7cvs2h3ov7YXV/x9ENIi8a/2KLlTIq2SuRchKQpNeVjnY6
         XJry8h3ZYD9pA8FGWJrbsAkalO5SrUsLgxpmk/Icur6l5nkTwExk2EJlULR14XtKTOuA
         bPAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315535; x=1796920335;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7SUzx3D7meoveTDVf90yOHv62F+8qbOcodwoKguj9+s=;
        b=ickkWVPQl0UlGuFb6fk8kKou+TRoo2UVofSkFLI+TE/VMzWfCs762C3UoM/Yp17S/l
         IP7ZFR8+NZuPSKJnPmmdFw1OraPAbQxb/XMDfkHx3aWhOqzmpPWaK7GPjzgF5Cfo2R9+
         /sOjPIusCyujiinA46ImoUkXtsneOZkwiBMW2C37j3rj+QVTMuatQqDolNhuxSKHxpSB
         EZ8M61pZvuB4U59hSlBny7b5NX0ZvLjVX+oyrvJkNrRS5cr7KCg42FEAKcPUgokzadC4
         rq76DGnG5Rj/dBDuLIdJ/rSw11eJhrK3j4Uk3hLF5Wmyi7hnWSyDWz34go/Sp4YaXX/I
         htiQ==
X-Forwarded-Encrypted: i=1; AL+hErEZHyTYNGOT9wlD0DIrOzwak618T3FC/wEUjL3U649NwWAKa0cJ2P05T0BE9p5/fEDZnOvxAVKsjA==@kvack.org
X-Gm-Message-State: APuU4Z/y/NbgBUlkx45bJ4pQhDJ3njKs0bS1g9FKE7HcsjjrrOn+QSso
	SGDRyRt9gzFm5BdNDQ3C5W8b9bajGxNU8aKnJAk2bmM8q4xrUkjTv2VufWJi0s6V1LQZuujS2e4
	99qC70Nedd0JtvZneFdx+fg8Zxx6P+SUaOa4t9ZA=
X-Gm-Gg: AZFdTZfJo77uCfHZDFuq9begUKaAs32UJXQyZwsHHzReOgbHMG5WWtZchou1S+H++FO
	LuyDDIa9dXHtV3SNx4FEiW3OAcDidI7MQjS1tGFrLQfpGzZCg0G8OAT4tlqWRbG1c1u6vjYNbV5
	X7t57WI5illK0MBPxpX+4uNy25MVzFikRDY1K9GyXelbJPW2HWNPbJzTQ8fHT9QmHMOPV7AdsQj
	omxWEYx42cD0GSv8Vs/+jzBLI4Lo2d9MAROlEM2RWeFjOOBjJ0L1EUr4mbOnCJaVutw+5pLeaFO
	i0TcfQ18SkD2LnpqoO+KxXXgX5pfrAK8be8QQMHA+60xzdm1KLxkjs6soZZej7XGNnCa+rxX4Wg
	CJBUYIzvyHR7wvxsT5828Ej8LqttQXqh0qcNk6gFpCBJfX6zm/4l6g+nzvi5y9BJnRAnrxFk=
X-Received: by 2002:a17:907:d0c:b0:c51:a221:b0de with SMTP id
 a640c23a62f3a-c51a221b18dmr2435728566b.44.1796315534686; Thu, 03 Dec 2026
 08:32:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr>
In-Reply-To: <20261201175729.790028-1-alex@ghiti.fr>
From: Kairui Song <ryncsn@gmail.com>
Date: Fri, 4 Dec 2026 00:31:37 +0800
X-Gm-Features: Aa3M54oLah79xI34z0IJk1FknpUqiF66v0THOIoSjLJUSNYTm7YpznFxizWH2oY
Message-ID: <CAMgjq7AicLjfOe5RVtkPCmzqNQSf+An+OzfwevkVUwxqyAT=Zw@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Alexandre Ghiti <alex@ghiti.fr>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: kqzsqdk5efenny17akfe7ujxb9h1ksad
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 2821610000D
X-Rspam-User:
X-HE-Tag: 1796315536-112642
X-HE-Meta: U2FsdGVkX19xfR86MhrnRdmS/hbwupg2yCIqKnmO3uEwuzsaqxtFpp0F37oVyo9t8JEmq9zP8m/9qmZKu9FuKuQ/cyQrijF7Mx6pMdjbf5Lp/e/vAUOcOUEX/vuFR2jd6UDGvW4laD8t/Z4S2Lwz+HjS7HTHDE4KBIsBMXWzCrg4llqB2UyhMJGml50DKC9lBh6rgx7hiK8xvFJH7yOBqkaENc8fCHVOPVjFbLtkKw6C3WvMwsYmlz+nGdDYJD8su7ZgPsL1nZdIrqPf9uOYL9OZOXPVmpJGDcbX0YRSByXqYL+XrlNcZzDe/a8s/QoTSFMaYV3nJS+oVthI8nNvaoIJM7uhTyeP832mhkZwWZwca4Fn4U5oTyVQ7+O7k0CIcq5BY/awn1FS7JBjdDRt9zwL3Mx3oMMlZvHtweHPfXKjiRApwv9i1RC0uJ7ybRZiYEguFdOg347VVBlb3+xjrBm0kJRE9A6jvDEX35/siM3Z/id6kqNC+VhOG7yEBFKedp2BBtGpJGHyN1EFZY0Lv1hTHKLIAJSgGeEhrPBsvyO1tFtvRM43VyB0MwBlEd+lRLb7F5IOy2XLhG1eTmQUyg6iwa47cI7CPMhN+0JuBO29uzX/a55IsTzNx5Yj+bpKAiUJvRlse2AHX/M1LJdtK+PbeFCqH0Uozrw+L7EG1qKdf4gIfqoGIwv8JIRV3UkOu9x0QErwNrhHCjECreCH7CCMDt/FaAgq3jQgBULeq4OGCVPLVNVpEK/Ks7X2mj1Wb71a7hpLGS+LMudHVNLF1AGU2WLnMKazorZWocJePZLC4O0zbGofx3PeooPjuqFUvvXMAHZNO5ETppB6/B1BahCDb/uwXOW/ChKOT0ZtgmywKYtZjTQ4o2hTI8+bWrrf2pUo5Ew/kxbx0dR0YFExvEhqTqID1H1WIvqSSZ3ZsUaVEySCoDJbhEQEbLg3RJcNEsPSL4h1VH1jwIezePU
 N51RDAA9
 DXhkOQeZ9eki17CqI14OLRiH4F41npCS7A5lVAf6nT1jlUSyaIwkFpvJBRXhu3Hy5/Ym4p+NtPP9y8UhLAiQ/0NewcYG9sziX9HvD7l2WoUrHrMLAPJI467VKq3VxL7xrXtU6RxGXIBghZ1RuCP/QBWOLhYS636aGCuuIxAiHIa0I8c6CGkEAEhJQPFqd+zKIQHRnO/LM3vK5vLoT6r13T033bTPanzyzSi7dJaUwMpuApR776IpcQypOcC/rUmomFZljQ3UtV7Kl4Hq/X36VhHaA27MpUiVoTshhA1U7e39SZP4ucNpbar5Ew5B/iq48FLra06XAQgBKywEFNqCROBwUR1mOWNhzqENppPSgupQ7CYFJ3VsSSyOsOx18CYO7qdFcOKew3w5UlYg3gpHwwbHgLDwJjdzoudahYlnVZ6VtNksouVlB7CTdMqgglc+YLbp/EEX19LaR45QotsKmjVaClc3dZKkYFtzV+gSOLs7veafVxxd8c4cFLfvq70toCSYm9+XyNFSZtx2cDs5HOhBCTbTXqzLjRDb7ZRrs0xteVvg40i2iT/dnobMKql3IoR0RRTKlujBgZg4tzsitLswdRThmJSKIR5i/LwT4433yf5UPD8tbD+lpRA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 1:58=E2=80=AFAM Alexandre Ghiti <alex@ghiti.fr> wrot=
e:
>
> When an anonymous folio is reclaimed, workingset_eviction() stores a
> "shadow" (the eviction cookie) in the swap slot so that a later swap-in
> can be recognised as a refault and, if the refault distance is short
> enough, the page can be re-activated. This is how anon workingset/refault
> detection has worked since commit aae466b0052e ("mm/swap: implement
> workingset detection for anonymous LRU").
>
> zswap writeback breaks this in two independent ways:
>
>   - Over-count at writeback: the shrinker allocates a buffer folio in the
>     swap cache, and the allocation path counts that folio as a refault.
>
>   - Lost eviction cookie at reclaim: adding the buffer to the swap cache
>     overwrites the slot's shadow, so the original cookie is lost; when th=
e
>     buffer folio is finally reclaimed a fresh, inaccurate cookie is minte=
d
>     in its place.
>
> This series preserves the shadow within zswap itself, without any new
> swap-table or swap-slot state. At writeback, instead of erasing the freed
> zswap entry, the captured shadow is parked in the zswap tree in its place=
,
> so it outlives the writeback buffer folio.
>
> Finally, the refault evaluation is moved out of the swap-cache allocator
> into the swap-in callers, so allocating the writeback buffer is no longer
> miscounted as a refault.
>
> Results
> -------
>
> Measured with a sysbench OLTP (MariaDB) workload in a memory cgroup sized
> so the dataset and InnoDB buffer pool both overcommit it, with the zswap
> shrinker on so entries are continuously written back to an NVMe swap
> device (classic LRU; MGLRU off). Anon workingset counters over each run,
> baseline vs this series, mean +/- stddev over 6 and 8 runs (runs where
> mysqld aborted, which happened on both kernels, are left out):
>
>   workingset_refault_anon   17.93M +/- 2.17M  ->  12.70M +/- 1.08M   -29%
>   workingset_activate_anon   3.52M +/- 0.45M  ->   1.03M +/- 0.09M   -71%
>   workingset_restore_anon     721k +/-  126k  ->    153k +/-   18k   -79%
>
> Normalised per transaction, the reduction is -34%/-73%/-80%, while the
> swap work per transaction is unchanged (zswpwb -1%, pswpin -1%), so the
> reduction is not from doing less work. The run-to-run variance of these
> counters drops as well.
>
> Throughput is unaffected: transactions/s is 806 +/- 122 -> 861 +/- 94,
> within the run-to-run variance.
>

Hello Alexandre,

Sorry I joined the discussion late again :P. was busy with a few other
things. But as I took a look, this one is really not just a zswap problem.

Swap readhead also suffers similiar problem and about 3 years ago I
tried to implemeted something like hold the shadow in page->index
until the folio is added back to the VMA (actual fault) and it worked
internally. Because when the folio is still in swap cache and being
mappingless, it's folio->index is compeletly idle. And given the fact
that folio->index is suppose to mean the offset in the mapping, when
the folio is in swap cache mapping, it's offset is swap entry which is
in folio->private already, folio->index then can be used for something
else. IIRC that's not hard to implement, but it might be a bit ugly
unless we find good definitions for helpers and structs and need some
smart tricks to handle a few corner cases. We moved away from that
during the rebase because the gain was trivial for ZRAM, and since we
mostly use ZRAM, we tried pushing that upstream, but it's very
outdated. But will something like that work better? And maybe we can
work on a similar approach? So we can reuse it for both ZSWAP / common
SWAP readahead.

Oh and, we need to carefully handle the usage of folio_add_lru(),
refault evluation must be done before that. For readahead and folio to
be actually installed later, we need folio_mark_accessex(). (This is
somehow related to my recnent work with MGLRU-FG, but for now let's
just use folio_mark_access, later we can use a flag to tell LRU that
it's a mapped fault and not a common FD fault, LRU_REF_MAPPED there).

