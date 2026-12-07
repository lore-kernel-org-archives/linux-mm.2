Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0ADFD606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:40:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jcur7bRd
Received: by kanga.kvack.org (Postfix)
	id 0ADC86B05EA; Mon,  7 Dec 2026 10:40:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0607C6B05EB; Mon,  7 Dec 2026 10:40:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E91F16B05F2; Mon,  7 Dec 2026 10:39:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AC3ED6B05EA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:39:59 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B551E1403D3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:39:54 +0000 (UTC)
X-FDA: 85517597508.22.9CF0F8B
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	by imf03.hostedemail.com (Postfix) with ESMTP id 6A63020017
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:39:51 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=jcur7bRd;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf03.hostedemail.com: domain of lkp@intel.com designates 192.198.163.18 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796657992;
	b=DRG0dk7qO+Uyu2bw59lLeSpdO1CfEmxxHCBeueGBoQnMcv+pSwiO416EDiG+p63lXMh2cE
	UMRUVlGs9qE2sqmACTSaWINTyT5IPXAg/U+YgizoWqfNhm1fQOFzBpVMiqXniYkGhdmDwB
	QbjYzz2m0Z3CY4qA/pzyDDjGnSVqW54=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796657992;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/ungpw197PV0WRGxuYy+qecqQ8XXb3qdA9IIu5GbPB4=;
	b=lQPBw/G4agQ/d1gp6HWkULC6ISOjcC0i4wEAFVuz1Ft/ehxzfiPcdgpIUzzOfflVd9Q7/L
	6DWOmn8l28iLQioU5fZtfPmdMF0DBG75JkotWBSwcmxSMdLuHESXdt8FhFD4T/qZJa3BlG
	Qev4ViE0gI9aIWiptOvPJ5eO+WMqE9A=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=jcur7bRd;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf03.hostedemail.com: domain of lkp@intel.com designates 192.198.163.18 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796657992; x=1828193992;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=/ungpw197PV0WRGxuYy+qecqQ8XXb3qdA9IIu5GbPB4=;
  b=jcur7bRdhWo/hJmMQs1N5SWxNEXV1G+Spu9XaUjhW7mFGtaEcTOCfLNw
   6qY8SJwdfeutfCfoVuWzonmE4Pt3Rj/N76J6TVCD9MPGmSrGQLTmDOPbZ
   veqlAF2KPYYaBlJDBC+3yAuHwqfC2zo1zeoyze/m6NAZNO1AdwoyDzaFc
   ojTX+S5cbnhefrme100nBck2XZk4RkdClD57lVNA16G6cWiscF0Y2G+s5
   5eRO+hH8z8S2nAhORrCreFiZ8V5Xkp4dO+k2EKiE857+xp1m5h84Vnntp
   9aZE5LTtJ6vOMTKsc0eI2ATkQ7ZNaKiYy5owfCV4Vch+75aAogG2K3PxL
   w==;
X-CSE-ConnectionGUID: xLIxya74QoKclNm4Va9xkw==
X-CSE-MsgGUID: sMPiT2x9TMSOAXOIHDmaKA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5576623"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5576623"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:39:50 -0800
X-CSE-ConnectionGUID: JD+vCHAHRsetfsWGDv06NQ==
X-CSE-MsgGUID: 4ZaOJOvZQx2y4kO6FeM0vA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14587138"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa003.jf.intel.com with ESMTP; 07 Dec 2026 07:39:43 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaaoV-00000001puc-1Ft9;
	Mon, 07 Dec 2026 15:39:39 +0000
Date: Mon, 7 Dec 2026 23:39:37 +0800
From: kernel test robot <lkp@intel.com>
To: Nam Cao <namcao@linutronix.de>, Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Linux Memory Management List <linux-mm@kvack.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Balbir Singh <balbirs@nvidia.com>,
	Justinien Bouron <jbouron@amazon.com>,
	Nam Cao <namcao@linutronix.de>, Peter Xu <peterx@redhat.com>
