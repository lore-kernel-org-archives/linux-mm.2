Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 31080606A333
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 01:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TXR/n/TV
Received: by kanga.kvack.org (Postfix)
	id 11D296B05B3; Sun,  6 Dec 2026 20:25:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0CE0E6B05B4; Sun,  6 Dec 2026 20:25:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EFF2B6B05B5; Sun,  6 Dec 2026 20:25:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 645AD6B05B3
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 20:25:36 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D1035A856F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:25:35 +0000 (UTC)
X-FDA: 85515444630.08.7580112
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	by imf12.hostedemail.com (Postfix) with ESMTP id 5EE334000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:25:33 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="TXR/n/TV";
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf12.hostedemail.com: domain of lkp@intel.com designates 198.175.65.9 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796606734;
	b=0/j2O1g0pfebkjqI7kwFG6XArgn7NWX9++3qgbfAOfoYgEWhVdfiPKuYa0XYHZu++S1cn3
	VRVco7GEJqHnsoehveNNeTzbJkAUTLWJAS3cfv2Jy4cZ6zufV6NN7WyLCkYNtht1dN0wuq
	Wy51LOkS+QBI9CZjXB21c8mhRPQ6ipQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796606734;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=5ALTc3fMBR61ArLmtEsse6sBEGmj8ueg1Qh+MjE0ybo=;
	b=TSFfSYg+aR6JMMLjyucop0FpRUe6dg3USabRHrxEPHNdOLAH4y0gWporXqI+5gofKpkvuc
	W6ZRkNBuaJwrG5C4itCGRKbJGzE1bnhMz666h+aZ/axLE/SeyWB0i/Doma5vdrigsBGJN1
	/2S5/E0su54/5OfRmOAZ4o9ccUp0A+M=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="TXR/n/TV";
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf12.hostedemail.com: domain of lkp@intel.com designates 198.175.65.9 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796606733; x=1828142733;
  h=date:from:to:cc:subject:message-id;
  bh=5ALTc3fMBR61ArLmtEsse6sBEGmj8ueg1Qh+MjE0ybo=;
  b=TXR/n/TVlqMLnbO4qnjnZvj3Ek+Sc5O4Y42Pfb2EgtGe2/7bTVmTDuWB
   5fKLWIEdNm2X2iYH3LWhpPxvpHbAS9MEs+iV0xw9/HrHiGKeZyiMLMVQi
   oEzZe6+Xq6UMYeRuEHTILwBFzzLW+hwbt6bTlp0tS7wcbn5183vwi9bYn
   //0WLysSq7RnikskePxbKJ8HL+evXHMnVrMJB7MNUsz4cOlBvSjO4ynCd
   nvKRx1jBUci4jNSPJlW4XK6PSRRbpeC8krWSAn4GhM5fwCMGkPjSww+c6
   NuDVDsKXrYBTWAfmDHQa4q7J/arzBxk6pC3cPU2ReZnucySnz0lQhIM/p
   A==;
X-CSE-ConnectionGUID: U1Pw+9WsSjOwzoyfLax2yw==
X-CSE-MsgGUID: Wo9Cx6YbQFO4EEJYJHRo5g==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5421834"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5421834"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 17:25:32 -0800
X-CSE-ConnectionGUID: oSGGpWeIQVSeGtDMVpoVvg==
X-CSE-MsgGUID: w/sNnMQDTbCf3zLovIHKmQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14469759"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa004.fm.intel.com with ESMTP; 06 Dec 2026 17:25:30 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaNTr-00000001ofp-45Kr;
	Mon, 07 Dec 2026 01:25:27 +0000
Date: Mon, 07 Dec 2026 09:25:02 +0800
From: kernel test robot <lkp@intel.com>
To: David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org
Subject: [akpm-mm:mm-new] BUILD SUCCESS
 6855c02e7d65a8539dc3f8a24946c1ff9bd81361
