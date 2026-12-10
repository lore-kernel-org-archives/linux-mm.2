Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 898FB606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 08:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZ4sc6UR
Received: by kanga.kvack.org (Postfix)
	id 837136B067E; Thu, 10 Dec 2026 03:16:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7E8586B06B6; Thu, 10 Dec 2026 03:16:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6FE186B06BC; Thu, 10 Dec 2026 03:16:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 50A166B067E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:16:35 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id E0AB31A0631
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:16:34 +0000 (UTC)
X-FDA: 85527366708.22.2C4EDA7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 380DD180005
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:16:33 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SZ4sc6UR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796890593;
	b=n4ukn8O0Z78WLHvyAjfayDuiKUqNg44oduxPZFpirLEfIS5lC3GiMcqsmc00MVZUfpU3zs
	I+o8U8xPA9Mk1mqy0YioyP5LxPrvsSm31BnC9xXVLNdhLKDkbKtcfn0Z6EGGMgvBHi+aTc
	14A5Ux694zLNESFoX/kglxsWY5MLmUY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796890593;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IWo2J0bNNiuh39UD907NpKyI2mcU8rTUjNPx8rCGt8k=;
	b=YQxqLBDIrIqepUJpED+cvg+rasTFXeW7wWu8ZFNAvgOSNottoXhpwXd1rGl8qrkrIEk3gj
	L5sS4F2rvCjkW+j32UZfsyZu5n+yk+MbO/FAA5TJrewl7g/UiQczM5KD5DhFvIcR2WY5zX
	dCHaGgUvBFATHsnzfn3zJHh0JtTOHP4=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SZ4sc6UR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E22B860104;
	Thu, 10 Dec 2026 08:16:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DA501F00936;
	Thu, 10 Dec 2026 08:16:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890591;
	bh=IWo2J0bNNiuh39UD907NpKyI2mcU8rTUjNPx8rCGt8k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SZ4sc6URxaGInD7pWGEVjgHWMu2KOmmq1BY0SRbYIpv/rohN+JE0AemweE9zDJa49
	 cO+5BCmt0RJujc/cRTf2drJWrh3CNUjUwdgTTJ+0V7qszphByzqI8xmsI4/X1D2qto
	 6ebcj51O3L75uOMiJG3o04OwvzhjFMNHzgZqmrWs9kgy8pf6LPxqPeS+q/xskB3Qdp
	 oea6Lebw6Mzh/SEHWvkIsd94Q/WcN5Iut8tFirEmzM8hic/jG+N6FHeDF8yIuHJbuQ
	 TtONgrOmBHXhecBWHLuHmoKYbrKPSZKr9J67pXnUiIPLtPuhWpdBBxPFFjjFZnj0Dv
	 GIvgC97xw4fEg==
Message-ID: <sashiko-outbox-260507@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] shmem: avoid materializing holes in private shmem
 mappings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chunsheng Luo" <luochunsheng@ustc.edu>, "Hugh Dickins" <hughd@google.com>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "Baolin Wang" <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, "Chunsheng
 Luo" <luffyluo@tencent.com>
