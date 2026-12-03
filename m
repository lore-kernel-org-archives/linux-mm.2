Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4BF21606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:39:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Icx5Lg2U
Received: by kanga.kvack.org (Postfix)
	id 3F0A96B05B4; Thu,  3 Dec 2026 08:39:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3C9026B05B5; Thu,  3 Dec 2026 08:39:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2DEFF6B05B6; Thu,  3 Dec 2026 08:39:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id AF5FA6B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:39:06 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 34AE51A068F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:39:06 +0000 (UTC)
X-FDA: 85502777892.06.65D353D
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	by imf14.hostedemail.com (Postfix) with ESMTP id AB2C1100016
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:39:03 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Icx5Lg2U;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf14.hostedemail.com: domain of lkp@intel.com designates 192.198.163.14 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796305144;
	b=7JXIs8jJBW5qOuAq3Ut6dzISbxQrMFmkUBTkSqcK8QRqeRlmIqi61wz07KrZgm/0ZeLK2o
	fHzg3+6fSyGuea+nYfaf6K9P31ItWF/KZDpge4TZl8wacARLUTApb4YIo28Xlk3k/xozB7
	ToKqyMVtEZmaeBGm18oxtWnFI9rVWRQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796305144;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=u77dv1oGpTpFWSaT7S2gh6y00lDH3K7IxK8VaWCHTi8=;
	b=WsajN6njoIy4NxlhYz8NfMwpUHzSjE7S0l2ilsyeaO/D6lDVP2rEESwEJnkeQFYymwKtxc
	XWzi7gs8QPXWgYHn7d7VbVRu7BnKsRSpmXsKGEsZ349QyhZUriat6jepLWPOtcKVmnJKUq
	kS7c4cXZeZtwf44TME+PuuGrpEyq85Y=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Icx5Lg2U;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf14.hostedemail.com: domain of lkp@intel.com designates 192.198.163.14 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796305144; x=1827841144;
  h=date:from:to:cc:subject:message-id;
  bh=u77dv1oGpTpFWSaT7S2gh6y00lDH3K7IxK8VaWCHTi8=;
  b=Icx5Lg2UO3+i8RrS38WfZmCO5UPdu+1c6n36xB/7Rpp57ZH6EsEh6aDX
   0dTHNe8V/ggAJ2Oj+zeba/qPS6okiubMQSmgBF2JYwI76QlVNbT8hejlL
   71uZ87/y9oysAXl+pQUp+UcvmCPQrx2+ovMsiDvjqFCz0i7u2Yv3qQIMa
   k3Qcpu1FX8aTCk6TnI7tj8TI9/M/0DegqrQsSIy357mLNpWpbP3fHhs71
   ALwOu1FT2xm792jBXjgwEB86KWZ1AZBHlHGXU96E+LreMu7szjfcynB7v
   6evN3jp9sF9eJF9Y8SAx4TcpqNSUAvQuUTQ3fPYIfKBm5cUd0K/LJ/8ok
   w==;
X-CSE-ConnectionGUID: yL09shb4Qkm23d41QjUzFA==
X-CSE-MsgGUID: Vr7sdrpKTJ+49yhLyCYNkg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5237550"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5237550"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:39:02 -0800
X-CSE-ConnectionGUID: IYYBUQkrQeyLx+wM1l4ZrA==
X-CSE-MsgGUID: NulIBjPqQriM0d0anY5OLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13744537"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa004.fm.intel.com with ESMTP; 03 Dec 2026 05:39:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ71V-00000001hkn-48o7;
	Thu, 03 Dec 2026 13:38:57 +0000
Date: Thu, 03 Dec 2026 21:38:28 +0800
From: kernel test robot <lkp@intel.com>
To: David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org
Subject: [akpm-mm:mm-new] BUILD SUCCESS
 1a7610248a3802e38124ce66b07eef12277be9a0
