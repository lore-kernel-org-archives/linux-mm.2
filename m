Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F44B606A68B
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 08:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L6ObzII2
Received: by kanga.kvack.org (Postfix)
	id 0A88F6B0621; Wed,  2 Dec 2026 03:36:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 080436B0624; Wed,  2 Dec 2026 03:36:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EFF256B0628; Wed,  2 Dec 2026 03:36:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CA0AE6B0621
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:36:22 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 23D4312021F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:36:22 +0000 (UTC)
X-FDA: 85498386204.25.66D21D4
Received: from mta1.migadu.com (out-135.mta1.migadu.com [95.215.58.135])
	by imf18.hostedemail.com (Postfix) with ESMTP id E63011C0008
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:36:19 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=L6ObzII2;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf18.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.135 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796200580;
	b=cKQ/fuzPy8G2PxTE8P87OZJ9d2vPH9mCnW0yvxS5KBubjZogdMaHuF+hpj20Zp3I0WXyzj
	1L0VXF8o7nOj7dAjtN91UX11Jg1uIn1LNo0dI8KsJyF+kHlaa14McOWexW5abf2+lqXwR2
	yUBRBsW71e798vP3yvrRcQh2u1WRs1g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796200580;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xNz/dv/lvNRaZkvUC9Vh65Yp8Wnyl69y/2MGn28lTbM=;
	b=mZ0tGR7bwJSfSly5CcCGHE16MuPnzAYLNkUHhaPxURyj5CGTk6Y35tXNqnyN44qVcdna9i
	dOR+lkTtaiHRSyboaTZdwhAYlDU5LnFHX9FPxAC7U21aFACpA15jWIAzmeqpGKXCR/uGXU
	V+OjPjbYZHkO5xtHayyobHObjxSjCMk=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=L6ObzII2;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf18.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.135 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=WoCrT0yhlo660oyR68yGhzYn9FKTcu23T8hxA6cPquY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796200578; v=1; x=1796805378;
 b=L6ObzII23YBrTbfayOHxY1099OLd+edUfkaNPhsPJgTJiImASLBNe5qOE6+f2ZjOVVlVXDUt
 G2PDkFDa1XYqD8yZR6tnZgarkGXq52mv3wQMLEpV8P4z5nHZrg5uTJs0h2yG0E+szUiO3vqPBh9
 IkXE+tgq3J0VxR5qdSYcQmUI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id e0241c6707ae3cdf;
	Wed, 02 Dec 2026 08:36:18 +0000
X-Mizu-Trace-ID: e0241c6707ae3cdf
X-Migadu-Flow: FLOW_OUT
Message-ID: <a6e5f5e3-5d77-4fee-9287-cf37de34f1a6@linux.dev>
Date: Wed, 2 Dec 2026 16:35:57 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 06/11] mm/vmalloc: undo what vmap_page_range() mapped
 on failure
To: Suren Baghdasaryan <surenb@google.com>
Cc: Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 Alexander Potapenko <glider@google.com>, Marco Elver <elver@google.com>,
 Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>,
 Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kasan-dev@googlegroups.com, linux-mm@kvack.org
