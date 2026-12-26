Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CC8F7606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 26 Dec 2026 01:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P30vig4r
Received: by kanga.kvack.org (Postfix)
	id 4FFEC6B00EF; Fri, 25 Dec 2026 20:20:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4B0A46B05B0; Fri, 25 Dec 2026 20:20:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 378756B05B2; Fri, 25 Dec 2026 20:20:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EE7646B00EF
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 20:20:21 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id CB6C61C27F8
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 01:20:19 +0000 (UTC)
X-FDA: 85584378558.04.01532CF
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	by imf11.hostedemail.com (Postfix) with ESMTP id 1DA0040002
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 01:20:16 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=P30vig4r;
	spf=pass (imf11.hostedemail.com: domain of lkp@intel.com designates 192.198.163.9 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798248018;
	b=rY5R4QHMcS2lvwWDDljzbCzpyjVUeBh7yDxq2RKUUHBWVmTl2WZRtghKwGVe9np8DljRJL
	Ao8tupTWDWHDFufRTaphtvwgaNeqSa5vSlTgScu8m/UYVcxSU2uMvIRO/Lldax9e3hyaZo
	k96HMngwBAet5aP08bp3AvB1phAApkY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798248018;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=kDtrT7ux4snsr5lzGQ3Z43m6qiRa4dYYcINaPydu+gA=;
	b=DvlsBXyBPc1geFosmPipboa4Vor0Tj6cxCGAhiNAhNgoJynsA9iHXTPbQYVyksCkKH/Mnj
	83HuNuWGB4LCZhvwtGWnCxzG65t6sIqL5iuoSf1l6myIWO9FZZAhpAg6DMAIyyai75+sxD
	M8Om7jhzZjMDw84IHQSAlRl+uIotw+U=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=P30vig4r;
	spf=pass (imf11.hostedemail.com: domain of lkp@intel.com designates 192.198.163.9 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798248017; x=1829784017;
  h=date:from:to:cc:subject:message-id;
  bh=kDtrT7ux4snsr5lzGQ3Z43m6qiRa4dYYcINaPydu+gA=;
  b=P30vig4rTyDbYt37IkmyBJGocEImbedvkelRykje6n48RABQxcKqhLOm
   lDjGkU+nrCfxqMNx25dYghBt0iTvaqkoAHW8/g4tdeyWYSh05xJeOGwK7
   X1TRQai1YMd/OQYAV7BgTRh9RE/zoDt/XIJlcTyzxhwKQENWO9dK0hOG1
   7no3E3DjDPW1wr+Lslgiyr+z2rr51Nz5o+stXKKP6ecuMBje2Admo8x7s
   trVrVSldoGja/feEiaRFjBUIvkm/fiVT5uwMTjAjHGt+x9pQcME6cs04J
   fAaeEQOtclbSeO8LIZug7einDRUwKGxZIsX8xrqc9mtysq+m9/MRzxPAQ
   w==;
X-CSE-ConnectionGUID: 6jO+oLolS6KNMZVjGGVxyg==
X-CSE-MsgGUID: nSlDTaVRTDmz1ySOhjRGHA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7162238"
X-IronPort-AV: E=Sophos;i="6.29,127,1794902400"; 
   d="scan'208";a="7162238"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 17:20:16 -0800
X-CSE-ConnectionGUID: 4ElrkjmsTgK1542Ls6GQiA==
X-CSE-MsgGUID: ZneEGK7hSk2APF/Eb19l8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,127,1794902400"; 
   d="scan'208";a="19665821"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by orviesa003.jf.intel.com with ESMTP; 25 Dec 2026 17:20:13 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhGSB-00000000B2f-0Ror;
	Sat, 26 Dec 2026 01:20:11 +0000
Date: Sat, 26 Dec 2026 09:19:37 +0800
From: kernel test robot <lkp@intel.com>
To: David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org
Subject: [akpm-mm:mm-new] BUILD SUCCESS
 553967ab54b9c47ba797983f020188f5bb03e753
Message-ID: <20261226091937.lv0bQIgw-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1DA0040002
X-Rspam-User:
X-Stat-Signature: 68xpesbdofxz31meg3hfchdwcqtyb8pe
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798248016-630417
X-HE-Meta: U2FsdGVkX1/qppmWefDpfXmLs9Xc/7top5CMcBbpc7LhU5G683WUsuSLNJv4rsgo4AF+X1YhsYCO8bse96039UiTggdOCpy/aprGZ7YXh+2k7UHSu7oxi606/230Y+pDa2yrH0wKLm7ZVqINrqyAlSG5mo9bLMJPODcl7lXQN3pu5tfOPQpK/FmtO8aSoqvyw+5sTm6Sv6UvKdM1oTjY6x3imO1QsazEsGiWMjgUlAhEZeylTWoJv1rX8wnSQSFw1Ob5b2ZQUcuKIWryW8G9H/0ajBR+sO+qti/Qp5DG+sOut4q8d/Ib0WGetWFar9azP5fJM0ebOA9hIaAQ6oU5GzwICmPR9uam3iAXFRc6kawTTBuB3XaGVWwt00Ss9SwJNT/5OHZitW5PbQqwxghsIb3BifCqWxYJGob+11Od1rI7fJlaHAhlFPkDe2yyVatKfnqcUoNG5yy93tRd3ZNwZldGIAWOEW43KDvw4EwUb1nwFFLKcVdXp0YzGFwdSabmMlUDej5ZVMd9e0yQEtbIBu2hA9iPiJLcHKQjOsI4obE9eEO/lhndjvEy/+MyCAazG4eucBL7pSUadGQWZCr49lIanmva3Hq122M8z6eV30KmhErFUQiLxcy38I1l5ufnmIXeAzt3k3Qzys2CNDr4ZoCMw2NH2SuFDIo/W+34nd4AXx6zvkyyFz/1KyKGeGmJS8K9aI7IVPizpPUHFASnXg5PbX8/WZSP3PC1nf0CFJUuCYMK/p7OnrvjuMwsM7oJi1AICEY5GMjn8T3rn2werG4wDElSo3qA8RpI0nnFIjJ0sfFbbjUbt3OqDYwwtG///xJdpz/l5IulmxHVfPm7mVdV/C2lDGk3S0s+DerACkh4EMqIXHXAf3xNT1q4mQAEfAPnp1AaSxYAul5oNiFHfZxpfny3B/Q+LD/N5xuVVQ8eZczXXccEot2WfWe7+e3FyBAOYri7MWvQh2na0A2
 nKyI3nbh
 UTvg+5W0v3j/ALZ17Q8BtkJuca8YoQsOAiYNz4MtI6ECn89+6XAaDk43VYNuCguS1moNgYsp5be7+rfjRzdmPyN52TXbq0VdPrk+zdE9/RsZ9WGAtvx0y7MhYQk4MQnk6xFYkNJToR/sD4S02trlOBdoy2riVLM3w5RTd7FmQvLqnDAtg89Wzr2OfWfc8OlD+WV395YiEfivry9vsYfg5S83TSQQ16owhlz+mTJi2ppFjCGahB+8WjwXxQsUZGSN3oahUCfZOwfx8ss0mbHNWzomeVlxtsj3YXQVoXFCN2JI0eLwXDSDmHrqk98NA3PI3xgq0hsGb/lEO8JzwhSY3Ci2beSbU3htqdbTCc2SaCcgR7BHKPBWwc5n2zyuOBR6UXX0h6VXA8Nr16Uk89N2IpuStavworWraTURtMdP7VGxqqSNfcWCX7djTXcKNMQPAm+DzE9QXT0MRsPUevpPLFm678UJu/PLU9JVH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-new
branch HEAD: 553967ab54b9c47ba797983f020188f5bb03e753  selftests/mm: remove the test cgroups when a hugetlb cgroup test exits early

elapsed time: 1490m

configs tested: 391
configs skipped: 6

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                    allyesconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261225    gcc-8.5.0
alpha        randconfig-2001-20261225    gcc-11.5.0
alpha        randconfig-2200-20261225    gcc-11.5.0 smatch
alpha        randconfig-2200-20261226    gcc-8.5.0  smatch
alpha       randconfig-r2101-20261225    clang-24   cocci
alpha       randconfig-r2302-20261225    gcc-16.2.0 sparse
alpha       randconfig-r2309-20261225    gcc-9.5.0  sparse
arc                      allmodconfig    gcc-16.2.0
arc                       allnoconfig    gcc-16.2.0
arc                      allyesconfig    gcc-16.2.0
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261225    gcc-8.5.0
arc          randconfig-2001-20261225    gcc-11.5.0
arc          randconfig-2002-20261225    gcc-9.5.0
arc          randconfig-2003-20261225    gcc-15.3.0
arc          randconfig-2004-20261225    gcc-9.5.0
arc          randconfig-2005-20261225    gcc-8.5.0
arc          randconfig-2006-20261225    gcc-9.5.0
arc          randconfig-2007-20261225    gcc-11.5.0
arc          randconfig-2200-20261225    gcc-15.3.0 smatch
arc          randconfig-2200-20261226    gcc-12.5.0 smatch
arc         randconfig-r2102-20261225    gcc-10.5.0 cocci
arc         randconfig-r2109-20261225    gcc-8.5.0  cocci
arc         randconfig-r2111-20261225    gcc-9.5.0  cocci
arc         randconfig-r2300-20261225    clang-24   sparse
arc         randconfig-r2301-20261225    clang-24   sparse
arm                       allnoconfig    clang-21
arm                      allyesconfig    gcc-16.2.0
arm                 bcm2835_defconfig    gcc-16.2.0
arm                         defconfig    clang-20
arm           milbeaut_m10v_defconfig    gcc-16.2.0
arm          randconfig-2000-20261225    gcc-11.5.0
arm          randconfig-2001-20261225    gcc-8.5.0
arm          randconfig-2002-20261225    gcc-11.5.0
arm          randconfig-2003-20261225    clang-24
arm          randconfig-2004-20261225    gcc-11.5.0
arm          randconfig-2005-20261225    gcc-13.5.0
arm          randconfig-2006-20261225    clang-17
arm          randconfig-2200-20261225    gcc-10.5.0 smatch
arm         randconfig-r2100-20261225    gcc-11.5.0 cocci
arm         randconfig-r2310-20261225    gcc-16.2.0 sparse
arm            vt8500_v6_v7_defconfig    gcc-16.2.0
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261225    gcc-14.4.0
arm64        randconfig-2001-20261225    clang-24
arm64        randconfig-2002-20261225    gcc-14.4.0
arm64        randconfig-2003-20261225    clang-24
arm64        randconfig-2004-20261225    clang-24
arm64        randconfig-2005-20261225    gcc-8.5.0
arm64        randconfig-2006-20261225    gcc-14.4.0
arm64        randconfig-2200-20261225    clang-24   smatch
arm64        randconfig-2200-20261226    clang-24   smatch
arm64       randconfig-r2308-20261225    clang-24   sparse
csky                     allmodconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261225    gcc-16.2.0
csky         randconfig-2001-20261225    gcc-11.5.0
csky         randconfig-2002-20261225    gcc-9.5.0
csky         randconfig-2003-20261225    gcc-15.3.0
csky         randconfig-2200-20261225    gcc-11.5.0 smatch
csky        randconfig-r2105-20261225    gcc-11.5.0 cocci
csky        randconfig-r2106-20261225    gcc-8.5.0  cocci
csky        randconfig-r2110-20261225    gcc-16.2.0 cocci
csky        randconfig-r2111-20261225    gcc-16.2.0 cocci
csky        randconfig-r2305-20261225    gcc-12.5.0 sparse
csky        randconfig-r2306-20261225    clang-17   sparse
hexagon                  allmodconfig    clang-17
hexagon                   allnoconfig    clang-19
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261225    clang-17
hexagon      randconfig-2001-20261225    clang-24
hexagon      randconfig-2002-20261225    clang-24
hexagon      randconfig-2003-20261225    clang-21
hexagon      randconfig-2200-20261225    clang-21   smatch
hexagon     randconfig-r2106-20261225    clang-19   cocci
hexagon     randconfig-r2106-20261225    gcc-16.2.0 cocci
hexagon     randconfig-r2111-20261225    clang-24   cocci
i386                     allmodconfig    gcc-14
i386                      allnoconfig    gcc-14
i386                     allyesconfig    gcc-14
i386                        defconfig    clang-23
i386         randconfig-1000-20261225    gcc-14
i386         randconfig-1001-20261225    gcc-14
i386         randconfig-1002-20261225    clang-23
i386         randconfig-1003-20261225    gcc-14
i386         randconfig-2000-20261225    gcc-14
i386         randconfig-2001-20261225    clang-23
i386         randconfig-2002-20261225    clang-23
i386         randconfig-2003-20261225    gcc-14
i386         randconfig-2004-20261225    gcc-14
i386         randconfig-2005-20261225    gcc-14
i386         randconfig-2006-20261225    clang-23
i386         randconfig-2007-20261225    clang-23
i386         randconfig-2008-20261225    clang-23
i386         randconfig-2009-20261225    gcc-13
i386         randconfig-2010-20261225    gcc-14
i386         randconfig-2011-20261225    gcc-14
i386         randconfig-2012-20261225    gcc-14
i386         randconfig-2100-20261225    gcc-14     cocci
i386         randconfig-2101-20261225    clang-23   cocci
i386         randconfig-2102-20261225    gcc-14     cocci
i386         randconfig-2103-20261225    gcc-14     cocci
i386         randconfig-2104-20261225    gcc-14     cocci
i386         randconfig-2105-20261225    gcc-14     cocci
i386         randconfig-2200-20261225    gcc-13     smatch
i386         randconfig-2200-20261226    gcc-14     smatch
i386         randconfig-2300-20261225    clang-23   sparse
i386         randconfig-2301-20261225    clang-23   sparse
i386         randconfig-2302-20261225    gcc-14     sparse
i386        randconfig-r2102-20261225    clang-24   cocci
i386        randconfig-r2105-20261225    clang-23   cocci
i386        randconfig-r2107-20261225    gcc-9.5.0  cocci
i386        randconfig-r2300-20261225    gcc-16.2.0 sparse
i386        randconfig-r2310-20261225    clang-23   sparse
loongarch                allmodconfig    clang-24
loongarch                 allnoconfig    clang-24
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261225    clang-24
loongarch    randconfig-2001-20261225    gcc-16.2.0
loongarch    randconfig-2002-20261225    gcc-16.2.0
loongarch    randconfig-2003-20261225    clang-24
loongarch    randconfig-2200-20261225    gcc-16.2.0 smatch
loongarch    randconfig-2200-20261226    gcc-15.3.0 smatch
loongarch   randconfig-r2103-20261225    gcc-8.5.0  cocci
loongarch   randconfig-r2108-20261225    gcc-12.5.0 cocci
loongarch   randconfig-r2302-20261225    clang-24   sparse
m68k                     allmodconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k                     allyesconfig    gcc-16.2.0
m68k                  amiga_defconfig    gcc-16.2.0
m68k                        defconfig    gcc-16.2.0
m68k               m5208evb_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261225    gcc-12.5.0
m68k         randconfig-2001-20261225    gcc-10.5.0
m68k         randconfig-2200-20261225    gcc-8.5.0  smatch
m68k         randconfig-2200-20261226    gcc-8.5.0  smatch
m68k        randconfig-r2106-20261225    gcc-9.5.0  cocci
m68k        randconfig-r2109-20261225    gcc-16.2.0 cocci
m68k        randconfig-r2109-20261225    gcc-8.5.0  cocci
m68k        randconfig-r2301-20261225    gcc-8.5.0  sparse
m68k        randconfig-r2303-20261225    clang-17   sparse
m68k        randconfig-r2304-20261225    clang-24   sparse
m68k        randconfig-r2311-20261225    clang-17   sparse
m68k                   virt_defconfig    clang-24
microblaze                allnoconfig    gcc-16.2.0
microblaze               allyesconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261225    gcc-8.5.0
microblaze   randconfig-2001-20261225    gcc-15.3.0
microblaze   randconfig-2200-20261225    gcc-8.5.0  smatch
microblaze  randconfig-r2100-20261225    gcc-8.5.0  cocci
microblaze  randconfig-r2103-20261225    gcc-11.5.0 cocci
microblaze  randconfig-r2303-20261225    clang-24   sparse
microblaze  randconfig-r2310-20261225    clang-17   sparse
microblaze  randconfig-r2311-20261225    gcc-16.2.0 sparse
mips                     allmodconfig    gcc-16.2.0
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips                  ath79_defconfig    gcc-16.2.0
mips             decstation_defconfig    gcc-16.2.0
mips              loongson1_defconfig    clang-24
mips                omega2p_defconfig    clang-24
mips         randconfig-2000-20261225    gcc-8.5.0
mips         randconfig-2001-20261225    clang-20
mips         randconfig-2002-20261225    gcc-8.5.0
mips         randconfig-2200-20261225    gcc-13.5.0 smatch
mips        randconfig-r2104-20261225    gcc-11.5.0 cocci
mips        randconfig-r2110-20261225    clang-24   cocci
mips        randconfig-r2111-20261225    gcc-8.5.0  cocci
mips        randconfig-r2300-20261225    gcc-16.2.0 sparse
mips        randconfig-r2305-20261225    gcc-16.2.0 sparse
nios2                    allmodconfig    gcc-11.5.0
nios2                     allnoconfig    gcc-11.5.0
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261225    gcc-11.5.0
nios2        randconfig-2001-20261225    gcc-11.5.0
nios2        randconfig-2002-20261225    gcc-9.5.0
nios2        randconfig-2003-20261225    gcc-8.5.0
nios2        randconfig-2200-20261225    gcc-11.5.0 smatch
nios2       randconfig-r2101-20261225    gcc-11.5.0 cocci
nios2       randconfig-r2107-20261225    gcc-8.5.0  cocci
nios2       randconfig-r2302-20261225    clang-17   sparse
openrisc                 allmodconfig    gcc-16.2.0
openrisc                  allnoconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc          or1klitex_defconfig    clang-24
openrisc     randconfig-2000-20261225    gcc-9.5.0
openrisc     randconfig-2001-20261225    gcc-11.5.0
openrisc     randconfig-2002-20261225    gcc-16.2.0
openrisc     randconfig-2200-20261225    gcc-15.3.0 smatch
openrisc    randconfig-r2309-20261225    clang-17   sparse
openrisc         simple_smp_defconfig    gcc-16.2.0
parisc                   allmodconfig    gcc-16.2.0
parisc                    allnoconfig    gcc-16.2.0
parisc                   allyesconfig    gcc-16.2.0
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261225    gcc-8.5.0
parisc       randconfig-2001-20261225    gcc-13.5.0
parisc       randconfig-2002-20261225    gcc-8.5.0
parisc       randconfig-2003-20261225    gcc-8.5.0
parisc       randconfig-2200-20261225    gcc-8.5.0  smatch
parisc      randconfig-r2100-20261225    gcc-16.2.0 cocci
parisc      randconfig-r2307-20261225    gcc-16.2.0 sparse
parisc64                    defconfig    gcc-16.2.0
powerpc            adder875_defconfig    gcc-16.2.0
powerpc                  allmodconfig    gcc-16.2.0
powerpc                   allnoconfig    gcc-16.2.0
powerpc               ebony_defconfig    clang-24
powerpc            gamecube_defconfig    clang-24
powerpc       mpc834x_itxgp_defconfig    gcc-16.2.0
powerpc            mvme5100_defconfig    gcc-16.2.0
powerpc              ppc6xx_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261225    clang-17
powerpc      randconfig-2001-20261225    clang-24
powerpc      randconfig-2002-20261225    clang-19
powerpc      randconfig-2003-20261225    gcc-8.5.0
powerpc      randconfig-2004-20261225    clang-24
powerpc      randconfig-2200-20261225    gcc-8.5.0  smatch
powerpc     randconfig-r2102-20261225    gcc-8.5.0  cocci
powerpc     randconfig-r2104-20261225    clang-24   cocci
powerpc     randconfig-r2300-20261225    clang-17   sparse
powerpc     randconfig-r2303-20261225    gcc-16.2.0 sparse
powerpc     randconfig-r2304-20261225    clang-23   sparse
powerpc             redwood_defconfig    clang-24
powerpc64    randconfig-2000-20261225    clang-24
powerpc64    randconfig-2001-20261225    gcc-8.5.0
powerpc64    randconfig-2002-20261225    clang-24
powerpc64    randconfig-2003-20261225    clang-17
powerpc64    randconfig-2004-20261225    gcc-10.5.0
powerpc64    randconfig-2200-20261225    gcc-16.2.0 smatch
powerpc64   randconfig-r2109-20261225    gcc-9.5.0  cocci
powerpc64   randconfig-r2301-20261225    clang-17   sparse
powerpc64   randconfig-r2306-20261225    gcc-10.5.0 sparse
powerpc64   randconfig-r2306-20261225    gcc-16.2.0 sparse
powerpc64   randconfig-r2307-20261225    clang-24   sparse
riscv                     allnoconfig    gcc-16.2.0
riscv                    allyesconfig    clang-24
riscv                       defconfig    clang-19
riscv        randconfig-2000-20261225    clang-24
riscv        randconfig-2001-20261225    gcc-14.4.0
riscv        randconfig-2002-20261225    gcc-12.5.0
riscv        randconfig-2003-20261225    clang-17
riscv        randconfig-2004-20261225    gcc-12.5.0
riscv        randconfig-2005-20261225    clang-17
riscv        randconfig-2006-20261225    gcc-8.5.0
riscv        randconfig-2007-20261225    clang-24
riscv        randconfig-2200-20261225    clang-17   smatch
riscv        randconfig-2200-20261226    gcc-8.5.0  smatch
riscv       randconfig-r2103-20261225    clang-24   cocci
riscv       randconfig-r2104-20261225    gcc-8.5.0  cocci
riscv       randconfig-r2305-20261225    clang-24   sparse
s390                     alldefconfig    gcc-16.2.0
s390                     allmodconfig    clang-24
s390                      allnoconfig    clang-19
s390                     allyesconfig    gcc-16.2.0
s390                        defconfig    clang-23
s390         randconfig-2000-20261225    clang-23
s390         randconfig-2001-20261225    clang-24
s390         randconfig-2002-20261225    gcc-12.5.0
s390         randconfig-2003-20261225    clang-24
s390         randconfig-2004-20261225    clang-23
s390         randconfig-2005-20261225    gcc-10.5.0
s390         randconfig-2006-20261225    clang-24
s390         randconfig-2007-20261225    gcc-8.5.0
s390         randconfig-2200-20261225    clang-21   smatch
s390        randconfig-r2108-20261225    gcc-8.5.0  cocci
s390        randconfig-r2110-20261225    gcc-8.5.0  cocci
s390        randconfig-r2302-20261225    gcc-8.5.0  sparse
s390        randconfig-r2303-20261225    clang-19   sparse
s390        randconfig-r2305-20261225    clang-17   sparse
s390        randconfig-r2307-20261225    clang-17   sparse
s390        randconfig-r2308-20261225    clang-17   sparse
s390        randconfig-r2308-20261225    gcc-16.2.0 sparse
s390        randconfig-r2309-20261225    gcc-16.2.0 sparse
sh                       allmodconfig    gcc-16.2.0
sh                        allnoconfig    gcc-16.2.0
sh                       allyesconfig    gcc-16.2.0
sh                          defconfig    gcc-16.2.0
sh                edosk7705_defconfig    gcc-16.2.0
sh                  landisk_defconfig    gcc-16.2.0
sh           randconfig-2000-20261225    gcc-13.5.0
sh           randconfig-2001-20261225    gcc-15.3.0
sh           randconfig-2002-20261225    gcc-13.5.0
sh           randconfig-2003-20261225    gcc-11.5.0
sh           randconfig-2004-20261225    gcc-9.5.0
sh           randconfig-2005-20261225    gcc-11.5.0
sh           randconfig-2006-20261225    gcc-16.2.0
sh           randconfig-2007-20261225    gcc-16.2.0
sh           randconfig-2200-20261225    gcc-16.2.0 smatch
sh          randconfig-r2102-20261225    gcc-11.5.0 cocci
sh          randconfig-r2304-20261225    gcc-16.2.0 sparse
sh                   se7721_defconfig    gcc-16.2.0
sh                   se7751_defconfig    gcc-16.2.0
sh                sh7785lcr_defconfig    gcc-16.2.0
sh                    titan_defconfig    gcc-16.2.0
sparc                     allnoconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261225    gcc-16.2.0
sparc        randconfig-2001-20261225    gcc-15.3.0
sparc        randconfig-2002-20261225    gcc-13.5.0
sparc        randconfig-2003-20261225    gcc-8.5.0
sparc        randconfig-2200-20261225    gcc-15.3.0 smatch
sparc        randconfig-2200-20261226    gcc-12.5.0 smatch
sparc       randconfig-r2103-20261225    gcc-11.5.0 cocci
sparc       randconfig-r2107-20261225    gcc-16.2.0 cocci
sparc       randconfig-r2107-20261225    gcc-8.5.0  cocci
sparc       randconfig-r2108-20261225    gcc-16.2.0 cocci
sparc       randconfig-r2301-20261225    gcc-16.2.0 sparse
sparc64                  allmodconfig    clang-24
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261225    gcc-16.2.0
sparc64      randconfig-2001-20261225    clang-21
sparc64      randconfig-2002-20261225    clang-20
sparc64      randconfig-2003-20261225    clang-20
sparc64      randconfig-2200-20261225    clang-24   smatch
sparc64     randconfig-r2100-20261225    clang-24   cocci
um                       allmodconfig    clang-24
um                        allnoconfig    clang-17
um                       allyesconfig    gcc-14
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261225    clang-24
um           randconfig-2001-20261225    gcc-14
um           randconfig-2002-20261225    gcc-14
um           randconfig-2003-20261225    gcc-14
um           randconfig-2200-20261225    clang-24   smatch
um          randconfig-r2101-20261225    gcc-13     cocci
um          randconfig-r2105-20261225    clang-24   cocci
um          randconfig-r2108-20261225    gcc-9.5.0  cocci
um          randconfig-r2304-20261225    clang-17   sparse
um                   x86_64_defconfig    clang-24
x86_64                   alldefconfig    gcc-14
x86_64                   allmodconfig    gcc-14
x86_64                    allnoconfig    clang-23
x86_64                   allyesconfig    gcc-14
x86_64                      defconfig    gcc-14
x86_64                          kexec    gcc-14
x86_64       randconfig-2000-20261225    gcc-14
x86_64       randconfig-2001-20261225    clang-23
x86_64       randconfig-2002-20261225    clang-23
x86_64       randconfig-2003-20261225    gcc-13
x86_64       randconfig-2004-20261225    clang-23
x86_64       randconfig-2005-20261225    clang-23
x86_64       randconfig-2006-20261225    gcc-14
x86_64       randconfig-2007-20261225    gcc-14
x86_64       randconfig-2008-20261225    gcc-13
x86_64       randconfig-2009-20261225    clang-23
x86_64       randconfig-2010-20261225    clang-23
x86_64       randconfig-2011-20261225    clang-23
x86_64       randconfig-2100-20261225    clang-23   cocci
x86_64       randconfig-2101-20261225    clang-23   cocci
x86_64       randconfig-2102-20261225    gcc-14     cocci
x86_64       randconfig-2103-20261225    clang-23   cocci
x86_64       randconfig-2104-20261225    clang-23   cocci
x86_64       randconfig-2105-20261225    clang-23   cocci
x86_64       randconfig-2200-20261225    clang-23   smatch
x86_64       randconfig-2200-20261226    gcc-14     smatch
x86_64       randconfig-2300-20261225    clang-23   sparse
x86_64       randconfig-2301-20261225    gcc-14     sparse
x86_64       randconfig-2302-20261225    gcc-14     sparse
x86_64                   rhel-9.4-bpf    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
x86_64                       rhel-9.9    gcc-14
x86_64                   rhel-9.9-bpf    clang-23
x86_64                  rhel-9.9-func    gcc-14
x86_64            rhel-9.9-kselftests    gcc-14
x86_64                 rhel-9.9-kunit    clang-23
x86_64                   rhel-9.9-ltp    clang-23
x86_64                  rhel-9.9-rust    clang-23
xtensa                    allnoconfig    gcc-16.2.0
xtensa                   allyesconfig    gcc-16.2.0
xtensa               common_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261225    gcc-15.3.0
xtensa       randconfig-2001-20261225    gcc-8.5.0
xtensa       randconfig-2002-20261225    gcc-8.5.0
xtensa       randconfig-2003-20261225    gcc-9.5.0
xtensa       randconfig-2200-20261225    gcc-8.5.0  smatch
xtensa      randconfig-r2101-20261225    gcc-8.5.0  cocci
xtensa      randconfig-r2104-20261225    gcc-8.5.0  cocci
xtensa      randconfig-r2105-20261225    gcc-8.5.0  cocci
xtensa      randconfig-r2110-20261225    gcc-9.5.0  cocci
xtensa      randconfig-r2311-20261225    gcc-9.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

