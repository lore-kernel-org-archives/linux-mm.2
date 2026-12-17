Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BCE9A606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 13:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6WWH6vL
Received: by kanga.kvack.org (Postfix)
	id 994206B05B2; Thu, 17 Dec 2026 08:14:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 96BCA6B05B5; Thu, 17 Dec 2026 08:14:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 881B46B05B6; Thu, 17 Dec 2026 08:14:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5E7B26B05B2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:14:03 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E85D61201F8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:14:02 +0000 (UTC)
X-FDA: 85553517924.27.78100AD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 2E0AD80012
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:14:01 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=O6WWH6vL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797513241;
	b=uRLLtwZkyj1WnbJvjPDsjwceTlEpuB6yxAIJTm2tXXqnssW7Q1raVnriYfNsNdNsF30u7p
	enDpBlM6IajovL/7rdcNET07+iDlXjYhegOBTIDl5YL93BgApZu3FDbpgOaJmL1YZfqZDH
	TFXLvILyJ4lE6L0btp67ZkEt/v5O7Y8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797513241;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wDVFavIkuigJb/0G7hlLCQl3kp+41vOHGwJIReZVHqw=;
	b=QGm0JlhJaQVirvkN4IyNyN5lj2ydM7IsY1qrzqev7p3+dekdrYXMALWVUyrir/0ZH36KZk
	CFudVbubYM7OgDQ/wGAWlPMsB0pk3B+oNnwRkPd3Xj1NN8WvbSSWQBPCnq/F7On8qFDSj9
	1KVdLCFGZiCM7lPGr8EqNd5zRw/A2TM=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=O6WWH6vL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A651E6230F;
	Thu, 17 Dec 2026 13:14:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D60611F00936;
	Thu, 17 Dec 2026 13:13:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513240;
	bh=wDVFavIkuigJb/0G7hlLCQl3kp+41vOHGwJIReZVHqw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=O6WWH6vL2OTXCAfcDxO7vPzZDaydeXnXJW9KmQAiGVzy7bE7aYHYPXzxS3h1PkCcj
	 tfIbf9Mq6KA/fDauevgZjNDEr9eFIhDp1jXh/OUHfsmCD0LlIgOme06p2NeRYtEkd0
	 q3BtwYVm1eHGcR8fIoA1agf1FIbbpOHypBUXzX7vvFrvqWQcnbm6MS+zMKXeodPZLy
	 oV0TQ5rooOTvciUFrMSZTynUQ+eVubbSU37SemGzCzp+xpaS8c5wxYH+2BGNsQ8Q/Y
	 KeMahvmebedWz8vTCe499ltuw35rMcLc2KRUM4cODJoBudEzFY1qmDTFebPIbc0dnA
	 GQggreWKzPLew==
Message-ID: <1d2b0181-f3a1-4799-bdf4-e6f22706b0c9@kernel.org>
Date: Thu, 17 Dec 2026 14:13:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 0/5] partial huge: early-reserved, lossless promotion
 to huge pmd
To: Olice Zou <zoucaox@gmail.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, Zi Yan <ziy@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>,
 Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>,
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>,
 Baoquan He <baoquan.he@linux.dev>, Youngjun Park <youngjun.park@lge.com>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-trace-kernel@vger.kernel.org, Olice Zou <olicezou@tencent.com>
References: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 2E0AD80012
X-Stat-Signature: ejhnhzabfzzbt6eqmnkw3ee47r4xyzhg
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797513241-844711
X-HE-Meta: U2FsdGVkX1+3Zy8r1A083DG02O8boY14E3jYQV6K6PEOrm2FAuWZzwsJYScsDmnP9q5vi4oCrsrh0DJ6XpA1AF9Qgi55l1ZQTtsJsT0++lpR7HnOQHL+26fT8QoDKsUns3qR/gl+CZ+hP/y4NTeRfMDS9mjBqw/9Vkjej7zinb742PJ87fbDn3J/wsAbHH7h0s6FlScw0Ab35zxe2k9cWRe5nAadOQDJwi/I2O1//PMkmWvIuo6MAn1DUeD5t1oW6dv3xAIgccUHl/qLmCl8cud1iM7orQ+zwTBY+aRzyCLJQrlNZoLV+FxWHrDNmxi30LMo2OFEtqJZFIUCbrRE7p5xFcnMsVJ9klmdLdnn/8qkLZrTmy7SzLmTOoR6ltzJpiHCcCElrhD/gYS4rgbV/dJYhQumVDq10lf+zFHd/efmYzkiOjz/BthpIj+qoKdveH3iQ5HjGBEDjxaFJHFIjr2P9381IL+MDqsSZI6nmnKR9eQoWaj29e2KTpVEVLJDVFKFDGuqig7gccd19neJs/nHjxAOSRmfJCvYhg3OmsDA6Tz2HKB0BCCvMU+M6rTULFdzrq1ebyhDiZhkQd+yNjQ9PqCGf8zbeA4PX/eq6yYILrHmKRv3E3RDJgnckAdb1LIFfO+L0NOHBPx1M86Ry8TBYpBgai4C60cDiw4zHquHwxs7sH95jTT9EQsrH2t0FOha0M9kP8GspTCX8zRicMHHgSkB9rrLDu1o84J0UlaZoZJxncOtzEsEtaEGd9/uH6GpbF3/q7012yLdl13iBk4JUNjB0ouys+QzmSBgd0FmgTqk6j9PeYQF0pe8RKIES+zL4G3GA/o+YePyARf0R79XC5sROaehulGGFvz2W3m500u2OVhqUB/qliC/1cKZaaKEO2NxJAeEA8qNqy1gfBvCkZEpVwuTOs9TFfalcTf9tdMZ5jvkGC8WZONTQdE0kTIp3PYTppE2YfbFGmH
 NGOoEfB6
 MDVgkeRQv+RnGdkdWED3OrndHDvcaLUTxYnGWnyAZDN6/Hiz9vOx7hUeBmTDSrsg4kq1u3+4UjZUfsRa/o59AMWRDeiVYF4zZm49gaZjqhdlyJI0cF4KSQf5rgp7svqEUUoizjnc0RtQbiGNhMnVHEqtDz6ELMWtnGQDdMS0nB1o+v0bTbT9ICFSbSr78hH/JiN3+G/q6FwRjS2vYJnJ1KB7khezyIDjQdUxRv3J32/rGE2Z7o+VhZHC4P9EK9Ig15JlPdUdDT2LwHG/alhpThotIYeiWg1pyisZoTyy0vPsNcq4nfioovpqM2gk7s3jQxr1wKxJ13lz70uZttAnE1V6ba14NmtMUei+a45nwWFmadFFH9pFkEg6rITv7ihbFvNDl2POCTMHV6sugNQOpqE5zZP0abYOo4dhvAAT2ifuv571mA1OrjKKIwb2z02yDWWbHmzwV5HDAh3nWhny3HjYOyxZHjRDNSkex4W6h0VAyvb0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 13:17, Olice Zou wrote:
