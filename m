Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E10DB606A335
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 07:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=OmntTYWH
Received: by kanga.kvack.org (Postfix)
	id 0B1876B05B2; Wed,  9 Dec 2026 02:37:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 089036B05B3; Wed,  9 Dec 2026 02:37:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F077B6B05B4; Wed,  9 Dec 2026 02:37:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 848206B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:37:45 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1C10EC0344
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:37:45 +0000 (UTC)
X-FDA: 85523640090.22.FB4A463
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	by imf13.hostedemail.com (Postfix) with ESMTP id 8B1AD20004
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:37:41 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=OmntTYWH;
	spf=pass (imf13.hostedemail.com: domain of fengwei_yin@linux.alibaba.com designates 115.124.30.111 as permitted sender) smtp.mailfrom=fengwei_yin@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796801863;
	b=IJt5J66rQAi9NrrF2wG/5ukX+WGaRQCObxnmLYw7AIQbabaNAgPG+5n1wIi5Xfjwykq4Dk
	gra1Eo31b3+rWK6yOn6ERukCjbUTpNyrfgJU2+a2Y1SrVXamx6AEFe4SKmDVAMtE8tKPt+
	4MQV0rDpIbfRo2z6Zq+KsyTcfeLqpPw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796801863;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=C5O/WHrIYrVpHNgY8dZAnNMVLHhYy0ge8YrmXrwn4MM=;
	b=zyZSf+WPplRYvCCmC3z0zXbY/egMi3dlakIBSW+xv4Mit7Rpl2wdkdyASj5NkDaiU9XRdT
	N7ey5Vs6qxVP9bhe9dt2zWRJa1J2ZD1XlWqLMnyzNr4sw1rCfPSj/ODDlOa76zO4SnQUcA
	Qvgi8LmY8j/xrjGcvksaavfPn+RxE0k=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=OmntTYWH;
	spf=pass (imf13.hostedemail.com: domain of fengwei_yin@linux.alibaba.com designates 115.124.30.111 as permitted sender) smtp.mailfrom=fengwei_yin@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796801858; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=C5O/WHrIYrVpHNgY8dZAnNMVLHhYy0ge8YrmXrwn4MM=;
	b=OmntTYWHJA/nCm8pw6AT1uATCUQLMtHNwSCbbapLjxIgkR9QrELG9WZYmXAFFp42LzmWlxZtgZtmrxMUXFABDE7zhAq7ky9vhdeDlJJrPYiWPuJ2gzEPVnZqAnqeV+bhbMQOYpM1rLEdTBEFFZTrs0SKr5dEmToswiBQT6i21R4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R231e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=fengwei_yin@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGsT6Pn_1796801854;