In-Reply-To: <20261209081555.763924-1-luochunsheng@ustc.edu>
References: <20261209081555.763924-1-luochunsheng@ustc.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 08:16:30 +0000
X-Stat-Signature: 4deza7pfqqmgi7am34wkcgbms8jobe8h
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 380DD180005
X-HE-Tag: 1796890593-798885
X-HE-Meta: U2FsdGVkX1/yX6Ol6KJL1tEMLAt0xLzU9pZWz9TkyEZgPoS8fmP69ohAhPK+lAkZnvOdYw7+5YiIjnkLhc7ECq0G8u5LfL1jEitzo01QiCkhLzQe+e+I8MA6xdNtkFmcnOV4WkZmw2AiYLRWKRALwCBTovwzbK3ejRA737qwpIQmMj5fLwNgpKK7NYlTw8eNdCsd3gMcSAgyn7/tXlqP2M7yolbxJTBK7oExZIBOpxZvV3+s5HLgDAvaWA8g+ZM80McocNwDBig2UDyRiV5Q8oKy1PEn9LLKE7Mj7u6MnKp9rttMHyNKBGX9IN4/K2driTFG/TSXWkNJon6TS0oboBk4b4ivebDUiCPr2b+z3cutR63cx7SqCRbx//NwboPNiEZ/1S+AFzXuRWlmPu7r+iJLhRpgOF7jBq+AQ0j9X6KqL+a+cl0zFa77N6GixUyzMI7ko5qjdPfBaPaZiQRnolMHBNBjxfuZwPfcT9vIkiXvsHHtwPma2DNEN7+bWJITG2+KmLTFQw1ztUg9Q8pU0yPs3/HMbnh6/sd3I1ZX5+lK3wcze2mxsxSB0vLPN4W4SNf7v58mYHCvs4RsrXyM3Iwi/4wmCp/qGE0XfUSZQPJdOP7CwKO0x1kbqWh0uT9u61VUGKY2Tx2v9aNCJCr/iPru7lMiybvhXf2BRhx2C3dTt2Drx8aC1M/eWk+eLrNvodn/JTstkSkYP+N9uwwhrF9JXscEKkPxO05edUcOdfXgdWfRbqeCxutIjSmFLhIbXclFfdIaQ2Ss5AsIcY/fpj//MVIyGmuoOj+SYmCwP8AdizWZwBQw08xfkbqTjCsstW2owsdPJlRP/OCss8YM9A6gdRS6FHL9I01d5MWT6Eiy5jRqOxl6NJAQT+wzGPx2hqrWlQv/sfGF0a5Gp1NvgBeyVEBbwzNnbxrge5yTbmo7o+ih7NofJvkjnzUL+B7s7Tee3KK0y9zK1z5Q2pT
 0l1GIOij
 9oDrjupXmOgX7OCq8MX5tzP8QegOcYUl9sxe1LG/3At2BOkPr4ZczCj/ElYo0Zp20sw5LcB8CB1JqsxY6lQ00/OP4sQT556OTOkpxLqnkmCwj8u3UEP6mhuc6n8QsQp9QAWTeXuZNRf+9SbLYffC9TCGZKoA9VwNWTM05CdxCi6oZM9nRfKD5s6Zx+FwgtMq+1SF7X1lH7dsrWEF3FFxDiMDZOpyzY2PS/TOOwQvKUH85OKLSAE0krEtIX0hTLbQQLGfs9T2hZ7IxqsEPrYUMkOW2eejZBzEb/UqMXciPo0fdhJVGXN5PzW94nHTzcH+FbJmTLezotLf1kQm8hGdSRE4GafXb6dRcPYWIvIjDJerfdszIGqq1ozrznbnMdlHyl3HKnxltoZOwskSkKPzjaexdydGaO7xN45iF0xwgTX/AlSAVX6/F8N0pKh3Hn61ok86aAU0wlUVZzUkQFTmKQEHHbHHkDe4sjqsoj/FuFSulCyizVZ+UzzetkVYgxobrfEg4C7v2O9+WKbBwuxeKYnd76S+vPnt7owY5gXSy8tgNuXTmg45h/rKFQRFk6AqFdsP6YKk0RuNS2aIOG3ByTt5pFkANZtXJ2/dIr2FsYvLPy4PBDYn1m3s/UeA/ABZjflbJE3yFNaIz76tDmq1CLwmsCPshOclP+8WoJBxlCUZiSF5qChd1tDzc4PtJGYHTAhN3gxXnqLuwM4YSnGvmzoKGS8zLZ/U4TkjQBv1V0+H6n+/Dr24d9cMT2FxGPoqyYw4WmbyswbNggoo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Critical] mm/shmem: NULL dereference in __do_fault() on
  shmem_fault_zeropage() race
- [Critical] mm/shmem: stale folio in shmem_fault() causes UAF or crash
  on uffd minor
- [High] mm/shmem: build failure in shmem_fault_zeropage() from removed
  helpers
- [High] mm/shmem: missing VM_MAYSHARE check breaks O_RDONLY MAP_SHARED
  coherency
- [High] shmem: private hole fault races with
  try_collapse_pte_mapped_thp()
- [Medium] shmem: private hole fault races with ftruncate() in
  shmem_setattr()
