Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9B9E606A331
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 06:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JBpADtJn
Received: by kanga.kvack.org (Postfix)
	id AD3F26B05CA; Sat, 19 Dec 2026 01:59:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A85B66B05CB; Sat, 19 Dec 2026 01:59:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 99AA06B05CC; Sat, 19 Dec 2026 01:59:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 6D8F36B05CA
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 01:59:27 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3F2EEA0BB0
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 06:59:25 +0000 (UTC)
X-FDA: 85559831490.27.2A79360
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 71E041C0013
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 06:59:23 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=JBpADtJn;
	spf=pass (imf21.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797663563;
	b=iK1N90PzBV+nWoygxIl1SfqxNP5mk9Q10xVoAEF9HLDUGkFNvjPCPAmyVejh9A234IgwB2
	PrHLEUfKfNAdtM0+ZqVJuextspo9qitz+L1vUjr/nJ9rEVqCD/f5dpq5c29LKICgDsP/Dq
	bPIArxs6eHZMC31PdrsiNeMjZtQxoKE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797663563;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PX8Cen/V7ZatITEHVN5FhIS2BwHm0tvoGomqSvv7C0w=;
	b=V5cnvSSpiY1ePQIYFPeUmwg+1bcmrK5cKqrizBOEVrPTNygXKCi3TqbY0zjS0rabz22Xtt
	lAn4WZq1DGP2peIjhie2MK38JJSvBU1Vc0SGJClIJPr90KOxK3GLxHJN2GYXEU18sRz/k8
	PMIlQkmkbJvQHp/DhtwRxvULgSozXuA=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=JBpADtJn;
	spf=pass (imf21.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D26DB60D6E;
	Sat, 19 Dec 2026 06:59:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B42C61F000D9;
	Sat, 19 Dec 2026 06:59:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797663562;
	bh=PX8Cen/V7ZatITEHVN5FhIS2BwHm0tvoGomqSvv7C0w=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=JBpADtJnePk8YG6pCHf8EB6QwkjUgzY4G2aU5AC7owNQUx+M4VgB+swnQg2O+DaVh
	 PUnfQ+xH6xgSHZs6FTgcKiVcqM1PlLJC2A84fcxK2TURC33n0bPDDgQze9uZhCjdLK
	 M548I84RzHi2SD7sVlrdYZdK0PCHu6+nQ2P0r+xA=
Date: Fri, 18 Dec 2026 22:59:21 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: daejun7.park@samsung.com
Cc: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>,
 David Hildenbrand <david@kernel.org>, Matthew Wilcox <willy@infradead.org>,
 Zi Yan <ziy@nvidia.com>, Kiryl Shutsemau <kas@kernel.org>, Johannes Weiner
 <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Muchun
 Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, Ryan
 Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song
 <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, Usama Arif
 <usama.arif@linux.dev>, Suren Baghdasaryan <surenb@google.com>, Brendan
 Jackman <brendan.jackman@linux.dev>, cgroups@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, pdaejun@gmail.com,
 Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v4] mm: fix /proc/kpagecgroup oops during large folio
 allocation
Message-Id: <20261218225921.a7c116a05875001ca395ddfd@linux-foundation.org>
In-Reply-To: <20261218-kpagecgroup-alloc-v4-1-6d892977f826@samsung.com>
References: <20261218-kpagecgroup-alloc-v4-1-6d892977f826@samsung.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 71E041C0013
X-Rspam-User:
X-Stat-Signature: q1cim7you9higysnwkd6scepnnutfpa6
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797663563-681515
X-HE-Meta: U2FsdGVkX18/2mx3k19q59KfklwJISFIHI/50/SbANYHsCvAHKMiKoa8z0F1uXmBSe4LTtxhMSazm0+3C456u/NYOtHGQanX9vMvy7LbEQHlNzQ4ZOJlDukGLA+BIaWCVqeTGaKqeDZo0T2dRHvSMgzyTphIEbkCg+ysi8nSEAT9yBpMEvznkmAX2wBvw5SyiYKrFUxPLmlMFsQvh/LSbJ6KRBSGfcrCAlxGe2JR9JGD0JQRN2T9GHBb84EA5gMgAoBewtZZNdBL/nshABHIRTd0qiN9NEaolxBiAkbPV4kGFMS0JgX0dq8SesP9vCJqSsB1aaKbuITHvodvMjvMfpTFcCBmnUxvpPi2sHDtQXpO5YmtdC8hUfuvhcTc01AcY7FrQT68Z8Q5LXNHctw+Hpv+pMzZyxxb8fwNatCIyFVwTFwP/rC1pYCbH9eEbzFYHsAloOIvmbq8MA+AlbuLwzp1RbQbIGB4AEzqQeBHwh2+odqhPxHoHnyb70p9VdOh1fBQk3Y7q71ZURDybKJtOhOOfrO1K8ok20qVPvspkZGjXsR1iRV7e+EWFXnG57fw1yUeWiAM+0oEMM/PpBCJTvL0+f8S9u4elnXyLAbolTQdbbmCFx3a7QrGwyabV/ZcPlTh/O9lqI2TWL9nQ3iQiocfZjCVHDePGpVG/w7u3BkwVSHhXD+JIAYFXZN/6soyhqtIfTV1FBlZjJMsgseFImouS+29xiItamDot+95Hb0OYzO5GFuCC533wmvKYYbmb/nheaDJj1E6pKs0l1KXEy34Nqg/DKU+dLETN17qJFohVa0kHF0GGrRr17wBGC9jki8ueltJdKV7uSgmkBsIZMlnaM32uxjsbh96K+4X5EAnxgy3ztpqgJ+qq5rKWIZ3Vpcm7LBhmFC9+1R1g23qSM9GcpIYgQIVaWBj7/heqt2pn+axVcyLUYzDE/9gP9SL9SOB3/vd8N6sbWe1gV6
 Dg+uW+up
 8AOrhQDHbj+uQHAy9vGD5T80CkU7rHebUK4MoS0Xtcxxrlg7ZTf128i0XCNwPV9E4g/SyHdbTpKXhlZwjg791GihiHETqhIho1ieaTlq7hXq4EvmOkoCTBJUB/t1AswaNGP2AhH3Hr2hhcsZxHLNZzv+DsbuIDCNJuk+Uq2rGxr2whSlPFPi/AhdOuGysdGurXGXdolVUZDZdqq/rObQaerAwpGTZm/fCy5UMX4F0BRM+/cVp7pXkLts5cWlXpW90+v676UDIZwiPs7aRpF0sKEg3qYj96QF/TrHhcCnhQyTGGY0mlm65QDa3l61VlYBoRU3Q96ROP8RvFGWI1xO2/4QGgiWS6of7wwmv/qyShzHpbK6WQs1ycprisaI9AmpNaCZbQTeVJhPp9RuRcGwMDbEYQLOjS97yq4g63y8t6/GumSS5IvmLsa4ck8IWvlFl1SJ6b7tjt9Eu3QrPT4qzdCO5xzDjHttwz2rLb5lqTAzGxh26dlNhjIJoZnFoKhhxCFqTch8sSF8lypm3ZcI09M+E4fkL9+WDv6WuMR2eGNAPyHGaHo7W+dipYZkhCKYbZkZHPItUWIL6TAdkE5XhBBFZ01+n7KCRA/pQgfcBQBRyq7M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 18:47:21 +0900 Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org> wrote:

> From: Daejun Park <daejun7.park@samsung.com>
> 
> Reading /proc/kpagecgroup can oops when a large folio is allocated at
> the same time. Reading the page_owner debugfs file can oops in the
> same way. Both need root.
> 
> page_cgroup_ino() can see a free page as a folio and then load its
> memcg_data after prep_compound_page() made it a first tail page. There
> memcg_data holds _nr_pages, which folio_memcg_check() decodes as an
> objcg pointer.
> 
> A PageTail() recheck after the load misses a page that becomes a tail
> and stops being one in between. Instead, decode the loaded value in both
> readers with memcg_data_lockless_objcg(). It returns NULL for every
> value _nr_pages can take. On 64-bit big endian it also returns NULL for
> an objcg at a power of two from 2 << 32 to MAX_FOLIO_NR_PAGES << 32.
> For example, s390 maps memory at address 0 by default, so with more
> than 8 GiB an objcg can sit there. Non-kmem folios charged to that
> objcg then read as uncharged, and the hwpoison memcg filter skips them.

OK, a root-only thing.

> Tested on x86_64 with KASAN (mm-new): six threads read
> /proc/kpagecgroup at head + 1 of THPs that are faulted in and
> unmapped. Base oopsed in 4 of 4 runs of 300 s, this patch in none
> of 4. With a test-only udelay(200) before the load, base oopsed
> after 0.23 s and this patch ran 300 s, rejecting _nr_pages at least
> 120,480 times (0x200 in all 600 logged). Compile-tested on s390 and
> i386, not run on big endian. The allocation race was run only
> through /proc/kpagecgroup.

Which is super-hard to hit.

>  include/linux/memcontrol.h | 45 +++++++++++++++++++++++++++++++++++++++++++++
>  include/linux/mm_types.h   | 10 ++++++++++
>  mm/huge_memory.c           |  3 ++-
>  mm/memcontrol.c            |  4 +++-
>  mm/page_owner.c            |  2 +-
>  5 files changed, 61 insertions(+), 3 deletions(-)

And the fix makes changes all over core code.

otoh, the conversion from open-coded reads into
memcg_data_lockless_objcg() calls looks like an improvement even if
the patch didn't fix a bug.

you-know-what tells me that we can fix the oops with a couple of minor
changes.  It comes down to whether maintainers think
memcg_data_lockless_objcg() is desirable (I do!).

(s/unit/ulong/ in the folio looks like a nope, but it doesn't actually
grow the folio on 32-bit or 64)

--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ struct folio
-			unsigned int _nr_pages;
+			unsigned long _nr_pages;
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ folio_memcg_check()
-	if (memcg_data & MEMCG_DATA_OBJEXTS)
+	/* A PFN walker can find the _nr_pages of a new large folio here */
+	if ((memcg_data & MEMCG_DATA_OBJEXTS) ||
+	    memcg_data <= MAX_FOLIO_NR_PAGES)
 		return NULL;
--- a/mm/page_owner.c
+++ b/mm/page_owner.c
@@ print_page_owner_memcg()
-	if (!memcg_data || PageTail(page))
+	if (memcg_data <= MAX_FOLIO_NR_PAGES || PageTail(page))
 		goto out_unlock;



