Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3CFFC606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NVsEVath
Received: by kanga.kvack.org (Postfix)
	id 511396B05BC; Fri,  4 Dec 2026 04:41:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4C0B96B05BD; Fri,  4 Dec 2026 04:41:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3AF5B6B05C0; Fri,  4 Dec 2026 04:41:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 166056B05BC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:41:46 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A0B75402FF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:41:45 +0000 (UTC)
X-FDA: 85505808570.30.93AB850
Received: from mta1.migadu.com (out-169.mta1.migadu.com [95.215.58.169])
	by imf19.hostedemail.com (Postfix) with ESMTP id 7EEB31A0010
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:41:43 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=NVsEVath;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.169 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796377304;
	b=jutlMpVFgNS7IwfT6nADSE1CeJyYIab2S1EiuCB3jd/+Xme3ff5SNzpPXlUzAfaVVdVPwX
	aEe82FGCxoGypPJYJRZVVmuVExJe+VBgs/paN0hRt9XfQVtOgCEIkx7ayGt9+B8fJ9bH7+
	45/hFqW25msrgyLggqsDm/1bOZwMQp4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796377304;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UKsODTvQrlyrAdtuBDyVNp3YxDcbaetXi9Brja06HIM=;
	b=48Rd3Ew/rEiJg9m8eUFUvpTkDZCU8lRGW6fLY2KZZjE6kQOXWJuS4YZm8iBa/hzzIlOuED
	5spH72Pup0ZouWrgcAzuXCl5qH7kwHs8+9D9ts9i28r8PSmspW3fGPgzyEeXnDc8OTgy+z
	rsKK9LgqZloKWihT7ixr/JDZ8XHKZZE=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=NVsEVath;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.169 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=oYm3qutTa78PG9fQd+KSbYFApmuMsp5Jj7vp5JKQuRk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796377302; v=1; x=1796982102;
 b=NVsEVathmW6sQ0kaQ5CIcNcnFTSqDVlDL2XdxDerO3YgLfb+U8Ofdt0LUjItD2lUEq8ANdM0
 gQW+yR2tFJD+8uxeAYRguqSFPf19V2rdPq4h2tG8LhUTI6xowjUZp3/ZcU8G2VaWCc6kKODgg5M
 xDjR3+ynxUUajF5TxzoBhbhM=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 80deec89a8dd66b4;
	Fri, 04 Dec 2026 09:41:41 +0000
X-Mizu-Trace-ID: 80deec89a8dd66b4
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: songmuchun@bytedance.com
Cc: akpm@linux-foundation.org,
	rppt@kernel.org,
	maddy@linux.ibm.com,
	muchun.song@linux.dev,
	david@kernel.org,
	mpe@ellerman.id.au,
	ritesh.list@gmail.com,
	aneesh.kumar@linux.ibm.com,
	pavrampu@linux.ibm.com,
	lance.yang@linux.dev,
	qi.zheng@linux.dev,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 6/7] powerpc/mm: remove radix-specific vmemmap PMD overrides
