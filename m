Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17B7F606A33F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 11:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=E/cIWoxp
Received: by kanga.kvack.org (Postfix)
	id 3AEC26B05B3; Tue,  8 Dec 2026 06:30:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 312166B05B4; Tue,  8 Dec 2026 06:30:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2006C6B05B5; Tue,  8 Dec 2026 06:30:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B4C826B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:30:49 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 411AE120C02
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:30:49 +0000 (UTC)
X-FDA: 85520598618.06.527D18F
Received: from mta1.migadu.com (out-228.mta1.migadu.com [95.215.58.228])
	by imf03.hostedemail.com (Postfix) with ESMTP id F40152000E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:30:46 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="E/cIWoxp";
	spf=pass (imf03.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.228 as permitted sender) smtp.mailfrom=hao.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796729447;
	b=Rye/uZn5T5EYIW2MLpmHzLfceiH3cONs8ypMFbQ5uZ8kRdef89uesh47yN173fft18Bkeo
	VdQz2CeJd3dZIQcMeAps+Q6Bv1v9pYgMKUUFEKMaoSq5+ofFNg4bC+8z9zkA6KaFAZCMmw
	SEJ2T1dFvzc3mqu80S4soL3N9tEnBkw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796729447;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=j4X8c9dL6oLT8zvKk5q/tJ5d4vAjSZl82lkAZtEJRqA=;
	b=0Rb703muuZlsw39mJrg+Z54GEC2YYz+fms/yV42bQ0jQqlyJnrIRQuNVeWiVU2cAF2cKVW
	DjjMz+HXPrdq4OnSsBDVbCQpK2q3YWo3Vl4Ctz45PBpR0kZIbQIEfNynqEwoXOqCWg69L9
	mcVshJWBP6mzOroZ/qIy6JvtuudevBs=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="E/cIWoxp";
	spf=pass (imf03.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.228 as permitted sender) smtp.mailfrom=hao.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=r3xxdqwnxL5DWsRf48Z9GnWdJQ5to9shjp7y9WBI2EA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796729444; v=1; x=1797334244;
 b=E/cIWoxpMxkMu+42ITJ1bn6XucXkfcHuBaoBxJhCrEg1CEfsT/a3t1NhT1SHt5GyfLFclkhl
 BaGKRvjc5gRE6rHF94XqkH9Jc/tMjTtkD9NMLjt30M/fHSo3QNhbMy9Ij5PrtckZ6svjDisMcZ2
 /9j9eWftPtVq2dcs6mbszo0Q=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 966b886b585b5fbb;
	Tue, 08 Dec 2026 11:30:42 +0000
X-Mizu-Trace-ID: 966b886b585b5fbb
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 11:30:29 +0000
From: Hao Li <hao.li@linux.dev>
To: "Garg, Shivank" <shivankg@amd.com>
Cc: "cl@gentwo.org" <cl@gentwo.org>, 
	"edumazet@kernel.org" <edumazet@kernel.org>, "pfalcato@suse.de" <pfalcato@suse.de>, 
	"akpm@linux-foundation.org" <akpm@linux-foundation.org>, "linux-mm@kvack.org" <linux-mm@kvack.org>, 
	"surenb@google.com" <surenb@google.com>, "harry@kernel.org" <harry@kernel.org>, 
	"ming.lei@redhat.com" <ming.lei@redhat.com>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"vbabka@kernel.org" <vbabka@kernel.org>, "regressions@lists.linux.dev" <regressions@lists.linux.dev>, 
	"Rao, Bharata Bhasker" <bharata@amd.com>, "roman.gushchin@linux.dev" <roman.gushchin@linux.dev>, 
	"Salunke, Hrushikesh" <Hrushikesh.Salunke@amd.com>, "rientjes@google.com" <rientjes@google.com>
Subject: Re: [REGRESSION] slab: Redis loopback throughput drops 40% after the
 sheaves merge, list_lock contention
Message-ID: <axedPCTwTkIIN72L@fedora>
References: <7c4f1dab201fbefbd318058cd9c7640b76af4d5b.camel@amd.com>
 <axKEh2zzu2ijU7RU@fedora>
 <0f8ed7b18f5c807816a8a34e811e6c5693863179.camel@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0f8ed7b18f5c807816a8a34e811e6c5693863179.camel@amd.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: F40152000E