References: <20261116071325.263682-1-hao.ge@linux.dev>
 <20261116071325.263682-7-hao.ge@linux.dev>
 <CAJuCfpEZ15zhoBsHuO1CD2JpYOQ5SrjOaZ_RkR=y8Gne557qMQ@mail.gmail.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <CAJuCfpEZ15zhoBsHuO1CD2JpYOQ5SrjOaZ_RkR=y8Gne557qMQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: E63011C0008
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: 6uw9qrw4x84feocny9bp6gxzzpftcc6i
X-HE-Tag: 1796200579-555183
X-HE-Meta: U2FsdGVkX19XkAVwikSaXLua2praOwRHsB43owdPD0hRjMG3NqwLwb2mA8ckVfQMqjeSo6hNLLmZNanq6X8xFc86+4VttaTuYGi+Wmeyu06bibqfikmN3luVOEpZ+NRhyskI24sTLVoVgzkKqWWTPvnR2WgXPQOrnknC9j54R/E4k0uwk9K4ds7OSBU0RnZnHy+SdTNDXj8fVXQHaGru2LpPHyvLtQoHrxQKx90ZHVJilQYe7VjjKw8GXf3EF8dQMVcxl3omYx8RBRZdqnCz060n0mfYL7tj41zahnidQ8fVBmyVQZ9wabMYd0h+a5OWtXYaKP+U4KG2Vkqdiecj4QXwv/qbK1HE90t33HkAsV/A05lRMxv1iacAe7hbcvsyFJeOEL09J7byU/j18Ul3s4U6D14iT2Fs928ynxUcuW2TQ3oOCExHa/JI137cd+Pv9eKu7sEvzA65y++wuQMiTA9b2a5GDzcjc8bylBzdSU0nzn7qGtqCniB82qeVwjmv/jxxFV8JVEnn2muhQRbmHibI47c8sP9RiSDfX2rJ4e15n9v+IYsle6xWL9yFsYFX7zS1cCo5Zy7cUXmSXdPgpn+9OFd0Son+hEBL2nM8+lxLO3/sXz/J8EOciBu91Pafkv/e2hzSKCY6gh/ePv1iKj5gqTfaWfvteEyu+8tL3i7eNN/GJbTjfquFkIocF/ehLQsJxO8WvWbKZ0opcDn057chBxRsgLMKmYNBY4Rd95h6YrUw9AD8CTsWjjFPPNCo6qRzo8kNQ+aQhj8c6DTry4dPx4W7cBYLp1igtcLjktkNtj2lI9YzB6BfQ/tDlAN49gFx7z1tzo75NE0LPFWmajnB/fgI9D3s762VhXO8RSE20aUu6pDqiauUcIezsiivDmlw4PUYl3WjgAcmFoZKip3itEd03o/QTvwEBoHJsTf5bfV6StpDo0HOOc3oU+CehZYnBi+4nSTYwbyT6Mr
 xECPJKjP
 yTzFrfBKEdMd39tHTd2J+v/VvTCU90y6AcB7jYFbImsr119Wl5ao7sq0djliwrxINZO2xUdBIa2WBE0bJW1yrsnVOgIQ1zRMK1i8pggGYxD5IxQ8cEtqmfr9KWI2Rm27vr75d/VHOopV1UEnO83/aBGZlpqpndqIOXviNOjISp7tyQ0qSPrpKWk1HEM8oxIiKCf7E6/8clWbcV3lx/g4ZOrbgnv6e+cj/jK+ZYIUCO6hSyHq9cgrMoueTuoM8w2lJV3BhzbwwpgFeU6wy4grGQXPOU7Esbum9KkhO+5DwUMxhbF19pRIDiZNgblX/uW1EK3PyRLvaBwzOQOgFWwltKRUF2xzHo9TDBDn9N0REWhcEAMUXzPYAEXhBisZ4jL0ZWwbGxGiUuadIkYm9OZ0tKdDikbWnAk6x1PvVcYF56IGVQ1Hh2B+qfNDtdaaswKnSVwqinuI6+xkZR4C/XMvxm6l/WdI/7OMn3ixwLWBIkQRIYLUOq7Io354uY2fgw5Wt1X1DMnopz7xDnOGuejLCV+6I8QxQnepq0EvV0BL/T/5YuaxZrOu3AsJDDKtCoL20WTtAWhTs41XsfLJwy+M9Km73v75Zyk3ES/D2wL9xHOEexI6p0piRpUEZmI8O3womVpcM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Suren

