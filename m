Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 18C7D606A684
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 05:30:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UyNFkuM2
Received: by kanga.kvack.org (Postfix)
	id EE78B6B00EF; Fri,  4 Dec 2026 00:30:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E97CD6B05B1; Fri,  4 Dec 2026 00:30:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DADD06B05B2; Fri,  4 Dec 2026 00:30:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 56B6A6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 00:30:00 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id BE8AD1A027C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:29:57 +0000 (UTC)
X-FDA: 85505174034.05.4CF2945
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	by imf31.hostedemail.com (Postfix) with ESMTP id EAC7A20002
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:29:54 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=UyNFkuM2;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf31.hostedemail.com: domain of lkp@intel.com designates 198.175.65.9 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796362195;
	b=tSvyu4CWqPSxZ8dR7J4eTLnLIjxAMqz5CqcWfYiM4xAQCKHaV9VK3TWshCnyISJIGY7y0e
	+FDEAZsLswe0D9VMG5lJhhY7SphxenyCIcfL8xV0lK5bcSNOulEWm5I0feLNaiQqMmwfH+
	/EAve+VYRbDsgrLav4un8i0Q8aQ8VIY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796362195;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=z+UCgN0RF0+gDV6x0EJ97GpFSFpn6TMNsLO4GilFymQ=;
	b=U/PgqaOd521cYCT+Xy5tT5EfX52XBcF+pZtuPNcZomJbGFzlzbkRcjolcCPeaGC6fbDZox
	14z7aVYkspYVrlENVy7LJLdJ+qSrAnp7E49cAUBuomQbJQA4KGJ9viHy/2Y/pFzIwyvJuU
	wvTqNeXEamCJm0BWLIIBEdKNpxivwBQ=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=UyNFkuM2;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf31.hostedemail.com: domain of lkp@intel.com designates 198.175.65.9 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796362195; x=1827898195;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=z+UCgN0RF0+gDV6x0EJ97GpFSFpn6TMNsLO4GilFymQ=;
  b=UyNFkuM2anU6w0DVX0ffcAXWHBVXqCnKZolC+WTLsYkr1hQ28HF8NY3k
   jGuweHwoWxJQehbVlwaW1SLs5lcXGrliKBAidRptcszYctrDdp+GelDB0
   7gj4FbywDTgSGGiXemF5pi4DKo1L3A3aRLNqMZbBIEmY1p3ISZI6A3oFN
   1CxWy2O+eDwBp6e17ZR2voa7NnJNualVu/HzV7Qt3zQ0gaPgRbJGH/HGl
   JWnjHBSLXh487789VoFiS3iCUM3pRSUOIzcSV4HTVT6ZOoA+pYdLFssHP
   6lmAWrQCm+eXDMwduWY3izzgxIY/iu0Hr0YbNmsfuZyd+2/4rRRTeqkkN
   Q==;
X-CSE-ConnectionGUID: urMmn+/JR7qb1I8GccjNiA==
X-CSE-MsgGUID: BUZUNA5qQcmtd2sKS188yA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5251827"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5251827"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 21:29:54 -0800
X-CSE-ConnectionGUID: 3ynCCABRS7O+APZ/bUp3dg==
X-CSE-MsgGUID: 8NaV/UrrQOG6d8P7JqvTWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14491697"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa001.fm.intel.com with ESMTP; 03 Dec 2026 21:29:50 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZLrd-00000001jGi-2xaD;
	Fri, 04 Dec 2026 05:29:45 +0000
Date: Fri, 4 Dec 2026 13:29:35 +0800
From: kernel test robot <lkp@intel.com>
To: Yeoreum Yun <yeoreum.yun@arm.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
	linux-mm@kvack.org, Jan Kara <jack@suse.cz>,
	Josef Bacik <josef@toxicpanda.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>
Cc: oe-kbuild-all@lists.linux.dev, David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Linux Memory Management List <linux-mm@kvack.org>,
	Harrison Crosse <harrison@crosse.dev>,
	Yeoreum Yun <yeoreum.yun@arm.com>
