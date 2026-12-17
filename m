Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CABAB606A32E
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 16:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P5WSNaHv
Received: by kanga.kvack.org (Postfix)
	id A4C696B05B1; Thu, 17 Dec 2026 11:23:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9FC9D6B05B2; Thu, 17 Dec 2026 11:23:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8ED016B05BA; Thu, 17 Dec 2026 11:23:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5CB616B05B1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:23:28 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id CB12A160371
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:23:27 +0000 (UTC)
X-FDA: 85553995254.01.3189DAB
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	by imf21.hostedemail.com (Postfix) with ESMTP id 0A3441C0004
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:23:25 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=P5WSNaHv;
	spf=pass (imf21.hostedemail.com: domain of shaikhkamal2012@gmail.com designates 209.85.214.178 as permitted sender) smtp.mailfrom=shaikhkamal2012@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797524606;
	b=0itl9a9CqHEB6cvSfmm1ChQBb3lVxJLJ6VNy/3uYFnb+KnlBTDE6xW3CAg8H327+qzjRV7
	rkonulD16NpJX/yLLB5362nXYTbXDMb9c82yfqpeKULtiJ999T3nwwAsYgtTBGiAhTTfDt
	RR7ZSMTu/poqx7pkrnzDMvriNKcaZOE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797524606;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jUg2t6hRGtD8ed4u/CNlF8IAqaJQ472syqhDaNagGCQ=;
	b=IegUWMdVk48myN1s/B8KvNmm9lWrlv3ECBOQ4OdxuEO3+2fp45VV8l6gxd0BUTxVUFqn2c
	76udYaNZgw1tIlBMdVLSes1wsUXe1o14lDz97tEsB7dskmkmVd7ZGjATBGACi1EzM3MwBe
	xUOOboTU1T/FtWWth2mNSvLCX4/VJQk=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=P5WSNaHv;
	spf=pass (imf21.hostedemail.com: domain of shaikhkamal2012@gmail.com designates 209.85.214.178 as permitted sender) smtp.mailfrom=shaikhkamal2012@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f02f04a426so7026825ad.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:23:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524605; x=1798129405; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jUg2t6hRGtD8ed4u/CNlF8IAqaJQ472syqhDaNagGCQ=;
        b=P5WSNaHvsXh918m+Rrvwt9ql8p+16YKDzsqZ9Jo4Xy3v9z70ldDbhRAq0QUuv2w6zy
         W7KBu76E8t53YhnY4ltpSDdXL23AGYfxpj6E9nJMVohPgRT53MtAvLvN9WAxMXSTgnWq
         LOQpebibqkPXc3FnsAwKWQXo02m5nR52x9o8wtLvOhwHvh2C/v64WB4SNbXvGG+CDrgC
         T+ailJitsq89/GA75MfCWWPcCbbriqHtEraC3+W27j66hPtPEl/moQKqWQ1iBJjzBI6y
         u92S5pLWwf0gqUC60j20oQC7YJQijFDNJjFUcFH1jhFuxuHMcTXfZEk1IUoncc0Szh5K
         +G9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524605; x=1798129405;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jUg2t6hRGtD8ed4u/CNlF8IAqaJQ472syqhDaNagGCQ=;
        b=wgrtVtjtHTuUKC0b1V17npT40zbGdNaQl4kQZJe/18/CexhFgUmOGDabmhJtkah4ex
         StGYa9WHYoiAXtawBYwD4ARGjOBjKC7lTCzEcM2xSIJ0rnFymjz/ZQ1c+bUVBq4ZIGAF
         mTFXOKJHJzvg8f8qxc47UuCmq2BDZ4ZtgVw/o27S7RUJiWZgCIv/JTIO8olwxr6hh9C4
         ppYxmkcmUy3uedYgqTRZm1+Mm+rZvULkgSuxM2lN95KDVKNHGormCEin59UMdtIYiLj6
         HdYYD2a3mij8zWoNWOAmreQ6M1Rn7KxRB8qeiAUSupJFv8AnANo+nosPMnWtSjoKlR3x
         oCSg==
