Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CEC98606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 23:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EpMT5d2P
Received: by kanga.kvack.org (Postfix)
	id 77C0F6B00EF; Sat, 12 Dec 2026 18:22:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 72B256B05B1; Sat, 12 Dec 2026 18:22:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6418F6B05B2; Sat, 12 Dec 2026 18:22:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EA5CE6B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 18:22:17 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id DD6DF80DAA
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 23:22:15 +0000 (UTC)
X-FDA: 85536906630.08.4B4E12C
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	by imf26.hostedemail.com (Postfix) with ESMTP id 96702140003
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 23:22:12 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=EpMT5d2P;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf26.hostedemail.com: domain of lkp@intel.com designates 192.198.163.17 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797117734;
	b=2qoNQkSxJcbomu25H70O/iqe91KveMqnXtEFy5HnkPf1HFr/NVBfvgOz9C8fT5kWigXm1V
	+wK4PPgTv2LE1/H5vWY+zF2mfCNAEqgkbrK3gZJAzsHN8Mm4tGdkdj6gOguuZ5ixR4KTpW
	ex1AAGP8jaORNPqMd6bSyibeTl2YreI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797117734;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=pxB+2XNrXvKqeWw9YVRPFEyiZLrpdGHk1/HpVx3+oFM=;
	b=3LSR+wXqOde3Yv3lYbX3YK0NCOGidj6FycHgNRsvrsBTrH0tMohlwZb7pUOQWB22KlrXUG
	d6WzXdlF5ILRTXv9IKksfiE2aK5pkkpCYfvdddYkwR4cSMStkV4Mh9M7fCWzZOdUl3hrv0
	u3zGHSfgD8aj9IEsmsMfFCFaEp5r1uk=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=EpMT5d2P;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf26.hostedemail.com: domain of lkp@intel.com designates 192.198.163.17 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797117733; x=1828653733;
  h=date:from:to:cc:subject:message-id;
  bh=pxB+2XNrXvKqeWw9YVRPFEyiZLrpdGHk1/HpVx3+oFM=;
  b=EpMT5d2Pa1zl+eCNC3yUhU4Mcg6tWuF/EmtmVWR0nr7jrTI2e6fis2Rr
   ELmXwQ/0KveRiVOsRv4bCOVrX3UPas1mXqbvZihmnZ26vJ+Pmdky66s9I
   TrBDZLUJbOvpt7YJHZTj3rUG9KA/6xmfi8z6q+HgzIUUM+zJvHi8w0v+g
   QRrHvVkdIvWj7C9svkkyexKPJY7TdDVcTiWZvVSt+uwGHyEoJEM9YJp4i
   3E/JArqG5LcI8DIXpj9Wt1G0LEeol5i4jlj88NJVZ83T9AqfruMDocHN6
   nVt6gA7fLKysfISfr8DkEY8XyHHosrnIgssr+4mTH3kztsgNQ7h0aEVDS
   Q==;
X-CSE-ConnectionGUID: arKOL/wETF+XV7l3rVHdKg==
X-CSE-MsgGUID: s+nJBpr5SXOguxG6upAoSQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6187733"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6187733"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 15:22:11 -0800
X-CSE-ConnectionGUID: tHesbKDgR5eXB+vfk88hsQ==
X-CSE-MsgGUID: y9oDxJnGQFW+ADAZJOlphw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16423876"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 12 Dec 2026 15:22:09 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcWPm-000000002Gd-2BNy;
	Sat, 12 Dec 2026 23:22:06 +0000
Date: Sun, 13 Dec 2026 00:21:32 +0100
From: kernel test robot <lkp@intel.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org,
 "Liam R. Howlett (Google)" <liam@infradead.org>
Subject: [akpm-mm:mm-unstable 20/170] include/linux/mm.h:1047:2:
 error: too few arguments provided to function-like macro invocation