Message-ID: <20261207092502.zh361RBf-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 5EE334000E
X-Stat-Signature: acfmkdudkqmdqnxu7z4it93wz55nta7j
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796606733-366141
X-HE-Meta: U2FsdGVkX19NLZaoqU9JX3i5Wg/lihp9H4E19sjxoxf/ggTgLJykoIWDWPIUDJiNtcW39QapR2xOy5bR9LechcFLKaamWVnRjGl9ZBPxN/w6SmOX8M/ADfs1qTHPRT+1g21CMf8qYEcil68w/scMU3Ua+DWs74qC5o0DHHPmr0YfKJwRV12FV5IBwOERJ2Owvvxuy24qu5QpdtPlv1FWEtLefrH8Flbz13arCYun5F2US9SB/96G73iP8excktq7Sjv2xiPAdDRShCh/k0FwpF2BBxzrfnBCT6eOk2LaQ5n23/eJ9KsZ05RtfGWjfziuZz0rb0mJxrYeo89BkCZJs586UTgOJb3VyQyg3R4FfsnH3zmwGKeqdiMKbNNN/xEGdlgLRtiyPz08q9hMrhgPKJFY+XN0tDeKnXTNhVqwpmRObL7eYjVbNO3GuYHMQoRx6/PDe9A9hleIxQt3KSMLBTSVCyN0UPuvLFKyiu8V2O8ln/xWYPgGUhfbFpXPFeiN80Cgl80dRo9avVw3wBfJc6+TU81sJP4jEqZHOz+tIaSKCTgcWsoLlOURuInQw3INXtsDEED7g3Ez2bJ8augZUEU9h/VTVA3saVtbDaEVNd2q4BbEusIq6UyilI6BH13hjNnFu0fCxAAS394SYgvnJQ+WNT6hsUZjZSbnpi69+joXyqbwo+K834F9odA4Df86zsYnzSpojJa/XF5rNSOGPrYAGpSDDzWyp2AP+P8v7eu4CNvX/LsYt5VbLkDr4SJ/ev3B//EASMN3WNmong7m38BPjqwBoni+lOst2bJf/mR0Oyx3x/mqPlCxX5WkySOdQUhgOWPWcDhvvETzQMXDTFFoDbfnrffkHRvGJOJDyXKb2BuEnpl/k9zooGp+VuK23bYOd0X/E3l93Rta+budEJqW4ybAah5zxtNLsb/jyQ0dCO9TZC2xrbMC3YVkX7QPobzXwH12nnZfF1TGnhK
 VKdKKPhr
 2aA+TBCeFxaUD9e6ihjGoiuFsGM0MA/ZMG35gsUYdIos5NCjQ7VZMCI6H2Y70ozvpzgsqahQSCipM6NH1xg1yW/pa04L4VhjvhjIqhR4EBCD7LuW2il2/Al8jVHMys/wTTKJnZodouDTMHLJRbu5s7sWQb8zkMG+lwNnXpidJw7QVnS6Rv80MYsQxzzvL69XaQVYW55Xf0IUXnR/GqH79fXcMhCdSM4+iBBckF79yhQsVDwEJR9e9Zk9yyfhHrbOcjmG+bwWDGJvxVuPPh0Lc+FaS/0HTDcxtwu4bawRFq0oFHzPeLZCoeSzrkmnJXpB3Fk7Bwh7+RbtEJRS/mCiZ9QJVhalfctJuuie5731OAwSlTWy3whR86sR3colzk8yeWYkK2VYwJKWBixpJr5lS5IkOKY0ba8cvKmqPnhb/6+TMIRo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-new
branch HEAD: 6855c02e7d65a8539dc3f8a24946c1ff9bd81361  mm/memory-failure: don't leave a filtered HugeTLB page poisoned

elapsed time: 767m