- [Medium] shmem: private hole zero-page PTEs stay stale after file
  writes
- [Medium] shmem: shmem_fault_zeropage() ignores vmf->prealloc_pte
- [Medium] shmem: redundant filemap_get_entry() lookup on private faults
- [Medium] shmem: private hole reads demote THP/mTHP mappings to 4KB
  zero pages
--

commit 94ba50f71e7cadc2056bb13a6a1db537e3ffaa29
Author: Chunsheng Luo <luffyluo@tencent.com>

shmem: avoid materializing holes in private shmem mappings

This commit avoids allocating page-cache folios for holes on MAP_PRIVATE
faults in shmem_fault(), mapping the shared zero page on read faults and
zero-filling vmf->cow_page directly on write faults.

> diff --git a/mm/shmem.c b/mm/shmem.c
> index eba2a22af9a05..06b95dd0bd2b9 100644
> --- a/mm/shmem.c
> +++ b/mm/shmem.c
> @@ -2989,9 +2989,63 @@ static vm_fault_t shmem_falloc_wait(struct vm_faul=
t *vmf, struct inode *inode)

[ ... ]

> +static vm_fault_t shmem_fault_zeropage(struct vm_fault *vmf)
> +{
> +	struct vm_area_struct *vma =3D vmf->vma;
> +	struct mm_struct *mm =3D vma->vm_mm;
> +	unsigned long addr =3D vmf->address;
> +	pte_t entry;
> +	vm_fault_t ret =3D 0;
> +
> +	if (pte_alloc(mm, vmf->pmd))
> +		return VM_FAULT_OOM;

[Severity: Medium]
Does this ignore vmf->prealloc_pte?  When pmd_none(*vmf->pmd) is true,
__do_fault() or do_fault_around() has already preallocated a PTE page table
into vmf->prealloc_pte, so calling pte_alloc() allocates a second table and
leaves do_fault() to immediately free the unused one, or fails with a
spurious VM_FAULT_OOM under memory pressure.

Using pmd_install(mm, vmf->pmd, &vmf->prealloc_pte) when vmf->prealloc_pte
is set (as finish_fault() does) would avoid the redundant allocation.

> +	entry =3D pte_mkspecial(pfn_pte(my_zero_pfn(addr), vma->vm_page_prot));
> +
> +	vmf->pte =3D pte_offset_map_lock(mm, vmf->pmd, addr, &vmf->ptl);
> +	if (!vmf->pte)
> +		return VM_FAULT_NOPAGE;
> +
> +	if ((vmf->flags & FAULT_FLAG_ORIG_PTE_VALID) ?
> +	    !pte_same(ptep_get(vmf->pte), vmf->orig_pte) :
> +	    !pte_none(ptep_get(vmf->pte))) {
> +		update_mmu_tlb(vma, addr, vmf->pte);
> +		goto unlock;
> +	}

[Severity: Critical]
Can this race return 0 with vmf->page still NULL?  When two threads fault
the same hole concurrently, the loser hits this branch and jumps to unlock
with ret still 0.

Unlike do_anonymous_page(), vm_ops->fault() returns to __do_fault(), which
treats a 0 return as having populated vmf->page and immediately calls
page_folio(vmf->page), causing a NULL pointer dereference.  Setting ret to
VM_FAULT_NOPAGE before jumping to unlock would match finish_fault().

> +	if (unlikely(test_bit(MMF_UNSTABLE, &mm->flags)))
> +		ret =3D VM_FAULT_SIGBUS;
> +	if (ret)
> +		goto unlock;
> +
> +	if (userfaultfd_missing(vma)) {
> +		pte_unmap_unlock(vmf->pte, vmf->ptl);
> +		return handle_userfault(vmf, VM_UFFD_MISSING);
> +	}
> +
> +	if (userfaultfd_wp(vma) &&
> +	    (vmf->flags & FAULT_FLAG_ORIG_PTE_VALID) &&
> +	    pte_marker_uffd_wp(vmf->orig_pte))
> +		entry =3D pte_mkuffd_wp(entry);

[Severity: High]
Does shmem_fault_zeropage() build against this tree?  Several helpers used
here do not exist or have incompatible types:

- my_zero_pfn() was replaced by zero_pfn();
- mm->flags is an opaque mm_flags_t, so test_bit(MMF_UNSTABLE, &mm->flags)
  fails to compile and should use check_stable_address_space(mm) or
  mm_flags_test(MMF_UNSTABLE, mm);
- pte_marker_uffd_wp() and pte_mkuffd_wp() should be
  pte_is_uffd_wp_marker() and pte_mkuffd().

> +	set_ptes(mm, addr, vmf->pte, entry, 1);
> +	update_mmu_cache_range(vmf, vma, addr, vmf->pte, 1);

[Severity: Medium]
Should zero-page PTEs installed here be unmapped when the hole is later
written to?  Nothing records the zero-page mapping in inode->i_mapping, and
shmem never calls unmap_mapping_pages() when populating a hole (unlike
dax_insert_entry() for DAX zero pages).

As a result, an unmodified MAP_PRIVATE reader that faults a hole before a
write() or MAP_SHARED update stays pinned to zeroes until its PTE happens
to be cleared (for example by MADV_DONTNEED), at which point it starts
showing the written data.  This behavioral change from pre-patch tmpfs is
also not mentioned in the commit message.

[ ... ]

> @@ -3008,6 +3062,48 @@ static vm_fault_t shmem_fault(struct vm_fault *vmf)
>  	}
> =20
>  	WARN_ON_ONCE(vmf->page !=3D NULL);
> +
> +	/*
> +	 * A hole in a private mapping is logically all-zeroes. Avoid
> +	 * materializing it into the page cache (which would account i_blocks
> +	 * and, on a write fault, still COW into a private anonymous page,
> +	 * costing double memory): map the shared zero page for reads, and
> +	 * zero-fill the COW page for writes.
> +	 */
> +	if (!(vma->vm_flags & VM_SHARED) &&

[Severity: High]
Does this break read-only MAP_SHARED mappings of O_RDONLY descriptors?  In
do_mmap(), mapping an O_RDONLY file with PROT_READ | MAP_SHARED clears
VMA_SHARED_BIT while leaving VMA_MAYSHARE_BIT set.

Testing only !(vma->vm_flags & VM_SHARED) routes such shared mappings into
shmem_fault_zeropage(), so the reader stays permanently bound to the shared
zero page and never sees subsequent writes made through another descriptor.
Checking !(vma->vm_flags & (VM_SHARED | VM_MAYSHARE)), matching
do_wp_page(), would exclude them.

> +	    vmf->pgoff <=3D (MAX_LFS_FILESIZE >> PAGE_SHIFT) &&
> +	    ((loff_t)vmf->pgoff << PAGE_SHIFT) < i_size_read(inode)) {

[Severity: Medium]
Can this race with ftruncate() and leave a zero page or writable COW page
mapped past EOF?  i_size_read(inode) is checked once without holding any
folio lock, and neither shmem_fault_zeropage() nor finish_fault() rechecks
i_size under vmf->ptl.

CPU0                              CPU1
shmem_fault()
  i_size_read(inode)  /* > off */
  filemap_get_entry() =3D=3D NULL
                                  shmem_setattr()  /* ftruncate(fd, 0) */
                                    i_size_write(inode, 0)
                                    unmap_mapping_range()  /* pte_none */
                                    shmem_truncate_range() /* no folio */
                                    unmap_mapping_range()  /* pte_none */
  finish_fault() / shmem_fault_zeropage()
    set_ptes()                    <-- maps page past EOF

Accesses past EOF then succeed instead of raising SIGBUS, and repeated
ftruncate(fd, 0) calls skip unmap_mapping_range() because oldsize >
holebegin is false.

> +		folio =3D filemap_get_entry(inode->i_mapping, vmf->pgoff);
> +		if (!folio) {
> +			if (unlikely(userfaultfd_missing(vma)))
> +				return handle_userfault(vmf, VM_UFFD_MISSING);
> +
> +			if (vmf->flags & FAULT_FLAG_WRITE) {
> +				/* Private write: zero-fill the COW page. */
> +				if (WARN_ON_ONCE(!vmf->cow_page))
> +					return VM_FAULT_SIGBUS;
> +				clear_user_highpage(vmf->cow_page,
> +						   vmf->address);
> +				__folio_mark_uptodate(
> +					page_folio(vmf->cow_page));
> +				ret =3D finish_fault(vmf);
> +				if (!ret)
> +					return VM_FAULT_DONE_COW;
> +				/*
> +				 * do_cow_fault() only releases vmf->cow_page
> +				 * if @ret carries VM_FAULT_ERROR.
> +				 */
> +				return ret;
> +			}

[Severity: High]
Can installing a COW folio here without holding a page-cache folio_lock
race with try_collapse_pte_mapped_thp()?

For non-userfaultfd MAP_PRIVATE tmpfs VMAs, try_collapse_pte_mapped_thp()
(invoked under mmap_read_lock() by MADV_COLLAPSE or khugepaged) assumes
folio_lock() prevents concurrent faults from populating pte_none slots.  It
drops ptl after clearing file PTEs, then acquires pml and ptl checking only
pmd_same() before freeing the PTE page table.

CPU0                              CPU1
do_cow_fault() -> shmem_fault()
  filemap_get_entry() =3D=3D NULL
                                  collapse_file()  /* installs PMD folio */
                                  try_collapse_pte_mapped_thp()
                                    folio_lock(folio)
                                    /* clears file PTEs, hole is none */
                                    spin_unlock(ptl)
  finish_fault()
    spin_lock(ptl)
    set_pte_range() /* COW page */
    add_mm_counter(MM_ANONPAGES)
    spin_unlock(ptl)
                                    pml =3D pmd_lock(mm, pmd)
                                    spin_lock_nested(ptl, ...)
                                    pmd_same() =3D=3D true
                                    pmdp_collapse_flush()
                                    pte_free_defer()  <-- drops COW PTE
                                    set_huge_pmd()

This silently loses the private write, leaks the anonymous folio with
orphaned rmap and mapcount, and permanently corrupts the MM_ANONPAGES RSS
counter.

> +			/* Private read: map the shared zero page. */
> +			if (!mm_forbids_zeropage(vma->vm_mm))
> +				return shmem_fault_zeropage(vmf);

[Severity: Medium]
Does unconditionally routing private hole reads to shmem_fault_zeropage()
demote THP and mTHP mappings to 4KB PTEs?  Because shmem_vm_ops and
shmem_anon_vm_ops have no .huge_fault callback, create_huge_pmd() always
falls back to shmem_fault() instead of mapping huge_zero_folio.

When THP or mTHP is enabled for tmpfs or anonymous shmem, private read
faults over holes now install single 4KB zero-page PTEs rather than 2MB PMD
or mTHP mappings, increasing page faults and TLB pressure by up to 512x per
2MB hole without mentioning this tradeoff in the commit message.

> +		} else if (!xa_is_value(folio)) {
> +			folio_put(folio);
> +		}
> +	}