> This patchset implements early allocation of 2M huge pages with deferred
> promotion. It was motivated by vLLM workloads where large amounts of memory
> get pinned, leading to severe memory fragmentation and eventually OOM. To
> address this problem, the following approach is taken:
> 
> 1. Aggregate huge pages early, instead of waiting until the khugepaged
>    conditions are met and then doing migration. When all 4K pages on the
>    machine are heavily consumed, khugepaged can no longer allocate 2M huge
>    pages.
> 2. Promote to a 2M huge page losslessly, without sending TLB flush IPI
>    broadcasts, while still guaranteeing TLB coherency across multiple CPUs.
> 3. When the machine is short on huge pages, perform a huge split after
>    memory shrink to reduce intra-page fragmentation.
> 4. Compact multiple partial huge pages that are in a half-filled state to
>    free up 2M huge pages (TODO).
> 
> Real-world test results in production:
> 1. The supply rate of 2M huge pages increased by 30%.
> 2. Machine-wide memory fragmentation dropped by 50%.
> 
> Core implementation:
> 
>     write(0x200000, 0, 14)
> 	     |
> 	     V
> 	------------
> 	| pmd none | ---> partial fault -> 1. allocate pmd with partial flag
> 	------------                       2. allocate huge folio
> 	     |                             3. set pte0 with swap partial and
> 	     V				      map folio index 0 page
> 	other fault
>     -------------------------------------
>     |pte0 swap| null | null | ... | null| <=  512 ptes
>     -------------------------------------
> 		    |   page fault in index 2
> 		    V   folio_page()
>     ------------------------------------
>     |pte0 swap| null | pte | ... | null|  <=  partial folio fault map
>     ------------------------------------
> 		    |   page fault in index 2
> 		    V   map the offset page by folio_page(folio, index);
>     ------------------------------------
>     |pte0|pte1|pte2||pte3| ... | pte511| <=  512 pages of huge folio mapped
>     ------------------------------------
> 		    |
> 		    V  later it will be lazy transferred into a huge pmd
>                 ----------
>                 |huge pmd|
>                 ----------
> 
> Olice Zou (5):
>   mm: thp: add PARTIAL_THP base operation and configuration
>   mm:thp:partial: add partial large folio fault and partial huge pmd
>     transfer
>   mm:thp:partial: support transfer huge pmd
>   mm: thp: partial: support deferr split partial huge
>   mm: thp: partial: fixed some pte leaks of partial folio
> 
> arch/x86/include/asm/pgalloc.h       |  18 +
>  arch/x86/include/asm/pgtable.h       |  21 +
>  arch/x86/include/asm/pgtable_types.h |   5 +
>  include/linux/huge_mm.h              |  31 ++
>  include/linux/page-flags.h           |  16 +
>  include/linux/rmap.h                 |   8 +
>  include/linux/swap.h                 |  10 +-
>  include/linux/swapops.h              |  20 +
>  include/trace/events/mmflags.h       |   9 +-
>  mm/Kconfig                           |  17 +
>  mm/huge_memory.c                     | 764 +++++++++++++++++++++++++++
>  mm/madvise.c                         |  14 +
>  mm/memory.c                          | 113 ++++
>  mm/mremap.c                          |  11 +
>  mm/rmap.c                            |  74 ++-
>  15 files changed, 1127 insertions(+), 4 deletions(-)

Hi,

please explain to me why THP maintainers and reviewers should dedicate even a
second in these busy times in looking a hacked up, way to big RFC implementation
from some random person that never contributed to MM before?

Especially just before a well earned break?

You are correct, it doesn't make any sense.

So happy holidays and /me marks thread as read.

-- 
Cheers,

David