X-Forwarded-Encrypted: i=1; AL+hErG2GTOf7M+8lGI/ZVX9oFhxZKCle4ZJXXPFhwVnpxi0ZVR7HsQbRy76CZiZF8prEKxRiSczZaaZaw==@kvack.org
X-Gm-Message-State: AB4q+uEPMf37GqRfEpOSqJPuVcCG/AUMqkyMYCFVV14NdkBFNfKhTEu0
	5l5eclwrvVFC6gChDYbl+n67ocD/Bn5StNGKlOwByHtJa/rHHL3ikAuC
X-Gm-Gg: AZFdTZftZjxYU+lZlWiHUE+x+XXKwxFbQvj2i7kuGsUr+6Ukm10ju3iNv3jy8G90oGj
	cBW0rVrbcSVkohQZVfyHozQ1wrUm5giro9Uq2QLzoPmDsmPsZlo4d+yK3KB3pSW7lX0xYS0opPr
	ifRDsfpvy4fL1uVScg3JoLmHFBXWTgzccejskFuNNljcajB87DfvUomra+GFjhhmEi0xrdZar8x
	X4pEaX+ezaX09SDY3GALe3w47GDTEQXAaQ1ee2lpeFzxVo61/U66WpmcUESF9PO/5PpW828hzW6
	NNHq3JS9J5jhRpu8oG2ty+dqiamq3Lc4wakFvDk3hiiLdzWQYy+J8+RIGj4aLgJ+iTPqzFMv06A
	XSVQ0YWAtF6UXfX/ZH9NvH4LsXfMgrC5lnHVM7YO+rfvPNFAbZE+1ab0sUkNQcQoAW1letXySKm
	ErV3he79scEyvb0Z/DJrsvGDQuAFHWYPDIW1HzM7ajJLyQITtEMYrD7bVP78x+/Jl97QzAafA62
	tKEqhM2fPRcSodhxhrHezZtIx/9eg6z3nLAlYoX+jSifTG+F9CQUnYI4dtSwK3Ktrb0a559K0QP
	G+vBYdSVJZ7pmXSYAAdKNhBfD5JUzOCdQ7Ph4Br+FyAEHgnvp9LrkO8=
X-Received: by 2002:a17:902:ec92:b0:2ef:effd:4606 with SMTP id d9443c01a7336-2f5488dc30dmr22154905ad.2.1797524604724;
        Thu, 17 Dec 2026 08:23:24 -0800 (PST)
Received: from localhost ([116.73.142.157])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf900esm79172245ad.69.2026.12.17.08.23.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:23:24 -0800 (PST)
Date: Thu, 17 Dec 2026 21:53:21 +0530
From: Shaikh Kamaluddin <shaikhkamal2012@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dan Williams <djbw@kernel.org>, Miaohe Lin <linmiaohe@huawei.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Breno Leitao <leitao@debian.org>, Ira Weiny <iweiny@kernel.org>,
	Li Ming <ming.li@zohomail.com>, Richard Cheng <icheng@nvidia.com>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>,
	linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, Oscar Salvador <osalvador@suse.de>,
	Kiryl Shutsemau <kas@kernel.org>, Harry Yoo <harry@kernel.org>
Subject: Re: [RFC PATCH 4/5] mm/page_alloc: Keep pre-online poison out of the
 buddy allocator
Message-ID: <ayQMeaxzDKZFWdeE@acer-nitro-anv15-41>
References: <20261010162017.62506-1-shaikhkamal2012@gmail.com>
 <20261010162017.62506-5-shaikhkamal2012@gmail.com>
 <094479b1-a982-48f7-ac70-75260edc505f@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <094479b1-a982-48f7-ac70-75260edc505f@kernel.org>