X-Stat-Signature: uhm7wb37yku7smcr3xej8g7w63r4hunq
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796729446-687355
X-HE-Meta: U2FsdGVkX1+yLD67lOTHxaYZw7cYiRcI8d/yKQpvImJnAQXLdQBhfK9HDEThXPhSvFF6vi0PAROKwFFTjYiMd2LP3r88OeocqVAn5W9mdtP3BAAZ67WUmDfMeHxKwt5+6Vm6B69Itd2rTCKNSt+STDxzLGrYS6PmNOREK8glGkIwVeAUYw/8AvfNdgn3KgWxeF1GWPXUOnWEXloOi5fUMHFV01CZQKQnlsi6whmcyxyL1PHTwyNUPS8cNHK2sTZE3/OooJMHsV/5GKju7NQZwshT9ZWzhwI6Mt8zsvjLG8WVo6cRJm8O55QkHTnwxRdner1w7+/n1Y2t13/TXZS8DQT30LdsaR9/IQMrgRWo00G5EvcXySe+rD3MKwdLSEeJLN5NXwIPOTKe2CqW1QbHByzXazCohnrhdPsTkbOxmu5vwD0C+IGBm3ug38y5qMXBstdaJT88SCbNVEU0J9pFA6qy2gcYTmC1i7z8+iLMU10Jdw+99KgnL3dds044oR62fpyyFN1xFAwGjE4T6oTeYYlVfSlEWgjEhbFDt9pH99weMpG7IivG6Icju47Iri87a8hZPpYAk/PJBOAdta3y2fqzM6BQUhwubA7IWvy7idX9rRNuKS7mHjQpt1Y8PmZdyAcbFlvmokJ/qWA+UyqpJaTbDHHnRcX6DRFlTjyvUzkPnWOMhHDmsieyiCpxArBuypA5dpWfqvjrSUf5OSba5f6JsCHggRX/IFW2e6f5/tC+AmZ/T8dLb7Tprta1/YtLFiOH+N3LUZoTxzo4Bnj/z/Fi6hrk9N4l0xjjzjl5Bn8ciFEuyi2tfMQODwnrs0q01R+2ZWylNDYTD1S0ouwN9B2NqDX6Jse9joM3LOZDH/5X6wMP7mEvnfB+qt4qPbttxMMlwr65jwn1Sep4aRbOaS2DFHeKA/puIHZsCMYqkQhWWS3O72wdM0QMx4VeqReuqrFa1B3VATejUSXZI4h
 DwdBn7rV
 zcyqVfeeOZ15iPNag9EGSwR5yzQVmWcvkdgNo1rZh2CGy7OcPuH+CBm0+n+gS+xupT+jmMxYDKOZQxnRXsjC+01GeFoSpHfoVKb52pd/qCw3F0x9GJj55nTA5K/Y4dmqXGfm7j8ZD655LB7i5g/gB/+YHOuBEApsjmGxQaMPDIcfaPCMva0La9jbXLxhnjou0fo3aUj3tMOi/c9LwRZzcNwonF6bCjYPpNtzzgcE5jc3dWu2636oSxBcO1i/KLLLlow5dsk88HQyAPHw+I5aOK/vFz1/Nschv+u9Hr0JYfw999Qk89hDo+XB+rrSaTknWiXKRhsFRuHXG+BgQt/I0ihYqL6wTZQZ7ulUI0KKVaYZlLX4/4zN0c/LypzH3/CCvbCXEB9Lm46FGgHBbKPP03epqB7URkWm/GHIp91ORMsfxSpPjE16PFV7D5XX7N/GGszkMO3hHcgu5ypOOYvXwbX99+HzoOL9BfoWJeb/zwgCWqAUxjicBByoY5Ma9wZt4i/s6yYl3v6gd8gvbCQ0zPQM+4vkgo4sa6OqtuonCG4t3BtrK53A8BIBDC/aSjVhweixR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 10:28:41AM +0000, Garg, Shivank wrote:
> On Fri, 2026-12-04 at 09:37 +0000, Hao Li wrote:
> > On Fri, Dec 04, 2026 at 08:18:18AM +0000, Garg, Shivank wrote:
> > > Hi,
> > > 
> > > On a 2-socket AMD EPYC Zen 6 system, a Redis/memtier benchmark over
> > > loopback TCP loses about 40% of its throughput with the slab-for-7.0
> > > merge (148f95f75c51) and has not recovered as of v7.4-rc4.
> > 
> > Hello, Shivank,
> > 
> > Thanks for sharing this performance report.
> 
> Hi Hao,
> 
> Thanks for looking into this.
> 
> > 
> > > 
> > > Hao Li's slab parking RFC [1] recovers most of the throughput, but the
> > > refill side still contends on that lock. Pedro asked in that thread why
> > > the slow paths are hit so hard [2]; this workload may be a useful data
> > > point.
> > 
> > This is interesting!
> > 
> > > 
> > > Kernels:
> > >   K1: 41f1a08645ab (just before the slab-for-7.0 merge)
> > 
> > I took a look at this commit and noticed it already has both percpu slabs and
> > sheaves (i.e., an additional percpu cache layer on top of the sheaves layer).
> > So in theory, this commit should have the best performance.
> > 
> > >   K2: 148f95f75c51 (Merge tag 'slab-for-7.0')
> > 
> > After this commit, the percpu layer is completely removed, so in theory, some
> > performance drop is expected here. Because of that, the data from K1 may
> > not be the best reference for comparison. Just to be on the safe side, would
> > you mind testing commit 9d4e6ab865c4 (e.g. naming it K0) as well, which
> > represents the state before the sheaves mechanism was introduced? Thanks!
> 
> Pre-sheaves scores are similar to K1.
> 
>                                score         imbalance
>   K0 9d4e6ab865c4 +tcpfix      35.1M         4.8%
> 
> and tried some other kernel as well:
>   v6.17           34.94M
>   v6.18           35.02M
>   v6.19           35.58M
>   41f1a08645ab    35.36M
>   148f95f75c51    20.74M
>   v7.0            20.17M
> 
> tcpfix = 026dfef287c0 ("tcp: give up on stronger sk_rcvbuf checks") to
> avoid client hang in warm-up