Date: Fri,  4 Dec 2026 17:41:32 +0800
Message-ID: <20261204094132.69914-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261201115651.3400202-7-songmuchun@bytedance.com>
References: <20261201115651.3400202-7-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 7EEB31A0010
X-Stat-Signature: bpw7mnsuezt3jmh9sa358wu5di48hhja
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796377303-533799
X-HE-Meta: U2FsdGVkX1+/1yHrZ1qMDrnhYcwRfn9ttoMRwCMRQy5UkRQkfqQgL7s21cK1w101e3rTJFk/nC/PmMFk2oMJ/vv4d+jPphvKgUxs95M2ng5kpXqfscuObBAxOxmyFN2QEilCA338tj0q+6ULKAD4l8OAnlMFCXwCYp8VTsG5AxV7JBBE6K7Yj9j/kMIf8GVeEGJJG+sNkvMHpT4mPDM7PKOkQ53YRr/i9s2/T6nBnOjgw2feR1pXsyY7RvIZbjy1YTuoC0JCctL8JxEt1+GGABptOS4LnqZKdO/0QfXjEAh9yGiFkaFnvwVJIoXlUDIudKD173batNpLLZS3ZQfrp9UcvkDu+1hdFfNsfgc9H2+NckrGFpEOX02gTZ7Vp8N/SQ6wvq7X0TlrDGJM+QYNMD7beqcGnXg/w9z2KXk/pMt+gh5odhf5SRB6mOlPjo5uM1biSezhveeaGA0Plm1EWCAE+i6/VhSp9ElDTTiiCIApRNxDl41rbxXpG+P+zDiuAgtUZVzsIkg7K8mgY5/I2pyS3jF/nF5q3YQr5fz+jzNU8yLunVI7fALNL38MFxKlm7z+erRgbEffO0nuiqn5V45BEx1DuOBmib3uYfShgwjGqogQfFw9pSX01M67LmurOKNoLXu11PbNB2UjtAi2JJEcY0zsJtrQrrNjp3zKsypmvSUxUZonYOWCNgc4axPSChpROSbRm+2v7MO6syQ7kr5rbELhr1AGEw1l3V7UCX5vnMno8NrsAff409rWSMEkvFHsdJFZ5OfphE8e/xEAvD1PjpdCUhKdevlXcEJ3cU7BqMxcHpCbtpdSl3uBOG6410QTQDUkIX3aAKmzSI/6y6VRyHq5TAV8sWZDVG/AWHynLmI3sRufqMVGHI2ZZC5C6kx+A6+ZJdl4luLpCDGiN51nctImu3aDvx+7hlb0OwGBL83agxAI33hD8SXL0k6eH7/LNBBadGI3a9kvara
 KMGmQ5Bl
 C8QMyol82UjwZ657iSOB5HOh3mlV85s3k+je0w0sGCGnFIY4nYs4tcdWqyklCzDUK/VmdxV+RHINDFHF0ZAgw9U1FkbV9se0bAPWyPgzgz+56JLx4Ay8pXUMBwJJZgYiysMEYmPWAKA+T130zuzaTpOyVwtuXCpLemKv9V+dsxiUnQtnwYnTF5z+NmkagHD+JxsQAj+a4CYwOyNFkUA6bidJcpzFp9y+jDhQF2GOkIDWSWWs+sDllm1qK+1rq2jrqXPg7V6T6inwZe2NF8vkg3SmNCAbcVYGV0GLsDB4DThE+Ls5nwlQjU7pfZISQj2GoPWU+uLJei+GEeWvP/ZufrtmmV9FQMR/Z7ZBm+JPFwSmqQTllmT7hXqdbVSgv7EeXbvpsWI2x4ko2Cw7biPwrYyvdUpR5UCx5tgP7Bys0Bp3UBEF/oHySgw4ut+U80zyb/JZiTsSGMzABuxSUiv23OPAWc5XXQbP5Wsfrxz0uOwfnbKV2PHY3L+7Eq585B1y05SQzh5RcrZAfpix9UGGEcA8n6hjxGVtUDG+28osBDjqEucc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, Dec 01, 2026 at 07:56:50PM +0800, Muchun Song wrote:
>PowerPC radix vmemmap population has private implementations of
>vmemmap_set_pmd() and vmemmap_check_pmd() that duplicate the generic
>helpers in mm/sparse-vmemmap.c.
>
>Remove the radix-specific overrides so the common helpers are used
>instead. Since commit 4edd70ee6a7d ("mm/sparse-vmemmap:
>flush_cache_vmap() after hotplugging vmemmap"), the generic sparse
>vmemmap code calls flush_cache_vmap() after vmemmap population. On
>PowerPC, that provides the necessary ptesync.
>
>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>---
> arch/powerpc/mm/book3s64/radix_pgtable.c | 26 ------------------------
> 1 file changed, 26 deletions(-)
>
>diff --git a/arch/powerpc/mm/book3s64/radix_pgtable.c b/arch/powerpc/mm/book3s64/radix_pgtable.c
>index 23deabb53e09..6558fc74483f 100644
>--- a/arch/powerpc/mm/book3s64/radix_pgtable.c
>+++ b/arch/powerpc/mm/book3s64/radix_pgtable.c
>@@ -978,31 +978,6 @@ int __meminit radix__vmemmap_create_mapping(unsigned long start,
> 	return 0;
> }
> 
>-int __meminit vmemmap_check_pmd(pmd_t *pmdp, int node,
>-				unsigned long addr, unsigned long next)
>-{
>-	int large = pmd_leaf(*pmdp);
>-
>-	if (large)
>-		vmemmap_verify(pmdp_ptep(pmdp), node, addr, next);
>-
>-	return large;
>-}
>-
>-void __meminit vmemmap_set_pmd(pmd_t *pmdp, void *p, int node,
>-			       unsigned long addr, unsigned long next)
>-{
>-	pte_t entry;
>-	pte_t *ptep = pmdp_ptep(pmdp);
>-
>-	VM_BUG_ON(!IS_ALIGNED(addr, PMD_SIZE));
>-	entry = pfn_pte(__pa(p) >> PAGE_SHIFT, PAGE_KERNEL);
>-	set_pte_at(&init_mm, addr, ptep, entry);
>-	asm volatile("ptesync": : :"memory");
>-
>-	vmemmap_verify(ptep, node, addr, next);
>-}
>-
> static pte_t * __meminit radix__vmemmap_pte_populate(pmd_t *pmdp, unsigned long addr,
> 						     int node,
> 						     struct vmem_altmap *altmap,
>@@ -1053,7 +1028,6 @@ static pte_t * __meminit radix__vmemmap_pte_populate(pmd_t *pmdp, unsigned long
> 		if (reuse)
> 			entry = pte_wrprotect(entry);
> 		set_pte_at(&init_mm, addr, pte, entry);
>-		asm volatile("ptesync": : :"memory");

Cool, no more per-PTE ptesync :D Worth noting that in the changelog too.

Feel free to add:

Reviewed-by: Lance Yang <lance.yang@linux.dev>

