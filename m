Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7507606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 01:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jMMDK2m1
Received: by kanga.kvack.org (Postfix)
	id B30F16B05F2; Wed,  9 Dec 2026 20:31:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE07C6B05F3; Wed,  9 Dec 2026 20:31:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9CF1E6B05F4; Wed,  9 Dec 2026 20:31:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2839C6B05F2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:31:05 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A65391C3F0A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:31:04 +0000 (UTC)
X-FDA: 85526344848.21.DA5864E
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	by imf30.hostedemail.com (Postfix) with ESMTP id 9D1118000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:31:01 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=jMMDK2m1;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf30.hostedemail.com: domain of fengwei_yin@linux.alibaba.com designates 115.124.30.111 as permitted sender) smtp.mailfrom=fengwei_yin@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796866263;
	b=bMNs1CoO+PvJ/oGXGL+PA8ao9Azm1jCrGVFfy4hQiCLSvtQ7vlKMeHGijU3Nzyg01oSFjJ
	q35BBHuJsVN1J9rfpP0GuiqFSMENbLAxgY3W2Z/Bw9jikGthvSD1Y4C4lTey+RcDxRDaQH
	T7CDGexJciamYtySjnZN5cPWfObCrbk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796866263;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sr0rK0FmfLjnDlUi2w5ZawCidsmUHSgLb9wZix5wy6g=;
	b=ho/Q9IJ/j4s3iGhsHoKW+oT9tpGr2pjW0DxvC4nKsupDaBiq6GhahWdRQEmReowjmb60yD
	mAO7Mb83fcWeA6Yf2qv2toRqrhf9LS7g5aq+U1R8FWglUVFKo78MBgQbaFQWLnlr3jL1WL
	1XcPng9GeY07QsRpU+JTlHiHjkczoVU=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=jMMDK2m1;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf30.hostedemail.com: domain of fengwei_yin@linux.alibaba.com designates 115.124.30.111 as permitted sender) smtp.mailfrom=fengwei_yin@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796866258; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=sr0rK0FmfLjnDlUi2w5ZawCidsmUHSgLb9wZix5wy6g=;
	b=jMMDK2m1YuSZ11YN+IchgE4kotIGCN3kP63EdkxFP1BDA8VHPL4102vAnpDXtY+xsGSBygTgxqpMzdnyvSkXFocUjO9Ilt3GKU9boFCJyWndW+2sicenu9yo5rlwDkjFaij7Dtt6gARx6YfduisGZaTo/RZpOa4l2/XzLBoU2fI=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R711e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=fengwei_yin@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGuvbJZ_1796866254;
