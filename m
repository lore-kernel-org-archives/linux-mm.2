Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 489F3606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 20:50:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nbc+uYoY
Received: by kanga.kvack.org (Postfix)
	id 400EE6B05B2; Sun, 13 Dec 2026 15:50:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3B2156B05B3; Sun, 13 Dec 2026 15:50:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2C9D16B05B4; Sun, 13 Dec 2026 15:50:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9C4C76B05B2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 15:50:51 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9563F16012B
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:50:50 +0000 (UTC)
X-FDA: 85540153860.12.878B862
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	by imf16.hostedemail.com (Postfix) with ESMTP id EBD14180004
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:50:47 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Nbc+uYoY;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf16.hostedemail.com: domain of lkp@intel.com designates 192.198.163.11 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797195048;
	b=xcfpZsJgn92wSbElIHuQgEI5ShwdeTiTY9gGUcSYbBfx23uH38FhU1mJNx/AiF2hSiOcGY
	BmXuhwHTEDol6xQqN8Y/rB0Jy4ZciZNlXpA5AVOjxgC6jRhB4RANP0zbyseWrzNfIxCkwq
	+p5k/1Fxts953oTqzcNahDdlx4yuMmc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797195048;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=ybFIbiFYx9Y933LqPWUYesIqRe39Wud/TvF0/LKj86A=;
	b=p0I7FZBKugNP5IoHNgsNd3JixgVDQ42CNfrH3bQDX0bhadQPNJpigu68M9jz4yv7vepdDp
	SCnTclu2C0ucQpq1sP+kSPBrvZaHctKVx++79bxEDsj4JBqokSXEf6uIpYPbKqBSR1uYFC
	6rjXj86Xg4bD8li2kzz3sLk0FUtaidI=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Nbc+uYoY;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf16.hostedemail.com: domain of lkp@intel.com designates 192.198.163.11 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797195048; x=1828731048;
  h=date:from:to:cc:subject:message-id;
  bh=ybFIbiFYx9Y933LqPWUYesIqRe39Wud/TvF0/LKj86A=;
  b=Nbc+uYoYKPME0gbdj8Yw/PenYnO9HhzyUuia10AN3fH9IQzC1qryQ4QL
   uemACnLh1sHIH0NbLsLChHVVGFlMK0uq7apblkY/qXfDNyh3VRU8ScCaK
   ivFEsOtTz6jOOsVvO9Tu9VwKHl+navcEAEQAD8BLak/eNzzR/m+9u0IX5
   T93nFXFkyw0+QPcS/XA96xXMykVmVBgrE4gsewLLbJbjA3CV9MEfBjP7j
   SA6o9QQfXnpwdoWi3Z1hR+GTbNpBbajWQtUV4K3d1gyuGsZQeSzefvvK7
   tLX5RPpqmOYdcQ2EzSY+WeeHQD+pF8ZclbHnrhRifOpuirG3rOnRXbEH2
   g==;
X-CSE-ConnectionGUID: JV6sK/rDRTea9FuVhtOIQA==
X-CSE-MsgGUID: vmaIhJBDT4CCDFqGdQZKew==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6130910"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6130910"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 12:50:47 -0800
X-CSE-ConnectionGUID: OM8xRp+JT7KawAAYSaQEsg==
X-CSE-MsgGUID: oD2o9VW1SGKKHuNFV+thLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16896718"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 13 Dec 2026 12:50:46 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcqWp-000000002eN-19Jf;
	Sun, 13 Dec 2026 20:50:43 +0000
Date: Sun, 13 Dec 2026 21:50:29 +0100
From: kernel test robot <lkp@intel.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: oe-kbuild-all@lists.linux.dev, David Hildenbrand <david@kernel.org>,
 Linux Memory Management List <linux-mm@kvack.org>
Subject: [mm:for-test 6/7] mm/userfaultfd.c:648:29: warning: variable
 'dst_ptep' is uninitialized when used here
