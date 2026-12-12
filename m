Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 76E50606A325
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 16:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jy6WlQid
Received: by kanga.kvack.org (Postfix)
	id 68BD56B00EF; Sat, 12 Dec 2026 11:38:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 634926B05B3; Sat, 12 Dec 2026 11:38:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 524676B05B4; Sat, 12 Dec 2026 11:38:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1B2026B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:38:26 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 1D8A9140CDE
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:38:24 +0000 (UTC)
X-FDA: 85535888928.19.DDA317A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 4DB55140008
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:38:22 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jy6WlQid;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797093502;
	b=K8caDoHFiN5WnaQda1imOZOf24C8kkiXIutg6kqJ8L0f1VSj09rbO9LYjHV2COSWhjvF/1
	mjPqJG3jXzfwnRjcBrjumcTR0FdpQ4yTa8JBpeIFHUS9DedfRWvJ/tDjmDv9/dM890qVjx
	kb3n+57dmkajqdfX1O75fg9iZ4qd2M4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797093502;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gumQLXjCeg2CfY8/4pH/Bp/sYZvapcIhYuHqeTwZX4Q=;
	b=NgVR6UGAFo8QJoE5Ez+DowY43IDQY7a20JRIvLFdHmIA00yOozhHVIkoI4LE4rCwgVua7K
	RAd4DDRqZvOXGEFhO1v5dP9TmMOh2CEjk9MI1e1Pb+ItFdRYZmyP0vvJfigWk2hwy9s5E2
	+8V8muoiV3ziI3YQMJlqYIzQsaCWYk8=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jy6WlQid;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6C6A64452B;
	Sat, 12 Dec 2026 16:38:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E9BB1F01562;
	Sat, 12 Dec 2026 16:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797093501;
	bh=gumQLXjCeg2CfY8/4pH/Bp/sYZvapcIhYuHqeTwZX4Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jy6WlQidqE9P+4Wz6O3cuMmkZPcI27qdAMCNCAKQe4xL8DXjZm5qm2qjLSVmCD2nM
	 ysH/E4ll1gOiLBJs/LqpTBDPBmnSmNvSX0I4pDLf4rVCRIaVnjYhFFJDVreanP8IV8
	 yl2cxh/DFZIlWjE8WvPiJy57ji3Bzt6DJg5xjOR7vAC8r2EXT/6Zpbg9MHhL2MwNJI
	 /hedGgY9mJfdUd/XHObAK87sbkM4wm2DTnTZwEOv8gMEBBt2yO/yTUQ3EGAMDa6Fd5
	 d5Wl+jcR8T9ZhmQMUoW8H/pLd1H7toKrGXWwL8DkAPs/FJCclga4i3vjSPAm6LHcTK
	 hzqgwz6z5QBkg==
Message-ID: <101296a8-81f9-417a-9f1e-0d88418ebc64@kernel.org>
Date: Sat, 12 Dec 2026 17:38:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] mm: use release semantics in set_page_refcounted()
To: Pedro Falcato <pfalcato@suse.de>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Andrew Morton <akpm@linux-foundation.org>, Jan Kara <jack@suse.cz>,
 Kiryl Shutsemau <kas@kernel.org>, John Hubbard <jhubbard@nvidia.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org,
 linux-cxl@vger.kernel.org, stable@vger.kernel.org
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-1-9608eebc4f7d@kernel.org>
 <axsTjHGM5VsEysUN@pedro-suse.tail5790ac.ts.net>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <axsTjHGM5VsEysUN@pedro-suse.tail5790ac.ts.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: os6uype96ifcdusm67k3k7pzr4ajhchi
