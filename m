Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69291606A325
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 10:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PjgQky2W
Received: by kanga.kvack.org (Postfix)
	id 474AB6B05B8; Mon, 30 Nov 2026 05:49:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 44C346B05B9; Mon, 30 Nov 2026 05:49:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 314136B05BA; Mon, 30 Nov 2026 05:49:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B2FAD6B05B8
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 05:49:21 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 48E63A853E
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:49:21 +0000 (UTC)
X-FDA: 85491463722.10.7294343
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 8B36320004
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:49:19 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PjgQky2W;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796035759;
	b=rlPSlNjW2n4oQGumprVoKYvm8SLtdez12M+aMR/E0hazLRiCYmbqDvB5Jiwl/m137/222a
	+jEP/Vi/WhMwNVg/xwVu33eR1FcJJ02CmuImNMAOzKmum0CpxXE18KQfV2nkhMKwomDE6O
	z5+9gjBLfEf6E9lzEqU4UsdgK2ypVig=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796035759;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DVbiFRfna/ueuT+4nZ61Z392D/f34D5CorQWS6Qpgt4=;
	b=VnEVMUhAC7xUccyNUB3ERlRlxM7FZiN83t/7K3m9iDWkubgTJX1vfzTfXFDnFL8b4SbpYy
	Iw6rB2i0lqS0Kx7TV4l3H/3AqOujmZTRfHeZCu4UbIBqofEVCmqHh7w2j+TUzWYhzTXvhL
	BGv9R7wwEdpmzO3DzcJDzsbEpzj53/Q=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PjgQky2W;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 20DD961271;
	Mon, 30 Nov 2026 10:49:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3D011F00899;
	Mon, 30 Nov 2026 10:49:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796035758;
	bh=DVbiFRfna/ueuT+4nZ61Z392D/f34D5CorQWS6Qpgt4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=PjgQky2Wqf93ejr5mY6nHFndNFlW5wq5Zg2fspbQkL0ZkhwSdAyyUtrZYVDfhOtPI
	 hG43etj5KFwLFoGyyXI/sW2TpO91PsJFo/Cnf0tVib5YB/zYs0RlIaWf9mNOeNtPl0
	 3T7avMHE2Nppkc/a3GhYp88ZLpsK3w4t0TaMlrm7sOWMZTDDHLCM28Jc6t/jN6kZZ+
	 m5WMMF+tpPgggYm6vtzMye03ERsBlBX3JZAD4Cklz48FbLGkoqxnDWrxrs3hoTbgfd
	 ZZLXa77frHM7n8jfqPSjFqDUm1un4k8vjsgzCpCjZ5fiWGZRCirszWTP+NeRKokylp
	 KiAhP5Cv3xCqw==
Message-ID: <c45c8b8c-0ccc-4e0e-898f-039f84fe1e56@kernel.org>
Date: Mon, 30 Nov 2026 11:49:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] mm: don't allocate page tables with the folio
 locked
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, Zi Yan <ziy@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Zach O'Keefe
 <zokeefe@google.com>, Hugh Dickins <hughd@google.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Dev Jain <dev.jain@arm.com>
Cc: "Liam R. Howlett" <liam@infradead.org>, Nico Pache
 <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, Matthew Wilcox <willy@infradead.org>,
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>,
 Rik van Riel <riel@surriel.com>, Song Liu <songliubraving@fb.com>,
 linux-fsdevel@vger.kernel.org