configs tested: 193
configs skipped: 7

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
arc                               allmodconfig    clang-24
arc                               allmodconfig    gcc-16.2.0
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                               allyesconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261207    gcc-8.5.0
arc                   randconfig-1001-20261207    gcc-8.5.0
arm                                allnoconfig    clang-17
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                               allyesconfig    gcc-16.2.0
arm                                  defconfig    gcc-16.2.0
arm                   randconfig-1000-20261207    gcc-8.5.0
arm                   randconfig-1001-20261207    gcc-8.5.0
arm                   randconfig-1002-20261207    gcc-8.5.0
arm                   randconfig-1003-20261207    gcc-8.5.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261207    gcc-10.5.0
arm64                 randconfig-1000-20261207    gcc-12.5.0
arm64                 randconfig-1001-20261207    gcc-10.5.0
arm64                 randconfig-1002-20261207    gcc-10.5.0
arm64                 randconfig-1002-20261207    gcc-12.5.0
arm64                 randconfig-1003-20261207    gcc-10.5.0
arm64                 randconfig-1003-20261207    gcc-8.5.0
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261207    gcc-10.5.0
csky                  randconfig-1000-20261207    gcc-15.3.0
csky                  randconfig-1001-20261207    gcc-10.5.0
csky                  randconfig-1001-20261207    gcc-9.5.0
hexagon                           allmodconfig    clang-24
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    clang-24
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261207    gcc-11.5.0
hexagon               randconfig-1001-20261207    gcc-11.5.0
i386                              alldefconfig    gcc-14
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-14
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261207    clang-22
i386        buildonly-randconfig-1001-20261207    clang-22
i386        buildonly-randconfig-1002-20261207    clang-22
i386        buildonly-randconfig-1003-20261207    clang-22
i386        buildonly-randconfig-1004-20261207    clang-22
i386        buildonly-randconfig-1005-20261207    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261207    gcc-14
i386                  randconfig-1001-20261207    gcc-14
i386                  randconfig-1002-20261207    gcc-14
i386                  randconfig-1003-20261207    gcc-14
i386                  randconfig-1004-20261207    gcc-14
i386                  randconfig-1005-20261207    gcc-14
i386                  randconfig-1006-20261207    gcc-14
loongarch                         allmodconfig    clang-19
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    clang-20
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261207    gcc-11.5.0
loongarch             randconfig-1001-20261207    gcc-11.5.0
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                              allyesconfig    gcc-16.2.0
m68k                                 defconfig    clang-24
m68k                        m5235evb_defconfig    gcc-16.2.0
m68k                        m5282evb_defconfig    gcc-16.2.0
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                           malta_defconfig    gcc-16.2.0
mips                   maltasmvp_eva_defconfig    gcc-16.2.0
nios2                             allmodconfig    clang-20
nios2                             allmodconfig    gcc-11.5.0
nios2                              allnoconfig    clang-24
nios2                              allnoconfig    gcc-11.5.0
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261207    gcc-11.5.0
nios2                 randconfig-1001-20261207    gcc-11.5.0
openrisc                          allmodconfig    clang-20
openrisc                          allmodconfig    gcc-16.2.0
openrisc                           allnoconfig    clang-24
openrisc                           allnoconfig    gcc-16.2.0
openrisc                             defconfig    gcc-16.2.0
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                             allnoconfig    gcc-16.2.0
parisc                            allyesconfig    clang-17
parisc                            allyesconfig    gcc-16.2.0
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261207    clang-24
parisc                randconfig-1001-20261207    clang-24
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                            allnoconfig    gcc-16.2.0
powerpc                      ksi8560_defconfig    gcc-16.2.0
powerpc                mpc834x_itxgp_defconfig    clang-24
powerpc                       ppc44x_defconfig    clang-17
powerpc               randconfig-1000-20261207    clang-24
powerpc               randconfig-1001-20261207    clang-24
powerpc64             randconfig-1000-20261207    clang-24
powerpc64             randconfig-1001-20261207    clang-24
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                              allnoconfig    gcc-16.2.0
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261207    gcc-13.5.0
riscv                 randconfig-1001-20261207    gcc-13.5.0
s390                              allmodconfig    clang-17
s390                              allmodconfig    clang-24
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261207    gcc-13.5.0
s390                  randconfig-1001-20261207    gcc-13.5.0
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                 allnoconfig    gcc-16.2.0
sh                                allyesconfig    clang-17
sh                                allyesconfig    gcc-16.2.0
sh                                   defconfig    gcc-14
sh                    randconfig-1000-20261207    gcc-13.5.0
sh                    randconfig-1001-20261207    gcc-13.5.0
sparc                              allnoconfig    clang-24
sparc                              allnoconfig    gcc-16.2.0
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261207    clang-17
sparc                 randconfig-1001-20261207    clang-17
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261207    clang-17
sparc64               randconfig-1001-20261207    clang-17
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-14
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261207    clang-17
um                    randconfig-1001-20261207    clang-17
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261206    clang-22
x86_64      buildonly-randconfig-1000-20261207    clang-22
x86_64      buildonly-randconfig-1001-20261206    clang-22
x86_64      buildonly-randconfig-1001-20261207    clang-22
x86_64      buildonly-randconfig-1002-20261206    clang-22
x86_64      buildonly-randconfig-1002-20261207    clang-22
x86_64      buildonly-randconfig-1003-20261206    clang-22
x86_64      buildonly-randconfig-1003-20261207    clang-22
x86_64      buildonly-randconfig-1004-20261206    clang-22
x86_64      buildonly-randconfig-1004-20261207    clang-22
x86_64      buildonly-randconfig-1005-20261206    gcc-12
x86_64      buildonly-randconfig-1005-20261207    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261207    clang-22
x86_64                randconfig-1001-20261207    clang-22
x86_64                randconfig-1002-20261207    clang-22
x86_64                randconfig-1003-20261207    clang-22
x86_64                randconfig-1004-20261207    clang-22
x86_64                randconfig-1005-20261207    clang-22
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                             allnoconfig    gcc-16.2.0
xtensa                            allyesconfig    clang-20
xtensa                randconfig-1000-20261207    clang-17
xtensa                randconfig-1001-20261207    clang-17

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