Message-ID: <20261203213828.x8MUy8g6-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Stat-Signature: eyjub5q34imnncry3ymzucnibibz146a
X-Rspamd-Queue-Id: AB2C1100016
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796305143-857669
X-HE-Meta: U2FsdGVkX1+XMK1zfRerW7HMS19xcfDRN8vfy30tDwtZoF1HBkagwanFZD/lWjcrVImo5M6kGdPOfYuut1VHM9OYSawj11lBQOqJZcCCnKBKUzzDaZFAjBLIy8D/QQGaIipOTyMk0LCo/bxAF4/6t+XpM/pJUqDqWE/ZBj/e7qRsqW7aKYKP/mieUkUKxJ8DMCmy5k2zh1sFkPvdu75goAHQaylNx65CJDj2Z9thPdxIpKaswDzUs0EutUT261qZ9Ot9nrPRWrNV4exJcIq18WCFgSuIo6UbGN0BP60pExgwTJbTP2BN/4AJFCZKWbGKJP42Z6sO59dZjFLEQqT6CVe+htkIGaEpClmCDGLum+NRUqCRc7HozJx5eGrqajy/tFwvn2lWn4arTZB8OISIsHxYtlv7Wi1hQ0DQRqXM4Ok5OEvYtUlRdxa3Ly/tjgEmCK/vr1+wkujXQ0NdGYgIMBHQkzuBtth72sQmMgZIcGZGcDUEzyLzuIaL+wz1BCyccD+6jN+vfOKIVEamH4COECXzCIVhBbPfzWpVfn5dzHHHfktH1+/JKDZPR244PvUDewaBaKA7fdLhSnlIDUubN0XvryINy+wn0ks9vKoJkY7D+rZCiJyK0gP8ohnETx+yrhg8Ew2s0pKGS/aPr9Rx1ID7B3t9brrbKC0t4eEuUGX4SfWVgHJwEajOS1ByG4gNwict32CVHYn0jRdOJtwFHZEZ3M8XquPt+gy7PMQJvLOUPX8/QrRd4tsuebv1+mXQzFOKwZLMUQ1sv2JbGqG1og8X5bTBJH2/TOBxGqgrHZRvp+vWEWxfnRMs34At6C079UEoCwosJrtsSo8sFftr17CwyByU2nN/Z8gxL8kzz62GWbYYxIUgWfeKpRp1YqsOWqScz2ZYPf2g7vNIi6+ev/KfNEWmGDFJPlZ14dpRkIbKWU8Rq1C8wk5yJMLYuayTPzAPnt06QUwghfKaqNJ
 soXvjyTp
 9bm4AzY6+CVyimoYMo9pBGxNXmKaLHnSRRAlBzibBbgjLkmK8z2azl/ANAdlK3h2QkeKykZmPgFAVFy+2FJuVTVH6sh3baGRWY935DwSILIXpR0C0b0L9lE7FLlRmBB4zX2hktVJU34VyeJ9UpjoEU6gs/tDqXRlotBA3MQx1Ot40UnHx3ukd2QRzpIEgUemul1gDT3i8N5nCWkbU55MmjHoRCED86fxrL6y3CFYRWViyqgyfL3N+2crbCwrGxwaB8pwKuli5iBWj+eU34zDpyp2LIPg8S9qD1nB0wgepAnl1A3rvjEfFLqkKWRCLLhnaBMgsd0ZiM5E2PeSxTYgnBsJ2hXnrK9DaCfX+HZtZzuZHIHr64pK1ZEcE6q0mcl54tdvLNpt5ZLrUDdHqKY8ODXgYU2XoQGatK/Yxq3OW4sFua278twm84mUDXrR6ICktb0xIuvqaryieL/NkZAeXI/SMEagVWBvHsvSB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-new
branch HEAD: 1a7610248a3802e38124ce66b07eef12277be9a0  mm/zsmalloc: remove shrinker

elapsed time: 766m