X-Stat-Signature: a5ur61q19ece6huqpn153h7diqchnrhy
X-Rspam-User:
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0A3441C0004
X-Rspamd-Server: rspam01
X-HE-Tag: 1797524605-41378
X-HE-Meta: U2FsdGVkX1/hX3AHVPvNR1GFaqCyXGwChbcL9wX980VuNAMZbmwDd1wS5sLg7EcbQ5MeyTIp7GGDnEvRhl3Wk1QnD8lBh6Ztn2dDPgGFjEkXnZC4TgFGsdz7gXwhyCSFrwCNc492glYyRmvK9t1YoqGzveM6/sGyILvL4V6zCmlPweL7mEpafXb5EMKxpOhQj4k3TvJiaCpNc75+dZll9kncaQo4ROjkZQZRsb2iKMoqQ2YQGC4/880ifumMtcHJN2li0PfW9RHe6kYsOtf/nLwQWv1K2RPNdE9FOK0ajK0uKQfiJbj8dAVa0nZO2WAr9Q8iV1I7vWJYwGGKwg5Z2wT70aD8vKjt7hggBtQWb4OaSSTuaoe+Sei/AlvOKIrQVkSeHAuK68ZELQ8lz7Mfw9YVk2JQZd64aKiN+LReelOa8N9M3AfQ+n6MdOIDRKLQm7asa6tGKIfmxdMAGaRuWgWn39ZGd4UUrKrUF8iorVubjJHTVXYh77n8/aF3J0gNirBD+MQ138+t+PT7yljskuPhyRzCglClpM2Ls0gRox8aGONVIXVW8ID149u3PwYTakKP3gGJ1mTbK/SoauhxVDe4oeg+8psr5bDH7gH6R7+BFE7sl7prtvB7Vkpf4T7smGCtQ31Y9u2AOhYaY7fWiAEZZ7joFMhEXzank9PNWVeQjS9rXtyPWP/0APhSkybSxaVq0+a4KqOg8+oQ1iSVNS1in+tbztfiMOYRcERsBDSaS6DdU5xdUhXOnc22Z7BQ/qETKOH1eWxq83yeGtUexf9lKi2ehAdXls9S9XPV0IKBhKguqvkjrue0ocWpseP9C217f0N4tPSrIosCKrZuRmx0o4xQArxrcMxjnRvKA0EV0vyVCi1Qq44VqqRcoOguCoMhzgj2kEIC0RsV5v/aNlNiVy1Ms5fCdcAfQ8es7fBi9mt1Hf4+4+HxRQiG9MiXdtqjfkFcUnxZoOCUtFB
 2qxDRsyQ
 XKYoa0IuvOGE88M5tSi4GGatdOAwUGpfAo/9fueUohpxC+iueuzl3rguqdvk3Zr7tmyTtG6L8SDoYd7updwOVqhDGknKyhbkHvpSzKEZXwBwi6/w89jKsrZxXSFWt1IhNZ7gFumSCtKTYVGOeMUJ+vXSV1/GDqW9YmaWjjcPHlUFAFkb3kOA/msOGz8QXudNJx+bMiQ3KPBREohYwmu1q+pFbfJNi/gcSiTeaf8JA8GEt2uAZkdEI1VyQ7UtlFQ0BE/npsrA1vyidYtwa/l45o2RTpXVG0LAzz+Mmrj/EogKtRL8rF/pMTIjXffLUnFY9353PtIDnhH/y0Xnrxqq09QX45e2JBovioio7xXZ0DQwesXw3RczsalOI4oeYLh8SfXnKCbBjVWO7YxzzY3A8fWk+gNhz0vhPZQHlUz9DADksWKMYkwUM59feNi1OyWEcVNGOz63JmBCoZjQx8VDTZQqS4le72Q++AbaTW9rzc/qFu7wvi9ZQ/raD9L0UmPzCfzHJfdKPY65pfOn7kCaq64IcSe6RujedDNJGL+O0wb+oVfegcF3VBd22sHxtTNNwHy/V4RIjjh0WHIKWU4hg7taouE1dtuilHYV6EUxjLehRHcQ4zz+qlT8Un4pSB6OizeUjb6kaZsU3qTZZltTA7jnEQT7DSGfn+4PiMQUZuamTki3bSQSPhxwwDt16mwty+uZuEHLX69+pGsWD8ij4+xBJrVenKz6iTB/FOa2AsUkZP7LB5uTnYhaPABKHClRFMzeutaZBZ7uLBhCA4qrHPp8xERzSsS14C64fAYk/bS1zpU89ELx8ahKEXS/amxWMzSO9BAz/FkJfb5Ix+t+q3qRCRA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 12, 2026 at 10:08:16AM +0100, David Hildenbrand (Arm) wrote:
