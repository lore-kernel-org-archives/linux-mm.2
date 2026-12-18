Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE301606A334
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 06:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CqrD35sg
Received: by kanga.kvack.org (Postfix)
	id E91836B05C6; Fri, 18 Dec 2026 01:30:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E68D56B06C9; Fri, 18 Dec 2026 01:30:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DA4856B06CA; Fri, 18 Dec 2026 01:30:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 964BF6B05C6
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 01:30:32 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 23B28405E5
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:30:32 +0000 (UTC)
X-FDA: 85556129904.07.832812E
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	by imf20.hostedemail.com (Postfix) with ESMTP id C36051C001B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:30:28 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=CqrD35sg;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf20.hostedemail.com: domain of lkp@intel.com designates 198.175.65.12 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797575430;
	b=ITdVOuptrT/zlW09HyDHMXlrnmuQZpAx8dvOXOu98VPUPWy7H1xEi3O4GcBIX87kRHO5H8
	QeLugEUKHWX+wBoghmYcvSDnfrzjWxK2i5F/3+XBE6xTbo781l4dPsCqiswz9/w9We1+w1
	ETDynTBc+T9g/36DpzMfe7EJKfW069c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797575430;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=q89lRtcic7oqzFmY5A7LDO6PAMVOIZMQLQfuVEHNhVc=;
	b=Xz/tXEPz3Q28893JNvSRQEgwH7JbKmJYtwVljqmuOhnoC49ptIjOQT8gorttSXt/wu5x2d
	cHzwkfkXArCXTRGaDBaqBAgjjsYDiHp3Z3ffz+ZUpVOFEM1iDLL/NxLjZLQm3YqkmmJ7Y9
	Gqx3GaRqUdx6/sjAkfurfHksbTmoFp4=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=CqrD35sg;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf20.hostedemail.com: domain of lkp@intel.com designates 198.175.65.12 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797575429; x=1829111429;
  h=date:from:to:cc:subject:message-id;
  bh=q89lRtcic7oqzFmY5A7LDO6PAMVOIZMQLQfuVEHNhVc=;
  b=CqrD35sgmWOZ/CgO1DE6RwVHpnxZeCTuSCPNVWQsluIHMECta5H6eT7M
   qpkAvD6v36JqpPi8prH8US8jRt7Gx6DW8k30041Bj03BOByG/ZJ3+PCqE
   iIbZqdXTxL79CgrUyekLUbQFBz+hwR+jTV1pWWdfLu2nInQFsFXxPqq3l
   4rJbMNGmtC5sbsFT8HjaiQhKvSCcwI+zY6DZ3rmxSF7mhh1WwLpkdCMKk
   1oUzRqmj5TarQPw9d6JGgie55X1A1HuLVdc7OYVUTK2UZCKJdZO8KD86L
   1YgQJXSYSqSWHnBXVwRBzCvxlt3phaEyR75q/h4lqUGPgbSMt2GQ2lcq8
   w==;
X-CSE-ConnectionGUID: 7V0oFU04RsiFehxUnYaPVw==
X-CSE-MsgGUID: Gzg60XYgQ9uX+Dq1AnmiSg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6643585"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6643585"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 22:30:27 -0800
X-CSE-ConnectionGUID: UfT/mDoGQ5umxUyqfjKXWg==
X-CSE-MsgGUID: Yyhpa3HnSBmLMpxJtEYdWA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17987145"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa005.fm.intel.com with ESMTP; 17 Dec 2026 22:30:25 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeRTy-00000000PiJ-0Poc;
	Fri, 18 Dec 2026 06:30:22 +0000
Date: Fri, 18 Dec 2026 14:29:58 +0800
From: kernel test robot <lkp@intel.com>
To: David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org
Subject: [akpm-mm:mm-new] BUILD SUCCESS
 14b95caa99603d7d1c5554485075c7363a5d50f8
