Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8FC4F606A33A
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 10:08:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IqxOAroh
Received: by kanga.kvack.org (Postfix)
	id 8F6066B00EF; Sun, 13 Dec 2026 05:08:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8A5BC6B05B1; Sun, 13 Dec 2026 05:08:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 76F316B05B2; Sun, 13 Dec 2026 05:08:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4F06B6B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 05:08:22 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 212BB160D66
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:08:21 +0000 (UTC)
X-FDA: 85538534802.18.F2D7432
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	by imf11.hostedemail.com (Postfix) with ESMTP id 2CF9540002
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:08:17 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=IqxOAroh;
	spf=pass (imf11.hostedemail.com: domain of lkp@intel.com designates 198.175.65.20 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797156499;
	b=nnmc4fmyxj9CGZEpVYjkYkMgkmKxzz4hLz87EqlUeLgxuFco94Hj4IRpfshzAMFN3LVNKD
	09NvlFn/ZJCZE8hiWtIWCoYPXk6H8VmQWvRnSZyIJzt48fEskorTBz4yXEbH39IsK2Bibq
	sLcqziCebApLH0q2UybJnEturUFLZBM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797156499;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=Omp9+6JkH6W77fvGGjuxHmK6T5aEpDcQPdTlHRccNZo=;
	b=NCNcypdp6w43tEzts2nzSu5cUisi03cisfmyVIqaPWqeckQvDpYK0mOSSdzNEzpRwG0h/5
	V9QT5dV9HDM0YrUibepzpM4YDoX+KZ2poHz9xuUK98gQicsNScPi1RL/JKbOlR2V3XvNrn
	Fbn8gdSi51nxDGOB1Fx7oBbh1yRtm4M=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=IqxOAroh;
	spf=pass (imf11.hostedemail.com: domain of lkp@intel.com designates 198.175.65.20 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797156498; x=1828692498;
  h=date:from:to:cc:subject:message-id;
  bh=Omp9+6JkH6W77fvGGjuxHmK6T5aEpDcQPdTlHRccNZo=;
  b=IqxOAroh5E2SJ30qwMRA0aG6mMEejS84Yd9b/wWPsAwfIr8uH3RQdnMl
   OM46/nvNrnIoCcgUkDmogDXiM62qFxp1OnDYhvAXfV0Z4MQaHH50oXZMK
   fcvxX43wOZPoipt4EPA0BMOokra26r/ml3y0EVHyENdUYR2Fs1oZWnnQj
   Z3S9+BJqyooDXPHoXxBQh9Y5yDajpAXe5N3PMP/VRLm4T1LNQwbEVNn7e
   C237yKJdc2CG8DJAkEB4RivFf93h0lvPSogxIBs3Ft0WG/EY+mB5ZuvUM
   3g6S+zGMdRGYSzwdSgPET4R8HHwPraunuYNZnMuIM6OLH4X33sk8HreyA
   g==;
X-CSE-ConnectionGUID: zviUKfnvRzywyoV6FZr0TA==
X-CSE-MsgGUID: 9pPt6AeURGaRh+PR5jN+HA==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6233116"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6233116"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 02:08:17 -0800
X-CSE-ConnectionGUID: 4buzWwJhQvy/LYIbUl9GUw==
X-CSE-MsgGUID: ufTMaPJWTsy/yjP4CTt2TQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16293975"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 13 Dec 2026 02:08:14 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcgV2-000000002U1-0FZv;
	Sun, 13 Dec 2026 10:08:12 +0000
Date: Sun, 13 Dec 2026 11:07:57 +0100
From: kernel test robot <lkp@intel.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>
Subject: mm/khugepaged.c:735:52: sparse: sparse: cast truncates bits
 from constant value (80000000000000 becomes 0)
Message-ID: <20261213110650.vnxiuV7u-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Stat-Signature: gabp4xgo46n64bmjygsn4xzad5hc4k9f
X-Rspam-User:
X-Rspamd-Queue-Id: 2CF9540002
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797156497-797244
X-HE-Meta: U2FsdGVkX1+uhp0o3K1HH0qA9ocQnArGSuGKEULpgbTlsYBIk452frK3kFiFCDCmicSH5c6akR1v4Zb+Z/rZS+RSVisUYtuAgDabizmrRI9reLYfaz9opQMaSEQNVaSVa0hhq8Ie2FAMrgqT6Sos086INhCxTFEwJnBM7w2l6qEwo94z68w12q1h7ErWJ6Bu57EBhMqbIqgQWVc/OEfHU5jIL4iqjRP0+bpSh0FzXdQU+BkZW+DsNnov+Rye8Wr67R/7jTpQUvjSJCgmz5UzZT0TtZsyoWHHGU9lf+tDfIePU3z3gDsU3/okLKiweuEE8vAdybUUb8UPS38Z4ZyIS+++y46MV50WZR45xuGxpW1Dq1jGUymXO9vieBN1cP8HC4iLJJcacTb77WpI6GefrqGLp8vVI/Est1JaCdQl4mvnB7PPRMk1IOQiDBufYv3aU/cFRMZiWixK6fr8mPz2ZlVTQ+Xh3LINZLXJn8buRfQY82fHy+6QOaTBXOEdg84ZZQhdS69QbQLvvSfwaIM5qDJWg2OrnqoJkcSVHznFi7tNJDOozGvW2gsNVywLvuNWP1WK6gKPUap1GHwG95ydEnFhqkGZBKa/AtYDFDzeT1VKzukSi7So8+Ppi6KPQ25+WrXC+wLQPTLCpaIGO5P9fHoxEtzsARZ3ymXV5GvaIRmCwXuezYv+V/GQ+6bqvRGHfryTXVujLp1gZkhlyatElxAHLyXIgc2VQETLn+NJnG88WXlXomfymoNr/UA1iz03klrFCTxf79HGYx7shrFjszfNjCUIWgoyYBviZ04DQOGjpw9Yolpprdb/Gh9AQwkRsjTlC8D52ouCQ14b+pEEmev10BAtvx0Sn+aNpFCo1OrhHntOB8COT03wwamCBRXVn3iZBISKUW7SjXQUI3KTjL435qCg7E1IrKeN26WwNA/+D/Bx1pcl+DdJKnufz6HIKsrTIRVGpx0Xw/tQ8y0
 M5RwaM4Q
 kYzhWP4I8v2n8Y65xoRkpChNDP0LWi7n6fHzuimokev/zkEO+5s7E/gpQX5C6l2QHYvC/3YGtwBgDY70g8HnZPb5egIxhqAy8bH/9qaj19idZy+xUS0ZPIjz7d/GugVdnmrDXQ0k3/S+3iAEr39WSKEdS4f6S0OMyxvV8aFHU2JgvS51yW+0SwGQWZTKZZFk3lKwqaHG/UxFUQIDCMGihAwaeWAUaAbaji3EIqw1tG5TuzXRRflH0CrwjObQ7pWaSOALWx9LEIOsAuUMi9NJjOow90OntNXaEqC1ZdHroHB3OiD4pElPBO+B0JL/R0w6gN+VtQMPbYAjF8cFXMFqwXQCL+K/u4rW5x0Tyi/U+XkUwiN7SwXOgIP23wV0YAcXWuGJ48bSN37FimEY8wMwGjXAZgaeHyy2UnXvQEJqO+ghCn0vwm3EY/Ss/wqifIBu72naiUIjw2Yo1tmFOh23yt017u6xMJXfSQma48NFYCyvvNO6RAZ27F7AbJsGq9YgN1Ao48N/i4jSfK0oHTbfiw2jWypmkwoGq8mMPmqH2SeCa/qFk6Kv348lK+35XDxkRxKElMR1wHH+5iZn9VxcM0e7iYR8gecPXKu+px4xqlxVELGk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   09a36f3815fa2b8b490d085bd52abe1817fe9b25
commit: 9ee6e52616a3231a34236220fb901675fda40291 mm: move drivers/char/mem.c to mm/char-mem.c
date:   9 weeks ago
config: arm-randconfig-r2304-20261213 (https://download.01.org/0day-ci/archive/20261213/20261213110650.vnxiuV7u-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213110650.vnxiuV7u-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 9ee6e52616a3 ("mm: move drivers/char/mem.c to mm/char-mem.c")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261213110650.vnxiuV7u-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> mm/khugepaged.c:735:52: sparse: sparse: cast truncates bits from constant value (80000000000000 becomes 0)
   mm/khugepaged.c:1738:52: sparse: sparse: cast truncates bits from constant value (80000000000000 becomes 0)

vim +735 mm/khugepaged.c

948ec48e568649b Nico Pache (Red Hat    2026-08-11  686) 
40bd4ff09068574 Shivank Garg           2026-01-18  687  static enum scan_result __collapse_huge_page_isolate(struct vm_area_struct *vma,
40bd4ff09068574 Shivank Garg           2026-01-18  688  		unsigned long start_addr, pte_t *pte, struct collapse_control *cc,
5a9c05d86683db5 Nico Pache             2026-06-05  689  		unsigned int order, struct list_head *compound_pagelist)
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  690  {
5a9c05d86683db5 Nico Pache             2026-06-05  691  	const unsigned int max_ptes_none = collapse_max_ptes_none(cc, vma, order);
5a9c05d86683db5 Nico Pache             2026-06-05  692  	const unsigned int max_ptes_shared = collapse_max_ptes_shared(cc, order);
5a9c05d86683db5 Nico Pache             2026-06-05  693  	const unsigned long nr_pages = 1UL << order;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  694  	struct page *page = NULL;
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  695) 	struct folio *folio = NULL;
1acc369373008b9 Wei Yang               2025-09-22  696  	unsigned long addr = start_addr;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  697  	pte_t *_pte;
40bd4ff09068574 Shivank Garg           2026-01-18  698  	int none_or_zero = 0, shared = 0, referenced = 0;
40bd4ff09068574 Shivank Garg           2026-01-18  699  	enum scan_result result = SCAN_FAIL;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  700  
5a9c05d86683db5 Nico Pache             2026-06-05  701  	for (_pte = pte; _pte < pte + nr_pages;
1acc369373008b9 Wei Yang               2025-09-22  702  	     _pte++, addr += PAGE_SIZE) {
c33c794828f2121 Ryan Roberts           2023-06-12  703  		pte_t pteval = ptep_get(_pte);
074f027d15c10cb Lance Yang             2025-10-20  704  		if (pte_none_or_zero(pteval)) {
45b310faeefaea8 Nico Pache             2026-06-05  705  			if (++none_or_zero > max_ptes_none) {
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  706  				result = SCAN_EXCEED_NONE_PTE;
948ec48e568649b Nico Pache (Red Hat    2026-08-11  707) 				count_collapse_event(order, THP_SCAN_EXCEED_NONE_PTE,
948ec48e568649b Nico Pache (Red Hat    2026-08-11  708) 						     MTHP_STAT_COLLAPSE_EXCEED_NONE);
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  709  				goto out;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  710  			}
45b310faeefaea8 Nico Pache             2026-06-05  711  			continue;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  712  		}
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  713  		if (!pte_present(pteval)) {
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  714  			result = SCAN_PTE_NON_PRESENT;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  715  			goto out;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  716  		}
c0ffe79eedc1d6f Kiryl Shutsemau (Meta  2026-07-08  717) 		if (pte_uffd(pteval)) {
c0ffe79eedc1d6f Kiryl Shutsemau (Meta  2026-07-08  718) 			result = SCAN_PTE_UFFD;
dd47ac428c3f5f3 Peter Xu               2023-04-05  719  			goto out;
dd47ac428c3f5f3 Peter Xu               2023-04-05  720  		}
1acc369373008b9 Wei Yang               2025-09-22  721  		page = vm_normal_page(vma, addr, pteval);
3218f8712d6bba1 Alex Sierra            2022-07-15  722  		if (unlikely(!page) || unlikely(is_zone_device_page(page))) {
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  723  			result = SCAN_PAGE_NULL;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  724  			goto out;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  725  		}
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  726  
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  727) 		folio = page_folio(page);
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  728) 		VM_BUG_ON_FOLIO(!folio_test_anon(folio), folio);
5503fbf2b0b80c1 Kiryl Shutsemau        2020-06-03  729  
05620419776ab07 Vernon Yang            2026-02-21  730  		/*
05620419776ab07 Vernon Yang            2026-02-21  731  		 * If the vma has the VM_DROPPABLE flag, the collapse will
05620419776ab07 Vernon Yang            2026-02-21  732  		 * preserve the lazyfree property without needing to skip.
05620419776ab07 Vernon Yang            2026-02-21  733  		 */
05620419776ab07 Vernon Yang            2026-02-21  734  		if (cc->is_khugepaged && !(vma->vm_flags & VM_DROPPABLE) &&
05620419776ab07 Vernon Yang            2026-02-21 @735  		    folio_test_lazyfree(folio) && !pte_dirty(pteval)) {
05620419776ab07 Vernon Yang            2026-02-21  736  			result = SCAN_PAGE_LAZYFREE;
05620419776ab07 Vernon Yang            2026-02-21  737  			goto out;
05620419776ab07 Vernon Yang            2026-02-21  738  		}
05620419776ab07 Vernon Yang            2026-02-21  739  
ff7e03a87169d3c Nico Pache             2026-03-25  740  		/* See collapse_scan_pmd(). */
003fde4492c88ac David Hildenbrand      2025-03-03  741  		if (folio_maybe_mapped_shared(folio)) {
5a9c05d86683db5 Nico Pache             2026-06-05  742  			/*
5a9c05d86683db5 Nico Pache             2026-06-05  743  			 * TODO: Support shared pages without leading to further
5a9c05d86683db5 Nico Pache             2026-06-05  744  			 * mTHP collapses. Currently bringing in new pages via
5a9c05d86683db5 Nico Pache             2026-06-05  745  			 * shared may cause a future higher order collapse on a
5a9c05d86683db5 Nico Pache             2026-06-05  746  			 * rescan of the same range.
5a9c05d86683db5 Nico Pache             2026-06-05  747  			 */
45b310faeefaea8 Nico Pache             2026-06-05  748  			if (++shared > max_ptes_shared) {
71a2c112a0f6da4 Kiryl Shutsemau        2020-06-03  749  				result = SCAN_EXCEED_SHARED_PTE;
948ec48e568649b Nico Pache (Red Hat    2026-08-11  750) 				count_collapse_event(order, THP_SCAN_EXCEED_SHARED_PTE,
948ec48e568649b Nico Pache (Red Hat    2026-08-11  751) 						     MTHP_STAT_COLLAPSE_EXCEED_SHARED);
71a2c112a0f6da4 Kiryl Shutsemau        2020-06-03  752  				goto out;
71a2c112a0f6da4 Kiryl Shutsemau        2020-06-03  753  			}
d8ea7cc8547ca3f Zach O'Keefe           2022-07-06  754  		}
3a460f245f000c6 Nico Pache             2026-06-05  755  		/*
3a460f245f000c6 Nico Pache             2026-06-05  756  		 * TODO: In some cases of partially-mapped folios, we'd actually
3a460f245f000c6 Nico Pache             2026-06-05  757  		 * want to collapse.
3a460f245f000c6 Nico Pache             2026-06-05  758  		 */
3a460f245f000c6 Nico Pache             2026-06-05  759  		if (!is_pmd_order(order) && folio_order(folio) >= order) {
3a460f245f000c6 Nico Pache             2026-06-05  760  			result = SCAN_PTE_MAPPED_HUGEPAGE;
3a460f245f000c6 Nico Pache             2026-06-05  761  			goto out;
3a460f245f000c6 Nico Pache             2026-06-05  762  		}
71a2c112a0f6da4 Kiryl Shutsemau        2020-06-03  763  
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  764) 		if (folio_test_large(folio)) {
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  765) 			struct folio *f;
fece2029a9e65b9 Kiryl Shutsemau        2018-03-22  766  
5503fbf2b0b80c1 Kiryl Shutsemau        2020-06-03  767  			/*
5503fbf2b0b80c1 Kiryl Shutsemau        2020-06-03  768  			 * Check if we have dealt with the compound page
5503fbf2b0b80c1 Kiryl Shutsemau        2020-06-03  769  			 * already
5503fbf2b0b80c1 Kiryl Shutsemau        2020-06-03  770  			 */
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  771) 			list_for_each_entry(f, compound_pagelist, lru) {
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  772) 				if (folio == f)
5503fbf2b0b80c1 Kiryl Shutsemau        2020-06-03  773  					goto next;
5503fbf2b0b80c1 Kiryl Shutsemau        2020-06-03  774  			}
5503fbf2b0b80c1 Kiryl Shutsemau        2020-06-03  775  		}
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  776  
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  777  		/*
775d28fd45a2f5e Kefeng Wang            2024-08-26  778  		 * We can do it before folio_isolate_lru because the
cc044178edc9d7b Nico Pache (Red Hat    2026-08-11  779) 		 * folio can't be freed from under us. NOTE: folio lock
cc044178edc9d7b Nico Pache (Red Hat    2026-08-11  780) 		 * is needed to serialize against split_huge_page()
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  781  		 * when invoked from the VM.
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  782  		 */
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  783) 		if (!folio_trylock(folio)) {
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  784  			result = SCAN_PAGE_LOCK;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  785  			goto out;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  786  		}
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  787  
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  788  		/*
9445689f3b6170c Kiryl Shutsemau        2020-06-03  789  		 * Check if the page has any GUP (or other external) pins.
9445689f3b6170c Kiryl Shutsemau        2020-06-03  790  		 *
9445689f3b6170c Kiryl Shutsemau        2020-06-03  791  		 * The page table that maps the page has been already unlinked
9445689f3b6170c Kiryl Shutsemau        2020-06-03  792  		 * from the page table tree and this process cannot get
f0953a1bbaca71e Ingo Molnar            2021-05-06  793  		 * an additional pin on the page.
9445689f3b6170c Kiryl Shutsemau        2020-06-03  794  		 *
9445689f3b6170c Kiryl Shutsemau        2020-06-03  795  		 * New pins can come later if the page is shared across fork,
9445689f3b6170c Kiryl Shutsemau        2020-06-03  796  		 * but not from this process. The other process cannot write to
9445689f3b6170c Kiryl Shutsemau        2020-06-03  797  		 * the page, only trigger CoW.
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  798  		 */
0b43b8bc8ef88bb Shivank Garg           2025-05-26  799  		if (folio_expected_ref_count(folio) != folio_ref_count(folio)) {
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  800) 			folio_unlock(folio);
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  801  			result = SCAN_PAGE_COUNT;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  802  			goto out;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  803  		}
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  804  
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  805  		/*
cc044178edc9d7b Nico Pache (Red Hat    2026-08-11  806) 		 * Isolate the folio to avoid collapsing a hugepage
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  807  		 * currently in use by the VM.
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  808  		 */
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  809) 		if (!folio_isolate_lru(folio)) {
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  810) 			folio_unlock(folio);
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  811  			result = SCAN_DEL_PAGE_LRU;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  812  			goto out;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  813  		}
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  814) 		node_stat_mod_folio(folio,
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  815) 				NR_ISOLATED_ANON + folio_is_file_lru(folio),
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  816) 				folio_nr_pages(folio));
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  817) 		VM_BUG_ON_FOLIO(!folio_test_locked(folio), folio);
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  818) 		VM_BUG_ON_FOLIO(folio_test_lru(folio), folio);
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  819  
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  820) 		if (folio_test_large(folio))
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  821) 			list_add_tail(&folio->lru, compound_pagelist);
5503fbf2b0b80c1 Kiryl Shutsemau        2020-06-03  822  next:
d8ea7cc8547ca3f Zach O'Keefe           2022-07-06  823  		if (cc->is_khugepaged &&
e8122742cfb4e28 Nico Pache (Red Hat    2026-08-11  824) 		    folio_pte_referenced(folio, vma, addr, pteval))
0db501f7a34c11d Ebru Akagunduz         2016-07-26  825  			referenced++;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  826  	}
74e579bf231a337 Miaohe Lin             2021-05-04  827  
62b98015d98815a Dev Jain               2025-09-08  828  	if (unlikely(cc->is_khugepaged && !referenced)) {
74e579bf231a337 Miaohe Lin             2021-05-04  829  		result = SCAN_LACK_REFERENCED_PAGE;
74e579bf231a337 Miaohe Lin             2021-05-04  830  	} else {
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  831  		result = SCAN_SUCCEED;
50dbe531291abfa Fan Ni                 2025-04-24  832  		trace_mm_collapse_huge_page_isolate(folio, none_or_zero,
ceaa0b641311e62 Nico Pache             2026-06-05  833  						    referenced, result, order);
50ad2f24b3b48c7 Zach O'Keefe           2022-07-06  834  		return result;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  835  	}
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  836  out:
5503fbf2b0b80c1 Kiryl Shutsemau        2020-06-03  837  	release_pte_pages(pte, _pte, compound_pagelist);
50dbe531291abfa Fan Ni                 2025-04-24  838  	trace_mm_collapse_huge_page_isolate(folio, none_or_zero,
ceaa0b641311e62 Nico Pache             2026-06-05  839  					    referenced, result, order);
50ad2f24b3b48c7 Zach O'Keefe           2022-07-06  840  	return result;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  841  }
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  842  

:::::: The code at line 735 was first introduced by commit
:::::: 05620419776ab07f1d057bdca5be846f263df1fd mm: khugepaged: skip lazy-free folios

:::::: TO: Vernon Yang <yanglincheng@kylinos.cn>
:::::: CC: Andrew Morton <akpm@linux-foundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