Received: from U-V2QX163P-2032.local(mailfrom:fengwei_yin@linux.alibaba.com fp:SMTPD_---0XGuvbJZ_1796866254 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 09:30:55 +0800
Date: Thu, 10 Dec 2026 09:30:53 +0800
From: YinFengwei <fengwei_yin@linux.alibaba.com>
To: Zi Yan <ziy@nvidia.com>
Cc: daejun7.park@samsung.com, Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Matthew Wilcox <willy@infradead.org>,
	Kiryl Shutsemau <kas@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	cgroups@vger.kernel.org, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: Re: [PATCH] mm: set bit 0 of _nr_pages so that it never reads as an
 objcg
Message-ID: <axoAzfB3NSBDWYob@U-V2QX163P-2032.local>
References: <20261208-kpagecgroup-alloc-v1-1-8e17e17687dc@samsung.com>
 <DNF1PAIBRXU5.3EZ9EUFDLVFMO@nvidia.com>
 <axkFPXFc1YYA_nbR@U-V2QX163P-2032.local>
 <EAAC4E07-1C9E-408E-891E-00002B85A290@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <EAAC4E07-1C9E-408E-891E-00002B85A290@nvidia.com>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 9D1118000F
X-Stat-Signature: p3m7x5xhbk6xj11tz95epzmqt6iuyi3x
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796866261-170897
X-HE-Meta: U2FsdGVkX18Uw9US9RF96vDvSlJvr5J9V/FIHJW5SXndBQA1aaFhJg6G8uX4LjmhGb3Ff94rP8lm847CE4E82659uTDKCo5XEkRaPtlW1hskEFTqyI6daxZs76BWJQfbFoRlI0vMW1Ij/8S7pWKpK79Jq6XE4lo408Fca203skz560TZIUKbS8YLQhqC5umKUavlHzCTK+lUz0rrzfaWaOXnVQcSieLvMmncnf7/yVxEQASX91mD5VbSH0tkInDv4JPqro/cUKF9zpOgvSWqiap2BStE9I8TVtCsIDK5KCLqcLPR0YEIiba3OhCfXt8xZcokYu7VIBa0IICvr2Ha7YWqv4VHisD/R7bVwPbi1C/eReCUBmH/Mi24EHTNMAIstBtn2Hx/MMJNs9QQIfk5iDwheu5IdIRTNcgfnpuH1UrjD4kafmxsG2OtQBc3P7HeiQKBryaTWdTWmd4YXNIcXbrKEU/3zGRUgSw56O2XP1JJWu08vhOUdOrETbVnpsYLeWJUSdfvmx0xpWzFjjiwRqh8OhJiQTl1iETmQPo00sAPmORK62TFs73bVmP5DxDLYRIfkgKsaa/vYFB7VF01ByenJuYl81oNIMvU3vbF827oY54LxX4CkKeCnIH9/JP2ODnHtoeuL6EGGPjCH0vkSaITHkqDUZSJZsT1nBRBUK2G5e9DZleyORL4wzER/gVLPyBqGelTHZe9uX1cGw8UxiavWK2OTGIpEAWOYbHAMi/HLPAhQ2ANpAWqNIIL/XBvIM9u62S01jT+FfqLZqPlQduWu33c/vj7QLxHB434YKwI9xS4JDD4fTn3f2ItDxrCo/3DadrjK9lmE8fkrkXQ9UP/05z0J9Xi2MXffNeK4Vs4P9mnSfLUlrIaZW9kK9go7XRI4bO5xAeSS0CzODg9SffUroQZPOQv1ck6g5rtEqcarROBZnHEyxwCNyCgf4yMv/TkNXkCFXvdcvvWKe2
 3+t9vYAP
 z97SjxUtBkGxtXdnW11xqpDT8R4+ETcX4EM8rYIpXG0xRoqbx+eemhuYZcqObAodwebsl8D4VSyw9Ay50J0zS/oUr2EGGyoG2t/mIBHIh9gwOMAm5WW1anlau2oD4IHMDdmU2uf0KFaMTKgrFf+ISUMiZTxViNLiVbQcV5Sb4Ju7fw6cFuJ9796LhWSqddTQ3Y9KGAROcRDUDJrPengkDEMQAu+9ddyAH15nWieBx/j6a+4OXZAEzZKZy/nHfwlM87CfkFuY8LOjWDzltWprU5k8nWWoaiVDsvUDcUn1Hv2ne4Lzx97yjFdGCV1/p6D5OPMF8q04Kir+x5vMIR/NKPX8b9r5z9I7/aFwaLv/jvufsysxGqcaIeY+R2ifCFMiXIw3TCY+g1+gTcV96eOmfmQiQ1ql413JVqhqnDy9DDARDruZ6/Vhs8EI7l4paZPmD48sE1RdTcgJnlHYDOXZSuhoAJZ7n5tnQ7vvrEVMNXVJ29lXVmM2Socnuj0k++uVWvqCavWmF7MwG1zD6j76s59r6qTctceTzX0DgaJpvzZ4It/BfleIaseBXsA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 10:35:41AM -0500, Zi Yan wrote:
> On 9 Dec 2026, at 2:37, YinFengwei wrote:
> 
> > On Mon, Dec 07, 2026 at 10:53:16PM -0500, Zi Yan wrote:
> >> On Mon Dec 7, 2026 at 8:11 PM EST, Daejun Park via B4 Relay wrote:
> >>> From: Daejun Park <daejun7.park@samsung.com>
> >>>
> >>> page_cgroup_ino() can see a free page as a folio and then load its
> >>> memcg_data after prep_compound_page() made it a first tail page. There
> >>> memcg_data holds _nr_pages, which folio_memcg_check() decodes as an
> >>> objcg pointer. Reading /proc/kpagecgroup as root then oopses.
> >>> print_page_owner_memcg() can oops the same way.
> >>>
> >>> A PageTail() recheck after the load misses a folio that is freed
> >>> again in between. Set bit 0 (MEMCG_DATA_OBJEXTS) in _nr_pages
> >>> instead, so the reader gets no memcg. Make _nr_pages an unsigned long
> >>> to keep the bit in bit 0 of memcg_data on 64-bit big endian.
> >>> page_owner tests the same bit to print "Slab cache page", so also
> >>> check PageSlab() there.
> >>
> >> Alternatively, can we limit the changes at reader side? I am not sure we
> >> want to make setting _nr_pages complicated because of reference-less and
> >> lockless readers.
> >>
> >> I asked LLMs to come up with a reader-only fix. Since the overlaid
> >> _nr_pages is always a power of two and no larger than
> >> MAX_FOLIO_NR_PAGES:
> >>
> >> 1. 1 << order on 64-bit little endian and 32-bit,
> >> 2. (1 << order) << 32 on 64-bit big endian (the other half is 0, since
> >>    memcg_data is 0 when a page enters the allocator).
> >>
> >> the reader rejects memcg_data if it matches either value above. A false
> >> positive is only possible on 64-bit big endian, for an objcg sitting
> >> exactly at such a power of two, and then the folio just reads as
> >> uncharged.
> >>
> >> The patch is below (the comments need a cleanup). A test on arm64
> >> similar to Daejun's has shown that oops is eliminated after the patch is
> >> applied. Two udelay(200)s are used in two separate runs, one in
> >> page_cgroup_ino() between page_folio() and the memcg_data load, the
> >> other in __split_folio_to_order() right after clear_compound_head() of
> >> head + 1.
> >>
> >>
> >> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> >> index 80a24aad35de1..a85952c977824 100644
> >> --- a/include/linux/memcontrol.h
> >> +++ b/include/linux/memcontrol.h
> >> @@ -15,6 +15,7 @@
> >>  #include <linux/hardirq.h>
> >>  #include <linux/jump_label.h>
> >>  #include <linux/kernel.h>
> >> +#include <linux/log2.h>
> >>  #include <linux/page_counter.h>
> >>  #include <linux/vmpressure.h>
> >>  #include <linux/eventfd.h>
> >> @@ -24,6 +25,7 @@
> >>  #include <linux/page-flags.h>
> >>  #include <linux/shrinker.h>
> >>  #include <linux/irq_work_types.h>
> >> +#include <asm/byteorder.h>
> >>
> >>  struct mem_cgroup;
> >>  struct obj_cgroup;
> >> @@ -508,6 +510,50 @@ static inline struct mem_cgroup *folio_memcg_check(const struct folio *folio)
> >>  	return obj_cgroup_memcg(objcg);
> >>  }
> >>
> >> +/* Where folio->_nr_pages sits in the memcg_data word it overlays */
> >> +#if defined(CONFIG_64BIT) && defined(__BIG_ENDIAN)
> >> +#define MEMCG_DATA_NR_PAGES_SHIFT	32
> >> +#else
> >> +#define MEMCG_DATA_NR_PAGES_SHIFT	0
> >> +#endif
> >> +
> >> +/**
> >> + * memcg_data_lockless_objcg - decode memcg_data loaded without a reference
> >> + * @memcg_data: page->memcg_data, loaded with READ_ONCE()
> >> + *
> >> + * A PFN walker that holds no folio reference can take the first tail page
> >> + * of a large folio for a folio, and that page's memcg_data overlays
> >> + * folio->_nr_pages. Rechecking PageTail() or similar after the load does
> >> + * not help: the page can become a tail and stop being one again before the
> >> + * recheck, and a split makes it stop being a tail without any free.
> >> + *
> >> + * Decide from the loaded value instead. Read through memcg_data, _nr_pages
> >> + * is a power of two no larger than MAX_FOLIO_NR_PAGES, shifted into the
> >> + * upper half on 64-bit big endian. A real memcg_data is 0, has
> >> + * MEMCG_DATA_OBJEXTS set, or holds an object cgroup pointer, which is a
> >> + * kernel address and so lies above that range on 32-bit and 64-bit little
> >> + * endian. Should a pointer ever fall into it, the folio is only reported
> >> + * as uncharged. This needs nothing from the paths that allocate, free or
> >> + * split folios.
> >> + *
> >> + * The caller must hold the RCU read lock until it is done with the result.
> >> + *
> >> + * Return: the object cgroup @memcg_data points to, or NULL.
> >> + */
> >> +static inline struct obj_cgroup *
> >> +memcg_data_lockless_objcg(unsigned long memcg_data)
> >> +{
> >> +	if (memcg_data & MEMCG_DATA_OBJEXTS)
> >> +		return NULL;
> >> +
> >> +	/* The overlaid folio->_nr_pages of a first tail page */
> >> +	if (is_power_of_2(memcg_data) &&
> >> +	    memcg_data <= MAX_FOLIO_NR_PAGES << MEMCG_DATA_NR_PAGES_SHIFT)
> >> +		return NULL;
> > I wonder whether we can use memcg_data < PAGE_OFFSET here without caring
> > ENDIAN and 64/32 bit?
> 
> Are you assuming all kernel memory pointers are at or above PAGE_OFFSET?
> BTW, I happen to find that on s390 PAGE_OFFSET can be 0. That alone
> makes the check useless. I guess PAGE_OFFSET does not work all the time.
Yes. You are right. s390 (and some others) can have PAGE_OFFSET set as 0.
PAGE_OFFSET based check is not reliable.

Regards
Yin, Fengwei

> 
> 
> Best Regards,
> Yan, Zi