References: <20261127091344.113688-1-azpijr@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261127091344.113688-1-azpijr@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 8B36320004
X-Stat-Signature: m73i5km4k8rf8y8runmuo4oirj4pcrdc
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796035759-485821
X-HE-Meta: U2FsdGVkX18OJP/QjLcxQz9Hd7jRX1rLjjBAPbZB4LweeQfHO2gUESu0naMyM0rlv0uch/Q9UAHE3bTip2YCJVYH+5pamVteXFDYDY2aUGUiFRBd4LAUPci8nCOsrxHn3xN9uuE9O7pKCXGOu/x8ovUS7/9Omv7H6ms90ZGplwCpsAV+FbnACJ8Lo/HU0xd0xYNA/FX9Wi9A187pVHsl71JYWaOlrDjGkUtLGZmcPJe9udPaS5FwEWPsAWd0cQksOvnta40uiRSKshQfwvIIWWrMCxSxrBMKfabRB8tD0L2EWU+Y1Eki7aZ8UgJ0ILGk9IpP0iDqhJ6rEHbOkqTXYNtgUjHM+tzj4RD231BkRPQ4dSfDfipEVmaqu0rb7gUG3GnEskxaucoLgMe2MDSDEMNnbm6RKRem6BrmmkC9PTCLILQAw8K4kDS+4jG2LkOEs7z/DLB1FMvukskNSW5h/hjvrfpbcRj+XuaS5t98z7FEqkXicEgzeoTf5SRQdUna98a4j9RBssOjM16c6gCp6fERcNgg1KHymH3f8S13gk/r8fMommRFE6/AvQqV3085+rk1OS8UN3lEY/WkpyzCApd4Bd3OnWv2EDqvtKx6yLeI+WFmdjVSHjoqPFvdcfewoon3KlbtyM8uy3znsB/blvETtEzG0PivJ/Uiu78E5ypGamN4snpH18MK6Va48hPiehLXXQoAHbYS2PexOMfugTPpJg8Uk+WueYYW/PoHMOBqX+tlqH0laR/e6aNiBhyHqq2emh0PJDIHSxn3MWCbaozW0nv2cHPw+Umqszm8GhROT1v9BvawFZKswkAZk17k/LVHlMTHHHLl69QIveWTQmqnL2gP7w3RwEVaYD1muvSEWvlVrldRS5jLPxx95z4kwnD8w5rlUDaGiFk5jz/6bfLRXnYlqHP0XTe9I2uwRwzwIxMLjEUfqNkbhKRoJ5btC5+uTkAWq/T1rnkZ5SE
 E6qZ5jb+
 CNA7YAATQLQ7LQIfEAaMUVJN4xdyCrvJ+MoVKe0eFLCxy4b6EwKXyCyIiuTUEFLjJyKbCUbD9cvgd5FITBdHY7rK99sBglQiWpvvd15378vT48kKndbbWpTJTNUwxZYKU/usr4KoBem5xm4Fd3QDOQ0641Y6Y85MYLS5HfyLAl7bpEMAcJUIxV4UOdpmG6B/graqO071KS/19H64mXSVHjyEExvnSJBCGO5c6CxOBLPCQDSFGL4O7gaDxeAcMvI/ZMMJtpFUfNMLvtWiq9CkRrMQroflTGIli+Y/Gi7U8iv9hhOonsU4verg0Ng15mM99RoJxnz+Z9IiFgoam0tYBRXC3S6FUJ5NczwWGvYus+KHGYQJE4FN9o2OQD1+qSSK+4bjvJdnBsywOeCxwyVQFmlmaGjvp4+7xc1psUAuxLkTCz5wXpi+TPsPKO0oI1BnMrkCY+VPxK+EKFYXZKop4Ce0PKrK3f+NAMoTYsN4t8KG7Okg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 10:12, Jose A. Perez de Azpillaga wrote:
> David asked for the remaining places that allocate with __GFP_FS while
> holding a folio lock [1]. The fault path and khugepaged still allocate
> page tables that way.
> 
> Patch 1 allocates the deposit table in do_set_pmd() in a NOFS scope.
> Patch 2 does the same for the tables set_huge_pmd() allocates.
> Patch 3 makes finish_fault() retry the fault instead of allocating when
> the page table went away after __do_fault() checked the PMD.
> 
> Tested on x86_64 and on ppc64le with the hash MMU in QEMU.

While doing some digging over the weekend, I think we have another case where we
allocate with the folio lock held: shmem_replace_folio().

I think the calling code can make the decision (shmem_should_replace_folio)
without holding the folio lock.

Can you take care of that as well? Can do separately from this series.

-- 
Cheers,

David

