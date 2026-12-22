Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9DEEE606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 02:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y2t/H2nb
Received: by kanga.kvack.org (Postfix)
	id 5FDE66B05B0; Mon, 21 Dec 2026 21:32:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D55E6B05B1; Mon, 21 Dec 2026 21:32:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C59C6B05B2; Mon, 21 Dec 2026 21:32:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 300136B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:32:52 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A39EEA9B47
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:32:51 +0000 (UTC)
X-FDA: 85570046142.21.4A3778D
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	by imf22.hostedemail.com (Postfix) with ESMTP id C5A01C0009
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:32:49 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Y2t/H2nb";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.216.52 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797906769;
	b=zUVryfoxKKs0SwutSVHCPCyZkcXow/QTpKsw+AsZBjl0NbBzStucXqF2/YV87RU8Wdw3sI
	pMU6o8VRfCpXNMNhQho5ckEvaxMq4LwZDt8nye532nLWetH/UwSoRE8lQgkWBC6cbqFAa4
	gpJYIzFg6v8nR+A5owgJyfSSsLMKQI0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797906769;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LB/I02+pFM5Lfs8XzhRD+FOQW0IGnvDIhFZ6Y+OdDdI=;
	b=AD9aEu6BMl7ev7ToBlHDAI7kTUtByg40cbKClOY3EsXsyDEAf0iLs6ndTA1xbz38201yl5
	BwNwNiU0pQBuXmMigMjD0x6F9Cp2+EqBNwxX+8E1oNWDwL7wZZYIH5OEwbML+tgZua59bd
	SgghrT5OaRm61vNVW97rEGYlqnCuy/w=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Y2t/H2nb";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.216.52 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso127951a91.3
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:32:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797906769; x=1798511569; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LB/I02+pFM5Lfs8XzhRD+FOQW0IGnvDIhFZ6Y+OdDdI=;
        b=Y2t/H2nbCJrH/OxxfS7fcPv9VJOZsTJFaepVU1nLVVbMVvIrVsaJizpiFbBOBMoTPx
         9xLmoa9q2P9CBQSliS+ubPp7hokkk7PwRA2nxm8HMt6R9Mb+GSzch5C+ADcUzVORYrzw
         LMpEIZO1SnfKBzTxPOJzAMgSJgJxDqQpO1qx4JdwVXOhA4rxeFG+XaJGYFDwX592YIZs
         bUWAlIcAb/SGV0GbeqiEblaAXEDKJXEbBPg6jNr/5NF0DS318LbXg1vjitQAif7B+aq0
         f5n0Sk97XYolKYzX7Sk8S3/yNTIsmGXN8iMO4IMChysc8oRUSFrZXsqzJi9JodkV3SLF
         AZiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797906769; x=1798511569;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LB/I02+pFM5Lfs8XzhRD+FOQW0IGnvDIhFZ6Y+OdDdI=;
        b=gDz99BRk2WYuutC5E8bkdFrF1RR22H2r9oh1OWg12VSKWQdDHLUtsKojr2JBM+ePaC
         tg4s51cFVtqLXb4nGBCRuoOUDiGes0zv35+yJEP3I9MtESpUbkZDeEO+KPLf5+ugNy3O
         nsPiO/ctyvyH4I7X2LX7vYK7Uc7EdCoRbp7fZhXh3HALBnTDiZAqVrhe8HBezhNOgKkd
         znIxB6pAnxURszMFZejc6Kuqu4M1Wn9nFq0g/I0T5gGoCaM6L0Y8E00FzXg29ZOLF3/M
         uN3ExX4FDd/F9m57xcWa68B1+nHBhZockqrWArz0TuYzY9vZii5sUZkywqjfyWUacDMD
         Ktgg==
X-Forwarded-Encrypted: i=1; AL+hErGIdlzcBTcz/8KiVMeIr65JUCY5gWcftUAzjghF4ZtnePTly5/RiT7XV/AORc1o0EUk6KAvYC0A7w==@kvack.org
X-Gm-Message-State: AB4q+uHuI7qbz757bRFDEfpTvMzm3QI0VH+kDO2q4ISYzCAzWzvhu7Yt
	+biMC5dRxf8yO730hovw1nBt/t+DnuXpKOFCgHcw+HU97D+32c6Hb551