Hi, Shivank,

First of all, thank you for running these tests! I just realized I made a
mistake earlier. *facepalm*

I just checked the git log and noticed that on the K1 kernel, although
sheaves had been merged, they were only enabled for maple tree and vma.
That means the skb related caches were still going through the percpu slab
layer, so sheaves were effectively nonexistent for those caches.

So it looks like there isn't really a fundamental difference between K0 and K1
here, which would explain why their performance is so close.

> 
> > >   K3: v7.4-rc4
> > >   K4: v7.4-rc4 + slab parking RFC 2/2 [1]
> > > 
> > > The cache-aware scheduler (CONFIG_SCHED_CACHE, llc_balancing) was added
> > > in v7.2 and changes the scores of K3 and K4, so both settings of
> > > /sys/kernel/debug/sched/llc_balancing/enabled are shown. K1 and K2 do
> > > not have it.
> > 
> > That's a very helpful point as well. In addition, I will take a closer look at
> > the detailed performance metrics in the report, and if possible, I'll also try
> > to reproduce the results locally. Thanks!
> 
> Thanks for this. Please let me know if you need any other data point or
> want me try some patch.

I also tried reproducing this issue on my own machine. Since my system does not
have as many CPUs, I could only scale up to 96 servers and 96 clients at most :/

With that setup, I saw roughly a 3% throughput difference between K1 and K2,
and perf showed spinlock overhead at around 3% as well. Even though that number
is relatively small, I suppose it is expected. With lock contention, reducing
the number of contenders doesn't decrease it linearly, and instead it drops off
sharply. So even though the performance gap on my machine is small, I'd say
this still counts as reproducing the issue.

Here are a few notes from my analysis:

1. As mentioned earlier in the thread, the regression comes from
   commit e323b52cf00f. This commit actually removes the percpu
   slab layer from the free path, while its preceding commit, 17c38c88294,
   removed the percpu slab layer from the alloc path.

   Since removing the percpu slab layer on the alloc path did not affect
   performance, it looks like removing it on the free path is what heavily
   impacts this particular workload.

2. Let me paste a snippet of the data from the earlier email first:

>                                     K1           K2         K3        K4
> native_queued_spin_lock_slowpath    0.26%        49.6%      51.0%     7.4%
>   __slab_free (from tcp_ack)        0.00%        19.6%      23.2%     0.0%
>   __refill_objects_node             0.00%        13.8%      21.8%     6.5%
>   __slab_free (from refill)         0.00%         9.4%       0.0%     0.0%
>   lock_sock                         0.21%         6.5%       6.0%     0.9%

   The perf report in my local reproduction shows that tcp_ack acquires the
   lock via kmem_cache_free() -> __slab_free(), while the other contending path
   is sheaves refill.

   Essentially, the sheaf refill on the allocation path and the slow free path
   are contending for the same list lock. The free path likely falls back
   to the slow path because of cross-numa-node freeing, since the clients and
   servers are running on different numa nodes.

3. In the percpu slab era, cross-numa-node frees were absorbed by the percpu
   frozen slab, or by percpu partial list if a slab transitioned from full
   to partial. As a result, freeing almost never needed to acquire the node
   list lock.

   With the current sheaves implementation, cross-node frees go directly into
   the slabs on the node list, which requires taking the list lock whenever a
   full to partial transition occurs.

4. Looking at alloc_fastpath=501674273, free_fastpath=298845067,
   free_slowpath=203233941, and sheaf_refill=202831496 together: suppose we
   allocate 5 objects. When those objects are freed, 3 of them take
   free_fastpath back into sheaves, while the remaining 2 take free_slowpath
   into the node list due to cross-node freeing, acquiring the lock when a full
   to partial transition happens.

   On the next allocation cycle, sheaves can only supply 3 objects, so
   sheaf_refill has to pull the other 2 from the slab node list, and has to
   take the list lock during refilling.

5. The reason the parking patch helps seems to be that it reduces list lock
   contention through lockless operations, rather than reducing the amount of
   cross-node frees. That would explain why from K2/K3 to K4, when throughput
   increases by 1.5x~1.6x, free_slowpath also increases by 1.5x~1.6x, scaling
   proportionally.

I ran a quick experiment on my setup. When the clients and servers were placed
on different numa nodes, free_slowpath and free_fastpath were close to a 1:1
ratio. Once I pinned them to the same numa node, free_slowpath dropped to
nearly zero.

If this analysis holds up, my guess is that with NPS set to 1 (giving node 0
all 512 cpus) and all 128 servers and 128 clients placed on node 0, a large
portion of the performance should recover. Would you mind helping verify this
when you have a chance? Thanks!

-- 
Thanks,
Hao

