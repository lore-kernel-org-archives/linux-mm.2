Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CA64A606A687
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 09:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d1x0zwSY
Received: by kanga.kvack.org (Postfix)
	id 6FDBF6B00EF; Sat,  5 Dec 2026 04:56:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 687CB6B05B1; Sat,  5 Dec 2026 04:56:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 550276B05B2; Sat,  5 Dec 2026 04:56:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2C4236B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:56:08 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id A072A14030C
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 09:56:07 +0000 (UTC)
X-FDA: 85509473574.22.578F2B6
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	by imf02.hostedemail.com (Postfix) with ESMTP id 463448000F
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 09:56:04 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=d1x0zwSY;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf02.hostedemail.com: domain of lkp@intel.com designates 198.175.65.15 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796464565;
	b=cqZgvwiSCDljrYIqd8LP5f372a4gcOYn5e4ah7dus4e1VwY1HpnjvHiCRF3K3ii3i0CRSO
	XlGFwLiFTKWrSduCp2wgiCF3gEoWG6B8C31ftHeildRMuxi6vmn5JvTJIo40YX2s6Z6ah1
	X5pOarcocYYB+YXMKByQ8HWtDhwmSnM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796464565;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PH8bpDggyEknBgGRz2adLj5LoCj1i+ouQ24yPIzA5QQ=;
	b=NR6zCv+FpSLxzNq6+o3NKEo/mr3lra6nmtM88m8x/38P0pUit780BdEh/u8qqEXTR+jkGQ
	rlzMcbu5xO/qIVD5rRhhGx/a+Uwtm0VD/CD7vMQQqlngXqH/wrBzA8uPR0PtpD6WJ7vJr2
	E0lMeGYN2Akol8i7VM0OL6ahccHrXI8=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=d1x0zwSY;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf02.hostedemail.com: domain of lkp@intel.com designates 198.175.65.15 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464565; x=1828000565;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=PH8bpDggyEknBgGRz2adLj5LoCj1i+ouQ24yPIzA5QQ=;
  b=d1x0zwSY5YcyJCTu9b6f+NjvANEX8CRBgtu662GrHy5jA2rX8tnRQ6aw
   PnSv09qwRMNYpm25FEFHptrtXyGfIdudMF/vZ9V1rSFgEe4wS9ce9uX28
   6cyOLU2SNURlT0ymwfWrb4muALhX0gQfCkJbhHH+iJqivf1Q7hwv2SD0w
   g6tL7T7sQfbAMEPLsjqnBx4E+W6K3aD6SIQVm5TBvVEdxSM/E83INNbVw
   Nr/ZicYMOtQysdN8kBm/SxPJ1Gxgqmh8jvzETR+U5VDJLPsgdI/cKbkdc
   +de65CWY5h6jWaLNfMLOEhevwsFDNF8TXzwUmZSH5P8PNvlJMvqROcWiI
   Q==;
X-CSE-ConnectionGUID: Of/QYmXISYqHT8KmZ1j82w==
X-CSE-MsgGUID: 94hYKn8vRQ2Vm8KM0+r+Gw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5442103"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5442103"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:03 -0800
X-CSE-ConnectionGUID: wYLqiLofQaeqK4Q7GaGQtA==
X-CSE-MsgGUID: Rc1QwysWQ6SmTNs86+u1hg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14292169"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUm-00000001m1d-3dlp;
	Sat, 05 Dec 2026 09:55:56 +0000
Date: Sat, 5 Dec 2026 17:55:05 +0800
From: kernel test robot <lkp@intel.com>
To: Muchun Song <songmuchun@bytedance.com>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: oe-kbuild-all@lists.linux.dev,
	Linux Memory Management List <linux-mm@kvack.org>,
	Muchun Song <muchun.song@linux.dev>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Miaohe Lin <linmiaohe@huawei.com>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>
Subject: Re: [PATCH 1/2] mm/vmemmap-optimization: track optimization state in
 shared vmemmap pages