Subject: Re: [PATCH 1/3] mm: gup: handle fault retries in __mm_populate()
Message-ID: <20261204131830.EGGhjNXO-lkp@intel.com>
References: <20261203-infinite_mm_populate-v1-1-da5f1bccb3a2@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-infinite_mm_populate-v1-1-da5f1bccb3a2@arm.com>
X-Rspamd-Queue-Id: EAC7A20002
X-Stat-Signature: 7cezbzgwr4j1j7msxqmy8qk58ne5i7c5
X-Rspam-User:
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796362194-792668
X-HE-Meta: U2FsdGVkX19QbgwvKtxq5oHP+SYiiY8OmzCINRYCqBirLTMku7bL1QWEoEzoEVnnxR9Dx3qi3pBTSiyGy8qzfM24EjxrwfIntMu2mdH/QfGkqP/cXZyr/q/Upxr3MvFLvxgz4sPNRAxkHQq3+L+2HfK+NYXKri+LF0m3hgowIaSdkFiPnsoVjNwNiEFMqmHMz+6WW/g7k+UAx5Aj6U8JhWMJWbvvJew1KLHVJ8Ud9+TXi66LyIfaa/dQhoxFEFF/S6AZsSpdMwMBpkZAXA5CaVTiYh27asarl3DsL8j5PmAEQJxg7j3opOJG4yTr8F9G/o2H9t2oK868Ic+CA7l7wbywki4D8drKjK6Il3H4T+g4pYMikjxUgGTAaoqEhXkw3muX64UNZEHYfSlsM3ldtmSMEASee3bMXqScJ1QK7mZ3bYUcbrk6/SpBZqV+82EYPdlf7T8ZNc68boH/F9FqkbTfUnIvQ+O7LlJM7IDZi9zuwaelU/Y4Wj309jO97XGG2f8i2Y+BYRXX0v9k8zZ/iEkxzraUVWpKK4N5yvXODBTxHVmqres3qFg9rtPbvkgpwxBj6m+5JaoNjI6vElPz3uOSr5rmfGdV+pdW9smNYOu6azyVpz4+MRhqvpPqkLRElpJ/amJsjBPicZE8Oan1a5UjGuUYgiK3lD/lMWEMS1cu021sBiV4EPaei7pchExQ88MNjSjOgqSJhEsfkIYg2ihC+V8d003NkbyOasaD8NTeHzT4MCk8smk026mQkGr2+z9cOh8Opth5juIzTrugaRlj8gVsP32hfNUYJn6vvpUBB8Zpk45DzmsmxDJJr4eiqDhurHXu2fdwJwOAJvpN1FrEsiH0Pf8dDmgbNUQJS+UCfiBkCJ9gH7v0TooGSfkD4AZ3b1zoKqjb4B0lZglZcCGSyd6plRJ/1O96POATDlKHqVzEuqrOuij52B+6qbcWRyrnUs4AnKJPsjqPb86
 uMn2hkPC
 GZA23IMS/K7psuoyxmciohytc3pIYbJwWdzqAxW4VPp4c1Lc+On9yIFmBwdgw6tFU29aFGk3syTQqmGuWuqSBQ3ftEUh0Dyqq2bHved9+aFc2i1P8WrY8x8IXUxwyTCm498aviF1dXBjk9YrvmOJ4kIajdU9zK61JxShYDlouTccr6dNgaA+m8Vwb/KCgyxDIFJRWwvVhgN9YDmFQE7NKVkuef/WAGYJuXjxjmcwElpEBuz59WI7fZU43ThNJ/TbiAvNXWcNB/jZcT/tyYFUdZb+ng+l5aXY0thicXamIB3uAqNTYQEBMbp/06NsYoA/xkjCzAAO/kbEvIXECucGVBjmSQUtWNelmkwyZyOxWY8OfLIuPEy08avRZ1I5OzXBY60/bJYbLKT9HC298sOU0qV4tdqDGvAUobzp45as4TgQ991B/5oZFgyTLaizFEHRZ5qs6z2WZ7glo5ov2fjPqTxfH8dICmzkPfhPjrrhVW9M0KwB+ocbbC/VcZdv5Z/KV4tl/9cjXgLtJon+lK6R8EcbQTP3vTI3MGC6ocdL4jXCWK6GE4hcBTDKGl64RCrVPMC7wip3jq47IHFfPswGP4ijUSjawdXw+CSIPuhJmGGbzRhaiS0XED4dkMnURVCBBV3HbtLcrj0QUgy+FiYYOy5Of3R9xkm59pM2bxJmYUlRtK42W3bb8CTZhu1yJ5knni73U
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yeoreum,

kernel test robot noticed the following build warnings:

[auto build test WARNING on c03465593e556e594b4efb1f6cb26565f11dc8b8]

url:    https://github.com/intel-lab-lkp/linux/commits/Yeoreum-Yun/mm-gup-handle-fault-retries-in-__mm_populate/20261203-151717
base:   c03465593e556e594b4efb1f6cb26565f11dc8b8
patch link:    https://lore.kernel.org/r/20261203-infinite_mm_populate-v1-1-da5f1bccb3a2%40arm.com
patch subject: [PATCH 1/3] mm: gup: handle fault retries in __mm_populate()
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261204/20261204131830.EGGhjNXO-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204131830.EGGhjNXO-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204131830.EGGhjNXO-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: mm/gup.c:1909 function parameter 'retry' not described in '__populate_vma_page_range'
>> Warning: mm/gup.c:1909 function parameter 'retry' not described in '__populate_vma_page_range'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