Subject: Re: [PATCH 1/2] mm: Generalize PERF_COUNT_SW_PAGE_FAULTS
Message-ID: <20261207232920.VE8AQ6qm-lkp@intel.com>
References: <0d47a1d6d9954299803b3a2f2a60cd4cbc0c94d2.1796634200.git.namcao@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0d47a1d6d9954299803b3a2f2a60cd4cbc0c94d2.1796634200.git.namcao@linutronix.de>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: sjqs53fp4q8f4mp6zbcyyipkoo55zeaf
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6A63020017
X-HE-Tag: 1796657991-474343
X-HE-Meta: U2FsdGVkX1/dtbEv6VvIdNAGR5rr6flRdUf0W8WJn90IDA6y0xiial7J1etjqooy53ST7wbftPrroYm1Qw8vkmDJR5ApecxNUoptHCkipN6S30kWVTTTRMCM6mkQLELeYLVIapbnsIBIdVii+SbaLjALhDI50INX7+se9+tCvqcfKhtn1LZKkg2vBEfkQnGybwzCQEHAJvet3ZQYBXF98tm/CWq3AAH4VmYs14sao2Mgg4yUEXgPhDtqimQ5E0/PYaGZ15iKR39lhwJa2yicBVnTR9zIVH1/nb0x+sy8e8pEhNkLXvxriugrQKimsUvboRMuoR1521hUkfbpnae+UXnlwtmdFCWbzShNxVAI2R5j1kmEaFUFVpnJwMEQWFgGP3v9b22Y5eKrOIuVwV7n5aTy0T23lbSU0eM54FMqt/LB24OBme0BHDHALzZN4WfJy8cPjSHlIglF/n+Xm6jLVKqjTX1rbreigeWfYaykn6QbRdoVeg9x+FDOdev8Ku7OH3qsL1+z9KLHNJE/RQOofa+En8kObLO68xv7c2q/2LL9MzNDQevooexxLMm65LREBnse5gREsJPH7nvJ2vHsnfKgaU1btfxmv6taaj1B542efhzZxSc3fu8GVheQYE6SoEcwMEBuHSiYXKvmc92HMi1VwhKK00Qtejd8GBLXtfR12egNRfDbtsXztTsGW1hWqNtUdGJBmVG/34tYybQ10Kpve+wupJmL+BKwspXS5DCKXPdLx7E46R5dfi7nHwihDb3PGgI1lnH1X//oggiDPUlBlHbDqtY/S6QCV6zcodXevl3LCTreb6kALSXC92iyx0+RQPrhB29D6v0jgPPdM4kyjkjMfSRsaNVsTe61wRvFU6J8XZYmD1Q6+DYwsVCpV3JXkaSs2PXtf2Rda3bMoUZmcu8jgMKeoZ/0KnKMNiDzxvYSOIxFw81uD5uH4dcpTnWZK2W/+AxDA9gIiHA
 kEQlg/gs
 UvX3nZzrusbMCSf0DQM+5n9yQ/vCPFBdnaeRzUk3sinxT4tBrB3v5Uj+xlowHngLN6qpVOxPnQJluy4Hd51BLm1xBMxtgMUn0EdxC8oISOSWeApBpEYoGzUlp6RpWxxW7bjFPY5PLNciqfb5tMKnBmLulI4XQ2YI1QSUD1jAeBo1JLlXJQmzUjHjcGsMa4nV7S3h90jydS8xjsuCnHvgmECMhGZgfk9Fw4z2sLa2lFr0GqkEsnR6PnQEUbCIZ73PKMXCcvGDzXC0bXJjVw/sf5fE46OE8W8Qyc6U0NNuK8JdWm1+4VW3Ozz6YJkpXmkkA++hsSXzkQI2h9mIDzJm6zISBc67WdJfk7buPPRfTy13SZhejBPjnRlBuxcj4ga9qs5u7ASiwKMs90LGQdKlMAnr1qTz9R2L+1tFxjYHd3GeOfE7r9aAFYajq0StIerIgZTqOMmPhkAJafpSGW7VBzykq75yTE1JKLZmuZQ4Cp+vz+ZZjR6DFw2VlzlnPF9N/QnQBAv/GejuXJNE4PBsZK1wtgVYLs7PqJ/GSqVt7lzqgdNfxt0qu0RoJEOsronf1uVhuz/nZDHFwFF/qPiFox8nYSaECs5pGrwyaFpA/Vy3llre4cRqi6SOjiw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nam,