configs tested: 448
configs skipped: 6

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261202    gcc-11.5.0
alpha                 randconfig-2000-20261202    gcc-8.5.0
alpha                 randconfig-2000-20261203    gcc-8.5.0
alpha                 randconfig-2001-20261202    gcc-11.5.0
alpha                 randconfig-2001-20261203    gcc-8.5.0
alpha                 randconfig-2200-20261202    gcc-8.5.0  smatch
alpha                 randconfig-2200-20261203    gcc-8.5.0  smatch
alpha                randconfig-r2100-20261202    gcc-8.5.0  cocci
alpha                randconfig-r2104-20261202    gcc-8.5.0  cocci
alpha                randconfig-r2108-20261202    gcc-16.2.0 cocci
alpha                randconfig-r2303-20261202    gcc-8.5.0  sparse
alpha                randconfig-r2307-20261202    gcc-9.5.0  sparse
alpha                randconfig-r2311-20261202    gcc-14.4.0 sparse
arc                               allmodconfig    clang-24
arc                               allmodconfig    gcc-16.2.0
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                               allyesconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261203    gcc-8.5.0
arc                   randconfig-1001-20261203    gcc-8.5.0
arc                   randconfig-2000-20261202    gcc-8.5.0
arc                   randconfig-2000-20261203    gcc-12.5.0
arc                   randconfig-2001-20261202    gcc-15.3.0
arc                   randconfig-2001-20261202    gcc-8.5.0
arc                   randconfig-2001-20261203    gcc-12.5.0
arc                   randconfig-2002-20261202    gcc-8.5.0
arc                   randconfig-2002-20261203    gcc-12.5.0
arc                   randconfig-2003-20261202    gcc-11.5.0
arc                   randconfig-2003-20261202    gcc-8.5.0
arc                   randconfig-2003-20261203    gcc-12.5.0
arc                   randconfig-2004-20261202    gcc-8.5.0
arc                   randconfig-2004-20261202    gcc-9.5.0
arc                   randconfig-2004-20261203    gcc-12.5.0
arc                   randconfig-2005-20261202    gcc-8.5.0
arc                   randconfig-2005-20261203    gcc-12.5.0
arc                   randconfig-2200-20261202    gcc-8.5.0  smatch
arc                   randconfig-2200-20261203    gcc-8.5.0  smatch
arc                  randconfig-r2102-20261202    gcc-10.5.0 cocci
arc                  randconfig-r2109-20261202    gcc-16.2.0 cocci
arc                  randconfig-r2110-20261202    gcc-14.4.0 cocci
arc                  randconfig-r2111-20261202    gcc-8.5.0  cocci
arc                  randconfig-r2303-20261202    clang-18   sparse
arc                  randconfig-r2306-20261202    gcc-16.2.0 sparse
arm                                allnoconfig    clang-17
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                               allyesconfig    gcc-16.2.0
arm                                  defconfig    gcc-16.2.0
arm                          orion5x_defconfig    clang-21
arm                   randconfig-1000-20261203    gcc-8.5.0
arm                   randconfig-1001-20261203    gcc-8.5.0
arm                   randconfig-1002-20261203    gcc-8.5.0
arm                   randconfig-1003-20261203    gcc-8.5.0
arm                   randconfig-2000-20261202    gcc-13.5.0
arm                   randconfig-2000-20261202    gcc-8.5.0
arm                   randconfig-2001-20261202    gcc-13.5.0
arm                   randconfig-2002-20261202    clang-24
arm                   randconfig-2002-20261202    gcc-13.5.0
arm                   randconfig-2200-20261202    gcc-8.5.0  smatch
arm                   randconfig-2200-20261203    clang-24   smatch
arm                  randconfig-r2104-20261202    gcc-8.5.0  cocci
arm                  randconfig-r2106-20261202    gcc-16.2.0 cocci
arm                  randconfig-r2106-20261203    gcc-13.5.0 cocci
arm                  randconfig-r2301-20261202    gcc-8.5.0  sparse
arm                  randconfig-r2307-20261202    gcc-9.5.0  sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261202    clang-24
arm64                 randconfig-2000-20261202    gcc-13.5.0
arm64                 randconfig-2001-20261202    gcc-12.5.0
arm64                 randconfig-2001-20261202    gcc-13.5.0
arm64                 randconfig-2002-20261202    clang-24
arm64                 randconfig-2002-20261202    gcc-13.5.0
arm64                 randconfig-2200-20261202    clang-19   smatch
arm64                randconfig-r2107-20261202    clang-18   cocci
arm64                randconfig-r2305-20261202    gcc-8.5.0  sparse
arm64                randconfig-r2310-20261202    gcc-9.5.0  sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261202    clang-24
csky                  randconfig-2000-20261202    gcc-9.5.0
csky                  randconfig-2001-20261202    clang-24
csky                  randconfig-2001-20261202    gcc-15.3.0
csky                  randconfig-2200-20261202    gcc-16.2.0 smatch
csky                  randconfig-2200-20261203    gcc-10.5.0 smatch
csky                 randconfig-r2103-20261202    gcc-14.4.0 cocci
csky                 randconfig-r2107-20261202    gcc-16.2.0 cocci
csky                 randconfig-r2303-20261202    gcc-16.2.0 sparse
csky                 randconfig-r2310-20261202    gcc-16.2.0 sparse
csky                 randconfig-r2311-20261202    gcc-8.5.0  sparse
hexagon                           allmodconfig    clang-24
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    clang-24
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261203    gcc-11.5.0
hexagon               randconfig-1001-20261203    gcc-11.5.0
hexagon               randconfig-2000-20261202    clang-17
hexagon               randconfig-2000-20261202    clang-24
hexagon               randconfig-2001-20261202    clang-24
hexagon               randconfig-2200-20261202    clang-17   smatch
hexagon               randconfig-2200-20261203    clang-17   smatch
hexagon              randconfig-r2100-20261202    gcc-14.4.0 cocci
hexagon              randconfig-r2102-20261202    gcc-8.5.0  cocci
hexagon              randconfig-r2105-20261202    gcc-14.4.0 cocci
i386                              allmodconfig    clang-22
i386                              allmodconfig    gcc-14
i386                               allnoconfig    gcc-14
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386                              allyesconfig    gcc-14
i386        buildonly-randconfig-1000-20261203    clang-22
i386        buildonly-randconfig-1001-20261203    clang-22
i386        buildonly-randconfig-1002-20261203    clang-22
i386        buildonly-randconfig-1003-20261203    clang-22
i386        buildonly-randconfig-1004-20261203    clang-22
i386        buildonly-randconfig-1005-20261203    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261202    gcc-13
i386                  randconfig-2000-20261202    gcc-14
i386                  randconfig-2001-20261202    clang-22
i386                  randconfig-2001-20261202    gcc-14
i386                  randconfig-2002-20261202    gcc-14
i386                  randconfig-2003-20261202    gcc-14
i386                  randconfig-2004-20261202    gcc-14
i386                  randconfig-2005-20261202    clang-22
i386                  randconfig-2005-20261202    gcc-14
i386                  randconfig-2100-20261202    clang-22   cocci
i386                  randconfig-2100-20261202    gcc-14     cocci
i386                  randconfig-2101-20261202    clang-22   cocci
i386                  randconfig-2102-20261202    clang-22   cocci
i386                  randconfig-2102-20261202    gcc-14     cocci
i386                  randconfig-2103-20261202    clang-22   cocci
i386                  randconfig-2104-20261202    clang-22   cocci
i386                  randconfig-2104-20261202    gcc-14     cocci
i386                  randconfig-2105-20261202    clang-22   cocci
i386                  randconfig-2105-20261202    gcc-14     cocci
i386                  randconfig-2200-20261202    clang-22   smatch
i386                  randconfig-2300-20261202    gcc-14     sparse
i386                  randconfig-2301-20261202    clang-22   sparse
i386                  randconfig-2301-20261202    gcc-14     sparse
i386                  randconfig-2302-20261202    clang-22   sparse
i386                  randconfig-2302-20261202    gcc-14     sparse
i386                 randconfig-r2105-20261202    gcc-8.5.0  cocci
i386                 randconfig-r2111-20261203    gcc-13.5.0 cocci
i386                 randconfig-r2308-20261202    gcc-14     sparse
i386                 randconfig-r2309-20261202    gcc-9.5.0  sparse
loongarch                         allmodconfig    clang-19
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    clang-20
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261203    gcc-11.5.0
loongarch             randconfig-1001-20261203    gcc-11.5.0
loongarch             randconfig-2000-20261202    clang-24
loongarch             randconfig-2001-20261202    clang-24
loongarch             randconfig-2200-20261202    clang-18   smatch
loongarch             randconfig-2200-20261203    clang-24   smatch
loongarch            randconfig-r2108-20261202    gcc-16.2.0 cocci
loongarch            randconfig-r2309-20261202    clang-18   sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                              allyesconfig    gcc-16.2.0
m68k                                 defconfig    clang-24
m68k                        m5249evb_defconfig    gcc-11.5.0
m68k                  randconfig-2000-20261202    gcc-11.5.0
m68k                  randconfig-2000-20261202    gcc-8.5.0
m68k                  randconfig-2000-20261203    gcc-8.5.0
m68k                  randconfig-2001-20261202    gcc-11.5.0
m68k                  randconfig-2001-20261202    gcc-14.4.0
m68k                  randconfig-2001-20261203    gcc-8.5.0
m68k                  randconfig-2200-20261202    gcc-8.5.0  smatch
m68k                 randconfig-r2103-20261202    gcc-8.5.0  cocci
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261202    gcc-11.5.0
microblaze            randconfig-2000-20261202    gcc-9.5.0
microblaze            randconfig-2000-20261203    gcc-8.5.0
microblaze            randconfig-2001-20261202    gcc-11.5.0
microblaze            randconfig-2001-20261202    gcc-15.3.0
microblaze            randconfig-2001-20261203    gcc-8.5.0
microblaze            randconfig-2200-20261203    gcc-8.5.0  smatch
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                         bcm47xx_defconfig    gcc-11.5.0
mips                         bcm63xx_defconfig    gcc-11.5.0
mips                            ci20_defconfig    clang-21
mips                      cu1000-neo_defconfig    clang-21
mips                            ip30_defconfig    gcc-11.5.0
mips                  randconfig-2000-20261202    clang-17
mips                  randconfig-2000-20261202    gcc-13.5.0
mips                  randconfig-2000-20261203    gcc-16.2.0
mips                  randconfig-2001-20261202    gcc-13.5.0
mips                  randconfig-2001-20261202    gcc-8.5.0
mips                  randconfig-2001-20261203    gcc-16.2.0
mips                  randconfig-2002-20261202    clang-17
mips                  randconfig-2002-20261202    gcc-13.5.0
mips                  randconfig-2002-20261203    gcc-16.2.0
mips                  randconfig-2200-20261202    gcc-8.5.0  smatch
mips                 randconfig-r2109-20261203    gcc-13.5.0 cocci
mips                           rm200_defconfig    clang-21
nios2                             alldefconfig    gcc-11.5.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261203    gcc-11.5.0
nios2                 randconfig-1001-20261203    gcc-11.5.0
nios2                 randconfig-2000-20261202    clang-24
nios2                 randconfig-2000-20261202    gcc-11.5.0
nios2                 randconfig-2001-20261202    clang-24
nios2                 randconfig-2001-20261202    gcc-11.5.0
nios2                 randconfig-2200-20261202    gcc-11.5.0 smatch
nios2                randconfig-r2106-20261202    gcc-14.4.0 cocci
nios2                randconfig-r2304-20261202    gcc-11.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261202    gcc-13.5.0
openrisc              randconfig-2000-20261203    gcc-16.2.0
openrisc              randconfig-2001-20261202    gcc-13.5.0
openrisc              randconfig-2001-20261202    gcc-16.2.0
openrisc              randconfig-2001-20261203    gcc-16.2.0
openrisc              randconfig-2002-20261202    gcc-13.5.0
openrisc              randconfig-2002-20261202    gcc-9.5.0
openrisc              randconfig-2002-20261203    gcc-16.2.0
openrisc              randconfig-2200-20261202    gcc-15.3.0 smatch
openrisc             randconfig-r2300-20261202    clang-18   sparse
openrisc             randconfig-r2301-20261202    gcc-10.5.0 sparse
openrisc             randconfig-r2308-20261202    gcc-9.5.0  sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                            allyesconfig    gcc-16.2.0
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261203    gcc-8.5.0
parisc                randconfig-1001-20261203    gcc-8.5.0
parisc                randconfig-2000-20261202    clang-24
parisc                randconfig-2000-20261202    gcc-11.5.0
parisc                randconfig-2001-20261202    clang-24
parisc                randconfig-2001-20261202    gcc-9.5.0
parisc                randconfig-2200-20261202    gcc-9.5.0  smatch
parisc               randconfig-r2109-20261202    gcc-14.4.0 cocci
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                  linkstation_defconfig    gcc-11.5.0
powerpc                  mpc8313_rdb_defconfig    gcc-11.5.0
powerpc               randconfig-1000-20261203    gcc-8.5.0
powerpc               randconfig-1001-20261203    gcc-8.5.0
powerpc               randconfig-2000-20261202    gcc-8.5.0
powerpc               randconfig-2001-20261202    gcc-14.4.0
powerpc               randconfig-2001-20261202    gcc-8.5.0
powerpc               randconfig-2002-20261202    clang-21
powerpc               randconfig-2002-20261202    gcc-8.5.0
powerpc               randconfig-2200-20261202    clang-18   smatch
powerpc              randconfig-r2104-20261202    gcc-14.4.0 cocci
powerpc              randconfig-r2106-20261202    clang-24   cocci
powerpc              randconfig-r2304-20261202    gcc-8.5.0  sparse
powerpc              randconfig-r2306-20261202    gcc-8.5.0  sparse
powerpc              randconfig-r2307-20261202    gcc-8.5.0  sparse
powerpc                     socrates_defconfig    clang-21
powerpc64             randconfig-1000-20261203    gcc-8.5.0
powerpc64             randconfig-1001-20261203    gcc-8.5.0
powerpc64             randconfig-2000-20261202    gcc-8.5.0
powerpc64             randconfig-2001-20261202    clang-17
powerpc64             randconfig-2001-20261202    gcc-8.5.0
powerpc64             randconfig-2002-20261202    clang-24
powerpc64             randconfig-2002-20261202    gcc-8.5.0
powerpc64             randconfig-2200-20261202    clang-17   smatch
powerpc64            randconfig-r2109-20261202    clang-19   cocci
powerpc64            randconfig-r2111-20261202    gcc-16.2.0 cocci
powerpc64            randconfig-r2302-20261202    clang-24   sparse
powerpc64            randconfig-r2306-20261202    gcc-9.5.0  sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261203    gcc-13.5.0
riscv                 randconfig-1001-20261203    gcc-13.5.0
riscv                 randconfig-2000-20261202    clang-21
riscv                 randconfig-2000-20261202    clang-24
riscv                 randconfig-2001-20261202    clang-24
riscv                 randconfig-2002-20261202    clang-24
riscv                 randconfig-2002-20261202    gcc-16.2.0
riscv                 randconfig-2003-20261202    clang-24
riscv                 randconfig-2003-20261202    gcc-10.5.0
riscv                 randconfig-2004-20261202    clang-24
riscv                 randconfig-2005-20261202    clang-24
riscv                 randconfig-2005-20261202    gcc-10.5.0
riscv                 randconfig-2200-20261202    gcc-14.4.0 smatch
riscv                randconfig-r2110-20261202    gcc-16.2.0 cocci
riscv                randconfig-r2302-20261202    clang-18   sparse
s390                              allmodconfig    clang-17
s390                              allmodconfig    clang-24
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261203    gcc-13.5.0
s390                  randconfig-1001-20261203    gcc-13.5.0
s390                  randconfig-2000-20261202    clang-21
s390                  randconfig-2000-20261202    gcc-16.2.0
s390                  randconfig-2001-20261202    clang-20
s390                  randconfig-2001-20261202    clang-21
s390                  randconfig-2002-20261202    clang-21
s390                  randconfig-2002-20261202    gcc-16.2.0
s390                  randconfig-2003-20261202    clang-21
s390                  randconfig-2004-20261202    clang-21
s390                  randconfig-2004-20261202    gcc-8.5.0
s390                  randconfig-2005-20261202    clang-21
s390                  randconfig-2005-20261202    gcc-10.5.0
s390                  randconfig-2200-20261202    gcc-10.5.0 smatch
s390                  randconfig-2200-20261203    clang-17   smatch
s390                 randconfig-r2102-20261202    gcc-14.4.0 cocci
s390                 randconfig-r2107-20261202    gcc-14.4.0 cocci
s390                 randconfig-r2300-20261202    clang-17   sparse
s390                 randconfig-r2300-20261202    gcc-8.5.0  sparse
s390                 randconfig-r2301-20261202    clang-18   sparse
s390                 randconfig-r2305-20261202    gcc-16.2.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                allyesconfig    gcc-16.2.0
sh                                   defconfig    gcc-14
sh                         edosk7760_defconfig    clang-21
sh                    randconfig-1000-20261203    gcc-13.5.0
sh                    randconfig-1001-20261203    gcc-13.5.0
sh                    randconfig-2000-20261202    gcc-16.2.0
sh                    randconfig-2001-20261202    gcc-11.5.0
sh                    randconfig-2001-20261202    gcc-16.2.0
sh                    randconfig-2002-20261202    gcc-16.2.0
sh                    randconfig-2002-20261202    gcc-9.5.0
sh                    randconfig-2003-20261202    gcc-15.3.0
sh                    randconfig-2003-20261202    gcc-16.2.0
sh                    randconfig-2004-20261202    gcc-16.2.0
sh                    randconfig-2004-20261202    gcc-9.5.0
sh                    randconfig-2005-20261202    gcc-11.5.0
sh                    randconfig-2005-20261202    gcc-16.2.0
sh                    randconfig-2200-20261202    gcc-15.3.0 smatch
sh                   randconfig-r2105-20261202    gcc-16.2.0 cocci
sh                   randconfig-r2108-20261202    gcc-14.4.0 cocci
sh                   randconfig-r2308-20261202    gcc-8.5.0  sparse
sh                            se7206_defconfig    gcc-11.5.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261202    gcc-14
sparc                 randconfig-2000-20261202    gcc-16.2.0
sparc                 randconfig-2000-20261203    clang-24
sparc                 randconfig-2001-20261202    gcc-14
sparc                 randconfig-2001-20261202    gcc-8.5.0
sparc                 randconfig-2001-20261203    clang-24
sparc                 randconfig-2200-20261202    gcc-11.5.0 smatch
sparc                 randconfig-2200-20261203    gcc-14.4.0 smatch
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261202    clang-24
sparc64               randconfig-2000-20261202    gcc-14
sparc64               randconfig-2000-20261203    clang-24
sparc64               randconfig-2001-20261202    clang-22
sparc64               randconfig-2001-20261202    gcc-14
sparc64               randconfig-2001-20261203    clang-24
sparc64               randconfig-2200-20261202    gcc-8.5.0  smatch
sparc64              randconfig-r2108-20261203    gcc-13.5.0 cocci
sparc64              randconfig-r2110-20261203    gcc-13.5.0 cocci
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-14
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261202    gcc-14
um                    randconfig-2000-20261203    clang-24
um                    randconfig-2001-20261202    gcc-14
um                    randconfig-2001-20261203    clang-24
um                    randconfig-2200-20261202    gcc-12     smatch
um                    randconfig-2200-20261203    clang-18   smatch
um                   randconfig-r2101-20261202    gcc-14.4.0 cocci
um                   randconfig-r2111-20261202    gcc-14.4.0 cocci
um                   randconfig-r2304-20261202    clang-18   sparse
um                   randconfig-r2305-20261202    clang-18   sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261203    gcc-13
x86_64      buildonly-randconfig-1001-20261203    gcc-13
x86_64      buildonly-randconfig-1002-20261203    gcc-13
x86_64      buildonly-randconfig-1003-20261203    gcc-13
x86_64      buildonly-randconfig-1004-20261203    gcc-13
x86_64      buildonly-randconfig-1005-20261203    gcc-13
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-2000-20261202    clang-22
x86_64                randconfig-2001-20261202    clang-22
x86_64                randconfig-2002-20261202    clang-22
x86_64                randconfig-2003-20261202    clang-22
x86_64                randconfig-2004-20261202    clang-22
x86_64                randconfig-2005-20261202    clang-22
x86_64                randconfig-2100-20261202    clang-22   cocci
x86_64                randconfig-2101-20261202    clang-22   cocci
x86_64                randconfig-2101-20261202    gcc-14     cocci
x86_64                randconfig-2102-20261202    clang-22   cocci
x86_64                randconfig-2102-20261202    gcc-14     cocci
x86_64                randconfig-2103-20261202    clang-22   cocci
x86_64                randconfig-2103-20261202    gcc-14     cocci
x86_64                randconfig-2104-20261202    clang-22   cocci
x86_64                randconfig-2105-20261202    clang-22   cocci
x86_64                randconfig-2200-20261202    clang-22   smatch
x86_64                randconfig-2200-20261203    gcc-14     smatch
x86_64                randconfig-2300-20261202    gcc-14     sparse
x86_64                randconfig-2301-20261202    gcc-14     sparse
x86_64                randconfig-2302-20261202    gcc-14     sparse
x86_64               randconfig-r2100-20261202    clang-22   cocci
x86_64               randconfig-r2101-20261202    clang-22   cocci
x86_64               randconfig-r2107-20261203    gcc-13.5.0 cocci
x86_64               randconfig-r2110-20261202    clang-22   cocci
x86_64               randconfig-r2302-20261202    gcc-8.5.0  sparse
x86_64               randconfig-r2309-20261202    gcc-8.5.0  sparse
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-2000-20261202    clang-24
xtensa                randconfig-2000-20261202    gcc-8.5.0
xtensa                randconfig-2001-20261202    clang-24
xtensa                randconfig-2001-20261202    gcc-13.5.0
xtensa                randconfig-2200-20261202    gcc-9.5.0  smatch
xtensa                randconfig-2200-20261203    gcc-12.5.0 smatch
xtensa               randconfig-r2101-20261202    gcc-8.5.0  cocci
xtensa               randconfig-r2310-20261202    gcc-8.5.0  sparse
xtensa               randconfig-r2311-20261202    gcc-9.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