> On 10/10/26 18:20, Shaikh Kamaluddin wrote:
> > The inherited-poison path checks initialized blocks before releasing
> > them to the buddy allocator. CXL device poison discovered before
> > hot-added memory is onlined is recorded separately in the pre-online
> > poison registry.
> > 
> > Extend __free_pages_core() to send a block to free_poisoned_block() when
> > it intersects either poison source. In free_poisoned_block(), withhold a
> > page when its PFN is registered as pre-online poison or its physical
> > address is present in the inherited-poison table.
> > 
> > Pages identified by either source continue through
> > hwpoison_boot_page(), while clean pages are released through
> > accept_and_free_block().
> > 
> > Signed-off-by: Shaikh Kamaluddin <shaikhkamal2012@gmail.com>
> > ---
> >  mm/page_alloc.c | 8 ++++++--
> >  1 file changed, 6 insertions(+), 2 deletions(-)
> > 
> > diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> > index cca67a2702a4..57843df01b2a 100644
> > --- a/mm/page_alloc.c
> > +++ b/mm/page_alloc.c
> > @@ -33,6 +33,7 @@
> >  #include <linux/cpuset.h>
> >  #include <linux/folio_batch.h>
> >  #include <linux/memory_hotplug.h>
> > +#include <linux/memory-failure.h>
> >  #include <linux/nodemask.h>
> >  #include <linux/vmstat.h>
> >  #include <linux/fault-inject.h>
> > @@ -1601,12 +1602,14 @@ static void __meminit free_poisoned_block(struct page *page, unsigned int order,
> >  					  enum meminit_context context)
> >  {
> >  	unsigned long i, nr_pages = 1UL << order;
> > +	unsigned long pfn = page_to_pfn(page);
> >  
> >  	for (i = 0; i < nr_pages; i++) {
> >  		struct page *p = page + i;
> >  		phys_addr_t phys = page_to_phys(p);
> >  
> > -		if (range_contains_poisoned_memory(phys, PAGE_SIZE)) {
> > +		if (range_contains_poisoned_memory(phys, PAGE_SIZE) ||
> > +		    preonline_hwpoison_contains(pfn + i)) {
> >  			hwpoison_boot_page(p, context);
> >  			continue;
> >  		}
> > @@ -1652,7 +1655,8 @@ void __meminit __free_pages_core(struct page *page, unsigned int order,
> >  
> >  	/* First: a block parked by __free_unaccepted() never returns here. */
> >  	if (range_contains_poisoned_memory(page_to_phys(page),
> > -					   PAGE_SIZE << order)) {
> > +					   PAGE_SIZE << order) ||
> > +	    preonline_hwpoison_intersects(page_to_pfn(page), nr_pages)) {
> 
> That looks rather hacky as well.
> 
> I really don't want us to have various source of poison information that the
> page allocator + core-mm has to mess with. It's just very bad design.
> 
> I made that clear in the last kexec attempt to do something similar.
> 
> This likely belongs into memory onlining, which could online only the relevant,
> un-poisoned pageblocks.
> 
> Not sure how it would best retrieve that information, but we should definitely
> not add more shaky hwpoison sources to random pieces of core kernel code.
>

Hi David,

Thanks for review.

Agreed. I will move this into the memory onlining and drop the
pre-oneline registry and __free_pages_core() hook, so the page allocator
and core-mm will no longer need to know about CXL poison.

Thanks,
Shaikh

> -- 
> Cheers,
> 
> David

