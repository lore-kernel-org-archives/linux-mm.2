Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3A6D606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 03:54:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KUZWRV8q
Received: by kanga.kvack.org (Postfix)
	id 869066B05B0; Sat, 28 Nov 2026 22:54:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 819AD6B05B1; Sat, 28 Nov 2026 22:54:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 72FD16B05B2; Sat, 28 Nov 2026 22:54:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E177E6B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:54:13 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2E645C0808
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 03:54:13 +0000 (UTC)
X-FDA: 85486788786.15.D99D284
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	by imf04.hostedemail.com (Postfix) with ESMTP id 521DE4000C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 03:54:10 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=KUZWRV8q;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf04.hostedemail.com: domain of lkp@intel.com designates 192.198.163.11 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795924451;
	b=EjraaTy/Q80XoKmpxQZzzH1336NrmgHzBLZWp2kxoo0K1M9e/0cVxxRGY1iHSAfjbmv+8g
	luDb3fhtE5uBb2jBAOPoKfvr1bh5peKko2m9O8D0VfcXydTv6n70sQyXBiSKX6Og3KhXjV
	g5nUJG9Oi6kf58MmlbJdH3kr5bZNuOA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795924451;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=UrZoMhhdAitcmTd2wbT+Xsg3NTf5JXqBcDrHLzD/glo=;
	b=ORorhxlAPTtmhUQw4AH3PcaQDvBjSQQJ63PAJ4Nlei+3Mss/A2/OIbOMjHfaQojS3lZl4i
	ipzQ5tAksSkuf4Bisi/pRlPzdHGoue+LaSHbUsO0q2K/18iQ6I/j1MuUdEA+/mjtGJON1R
	ZcE6xcWijzrNmoDd/biIyf09jBM6Go8=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=KUZWRV8q;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf04.hostedemail.com: domain of lkp@intel.com designates 192.198.163.11 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795924450; x=1827460450;
  h=date:from:to:cc:subject:message-id;
  bh=B0aaAue82zFzOimH5VYwZRoLfTlXmYIMy7ZypC88PLw=;
  b=KUZWRV8qKxVdbMGZpROHl6O1KpEgsp2tIibkoGCFCS4ud755DyrFU1gz
   fHfSOtZ7LviUOEXcCmuGWSPjYu8fisgkuDPJf+tki4nM3gtv+HKQZTebx
   ir6G69hmhfNzeXskStIVgH7OdiCqwuWbz90sRLRZcXcoHjpGwNBmftdWL
   byEbOgbD/KfUwsJBK0JUJBJkDT5RVRlpeGKiAvjovY0OwG9o1sbucJgGj
   L0nZN6ej7D6WGywwFs849Ih92xUhE4l5tj7JTGc4CBWOFz3kS0GrWREWv
   d6a8v6FVbw22ETeY6xcYu5Wetgqfp/qb+PWCwG8O3dc79IHyTUTUILUqN
   w==;
X-CSE-ConnectionGUID: M9nbpt0PSW6X+Vs31U3O+A==
X-CSE-MsgGUID: XjjWc6aCRiKLmeoDX9LaEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4687284"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4687284"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 19:54:09 -0800
X-CSE-ConnectionGUID: 80hN2hwLS8KofHEMV923ag==
X-CSE-MsgGUID: FWGUor/4T56VPA857NyhzQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="12650445"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 28 Nov 2026 19:54:07 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXVzI-000000000vq-25OS;
	Sun, 29 Nov 2026 03:54:04 +0000
