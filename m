Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D5F760739EE
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OBIzrrkK
Received: by kanga.kvack.org (Postfix)
	id 89BE46B065A; Wed, 16 Dec 2026 15:21:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 874C06B065B; Wed, 16 Dec 2026 15:21:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7891F6B065C; Wed, 16 Dec 2026 15:21:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 07ED86B065A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:21:21 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 893BA1C44F0
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:21:21 +0000 (UTC)
X-FDA: 85550965962.18.7F4796C
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	by imf31.hostedemail.com (Postfix) with ESMTP id AF6CD20013
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:21:18 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=OBIzrrkK;
	spf=pass (imf31.hostedemail.com: domain of lkp@intel.com designates 192.198.163.12 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797452479;
	b=FuhYWZ4lSNUkJbZFTXVF8EbKxdUIMO9+bLjXebrbkwnwrw60q7PUubWgfS2OrttVW/h2WF
	WFQ3aXqBIvbWED1DBNhnrAeMiFVlRR6Yht6Zb24Xb92JCWiUacJV8FTDcVMGmfBueNysyf
	L5/kNmKTTemmS6db04UGEHDfQQ/Phok=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797452479;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=K8eZ+jtfRKbUa8drLFxdWxPKmOCHObcDgjxYCoyedbs=;
	b=FAy8+xkHUjhasDpi2Wn3Vh0Z2msHHWhhwfeDSgPFDWprL4D37YEHeFd9E4MU+0irdcLKyL
	WiSKMUkSVzX8hXE138ld5TBf/t/0arZHnP7eWcrtJuNyZkwx2wJgHm6pFADrXO7BdM7be0
	MQyX4ESSgOLI/jkDrZR6Zf35Ehh7KO8=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=OBIzrrkK;
	spf=pass (imf31.hostedemail.com: domain of lkp@intel.com designates 192.198.163.12 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797452479; x=1828988479;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=K8eZ+jtfRKbUa8drLFxdWxPKmOCHObcDgjxYCoyedbs=;
  b=OBIzrrkKaMOhyfYzjbsEGJXYt8dxzm5xkZZqo2PX8X/TJMv2TI113nj3
   HYxb4V8NTVYfEu3aI5loIwduCEhDr+OX5652rheEPGeOSP+7PeGUfvlJM
   uVPGw3Jxu+W76aDcwYKFSuoe7BwXJFe2J61fjRY3XfYjIJ3X1NvKm72Qe
   bm3oNOicLptGSDEyfPSCd6MLBzFa+QozCyOONvvwwVWIEt+Ho4Y2sfnhT
   u8PxPysvhiD9S4uALTaa+ze+8xCdBMTbK2DGoVhk12dwo7U4ybm3r8oku
   HYP92lvG+/WjHI/eLu+PN9s853lMwuevF3gfs0a9hmODEjr8+zt9qoLh+
   g==;
X-CSE-ConnectionGUID: FyoUScICT9y+2jaRe34SYQ==
X-CSE-MsgGUID: xr4ygfWjSl6jz/ua9hs63Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6464439"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6464439"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 12:21:17 -0800
X-CSE-ConnectionGUID: CTvy6T20RkuY2luKxXAGtw==
X-CSE-MsgGUID: STxtqlmLTC+0MenSMka6Zg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17407042"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa004.fm.intel.com with ESMTP; 16 Dec 2026 12:21:10 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdvUo-00000000Lop-3bdS;
	Wed, 16 Dec 2026 20:21:06 +0000
Date: Thu, 17 Dec 2026 04:21:02 +0800
From: kernel test robot <lkp@intel.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, linux-kernel@vger.kernel.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Andrea Arcangeli <aarcange@redhat.com>,
	Dave Hansen <dave.hansen@intel.com>,
	David Hildenbrand <david@redhat.com>,
	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
	Luiz Capitulino <lcapitulino@redhat.com>,
	Matthew Wilcox <willy@infradead.org>,
	Michal Hocko <mhocko@kernel.org>,
	Nitesh Narayan Lal <nitesh@redhat.com>,
	Oscar Salvador <osalvador@suse.de>,
	Pankaj Gupta <pagupta@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@suse.cz>,
	Yang Zhang <yang.zhang.wz@gmail.com>, wei qi <weiqi4@huawei.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>,
	Alexander Duyck <alexander.h.duyck@linux.intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Linux Memory Management List <linux-mm@kvack.org>,
	Mel Gorman <mgorman@suse.de>, linux-pm@vger.kernel.org
Subject: Re: [PATCH v2] hibernation: clear PG_reported before saving image
Message-ID: <20261217040829.uiu4UWBL-lkp@intel.com>
References: <e3cf069554b2e274599c8f89016e81ad4228b7af.1797253228.git.mst@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e3cf069554b2e274599c8f89016e81ad4228b7af.1797253228.git.mst@redhat.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: AF6CD20013
X-Stat-Signature: mrqcxnxxy4c6qyubafre9phjup67h6yt
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797452478-662900
X-HE-Meta: U2FsdGVkX1+HrlSTtkJfj7N/zjPc67AcLKjSfZvlrM3XirnTYOGZ6nj06PlEtCyUVjhiP36zsbLUkrlRelqaRXjvcpIUVBOxeDX2TBWBELNgJXmic6SvWb4E9EyhZLxNSj6gfdFLh3KKcHB4dmV9IWlEezbF1JkIF7rD4QyweFQzzO2WY9m5ozfyTCKGxVjxQGEJD36dizUQpw68FQcf4J1y1NYSM4ncuXQcJA4EWytWpa24pRGiW9N3ZQ4+kHP9uIMTbZnjJgdDMLrtwPbC+AiBSgtjgg/N/lI7nI2srYRxcYDyC0DnLIke0t9CAsSvU3+XKTmnEjtx2/uPFANd8AJ6RHXyZBt/5Wi5kurmMsvgFKMk0or9zXqHD0oEW9Tc/Ay2VXu4PxLwWZasV16nAU2ZdKbvve/+mcCP+rNLnHylrLas6tsnSjgnxHTD2RHANx4LDMHv/qDeu1PYXZ8AzUAhXVi4AHVk6ifCssyMMjiOBHOTAqfdoAc7E1m7h16ekEGxcHjM3GKoXATxSrVNWYkLuoA0GOE7ldP8R+PSY/CXg7akR/GLLG9bSzuJZSwjq9e31ryIBpYNQ+RYeGyrlOKkigL1uyQM9nvCQa4GiEbmgQNsk8eFcYoYM2zrrMQ0VvfC8ELe8e1MZYUZJBgguSA2UBw0wVSFfsqgQnvjSbk+/ylTjUNCnqo9aCqWs2RRUSEW+D3vTCL1or877A+yCM6/PWCTPgx/CeN3xSLxjn2CKivUQPLOLH9V3KRWLnwpkh8F7xG8pdarSe/eul8he8c0xOf8FF3Y3XxW62z/0isVuQykQdbfyVMXArEIfaa1OK+BqTkfEpifU/tHOdkxTyruPyFuSxRzRzU0/vnQgFMOWzCLrg8MMFKGt9jvQNj0jUn+cUCXOdKgJohVyAzp7k1+koKD+705YjbIglskXfy5PoE/cugk0G+P1AnOQ+z70KjvNBF/Z/0nM6xJIFq
 vezfwq8G
 FYIKN3BAYMu7EGVQ1YjOroRsABsOF2l01j4uKyvbxAWNas0B+iB6FpdXZFMeraDafkSiC6HV/ZuU84kJFuq6qYhNGWJ2mmt5cVOE/crxzX1aS1qrCKoK3UgfYjIzR/jbbSBMtdgagV1p9/m2KemFN5SwdELwPBSd8it/AZya7C/+ohOee4IS+O1UGwKhztb/M9ftTvHOI9W0S7l+FRW6wuUHFa0Hf7O0rvJxskYNFZxE8IevRqBDkVWDENwbv1cpOqmHewT0cW/SIrPkK8yKfBG27e22ekLyol2qP/bGmbNsXJvnraPO77NyXYSIEYpeXRk+t7emwPPwGqfmslityyn9tQy24ElUrNr7EiZdmSDt6jZpnC9m2vCoezHPoR2skHQRiCg78YGbPPM+Pwxe9zu4BsCzgw+3VhUWk89CKjIzsBlMXbqGTcv4qtVwBCbOxb56hOiZ4HginFSaBsamqEhpwwCeBhMABVa516Sdcb69SaSnrpRolOrBngx0WY5yuFz+hf4eUew5R37mcmD3dlgRcNn5E6snu5z6jbEF2Gd8p6LRXhLEs5DZbcKxpx9lNxX0NjiuNw6j2KauryBpM/rRGWYTihiZ8MKIoiR8nY0mS4y92lKhZWffFaVC/BiffskpRdqWnniHtNHm0shZdD6Nn7BQ2Oz1C5nTJtt5iLt0uzH0BLdE6Y4gz8yxVFu3QJylWNrJvq97cHkDVPIcncMfitah1xNIqt5VH7PiKLLq1ffVd9IWAv2rYFA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michael,

kernel test robot noticed the following build errors:

[auto build test ERROR on linus/master]
[also build test ERROR on v7.4-rc7 next-20261215]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Michael-S-Tsirkin/hibernation-clear-PG_reported-before-saving-image/20261214-080404
base:   linus/master
patch link:    https://lore.kernel.org/r/e3cf069554b2e274599c8f89016e81ad4228b7af.1797253228.git.mst%40redhat.com
patch subject: [PATCH v2] hibernation: clear PG_reported before saving image
config: x86_64-kexec (https://download.01.org/0day-ci/archive/20261217/20261217040829.uiu4UWBL-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217040829.uiu4UWBL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261217040829.uiu4UWBL-lkp@intel.com/

All errors (new ones prefixed by >>):

>> kernel/power/snapshot.c:1280:4: error: call to undeclared function 'ClearPageReported'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    1280 |                         ClearPageReported(page);
         |                         ^
   kernel/power/snapshot.c:1280:4: note: did you mean '__ClearPageReported'?
   include/linux/page-flags.h:687:1: note: '__ClearPageReported' declared here
     687 | __PAGEFLAG(Reported, reported, PF_NO_COMPOUND)
         | ^
   include/linux/page-flags.h:481:2: note: expanded from macro '__PAGEFLAG'
     481 |         __CLEARPAGEFLAG(uname, lname, policy)
         |         ^
   include/linux/page-flags.h:460:29: note: expanded from macro '__CLEARPAGEFLAG'
     460 | static __always_inline void __ClearPage##uname(struct page *page)       \
         |                             ^
   <scratch space>:105:1: note: expanded from here
     105 | __ClearPageReported
         | ^
   1 error generated.


vim +/ClearPageReported +1280 kernel/power/snapshot.c

  1243	
  1244	static void mark_free_pages(struct zone *zone)
  1245	{
  1246		unsigned long pfn, max_zone_pfn, page_count = WD_PAGE_COUNT;
  1247		struct list_head *free_list;
  1248		unsigned long flags;
  1249		unsigned int order;
  1250		struct page *page;
  1251	
  1252		if (zone_is_empty(zone))
  1253			return;
  1254	
  1255		spin_lock_irqsave(&zone->lock, flags);
  1256	
  1257		max_zone_pfn = zone_end_pfn(zone);
  1258		for_each_valid_pfn(pfn, zone->zone_start_pfn, max_zone_pfn) {
  1259			page = pfn_to_page(pfn);
  1260	
  1261			if (!--page_count) {
  1262				touch_nmi_watchdog();
  1263				page_count = WD_PAGE_COUNT;
  1264			}
  1265	
  1266			if (page_zone(page) != zone)
  1267				continue;
  1268	
  1269			if (!swsusp_page_is_forbidden(page))
  1270				swsusp_unset_page_free(page);
  1271		}
  1272	
  1273		for_each_free_list(free_list, zone, order) {
  1274			list_for_each_entry(page, free_list, buddy_list) {
  1275				unsigned long i;
  1276	
  1277				/*
  1278				 * Free page contents are not preserved across hibernation.
  1279				 */
> 1280				ClearPageReported(page);
  1281	
  1282				pfn = page_to_pfn(page);
  1283				for (i = 0; i < (1UL << order); i++) {
  1284					if (!--page_count) {
  1285						touch_nmi_watchdog();
  1286						page_count = WD_PAGE_COUNT;
  1287					}
  1288					swsusp_set_page_free(pfn_to_page(pfn + i));
  1289				}
  1290			}
  1291		}
  1292		spin_unlock_irqrestore(&zone->lock, flags);
  1293	}
  1294	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