X-Rspam-User:
X-Rspamd-Queue-Id: 4DB55140008
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797093502-265068
X-HE-Meta: U2FsdGVkX1/0SgCNOBpyusmCpOhTZ06tsZkmHjcXxUCkf74Vp9Eg09A4WzToRvW343B44CPCvuuwfkG7m1R8PwaGkEVEb4Rn0Pu0RToYukQ1YG5p8yoiQuqB5/cVuoxHk7WDQJJh2a2LjSruDGBmjboQfAZBYlZl2cQVvht6f8qhkmInnOL2vcOrlmsa5vmuortiV+B1l6PklePBq+9VS+DfAnQ4uOxCbjVl1Rb9NzU4LlB0ifEH2VLibP9jT/iCp2rw2us3YuOvSBrMtOjzAlQbacA97velbCisyfCsIj6oTRco+iPZFMtvkzFk0EnQK728/Hzig/xm6+tXToAfSR5WJh5NBiNJI2sXLeAFMztHblmGy67nHCwk6PBxJ4olffbgY4EMb89mno2InDMlEyzrjaC4PQ9/1GaE/D/B7gwngAbHCeMpSqKQJqKsWCOA++arshSWZ2SFwouqd5L+1jom+ScpRg9kCH1cnX8KzDKaMWL26Ma/NqvnP2wDvkTJZ/++SszXYSw1nWXf5hnhEMeTGqoRlH3H3sQozBZw+A58Mpte9BzwIlXQuJenFnmfVp5UWaL5MSPZ6g6QfzFF7xxRxhQQKAoQf7J/749S8mTqXurwhkGJxga+WtLQNmSQwg4NWQ1kSIKlQOShkbsWkQhn2294X+MUSY+oHyiEXYncFGnsgtZl7zrL0VAWARcCaiaCr449cY6J2wun1v+xFD4BPc3QiA7HEEYApCeRj3aTC++dPISsjfAiaIfLWcHKGJ6itf+nzKgCCkBHTjRRIz83pCN14YPMIlwUOaGpwrlEzgylT3/Cp+SMd2LLCU/vZF0Z0J/fGGZEGIqgUsf/+D5mA6ntLlkfJxqCNZ2f87NZbrVObCXq4cSubLuRDHEy1eiFm95dzH1Nwj7OYcdX/Yl4NnAD4HXahvfTcLGTFRtTYVa2G2lY/2vjOHbRRtrkqOFc8XBV1NvO1H62pjn
 pz87/MMm
 A5BSR/q6fStO2jIBaEwJfg7bMekiCxVdMaTKM/w7CUtj5cAhEabOAxsxQerZI6jHZvtrF7rfVCUkJtEmp0vggTiVSkrTwJJXWsWWyrwpay3djB6+dhnqEqYCKve1lt4013VEL3RFGECdIUsFgMVYqULqM8rqDM+tamXdqYWMRQVYD3ITQcpY1Jt2To96jGq1p9DnFgSufplc6V1SbEvrmZIrT+jIaR5ELlfJw9vlVov4hGwmxiKIQIegRwxXlFfcoRc14yP7FX/zq/WpqLlawRCiZZx/iVfmM2SwubVjTB/2LDivRgNdqXv+FabRfYjQng7XGsRr9Xo4CR1khITwq+CZovfqByUbk9f3tmOWkLzw3ks+FZDYpYtzxxsztR5G6ypVXfcnWt6MgAhPPcmsUCQGLXTz/lIl/iAX6KFxrtB3UMBGx2Mr9uhLa4kbG1gbcPbcgL4fC9fEN1g5Hv7rYBzSpeRH3+EyPOt58VixETXJqG0IUF82pa8xiffSdgc0jAak2lEZ1DUg1QJajo6t8R8NFN4mI5S1b0UrcWKUDWkT+o+nDhRuzRdFm1Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 22:12, Pedro Falcato wrote:
> On Wed, Dec 09, 2026 at 09:20:08PM +0100, David Hildenbrand (Arm) wrote:
>> When we hand out a refcounted page from the page allocator, we can get
>> speculative references as soon as we set the refcount to 1
>> ("unfrozen").
>>
>> Users like GUP-fast expect the page to be fully initialized at that
>> point. For example, they assume that a compound page is fully
>> set up (especially _pincount initialized and can be modified).
>>
>> However, set_page_refcounted() uses a plain atomic_set(). Consequently,
>> on weakly-ordered architectures, we can get a speculative reference on
>> a page before initialization finished; for example, GUP-fast can then
>> corrupt the _pincount, or leak references on large folios.
>>
>> Let's fix it by using page_ref_unfreeze(), which uses atomic_set_release(),
>> just like we do when unfreezing frozen folios.
>>
>> We'll now trigger the page_ref_unfreeze tracepoint instead of the
>> page_ref_set tracepoint.
>>
>> The release is free on x86 and costs a store-release instead of a plain
>> store on arm64. Even when setting the refcount of many pages, for example,
>> in alloc_contig_range(), this should not be relevant. If it ever is, we
>> can optimize in set_pages_refcounted().
>>
>> This has low urgency, as the race window is tiny. CC stable, as hitting
>> it is rather unpleasant.
>>
>> Before commit ee66e9c34fd3a ("mm/page_alloc: move set_page_refcounted()
>> to callers of prep_new_page()"), the page allocator set the refcount even
>> before prep_compound_page(), so kernels without that commit require a
>> different fix.
> 
> Ok, so I should probably destill some of my thoughts, and our off-list
> conversation about this:
> 
> Mainly, I looked at gup-fast's try_grab_folio_fast/try_get_folio(). It felt
> weird that we do so much speculative work on these folios. But there's a key
> fact that makes this ok: refcount never overlaps with any other member. Even
> in cases where it's a tail page, refcount will be safely 0.
> 
> Could this ordering be avoided? Yes, possibly if e.g. you had tighter pte
> checks in GUP-fast. Essentially something like:
> 
> 	pte = ...;
> 	page = pte_page(pte);
> 	atomic_inc(&folio->refcount);
> 	if (pte != ptep_get_lockless())
> 		atomic_dec(&folio->refcount);
> 
> where you minimally touch the folio, don't require snooping around weird folio setup (the
> whole premise is that, if the pte matches, you've definitely observed the folio setup; if it
> doesn't, you shouldn't be touching it).
> 
> But it also doesn't fix every issue and it's flimsy and invasive to other
> speculative users.

Right, and memory ordering is a nightmare. With the try-get it's clear that we
have a full memory barrier and we don't have to worry about the folio state if
we make the allocator side also have a memory barrier when we setup the page/folio.

> 
> Anyway, many words just to say
> 
>>
>> Fixes: 47e29d32afba ("mm/gup: page->hpage_pinned_refcount: exact pin counts for huge pages")
>> Cc: stable@vger.kernel.org # v6.14+
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> Reviewed-by: Pedro Falcato <pfalcato@suse.de>
>

Thanks!



-- 
Cheers,

David