Message-ID: <20261218142958.jfzMn397-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Stat-Signature: hsf18s1yxmbmnyd6g4t5a4ehhcr39wba
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: C36051C001B
X-HE-Tag: 1797575428-216442
X-HE-Meta: U2FsdGVkX18lUn9/vyMEr6Pw8yNW15PeQa23Fv2ge7FYyoT+IMQ7cllAFsmklGs/2zeczNLAukrNEa7UYf2jmlXoFxVCtszy8CIMeN+mhGJTW4rvDdLP30RNaiyEtYazroHNrk9BlnhV86tust3Cp23+97dnxXwmNtMCKUkvCGCr0NUIZ8y8u6opziK93BrMqeNq67eAaGIcQJTverO8S6Cl/7SzQOFthN/f1qXYWp2+NvYc1kf6fm6SVQE9L/iS0cp+zMK6HHoscC21SvLbsYo4QXMdvIvQBVFe7xKQZGUu3fFVDRNgv06sSZveJCTbLwC7VgJu1Hz1uFLRHoREUublN63+aNngoyfaA+riE6qQe2ctABYQ44OKOT9jlZ0Jxbnwtwvr0kl8geGCLVXXXA1PhHIYTORGJbDW/YzucgcI7jkl7XQ/cQtSBLrmmYk3WzjegOC7xan1TZe8NFtwOI/iVbh2hCPWA6f6masiXE4k61Ac/gd9NkTh0+OEtG5628Dn9i6luQLa6gKYN85xJpXeDjhn+il7NKl8+ZEBngJzbE9WBFbsJvLlzFQkNuECPOjOzt/Rfh1cLN/Tzmdrk3kVg4YZ4jTWSjtZBQr6+R6jFw3R1t4RCbUh4cY6SWXI2TTCHvhw5CoRBgnX9SeKTOtO+7PEW/IZ3xUq1Duo4fq0En8FVG8UlX4v8VgGQMU/7e2A1v+0vjWNRC6qnTcdzdqD9Jo8fUplVqk8DUJA2gGL/Gm7Pym0TO2XP6L8zInA8FFg3nGzUTdkNU0/3O8MZbTaZKmxdaWy+XHExpVB4NY8u08rYpiaF47VGs2NX4qENQBqY52u8vAk3Jk6Id7pfJQKk1lkK6hiw8fvPi3lmcSExStiaWzWWxsnmxRSgQkifMhHKlUWFrSq/68nqmCdei1T60MhiPZTo+siMb8ucVy+usIcQBXTP2nLU2LcAMy05qQsFsi0gW9Z/LvkGGQ
 uG34K3be
 Fa6why0frdjW+4fmzwjuYH4HY4UrkaGjZaDsoaeHW3fyh+IPi/dyJ+ofiFaq3hPvMQv3/W063yecsOSQ37wSwAIeSr/fTQvZVfH36apx4Y62XHdFJ2Qu04wpIGh3YiE0x2nC9jtZg2QexQFS5v+Z884KfOvRCmv+0gAFuLSsYitXw/KIf+mqeQjDm8zXsuiefoSvoSOBlfpSh7Cdvt+c9i78mSXU2Sd46Iy4wniG+MD8vs/ta2EVeu7p22+Hjpowiqm2WliX2QklCrXJLJK1PPMSieYNsmbOoPh30XWTPXZdgmc7lYAoMZT5IDS89atyPi8WqoqjUoB7041Jm9ZDO9iCVD/9VquGY5ly8rQOqYIXN5XNbXOQplZBLcAPYuxZdPJNCWApJsBNBSRrUYlItsak21Vvnv/b5dykeyhVCnjmtcv8gwrEuyrslVVtt5IXKSdZnobdYYOhcMZvpUhym/pqw6vCuFiX6/LBz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-new
branch HEAD: 14b95caa99603d7d1c5554485075c7363a5d50f8  mm/mincore: use correct swap entry for large swapped out shmem folios

elapsed time: 1715m