kernel test robot noticed the following build errors:

[auto build test ERROR on tip/x86/mm]
[also build test ERROR on mm-core/for-next vgupta-arc/for-curr arm64/for-next/core deller-parisc/for-next powerpc/next powerpc/fixes s390/features jcmvbkbc-xtensa/xtensa-for-next linus/master geert-m68k/for-next geert-m68k/for-linus v7.4-rc6 next-20261204]
[cannot apply to vgupta-arc/for-next]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Nam-Cao/mm-Generalize-PERF_COUNT_SW_PAGE_FAULTS/20261207-110059
base:   tip/x86/mm
patch link:    https://lore.kernel.org/r/0d47a1d6d9954299803b3a2f2a60cd4cbc0c94d2.1796634200.git.namcao%40linutronix.de
patch subject: [PATCH 1/2] mm: Generalize PERF_COUNT_SW_PAGE_FAULTS
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261207/20261207232920.VE8AQ6qm-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207232920.VE8AQ6qm-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261207232920.VE8AQ6qm-lkp@intel.com/

All error/warnings (new ones prefixed by >>):

>> arch/arm/mm/fault.c:124:46: error: call to undeclared function 'str_write_read'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     124 |                  msg, addr, fsr & FSR_LNX_PF ? "execute" : str_write_read(fsr & FSR_WRITE));
         |                                                            ^
>> arch/arm/mm/fault.c:124:32: warning: pointer/integer type mismatch in conditional expression ('char *' and 'int') [-Wconditional-type-mismatch]
     124 |                  msg, addr, fsr & FSR_LNX_PF ? "execute" : str_write_read(fsr & FSR_WRITE));
         |                                              ^ ~~~~~~~~~   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/printk.h:534:35: note: expanded from macro 'pr_alert'
     534 |         printk(KERN_ALERT pr_fmt(fmt), ##__VA_ARGS__)
         |                                          ^~~~~~~~~~~
   include/linux/printk.h:511:60: note: expanded from macro 'printk'
     511 | #define printk(fmt, ...) printk_index_wrap(_printk, fmt, ##__VA_ARGS__)
         |                                                            ^~~~~~~~~~~
   include/linux/printk.h:483:19: note: expanded from macro 'printk_index_wrap'
     483 |                 _p_func(_fmt, ##__VA_ARGS__);                           \
         |                                 ^~~~~~~~~~~
   1 warning and 1 error generated.


vim +/str_write_read +124 arch/arm/mm/fault.c

3c341b217414d1 Wang Kefeng       2021-12-03  116  
2e707106fac7f8 Wang Kefeng       2021-09-22  117  static void die_kernel_fault(const char *msg, struct mm_struct *mm,
2e707106fac7f8 Wang Kefeng       2021-09-22  118  			     unsigned long addr, unsigned int fsr,
2e707106fac7f8 Wang Kefeng       2021-09-22  119  			     struct pt_regs *regs)
2e707106fac7f8 Wang Kefeng       2021-09-22  120  {
2e707106fac7f8 Wang Kefeng       2021-09-22  121  	bust_spinlocks(1);
2e707106fac7f8 Wang Kefeng       2021-09-22  122  	pr_alert("8<--- cut here ---\n");
b40b84b120f5cb Wang Kefeng       2022-10-11  123  	pr_alert("Unable to handle kernel %s at virtual address %08lx when %s\n",
fb0e5f266ebc86 Kuninori Morimoto 2025-08-07 @124  		 msg, addr, fsr & FSR_LNX_PF ? "execute" : str_write_read(fsr & FSR_WRITE));
2e707106fac7f8 Wang Kefeng       2021-09-22  125  
2e707106fac7f8 Wang Kefeng       2021-09-22  126  	show_pte(KERN_ALERT, mm, addr);
2e707106fac7f8 Wang Kefeng       2021-09-22  127  	die("Oops", regs, fsr);
2e707106fac7f8 Wang Kefeng       2021-09-22  128  	bust_spinlocks(0);
0e25498f8cd43c Eric W. Biederman 2021-06-28  129  	make_task_dead(SIGKILL);
2e707106fac7f8 Wang Kefeng       2021-09-22  130  }
2e707106fac7f8 Wang Kefeng       2021-09-22  131  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