Received: from U-V2QX163P-2032.local(mailfrom:fengwei_yin@linux.alibaba.com fp:SMTPD_---0XGsT6Pn_1796801854 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 15:37:35 +0800
Date: Wed, 9 Dec 2026 15:37:33 +0800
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
Message-ID: <axkFPXFc1YYA_nbR@U-V2QX163P-2032.local>
References: <20261208-kpagecgroup-alloc-v1-1-8e17e17687dc@samsung.com>
 <DNF1PAIBRXU5.3EZ9EUFDLVFMO@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNF1PAIBRXU5.3EZ9EUFDLVFMO@nvidia.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 8B1AD20004
X-Rspamd-Server: rspam03
X-Stat-Signature: hwdxcg6mkx694pnxgb3cc37upgxqjy5b
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796801861-528983
X-HE-Meta: U2FsdGVkX18h3JENd280oWry08YgTMgFUiKWQlXlMw15LPQSLZwSGG8QxNRkYDGRjaPQBaSj5YBCQ9JeXSOf8OgkIR99ZFFNbJivNjv0zJB+WTEdaY5omq4DKONFtiKgcTvHlabD+gUlbhcpq0QUfNIxBtY3l6t0OGyfXGLJXz3idnIVgL55CiHIC0GmhdQ70vfprE7rMzUFe8zis6H0ZKr6VhOxbgVxroRLgTEaqB4rjDDdGNXhUVdhvyTTBHjZDQt+LRSB+yvYQUX3NYlvGH5EnMH/70uJaAbn1cFC14EL5sR5WBOtpOybW5HvNiZIqhCRivC7o6jyjOYbeJmXJORSsTUeqsgX0isxrl57knHC9BdQNag6trPGN4vPzUiQX1YsJd7ZNz0wNQX4BDWYOdJ0YuXwsEHXLHWbqwVaJiyvbniaqDcSJkgOV0Mk8eWfMPBjBfRt5vOONHC0an2R1OPKbIpuLH89TlorOTEpGfn+CszQL8oVsGiZYnHnGa6QpKB9ceoaSMc42Xe/Ff+gchRkvM4mrr1BXi7lI/eqpvKbVuPQajXNZT9RMthYWCJhJ39vrL2uUjkWXCl5Ib0kG/AyMftO3BsXvyUhLc09U2A7AE0+fJwJHFb8vrFxbaJ17tIcqD4kDbm5nd98DgQHTse8NjFTK1LtRG7xRQSHR1aKCIf2uMSzDuDrk1Nk5W4tq+PfooFopAJqHl17L7Rq4DKDbWGy5Mc6lhiq3PVjYx7WRFJ4CPOd46Y3l3lKNyXAcYWnIDqgizhg2zcnayzOYX119FkiN64aCcc3T4CpLBNqApx+l9VQe9WZMD6Qj0PqQZn9/HtOMBN5g2xC8vnXwsOYHqU8ew3INnrrk50xiD7XEmt+IdU6rc9hnJYL298MHARhmrdTtSK72Fb2vsDoo1cs2/G8QEVjBeaRunYZuqSsEi9qZGmBxRAAul+43ENytn5rW/sVbBKRN0XufA/
 bdlR3v/t
 g977P66aLb08Zw8ki4OgeBH+b0HwpPn+kVXpsseYquBS4WlkxCNKS5VUqsyjBlVbNsyUGwKMCMlD0Tzq8TK7dofsjZWEej8fkADg7J3M8m6oXHZ9h8iC2VNxRH7qOVssEONffQyES0bWAmytfHbHLCU3LCa6T5zZ0ffr9Us/Dq9/IsvIHY2QcvcO/l6Ypd4hy6XA8abfaNAAFzQ1bQI8/qUORnbTrylbu6bJhBo8szUhy4vKTHKpUnz0SSI1iIxD2uNdxOeCrYZPMUBq2H9OTrj/aV77SeXDObSv2Y2pOuMpy+kBNvbi0MBSa+d8tAVNWazBrWzlvgMMqFGkRkxeqVsS2mSX2fHqZ9Da2+vpuPcHEBfg+MFeIIO9Cn3YR9nn9Fm/Vu586wcNssFCjrhEYtm90423A7nVii4BHcrllI3ve42KBt2hEOWCdczbMjhsveGnvUoV0Hf74+LkE4MZRHpcv7qTbQcJSu/5cyffnzPpMjA97NjoYzFOkQOGvigR0RT6NjaSzQf/4IzSQpKCR5+vwe7GTfMXq417c00zDGPBzRGqfVnj/TF7rTg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:53:16PM -0500, Zi Yan wrote:
> On Mon Dec 7, 2026 at 8:11 PM EST, Daejun Park via B4 Relay wrote:
> > From: Daejun Park <daejun7.park@samsung.com>
> >
> > page_cgroup_ino() can see a free page as a folio and then load its
> > memcg_data after prep_compound_page() made it a first tail page. There
> > memcg_data holds _nr_pages, which folio_memcg_check() decodes as an
> > objcg pointer. Reading /proc/kpagecgroup as root then oopses.
> > print_page_owner_memcg() can oops the same way.
> >
> > A PageTail() recheck after the load misses a folio that is freed
> > again in between. Set bit 0 (MEMCG_DATA_OBJEXTS) in _nr_pages
> > instead, so the reader gets no memcg. Make _nr_pages an unsigned long
> > to keep the bit in bit 0 of memcg_data on 64-bit big endian.
> > page_owner tests the same bit to print "Slab cache page", so also
> > check PageSlab() there.
> 
> Alternatively, can we limit the changes at reader side? I am not sure we
> want to make setting _nr_pages complicated because of reference-less and
> lockless readers.
> 
> I asked LLMs to come up with a reader-only fix. Since the overlaid
> _nr_pages is always a power of two and no larger than
> MAX_FOLIO_NR_PAGES:
> 
> 1. 1 << order on 64-bit little endian and 32-bit,
> 2. (1 << order) << 32 on 64-bit big endian (the other half is 0, since
>    memcg_data is 0 when a page enters the allocator).
> 
> the reader rejects memcg_data if it matches either value above. A false
> positive is only possible on 64-bit big endian, for an objcg sitting
> exactly at such a power of two, and then the folio just reads as
> uncharged.
> 
> The patch is below (the comments need a cleanup). A test on arm64
> similar to Daejun's has shown that oops is eliminated after the patch is
> applied. Two udelay(200)s are used in two separate runs, one in
> page_cgroup_ino() between page_folio() and the memcg_data load, the
> other in __split_folio_to_order() right after clear_compound_head() of
> head + 1.
> 
> 
> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> index 80a24aad35de1..a85952c977824 100644
> --- a/include/linux/memcontrol.h
> +++ b/include/linux/memcontrol.h
> @@ -15,6 +15,7 @@
>  #include <linux/hardirq.h>
>  #include <linux/jump_label.h>
>  #include <linux/kernel.h>
> +#include <linux/log2.h>
>  #include <linux/page_counter.h>
>  #include <linux/vmpressure.h>
>  #include <linux/eventfd.h>
> @@ -24,6 +25,7 @@
>  #include <linux/page-flags.h>
>  #include <linux/shrinker.h>
>  #include <linux/irq_work_types.h>
> +#include <asm/byteorder.h>
>  
>  struct mem_cgroup;
>  struct obj_cgroup;
> @@ -508,6 +510,50 @@ static inline struct mem_cgroup *folio_memcg_check(const struct folio *folio)
>  	return obj_cgroup_memcg(objcg);
>  }
>  
> +/* Where folio->_nr_pages sits in the memcg_data word it overlays */
> +#if defined(CONFIG_64BIT) && defined(__BIG_ENDIAN)
> +#define MEMCG_DATA_NR_PAGES_SHIFT	32
> +#else
> +#define MEMCG_DATA_NR_PAGES_SHIFT	0
> +#endif
> +
> +/**
> + * memcg_data_lockless_objcg - decode memcg_data loaded without a reference
> + * @memcg_data: page->memcg_data, loaded with READ_ONCE()
> + *
> + * A PFN walker that holds no folio reference can take the first tail page
> + * of a large folio for a folio, and that page's memcg_data overlays
> + * folio->_nr_pages. Rechecking PageTail() or similar after the load does
> + * not help: the page can become a tail and stop being one again before the
> + * recheck, and a split makes it stop being a tail without any free.
> + *
> + * Decide from the loaded value instead. Read through memcg_data, _nr_pages
> + * is a power of two no larger than MAX_FOLIO_NR_PAGES, shifted into the
> + * upper half on 64-bit big endian. A real memcg_data is 0, has
> + * MEMCG_DATA_OBJEXTS set, or holds an object cgroup pointer, which is a
> + * kernel address and so lies above that range on 32-bit and 64-bit little
> + * endian. Should a pointer ever fall into it, the folio is only reported
> + * as uncharged. This needs nothing from the paths that allocate, free or
> + * split folios.
> + *
> + * The caller must hold the RCU read lock until it is done with the result.
> + *
> + * Return: the object cgroup @memcg_data points to, or NULL.
> + */
> +static inline struct obj_cgroup *
> +memcg_data_lockless_objcg(unsigned long memcg_data)
> +{
> +	if (memcg_data & MEMCG_DATA_OBJEXTS)
> +		return NULL;
> +
> +	/* The overlaid folio->_nr_pages of a first tail page */
> +	if (is_power_of_2(memcg_data) &&
> +	    memcg_data <= MAX_FOLIO_NR_PAGES << MEMCG_DATA_NR_PAGES_SHIFT)
> +		return NULL;
I wonder whether we can use memcg_data < PAGE_OFFSET here without caring
ENDIAN and 64/32 bit?


Regards
Yin, Fengwei