Message-ID: <20261213214650.Rkq3PdLG-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: EBD14180004
X-Stat-Signature: w6xx61npqp1f5nh63bdqiiypem5nqtxz
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797195047-415166
X-HE-Meta: U2FsdGVkX1/xrVOqd2VOIxmeHxMPoHxrtVi2faSPlNvsbl+vbHy2Raw2cg0Zm+/gd4FbKDEf38KtsX7rcOtaU+XRWaEt/zsd0sKB8pMHdMrjiAmm0Zm75WEJSTqttjpafWgZeWWGiggEcsv3xA7XAYJFQ8IrzYYGdq08/3WotvllL89trcgEtQFxqs5/bCUQhaYLCizLTAlU+inkoNwkhubRXCftznlU8bY5m4ZgjYv4ht4r2cEkXSWThvlvHWeQ51OGzfdTHvI/OVOJe7is0Ckq/MIUFIvvUG+cjKCFrwejFPXy5a0r2/5v944K+0j+v5VU9YQVeozBATiAP7P4WZwmzU+nzxTiXmZ4l4mgSE4IG5RY/1tADy7lI4F6glNcw5CYnY3Gl+VBjxfUzAx2eyQM6GY1ufN4R+XhX1ojJJWZ5UnQTzn10i0QUdwNClI9CsN8JccrtdVHvm/VpV1rNkLSmCNUDKK8a/RaRIsTtbrldgxeFKAjCoR2I531f1aMLlzvGnge8jfBNyEAY+aU1hQXFFvtZVcRn5ic4seKF4whpB2h8N/zlO6UbfqMGCZ1JsWBa+4z8hsczVTrtyd4t9h7IzsrEZ2TmyLJ+QAg8OpjPVTYxmDl6J5juyVUgw/DWsPrv/ZECx1xkykOfCxfxjbvbbk+qU3orAHmKELNE1RSiTyCL27+kjU+BZaW10Zhs3xMbkmdP8ujfwuritPbX9RvTtZeweWrG+/jFGyBgNsWKZZoE24rptnj3/5xeWfv1WDEHcEEf/ZGk+AtmLgHG3C0WGT+HiCy/CsIaEZ7YmDV7r157dsSZiKZS9Jiu3DFuI3xKF7yDEYcGtk/VYrYlV159/UTBpbgOtRWdZ3UdXpZSOIgBdWmq3ggT4ZdiRkRukuwh14F7kVMzyzOqazPFrtb+v8Ix31/WvnZgX1/lpM/mHcql7zvtvDo7j6yazMTFBqVjVIc+wKSxltHM9v
 EcSldhPK
 q9svpDd2VslIQ6aJcUY9nRdUgRnp0UDNM+IJ3/p5xTNu5GVevAvk2vZP981btFzRDpsHArNgxzKtz8Q7hOwNMRGq8/KAEr/Y+lh21DUBN35jwN/xwVkbue2BuLRRW4vOaX7niyfNMADv+bTBaJLXBC10Ias47rRrrw19ghuP91znxLNg3TwFZQGGp4v6+7EWB9s031kwc6Tdg9DbrhcKSZj8a5BvoNBcgE3SKvicKL6puvOR7xquMBsa/jno4xuv9WTx9C6QM2DwBuhj5t2nrqxrXFYQ+iOZh7GTS7zQx9n4hCDhzp0xe3kCo0VoFnaME6r9eEXKbjW9nMHl5RqqkzyhTKOehJtAAkzQ1xc7YN8AxjRsM0PVuYGeyZh1zpxKIC2nik0sZb7t5u21ACYfXiqT4tJnCIX5t452uAze9u5ebjiat7I2ng/vYEDMA9KpulX/k0VRtCmyZkEZ7JFCyNEWaTCCf2DMceWwa0JNcR2LcriL0fABlcwxPPECD1saNl3CKDyMcj8u/rF3bUqexcskTBwldJ0T6gJ+fdZDOlGpDuEF2jFl9ay+16dHpfWD10cnvwNWAto/rvpgOwTj7R328u2Z4MEaJJKl7vuPK61Ajb+w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/mm/linux.git for-test