[Severity: Critical]
Is folio left stale here when falling through to shmem_get_folio_gfp()?
Neither the folio_put() branch nor the xa_is_value(folio) case resets folio
to NULL.

When VM_UFFD_MINOR is registered on the private shmem VMA (which
shmem_can_userfault() allows), shmem_get_folio_gfp() calls
handle_userfault(vmf, VM_UFFD_MINOR) and returns 0 without updating
*foliop.  shmem_fault() then sees non-NULL folio and calls
folio_file_page(folio, vmf->pgoff), dereferencing either a raw XArray swap
value (crashing the kernel) or the already-put folio (use-after-free and
spurious VM_FAULT_LOCKED).

>  	err =3D shmem_get_folio_gfp(inode, vmf->pgoff, 0, &folio, SGP_CACHE,
>  				  gfp, vmf, &ret);

[Severity: Medium]
Does every populated private write fault now perform two XArray lookups and
an extra refcount cycle?  Because do_cow_fault() never uses map_pages(),
populated private COW faults call filemap_get_entry() and folio_put() in
shmem_fault() and immediately repeat filemap_get_entry() inside
shmem_get_folio_gfp(), doubling XArray walks and adding atomic refcount
bouncing on shared template folios.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209081555.7639=
24-1-luochunsheng@ustc.edu?part=3D1

