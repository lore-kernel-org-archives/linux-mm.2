Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 339D0606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 20:09:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e3lA3jVV
Received: by kanga.kvack.org (Postfix)
	id BB7156B05B1; Wed,  9 Dec 2026 15:09:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B40C86B05B2; Wed,  9 Dec 2026 15:09:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A2FC96B05B3; Wed,  9 Dec 2026 15:09:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 793D36B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:09:11 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 55202120433
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:09:10 +0000 (UTC)
X-FDA: 85525533660.15.C4E2CFA
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	by imf25.hostedemail.com (Postfix) with ESMTP id 9811FA0010
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:09:07 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=e3lA3jVV;
	spf=pass (imf25.hostedemail.com: domain of lkp@intel.com designates 192.198.163.6 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796846948;
	b=ayJfQAG/uGbrguTLdFnWsLDJupiIA8X815HCjxDzV5174fzcdpfdrgrNpXI7JboP5pxLHu
	YUvIC1p9Ao3DV5MxTY/zi9PP2PMn38P9oIPrqSYVlGp7tG7Ernjq/3+JAQPIzuUkUMBzjv
	rshA7UoacP1GDWuGP+Q/h8IfvDeezlg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796846948;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EG86S03IQ+qnLy9SnPOf5bkyNnDGCrQinyNci+wWPPc=;
	b=rRPYyOOYuKm3vKfPOqMlQcdUytGv1m1KkIyJEf+gxaB/UQ9mW6HdNdbmYWaBEwVXEmzFPK
	bdxa240iB6VR1G1ePBqscMYf1l2tHuryP5yl89KxYZ9pDtw9dVccFR7Z88uJzQp0I/l3kj
	YPhsQW5fVfal1xW+3YTO48kpP+DE6EQ=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=e3lA3jVV;
	spf=pass (imf25.hostedemail.com: domain of lkp@intel.com designates 192.198.163.6 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796846947; x=1828382947;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=RNCeosZmfaEgP9L33wbYotjdGQ3C/FzVMz+aC+DOIqY=;
  b=e3lA3jVVSqqwRQA+lrnes/892ay/e4dc0Iq9z6RB+YxSJ/o9InOtO3sm
   6AfeXzxNNJu8LiWvookY/fymBSHfAEujWEpyP1BU6xwK4OMyjdSsPxtbH
   62eM3yynona/8ttILRz+ucxPmt6//TzMmhnugRteVhtVFrpa9NaPUlMAH
   Qlq8hEFzwZAg/AizTG/jz+dcYwOTF+ZQEzBVD7D+rwRkUq1oB+aC2qwPm
   aZcaQZATPnses6x6BA38t4sRx1nyYCpUbeJIEkeuwlHGg/IQIznV3WfQP
   GzRXCMqQWbQitXT4W2pGTs83+mcDxegGnq706+CzMYlPxDiQE34XRA+qZ
   A==;
X-CSE-ConnectionGUID: pA9I4mKCRE+0rzdA+yYeGA==
X-CSE-MsgGUID: aLWVYW7ZTYyenevj4Bvbaw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="85290"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="85290"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 12:09:06 -0800
X-CSE-ConnectionGUID: xW7/abz7QVqkxmDckhUi9w==
X-CSE-MsgGUID: 5AXfSVc2SHesOhHWfY5G3w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17329774"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa013.fm.intel.com with ESMTP; 09 Dec 2026 12:09:04 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbNyH-000000003rj-10bH;
	Wed, 09 Dec 2026 20:09:01 +0000
Date: Thu, 10 Dec 2026 04:08:47 +0800
From: kernel test robot <lkp@intel.com>
To: Chunsheng Luo <luochunsheng@ustc.edu>, Hugh Dickins <hughd@google.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Linux Memory Management List <linux-mm@kvack.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-kernel@vger.kernel.org, Chunsheng Luo <luffyluo@tencent.com>
Subject: Re: [PATCH] shmem: avoid materializing holes in private shmem
 mappings
Message-ID: <20261210040534.A54qPzvL-lkp@intel.com>
References: <20261209081555.763924-1-luochunsheng@ustc.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209081555.763924-1-luochunsheng@ustc.edu>
X-Stat-Signature: 34sghogccht1wdraunph7z6aodfojpyt
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9811FA0010
X-Rspamd-Server: rspam01
X-HE-Tag: 1796846947-190327
X-HE-Meta: U2FsdGVkX1+rP2VXeaAUaEd0EiF0f9scyumprT3PpOVGXlqDWpB2otIOhwZnEQOus58TsbJmZS/evOx3ShtH6Oh+Rg6AhXdLNk0wmN1I41mjGPBn+M5AalLTEzs0L4+sN76TgIMOLXYOX/vxqvmw2fDNSQWCKDANpmI3URP2dTp9FiAfg4JqYMxqmI59oLuHpYxoqKJ8zPdylCK6mM5CcRd9VQOsZtO4jNjuskIyQ1gotWTBgUFVdFFvRn6YDisfks1EOmqnqFeKyvCbmwqHn9uOvwI2bqbcE4vJq8pGffqZRawfHHulFLk0des4dDkM1nDQlSNUSOjuArgfopiP6KDuB8aLAZOeJsAfyELwP5J3utTzWSE91DQl5vI8DoEub3hdA7WLy9G0cFRW4ZwMBee7ukMfX4jY2CDDuhz3b8vgY8Z5N6QyZsN0qqPIG/l+bzMyAABe25U0uuFbvHqjKfSFHWvDzC28pCdJ/7fDBPKdEn9pcvgyCgdeBpPDLDiYXSQzw6PERYfZSbMy3zI1fnHfgcVpapt1EKucLEeseclXPDrB8IUHgiMfG6L7S/DXh2AXMXdx6LavglLQUQYYNcefFG8DqbvYrpaJKzTL8/wzkZwZPNRUAupIRVE9NWJq/oNCJqFvKMrHkJP+yRK97W7Cl2T4O9WKZK2C9OmUjgCY/4aDLOsFJ9MudFDap/BHJpWczHewIDzyFKU9+NWfL3GgIXiwID8d7H51yuKYqJfm0GhCRqai6Cs90gdmErnAtviPVJsVP8I+DcHjUGQAwg697EuzUZgehNybOLvrfQmaYYtSijuToOkC9t2z40Aa7MkOCQ4qMgYmNT13Z22skvMAqlH3dntIUQfyF6TYtbAVP2t+lIQ/FlYBuAz/GP64teqSJktqR22B9OzT44WzFZQcyRVfT9YrJG3uBJtGcJS4+Lvu99qcpMFMzQV0nqa1EAhzfesB1C6/tnlfyrd
 VMlmN0zF
 qvKLuSxnZSwdm43p45dVMhRgaDZk0SWxTdK8fD75L8EKTPLHg0R3gRUiMlPsCDo44lou1i8qZjOxI+xqQcKyj9xabXJCBoyLzsC2dlByChQ/JA4Hj1MJkb/2UxlPWh7ZosJQ0qYQttKZ90hzIEWGre5RiFRfM3p3S6jfsjLEUyQyzDB7mrOinRXkGpoNF21KD1YXgl6TJwesNOoTo91JT2W1WHkE/knr60AEp2S9gvAbXLsmMr2/tROnqi4VqDfUSKKvmePl9Upd/OO/5ltBHf24QG+HcW5cNPc1Cgc+sS7W2+DCrIJpXrdg0u/Gab/maU+pU9on7wV2l6etqw0Ajqu58q2wv10/iNYfdQqdSPhESeAGoiWZJUzm+B8vb2auZuI8AMB6WjGlaMqB/zzesKkyQ0DMjqXIm2NS/vrPRHq/Tbk/XKNt2tvxWlgtQtC4cx3PoW3dMeDpT+0tBMdrcAopXazdxlm1lYdepq3UoAxwhZngNMAHA01/T0tGQmmdsvDb/E90CZDIBmiPyC/qTUPYpS+sLmZVq5NGwKNgL40DEjcFwO49ilQ0cqW8Vm76eFCFJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chunsheng,

kernel test robot noticed the following build errors:

[auto build test ERROR on mm-core/for-next]
[also build test ERROR on akpm-mm/mm-everything linus/master v7.4-rc6 next-20261209]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Chunsheng-Luo/shmem-avoid-materializing-holes-in-private-shmem-mappings/20261209-161555
base:   https://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
patch link:    https://lore.kernel.org/r/20261209081555.763924-1-luochunsheng%40ustc.edu
patch subject: [PATCH] shmem: avoid materializing holes in private shmem mappings
config: x86_64-allnoconfig (https://download.01.org/0day-ci/archive/20261210/20261210040534.A54qPzvL-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210040534.A54qPzvL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261210040534.A54qPzvL-lkp@intel.com/

All errors (new ones prefixed by >>):

   mm/shmem.c:3082:32: error: call to undeclared function 'my_zero_pfn'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    3082 |         entry = pte_mkspecial(pfn_pte(my_zero_pfn(addr), vma->vm_page_prot));
         |                                       ^
   mm/shmem.c:3082:32: note: did you mean 'is_zero_pfn'?
   include/linux/pgtable.h:2080:19: note: 'is_zero_pfn' declared here
    2080 | static inline int is_zero_pfn(unsigned long pfn)
         |                   ^
   mm/shmem.c:3095:38: error: incompatible pointer types passing 'mm_flags_t *' to parameter of type 'const volatile unsigned long *' [-Wincompatible-pointer-types]
    3095 |         if (unlikely(test_bit(MMF_UNSTABLE, &mm->flags)))
         |                                             ^~~~~~~~~~
   include/linux/bitops.h:60:50: note: expanded from macro 'test_bit'
      60 | #define test_bit(nr, addr)              bitop(_test_bit, nr, addr)
         |                                                              ^~~~
   include/linux/bitops.h:47:17: note: expanded from macro 'bitop'
      47 |          const##op(nr, addr) : op(nr, addr))
         |                        ^~~~
   include/linux/compiler.h:77:42: note: expanded from macro 'unlikely'
      77 | # define unlikely(x)    __builtin_expect(!!(x), 0)
         |                                             ^
   include/asm-generic/bitops/generic-non-atomic.h:166:64: note: passing argument to parameter 'addr' here
     166 | const_test_bit(unsigned long nr, const volatile unsigned long *addr)
         |                                                                ^
   mm/shmem.c:3095:38: error: incompatible pointer types passing 'mm_flags_t *' to parameter of type 'const volatile unsigned long *' [-Wincompatible-pointer-types]
    3095 |         if (unlikely(test_bit(MMF_UNSTABLE, &mm->flags)))
         |                                             ^~~~~~~~~~
   include/linux/bitops.h:60:50: note: expanded from macro 'test_bit'
      60 | #define test_bit(nr, addr)              bitop(_test_bit, nr, addr)
         |                                                              ^~~~
   include/linux/bitops.h:47:32: note: expanded from macro 'bitop'
      47 |          const##op(nr, addr) : op(nr, addr))
         |                                       ^~~~
   include/linux/compiler.h:77:42: note: expanded from macro 'unlikely'
      77 | # define unlikely(x)    __builtin_expect(!!(x), 0)
         |                                             ^
   include/asm-generic/bitops/instrumented-non-atomic.h:139:59: note: passing argument to parameter 'addr' here
     139 | _test_bit(unsigned long nr, const volatile unsigned long *addr)
         |                                                           ^
   mm/shmem.c:3107:6: error: call to undeclared function 'pte_marker_uffd_wp'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    3107 |             pte_marker_uffd_wp(vmf->orig_pte))
         |             ^
   mm/shmem.c:3108:11: error: call to undeclared function 'pte_mkuffd_wp'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    3108 |                 entry = pte_mkuffd_wp(entry);
         |                         ^
   mm/shmem.c:3108:11: note: did you mean 'pte_mkuffd'?
   include/asm-generic/pgtable_uffd.h:32:30: note: 'pte_mkuffd' declared here
      32 | static __always_inline pte_t pte_mkuffd(pte_t pte)
         |                              ^
>> mm/shmem.c:3108:9: error: assigning to 'pte_t' from incompatible type 'int'
    3108 |                 entry = pte_mkuffd_wp(entry);
         |                       ^ ~~~~~~~~~~~~~~~~~~~~
   6 errors generated.


vim +3108 mm/shmem.c

  3064	
  3065	/*
  3066	 * Map the shared zero page read-only for a private read fault on a hole.
  3067	 * This mirrors the zero-page path in do_anonymous_page(): a hole in a
  3068	 * private mapping is logically all-zeroes and must not be materialized
  3069	 * into the page cache.
  3070	 */
  3071	static vm_fault_t shmem_fault_zeropage(struct vm_fault *vmf)
  3072	{
  3073		struct vm_area_struct *vma = vmf->vma;
  3074		struct mm_struct *mm = vma->vm_mm;
  3075		unsigned long addr = vmf->address;
  3076		pte_t entry;
  3077		vm_fault_t ret = 0;
  3078	
  3079		if (pte_alloc(mm, vmf->pmd))
  3080			return VM_FAULT_OOM;
  3081	
  3082		entry = pte_mkspecial(pfn_pte(my_zero_pfn(addr), vma->vm_page_prot));
  3083	
  3084		vmf->pte = pte_offset_map_lock(mm, vmf->pmd, addr, &vmf->ptl);
  3085		if (!vmf->pte)
  3086			return VM_FAULT_NOPAGE;
  3087	
  3088		if ((vmf->flags & FAULT_FLAG_ORIG_PTE_VALID) ?
  3089		    !pte_same(ptep_get(vmf->pte), vmf->orig_pte) :
  3090		    !pte_none(ptep_get(vmf->pte))) {
  3091			update_mmu_tlb(vma, addr, vmf->pte);
  3092			goto unlock;
  3093		}
  3094	
  3095		if (unlikely(test_bit(MMF_UNSTABLE, &mm->flags)))
  3096			ret = VM_FAULT_SIGBUS;
  3097		if (ret)
  3098			goto unlock;
  3099	
  3100		if (userfaultfd_missing(vma)) {
  3101			pte_unmap_unlock(vmf->pte, vmf->ptl);
  3102			return handle_userfault(vmf, VM_UFFD_MISSING);
  3103		}
  3104	
  3105		if (userfaultfd_wp(vma) &&
  3106		    (vmf->flags & FAULT_FLAG_ORIG_PTE_VALID) &&
  3107		    pte_marker_uffd_wp(vmf->orig_pte))
> 3108			entry = pte_mkuffd_wp(entry);
  3109	
  3110		set_ptes(mm, addr, vmf->pte, entry, 1);
  3111		update_mmu_cache_range(vmf, vma, addr, vmf->pte, 1);
  3112		ret = VM_FAULT_NOPAGE;
  3113	unlock:
  3114		pte_unmap_unlock(vmf->pte, vmf->ptl);
  3115		return ret;
  3116	}
  3117	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

