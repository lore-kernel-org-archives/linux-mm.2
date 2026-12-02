Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A570E606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 20:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ncB824V6
Received: by kanga.kvack.org (Postfix)
	id C5B316B0646; Wed,  2 Dec 2026 15:39:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C0BE76B0647; Wed,  2 Dec 2026 15:39:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AF9B06B0648; Wed,  2 Dec 2026 15:39:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 81CA66B0646
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:39:23 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id CB8CB120441
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:39:22 +0000 (UTC)
X-FDA: 85500208164.16.89498F0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 1A693180005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:39:20 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ncB824V6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796243961;
	b=a1mgoZ+HbQm1CzQSNofZUSACo2rIJ5xWpuPhqNL8wDdTlvzlU+Wu2ygy6msOa5lKiCS3rN
	aPP9iv2xUL+pN843PR4mmWulcKEtSsg8ZxyrK0P3arLChqEvjfqA8MA+qoFRAYmxAsOC63
	6xHcuxW09X0hrYb8uckgp39dDnD7EPg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796243961;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3ulTO9/8NUCHboPkw/gahpj5DqgOZSZ877/rbm2XJkk=;
	b=rc/w780CJ3GGXSev176L2WLSIg+9aXV4Yo8SY+J264SigV24ED6OFamB5xog26NHEyWjlo
	XxNhA48LNoYHOwcS8H4lZKhY7q13H7pxLTqLw3CMxSux9sbmTykPKVrp4W+is7EeGQPXPQ
	46BLhG6DyZcE2TFrMrecnYKi2sZp3/o=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ncB824V6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 06F2C456E1;
	Wed,  2 Dec 2026 20:39:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 003681F000C1;
	Wed,  2 Dec 2026 20:39:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796243959;
	bh=3ulTO9/8NUCHboPkw/gahpj5DqgOZSZ877/rbm2XJkk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ncB824V607LfL31U1k/UgHOvxUKxLCkTKQqJehuWLGun0FO97BIMINwmkxErgvEkt
	 5NhJ4D/1+d3e7017sMlEFLhmyeweUYyNGAO6auTTHwOyf2jaVZEaQqMgtLQE70SpK8
	 BqVuaUGjibBaIqBdkuFIAjJCO5zMggRdGf6Ok5rXhCVftUsfa1A/TMRomPmNC455li
	 pkF4+KfXZCfBPzf5Y/mknWed8gp5epg8jqxw5UH9j0MOkbyf6emTgrW4vaQULk0xdq
	 5Z9Y4tMxpmCMty/bzWye9CwJ0cMPRN68w+WwvZxsEm7ah2cLJVYZlr1wx1Aw896/FJ
	 X9sW1hv4Zx38w==
Date: Wed, 2 Dec 2026 20:39:07 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, "Borislav Petkov (AMD)" <bp@alien8.de>, 
	Cenk =?utf-8?Q?Y=C4=B1lmaz?= <cenk@deepfinresearch.com>, Zhang Peng <zippermonkey@icloud.com>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, 
	Mel Gorman <mgorman@suse.de>, Sasha Levin <sasha.levin@oracle.com>, 
	Ingo Molnar <mingo@kernel.org>, Peter Xu <peterx@redhat.com>, Hugh Dickins <hughd@google.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Thomas Gleixner <tglx@kernel.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] mm/rmap: don't defer TLB flushes when unmapping
 lazyfree folios
Message-ID: <axCBuII361qxl_b0@gremlin>
References: <20261201-file_folio_flush-v2-0-994d587aec8e@kernel.org>
 <20261201-file_folio_flush-v2-1-994d587aec8e@kernel.org>
 <axBw6dh91lciMtgG@gremlin>
 <5169e528-41fc-4c15-b34a-4ea037f47909@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5169e528-41fc-4c15-b34a-4ea037f47909@kernel.org>
