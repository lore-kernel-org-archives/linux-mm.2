Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4CD3D606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 20:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=loFU2b3q
Received: by kanga.kvack.org (Postfix)
	id F36F66B05B0; Wed,  9 Dec 2026 15:08:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F0E9D6B05B1; Wed,  9 Dec 2026 15:08:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E4C156B05B2; Wed,  9 Dec 2026 15:08:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A99A36B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:08:10 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 00FBC80537
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:08:09 +0000 (UTC)
X-FDA: 85525531140.13.D1B79A3
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	by imf03.hostedemail.com (Postfix) with ESMTP id 1B7C420003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:08:06 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=loFU2b3q;
	spf=pass (imf03.hostedemail.com: domain of lkp@intel.com designates 192.198.163.19 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796846888;
	b=zxu0crEcsmYIq8ggb0izfWAIMHEt34qI+GrDRlal4WxIXLWERCBDTe0A3UQ2eTnb6BbZ/s
	EGHAfQGLMaRV/3c/3BWabq074o2Ui0mfLk87CYznmIO1mT9enzm5GoHAIxV5vs8/TYc9AU
	jQjM/WEvFE9GNVFATMFh6vf2rr0ZwLc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796846888;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UuOi2fMAWtRnmFf93VZVS3V/AgiagIdci1SA8oliDW8=;
	b=1buUMDid4aueb2s6CQC/YBOmEikKpUlwRzRmX91IQiLhIIvYw/Fzln/WTmCygfAqHBZ5w/
	Bs5ZB/ObfIKWEylzCugWkW7tAGUjtAUWB5syu8zhUY7J3I/18jbOUW1VHsQOdSZMr8Koqd
	GCVJ8+3QlMbVls2AXsWVVt85sZvFek0=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=loFU2b3q;
	spf=pass (imf03.hostedemail.com: domain of lkp@intel.com designates 192.198.163.19 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796846888; x=1828382888;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=UuOi2fMAWtRnmFf93VZVS3V/AgiagIdci1SA8oliDW8=;
  b=loFU2b3qn2pdmSQ0/lNRzGGN92hP3ghxanNqswjdkwzrduR14jNQjsim
   jMPZiLpy4x/hFtzbsvwycR2drjAQbmadNTUoJbHflNzVYiGApbHFJndMw
   V0yCca81gj0S3UPI/PT1BBRaipHc7/XAi9vjrhrFz/E705D4vtGBckOtB
   NG9YsALIppTU4Uz+6Pl9CNaBu0279M8YlVRKViFPUVFcbG3/vtDfbuT/A
   v31jI8S+ZZTJ2uoYHu8bq290zTajrEw4U0lukJahsvpQCifqV8Y3W5Z0p
   MVSdlZEGchzsfPP3wCeGo3Ql+YwiMM53+3fGy7fNkAmio2AfZaFvJN+uQ
   Q==;
X-CSE-ConnectionGUID: qO49QsXsQkejmfoz8NY+yA==
X-CSE-MsgGUID: 6XMxpkwhTueTJQuldGWSrA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5856796"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5856796"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 12:08:06 -0800
X-CSE-ConnectionGUID: 7l79clx6RK6jhbM0zRj3yA==
X-CSE-MsgGUID: 0AjmrO15RaW2Z480saauzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15382744"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 09 Dec 2026 12:08:04 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbNxI-000000003rN-3b8p;
	Wed, 09 Dec 2026 20:08:00 +0000
Date: Thu, 10 Dec 2026 04:07:41 +0800
From: kernel test robot <lkp@intel.com>
To: Chunsheng Luo <luochunsheng@ustc.edu>, Hugh Dickins <hughd@google.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: oe-kbuild-all@lists.linux.dev,
	Linux Memory Management List <linux-mm@kvack.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-kernel@vger.kernel.org, Chunsheng Luo <luffyluo@tencent.com>
Subject: Re: [PATCH] shmem: avoid materializing holes in private shmem
 mappings
Message-ID: <20261210040158.TqIS5TgT-lkp@intel.com>
References: <20261209081555.763924-1-luochunsheng@ustc.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209081555.763924-1-luochunsheng@ustc.edu>
X-Rspam-User:
X-Rspamd-Queue-Id: 1B7C420003
X-Rspamd-Server: rspam03
X-Stat-Signature: gy4nz7goetkj9snux8so3ck57dr4ym74
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796846886-495146
X-HE-Meta: U2FsdGVkX1/eccAXrEx+JhuX/IevUXZ4+zRIK3+Revzi3cZjDhXBu7o7nvSmMkEh5DZeWU1iUhgRzAuws+Z0AUrwAlFnc/vqzocfQaKYkOfMNL+okHokY0D1XXhSsVjqqzY2K+DpIptMJ6WIUuIhjptwSyUB3TXMc4OnTzEA5xQrjlFdrru4YhNcZ+wHxGK2g/vuCDTaR57tAfyHjQEowjZoPl0fFoVjCiPDJ67K2JRuNqV/CwEE/t1x+24Rg9E5a5Bk6noCZU4CzamYWBOBLzV/6G6E/3+uF8ffUBkJS3S+OstHmXC3w5oYOJVZAugDDUkI17svuxamYQUnPk+TYCo+HNYa4/RNSgh6rk/v0w2rNxt42eVMOVg++fCZucTANWS3tvjROu1MidZVivhGxP2Onk3+jOua6ufCBdtL9laQAPF3p9x30jP7hEvdkvkshoBXhgoirNAsl+G51AOw264kvygvKtj95esnk/l6SOrqmROwW8aWaHb3lXp520m0wtItXBNwCfywermBxbNaKF/7sEaSXoUZvCnKu+Qx98MQtkR27eBYSg4L10fwR0+wf575XbxsXhT0ilqZRQ0RvAh+PvBxML/ZIPJQmPQHO3KXoQp4neyXMxsNJ3HQ365GqyEbwVAC9WqA+FAhnoppqg/N0BhtjhXtMjqJI5HEOIlKohfTX035c5fQVM8sowR5yFQ3n9Bbi5YDSoVcZ1F3wkIPNfgWXDHpaGbwGdZvK0CQjrsxMVtgAYVe0pCeZuv+WJyDRiZTvePfxHgctylKMu14+3vjbtICTJFUbR7TB5hhOMV8F/jHQKLZUX9salN8iNjVFEMXi+6Qhlo2s5oxy+hqN4lg7A05F+nxNr8uZZ7SPpfK56yWoVC+WDPGGGH/0BwsGkpKLuijcgbTGbI4Z/HxUFolkr/zadVkfRBkyN9HydXIxd7ul5FZAaFHQ2kWyNk5TuSh++3vuSU1HPR
 DWf/dFXd
 nkEKmcDQL8WuUBuoN2yRmJU63KKVKxtwSv8ii0kUYM6Kigziez0c4t7OKoG+uxG8AX9s8Yf0vseJfge+Yr7pE3IBfSWukw0evi3phv2Hv6SpGJLHpAi9TopsKHa2rqtGssvgu6QV98vGQ6BJailGh3t6/6Auov74HfSx+RbXVWrGgyAltMS40rfXvy9PBHInnbKYG1MNMzWGmqZ581Jpp91MMDmVmLs0CII5qyjj9/LUqwMg8ysU5+C7mM4e5334EkLqfOd0QrfMZiKEK7cm1LPbVnkhlPv14QAMnPQTXQY0O2+kdymhtiHGGnrDBXle8nB0DtWfAgL1w5wyLhAFqJ8KEKsXeM6epLxrXG0im67NnWtcIlUxxiD4Qf9cUVNTSBdR68pBkVSL8T39MJlvbYCBUcvoJ1QU40GiLeqiES0BHJd1qpQwwwXWg8E9bnXcrk6mdEc8Cu74n/3PX4RhBjU+90/e3D7y02SkYsdEMV9xsF8gK2/tAfyEzqVfe+u3savNb20iyXG9PGq6mD1MlLEJ+q2r7yKQ4qQkB1VoO54DOJqwYrAaacSZ4sGKGQ/GPWoVo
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
config: nios2-allnoconfig (https://download.01.org/0day-ci/archive/20261210/20261210040158.TqIS5TgT-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210040158.TqIS5TgT-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261210040158.TqIS5TgT-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/nios2/include/asm/processor.h:22,
                    from include/linux/processor.h:6,
                    from include/linux/interrupt_rc.h:17,
                    from include/linux/spinlock.h:60,
                    from include/linux/swait.h:7,
                    from include/linux/completion.h:12,
                    from include/linux/shrinker.h:8,
                    from include/linux/list_lru.h:13,
                    from include/linux/fs/super_types.h:7,
                    from include/linux/fs/super.h:5,
                    from include/linux/fs.h:5,
                    from mm/shmem.c:23:
   mm/shmem.c: In function 'shmem_fault_zeropage':
>> mm/shmem.c:3082:39: error: implicit declaration of function 'my_zero_pfn'; did you mean 'is_zero_pfn'? [-Werror=implicit-function-declaration]
    3082 |         entry = pte_mkspecial(pfn_pte(my_zero_pfn(addr), vma->vm_page_prot));
         |                                       ^~~~~~~~~~~
   arch/nios2/include/asm/page.h:65:37: note: in definition of macro '__pte'
      65 | #define __pte(x)        ((pte_t) { (x) })
         |                                     ^
   mm/shmem.c:3082:31: note: in expansion of macro 'pfn_pte'
    3082 |         entry = pte_mkspecial(pfn_pte(my_zero_pfn(addr), vma->vm_page_prot));
         |                               ^~~~~~~
   In file included from include/asm-generic/div64.h:27,
                    from ./arch/nios2/include/generated/asm/div64.h:1,
                    from include/linux/math.h:6,
                    from include/linux/math64.h:6,
                    from include/linux/time.h:6,
                    from include/linux/stat.h:19,
                    from include/linux/fs_dirent.h:5,
                    from include/linux/fs/super_types.h:5,
                    from include/linux/fs/super.h:5,
                    from include/linux/fs.h:5,
                    from mm/shmem.c:23:
>> mm/shmem.c:3095:45: error: passing argument 2 of 'const_test_bit' from incompatible pointer type [-Werror=incompatible-pointer-types]
    3095 |         if (unlikely(test_bit(MMF_UNSTABLE, &mm->flags)))
         |                                             ^~~~~~~~~~
         |                                             |
         |                                             mm_flags_t *
   include/linux/compiler.h:77:45: note: in definition of macro 'unlikely'
      77 | # define unlikely(x)    __builtin_expect(!!(x), 0)
         |                                             ^
   include/linux/bitops.h:60:41: note: in expansion of macro 'bitop'
      60 | #define test_bit(nr, addr)              bitop(_test_bit, nr, addr)
         |                                         ^~~~~
   mm/shmem.c:3095:22: note: in expansion of macro 'test_bit'
    3095 |         if (unlikely(test_bit(MMF_UNSTABLE, &mm->flags)))
         |                      ^~~~~~~~
   In file included from include/linux/bitops.h:28,
                    from include/linux/log2.h:12,
                    from include/asm-generic/div64.h:55,
                    from ./arch/nios2/include/generated/asm/div64.h:1,
                    from include/linux/math.h:6,
                    from include/linux/math64.h:6,
                    from include/linux/time.h:6,
                    from include/linux/stat.h:19,
                    from include/linux/fs_dirent.h:5,
                    from include/linux/fs/super_types.h:5,
                    from include/linux/fs/super.h:5,
                    from include/linux/fs.h:5,
                    from mm/shmem.c:23:
   include/asm-generic/bitops/generic-non-atomic.h:166:64: note: expected 'const volatile long unsigned int *' but argument is of type 'mm_flags_t *'
     166 | const_test_bit(unsigned long nr, const volatile unsigned long *addr)
         |                                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~
   In file included from include/asm-generic/div64.h:27,
                    from ./arch/nios2/include/generated/asm/div64.h:1,
                    from include/linux/math.h:6,
                    from include/linux/math64.h:6,
                    from include/linux/time.h:6,
                    from include/linux/stat.h:19,
                    from include/linux/fs_dirent.h:5,
                    from include/linux/fs/super_types.h:5,
                    from include/linux/fs/super.h:5,
                    from include/linux/fs.h:5,
                    from mm/shmem.c:23:
>> mm/shmem.c:3095:45: error: passing argument 2 of 'generic_test_bit' from incompatible pointer type [-Werror=incompatible-pointer-types]
    3095 |         if (unlikely(test_bit(MMF_UNSTABLE, &mm->flags)))
         |                                             ^~~~~~~~~~
         |                                             |
         |                                             mm_flags_t *
   include/linux/compiler.h:77:45: note: in definition of macro 'unlikely'
      77 | # define unlikely(x)    __builtin_expect(!!(x), 0)
         |                                             ^
   include/linux/bitops.h:60:41: note: in expansion of macro 'bitop'
      60 | #define test_bit(nr, addr)              bitop(_test_bit, nr, addr)
         |                                         ^~~~~
   mm/shmem.c:3095:22: note: in expansion of macro 'test_bit'
    3095 |         if (unlikely(test_bit(MMF_UNSTABLE, &mm->flags)))
         |                      ^~~~~~~~
   In file included from include/linux/bitops.h:28,
                    from include/linux/log2.h:12,
                    from include/asm-generic/div64.h:55,
                    from ./arch/nios2/include/generated/asm/div64.h:1,
                    from include/linux/math.h:6,
                    from include/linux/math64.h:6,
                    from include/linux/time.h:6,
                    from include/linux/stat.h:19,
                    from include/linux/fs_dirent.h:5,
                    from include/linux/fs/super_types.h:5,
                    from include/linux/fs/super.h:5,
                    from include/linux/fs.h:5,
                    from mm/shmem.c:23:
   include/asm-generic/bitops/generic-non-atomic.h:121:66: note: expected 'const volatile long unsigned int *' but argument is of type 'mm_flags_t *'
     121 | generic_test_bit(unsigned long nr, const volatile unsigned long *addr)
         |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~
>> mm/shmem.c:3107:13: error: implicit declaration of function 'pte_marker_uffd_wp' [-Werror=implicit-function-declaration]
    3107 |             pte_marker_uffd_wp(vmf->orig_pte))
         |             ^~~~~~~~~~~~~~~~~~
>> mm/shmem.c:3108:25: error: implicit declaration of function 'pte_mkuffd_wp'; did you mean 'pte_mkuffd'? [-Werror=implicit-function-declaration]
    3108 |                 entry = pte_mkuffd_wp(entry);
         |                         ^~~~~~~~~~~~~
         |                         pte_mkuffd
>> mm/shmem.c:3108:25: error: incompatible types when assigning to type 'pte_t' from type 'int'
   cc1: some warnings being treated as errors


vim +3082 mm/shmem.c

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
> 3082		entry = pte_mkspecial(pfn_pte(my_zero_pfn(addr), vma->vm_page_prot));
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
> 3095		if (unlikely(test_bit(MMF_UNSTABLE, &mm->flags)))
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
> 3107		    pte_marker_uffd_wp(vmf->orig_pte))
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