X-Gm-Gg: AZFdTZfxVG0LpF6IeRjehRCt3txqz9HM1SCBuLpf/y48Vbyy91C0OeYNVZnJ3PYtDUg
	Ai+cL8LBJevhAB5pAbIlO7Iv6T9YypeD/ou+3kbq81LXZwOJX50K0q9QxRA8gJ0tBIwRcyHzDYo
	IVybcT65EhIA3PwCe5B+YbXMvqvY7gDL6biLrJz1vd/TrR3VLXygkBioJhzOnr9Zz53gCfod2jW
	Lu8M3eb+fX7L16J1W2hPvHLnFhtb3PpVmg4h16MW5qjL0/JEVwQ4EMpQUs1GC1xtK852LMbkmbQ
	S7XnTK8N5zQ1XMrf5Nq5EsPKJHuYRiAdj2f0Buppn2hmmgZW14Cs2J1AcHXjuRs+I6LrLwU8/fa
	877WBcUtwQG23x1iSnu8A/IU5siuYiYP1UToVD7t3Jo8n98fnIAg0L6E+N1483E/TwzvZtn2qyX
	uQJx6QKe2jgohp/mM/FBINYdI2v2dnuwlDS/iJQ2WDFGVTgXLJRKGrrll61IAnyghksDCY/gD7V
	+z81vrnnFwDlW6+ocAT6yJRBezrvczJltv4M5we5kJ7j+h8FnoVGas3BCy0OsciiLpiof745S8P
	dhhQwWGXHd0R57VVfKqNEsOBJZWiGaP/Fv4hQmEXkSBy+o2m7jXfJDAZGx0oKve5Nc2kdKsYo2t
	y0FV6eUk=
X-Received: by 2002:a17:90b:510c:b0:3ae:6fda:78b1 with SMTP id 98e67ed59e1d1-3bbbb7d2593mr650322a91.43.1797906768428;
        Mon, 21 Dec 2026 18:32:48 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98939a3casm9480473a91.0.2026.12.21.18.32.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:32:47 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Minchan Kim <minchan@kernel.org>,
	Hongfeng Chen <hongfengchen@xiaomi.com>,
	Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