X-Stat-Signature: h8wjf5ttzkx96f8pn45yfgbqyks9urx7
X-Rspamd-Queue-Id: 1A693180005
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796243960-262557
X-HE-Meta: U2FsdGVkX1+9UYA/7srdHZjjC9/3p7A4iAPT8Y3g7dX2vlMajOurJh+n4gjK36OJzx3kxfWKOWo59nRgIXwHh94oSXtVmi+JgwNM8KqIfuB3ClrVJfdqvb2vyy5JbDoz0XHJa5U0odmSQ3x1ZvWHCnuhIwz5kwnfP+SmXSxpSvoCPIyycPNYnGTMA9WlSYGzfTYqZtdg1N316QUMnBIV5z/ZvJyqejZm6VvXFEa9oIEsg8tK1bM/sDrtX+QP3E9U7YWcVtMQgMyaWk1BfkM/sROWgYPTjoNat1Kw9dq8Zxlw5uh/aQAncCxV8dWOd6WzlJcVkNfWtqQtpL+uI4ioaoH1GkzP7afSy7tZmhMJl0cmdMvFArnAm70u/I5G3oTec6Jad4AQFYBNHro8kxOFc4s9yuxM2VPuDbhDAQiB1iNY3hUOhTZOcg+/91BdvC2+bvMt4tI0edEdIhVdPEdPJvKoEvbVGncV5z+YzvNdtVGRbQsaDtz3NkJD16pT5gFWcXjJgS31zM68QTrCDd5bmoI6osdJ4ZW0TQCSgyndqsiBc/0f+UuJQnrJu6vUXURNAg6iPJkN8pXMEG9UfG4WF9Ma8g9hghUZY2tmieL4KQQNS/D6/iqUhhajgWpFk1E9cZTyumGnzNA+heGeLOCOkJ40WeWDIyE3kzrCVIcHbN/SMKFcOX9/TucrJ4Fr1t/+V4KgWeIVE5wrKJdP+Rpt679o6tylrbH49Izom8cdrtmGsobBVmN1uoxZ8mDuJiS3//2Xqo4RRPRRGBK1t1/O7b3uy07tRYhwItHoQ3SwRHNaqYK4z7fQ3w/OUwbGfylk9cYTsOzQktms6iM9qCU5WbCs3Mn90pm+cqtV0A52ZO9G1oSluJsVqfRKR1Mtt1chnm1fljREi3q9ZfdoYH92EZZQBaSqhr1CAEF8dUkZlhqEflr0wh392X6T0RI+R6LUhMSP+G3BCR8iq+NSCIZ
 k+GGbvts
 P2rqAzYotvBB2o/ea35C2sAhNwEgR1yIYZrxhfV8cLP9q2b1GFfvcXTmjPwZ/RO3s1hPp3u3SYuT7DrMfMnpYuPp1fM2V2ose6iltV4d6UeygIQy3q+oh0FSc0gEl/a1Eok3gLYtojQxR1h97N7sKyYcv0p1iK2B9Hu0rhH0MW5542aWKOpl1ZrRPh2p95Lch7qwshMjRPNVF1vRHLKyjcm4G+xGfl+cb3G+air1PMWfbAF2TTwP0GIwGnyDQE3YOykqXvJ0Lmfgc7IaubFu3VBd8K7ReALokZHs7y6aehRVz6U1x3Nx5L7LVqk1CX53gWXFQMWnbhJVAvhh+vmvQpT2bjF4hWUgQo97MKMpLvnfyp2GliY5EIoyo1ykhUUgEX1IePG6fnNU5HdYtZLvWDE8SmBvJpKeRub5AzJ+q/HQuLA3jsOo1BsQWm65QGhWMRbGX934TknVSEtaoNr2b4O/Xl8B4KnxGt/0JwKppMLvQu7juWJo+Wu3fcbcjduixtvnDa4buZQySaPn3vr04qpCL9QfYNLhwrItuQe850sWeKbMJ3Ae3Y5Xuuq/NYg2Cv68bJpGcod6nbio=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 09:36:56PM +0100, David Hildenbrand (Arm) wrote:
> On 12/2/26 20:49, Lorenzo Stoakes (ARM) wrote:
> > Lazyfree seems like yet another silly edge case thing we shouldn't have done (or
> > maybe should have done better :)
> >
> > But anyway, LGTM so:
> >
> > Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>
> Thanks.

NP.

> >> ---
> >>  mm/rmap.c | 14 ++++++++++++--
> >>  1 file changed, 12 insertions(+), 2 deletions(-)
> >>
> >> diff --git a/mm/rmap.c b/mm/rmap.c
> >> index 038435994b99a..7459722d22d9f 100644
> >> --- a/mm/rmap.c
> >> +++ b/mm/rmap.c

[ ... ]

> >> @@ -2329,11 +2331,17 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
> >>  			 * architecture must guarantee that a clear->dirty
> >>  			 * transition on a cached TLB entry is written through
> >>  			 * and traps if the PTE is unmapped.
> >> +			 *
> >> +			 * If we don't defer the flush, we flush only once we
> >> +			 * know that we won't restore the PTEs below. We never
> >> +			 * defer the flush for lazyfree folios: if we discard
> >> +			 * them, the PTE will be none, and a page fault could
> >> +			 * map a new folio while stale TLB entries still exist.
> >>  			 */
> >> -			if (should_defer_flush(mm, flags))
> >> +			if (!folio_test_lazyfree(folio) && should_defer_flush(mm, flags))
> >>  				set_tlb_ubc_flush_pending(mm, pteval, address, end_addr);
> >>  			else
> >> -				flush_tlb_range(vma, address, end_addr);
> >> +				flush = true;
> >
> > Hmm it's like 'should defer' or 'should defer a little bit' :)
> >
> > But I can't see how the 'slight' delay does any harm and as the commit msg says
> > you avoid unnecessary flushes.
> >
> > Claude mentioned something though it says this exit case the 'not restore PTEs'
> > one can make contpte_set_ptes() restore a previously non-cont block as cont,
> > leaving non-cont TLB entries overlapping new cont ones.
>
> That's arch code problems, and would be pre-existing. I'll ping some people to
> understand if something in arch code might need fixing.

Great thanks! Will leave with you :)

--
Cheers, Lorenzo