configs tested: 518
configs skipped: 8

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                    allyesconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261216    gcc-10.5.0
alpha        randconfig-2000-20261216    gcc-8.5.0
alpha        randconfig-2000-20261217    gcc-8.5.0
alpha        randconfig-2001-20261216    gcc-10.5.0
alpha        randconfig-2001-20261217    gcc-8.5.0
alpha        randconfig-2200-20261216    gcc-14.4.0 smatch
alpha        randconfig-2200-20261217    gcc-15.3.0 smatch
alpha       randconfig-r2101-20261216    gcc-14.4.0 cocci
alpha       randconfig-r2302-20261216    gcc-14     sparse
arc                      allmodconfig    gcc-16.2.0
arc                       allnoconfig    gcc-16.2.0
arc                      allyesconfig    gcc-16.2.0
arc                  axs101_defconfig    gcc-11.5.0
arc                         defconfig    gcc-16.2.0
arc                nsim_700_defconfig    gcc-16.2.0
arc                nsimosci_defconfig    gcc-16.2.0
arc          randconfig-2000-20261216    gcc-12.5.0
arc          randconfig-2000-20261216    gcc-14.4.0
arc          randconfig-2000-20261217    gcc-11.5.0
arc          randconfig-2001-20261216    gcc-14.4.0
arc          randconfig-2001-20261217    gcc-11.5.0
arc          randconfig-2002-20261216    gcc-14.4.0
arc          randconfig-2002-20261216    gcc-16.2.0
arc          randconfig-2002-20261217    gcc-11.5.0
arc          randconfig-2003-20261216    gcc-10.5.0
arc          randconfig-2003-20261216    gcc-14.4.0
arc          randconfig-2003-20261217    gcc-11.5.0
arc          randconfig-2004-20261216    gcc-14.4.0
arc          randconfig-2004-20261216    gcc-16.2.0
arc          randconfig-2004-20261217    gcc-11.5.0
arc          randconfig-2005-20261216    gcc-14.4.0
arc          randconfig-2005-20261217    gcc-11.5.0
arc          randconfig-2006-20261217    clang-24
arc          randconfig-2007-20261217    clang-24
arc          randconfig-2200-20261216    gcc-10.5.0 smatch
arc          randconfig-2200-20261217    gcc-8.5.0  smatch
arc         randconfig-r2102-20261216    gcc-8.5.0  cocci
arc            vdk_hs38_smp_defconfig    gcc-11.5.0
arm                       allnoconfig    clang-21
arm                      allyesconfig    gcc-16.2.0
arm                  collie_defconfig    gcc-16.2.0
arm                         defconfig    clang-20
arm          randconfig-2000-20261216    clang-21
arm          randconfig-2000-20261216    gcc-8.5.0
arm          randconfig-2000-20261217    clang-17
arm          randconfig-2001-20261216    clang-24
arm          randconfig-2001-20261216    gcc-8.5.0
arm          randconfig-2001-20261217    clang-17
arm          randconfig-2002-20261216    clang-24
arm          randconfig-2002-20261216    gcc-8.5.0
arm          randconfig-2002-20261217    clang-17
arm          randconfig-2003-20261217    clang-24
arm          randconfig-2004-20261217    clang-24
arm          randconfig-2005-20261217    clang-24
arm          randconfig-2006-20261217    clang-24
arm          randconfig-2200-20261216    gcc-16.2.0 smatch
arm          randconfig-2200-20261217    gcc-13.5.0 smatch
arm         randconfig-r2105-20261216    gcc-9.5.0  cocci
arm         randconfig-r2301-20261217    clang-24   sparse
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261216    clang-22
arm64        randconfig-2000-20261216    gcc-8.5.0
arm64        randconfig-2000-20261217    clang-17
arm64        randconfig-2001-20261216    gcc-8.5.0
arm64        randconfig-2001-20261217    clang-17
arm64        randconfig-2002-20261216    clang-18
arm64        randconfig-2002-20261216    gcc-8.5.0
arm64        randconfig-2002-20261217    clang-17
arm64        randconfig-2003-20261216    gcc-14.4.0
arm64        randconfig-2003-20261217    gcc-16.2.0
arm64        randconfig-2004-20261216    gcc-14.4.0
arm64        randconfig-2004-20261217    gcc-16.2.0
arm64        randconfig-2005-20261216    gcc-14.4.0
arm64        randconfig-2005-20261217    gcc-16.2.0
arm64        randconfig-2006-20261216    gcc-14.4.0
arm64        randconfig-2006-20261217    gcc-16.2.0
arm64        randconfig-2200-20261216    gcc-13.5.0 smatch
arm64        randconfig-2200-20261217    gcc-12.5.0 smatch
arm64       randconfig-r2101-20261216    gcc-9.5.0  cocci
arm64       randconfig-r2105-20261216    clang-24   cocci
arm64       randconfig-r2302-20261217    clang-24   sparse
arm64       randconfig-r2305-20261217    clang-24   sparse
csky                     allmodconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261216    gcc-12.5.0
csky         randconfig-2000-20261217    gcc-13.5.0
csky         randconfig-2001-20261216    gcc-12.5.0
csky         randconfig-2001-20261216    gcc-16.2.0
csky         randconfig-2001-20261217    gcc-13.5.0
csky         randconfig-2002-20261216    gcc-14.4.0
csky         randconfig-2002-20261217    gcc-16.2.0
csky         randconfig-2003-20261216    gcc-14.4.0
csky         randconfig-2003-20261217    gcc-16.2.0
csky         randconfig-2200-20261217    gcc-11.5.0 smatch
csky        randconfig-r2102-20261216    gcc-9.5.0  cocci
csky        randconfig-r2110-20261216    gcc-16.2.0 cocci
csky        randconfig-r2311-20261217    gcc-8.5.0  sparse
hexagon                  allmodconfig    clang-17
hexagon                   allnoconfig    clang-19
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261216    clang-24
hexagon      randconfig-2000-20261216    gcc-12.5.0
hexagon      randconfig-2000-20261217    gcc-13.5.0
hexagon      randconfig-2001-20261216    clang-17
hexagon      randconfig-2001-20261216    gcc-12.5.0
hexagon      randconfig-2001-20261217    gcc-13.5.0
hexagon      randconfig-2002-20261216    clang-24
hexagon      randconfig-2002-20261217    clang-24
hexagon      randconfig-2003-20261216    clang-24
hexagon      randconfig-2003-20261217    clang-24
hexagon      randconfig-2200-20261217    clang-24   smatch
hexagon     randconfig-r2102-20261217    gcc-8.5.0  cocci
hexagon     randconfig-r2310-20261216    gcc-15.3.0 sparse
i386                      allnoconfig    gcc-14
i386                        defconfig    clang-23
i386         randconfig-1000-20261218    gcc-14
i386         randconfig-1001-20261218    clang-23
i386         randconfig-1002-20261218    clang-23
i386         randconfig-1003-20261218    clang-23
i386         randconfig-2000-20261216    clang-23
i386         randconfig-2000-20261216    gcc-14
i386         randconfig-2000-20261217    gcc-14
i386         randconfig-2001-20261216    gcc-14
i386         randconfig-2001-20261217    gcc-14
i386         randconfig-2002-20261216    gcc-14
i386         randconfig-2002-20261217    gcc-14
i386         randconfig-2003-20261216    clang-23
i386         randconfig-2003-20261216    gcc-14
i386         randconfig-2003-20261217    gcc-14
i386         randconfig-2004-20261216    gcc-14
i386         randconfig-2004-20261217    gcc-14
i386         randconfig-2005-20261216    gcc-14
i386         randconfig-2005-20261217    gcc-14
i386         randconfig-2006-20261216    clang-23
i386         randconfig-2006-20261216    gcc-14
i386         randconfig-2006-20261217    gcc-14
i386         randconfig-2007-20261216    clang-23
i386         randconfig-2007-20261216    gcc-14
i386         randconfig-2007-20261217    gcc-14
i386         randconfig-2008-20261216    clang-23
i386         randconfig-2008-20261216    gcc-14
i386         randconfig-2008-20261217    gcc-14
i386         randconfig-2009-20261216    clang-23
i386         randconfig-2009-20261217    gcc-14
i386         randconfig-2010-20261216    clang-23
i386         randconfig-2010-20261217    gcc-14
i386         randconfig-2011-20261216    clang-23
i386         randconfig-2011-20261217    gcc-14
i386         randconfig-2012-20261216    clang-23
i386         randconfig-2012-20261217    gcc-14
i386         randconfig-2100-20261216    clang-23   cocci
i386         randconfig-2100-20261217    gcc-14     cocci
i386         randconfig-2101-20261216    clang-23   cocci
i386         randconfig-2101-20261216    gcc-14     cocci
i386         randconfig-2101-20261217    gcc-14     cocci
i386         randconfig-2102-20261216    clang-23   cocci
i386         randconfig-2102-20261217    gcc-14     cocci
i386         randconfig-2103-20261216    clang-23   cocci
i386         randconfig-2103-20261216    gcc-14     cocci
i386         randconfig-2103-20261217    gcc-14     cocci
i386         randconfig-2104-20261216    clang-23   cocci
i386         randconfig-2104-20261217    gcc-14     cocci
i386         randconfig-2105-20261216    clang-23   cocci
i386         randconfig-2105-20261217    gcc-14     cocci
i386         randconfig-2200-20261216    gcc-14     smatch
i386         randconfig-2200-20261217    gcc-14     smatch
i386         randconfig-2300-20261216    clang-23   sparse
i386         randconfig-2300-20261216    gcc-14     sparse
i386         randconfig-2300-20261217    gcc-14     sparse
i386         randconfig-2301-20261216    gcc-13     sparse
i386         randconfig-2301-20261216    gcc-14     sparse
i386         randconfig-2301-20261217    gcc-14     sparse
i386         randconfig-2302-20261216    gcc-14     sparse
i386         randconfig-2302-20261217    gcc-14     sparse
i386        randconfig-r2100-20261216    gcc-14     cocci
i386        randconfig-r2101-20261217    gcc-8.5.0  cocci
i386        randconfig-r2303-20261217    clang-24   sparse
i386        randconfig-r2306-20261217    gcc-8.5.0  sparse
i386        randconfig-r2308-20261216    gcc-15.3.0 sparse
i386        randconfig-r2308-20261217    gcc-8.5.0  sparse
i386        randconfig-r2309-20261216    clang-23   sparse
i386        randconfig-r2311-20261216    clang-23   sparse
loongarch                allmodconfig    clang-24
loongarch                 allnoconfig    clang-24
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261216    gcc-10.5.0
loongarch    randconfig-2000-20261217    gcc-8.5.0
loongarch    randconfig-2001-20261216    gcc-10.5.0
loongarch    randconfig-2001-20261217    gcc-8.5.0
loongarch    randconfig-2002-20261216    clang-24
loongarch    randconfig-2002-20261217    clang-24
loongarch    randconfig-2003-20261216    clang-24
loongarch    randconfig-2003-20261217    clang-24
loongarch    randconfig-2200-20261216    gcc-13.5.0 smatch
loongarch    randconfig-2200-20261217    gcc-16.2.0 smatch
loongarch   randconfig-r2105-20261217    gcc-8.5.0  cocci
loongarch   randconfig-r2106-20261217    gcc-8.5.0  cocci
loongarch   randconfig-r2306-20261216    gcc-16.2.0 sparse
m68k                     allmodconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k                     allyesconfig    gcc-16.2.0
m68k                        defconfig    clang-22
m68k              m54418evb_defconfig    gcc-11.5.0
m68k         randconfig-2000-20261216    gcc-10.5.0
m68k         randconfig-2000-20261216    gcc-8.5.0
m68k         randconfig-2000-20261217    gcc-8.5.0
m68k         randconfig-2001-20261216    gcc-10.5.0
m68k         randconfig-2001-20261216    gcc-8.5.0
m68k         randconfig-2001-20261217    gcc-8.5.0
m68k         randconfig-2200-20261216    gcc-11.5.0 smatch
microblaze                allnoconfig    gcc-16.2.0
microblaze               allyesconfig    gcc-16.2.0
microblaze                  defconfig    clang-22
microblaze   randconfig-2000-20261216    gcc-10.5.0
microblaze   randconfig-2000-20261216    gcc-16.2.0
microblaze   randconfig-2000-20261217    gcc-8.5.0
microblaze   randconfig-2001-20261216    gcc-10.5.0
microblaze   randconfig-2001-20261217    gcc-8.5.0
microblaze   randconfig-2200-20261216    gcc-8.5.0  smatch
microblaze   randconfig-2200-20261217    gcc-15.3.0 smatch
microblaze  randconfig-r2109-20261217    gcc-8.5.0  cocci
microblaze  randconfig-r2310-20261216    gcc-9.5.0  sparse
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips         randconfig-2000-20261216    gcc-10.5.0
mips         randconfig-2000-20261217    gcc-9.5.0
mips         randconfig-2001-20261216    clang-24
mips         randconfig-2001-20261217    gcc-9.5.0
mips         randconfig-2002-20261216    clang-17
mips         randconfig-2002-20261217    gcc-9.5.0
mips         randconfig-2200-20261216    clang-23   smatch
mips         randconfig-2200-20261217    clang-24   smatch
mips        randconfig-r2104-20261216    gcc-15.3.0 cocci
mips        randconfig-r2307-20261216    gcc-8.5.0  sparse
mips                  rm200_defconfig    gcc-16.2.0
nios2                    alldefconfig    gcc-11.5.0
nios2                    allmodconfig    gcc-11.5.0
nios2                     allnoconfig    gcc-11.5.0
nios2                       defconfig    clang-22
nios2        randconfig-2000-20261216    gcc-10.5.0
nios2        randconfig-2000-20261217    gcc-8.5.0
nios2        randconfig-2001-20261216    gcc-10.5.0
nios2        randconfig-2001-20261217    gcc-8.5.0
nios2        randconfig-2002-20261216    clang-24
nios2        randconfig-2002-20261217    clang-24
nios2        randconfig-2003-20261216    clang-24
nios2        randconfig-2003-20261217    clang-24
nios2        randconfig-2200-20261217    gcc-8.5.0  smatch
nios2       randconfig-r2108-20261217    gcc-8.5.0  cocci
openrisc                 allmodconfig    gcc-16.2.0
openrisc                  allnoconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261216    gcc-12.5.0
openrisc     randconfig-2000-20261217    gcc-9.5.0
openrisc     randconfig-2001-20261216    gcc-16.2.0
openrisc     randconfig-2001-20261217    gcc-9.5.0
openrisc     randconfig-2002-20261216    gcc-16.2.0
openrisc     randconfig-2002-20261217    gcc-9.5.0
openrisc     randconfig-2200-20261216    gcc-16.2.0 smatch
openrisc     randconfig-2200-20261217    gcc-15.3.0 smatch
openrisc    randconfig-r2107-20261216    gcc-16.2.0 cocci
openrisc    randconfig-r2306-20261216    gcc-15.3.0 sparse
openrisc    randconfig-r2307-20261217    gcc-8.5.0  sparse
parisc                    allnoconfig    gcc-16.2.0
parisc                   allyesconfig    gcc-16.2.0
parisc                      defconfig    gcc-16.2.0
parisc        generic-32bit_defconfig    clang-17
parisc       randconfig-2000-20261216    gcc-10.5.0
parisc       randconfig-2000-20261217    gcc-8.5.0
parisc       randconfig-2001-20261216    gcc-10.5.0
parisc       randconfig-2001-20261217    gcc-8.5.0
parisc       randconfig-2002-20261216    gcc-14.4.0
parisc       randconfig-2002-20261217    clang-24
parisc       randconfig-2003-20261216    gcc-12.5.0
parisc       randconfig-2003-20261217    clang-24
parisc       randconfig-2200-20261216    gcc-8.5.0  smatch
parisc       randconfig-2200-20261217    gcc-13.5.0 smatch
parisc64                    defconfig    clang-22
powerpc            adder875_defconfig    gcc-16.2.0
powerpc                   allnoconfig    gcc-16.2.0
powerpc           currituck_defconfig    gcc-11.5.0
powerpc               eiger_defconfig    clang-17
powerpc              mgcoge_defconfig    clang-17
powerpc                 ps3_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261217    clang-17
powerpc      randconfig-2001-20261217    clang-17
powerpc      randconfig-2002-20261217    clang-17
powerpc      randconfig-2003-20261216    gcc-11.5.0
powerpc      randconfig-2003-20261217    clang-24
powerpc      randconfig-2004-20261216    clang-17
powerpc      randconfig-2004-20261217    clang-24
powerpc      randconfig-2200-20261216    clang-24   smatch
powerpc      randconfig-2200-20261217    clang-21   smatch
powerpc     randconfig-r2108-20261216    clang-18   cocci
powerpc             tqm8541_defconfig    gcc-11.5.0
powerpc              tqm8xx_defconfig    clang-17
powerpc64    randconfig-2000-20261217    clang-17
powerpc64    randconfig-2001-20261217    clang-17
powerpc64    randconfig-2002-20261217    clang-17
powerpc64    randconfig-2003-20261216    gcc-13.5.0
powerpc64    randconfig-2003-20261217    clang-24
powerpc64    randconfig-2004-20261216    clang-24
powerpc64    randconfig-2004-20261217    clang-24
powerpc64    randconfig-2200-20261216    gcc-8.5.0  smatch
powerpc64    randconfig-2200-20261217    clang-17   smatch
powerpc64   randconfig-r2103-20261217    gcc-8.5.0  cocci
powerpc64   randconfig-r2307-20261216    gcc-15.3.0 sparse
riscv                     allnoconfig    gcc-16.2.0
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261216    gcc-15.3.0
riscv        randconfig-2000-20261216    gcc-8.5.0
riscv        randconfig-2000-20261217    gcc-8.5.0
riscv        randconfig-2001-20261216    gcc-15.3.0
riscv        randconfig-2001-20261217    gcc-8.5.0
riscv        randconfig-2002-20261216    gcc-13.5.0
riscv        randconfig-2002-20261216    gcc-15.3.0
riscv        randconfig-2002-20261217    gcc-8.5.0
riscv        randconfig-2003-20261216    gcc-15.3.0
riscv        randconfig-2003-20261217    gcc-8.5.0
riscv        randconfig-2004-20261216    gcc-13.5.0
riscv        randconfig-2004-20261216    gcc-15.3.0
riscv        randconfig-2004-20261217    gcc-8.5.0
riscv        randconfig-2005-20261216    clang-17
riscv        randconfig-2005-20261216    gcc-15.3.0
riscv        randconfig-2005-20261217    gcc-8.5.0
riscv        randconfig-2006-20261216    gcc-8.5.0
riscv        randconfig-2006-20261217    clang-21
riscv        randconfig-2007-20261216    gcc-8.5.0
riscv        randconfig-2007-20261217    clang-21
riscv        randconfig-2200-20261216    gcc-8.5.0  smatch
riscv        randconfig-2200-20261217    clang-21   smatch
riscv       randconfig-r2104-20261217    gcc-8.5.0  cocci
s390                     allmodconfig    clang-24
s390                      allnoconfig    clang-19
s390                        defconfig    clang-17
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261217    gcc-8.5.0
s390         randconfig-2001-20261217    gcc-8.5.0
s390         randconfig-2002-20261217    gcc-8.5.0
s390         randconfig-2003-20261217    gcc-8.5.0
s390         randconfig-2004-20261217    gcc-8.5.0
s390         randconfig-2005-20261217    gcc-8.5.0
s390         randconfig-2006-20261216    gcc-8.5.0
s390         randconfig-2006-20261217    clang-21
s390         randconfig-2007-20261216    gcc-8.5.0
s390         randconfig-2007-20261217    clang-21
s390         randconfig-2200-20261216    gcc-11.5.0 smatch
s390        randconfig-r2103-20261216    gcc-15.3.0 cocci
s390        randconfig-r2111-20261216    gcc-16.2.0 cocci
s390        randconfig-r2309-20261217    gcc-8.5.0  sparse
sh                       allmodconfig    gcc-16.2.0
sh                        allnoconfig    gcc-16.2.0
sh                       allyesconfig    gcc-16.2.0
sh                          defconfig    gcc-16.2.0
sh                  landisk_defconfig    clang-17
sh           randconfig-2000-20261216    gcc-12.5.0
sh           randconfig-2000-20261217    gcc-9.5.0
sh           randconfig-2001-20261216    gcc-10.5.0
sh           randconfig-2001-20261217    gcc-9.5.0
sh           randconfig-2002-20261216    gcc-16.2.0
sh           randconfig-2002-20261217    gcc-9.5.0
sh           randconfig-2003-20261216    gcc-14.4.0
sh           randconfig-2003-20261217    gcc-9.5.0
sh           randconfig-2004-20261216    gcc-16.2.0
sh           randconfig-2004-20261217    gcc-9.5.0
sh           randconfig-2005-20261216    gcc-14.4.0
sh           randconfig-2005-20261217    gcc-9.5.0
sh           randconfig-2006-20261216    gcc-8.5.0
sh           randconfig-2006-20261217    clang-21
sh           randconfig-2007-20261216    gcc-8.5.0
sh           randconfig-2007-20261217    clang-21
sh           randconfig-2200-20261217    gcc-16.2.0 smatch
sh          randconfig-r2104-20261216    gcc-9.5.0  cocci
sh          randconfig-r2303-20261216    gcc-14     sparse
sh              rts7751r2d1_defconfig    gcc-11.5.0
sh                    titan_defconfig    gcc-16.2.0
sparc                     allnoconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261216    clang-24
sparc        randconfig-2000-20261216    gcc-8.5.0
sparc        randconfig-2000-20261217    clang-24
sparc        randconfig-2001-20261216    clang-24
sparc        randconfig-2001-20261216    gcc-8.5.0
sparc        randconfig-2001-20261217    clang-24
sparc        randconfig-2002-20261217    gcc-14
sparc        randconfig-2003-20261217    gcc-14
sparc        randconfig-2200-20261216    gcc-16.2.0 smatch
sparc        randconfig-2200-20261217    gcc-11.5.0 smatch
sparc       randconfig-r2103-20261216    gcc-9.5.0  cocci
sparc       randconfig-r2304-20261217    clang-24   sparse
sparc       randconfig-r2310-20261217    gcc-8.5.0  sparse
sparc       randconfig-r2311-20261216    gcc-15.3.0 sparse
sparc64                  allmodconfig    clang-24
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261216    clang-24
sparc64      randconfig-2000-20261217    clang-24
sparc64      randconfig-2001-20261216    clang-24
sparc64      randconfig-2001-20261216    gcc-8.5.0
sparc64      randconfig-2001-20261217    clang-24
sparc64      randconfig-2002-20261217    gcc-14
sparc64      randconfig-2003-20261217    gcc-14
sparc64      randconfig-2200-20261216    gcc-15.3.0 smatch
sparc64      randconfig-2200-20261217    gcc-14.4.0 smatch
sparc64     randconfig-r2300-20261217    clang-24   sparse
sparc64     randconfig-r2309-20261216    gcc-15.3.0 sparse
um                       allmodconfig    clang-24
um                        allnoconfig    clang-17
um                       allyesconfig    gcc-14
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261216    clang-21
um           randconfig-2000-20261216    clang-24
um           randconfig-2000-20261217    clang-24
um           randconfig-2001-20261216    clang-24
um           randconfig-2001-20261217    clang-24
um           randconfig-2002-20261217    gcc-14
um           randconfig-2003-20261217    gcc-14
um           randconfig-2200-20261216    clang-24   smatch
um           randconfig-2200-20261217    gcc-14     smatch
um          randconfig-r2100-20261216    gcc-9.5.0  cocci
um          randconfig-r2110-20261217    gcc-8.5.0  cocci
um          randconfig-r2300-20261216    gcc-14     sparse
um          randconfig-r2308-20261216    clang-18   sparse
um                   x86_64_defconfig    clang-24
x86_64                    allnoconfig    clang-23
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261216    clang-23
x86_64       randconfig-2000-20261216    gcc-14
x86_64       randconfig-2000-20261217    clang-23
x86_64       randconfig-2001-20261216    gcc-14
x86_64       randconfig-2001-20261217    clang-23
x86_64       randconfig-2002-20261216    gcc-14
x86_64       randconfig-2002-20261217    clang-23
x86_64       randconfig-2003-20261216    gcc-14
x86_64       randconfig-2003-20261217    clang-23
x86_64       randconfig-2004-20261216    clang-23
x86_64       randconfig-2004-20261216    gcc-14
x86_64       randconfig-2004-20261217    clang-23
x86_64       randconfig-2005-20261216    clang-23
x86_64       randconfig-2005-20261216    gcc-14
x86_64       randconfig-2005-20261217    clang-23
x86_64       randconfig-2006-20261216    clang-23
x86_64       randconfig-2006-20261216    gcc-14
x86_64       randconfig-2006-20261217    gcc-14
x86_64       randconfig-2007-20261216    clang-23
x86_64       randconfig-2007-20261217    gcc-14
x86_64       randconfig-2008-20261216    clang-23
x86_64       randconfig-2008-20261216    gcc-12
x86_64       randconfig-2008-20261217    gcc-14
x86_64       randconfig-2009-20261216    clang-23
x86_64       randconfig-2009-20261216    gcc-14
x86_64       randconfig-2009-20261217    gcc-14
x86_64       randconfig-2010-20261216    clang-23
x86_64       randconfig-2010-20261217    gcc-14
x86_64       randconfig-2011-20261216    clang-23
x86_64       randconfig-2011-20261216    gcc-14
x86_64       randconfig-2011-20261217    gcc-14
x86_64       randconfig-2100-20261216    clang-23   cocci
x86_64       randconfig-2100-20261216    gcc-13     cocci
x86_64       randconfig-2100-20261217    gcc-12     cocci
x86_64       randconfig-2101-20261216    clang-23   cocci
x86_64       randconfig-2101-20261216    gcc-13     cocci
x86_64       randconfig-2101-20261217    gcc-12     cocci
x86_64       randconfig-2102-20261216    clang-23   cocci
x86_64       randconfig-2102-20261216    gcc-13     cocci
x86_64       randconfig-2102-20261217    gcc-12     cocci
x86_64       randconfig-2103-20261216    clang-23   cocci
x86_64       randconfig-2103-20261216    gcc-13     cocci
x86_64       randconfig-2103-20261217    gcc-12     cocci
x86_64       randconfig-2104-20261216    gcc-13     cocci
x86_64       randconfig-2104-20261217    gcc-12     cocci
x86_64       randconfig-2105-20261216    clang-23   cocci
x86_64       randconfig-2105-20261216    gcc-13     cocci
x86_64       randconfig-2105-20261217    gcc-12     cocci
x86_64       randconfig-2200-20261216    clang-23   smatch
x86_64       randconfig-2200-20261217    clang-23   smatch
x86_64       randconfig-2300-20261216    clang-23   sparse
x86_64       randconfig-2300-20261216    gcc-14     sparse
x86_64       randconfig-2300-20261217    gcc-14     sparse
x86_64       randconfig-2301-20261216    clang-23   sparse
x86_64       randconfig-2301-20261216    gcc-14     sparse
x86_64       randconfig-2301-20261217    gcc-14     sparse
x86_64       randconfig-2302-20261216    clang-23   sparse
x86_64       randconfig-2302-20261216    gcc-14     sparse
x86_64       randconfig-2302-20261217    gcc-14     sparse
x86_64      randconfig-r2100-20261217    gcc-8.5.0  cocci
x86_64      randconfig-r2107-20261217    gcc-8.5.0  cocci
x86_64      randconfig-r2109-20261216    gcc-14     cocci
x86_64      randconfig-r2111-20261217    gcc-8.5.0  cocci
x86_64      randconfig-r2304-20261216    gcc-14     sparse
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa                    allnoconfig    gcc-16.2.0
xtensa                   allyesconfig    gcc-16.2.0
xtensa               common_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261216    gcc-10.5.0
xtensa       randconfig-2000-20261216    gcc-12.5.0
xtensa       randconfig-2000-20261217    gcc-13.5.0
xtensa       randconfig-2001-20261216    gcc-12.5.0
xtensa       randconfig-2001-20261216    gcc-8.5.0
xtensa       randconfig-2001-20261217    gcc-13.5.0
xtensa       randconfig-2002-20261217    gcc-14
xtensa       randconfig-2003-20261217    gcc-14
xtensa       randconfig-2200-20261216    gcc-16.2.0 smatch
xtensa      randconfig-r2106-20261216    gcc-11.5.0 cocci
xtensa      randconfig-r2301-20261216    gcc-14     sparse
xtensa      randconfig-r2305-20261216    gcc-14     sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