Date: Sun, 29 Nov 2026 04:53:31 +0100
From: kernel test robot <lkp@intel.com>
To: Finn Thain <fthain@linux-m68k.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 Arnd Bergmann <arnd@arndb.de>
Subject: {standard input}:62623: Error: operands mismatch --
 statement `move.l %d1,' ignored
Message-ID: <20261129045221.UwiLNasG-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Rspamd-Queue-Id: 521DE4000C
X-Stat-Signature: 8znwc1uq9j1bitcsjj11xcjf53mmznt8
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1795924450-253784
X-HE-Meta: U2FsdGVkX19cI+Ay5UUE16P915m2Zlue3G/c9oDw10Hv7SXvDuZT1THD112GuSlDBHYUB0n3NUzwg0aZGuKbwkM1Q7zCfSlA6DUvNd0WualWGUIctTz1WhibzaaAhg1v89gTCsKZ7JGvlrbdAMrL/28FZ+ZbpI5DkoKuVrScwytkbxlezj2QYJ7k/dei8ODGzhMaez4Cnv9YYnSWujImqRQS5/i38APAsvu8JzLPqnJIZ5F9vF6a5z+EgpRm2x9eSmBc0EvVifkHeQ9Lv6BwvhFBQA3zwPk2Cb19zPRGpl7U7pXyMhUvu+p/6ypnkGdf5DEb/1KTgzuOKmkisCZE99JPdzEGFc3rBtemyrRI5JYZZSMbBOaKv1KYv7ScnFezpi1X/P0euo8wjrxmGcOzJkPj8M/VVVIT5BStUxHXm1okzOu8rjWcxJAnzZLJfIum1R47t11KhAthL0TST+tex86cBz8dZ3070IwyA/tYa2CwoZzeBPplrYB6sgXNur5ljiExoI2CVCMQV7ec7oDHaeTuFNhn5s8ovKpt8AdPZEppBaMrjypcFm3SivRCcsKGJ8HjAqTsRrPtk2Y2d8/17KCH5a47MhW/PG3MzcjrRzKsXJU3HyPT2O2I579zKtp4eHe3DCHPo8dlKw+RorhdH6egolPOfuD+Ex4XGxl2iZDzKo9WxHFs6lfVD7TT1ncpRYBZ4vsrVVgzwvBK/oJuuvsUjkxPw2DFEJaCSYR8gEKS0F3KbkISOjPYWEzkDzOlt5XoP/rV1vEeNLLDvYoPGOktj9fL00i9/hrLahbmo61bXf9L09VCUxCbRYe19HuTdYe75Y1fRLLg1/iImHA53dvMaZ/PIdiOkdAyCKAVZk2dDBFn8lwwEtYPNwSwbU3L+3y7y8gr6LcxP3M8fMdpreCwVhVBqwZGgLZFiEmp7Dot6JNCPuGuMfsRONkynS5drHaKJvWElKD6VmS4EVA
 u7XGHMOx
 EkhBaVokF+nhZJnoub4z1BWTtTYLPZumm7G6CSorYQtKd+dM72+aov2xgM5z99dlbTk2BIXypb/UdR7v6XiEPk7BEDsajr2FzqniET6E6JB0GsntVtc3cjfSM6isege//lymlu3+iPGQpUlaFTdXy2gpV+0Qd7q6BXl8CZ8tbvPqttuzCrSipOfm/oZjbJCv1pM6erMVfESwu6AHC0QtNrkBZu0RpqZUfe1NnfijGaQY1SS9MfMAXpfQk0+/IrW69hsTpKcMFh08bwE8sLmU6qiiIkwZr8WTviC99BQcbzA93xxDJOsRzpz7Yh6IiC1Md6J1xmq/hjwDJOvDqWchDvoj/uxbhkFhOtlyC6CUEoa1t1fiF2zUZWsE8KBNL6hw7T5q+PqaNoD3//1jOD3rSDFLRfCngB44eVohVWgHkCBWcssZfUbaQ/KOrHLCPaVLki9ewERw1u5U4x3wp5r/FoZzrlPQBQpwakOWnap+Kf7s8kGfDOupUG9eV/A6eLsnem1nD8tF6YMFkTQ7GzpBm/NNgCA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   3dbdc13bd4b313b3d94c0f719378a4641a39db46
commit: e428b013d9dff30f7a65509e33047ba975cce8ba atomic: specify alignment for atomic_t and atomic64_t
date:   10 months ago
config: m68k-randconfig-2001-20261129 (https://download.01.org/0day-ci/archive/20261129/20261129045221.UwiLNasG-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 15.3.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129045221.UwiLNasG-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: e428b013d9df ("atomic: specify alignment for atomic_t and atomic64_t")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129045221.UwiLNasG-lkp@intel.com/

All errors (new ones prefixed by >>):

   during RTL pass: final
   drivers/net/ethernet/intel/ixgbe/ixgbe_main.c: In function 'ixgbe_update_stats':
   drivers/net/ethernet/intel/ixgbe/ixgbe_main.c:7920:1: internal compiler error: in print_operand_address, at config/m68k/m68k.cc:5259
    7920 | }
         | ^
   0x7fccc274bd64 __libc_start_main
   	???:0
   Please submit a full bug report, with preprocessed source (by using -freport-bug).
   Please include the complete backtrace with any bug report.
   See <https://gcc.gnu.org/bugs/> for instructions.
   Assembler messages:
   {standard input}:62622: Warning: end of file not at end of a line; newline inserted
   {standard input}:62623: Error: Missing operand
>> {standard input}:62623: Error: operands mismatch -- statement `move.l %d1,' ignored
   {standard input}: Error: open CFI at the end of file; missing .cfi_endproc directive

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