Message-ID: <20261204225656.P5q9BSDl-lkp@intel.com>
References: <20261204065009.1392156-2-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204065009.1392156-2-songmuchun@bytedance.com>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 7h3cg7zdzuknybud1a3ofr87fjimtwh6
X-Rspamd-Queue-Id: 463448000F
X-HE-Tag: 1796464564-880556
X-HE-Meta: U2FsdGVkX1/Eac43GYah0+QbOpRSOxmBgbYufciVsw+HylrzG09ZMpeBIagC42GfCY2Knan3izqR4hX3qyHMA5wy1eiZ7M8x1XnsMePpCF4rQvd/J1kWC9nVE3tZpV2b20bXp1xgjwT+/kdcRndnb7utsuxvyh4ouSYQbErf9zqEbg/sP7KjoTwmBz1N1SpucjaLjojTtCWPttBtxM1a4n1BHlPrQnlDDm/gnfi68b3COkCmw5IGjHn3lwg69OJ1367eCDw+K0/DIRINU3AL3HMqEloOZHv/Oe80NxVUFG5cepgaLiO0n2IBO04ITmvk6zyZHFt1pnlFDFozcs8NmR/3VlRxcbQrOjQEM87gLHEMli5bXNtLSQb+FhN1Kb+lU+geaI7BFJvN9mk5QRo3criVSOylQ3Pb74tS0h/Fyqan86IAZuPIAMbGQBtCZLR4HrUf8CpVDQhirSLkiI5r1J6Ef3sDYpPnx2VXG0+tyT1GyON0GDSuht1hEJcbGkO7yH98bxJYf4lF38JrMDcdbqSRc0yKt3/bkVrUCOAdWuQZPbNR6HITircRzo9wRblkVxjEfnj80hAEE8FPi0q/9DAHa4rRfcKmwWZ/0GhSSjxE5IhCkRCU0HYNVVO+3atV0PGUKK7jRWo0Om4g/+tENmr7+1K0c6IBQAQyqbAopZ/JnOVwg9Av8EbcJikowjayPCf1ELOh+1eNm8kdyJfyvvw2XmCWpom0l7QR5cBB8CWhQbTDud7saySv7ESUUFbOYMNiRYkEyGpTkTOyUmdz8hVrOYVwJz0IEvhibIQZAhwlmrESYygpeVCTFAtcAgaVktZPjjL19r/O7BPO2ukql5WiN33oLipbuZTg5qdtAIB/wNJ8ybtoKaa4z4dScFvATUDoY7u0LCY0rKQvEJjy6Sro4Vo9i1VDWb8HKVN0AFuTndwxD0QDqfvPkQ9cC42FvGKdGtZ1EquiAQped1r
 7Sgsly5E
 kIfdBXQdDnt04FYS0EgAK3hfMQe9V+klCCqqiqFMKsFV2HVJcQOOM0jtFLYpqmDNa6at015ChYMhk7g4MI+OkVVURuY84oPus1UBhQ9jR4eeR3qD2CzWcri6zh5+O4b8rAONvutm9B662EE+nPrAwLMKW5Qnj6q3WLtw5SfZ2r8lzVcRVBu8nXjJOcNd/V4lM7EBkmmS6x1kwlfacK3gVql0JtvrZmC/7v01vhjoaw6dM5R2W0llF/ZlnasJxHpXPXkDtBqOhvIdf2t1xGB7RhTshaM2kQ4CRDN8TNPHV4TaZ4wdugjkEhQ6lTzQC8bQaTlnn29LJveHwBp1VK1VJDyqUo8xOPOkIRx9yJ2NGuyaHNmT9QBwGOa+WYSboE/MIVwVT/OCkyK2op4+g1xPhpf3Td9k5hkzG9qG/3DmPpRM5fHiS/APPf47fAy+sICFyNZxn0jZLykEQoNwLYSxeYUQ/NtUxqM/hU6xcb6YTJpphalUV2asjbQJGH/8VomIRDfL9GhFyvCsRl6XKCs0OcdGmBebEP0380/uw55kybiXuF1uldFxeY22dh/SopFgaz4AlQ440RU+D33UXS5I5wYDWS4shVz7wlk3Bvt4JVR8h6IX4DGfF6kJePjevYlh3l3gpuJbLE6x/lcg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Muchun,

kernel test robot noticed the following build errors:

[auto build test ERROR on 1a7610248a3802e38124ce66b07eef12277be9a0]

url:    https://github.com/intel-lab-lkp/linux/commits/Muchun-Song/mm-vmemmap-optimization-track-optimization-state-in-shared-vmemmap-pages/20261204-145008
base:   1a7610248a3802e38124ce66b07eef12277be9a0
patch link:    https://lore.kernel.org/r/20261204065009.1392156-2-songmuchun%40bytedance.com
patch subject: [PATCH 1/2] mm/vmemmap-optimization: track optimization state in shared vmemmap pages
config: loongarch-randconfig-1001-20261204 (https://download.01.org/0day-ci/archive/20261204/20261204225656.P5q9BSDl-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 13.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204225656.P5q9BSDl-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204225656.P5q9BSDl-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/loongarch/include/asm/pgtable.h:75,
                    from include/linux/pgtable.h:6,
                    from include/linux/mm.h:31,
                    from arch/loongarch/kernel/asm-offsets.c:11:
   include/linux/vmemmap-optimization.h: In function 'folio_vmemmap_optimized':
>> include/linux/vmemmap-optimization.h:123:40: error: implicit declaration of function 'folio_order'; did you mean 'folio_try_get'? [-Werror=implicit-function-declaration]
     123 |         if (!vmemmap_optimizable_order(folio_order(folio)))
         |                                        ^~~~~~~~~~~
         |                                        folio_try_get
   include/linux/mm.h: At top level:
>> include/linux/mm.h:1950:28: error: conflicting types for 'folio_order'; have 'unsigned int(const struct folio *)'
    1950 | static inline unsigned int folio_order(const struct folio *folio)
         |                            ^~~~~~~~~~~
   include/linux/vmemmap-optimization.h:123:40: note: previous implicit declaration of 'folio_order' with type 'int()'
     123 |         if (!vmemmap_optimizable_order(folio_order(folio)))
         |                                        ^~~~~~~~~~~
   cc1: some warnings being treated as errors
   make[3]: *** [scripts/Makefile.build:185: arch/loongarch/kernel/asm-offsets.s] Error 1 shuffle=15396140
   make[3]: Target 'prepare' not remade because of errors.
   make[2]: *** [Makefile:1417: prepare0] Error 2 shuffle=15396140
   make[2]: Target 'prepare' not remade because of errors.
   make[1]: *** [Makefile:248: __sub-make] Error 2 shuffle=15396140
   make[1]: Target 'prepare' not remade because of errors.
   make: *** [Makefile:248: __sub-make] Error 2 shuffle=15396140
   make: Target 'prepare' not remade because of errors.


vim +123 include/linux/vmemmap-optimization.h

   118	
   119	static inline bool folio_vmemmap_optimized(const struct folio *folio)
   120	{
   121		const struct page *page = folio_page(folio, VMEMMAP_OPTIMIZATION_NR_STRUCT_PAGES);
   122	
 > 123		if (!vmemmap_optimizable_order(folio_order(folio)))

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

