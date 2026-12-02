Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 073BF606A33A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 05:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=asiW8ahn
Received: by kanga.kvack.org (Postfix)
	id 261F56B0620; Wed,  2 Dec 2026 00:29:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 238616B0624; Wed,  2 Dec 2026 00:29:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 150576B0625; Wed,  2 Dec 2026 00:29:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 91F376B0620
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:29:19 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 287991C02AC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:29:19 +0000 (UTC)
X-FDA: 85497914838.27.E0D6A2B
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	by imf04.hostedemail.com (Postfix) with ESMTP id 3836640004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:29:17 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=asiW8ahn;
	dmarc=none;
	spf=pass (imf04.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.54 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796189357;
	b=rpj06xuuFDDgqpsGG7doC3TViEv509zrogPckf3pJqzsywEk6HQeo6hDBt1xwoTjee/8a0
	25sJoact8CUg5DEbY6bTRDteqNIo6QnVoaoVtOpyg/sUClEyTBan2Kup85HrVrTsdNg71y
	lEJuhl005zhefLYv5uuWp5N0/C63rkc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796189357;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/gLsXwCO88v6gH2I+qPhRjcAak97AysThcGLeY7TIos=;
	b=imPzasFRCYlmnRR2MlwAAiQgSsWDvDL9wLhvjhRy/ULbaVcQybULW7aZ2wVzjeJLXsrvP/
	TYavDIzrwypppHX/kJSqW5cMt6SbVdt6Q2nTCkoyZGYlLu1Quyr32K9TxPEaeZ5g8Bf2ZD
	LJ0OsHG/byKGxG2FJLGZ66IiQkOUegc=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=asiW8ahn;
	dmarc=none;
	spf=pass (imf04.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.54 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-91e7af9a67fso77008636d6.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 21:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796189356; x=1796794156; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/gLsXwCO88v6gH2I+qPhRjcAak97AysThcGLeY7TIos=;
        b=asiW8ahnRiKk65ATXmlCtyoZXi8qejVhVZmL5id71wHPKHIjXUEJZRrqIH7I/gWByd
         FNA+HE4FKFCnGdpHKlxAngz3BOSzzsA6bqDXWQ7+Oc0LZSPcEMP3rNsMM94+HWTmyuPA
         sQJ+eN41Yeqzs5qtSw1vOYmwDKIMl+uQSlrzC6YhdK1lksC1PEou/QJK2OOgscyzWvTr
         DmAJByxbY9x3VP+Rjh7sz0cTfzs68JPeoGRApb/g6jjQTQxAS+kIULxxpnxVZwUEFVu+
         r/y7kPiv/g3njOOzjg+1hX4/A5cR/ujN1BC7LcIhEwQOonW/ZPEbrIyBVQ03rSeJcTbe
         GyEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796189356; x=1796794156;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/gLsXwCO88v6gH2I+qPhRjcAak97AysThcGLeY7TIos=;
        b=zX/V4CT91nZPVRhrquP0rKwZk9plbrkPRBrKyHZ8dAw6hynR01I2YSGhBwqX6a9ezh
         GDtl6pIlDbswWf7mLYZYuQ/5/H+2FqpL/I0+w1vOCVtZMsOCGBUp3iOGE+dPhkbeAHNE
         vavDKjJ3cipJpHwY6zy7bNPe/jATGPTs0A4LKnrvoeCYXSf9xbfEU8kCfkK+vhQV1D+G
         ih4ZjpSGAo5+m9CUAZQBC5XGQjLPEhbgmDMoZT0wcL1plHZBXvfiHMCJL3XOuc/V0tMt
         aU48b5oH24HDRPq7LWIVD+Z6GFu3dDwOFOs+QuWBNiEroQryerpMQCodWShSv1BymELj
         g69Q==
X-Forwarded-Encrypted: i=1; AL+hErHFA6UYJ5RIW4dih6SIHZlRMQiH0H+sk5UOq4wrNtgAItV3Q8F1atFSM6+AdBOwSwdPjqaqy/SAgQ==@kvack.org
X-Gm-Message-State: APuU4Z9/hGwdAMf3a0cSg1aeYoil79BhdMVcFKMxns9w3NxL9WSvAh7s
	AxT0pGku05vwxffxgQKr4AKii00vdy2U+GROkyMzvrWdFKyQmJkajg4QPit2+6sxyZY=
X-Gm-Gg: AZFdTZdvYcVsTe85ZitIqfttEOy3QmvZwdpLa6uJfVdqevnBtetZ94wvg8JwUQwH8B2
	EnDoGSqpmnZZcPTYFtFvCT+aNv+zhIvwZQf9NS4iWUmNlxrRXe8fMpxa45sTv1SDOVb23g1dfgX
	v7IoADuPMFdB4BzVqrOCQS1xLkaK4mEvzV3ZnTa6Y9hS2VakGaDytj/kopifFwRASQrcA8wCtcr
	SUALdYQuLJo+FZrUgEfDU9vPsf1d+RSXLPaeIbax0UrQ9Rh/bQ2RKW0UEs4qb96qPkOnOazgwb2
	EIlV1qT4iFmc9Yv9/z4Fv83MM7UHIYg/UBUFl90Cp3rtur4d1hIwJ0A6JuCNuKaCfqIkLwj7X/x
	Xp+inDfa6aGUU7i7IpfLh+RDwaBXZ4qDlee/Ohe8+9hhyjLXHesLGwmrjR0wKrZIVKX+Q4y8wbe
	Oo+mLzuf4MC2oXlUSYiPfdE9Jn3/DbjNcHYmxo8P0mqJnwg7JivVgAhUxXxtMinjQ1iPEIUrvBj
	Jy3QrPIjolhjVFgT+FqGT4WENFnfsNazKh6UdbnVCUL+PxKpHik594hmUSwv9p6q/1HK2Kx2bN2
	/kfD1AkkBEGrBuMYJGuwUaaUZyYbSPu9OyQqRcwd62pYGGx9Ue9LqGiNn2mnml1SCjpKOwjXjRk
	luNhIkeXqZuOge9l/aRwhHuUI+d83
X-Received: by 2002:a05:6214:301a:b0:921:7f88:9ae9 with SMTP id 6a1803df08f44-9217f889d14mr429145356d6.3.1796189356059;
        Tue, 01 Dec 2026 21:29:16 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921645f50f3sm241010036d6.24.2026.12.01.21.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:29:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 07/32] mm/khugepaged: check the VMA before walking page
 tables when collapsing
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-7-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-7-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 00:29:13 -0500
Message-Id: <179618935317.1767256.9826095834122728683.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: t789j6ynxnza1x3asau4xwqspyy9ba1t
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3836640004
X-HE-Tag: 1796189357-24804
X-HE-Meta: U2FsdGVkX191mYcLq6Qj7GuO1beVsrcW6wlJf5RQMpSRBJSyfCYlI0EzEfvtnp2qiWs+g5ZoIEQ3oqlBkggtJJuEE9EoI1z8gw+maIngQTvh/iFHCH8oXl0ouG4ToJDd6LSnkzDnbQmONt3Htv30A4MLAJ5yb5t52Q/2akC2qVDoVdtvBsrut052LQi4uCxPo3F6KI8qXvSIHNqAOOrmW9Q5PXfowt3Pi/OS2jG8bTAe/zUDQDGmFoIquY/71Uqi9tKsJteZu7nLbXTZwRxxFcpKoILzEhdS/H2lg90FCnp+yXovkjH7X9GfC1ofs6rsabMfpxATq36dTawldw0NpQjiiiZL/biV4vQwgxOgHLVuujfO0bdQuzEgk7NWSSBQf2Z7xM51bsljSYX9okS6qRiYO+0O3PFWc4E6NrGgC3R2AtHZCFglBHNWgyi3BSUfPfzRewF84Vei8zHb8WnqUsn6T9FJvZd2uc8VjN9tWh4IqbVk8g983gQcG61DZmXaH+qFEveeg355u67/PMgDeu0XB+693PkPNYmhxJLmthAm55m46nBdKcXLl5UQfADuAmoIsUxMBFkb10Wp3GkdotJ+E9lHZrdpEQnKiNBYakJF2bGZBzAAaIt3lXE3tjKmgOz8J2jZ2r61mp72BbBfROKSjd1tLo0IWDBn1O3eLm71zoRFc4aaZpIJnnfIzVoO2RZaqsyVrJE3Ek0k/RJ/g8+9revppouWjW5aGF88pObmjxfFSTiYwQ3UJIFCMYtoU5TGo/d2AxksP3ImBa04xAOgY5QIhAJLm8NH87LnwIW+NJb3A8FPdmPfl1yploSEaG2QGILDoibtJDlkPYSY1fHCYLQLYPtNi1AC+NTtqIlDSp/vS6+VQjv/ZpdyBSoBr6DYwWuPbHDZhC/eoxxC9op6GrYd0G9dc3cCTOVlQYCW6zkHQ8Eh42YEh52cQM9URsDNTY54onehDI5DbUI
 qy8wbASy
 9E0gPhxqOor7oxYcHpgnxnAs+hPnFq7o3otYZjreEBUo5+BIXvVdkSd5VEedghIdSAZfIJZUUt99MMubIWQOVeuxe7qHsTZKVoZ6Trdy3hfg8SkE/CjzvMfVbUhtuGfGqgqGtNnaAQO5tKAa5exSV2qT044l73s3JhxvkjsuFUSlOxCNXAr2y8gf9gwl133+/NW0VSIBM+q8hxlF2ENhDkV8f/19B6ojtG/UZ4pM0x9dZUvX/g8fe2qMiCkToeDV97HHsuPmNeRStRXs/94PpTfWtPSm2O3wbeRmnDhRyCxjfG/J1HT5rvehSOdqLIixnEQvSLywn34HacDJKMD2tXpGGfNFyMJPnIrsDDvPtbbtg52Tb8bPWXr5PFnuePJYsbksGXbZA4ftsXgLGjvVgBYW7EuMTdbWDTGBCQ4yq+e2LSQWo/HR1iwazBnqGjwvHJ+Jx85MfYHj6FJkXTTi1OiETiHLJzhMzDkH67YeZeA5i143FgidE8qJ/r7heChpowMryQJ68xFzdlTwIRuufqqRCVaUSd65f9Qk70tvaRmahzJeHWVafskb8kLvbPfDZFoauURYm4cEAnIICHQEWOOifUw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> MADV_COLLAPSE and khugepaged can end up traversing page tables of a VMA
> through find_pmd_or_thp_or_none() before verifying that the VMA is still
> as expected.
> 
> Calling find_pmd_or_thp_or_none() on a mapping with PUDs
> (hugetlb/dax/PFNMAP) is invalid, as it treats every present PUD entry as
> a pointer to a PMD table.
> 
> Consequently, we can end up interpreting the memory mapped by a PUD leaf
> as a PMD table.
> 
> Let's fix it by performing the thp_vma_allowable_order() check before
> the page table walk.
> 
> Further, let's also make find_pmd_or_thp_or_none() harder to get wrong
> by rejecting any pgd/p4d/pud leaves.
> 
> This has high urgency, as unprivileged users can trigger it, although
> getting relevant PUD mappings (e.g., hugetlb) should be rather uncommon
> in most setups.
> 
> Fixes: 58ac9a8993a1 ("mm/khugepaged: attempt to map file/shmem-backed pte-mapped THPs by pmds")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced and validated the fix

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