On 2026/11/21 06:29, Suren Baghdasaryan wrote:
> On Mon, Nov 16, 2026 at 7:14 AM Hao Ge <hao.ge@linux.dev> wrote:
>>
>> ioremap and arch setup code map their ranges with vmap_page_range().
>> When the walk fails half way, or the KMSAN metadata fails after the
>> walk, the ptes installed so far stay behind. The caller frees the
>> vm_area on the error path, so the next mapping that lands on the same
>> range trips the BUG() in vmap_pte_range().
>>
>> vmap_range_noflush() now takes a mapped_end argument that the walk
>> levels advance as they install, and vmap_pte_range() BUG()s before
>> it installs over a pte that is already set. The ptes below mapped_end
>> are therefore all ours, while a pte above it can only have been put
>> there by somebody else, for example when the caller's range overlaps
>> an existing mapping. On a walk failure the undo is limited to
>> [addr, mapped_end), going further would clear ptes that are not
>> ours. If the walk completed and only the KMSAN metadata failed, the
>> whole range was installed by this call and all of it is undone.
>>
>> All callers are sleepable, the teardown passes can_resched = true.
>>
>> Signed-off-by: Hao Ge <hao.ge@linux.dev>
>> ---
>>  mm/vmalloc.c | 52 +++++++++++++++++++++++++++++++++++++++-------------
>>  1 file changed, 39 insertions(+), 13 deletions(-)
>>
>> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
>> index d99d7710e1ba..5c1eacc2a0ac 100644
>> --- a/mm/vmalloc.c
>> +++ b/mm/vmalloc.c
>> @@ -117,7 +117,8 @@ static __always_inline unsigned long vmap_set_ptes(pte_t *ptep,
>>
>>  static int vmap_pte_range(pmd_t *pmd, unsigned long addr, unsigned long end,
>>                         phys_addr_t phys_addr, pgprot_t prot,
>> -                       unsigned int max_page_shift, pgtbl_mod_mask *mask)
>> +                       unsigned int max_page_shift, pgtbl_mod_mask *mask,
>> +                       unsigned long *mapped_end)
>>  {
>>         pte_t *pte;
>>         u64 pfn;
>> @@ -143,6 +144,7 @@ static int vmap_pte_range(pmd_t *pmd, unsigned long addr, unsigned long end,
>>
>>                 size = vmap_set_ptes(pte, addr, end, pfn, prot, max_page_shift);
>>                 nr_pages = PFN_DOWN(size);
>> +               *mapped_end = addr + size;
>>         } while (pte += nr_pages, pfn += nr_pages, addr += size, addr != end);
>>
>>         lazy_mmu_mode_disable();
>> @@ -188,7 +190,8 @@ static int vmap_try_huge_pmd(pmd_t *pmd, unsigned long addr, unsigned long end,
>>
>>  static int vmap_pmd_range(pud_t *pud, unsigned long addr, unsigned long end,
>>                         phys_addr_t phys_addr, pgprot_t prot,
>> -                       unsigned int max_page_shift, pgtbl_mod_mask *mask)
>> +                       unsigned int max_page_shift, pgtbl_mod_mask *mask,
>> +                       unsigned long *mapped_end)
>>  {
>>         pmd_t *pmd;
>>         unsigned long next;
>> @@ -203,10 +206,12 @@ static int vmap_pmd_range(pud_t *pud, unsigned long addr, unsigned long end,
>>                 if (vmap_try_huge_pmd(pmd, addr, next, phys_addr, prot,
>>                                         max_page_shift)) {
>>                         *mask |= PGTBL_PMD_MODIFIED;
>> +                       *mapped_end = next;
>>                         continue;
>>                 }
>>
>> -               err = vmap_pte_range(pmd, addr, next, phys_addr, prot, max_page_shift, mask);
>> +               err = vmap_pte_range(pmd, addr, next, phys_addr, prot,
>> +                                    max_page_shift, mask, mapped_end);
>>                 if (err)
>>                         break;
>>         } while (pmd++, phys_addr += (next - addr), addr = next, addr != end);
>> @@ -245,7 +250,8 @@ static int vmap_try_huge_pud(pud_t *pud, unsigned long addr, unsigned long end,
>>
>>  static int vmap_pud_range(p4d_t *p4d, unsigned long addr, unsigned long end,
>>                         phys_addr_t phys_addr, pgprot_t prot,
>> -                       unsigned int max_page_shift, pgtbl_mod_mask *mask)
>> +                       unsigned int max_page_shift, pgtbl_mod_mask *mask,
>> +                       unsigned long *mapped_end)
>>  {
>>         pud_t *pud;
>>         unsigned long next;
>> @@ -260,10 +266,12 @@ static int vmap_pud_range(p4d_t *p4d, unsigned long addr, unsigned long end,
>>                 if (vmap_try_huge_pud(pud, addr, next, phys_addr, prot,
>>                                         max_page_shift)) {
>>                         *mask |= PGTBL_PUD_MODIFIED;
>> +                       *mapped_end = next;
>>                         continue;
>>                 }
>>
>> -               err = vmap_pmd_range(pud, addr, next, phys_addr, prot, max_page_shift, mask);
>> +               err = vmap_pmd_range(pud, addr, next, phys_addr, prot,
>> +                                    max_page_shift, mask, mapped_end);
>>                 if (err)
>>                         break;
>>         } while (pud++, phys_addr += (next - addr), addr = next, addr != end);
>> @@ -302,7 +310,8 @@ static int vmap_try_huge_p4d(p4d_t *p4d, unsigned long addr, unsigned long end,
>>
>>  static int vmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
>>                         phys_addr_t phys_addr, pgprot_t prot,
>> -                       unsigned int max_page_shift, pgtbl_mod_mask *mask)
>> +                       unsigned int max_page_shift, pgtbl_mod_mask *mask,
>> +                       unsigned long *mapped_end)
>>  {
>>         p4d_t *p4d;
>>         unsigned long next;
>> @@ -317,10 +326,12 @@ static int vmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
>>                 if (vmap_try_huge_p4d(p4d, addr, next, phys_addr, prot,
>>                                         max_page_shift)) {
>>                         *mask |= PGTBL_P4D_MODIFIED;
>> +                       *mapped_end = next;
>>                         continue;
>>                 }
>>
>> -               err = vmap_pud_range(p4d, addr, next, phys_addr, prot, max_page_shift, mask);
>> +               err = vmap_pud_range(p4d, addr, next, phys_addr, prot,
>> +                                    max_page_shift, mask, mapped_end);
>>                 if (err)
>>                         break;
>>         } while (p4d++, phys_addr += (next - addr), addr = next, addr != end);
>> @@ -329,7 +340,7 @@ static int vmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
>>
>>  static int vmap_range_noflush(unsigned long addr, unsigned long end,
>>                         phys_addr_t phys_addr, pgprot_t prot,
>> -                       unsigned int max_page_shift)
>> +                       unsigned int max_page_shift, unsigned long *mapped_end)
>>  {
>>         pgd_t *pgd;
>>         unsigned long start;
>> @@ -346,11 +357,12 @@ static int vmap_range_noflush(unsigned long addr, unsigned long end,
>>         BUG_ON(addr >= end);
>>
>>         start = addr;
>> +       *mapped_end = addr;
>>         pgd = pgd_offset_k(addr);
>>         do {
>>                 next = pgd_addr_end(addr, end);
>>                 err = vmap_p4d_range(pgd, addr, next, phys_addr, prot,
>> -                                       max_page_shift, &mask);
>> +                                       max_page_shift, &mask, mapped_end);
>>                 if (err)
>>                         break;
>>         } while (pgd++, phys_addr += (next - addr), addr = next, addr != end);
>> @@ -364,18 +376,32 @@ static int vmap_range_noflush(unsigned long addr, unsigned long end,
>>  int vmap_page_range(unsigned long addr, unsigned long end,
>>                     phys_addr_t phys_addr, pgprot_t prot)
>>  {
>> +       unsigned long mapped_end = addr;
>>         int err;
>>
>>         if (WARN_ON_ONCE(!PAGE_ALIGNED(addr) || !PAGE_ALIGNED(end)))
>>                 return -EINVAL;
>>
>>         err = vmap_range_noflush(addr, end, phys_addr, pgprot_nx(prot),
>> -                                ioremap_max_page_shift);
>> -       if (!err)
>> +                                ioremap_max_page_shift, &mapped_end);
>> +       if (err) {
>> +               /* Undo the part the walk installed before it failed. */
>> +               if (mapped_end > addr)
>> +                       __vunmap_range_noflush(addr, mapped_end, true);
>> +       } else {
>>                 err = kmsan_ioremap_page_range(addr, end, phys_addr, prot,
>>                                                ioremap_max_page_shift);
>> -       if (!err)
>> -               flush_cache_vmap(addr, end);
>> +               if (err) {
>> +                       /*
>> +                        * Only the KMSAN metadata failed, the walk mapped
>> +                        * the whole range. Undo it all. The callers are
>> +                        * ioremap and arch setup code, always sleepable.
>> +                        */
>> +                       __vunmap_range_noflush(addr, end, true);
>> +               } else {
>> +                       flush_cache_vmap(addr, end);
> 
> This again skips TLB flushing after __vunmap_range_noflush(). I'm not
> sure that's ok even if there was no explicit access.

I haven't forgotten this issue; I've been reviewing relevant materials recently.
I think I can answer this now.

You're right, calling __vunmap_range_noflush() unconditionally like this is unsafe.
A translation table entry may be cached in the TLB as the result of a speculative
access, so we cannot tell that the range is not in the TLB,

I'm still polishing v6. Thanks for spotting this one, you saved me from planting another
landmine!

Thanks
Best Regards
Hao

> 
>> +               }
>> +       }
>>
>>         return err;
>>  }
>> --
>> 2.25.1
>>