head:   68784161be9b7c5c6e1be441163f41ef137c9477
commit: 5c0e1e8a9b6bdb94774c81baffc50e64a4ebc1f2 [6/7] Merge https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-new into for-test
config: powerpc-randconfig-2200-20261213 (https://download.01.org/0day-ci/archive/20261213/20261213214650.Rkq3PdLG-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 2026b46b7de9262c76a75cc97c8daf3af7bc261e)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213214650.Rkq3PdLG-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261213214650.Rkq3PdLG-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> mm/userfaultfd.c:648:29: warning: variable 'dst_ptep' is uninitialized when used here [-Wuninitialized]
     648 |                 if (pte_is_uffd_wp_marker(dst_ptep))
         |                                           ^~~~~~~~
   mm/userfaultfd.c:627:36: note: initialize the variable 'dst_ptep' to silence this warning
     627 |         pte_t _dst_pte, *dst_pte, dst_ptep;
         |                                           ^
         |                                            = 0
   1 warning generated.


vim +/dst_ptep +648 mm/userfaultfd.c

c1a4de99fada21 Andrea Arcangeli          2015-09-04  621  
db0062d2c0357e Mike Rapoport (Microsoft  2026-04-02  622) static int mfill_atomic_pte_zeropage(struct mfill_state *state)
c1a4de99fada21 Andrea Arcangeli          2015-09-04  623  {
db0062d2c0357e Mike Rapoport (Microsoft  2026-04-02  624) 	struct vm_area_struct *dst_vma = state->vma;
db0062d2c0357e Mike Rapoport (Microsoft  2026-04-02  625) 	unsigned long dst_addr = state->dst_addr;
db0062d2c0357e Mike Rapoport (Microsoft  2026-04-02  626) 	pmd_t *dst_pmd = state->pmd;
5f5e18b41a3bee Andrew Morton             2026-12-11  627  	pte_t _dst_pte, *dst_pte, dst_ptep;
c1a4de99fada21 Andrea Arcangeli          2015-09-04  628  	spinlock_t *ptl;
c1a4de99fada21 Andrea Arcangeli          2015-09-04  629  	int ret;
c1a4de99fada21 Andrea Arcangeli          2015-09-04  630  
f74991b4e3836d Mike Rapoport (Microsoft  2026-04-02  631) 	if (mm_forbids_zeropage(dst_vma->vm_mm) ||
f74991b4e3836d Mike Rapoport (Microsoft  2026-04-02  632) 	    (dst_vma->vm_flags & VM_SHARED))
6a55175732f80e Tal Zussman               2026-11-17  633  		return mfill_atomic_pte_folio(state);
90a7592da14951 David Hildenbrand         2024-04-11  634  
9a1d0c738b45ea Mike Rapoport (Microsoft  2026-02-11  635) 	_dst_pte = pte_mkspecial(pfn_pte(zero_pfn(dst_addr),
c1a4de99fada21 Andrea Arcangeli          2015-09-04  636  					 dst_vma->vm_page_prot));
3622d3cde30898 Hugh Dickins              2023-06-08  637  	ret = -EAGAIN;
61c5004022f56c Axel Rasmussen            2023-03-14  638  	dst_pte = pte_offset_map_lock(dst_vma->vm_mm, dst_pmd, dst_addr, &ptl);
3622d3cde30898 Hugh Dickins              2023-06-08  639  	if (!dst_pte)
3622d3cde30898 Hugh Dickins              2023-06-08  640  		goto out;
435cdb41a76fcf Axel Rasmussen            2023-07-07  641  	if (mfill_file_over_size(dst_vma, dst_addr)) {
e2a50c1f64145a Andrea Arcangeli          2018-11-30  642  		ret = -EFAULT;
e2a50c1f64145a Andrea Arcangeli          2018-11-30  643  		goto out_unlock;
e2a50c1f64145a Andrea Arcangeli          2018-11-30  644  	}
e2a50c1f64145a Andrea Arcangeli          2018-11-30  645  	ret = -EEXIST;
5f5e18b41a3bee Andrew Morton             2026-12-11  646  	/* A uffd-wp marker holds no data, only the protection: keep that */
5f5e18b41a3bee Andrew Morton             2026-12-11  647  	if (unlikely(!pte_none(dst_ptep))) {
5f5e18b41a3bee Andrew Morton             2026-12-11 @648  		if (pte_is_uffd_wp_marker(dst_ptep))
5f5e18b41a3bee Andrew Morton             2026-12-11  649  			_dst_pte = pte_mkuffd(_dst_pte);
5f5e18b41a3bee Andrew Morton             2026-12-11  650  		else
c1a4de99fada21 Andrea Arcangeli          2015-09-04  651  			goto out_unlock;
5f5e18b41a3bee Andrew Morton             2026-12-11  652  	}
d145571ba0780b David Hildenbrand (Arm    2026-12-04  653) 	if (!vma_may_populate_pgtable(dst_vma)) {
d145571ba0780b David Hildenbrand (Arm    2026-12-04  654) 		ret = -EFAULT;
d145571ba0780b David Hildenbrand (Arm    2026-12-04  655) 		goto out_unlock;
d145571ba0780b David Hildenbrand (Arm    2026-12-04  656) 	}
61c5004022f56c Axel Rasmussen            2023-03-14  657  	set_pte_at(dst_vma->vm_mm, dst_addr, dst_pte, _dst_pte);
c1a4de99fada21 Andrea Arcangeli          2015-09-04  658  	/* No need to invalidate - it was non-present before */
c1a4de99fada21 Andrea Arcangeli          2015-09-04  659  	update_mmu_cache(dst_vma, dst_addr, dst_pte);
c1a4de99fada21 Andrea Arcangeli          2015-09-04  660  	ret = 0;
c1a4de99fada21 Andrea Arcangeli          2015-09-04  661  out_unlock:
c1a4de99fada21 Andrea Arcangeli          2015-09-04  662  	pte_unmap_unlock(dst_pte, ptl);
3622d3cde30898 Hugh Dickins              2023-06-08  663  out:
c1a4de99fada21 Andrea Arcangeli          2015-09-04  664  	return ret;
c1a4de99fada21 Andrea Arcangeli          2015-09-04  665  }
c1a4de99fada21 Andrea Arcangeli          2015-09-04  666  

:::::: The code at line 648 was first introduced by commit
:::::: 5f5e18b41a3bee559522cfd09212a05fbe303941 userfaultfd: let UFFDIO_ZEROPAGE fill a uffd-wp marker

:::::: TO: Andrew Morton <akpm@linux-foundation.org>
:::::: CC: Andrew Morton <akpm@linux-foundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

