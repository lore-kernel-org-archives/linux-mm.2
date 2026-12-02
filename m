Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0225606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 20:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=diZ2iO58
Received: by kanga.kvack.org (Postfix)
	id F2A7E6B05CB; Wed,  2 Dec 2026 15:28:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F00F36B05DB; Wed,  2 Dec 2026 15:28:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E171E6B0621; Wed,  2 Dec 2026 15:28:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 6BCC86B05CB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:28:55 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 063AEA03DE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:28:55 +0000 (UTC)
X-FDA: 85500181830.22.F109029
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 1DB6A180005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:28:52 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=diZ2iO58;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796243333;
	b=v/hS+UhTXJveam8Rm56zC1Ay+AH0SibfqSj8cPkcWm5w+ovlRUYGJymEbN0fzEJCS7xZ0P
	Md7fTFvAdSKdRYV7xqGgvFUMmsmlCHqn17PNRi03k767Jt5kx3UeE0Y4F3UnxxkoLl0Tx7
	EHg2b3NJCthjyC16Jy/X4k8/+Y6SRJ8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796243333;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sF6hqkewfeG+hMB/3KbefqAdXKTKhZvXFsGVySndK4o=;
	b=qYwC9I7Qj3yvOH/C0GqV46TESYzp42R7rQxvK3qSZGgLd9DcyD1UIIRiabtHZEfaj5bwNt
	9Ek1UvPlRe//Mx/nZq18bPgHlRtjZikmEVlRHxjVatEC1sHnHSaumm4I0+7eGVyTClb+gC
	KSX83T66+T5XT9h2SPbwweSQ8iy+Qi8=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=diZ2iO58;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8EBB841A23;
	Wed,  2 Dec 2026 20:28:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6C8D1F000C1;
	Wed,  2 Dec 2026 20:28:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796243331;
	bh=sF6hqkewfeG+hMB/3KbefqAdXKTKhZvXFsGVySndK4o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=diZ2iO58FQzOAGXXBFB1EYcBBo8bqlUmk3ulfiQpLunq3jVkgu5iIYVADnMrL+kSW
	 3YKZq1bQASEoHZwIACy0+fCuvuC7yz5kWIJE1068Oibs/dnJG/l/HCa1R3hDlIKgAo
	 L/JdYikRiR1k9Eup8Hswcq3ZLNDhT/NoZLM+tj8UZsjDdatbJ/MjRSDTsRqJYDxD/C
	 B8g0sJbTXNWWGCrvsmSFAleNdHqjZTg4W5mSLDpZhmY7GYpbvkE0up0P20o03lsivY
	 6djRFiPh1VpGHctsgRyRZpJefW67/q3WMasZ4NYfyXrLQhdTaCnd4uf44NT9A0cHsx
	 kmYc0VQ9z0rAQ==
Message-ID: <bd29fbbb-b769-423b-be0f-76afbd3105ec@kernel.org>
Date: Wed, 2 Dec 2026 21:28:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH] mm: madvise: don't split a PMD on partial THP
 MADV_DONTNEED
To: Zi Yan <ziy@nvidia.com>, Alexandre Ghiti <alex@ghiti.fr>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261202102818.1317130-1-alex@ghiti.fr>
 <DNAE77V55ZSW.2R5MQMJS4U8ZL@nvidia.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <DNAE77V55ZSW.2R5MQMJS4U8ZL@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 1DB6A180005
X-Rspam-User:
X-Stat-Signature: 4f64yjefanghpznjnxak9zcx1dcbjsoy
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796243332-277986
X-HE-Meta: U2FsdGVkX1/UBv1+U9+R8WLEc6M1lKAEFBdeh7yJnXM02gntZuDuZGEyYXt5PsOfUdo90UQNhqOoR+IX1tE1BA/dAewx2aGZK/tLctbzU71cWaL26xGpV9DLzHcne3qh2qcYxhShgNFsYie03aDmlBJUTQ0gDvB8+Vc9Nisn640Fu5vnBTmaRnw98dVF8M6Lsl2SnIDAED1Xis/jgetIW91/0CHCJBTz/0fI/+GtHjRpyVFvkDEzeczXwfDh4iCqWtcugMF0zk0Hly02B2X3hG5TdojhG/1McRbMCfxsedKzQnDU2KeS4JHtAIqYZ4pv/QpM2WWJzoZ9sLGFpzi44gD+rmcFXwtTz+vGxt2WLEHtXvyrCdklOicyRIQ2DC5+86fvaFuczdo4efuUL9AHIEhQB7+gynj+NKK550053c+XwCVtL3zpQffHHgoCpdXyrcSqhOaRSGGE8T+wRAms8ZJiX5d1bYJpLp398rg1ZVot2RKGSMio/7DFUwuN62YIQwmSt2Kus08rhFmRhO0m9kOEl8GuFVCGVsnnA7gBw+23M9Y7Y2w0HcFp7MImhsA9izoGaR34lIE3q07V6gwt1uRXFRZ4AOfSPMIZvjQHm62FCzdVtsYuOzR7llASZyGrXu2wh0ttBK8W/YXlL1jD0OOFN/4lnuCqQPLxf7Y+D0/mwgDGW8qrP0tU2B0iVHbMFTireOgiCqmpi1BtSJOp/BF6MduvIXdKPfwNV6LlMJ5T1s9A/9zzgsVCM0mj0N4RRCZrCLLUtUVXCJv7vvQVHSFWaXNjeE02BJSOhyKX0BSfy5t7F6dmhIb6Xl72tGfoA0JjWIWoIisnpNXYHAtWkMmR8wiNixG5nEZShddgpoU573GJxKge/YMaNAdrlL8pZbjifT8OQmeVkJ6walzsgbUPADvPaed27gX0i84BIHYn1kV2eHyoK4QT3ZNhYQW5/Nz0SIZfdoMbfctwOzf
 psMtoncx
 W3/sKzl84UQBzfYw5O67TvYSyqk5fUiw3Et8bCYF8JBUVhf8MPOGXxoJ2m65MIFXhdJZJrjfpTNPaYMk3gibleY5UslKcrwTWHUUKyhRSzoYVE0nTORsLmggVUu7XV3R0o74q3jjNoQq+pBRjlb8ko4DtQ1cjXAUUd3AHMbYZfR1QtKGAuZAaIelaozrYM+Q35znnlGxRY9HUkAeao1NBuFbBCSvtX4Cf1o4H4EP1cEe40d/W9ifbuTyf973j/JPDPEyeTCJxSVj2FZ5EcFYfDpu5u6oUyh2a/ZFVgswE7xyWq6vcbGY8gPiIa9x2r8gONnIP1EePD8G4h+UN+++AoQ+kJ/cWmvh6NOCf+B0XHQ1iAqo6PIuFRJSqw/r+KIb1LDqalD4brCYhrmd2BEDY1YwCuXwaDohwyLjicvRWIThNVn5Pt4wkvAky1vPlqQ3Yykk700OYeD+2wobCpEeUriTEqXj1uKFGcg/EfUYV7eUaIAXqlbukeUF7Mw/Kd19IrMgL5gNAt3b09OIcNRW+yQlNwNmHf/M+yToMndkDa5WLAW89b0KlO5FzKw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 17:37, Zi Yan wrote:
