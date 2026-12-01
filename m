Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3E21606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 11:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=iPgdkb09
Received: by kanga.kvack.org (Postfix)
	id B9D3E6B05C2; Tue,  1 Dec 2026 06:58:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B2D606B05C3; Tue,  1 Dec 2026 06:58:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9EFD66B05C4; Tue,  1 Dec 2026 06:58:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6E4136B05C2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:58:14 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id F2652140D58
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:58:13 +0000 (UTC)
X-FDA: 85495266066.28.739D05F
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	by imf03.hostedemail.com (Postfix) with ESMTP id 8265A2000E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:58:11 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=iPgdkb09;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf03.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.176 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796126292;
	b=EGt1MkV4hcbn5u/L5SXVyLI3k/HxD2oGwLOjjgaH4LBtcYTtpLVZe8PUsewV9T2LQjKVep
	hD/X7uYHnfowf6SuFqtUiH5JZJ4g7RZbT5UGLcQxP0CNHhObLFvbLJV6C+JXAglUNMAZvs
	Z3yzXVgHl+DWt+fNkgEK/qs+GjZXKWc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796126292;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sGh6XfQH3RIM4kgvUyyCK061C+QNSDm3+cUhFnAcXIw=;
	b=meQwGfG1vfhI2Hh5Zp6d0uD6qn5h76QdkgsNp96L8cL1aecChrw4iBbPJV4k7oaQ6yjMuu
	zAi2h4LjR4yjVh9os/VF+WK7BeokSP+eyRqR31FvRNYqadpeGkPSFQs2pXhdZ9cg2Amsaf
	2ORLWZWfgpOf5rSxzUjydqskH3Y+nxM=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=iPgdkb09;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf03.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.176 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f02ee04378so90576255ad.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 03:58:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796126290; x=1796731090; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sGh6XfQH3RIM4kgvUyyCK061C+QNSDm3+cUhFnAcXIw=;
        b=iPgdkb09cj2yDF6oFihflaQ/d5yJcRX2zDdgn7PVBsP/pfmPTOxqnDfPMpksnVl8gb
         Yx3JtXOi4H4eZkyyMFo8kWahzcCwdqK0eLme+hS1m6Y1/FGtnp/VF5F1WuS3jVC5B5SP
         F75o4X0Lm6c2WmVjtjXOcLJAFWyCckhTjeJCNNHqngqEVbI8jniSHxDI3QMDi2n/yX6Q
         bmZtDynYB8cZh/d8fzg+HRmzG5it+hpjI5BCu4EWiT/ohfY8RwyKZfqAG/i/GJtKTf/W
         9iU0kptQqxXBdfwk7OZcArqJtIPQ6VuqX9MN4nn8D1aCrt3nDeDnYx4f/0GP5p+OanGh
         vWiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126290; x=1796731090;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sGh6XfQH3RIM4kgvUyyCK061C+QNSDm3+cUhFnAcXIw=;
        b=GcZOrWLWJy4eZBlNLVM2aQadIM1SSMfg7q+M72+yKyYjvWXNRePZOGOeAeSlPz4v8m
         eCLJqA46gKjf9NGC7aMKxuP3Q9oiNafrGjQPO+XAEwt3Vav3Gd6zddXE4S86Ccy03uKI
         oZ9WEo8i9iuPmksCSwC+hgzrYbAQMX/oQa394hvzxoqD6hzHI1PTYi4ZiN66YZVPxtZM
         dZWqmeNSfBiHXdGnHPOgdNCohuY7beykhmcDU8ceVxfdRRPwpH8QyUBA6HRvIKboXwu4
         9j3JCgUPoRGBoz40fxcm0ALzQVdQ17XXxBkH1s/Na2euvWHvC8UdiBACAzNpx7t6qbBU
         Jpkw==
X-Forwarded-Encrypted: i=1; AL+hErGl4ouwi0WEyNixrnL81dN84eWp3BAfF8I5Ac4SXQf3MQyk1kao58dO+e4opOy142uI56iI8U7NWA==@kvack.org
X-Gm-Message-State: APuU4Z8/J+O8V4wtfQeGDWqnMFKrpB1TRNOuhh/Nae0aU4G8Liclm/m0
	seKdWaEgqFdIB/8+oHV3cflGus1Mr6+vGfUICWFb44GFacUVvVkHtSQMQYNrnH7TW3I=
