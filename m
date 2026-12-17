Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2126D606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 06:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=guTNvYBr
Received: by kanga.kvack.org (Postfix)
	id C25766B05B3; Thu, 17 Dec 2026 01:15:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BFCE66B05B4; Thu, 17 Dec 2026 01:15:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AECF46B05B5; Thu, 17 Dec 2026 01:15:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 8B5866B05B3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:15:56 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 226C2C0208
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:15:56 +0000 (UTC)
X-FDA: 85552464312.20.2B61126
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	by imf30.hostedemail.com (Postfix) with ESMTP id 431938000D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:15:54 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=guTNvYBr;
	spf=pass (imf30.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.46 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797488154;
	b=ggblpjv4nm5Z1uUv+AjYvHcfBpthhi1gpGkbCknrMEzkhAabOVCmoiT0ujzFjh0IAHD3jA
	3/enuPglLt+ajFv1prqNAd6FAkRSas/2KKjsZ22chfeCwa+QxFx4CX50ELU2Ek6b26iX2e
	fTF+n4R3dCyr9YSY6F1P9u7BROGhA64=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797488154;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aSsf/TJgnVhF7JWcZUTbT/InUKaNiTQ5Lj2h2NZr0KM=;
	b=PeO7jciOZXXlO/GBdj+r9RoL2yHldpCwKaasRzhEDzg4Glr83ofpaTlF2Q5i+3RQq9lRkB
	cecfg7Ktvn2iCH2NrINnMD/RtPG9B5TA1kZTkWi2UDKfOR/BE8dxRR2L0fWPKT3OQb8GAj
	DmTTKxeTB3FJkzzg2UcmJWHbQ5w0OEc=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=guTNvYBr;
	spf=pass (imf30.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.46 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9215934a14cso3723866d6.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:15:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797488153; x=1798092953; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aSsf/TJgnVhF7JWcZUTbT/InUKaNiTQ5Lj2h2NZr0KM=;
        b=guTNvYBrtWhl78/Vh0PxJplybKj5DtIByPfh8MukvPsNGx/TR4t3NA0G711UFDQ+bK
         xJKU6iELM16RKWfsBKeL8buSilA3LQdFimu4h8ZoUhiNpgv3WlbBJUxxkIch62yANT1n
         Rg1ZaEd+eOtvb7U+gUNWN4o+xQSoFtAYIp845L4mSeV4ivIHMHOlwJRQb33J2K/Qd0jL
         nKquMvZaVc0qqYmZHv4w2QvUUvSXD583agNcDJzLYwsQkCmTjAr/G4cJ9PTOgBqn8sC7
         CwNZZ9G9L1P375WVt06YdzPY0/KjjnYv2VBTCs5vm0CCHYdBUANH0h2V+8clg7YFO1tT
         eNmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488153; x=1798092953;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aSsf/TJgnVhF7JWcZUTbT/InUKaNiTQ5Lj2h2NZr0KM=;
        b=fyv5YysKUFEv+4D4qLY5hHrBkRkY2PKogjrq8Ya0wbMt0C98qrKIAK5/vzD2LI9EMt
         2I4Yj5Plq/w+cXpxhccPUn55adM1DMfPEMgEOFa5k1McZGb3iGc3QZoobrNO2wwIRtGe
         iQyLIeOSsXo1yJVfqeYDQ4IpVfX3iPbEz6DQW+QTGYWNuM0DFWpOuZSfCjpIJANq66e8
         P/Y9OXPutM/8EdlJyx/dZulbwC+HSdIE6OV+8lxTRrBDWc1su+eVIe26XuhV/L4v0k6s
         MkSXM8gUlyt2MRb7ievkD1EFU6lqchVVP/emx4N2npnNPpNjAq0m3sucm1rHP81hRKYx
         IAyQ==
X-Forwarded-Encrypted: i=1; AL+hErGO/8PUfWC9xJCv7btiJz38MEBG9dsop/t6xaQ6MV0k4UskCY2dfMg4F4wyocyHLREO/yFKo219fw==@kvack.org
X-Gm-Message-State: AB4q+uFA7/HF/hVeXjeTZNYpEu+2+ItT3eNsWJY872zoZFes9eDVht9B
	YmdnvdZTpvFNmAYFMLdeTKxjn6OHDyMNzn/FCD+teiYaCT6RDXxhyJZWu82V1Xbnv4g=
X-Gm-Gg: AZFdTZdN4Yn9JZfpU8evy3mHaWOrvtP3u5j2ZN1ckqim53Wyi7L72ofKD4uNWQNZ8nu
	ofEyQfdg+JzUUY2F7Y+jGtUM190yOCoWszkQXzJn0X8j1AYpkqW0D1gWWmlphbcihtHzC4rkXkp
	ITHATXAC9vTWFctm1cAf/15vswiOIjxnUBeGlKbrLxoaZK9ScbSL6U+qTP2BE8eOkBalFTbezi+
	xMVRxMOWxJi+XxepNrHmGkiGYkfPi0S4G+q1nezi8KlfqCLL0y5r3zrJaqGCNRGsdJorv0uObbq
	s6atTh1R4kEjOj103Ic7tBuWqSqqQafRmNhORvROVeqPV8xZkslEmTuha7/JGbUNUqt92YHptlK
	wVwJx3kvua16TcdOp/3u0mB8CtZkinjHYmGPG76Pz30gttfIOkwaps5JR2Lpxt9gis7d+R9YIkK
	jYQVi/R/hwhcwtDhM/3d34FWyoXGKoJEB7pDXf5L70D2LCBqwf3abGVQS55/cOmWE5U8m6sfMHv
	FgcKd8/B85EH6EBxAVW+HRnjwqd2eTv9/DVNyem1eAKotiAq664CGXfMnPAYrXe5VMUi74lGO9Q
	PXGHcrEXujp5rVEG7/dM4yJ2dVGOfPScw6k1vQuzXJ5+NH8PZ74gzczWJpI/1TPQ2qNr3WNx8JC
	OBKnStJdWc+mPxwsNPP/W2MdL1Og=
X-Received: by 2002:ad4:576c:0:b0:921:7815:2632 with SMTP id 6a1803df08f44-924533bbf82mr15180136d6.57.1797488153333;
        Wed, 16 Dec 2026 22:15:53 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92455fd410csm1810426d6.24.2026.12.16.22.15.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:15:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 25/28] mm/pagewalk: only walk PTE tables we observed
 without a VMA
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-25-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-25-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 01:15:51 -0500
Message-Id: <179748815160.2329398.14679420506482638529.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 431938000D
X-Rspam-User:
X-Stat-Signature: bdx4kypqdbapiozdzsghk5sc6zxjo8z9
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797488154-647535
X-HE-Meta: U2FsdGVkX192ocyAmkHv+VCOXT8VBakGbf40zfSgaBy3+XIyM8gvhAybEPDQ6yUXnMnm2eYXPvZU8B4z2Pskpk13qMEL2blqjHel/NCbvnE1LJz9ufhTb4T3ulcemPmd6sIKwU/lRp+iqI4dYt94gP3PL19MAaIPZAkRCXybWGJBcQPrSmvFubqLRd9Qu6e4R1e3iz4ZNWUybkOllpNv2ahwOopQY07xbglUkB/elHIeub7CaT6HJSZgvGsRhm5sInZ4P8T8/0o59SgAg10BRf1jwKzey5E4KCvNBI0aXt4K5b+AMMPZa/gOEgjyVrpeWasdGAksC0wsvsJnPrJCUb6buoddsAvH0UYtYpvh5dMNA75vFofK/TKROgHirijAZRBbYkaiPRdwaORJqp27tla6hzrSDECIfLw/6EfS1NsTevG51oHxH4uQI29pAYTDfvbyPZCM8ZuQvSAy20ZnXD9k0LjUlP1ZEb55Qiy8bwqlQMXJkUDZ7zkWUflrHeNeAKc7ARMybaP6dGUnqVNlKpT4GMm3RBXmklICESXUICywTOzVqdMc2AL+NqE3mTb5lQI9G3X4WsZWcoQWmr//IFZ8Yo0Y7ccWkcUR5+9D7Q95cOO1sctlPGHxJQfJobOji2CAe5x3LO8smGz9got16bgtllPQpw7KU3lZTF0SlCz+R3f1JUk0ofFHecTy0FuHfLoGdgBuaNSo81ZWL5LQFU3yVJ+9oKCo5UrATDuYeniSJDwrFlLjl8F5LkFwaQfkZdQTGL921yQ3R6wc2qU1/OvEYYwR4IUEpq8so0zj34vqd5u/AcHDL3XHwIvaY3My797LCw0snX9/oewCcx2ISJF00fQWtyXaVUIW9W8+UmpcAm60bvnbxzNzzNVMmL28VFptz2HcgHwSuj2sQs8XgKFIQmylrXA80U5rwzPAdUWwk8pCI20EruENThGiC7SjJJx88y+Sg/hyo+kHUHU
 LwCH20e8
 oEL28V2JuxPdWLZ8ysQmjK/ryB6W7rXeRQAM7YoQmSwrm+J3xnYM4NZNcfEFo0hgXFD1mab2B8rXvfOX8+Mvafs36HW9RuGSHWRf+MJs2L2WR7agziAJwlTfPq0rV0sZe9RDH/duSwJrg2ZFjJMR8haBemhYUpBPdqZhTD5OUMIP8IjwKVl+RXPc8E/lOffdaggZI4fsNJ6gUBQdadtritZ4u1xGOQVZ6YASkJbe1btc7YHY3Oq1QXEcYKqYa6OppYtDize507BEb9ho2KyNo1s8oEFbCIROHUFzuZOpu5yIYkCZNfGZpuC6vMLkVXhC3QPnwlhT0eXTGbOnFxGV6avDp89H39JDJRPEdltvnVdTiQbVyE7TXp8TeQFj63O5L4/L0A8WFaXWLDh909iXlYt4bTqkrase75DNtVvg3g93olf0OycypGF5+EHff7/wjdP0YsbXeGzZoENSid4L8k4bKkzAf5ilWfbfxhiTps8lwTulMJ1fe3rQLpjQoA57FWA2rzopCWXpV2SRKYVGKdL5S0zpgHRqPNmCWnG/kQLPmi1f6pv7HCK0p9dYuLh7GISG4rw4yqdFN55m+l6rvqCJcbg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> Without a VMA, walk_pmd_range() reads the PMD multiple times to check
> whether it points to a page table, and walk_pte_range() then reads it
> again to walk that page table.
> 
> However, ptdump only excludes page table freeing, not vmalloc clearing a
> huge PMD and installing a new one. So the PMD can turn from none into a
> huge mapping in between, and we walk the huge mapping, such as an
> ioremap'ed PCI BAR, as a PTE table.
> 
> Let's fix it by reading the PMD only once when walking kernel page
> tables, and retrying if it does not point to a page table, like
> pte_offset_map() does.
> 
> This has low urgency, as it requires ptdump racing with vunmap and vmap
> of huge mappings. No need to CC stable.
> 
> Fixes: 488ae6a2b933 ("mm: pagewalk: allow walking without vma")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

one question below, though i don't think it makes a difference

Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

> +		if (walk->mm == &init_mm || addr >= TASK_SIZE) {
> +			/* The PMD might change concurrently: read it once. */
> +			pmd_t pmdval = pmdp_get(pmd);
> +

I think there's a preference for pmdp_get_lockless() here isn't there?

silly things like x86 PAE will tear the read, but also I'd like to
forget about x86 PAE some day bleugh... some day.

-- 
Gregory Price (Meta) <gourry@gourry.net>