> On Wed Dec 2, 2026 at 5:28 AM EST, Alexandre Ghiti wrote:
>> MADV_DONTNEED on a range that covers only part of a PMD-mapped THP splits
>> the PMD and zaps the PTEs of the range. The THP itself is not freed: it
>> stays allocated and charged as a whole, now partially mapped, until the
>> deferred split shrinker splits it under memory pressure. Until then the
>> process has lost the PMD mapping, and the TLB reach that comes with it, for
>> no memory benefit.
> 
> Why would you expect the PMD mapping still exists after DONTNEED marks
> part of a PMD THP? I do not think it is reasonable. Could someone abuse
> it by always allocating PMD THPs and DONTNEED part of it just to get PMD
> mappings?
> 
>>
>> Besides, a THP is checked for being underused only once: it is queued on
>> the deferred split list when it is created, and the shrinker drops it from
>> the list for good once it has found it not underused. A long-lived THP
>> whose pages are freed later is never looked at again, so its unused memory
>> can't be reclaimed.
>>
>> When the underused THP shrinker can reclaim the range later, zero it in
>> place instead: it reads as zeroes, as MADV_DONTNEED requires, and the PMD
>> mapping stays. The THP is queued again on the deferred split list, so the
>> shrinker looks at it again.
>>
>> For an exclusive anonymous THP, MADV_DONTNEED on part of it thus no longer
>> leaves it partially mapped: the range reads as zeroes at once, and the
>> memory is given back when reclaim needs it, once the THP holds more than
>> max_ptes_none zeroed pages. Below that, the THP is not split even under
>> memory pressure, where the partially mapped THP used to be split: it keeps
>> up to max_ptes_none zeroed pages, the waste khugepaged already allows when
>> collapsing.
>>
>> The range is zapped as before when the zeroed pages could not be freed,
>> e.g. with max_ptes_none at 511 (the default), or when anyone else may see
>> the THP, e.g. after fork or through a GUP pin.
>>
>> Results on a large production workload (THP=always, max_ptes_none=0,
>> allocator purging with MADV_DONTNEED), same allocator configuration before
>> and after this patch:
> 
> Since MADV_DONTNEED is slower, why is the perf not affected by it? The
> purge is done in the background?
> 
> 
>>
>>   THPs and memory                       change
>>   ------------------------------------  ------
>>   THPs partially mapped                   -97%
>>   memory mapped by THPs (AnonHugePages)   +29%
>>   underused THP splits                   +145%
>>   PMD splits                              +10%
>>   workload anonymous memory              +0.2%
>>
>>   Performance                           change
>>   ------------------------------------  ------
>>   p50 latency                            -1.7%
>>   p99 latency                            -2.3%
>>   throughput                      within noise
>>   dTLB misses per instruction            -0.4%
>>   IPC                                    +0.2%
>>
>> Signed-off-by: Alexandre Ghiti <alex@ghiti.fr>
>> ---
>> Open questions:
>>
>> - MADV_DONTNEED now zeroes the range synchronously, up to a whole PMD
>>   minus one page (2M on x86, 512M with 64K base pages on arm64). Should
>>   zeroing be capped, falling back to the split above some size?
>>
>> - A pin taken while the range is being zeroed goes unnoticed, as neither
>>   GUP-fast nor GUP takes the folio lock: a device write through it (e.g. an
>>   O_DIRECT read into the range from another thread) can land after
>>   MADV_DONTNEED returns. Only a process doing I/O into memory it is
>>   discarding can see it; pins that exist when the THP is checked fall back
>>   to the zap. Closing the window would take a PMD invalidation and a TLB
>>   flush per call, which this patch avoids, or GUP backing off on a folio
>>   being zeroed. Is the race acceptable?
>>
>> - RSS (and so oom_badness()), /proc/pid/pagemap and mincore() keep showing
>>   the range as resident until the THP is split, where the zap made it
>>   disappear at once. memcg usage is unchanged: the THP stayed charged until
>>   its split before too.
> 
> It affects userspace apps checking RSS stats. What is the impact?

I think this change can completely break userfaultfd and other code that relies
on MADV_DONTNEED == zap.

So I don't think we want this change.

-- 
Cheers,

David