X-Gm-Gg: AZFdTZcc0Q6joTGqmsOYJ0vRjt5y7Dds+/txWKxew7gKTV9f/mLMf0r84v811lewz8J
	hU2s02yHY5jeJZwxuOcxTwkmd/iraoADDfi676CaNa6ITHLyCMI+mcQb7LUp1Dq0j7xF6c55scK
	SvvIRhzyxzQOD52QeW8H2XftrVzj2VmR8RFa/dAu26nOZCpTyyVH3+M3tyccj4UC508pahJ2A5/
	ScjPFcvcWjPiWKtLqmCJcMU+fVkilQM554XJ5kcBeBaRvSA/yRtL4It427WOotKSxZJQkAHXJQG
	rJGbUmLY8Tq+xM5aVCBL9cZjLo2Pk9REWAG+jIjczr7eU+7gW51NjYuh8RVSJxf61kWVjt7+eAD
	7DD4O3Xa7VImdemxCBgtdFSgzkKVAgqqxxfPpgIGZ7+J3ae8/FgHdN3xlm/xJJvXwW/BUGCqfjw
	MdaMGulZiUT9njGRQLPZuzfPLc2ihewbQxPIvva/gcIrtM5k05NepCFkv2V4jqI4qe51inPx485
	RbQ2iTHrWTbzAijNl+lNvTtfIr2GOxKFfLeDTQ5s/FZdP1tq0D3yUw7zR8q/kyJTppwJN2oe7Yk
	ekpV3rK9zDmJLWHYWLRxgZscTAWHpR56Ex0CptoiflnX8L+SWmc=
X-Received: by 2002:a17:903:41cd:b0:2e2:da4f:b2bf with SMTP id d9443c01a7336-2f03f239407mr375891885ad.44.1796126290122;
        Tue, 01 Dec 2026 03:58:10 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm145746915ad.69.2026.12.01.03.58.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:58:09 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org,
	Muchun Song <songmuchun@bytedance.com>,
	stable@vger.kernel.org
Subject: [PATCH 5/7] powerpc/mm: fix uninitialized ZONE_DEVICE struct pages with PMDs
Date: Tue,  1 Dec 2026 19:56:49 +0800
Message-ID: <20261201115651.3400202-6-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201115651.3400202-1-songmuchun@bytedance.com>
References: <20261201115651.3400202-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: wzwi63ugmmozgubsuszbt3c3npd1mcjh
X-Rspamd-Queue-Id: 8265A2000E
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796126291-758800
X-HE-Meta: U2FsdGVkX18exG6CLBen+rxy0z05geXlV93hH+IIKSssBm6yQoaqlnNTy0B51hjA6SSYq8YkUljROthiLaa9oNp4IpA2NUvz6l9U80NK42qqGszw8dF3w70jCHZ/M5ucR5EwAHTc8XNU4MEU0zqkpyldetk2mFRYHJ82XCBdYfD/6LCoiKKEEnbhB9jns1BVFaLZQic+OFKwqQ4hjgVpaj7SQsgkO96MW6erptjBIyWCvXEie6iQBkePAw8rCp9BDkOllZ0ItiGnRjbA3Or8492YvX0OTf8tAMzhNeQgmR8zBJJGDBx2fG95xKaKUJvmIalx/tIfuumeBWD4qlSClpZ2TLy4TUciC+FDWbX3b68K7B00BkIfpCL5mTsP5uEehIa/j/gK1ioWWI7WDObe0QJyRTXz5Ipp8mEf3YHApZEMOrj1NMncdQvw8fG6zgHfkFO5d4pDa/pWSdvFvEkazo6vtkwAGiUNbEa+vZOFYJdoAU9y9fD6XJhPmhUsUI6DG9wynZpOQeD3bYL4I0JEcx/+/MjNStyTCRY9+O4mL7HuUSC+FMIDLlk4S6Y1f+7e2Pz9v4JAXAI9jSWc0Z/e0Kdbavj/KmGPce59nZ6d3vPvNVEAZjZkU0YYPhoFAt4wWrWYO1/8OeQgSFxF7iN/LIXHy71uLn7wlz04DRMaG7SUT4IMt+GJ1pDVXMYr6hh5+keHa2jg1UpxFNT+srhAZdJ9tnCpPNvCb4U+Pwbo4RqlpCyApawKKkjzpIFwdXZEa8mRq2jahScNDPOAzg5lW7Viw+N+iNCyTLXCSrqKHqoB5ZxzpksrX6UWraNte7IX8F95zPsQWQNXHeO7R9GRi1tcp31ymTWfOcZ/kV73aVlHfZstZG4u1Hln8VmAOPAk4oss8wc4zIaiM4ULi4OI8To6M1xoJN3lYpu85f1FjX2z/gwUCeuuS6ITU1roym3qqO5uFgt67G6FaCxNtuA
 LzCnC/Wu
 QUOKhnM0/ptBmiCFHgV0fZI65T/vvy62eDZ21OcavvGOMfQ89Cq/2Rl9Sver8gq2HDPiQTVHLIw1/45YFVcaAZqyLGbjADNHwP6eEvIWMmzsfUmvQs/XuLln3wLisPMIS7GmUyRjmFaB61JHoTfL/avGYMKlSN1K/blnU+y+t0vUfosTUIPE5bRqose7s0GalRaxuVvNcUDKExEQiSibYfP6WAlsOewmh0TUDeB2R/d5NsKNJGiYPegSLRy4VnmSyspkoAzZMA7q7Qr5QzArjRgK82RUZpj7jbysh4B57yjoAHxWOJadBaShth+UXRPqfZEwYUP31C1Ti/unAmD4BoCcCBh8tcIFAQrbvNojLccZCKcpIUCyq/4DOMynk6cLWsRaK93AsBbgMWx7AikyW3u30BD0kT8s61f2YC9NgcFaLBRpnENP+MjDAZ4Omm71OpWCJ3SjZsxTqwA205JkZvRcqPVgRHP810EvP2WjJKzHgwBR1pkUMowWfTijMO7EMrlfcEwhYqDtNDI/YylqXebCnGXUkV7q4lBkslNEZ/LGk5HJmNVehSRcyTBUuNcVU3QbE3/1OJRs7jM6zDu9LyFap6kXMNYryG1oPXccGynt+ZOgRUVtMl7+mNEHDpEgPN1SAgG7fFHYC41DOplpoBGh0+nNza2HB+9KKQhl3StB8C+KsBy3YI9pNn+2JSyCHZd5MASBL0mzOC11nFFbtFQ/WvOkUzn9IZr+2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PowerPC radix vmemmap population can reuse an existing PMD mapping for