Date: Tue, 22 Dec 2026 10:32:12 +0800
Message-ID: <20261222023229.57936-2-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAO9r8zM8N2mNL3kZnATcUSKhGbbOhFn2SAs=2tA5i+p4TKd8Cg@mail.gmail.com>
References: <20261211163954.2782889-1-yosry@kernel.org> <20261211163954.2782889-10-yosry@kernel.org> <ayIjmOQFqxfKdU8x@google.com> <20261217114002.82045-1-lianux.mm@gmail.com> <20261219080037.83640-1-lianux.mm@gmail.com> <20261219103917.15356-1-lianux.mm@gmail.com> <CAO9r8zM8N2mNL3kZnATcUSKhGbbOhFn2SAs=2tA5i+p4TKd8Cg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
X-Stat-Signature: wtugtwm4wx345znccfxmb9twrjiax5s3
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: C5A01C0009
X-HE-Tag: 1797906769-601712
X-HE-Meta: U2FsdGVkX1/21PT4PWj3AXgr2PCbK4OzaGaFA1gX1a7acukxo20bG/ctrZDCEJ0wiBkTuj7fXwGpi2b20ZudKFNqPFQeP97r9z5C5Ji92BZ/6EbSyIJ3ZVzXo+qmZwsHpFawM2+gHh0i7wT0PwMgWW80QSE6VHpU8RBCg14jLtlXc60Gtb/Y+aU8pmnLEw2BYPTUaDAZyuObHNoMAf2r3TPxAwQf/N/833kBwtSx/cthA9f4kHTwLal9NjrfJQuVrra7StfpsGLX+vUvxCMBSrwa48qcGsa660aQCTCo6Lhr63gGrSq40+i16qw18DuDOimYgp5UZ4SrBV75S8qYTo556LJBAVhBz+Cxj3ROmZeG0hOinJ6LWRB1uN5yhmBhOBoy+1og2etoKH5BFOhCIBudoM45Tr562DSEcGR7U8N/q2ArmpQrqnUW0GRDy79/pq2yR83ro8Nz+jRayDpmBPhyiZRV1LPM0gM5/LZg0ypm/2qhXa9amadyEOOgc5aDEtShIOro6lwqykcnGR2fJKNEBQxP55nlS+knFM4Y04L3xK5WGZyEwGf3BFg2F4o9n2H5JG/eW7rp4EKVrzpG/mRVYeRajUGPer+HxUXmrI+n6C2Ep3irRaeBZljypO1ABdlok+GVdJ7pg1+7oCBUppCEdthCMUXww8qhitdXmYoh0TAiy+By4/H8y6ukEO84Nznl/GVLX/r4xB7tgLuya5EzdK8IZeTvaZH2bwFoQmyRf1Kcb+Ie7iErKCpTFh0zmLNiwfW7aznx0fxCATEs5oHHIw3Cv5hJ0iOlNYLGChMB2+D9xDPdKfV0qotvYkwMWhZkRAAGkZvUN1sa3UFRb1htFmGSPl/Jv3s/YE3a48do8G+/T0lS6Cz3Db6w6EpG7nUujqKXA6EraARkLI+QTDXs1VGJWXGGC5OLJbbjvNRlrdn4rXX9y5b8GImAInbZnTH1/cfWhCRzrusLSlB
 FP/xeDmW
 EjQ4sEqTR1nLnLwbGCJu8sjckwnGTXE/IDaUYVJPn96dpf8Tlqr2SvNgt6Rx4uMCINpPlFECZ/paIx+fzJWhvmEP2Bw4xbFXU7Gs/EB+KDWZnvltTjut6POmPQBXnuSTUlRL5lSv+OwlVQM43czj0YVBYL8bo/td4a6fj5iQUY9Gn/nv0P2vKzpisbZkFafOSBbyOR1QXGTyndWe+uHMSEMO+XHRhMtsDcbpjn9SZUW0tYHPC5N4an9C2qYOHRDlxGiwuz+CpdoFkJ21aPnKlSHBZ2suLmaRGUFx+jOgRUcvmqg7VkHpZWdzelWDKQdRLKVZdMv+Lacwzcn4TgE/QSHPmayUdCgSBeeF62gGhRLpoev4S1JFMjNRe2zCcco+arEvZ2u8RpXO7wJ/NLSTpHEFNfNtP7Q1aej4bbSqLwwqW0LvQiKojSsFRoqDmt57B41gXG9aQQFz4Qb8V0JUetZtwvuu+gBXQgAfLR5jjfbf9/rUgrPiUtU3S+qY01v/L8ZXV+B/y10ZRuFXfQLOQCaRVHWhDjTMtAIghnR+BJvI3eKKAPlCiW9q8GlwE+y+rl2o7JvYai/8WrV2genQQ+VOjIo9shqYqnWjbANNhowxHu8uCEmI9sQ0yKaYQanFa6oCMNgU8sUZEUInvZaCsieC5v996cp02y8wG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yosry,

On Mon, Dec 21, 2026 at 12:35:21PM -0800, Yosry Ahmed wrote:
> I don't understand what Gaps allowed means? I thought it meant
> batching class->lock acquisitions from non-consecutive slots (i.e. via
> sorting), but the previous email has different figures for the sorting
> for whether gaps are allowed or not.

Sorry for the confusion. I was referring to gaps in swap offsets
when forming a batch.

IMHO, it helps to separate how we form a batch from how we group
objects by size class within that batch. Please correct me if I'm
missing something here.

For example, suppose we free the following slots from the same
zram device within one swapcache_free_entries() call:

    Swap offset       100   101   108   109
    Size class          A     B     B     A

