Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E81F3606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 11:58:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=W/Wm9o5X
Received: by kanga.kvack.org (Postfix)
	id ADA006B05C4; Tue,  1 Dec 2026 06:58:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A8A936B05C5; Tue,  1 Dec 2026 06:58:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9044C6B05C6; Tue,  1 Dec 2026 06:58:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 61C096B05C4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:58:19 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id DA98C1C4906
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:58:18 +0000 (UTC)
X-FDA: 85495266276.17.4D0CD41
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	by imf28.hostedemail.com (Postfix) with ESMTP id 792D8C000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:58:16 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="W/Wm9o5X";
	spf=pass (imf28.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.169 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796126297;
	b=UNXmkxCg08D0DSQrF/IA+8ES0zosys37Lau/+uOpNgvwzWnb+QtkfqRzM6cnICw7UbkKeW
	quG19fcAvOGR7DLe/rbjmmwpcj4UrB/bf8QQ2CiI5KhUvoXUD6ckNC0EkRxnY9frn5I9XZ
	LycfpKn79+tNw3qvSQlC9X4dY/flpUA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796126297;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OudatrPC2eQWbzXHMaxf09Deh87d/NdzIyo8+RKGcFg=;
	b=vwQm1zrpJKTEZolrg07DeTIJmKLQZmWgb0przQT/YIGTjlxt924eByibJ3ESCZm2vGfBnG
	u9fc0boOCAu0kwo1aJT/GCAeXpwixmyzV05FDmofi+Ojaptb4UOLFUy95BlFMzdL+hTixL
	+bOt8LHI1nv9OLmy/ZVs9OLhrYkPzIY=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="W/Wm9o5X";
	spf=pass (imf28.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.169 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0426a65e0so65903485ad.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 03:58:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796126295; x=1796731095; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OudatrPC2eQWbzXHMaxf09Deh87d/NdzIyo8+RKGcFg=;
        b=W/Wm9o5X7eTVgH30YqDm2wvq7WsLLZ6IXwi0W/+qsGQAPW1asvURSSOQWAzR/V7dC/
         HhE2EjY1DnHjFo2zKRJ5Xow4hVsg70HkbYd78SNsnFvWiAv+kEa2TIVm2QTjBMTpxy/Y
         xSXTJOkN2m/ww39oqSSb1CpnVvQSOAHJ7VXu2+DOo/4JjLKBdyXvRvSt5lX9D+BcoJTK
         JpBDXIfHRouWS7DM6OfaRa0pdB5TVf9ABxP1hRAYBs5WvDOEjP2qRixXRCgKT6PHZO3W
         9MdRKe53vArpBO3Z3MolO1BmziDbUtA/YblCQ5dew0jyxy1jNH2o7uDKTVzib8c5J9xy
         +eVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126295; x=1796731095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OudatrPC2eQWbzXHMaxf09Deh87d/NdzIyo8+RKGcFg=;
        b=u1P6s5YSiZvN+GONVqrjmssE6rUOV2Ch/OWYXqEHbdRF/bfZIApyiMg7oFm8Eu5pMZ
         M6Rz1yVkL4RxIRv7AhiCPgsSjBOdklyvkv0C4sHPoXVrxUGji23alRaMi99gCqeIrbbV
         S+EfXfjjI14UIHUwJuQ66VGnRaBse+KdbIvlOzYPcvh//fYwJptAUvD4TOmFYp5wGrsI
         6u9oRBtJR7OXWpM5kEIia+dCcs7hSDuGSw0nd0LU2kVfgKvMMosu6/65i/KkeZmd2vi+
         asA/VCEBClZFC35bLTrcWpOpgIGbVmVLfAQ5e9//nPLMQLFgMQvRkbvMsxm4zHX9RCcN
         FyaQ==
X-Forwarded-Encrypted: i=1; AL+hErEklEuM0Rnh9/XfrxC+sl8rEaO3/ru74DIs4+FZJY16z0g6UEefCwTlEJI/p3blqwGmEhQJXni69A==@kvack.org
X-Gm-Message-State: APuU4Z8hUgrBCkPunOKxs5yFSPg9Il27SjogbOIfwbtZkI0g/u58YEhJ
	cFRoMH6If4maYetrXn/5PwPkeSFX+9gquSDyYsOx7WW9Rn0JsY1V+Bi3mgm6afm+pV0=
X-Gm-Gg: AZFdTZeSGsWx1q+dYwkXkesDvVweP5O3zF3XcA+UCYcbXyEhUxeCn4yHVk1Tg6gmAwM
	wWGyFCOhQKxLgCHZGQf+yXHPsFAYcWp3sE5OeIlWlW1+hg6TSJsQFMV4rjfUzfma6v46FolICQo
	GblDoCxCeLmGPTWXGZzzHzxRT2VydSsNL+HHghOtZ24nlPCkZIXoA/WIXCYhSgkUmY8HU/rDUxO
	LIFnqiDKuWCosy/5n3duJFpJqmnQTAdco//x8VK9/72C61xiqqUBdckwCTzfubbxk+t+SeRmHE5
	S51HlKnslIMSyZVp/cqgOxU0pw8gMufKTa22+9QjROdZ5H2alB9ky2CFvaqzTBQkPFl1z4GHJjR
	iyuw207hEwOF/2gAjRhJhLUDonn66lMRPHfxn1S01iLx8GgdydWgzBpu6yJulWsVMOLpopy1XNd
	17Xn5NMnrddBpbnc++4z6sIs/FWeGXhPf0N/MaO9ZoQO7qHUKC1XJAOn5IQlv1WOMOQQwCnvMRd
	u727JcTVdixspCS5svK50Y85WQ2ZlJkVqZprd1fxluJd8m2il9ntBahUK4v0Da7Lj8rNse9v3UK
	oHtV0ggm+InBbFAURglhH3JVIbU/ZgMFN1wiplt9ST8DzZWFaJ7Mbolfi2caw9iBCFjtYoHf
X-Received: by 2002:a17:902:e847:b0:2e8:c331:fc30 with SMTP id d9443c01a7336-2f03f271af1mr328724135ad.69.1796126295151;
        Tue, 01 Dec 2026 03:58:15 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm145746915ad.69.2026.12.01.03.58.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:58:14 -0800 (PST)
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
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH 6/7] powerpc/mm: remove radix-specific vmemmap PMD overrides
Date: Tue,  1 Dec 2026 19:56:50 +0800
Message-ID: <20261201115651.3400202-7-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201115651.3400202-1-songmuchun@bytedance.com>
References: <20261201115651.3400202-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 792D8C000F
X-Rspam-User:
X-Stat-Signature: tbxgf8fczznqktkwjbbim45d7m8ouzm9
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796126296-757270
X-HE-Meta: U2FsdGVkX18FAnVTEqJVk+1GPIhDRJ2cU5Z8zgv9pIKdqKylY0Zf8vF4+qx09eUqk9mCzTC5fPrsW911108HO/ajifFK8ifKFSgCkfUuT6dPJW3o2xtTIBI7CwXitsQPzwWYXisvRXzi3Ua/xxFVGQsKfU7eNtWajznHIAgV/9x+Ys4WE+fT9RKGInvOLg4MalnvAUmTmjbCPE4c0+QS0+p3qWBVgWMOsJJdK7AnToVSCz1VtsBl2iS6a+ZvALRziptgUmD5ySfgMziRWghRgdClDyDAA684/5Z/ytoY0VBdA062LYm2geA/MawmjC9vHl5vviYIK9pMH6KeioPdbDQMOg0irjekKz2IBGo0hbVXBMkgG4LU5cWROPXnimSzoLbCYOf9flk5he7GRpqntL574iQF1MkQZr7szwHZwxixk0GB1jaID1VY8ZoVvogdJK83qNO2zz/QBOz0pinroLO6cIcNEjIIZHOJs15xGV7/mWkwXfSfOsuN42FFA09PbACkNZadynJKnilxQCQysMS/7EHDqtfxgULyfH/N/6zVsyk0yQDvsD1Y9C5mAqcehDa6HrBHUzy/EreqeZ28ybIGfVMmrfnzsVvrp8de64gDx/sOlZkypN4byYrW6vnGAJV5IciKEHwiLhf6kG7IwENQpoDJvabJCeJWzAtIZQKUPBUloYRronxYLL2wycjqw8KlBQTIpOq5ugkHdNmXTbSXhsxmKGeFiLv8MIxbOQT2/wkmUIQkPnF6S2WoP4lnjqkObYHZycydZK7KwtKQLak8x4hQRytUsgLQfepOLMFZSUpZ+rvEZgb2S19oSU0rrgyr1KCj9Zzkfozz5k2QqNgByOSJLBQKKWSiuGUsMwlZRnSPDR+kkVw2xjEvQNaySLt5bVDAj5bvMCq0RYdKjbypptYnpT1cTeZ7M4RqUVLuYfYXIEEmahnojM7rukhsXJaavURRPdH5aMMsz8T
 BN8SGNtd
 iRhOFs+X+r8+Fjua5uipCF/CAuk5cqz1PWH+wU+d8+SpU9KBKTYKGLY2/1mdE2nzJKLYKR5AOWFFxDmtUbuYd5zY83oLt+lsG5kn6fbKzXf4WnVe7ptV3IF7oFNM4+wFdAK7hizvCSWv+HydDhk6166kKenhbZW2cc1qOQntpVyk6rxXWnkFJEdwy6xzOMIEK3Red+H4M9LoL7efJGAoveCkYX3fo1W5EO+8d0/ysWIWVLXM9u1F39mTa0jh0pwSHrwOj5m+dUStZXl23b3ICSV9UJTznjkkBthKBlXPvPP4Wz53Bn5NoJSTaz5Xj82pAF+YwSMkv8wmOCDX0+P3pM6WwuE1w4fb94CURSgRvXfxuHxXa6dz5e32pZNOp/ffjelSpNKjobJwukMLXLUJ33ks1XfRpyf3bl/ASSGeQCyinmqYH7HEfmyZ5Hkrn0eAwhrgy1WG7ssQNkKGiXAcil6FHY+eDtPY9ISRy8XQiZpS1+pa7yrE5kh0FigR9yZomqticCltANHo83V4AGZmWv8HFEKzYcI2L2OHH+HtbA00FYYsGjs2CmDY5JJTcp16v3XIJu3DOx/FkpO4trwhjE9eyfECHm4q/sxvfO2PaBQNoeEQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PowerPC radix vmemmap population has private implementations of
vmemmap_set_pmd() and vmemmap_check_pmd() that duplicate the generic
helpers in mm/sparse-vmemmap.c.

Remove the radix-specific overrides so the common helpers are used
instead. Since commit 4edd70ee6a7d ("mm/sparse-vmemmap:
flush_cache_vmap() after hotplugging vmemmap"), the generic sparse
vmemmap code calls flush_cache_vmap() after vmemmap population. On
PowerPC, that provides the necessary ptesync.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 arch/powerpc/mm/book3s64/radix_pgtable.c | 26 ------------------------
 1 file changed, 26 deletions(-)

diff --git a/arch/powerpc/mm/book3s64/radix_pgtable.c b/arch/powerpc/mm/book3s64/radix_pgtable.c
index 23deabb53e09..6558fc74483f 100644
--- a/arch/powerpc/mm/book3s64/radix_pgtable.c
+++ b/arch/powerpc/mm/book3s64/radix_pgtable.c
@@ -978,31 +978,6 @@ int __meminit radix__vmemmap_create_mapping(unsigned long start,
 	return 0;
 }
 
-int __meminit vmemmap_check_pmd(pmd_t *pmdp, int node,
-				unsigned long addr, unsigned long next)
-{
-	int large = pmd_leaf(*pmdp);
-
-	if (large)
-		vmemmap_verify(pmdp_ptep(pmdp), node, addr, next);
-
-	return large;
-}
-
-void __meminit vmemmap_set_pmd(pmd_t *pmdp, void *p, int node,
-			       unsigned long addr, unsigned long next)
-{
-	pte_t entry;
-	pte_t *ptep = pmdp_ptep(pmdp);
-
-	VM_BUG_ON(!IS_ALIGNED(addr, PMD_SIZE));
-	entry = pfn_pte(__pa(p) >> PAGE_SHIFT, PAGE_KERNEL);
-	set_pte_at(&init_mm, addr, ptep, entry);
-	asm volatile("ptesync": : :"memory");
-
-	vmemmap_verify(ptep, node, addr, next);
-}
-
 static pte_t * __meminit radix__vmemmap_pte_populate(pmd_t *pmdp, unsigned long addr,
 						     int node,
 						     struct vmem_altmap *altmap,
@@ -1053,7 +1028,6 @@ static pte_t * __meminit radix__vmemmap_pte_populate(pmd_t *pmdp, unsigned long
 		if (reuse)
 			entry = pte_wrprotect(entry);
 		set_pte_at(&init_mm, addr, pte, entry);
-		asm volatile("ptesync": : :"memory");
 	}
 	return pte;
 }
-- 
2.54.0