a device DAX range marked HVO-enabled. The reused mapping is ordinary:
its tail struct pages are not remapped to the shared tail page.

Leaving the section marked HVO-enabled makes memmap_init_zone_device()
treat the range as optimized and skip initializing real tail struct pages
that remain in use. This first triggers a zone mismatch warning, then
faults while initializing the pageblock flags:

  WARNING: mm/mm_init.c:600 at __init_single_page+0xd0/0xf4
  Call Trace:
    memmap_init_zone_device+0x164/0x430
    memremap_pages+0x43c/0x93c
    devm_memremap_pages+0x3c/0xa4
    dev_dax_probe+0x264/0x3d0
    dax_bus_probe+0x140/0x1c8

  BUG: Kernel NULL pointer dereference on read at 0x00001400
    __set_pfnblock_flags_mask.constprop.0+0x34/0x160
    memmap_init_zone_device+0x358/0x430

Without these diagnostics, the uninitialized metadata remains latent until
userspace accesses the device DAX range and triggers a later panic.

Mark the section non-HVO when reusing a PMD mapping so its state matches
the actual vmemmap layout and core ZONE_DEVICE code initializes all real
struct pages.

The Fixes target predates the section-based vmemmap optimization
infrastructure, so this patch cannot be applied directly to some older
kernels. Older kernels instead need to pass the vmemmap bounds to a
range-aware vmemmap_can_optimize() and reject optimization on PowerPC if
a PMD leaf overlaps the range. This reuses the existing mapping normally
and makes core ZONE_DEVICE code initialize all real tail entries.

Fixes: f2b79c0d7968 ("powerpc/book3s64/radix: add support for vmemmap optimization for radix")
Cc: <stable@vger.kernel.org> # see patch description, needs a different fix for <= 7.3
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reported-by: Pavithra <pavrampu@linux.ibm.com>
Closes: https://lore.kernel.org/r/97f85592bb78a273be8519e6897e7f9b9bd31469.1793070429.git.ritesh.list@gmail.com
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Tested-by: Pavithra Prakash <pavrampu@linux.ibm.com>
Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 arch/powerpc/mm/book3s64/radix_pgtable.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/mm/book3s64/radix_pgtable.c b/arch/powerpc/mm/book3s64/radix_pgtable.c
index 63f369d296b4..23deabb53e09 100644
--- a/arch/powerpc/mm/book3s64/radix_pgtable.c
+++ b/arch/powerpc/mm/book3s64/radix_pgtable.c
@@ -1255,7 +1255,16 @@ static int __meminit vmemmap_populate_compound_pages(unsigned long start_pfn,
 			return -ENOMEM;
 
 		if (pmd_leaf(READ_ONCE(*pmd))) {
-			/* existing huge mapping. Skip the range */
+			unsigned long addr_pfn = page_to_pfn((struct page *)addr);
+			struct mem_section *ms = __pfn_to_section(addr_pfn);
+
+			/*
+			 * Existing PMD mappings can cover the edges of a valid
+			 * HVO populate range. They are ordinary vmemmap mappings,
+			 * so the current section must not be treated as HVO-backed
+			 * when its struct pages are initialized later.
+			 */
+			section_set_compound_order(ms, 0);
 			next = pmd_addr_end(addr, end);
 			continue;
 		}
-- 
2.54.0