Message-ID: <20261213001713.BWsSofH1-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 96702140003
X-Stat-Signature: mzhzowjqz9nafq6711c76chkxj9zqwhg
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797117732-276329
X-HE-Meta: U2FsdGVkX18FEepKWrQszX8xQ0Dx2YP244dkmzqNgASqW6y7bU9ve+pcrayKyuJ3hgqDKWLesXgVMY45df9mWa3mYBUUnvDi2ptZrthjuUOu7hO1R988epbp/C6UTYszgMVI5PXuCppuQHS/DLCaiAAW9zne8FJGEr70o8G6jExTNBR4/hedoauWmABFl6u/Wl4PHwCt7cS/cIP8tQWB2AvIAaoNvGM+ndORcolpuBbSZkIyQsmqTNqpibmf7JAthS4Bti64/6IUsmqdY1VbFAZqVasSbvB7/7RbfMWUUtk0uNt+4FeNFYYWbY8v0gynKv2R9LV1gn0xzoeww1WfPcZQqXGanimOrG5wR08Qf66IhKe0ft/PaF6sNa0Fw0kpyjxHqM1NqoWKZs5FIJp6P7VBeMke5kXDDd/f64/uygIb8i9lges4rc79zIcfzT3Eb0hl/0tbvC4vxOpRDC8LnKCAanFTn69NBCKIy4VrevTffIsH4WWtYuB48d7045qGtlM6alR843pLv3IB30YCzXwwDHGIgANqIpDO9zxCCCqzFeFKw6lGI/dzQk08TtC8U7u8V2gaYbIMRn5SlpC2sAseRtFQHcu0NbbsKWOrt2ZuWIAnJrroZj+Ho+JzUjxHJ2iiTgAfu2p/xh8tqgqZnXQDak2KWwJb12mACF4/s9eve0MDeK2hIvpP26R8wcMVPwH15Q41fcBJt0mLUlnVGKU9Em0fxPLde+3VuaenM+VcVjygyU9xnrQhOhAQZ92fwQfUP9p2dKPUq5GvuU2VIx9oUM4rutqtNY1dpKLcpEe1DhRQxILb3XFXni0Sv3MlB2HbsFj6QehTMHCgmX7PyKlXTTzzohgneopvL6HUhRDAh4dQIxUH+dkrn++t2U8N5i9FRMCLthiLT5SAfsHuMHF6YMIe61ETbgpucasqJi5N1clZEv+9RoQluo1RYnUYtYnbfvX+Z3AQwHBCtdy
 3cPlXOxI
 G5dyx+0yNXYJsM+IHNBNj0S4nXjNqJb7LlK0wJxyl82ep8+T70HxyeDPlTchpR4+2nOy2fTKSgHBNfzSkrxBa2KVkLSInOeXkCSpZDQiAMfJkX1t8AF7O3tIRIT+noUb3VdRzzNb9KAR/ahNfsdt5Byqyn73DGJDspMNOf22QYdHMQ/BMKTYJ789DDa3CTJp1xJeOeIGZCy9OEZSaP+Ctfm2K+dPUZy6KjRVT0JIfxXoraBU0IvFzjZGv5yfh/9+aivXwnT3UmKSI+RBaoBTTQBSgapxqi6MsLKnqDyLTK8uWuq9p6iyPQKJT1ql+R4S+iOIWoIJ7u7jGJjY2kDm9Z+ncFdcTnPxxemv2x/jJTRR3wUWVlH9JwguqaRhYscZWk47du55dH15OtgeHkZtlrzCo4cJKDcd4j9UyhaXjQLbTWvdNyCiT83o57pDr3xykMThuzv7r4/sOOxRwuv4aLwoN44UC6hNfUztRIDAUHDNkLUXHgra86Dx0CGkRcNu9KCdW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-unstable
head:   9598e09f9bf4e5985ec8d079b505fb1de7b47ef0
commit: 0337db80fce487a8bfc2bc5fec807995ba3efbda [20/170] mm/vma: fix mk_vma_flags() failing to constant-fold
config: mips-randconfig-r2309-20261212 (https://download.01.org/0day-ci/archive/20261213/20261213001713.BWsSofH1-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213001713.BWsSofH1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261213001713.BWsSofH1-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/mips/txx9/generic/setup.c:39:
   In file included from arch/mips/include/asm/txx9/pci.h:9:
   In file included from include/linux/pci.h:2308:
   In file included from arch/mips/include/asm/pci.h:9:
>> include/linux/mm.h:1047:2: error: too few arguments provided to function-like macro invocation
    1047 |         unrolled_full
         |         ^
   include/linux/unroll.h:48:2: note: expanded from macro 'unrolled_full'
      48 |         __pick_unrolled(clang loop unroll(full), GCC unroll 65534)
         |         ^
   include/linux/unroll.h:13:32: note: expanded from macro '__pick_unrolled'
      13 | #define __pick_unrolled(x, y)           _Pragma(#x)
         |                                         ^
   <scratch space>:91:24: note: expanded from here
      91 |  clang loop unroll(full)
         |                        ^
   arch/mips/include/asm/unroll.h:16:9: note: macro 'unroll' defined here
      16 | #define unroll(times, fn, ...) do {                             \
         |         ^
   In file included from arch/mips/txx9/generic/setup.c:39:
   In file included from arch/mips/include/asm/txx9/pci.h:9:
   In file included from include/linux/pci.h:2308:
   In file included from arch/mips/include/asm/pci.h:9:
>> include/linux/mm.h:1047:2: error: expected '('
    1047 |         unrolled_full
         |         ^
   include/linux/unroll.h:48:2: note: expanded from macro 'unrolled_full'
      48 |         __pick_unrolled(clang loop unroll(full), GCC unroll 65534)
         |         ^
   include/linux/unroll.h:13:32: note: expanded from macro '__pick_unrolled'
      13 | #define __pick_unrolled(x, y)           _Pragma(#x)
         |                                         ^
   <scratch space>:91:25: note: expanded from here
      91 |  clang loop unroll(full)
         |                         ^
   arch/mips/txx9/generic/setup.c:418:21: warning: cast from 'void (*)(void) __attribute__((noreturn))' to 'void (*)(char *)' converts to incompatible function type [-Wcast-function-type-strict]
     418 |         _machine_restart = (void (*)(char *))txx9_machine_halt;
         |                            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   1 warning and 2 errors generated.


vim +1047 include/linux/mm.h

  1040	
  1041	static __always_inline vma_flags_t __mk_vma_flags(vma_flags_t flags,
  1042			size_t count, const vma_flag_t *bits)
  1043	{
  1044		int i;
  1045	
  1046		/* Unroll so the compiler can constant-fold. */
> 1047		unrolled_full
  1048		for (i = 0; i < count; i++)
  1049			vma_flags_set_flag(&flags, bits[i]);
  1050		return flags;
  1051	}
  1052	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