If we require consecutive swap offsets, we get two batches,
[A B] and [B A]. Sorting within each batch still leaves us
with four class lock acquisitions in total.

If we allow gaps in swap offsets, we can collect all four
objects into a single batch, [A B B A].

    Merge adjacent objects     [A] [B B] [A]    3 acquisitions
    Sort by size class         [A A] [B B]      2 acquisitions

So even without sorting, allowing gaps can give us additional
opportunities to batch class lock acquisitions.

In our production trace, only 0.60% of objects were in full
32-object batches when requiring consecutive swap offsets,
compared with 26.26% when allowing gaps.

> What is the tradeoff? How much time do we save from avoiding the lock
> acquisition? I guess it's more nuanced because contention reduction
> has effects across different threads while the sorting is just local.

Agreed. The 84 ns figure is the estimated sorting cost per
additional lock acquisition avoided, based on the userspace
replay. I haven't isolated the time saved per acquisition yet.

For the 2.34 million objects in our higher concurrency production
trace, allowing gaps gave us the following estimates:

                              Adjacent merging    Sorting
Fewer lock acquisitions
compared with freeing singly            20.8%       47.5%
Grouping CPU time per object          2.27 ns    24.62 ns

Sorting would avoid another 623,722 lock acquisitions compared
with adjacent merging, at an additional CPU cost of about
22.46 ns per object in the userspace replay.

Over the weekend I also implemented a local zram prototype
using ideas from both your series and Hongfeng's, and tested
it on bare metal with four zram devices and 32 workers.

I replayed the swap-in and swap-out rates observed in our
production sandbox workload using memfd and MADV_PAGEOUT.
Each run lasted 60 seconds, with about 18 GiB swapped out and
7.3 GiB read back.

                         System CPU   Pageout P99   Refault P99
Original                   102.74 s       7.12 ms       2.43 ms
Collect and free singly    106.31 s       7.62 ms       2.42 ms
Merge adjacent classes     101.55 s       6.99 ms       2.40 ms
Sort by class              105.61 s       7.51 ms       2.45 ms

System CPU is summed across workers. The latency figures are
per 1 MiB operation. This was one run per configuration. The
replay approximates the production traffic rates, but doesn't
reproduce the exact sequence of size classes or reclaim decisions.

I also ran separate burst tests with 2 GiB of mixed pages.
Here are the median changes over four runs when adding sorting
on top of adjacent merging:

                         Refault       Discard
Throughput                -0.53%        -0.22%
System CPU                +0.37%        +0.19%
P99 latency               +0.77%        +7.55%

> We were looking for numbers from production workloads. If
> sorting+batching is a net positive for most workloads, then we
> probably want it?

So far I haven't seen a net benefit from sorting in these tests,
despite the reduction in lock acquisitions. In separate tracing
runs I didn't observe class->lock slowpath hits in the batched
free path either.

That said, our production sandbox workload can put a lot of
concurrent pressure on zram, and I don't think we've exercised
that level of contention sufficiently yet.

I'll repeat these measurements at higher concurrency, comparing
individual frees, adjacent merging and sorting, and measure
class lock contention alongside throughput, CPU time and tail
latency.

I'm particularly interested in whether the tradeoff changes
once the class locks become heavily contended, given the
potential benefit to other threads that you mentioned.

> The plan is basically to merge both (and separating the zswap-only
> changes). I would coordinate with Hongfeng to make sure the work is
> not redundant.

That sounds great!

I've looked at Hongfeng's series. My understanding is that it
passes a contiguous range of freed swap slots to zram, while
your patch groups handles by size class within a batch already
passed to zsmalloc.

I was wondering whether there is also an opportunity to batch
frees across non-consecutive ranges from the same pool when
the caller already has those entries available. Does that
make sense to you?

I'll coordinate with Hongfeng to avoid duplicating work and
share the results of the higher concurrency tests.

I also have a few other ideas for reducing lock contention
that I'd be happy to share in an RFC once I have more
measurements.

Thanks again for the suggestions and discussion!

Thanks,
Lian

