Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB375606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V4U6s/lM
Received: by kanga.kvack.org (Postfix)
	id F11986B060F; Tue,  1 Dec 2026 21:56:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EE8986B0615; Tue,  1 Dec 2026 21:56:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DD7D96B0635; Tue,  1 Dec 2026 21:56:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9AD3A6B060F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:56:41 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 895C4140183
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:56:40 +0000 (UTC)
X-FDA: 85497530160.11.819C5B3
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	by imf04.hostedemail.com (Postfix) with ESMTP id 83FB440005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:56:37 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="V4U6s/lM";
	spf=pass (imf04.hostedemail.com: domain of lkp@intel.com designates 192.198.163.18 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796180198;
	b=V9VyyMU8c0ElqRBX1ThvQ+37AKwz6cTIq23d4xE0kHvZ2kY+0/IWpbnMKzC+6eW+MsnLHy
	QLsi6uJm3B2g7QKy+2lEHod+5XZM28+gdSc4rs9dbpGwM3pRNLO29yHx4BrB0eCqiuATZ0
	3XQUvXjohRTjQaTRgX8s1MyvhiZNJPg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796180198;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=OtG4J4iKsHzUQQDhF3O0OMA2ZUQGNvHAyGA+m8DJYWA=;
	b=xVnMuLmi6rKh7Er1u71xVhkRvw4cvL9AeAojg1zcigPlH0+JPOlQSr+uRF9pEiKSMrn6+q
	xLoZKLrSlhIOaXfYVt257PQRLy63IY8z5ccLuWAAKWalTAoSnh9xfZhIccWOdl0Vob0sWw
	k2/yKm2xH5E+kwQCMJsZ5MvVkPhlysE=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="V4U6s/lM";
	spf=pass (imf04.hostedemail.com: domain of lkp@intel.com designates 192.198.163.18 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796180197; x=1827716197;
  h=date:from:to:cc:subject:message-id;
  bh=OtG4J4iKsHzUQQDhF3O0OMA2ZUQGNvHAyGA+m8DJYWA=;
  b=V4U6s/lM0yyaPsZ4GzUOXljxP5b3GyS3cMMAoCuR4WYzCSU4NVb9bQdq
   ckfsnWZgEuqOfS25A1fKzjiRguQo2EeOXqfZIDa2GfuutKOp3X3nrEfnZ
   IAvNUfydub5CgwNuUOsEZLiPHtQe5eoAzQzPBDRXfhVzPxVvpIaI90SMk
   7CL/wr/u6LLC0SaoAwvhqIwQUbK3+Ocq7+lDY4fEfMs8Ft3tyPqcknNtD
   bjIbu+ddFPdFnegdgJOJ4RK4qXh/OY0QuDB/XR7aaaIOfwWjZFs4nE6wl
   pEua4eEFT3FHXL5VBr0bNjhdWgyK0Um+ztB1M0kAj4kQo5vsl8gL7nbMB
   A==;
X-CSE-ConnectionGUID: m964FzZyQ8etbvj1D4bjyg==
X-CSE-MsgGUID: BALQOBiWRmCLJC5GlbwtGg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5089447"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5089447"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 18:56:36 -0800
X-CSE-ConnectionGUID: 9Edj+CMwRJS2sfXNWB9cdQ==
X-CSE-MsgGUID: aOxDIK4HQPqzdSRFv9cFgg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13694451"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 01 Dec 2026 18:56:35 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYaWF-00000001eM1-3E4F;
	Wed, 02 Dec 2026 02:56:31 +0000
Date: Wed, 02 Dec 2026 10:56:31 +0800
From: kernel test robot <lkp@intel.com>
To: David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org
Subject: [akpm-mm:mm-new] BUILD SUCCESS
 872ceec1e3caf227655a58f7407a9c8493dcf56f
Message-ID: <20261202105631.Y4F9FxtN-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 83FB440005
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: p8nz94nkiqqmz97x3z9yj3spjf46y8pj
X-HE-Tag: 1796180197-964066
X-HE-Meta: U2FsdGVkX1/lQmmfed5f/U4kTRdmOtA057vhpgHqxHm0O5O1yGxnoD6noOoSFcPYrndG7CmI4V/39tuB/Muy2hAx5B0eoNbfbQW6/6a3FUqaRfPWnxRZ+xm14jgqowz0Axt5vv6MjgmVQvCVx47Fac4DuMzJPPu16doeaorbiwCS+ZhOfDNeQoTSC8tiqXEcK221p8xzm1D2XH+HGguo0pggjvKMs4HdLdbHn7s3+NmEeiA5aMOWYWEPnA6QOxPvt9Y5Su4VPtqz6PX740kPobe66lKvk3mViE2DcIMQ3kxh+GGBeK+PL9VZ1QT4Ht4JDPR42+11x+VMKQjPTNTeScF6b/awCjOBOVNzD8t2YQZWEVawgmAoxFMgwH+d4RRspr77QuPaMulTBgKn92jNEUs3bV8jIgUEb+4pHmRHbdyyp8pqZgd/wSfahwCWGqGDY7GNhjoozCVAEzZ5Nz9Iqq8H1ZxgQsbJ6vMHvn8/dN/8hiBpTxQrBymm0x+8YGymariGi/q11eS9mcbLFYoo97SvtiPKQCkamzfNOF/pbbW1hSpBapmoN0AfuCTeE1jihzfmEZA6CF7bJ4xH0OfICwK9Z3YM9HOveaER1nYzqKH2HeT2OaE1DWrGC7rbpxnT1Xb/K6D9bqKsEmkPvy1SRPdwiB8ZrPNDeFNm04fhxFiQ2Cg58MYo3amp2Y8slt/zdGUO6v5pIrvo+c52o6SYC4MowhNVcFhXf3gEn4lYzP4R/SzBnZi55zABDu8hyhpQb/SGmLA+FKLlNuNlqrvQ51pQnDSmKh3K7GlAYhKwOKxmPohbM3TBB2lJrWA9LcSJuyA61SsjjTxfWwGGYm4/hpcSRvznWDCOXIku6ISOp84FSJWHF2tKUBkuBXSvxlx9PJjDpiSy4NqQHPeq4c9B1g9jyu1rDFGTrkdCgOiJdDG4ktG9T6kClEeallqyNnZhCiEdRTX1ZMY2uTx2cCl
 o7LTkteO
 BNBt93V5bIBOwBkdEg1nmGX+2FZLGLzXI/+k5j6DXB+u6xoaleS4804YESYzC1NOZNLT2IEaOI9qxnCT5axuMxmtR3EfSaFfLbeushO8u3V9HEjBWuxe34fVh5wWB2V8ww8+zXhkRiX4wFc0svCK6MhZr8B8jRY8DcZouZiBR8QmVXcalr6xB0K98pxZ8kPnedC5Gy6+wx8QZAOVvMVqwFkfVUD0q/HI+SmTERnFjnYjPx2gb/nBUYK3jRWIzGAptDve2W5n++sPOEYSx5/64ejeUzfWMYLr3ZnutbcaZ1S2iKhIkMYHuZzVt/ihHUieOXlHxs98VNkvg8Cn1CydjdyqSiOhh/gFxESmlo6kkPysQ8cQH09mNa/Mj59xjyqgrg9ra4pd4jxQu6orD+NLC74D1PazI+Eepy6xaBMxvQaf6mMKhI88oqajbb9nkqn7xSoUoHtBBfjqBSeguEKnRWZgsWtp94ttVkmG6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-new
branch HEAD: 872ceec1e3caf227655a58f7407a9c8493dcf56f  zram: publish streams under lock in zcomp_cpu_up_prepare()

elapsed time: 925m

configs tested: 542
configs skipped: 11

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261201    gcc-14.4.0
alpha                 randconfig-2000-20261201    gcc-8.5.0
alpha                 randconfig-2001-20261201    gcc-8.5.0
alpha                 randconfig-2200-20261201    gcc-16.2.0 smatch
alpha                randconfig-r2100-20261201    gcc-12.5.0 cocci
alpha                randconfig-r2101-20261201    clang-24   cocci
alpha                randconfig-r2103-20261201    gcc-15.3.0 cocci
alpha                randconfig-r2103-20261201    gcc-16.2.0 cocci
alpha                randconfig-r2104-20261201    clang-24   cocci
alpha                randconfig-r2105-20261201    gcc-13.5.0 cocci
alpha                randconfig-r2107-20261201    gcc-8.5.0  cocci
alpha                randconfig-r2300-20261201    gcc-13.5.0 sparse
alpha                randconfig-r2305-20261201    clang-24   sparse
alpha                randconfig-r2306-20261201    gcc-8.5.0  sparse
alpha                randconfig-r2307-20261201    gcc-8.5.0  sparse
alpha                randconfig-r2309-20261201    clang-17   sparse
alpha                randconfig-r2310-20261201    clang-17   sparse
arc                               allmodconfig    gcc-16.2.0
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-2000-20261201    gcc-8.5.0
arc                   randconfig-2001-20261201    gcc-8.5.0
arc                   randconfig-2002-20261201    gcc-10.5.0
arc                   randconfig-2002-20261201    gcc-8.5.0
arc                   randconfig-2003-20261201    gcc-16.2.0
arc                   randconfig-2003-20261201    gcc-8.5.0
arc                   randconfig-2004-20261201    gcc-10.5.0
arc                   randconfig-2004-20261201    gcc-8.5.0
arc                   randconfig-2005-20261201    gcc-16.2.0
arc                   randconfig-2005-20261201    gcc-8.5.0
arc                   randconfig-2200-20261201    gcc-16.2.0 smatch
arc                  randconfig-r2105-20261201    clang-24   cocci
arc                  randconfig-r2107-20261201    gcc-16.2.0 cocci
arc                  randconfig-r2300-20261201    gcc-15.3.0 sparse
arc                  randconfig-r2311-20261201    gcc-10.5.0 sparse
arm                                allnoconfig    clang-17
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    gcc-16.2.0
arm                                  defconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                   randconfig-2000-20261201    gcc-10.5.0
arm                   randconfig-2001-20261201    gcc-10.5.0
arm                   randconfig-2002-20261201    gcc-10.5.0
arm                   randconfig-2200-20261201    clang-24   smatch
arm                  randconfig-r2100-20261201    gcc-13.5.0 cocci
arm                  randconfig-r2101-20261201    gcc-12.5.0 cocci
arm                  randconfig-r2103-20261201    clang-24   cocci
arm                  randconfig-r2106-20261201    gcc-13.5.0 cocci
arm                  randconfig-r2110-20261201    gcc-8.5.0  cocci
arm                  randconfig-r2303-20261201    gcc-10.5.0 sparse
arm                  randconfig-r2304-20261201    gcc-8.5.0  sparse
arm                  randconfig-r2306-20261201    gcc-14.4.0 sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261202    clang-20
arm64                 randconfig-1001-20261202    clang-20
arm64                 randconfig-1002-20261202    clang-20
arm64                 randconfig-1003-20261202    clang-20
arm64                 randconfig-2000-20261201    gcc-10.5.0
arm64                 randconfig-2001-20261201    gcc-10.5.0
arm64                 randconfig-2002-20261201    gcc-10.5.0
arm64                 randconfig-2200-20261201    gcc-8.5.0  smatch
arm64                randconfig-r2103-20261201    gcc-13.5.0 cocci
arm64                randconfig-r2103-20261201    gcc-16.2.0 cocci
arm64                randconfig-r2105-20261201    clang-24   cocci
arm64                randconfig-r2105-20261201    gcc-12.5.0 cocci
arm64                randconfig-r2109-20261201    gcc-16.2.0 cocci
arm64                randconfig-r2109-20261201    gcc-9.5.0  cocci
arm64                randconfig-r2302-20261201    gcc-13.5.0 sparse
arm64                randconfig-r2304-20261201    gcc-14     sparse
arm64                randconfig-r2306-20261201    clang-24   sparse
arm64                randconfig-r2307-20261201    gcc-15.3.0 sparse
arm64                randconfig-r2308-20261201    gcc-10.5.0 sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261202    clang-20
csky                  randconfig-1001-20261202    clang-20
csky                  randconfig-2000-20261201    clang-22
csky                  randconfig-2000-20261201    gcc-16.2.0
csky                  randconfig-2001-20261201    clang-22
csky                  randconfig-2001-20261201    gcc-16.2.0
csky                  randconfig-2200-20261201    gcc-16.2.0 smatch
csky                 randconfig-r2101-20261201    gcc-13.5.0 cocci
csky                 randconfig-r2103-20261201    gcc-16.2.0 cocci
csky                 randconfig-r2107-20261201    gcc-9.5.0  cocci
csky                 randconfig-r2109-20261201    gcc-8.5.0  cocci
csky                 randconfig-r2109-20261201    gcc-9.5.0  cocci
csky                 randconfig-r2111-20261201    gcc-8.5.0  cocci
csky                 randconfig-r2300-20261201    clang-24   sparse
csky                 randconfig-r2302-20261201    clang-24   sparse
csky                 randconfig-r2302-20261201    gcc-15.3.0 sparse
hexagon                           allmodconfig    clang-24
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    clang-24
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    clang-24
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261201    clang-24
hexagon               randconfig-1001-20261201    clang-17
hexagon               randconfig-2000-20261201    clang-18
hexagon               randconfig-2000-20261201    clang-22
hexagon               randconfig-2001-20261201    clang-22
hexagon               randconfig-2200-20261201    clang-24   smatch
hexagon              randconfig-r2108-20261201    gcc-9.5.0  cocci
hexagon              randconfig-r2111-20261201    gcc-9.5.0  cocci
hexagon              randconfig-r2302-20261201    gcc-10.5.0 sparse
hexagon              randconfig-r2308-20261201    gcc-8.5.0  sparse
hexagon              randconfig-r2309-20261201    gcc-10.5.0 sparse
hexagon              randconfig-r2310-20261201    gcc-8.5.0  sparse
i386                              allmodconfig    gcc-14
i386                               allnoconfig    gcc-14
i386                               allnoconfig    gcc-16.2.0
i386                                 defconfig    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261202    gcc-14
i386                  randconfig-1001-20261202    gcc-14
i386                  randconfig-1002-20261202    gcc-14
i386                  randconfig-1003-20261202    gcc-14
i386                  randconfig-1004-20261202    gcc-14
i386                  randconfig-1005-20261202    gcc-14
i386                  randconfig-1006-20261202    gcc-14
i386                  randconfig-2000-20261201    gcc-14
i386                  randconfig-2001-20261201    gcc-14
i386                  randconfig-2002-20261201    gcc-14
i386                  randconfig-2003-20261201    gcc-14
i386                  randconfig-2004-20261201    gcc-14
i386                  randconfig-2005-20261201    gcc-14
i386                  randconfig-2100-20261201    gcc-14     cocci
i386                  randconfig-2101-20261201    gcc-14     cocci
i386                  randconfig-2102-20261201    gcc-14     cocci
i386                  randconfig-2103-20261201    gcc-14     cocci
i386                  randconfig-2104-20261201    gcc-14     cocci
i386                  randconfig-2105-20261201    gcc-14     cocci
i386                  randconfig-2300-20261201    clang-22   sparse
i386                  randconfig-2301-20261201    clang-22   sparse
i386                  randconfig-2302-20261201    clang-22   sparse
i386                 randconfig-r2102-20261201    clang-24   cocci
i386                 randconfig-r2102-20261201    gcc-14     cocci
i386                 randconfig-r2104-20261201    gcc-13.5.0 cocci
i386                 randconfig-r2300-20261201    gcc-16.2.0 sparse
i386                 randconfig-r2303-20261201    gcc-8.5.0  sparse
i386                 randconfig-r2305-20261201    gcc-10.5.0 sparse
i386                 randconfig-r2305-20261201    gcc-14     sparse
i386                 randconfig-r2307-20261201    clang-24   sparse
i386                 randconfig-r2309-20261201    clang-22   sparse
i386                 randconfig-r2309-20261201    gcc-8.5.0  sparse
loongarch                         allmodconfig    clang-19
loongarch                          allnoconfig    clang-20
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261201    clang-21
loongarch             randconfig-1001-20261201    clang-24
loongarch             randconfig-2000-20261201    gcc-13.5.0
loongarch             randconfig-2000-20261201    gcc-16.2.0
loongarch             randconfig-2001-20261201    gcc-16.2.0
loongarch             randconfig-2200-20261201    clang-19   smatch
loongarch            randconfig-r2100-20261201    gcc-11.5.0 cocci
loongarch            randconfig-r2100-20261201    gcc-15.3.0 cocci
loongarch            randconfig-r2110-20261201    gcc-8.5.0  cocci
loongarch            randconfig-r2111-20261201    gcc-16.2.0 cocci
loongarch            randconfig-r2301-20261201    gcc-13.5.0 sparse
loongarch            randconfig-r2302-20261201    gcc-16.2.0 sparse
loongarch            randconfig-r2307-20261201    gcc-10.5.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    gcc-16.2.0
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261201    gcc-15.3.0
m68k                  randconfig-2000-20261201    gcc-8.5.0
m68k                  randconfig-2001-20261201    gcc-8.5.0
m68k                  randconfig-2200-20261201    gcc-9.5.0  smatch
m68k                 randconfig-r2102-20261201    gcc-16.2.0 cocci
m68k                 randconfig-r2103-20261201    clang-24   cocci
m68k                 randconfig-r2109-20261201    gcc-8.5.0  cocci
m68k                 randconfig-r2110-20261201    gcc-16.2.0 cocci
m68k                 randconfig-r2303-20261201    gcc-10.5.0 sparse
m68k                 randconfig-r2307-20261201    gcc-14.4.0 sparse
m68k                 randconfig-r2310-20261201    gcc-15.3.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261201    gcc-10.5.0
microblaze            randconfig-2000-20261201    gcc-8.5.0
microblaze            randconfig-2001-20261201    gcc-8.5.0
microblaze            randconfig-2200-20261201    gcc-12.5.0 smatch
microblaze           randconfig-r2101-20261201    gcc-14     cocci
microblaze           randconfig-r2101-20261201    gcc-16.2.0 cocci
microblaze           randconfig-r2102-20261201    gcc-15.3.0 cocci
microblaze           randconfig-r2107-20261201    gcc-16.2.0 cocci
microblaze           randconfig-r2110-20261201    gcc-9.5.0  cocci
microblaze           randconfig-r2300-20261201    gcc-10.5.0 sparse
microblaze           randconfig-r2301-20261201    gcc-10.5.0 sparse
microblaze           randconfig-r2302-20261201    gcc-10.5.0 sparse
microblaze           randconfig-r2306-20261201    gcc-10.5.0 sparse
microblaze           randconfig-r2306-20261201    gcc-15.3.0 sparse
microblaze           randconfig-r2306-20261201    gcc-8.5.0  sparse
microblaze           randconfig-r2310-20261201    gcc-10.5.0 sparse
microblaze           randconfig-r2311-20261201    gcc-8.5.0  sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                  randconfig-2000-20261201    gcc-16.2.0
mips                  randconfig-2001-20261201    gcc-16.2.0
mips                  randconfig-2002-20261201    gcc-16.2.0
mips                  randconfig-2200-20261201    clang-24   smatch
mips                 randconfig-r2106-20261201    gcc-9.5.0  cocci
mips                 randconfig-r2108-20261201    gcc-16.2.0 cocci
mips                 randconfig-r2111-20261201    gcc-16.2.0 cocci
mips                 randconfig-r2300-20261201    gcc-15.3.0 sparse
mips                 randconfig-r2304-20261201    clang-24   sparse
mips                 randconfig-r2306-20261201    clang-17   sparse
mips                 randconfig-r2310-20261201    gcc-8.5.0  sparse
nios2                             allmodconfig    clang-20
nios2                             allmodconfig    gcc-11.5.0
nios2                              allnoconfig    clang-24
nios2                              allnoconfig    gcc-11.5.0
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261201    gcc-9.5.0
nios2                 randconfig-1001-20261201    gcc-11.5.0
nios2                 randconfig-2000-20261201    gcc-11.5.0
nios2                 randconfig-2000-20261201    gcc-16.2.0
nios2                 randconfig-2001-20261201    gcc-16.2.0
nios2                 randconfig-2001-20261201    gcc-8.5.0
nios2                 randconfig-2200-20261201    gcc-8.5.0  smatch
nios2                randconfig-r2100-20261201    clang-24   cocci
nios2                randconfig-r2101-20261201    gcc-16.2.0 cocci
nios2                randconfig-r2104-20261201    gcc-11.5.0 cocci
nios2                randconfig-r2104-20261201    gcc-14     cocci
nios2                randconfig-r2104-20261201    gcc-15.3.0 cocci
nios2                randconfig-r2107-20261201    gcc-13.5.0 cocci
nios2                randconfig-r2108-20261201    gcc-8.5.0  cocci
nios2                randconfig-r2111-20261201    gcc-8.5.0  cocci
nios2                randconfig-r2304-20261201    gcc-10.5.0 sparse
nios2                randconfig-r2307-20261201    gcc-11.5.0 sparse
nios2                randconfig-r2310-20261201    gcc-8.5.0  sparse
openrisc                          allmodconfig    clang-20
openrisc                          allmodconfig    gcc-16.2.0
openrisc                           allnoconfig    clang-24
openrisc                           allnoconfig    gcc-16.2.0
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261201    gcc-16.2.0
openrisc              randconfig-2001-20261201    gcc-16.2.0
openrisc              randconfig-2002-20261201    gcc-16.2.0
openrisc              randconfig-2200-20261201    gcc-16.2.0 smatch
openrisc             randconfig-r2100-20261201    gcc-13.5.0 cocci
openrisc             randconfig-r2102-20261201    clang-24   cocci
openrisc             randconfig-r2102-20261201    gcc-12.5.0 cocci
openrisc             randconfig-r2104-20261201    gcc-16.2.0 cocci
openrisc             randconfig-r2105-20261201    gcc-11.5.0 cocci
openrisc             randconfig-r2105-20261201    gcc-13.5.0 cocci
openrisc             randconfig-r2106-20261201    gcc-9.5.0  cocci
openrisc             randconfig-r2109-20261201    gcc-16.2.0 cocci
openrisc             randconfig-r2110-20261201    gcc-16.2.0 cocci
openrisc             randconfig-r2111-20261201    gcc-9.5.0  cocci
openrisc             randconfig-r2302-20261201    gcc-14     sparse
openrisc             randconfig-r2302-20261201    gcc-15.3.0 sparse
openrisc             randconfig-r2308-20261201    clang-17   sparse
openrisc             randconfig-r2309-20261201    clang-24   sparse
openrisc             randconfig-r2310-20261201    gcc-14.4.0 sparse
openrisc             randconfig-r2311-20261201    clang-24   sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                             allnoconfig    gcc-16.2.0
parisc                            allyesconfig    clang-17
parisc                            allyesconfig    gcc-16.2.0
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261202    gcc-11.5.0
parisc                randconfig-1001-20261202    gcc-11.5.0
parisc                randconfig-2000-20261201    gcc-16.2.0
parisc                randconfig-2001-20261201    gcc-16.2.0
parisc                randconfig-2001-20261201    gcc-8.5.0
parisc                randconfig-2200-20261201    gcc-10.5.0 smatch
parisc               randconfig-r2100-20261201    gcc-16.2.0 cocci
parisc               randconfig-r2101-20261201    clang-24   cocci
parisc               randconfig-r2101-20261201    gcc-16.2.0 cocci
parisc               randconfig-r2102-20261201    gcc-16.2.0 cocci
parisc               randconfig-r2108-20261201    gcc-8.5.0  cocci
parisc               randconfig-r2303-20261201    gcc-15.3.0 sparse
parisc               randconfig-r2305-20261201    gcc-10.5.0 sparse
parisc               randconfig-r2305-20261201    gcc-13.5.0 sparse
parisc               randconfig-r2306-20261201    gcc-8.5.0  sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                            allnoconfig    gcc-16.2.0
powerpc               randconfig-1000-20261202    gcc-11.5.0
powerpc               randconfig-1001-20261202    gcc-11.5.0
powerpc               randconfig-2000-20261201    clang-24
powerpc               randconfig-2000-20261201    gcc-8.5.0
powerpc               randconfig-2001-20261201    clang-24
powerpc               randconfig-2001-20261201    gcc-8.5.0
powerpc               randconfig-2002-20261201    clang-19
powerpc               randconfig-2002-20261201    clang-24
powerpc               randconfig-2200-20261201    gcc-13.5.0 smatch
powerpc              randconfig-r2103-20261201    gcc-13.5.0 cocci
powerpc              randconfig-r2106-20261201    gcc-8.5.0  cocci
powerpc              randconfig-r2110-20261201    gcc-8.5.0  cocci
powerpc              randconfig-r2301-20261201    clang-24   sparse
powerpc              randconfig-r2305-20261201    gcc-15.3.0 sparse
powerpc              randconfig-r2310-20261201    clang-24   sparse
powerpc              randconfig-r2311-20261201    gcc-8.5.0  sparse
powerpc64             randconfig-1000-20261202    gcc-11.5.0
powerpc64             randconfig-1001-20261202    gcc-11.5.0
powerpc64             randconfig-2000-20261201    clang-24
powerpc64             randconfig-2001-20261201    clang-24
powerpc64             randconfig-2001-20261201    gcc-11.5.0
powerpc64             randconfig-2002-20261201    clang-24
powerpc64             randconfig-2002-20261201    gcc-10.5.0
powerpc64             randconfig-2200-20261201    gcc-15.3.0 smatch
powerpc64            randconfig-r2100-20261201    clang-24   cocci
powerpc64            randconfig-r2108-20261201    gcc-8.5.0  cocci
powerpc64            randconfig-r2109-20261201    gcc-8.5.0  cocci
powerpc64            randconfig-r2303-20261201    clang-24   sparse
powerpc64            randconfig-r2304-20261201    gcc-10.5.0 sparse
powerpc64            randconfig-r2307-20261201    gcc-8.5.0  sparse
powerpc64            randconfig-r2308-20261201    gcc-8.5.0  sparse
powerpc64            randconfig-r2311-20261201    gcc-15.3.0 sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                              allnoconfig    gcc-16.2.0
riscv                             allyesconfig    clang-24
riscv                                defconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261201    gcc-16.2.0
riscv                 randconfig-1001-20261201    gcc-14.4.0
riscv                 randconfig-2000-20261201    gcc-8.5.0
riscv                 randconfig-2001-20261201    gcc-8.5.0
riscv                 randconfig-2002-20261201    gcc-8.5.0
riscv                 randconfig-2003-20261201    gcc-8.5.0
riscv                 randconfig-2004-20261201    gcc-8.5.0
riscv                 randconfig-2005-20261201    gcc-8.5.0
riscv                 randconfig-2200-20261201    gcc-8.5.0  smatch
riscv                randconfig-r2102-20261201    gcc-13.5.0 cocci
riscv                randconfig-r2104-20261201    gcc-13.5.0 cocci
riscv                randconfig-r2104-20261201    gcc-16.2.0 cocci
riscv                randconfig-r2108-20261201    gcc-13.5.0 cocci
riscv                randconfig-r2301-20261201    gcc-8.5.0  sparse
riscv                randconfig-r2303-20261201    gcc-13.5.0 sparse
riscv                randconfig-r2305-20261201    gcc-8.5.0  sparse
riscv                randconfig-r2308-20261201    gcc-11.5.0 sparse
riscv                randconfig-r2308-20261201    gcc-14.4.0 sparse
riscv                randconfig-r2309-20261201    gcc-14.4.0 sparse
riscv                randconfig-r2309-20261201    gcc-8.5.0  sparse
riscv                randconfig-r2310-20261201    clang-24   sparse
s390                              allmodconfig    clang-17
s390                              allmodconfig    clang-24
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    clang-18
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261201    clang-24
s390                  randconfig-1001-20261201    clang-17
s390                  randconfig-2000-20261201    clang-24
s390                  randconfig-2000-20261201    gcc-8.5.0
s390                  randconfig-2001-20261201    clang-24
s390                  randconfig-2001-20261201    gcc-13.5.0
s390                  randconfig-2002-20261201    clang-24
s390                  randconfig-2002-20261201    gcc-8.5.0
s390                  randconfig-2003-20261201    clang-24
s390                  randconfig-2004-20261201    clang-17
s390                  randconfig-2004-20261201    clang-24
s390                  randconfig-2005-20261201    clang-18
s390                  randconfig-2005-20261201    clang-24
s390                  randconfig-2200-20261201    clang-19   smatch
s390                 randconfig-r2100-20261201    gcc-16.2.0 cocci
s390                 randconfig-r2104-20261201    gcc-12.5.0 cocci
s390                 randconfig-r2105-20261201    gcc-15.3.0 cocci
s390                 randconfig-r2105-20261201    gcc-16.2.0 cocci
s390                 randconfig-r2107-20261201    gcc-8.5.0  cocci
s390                 randconfig-r2108-20261201    gcc-16.2.0 cocci
s390                 randconfig-r2108-20261201    gcc-9.5.0  cocci
s390                 randconfig-r2110-20261201    gcc-9.5.0  cocci
s390                 randconfig-r2301-20261201    gcc-15.3.0 sparse
s390                 randconfig-r2302-20261201    gcc-8.5.0  sparse
s390                 randconfig-r2303-20261201    gcc-16.2.0 sparse
s390                 randconfig-r2304-20261201    gcc-13.5.0 sparse
s390                 randconfig-r2304-20261201    gcc-15.3.0 sparse
s390                 randconfig-r2306-20261201    gcc-11.5.0 sparse
s390                 randconfig-r2306-20261201    gcc-8.5.0  sparse
s390                 randconfig-r2308-20261201    gcc-8.5.0  sparse
s390                 randconfig-r2309-20261201    gcc-11.5.0 sparse
s390                 randconfig-r2309-20261201    gcc-8.5.0  sparse
s390                 randconfig-r2310-20261201    gcc-11.5.0 sparse
s390                 randconfig-r2311-20261201    clang-17   sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                 allnoconfig    gcc-16.2.0
sh                                allyesconfig    clang-17
sh                                allyesconfig    gcc-16.2.0
sh                                   defconfig    gcc-14
sh                                   defconfig    gcc-16.2.0
sh                    randconfig-1000-20261201    gcc-16.2.0
sh                    randconfig-1001-20261201    gcc-16.2.0
sh                    randconfig-2000-20261201    gcc-14.4.0
sh                    randconfig-2001-20261201    gcc-14.4.0
sh                    randconfig-2001-20261201    gcc-16.2.0
sh                    randconfig-2002-20261201    gcc-10.5.0
sh                    randconfig-2002-20261201    gcc-14.4.0
sh                    randconfig-2003-20261201    gcc-14.4.0
sh                    randconfig-2003-20261201    gcc-16.2.0
sh                    randconfig-2004-20261201    gcc-14.4.0
sh                    randconfig-2004-20261201    gcc-16.2.0
sh                    randconfig-2005-20261201    gcc-14.4.0
sh                    randconfig-2005-20261201    gcc-16.2.0
sh                    randconfig-2200-20261201    gcc-16.2.0 smatch
sh                   randconfig-r2103-20261201    gcc-11.5.0 cocci
sh                   randconfig-r2103-20261201    gcc-14     cocci
sh                   randconfig-r2104-20261201    clang-24   cocci
sh                   randconfig-r2105-20261201    gcc-16.2.0 cocci
sh                   randconfig-r2106-20261201    gcc-9.5.0  cocci
sh                   randconfig-r2107-20261201    gcc-9.5.0  cocci
sh                   randconfig-r2108-20261201    gcc-9.5.0  cocci
sh                   randconfig-r2110-20261201    gcc-13.5.0 cocci
sh                   randconfig-r2111-20261201    gcc-8.5.0  cocci
sparc                              allnoconfig    clang-24
sparc                              allnoconfig    gcc-16.2.0
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261202    gcc-16.2.0
sparc                 randconfig-1001-20261202    gcc-8.5.0
sparc                 randconfig-2000-20261201    gcc-13
sparc                 randconfig-2000-20261201    gcc-8.5.0
sparc                 randconfig-2001-20261201    gcc-13
sparc                 randconfig-2001-20261201    gcc-16.2.0
sparc                 randconfig-2200-20261201    gcc-8.5.0  smatch
sparc                randconfig-r2101-20261201    gcc-11.5.0 cocci
sparc                randconfig-r2103-20261201    gcc-12.5.0 cocci
sparc                randconfig-r2106-20261201    gcc-16.2.0 cocci
sparc                randconfig-r2300-20261201    gcc-8.5.0  sparse
sparc                randconfig-r2301-20261201    gcc-15.3.0 sparse
sparc                randconfig-r2305-20261201    gcc-16.2.0 sparse
sparc                randconfig-r2307-20261201    gcc-8.5.0  sparse
sparc                randconfig-r2310-20261201    gcc-8.5.0  sparse
sparc                randconfig-r2311-20261201    gcc-14.4.0 sparse
sparc                randconfig-r2311-20261201    gcc-8.5.0  sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    clang-24
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261202    clang-21
sparc64               randconfig-1001-20261202    gcc-9.5.0
sparc64               randconfig-2000-20261201    gcc-11.5.0
sparc64               randconfig-2000-20261201    gcc-13
sparc64               randconfig-2001-20261201    clang-24
sparc64               randconfig-2001-20261201    gcc-13
sparc64               randconfig-2200-20261201    gcc-9.5.0  smatch
sparc64              randconfig-r2100-20261201    gcc-14     cocci
sparc64              randconfig-r2102-20261201    gcc-11.5.0 cocci
sparc64              randconfig-r2110-20261201    gcc-9.5.0  cocci
sparc64              randconfig-r2301-20261201    gcc-14     sparse
sparc64              randconfig-r2304-20261201    gcc-15.3.0 sparse
sparc64              randconfig-r2304-20261201    gcc-16.2.0 sparse
sparc64              randconfig-r2307-20261201    clang-17   sparse
sparc64              randconfig-r2308-20261201    gcc-15.3.0 sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-14
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    clang-24
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261202    clang-24
um                    randconfig-1001-20261202    gcc-13
um                    randconfig-2000-20261201    clang-17
um                    randconfig-2000-20261201    gcc-13
um                    randconfig-2001-20261201    gcc-13
um                    randconfig-2200-20261201    gcc-14     smatch
um                   randconfig-r2101-20261201    gcc-13.5.0 cocci
um                   randconfig-r2106-20261201    gcc-8.5.0  cocci
um                   randconfig-r2109-20261201    gcc-13.5.0 cocci
um                   randconfig-r2111-20261201    gcc-13.5.0 cocci
um                   randconfig-r2111-20261201    gcc-9.5.0  cocci
um                   randconfig-r2300-20261201    gcc-10.5.0 sparse
um                   randconfig-r2303-20261201    gcc-14     sparse
um                            x86_64_defconfig    clang-24
um                            x86_64_defconfig    gcc-14
x86_64                             allnoconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64      buildonly-randconfig-1000-20261202    gcc-14
x86_64      buildonly-randconfig-1001-20261202    gcc-14
x86_64      buildonly-randconfig-1002-20261202    gcc-14
x86_64      buildonly-randconfig-1003-20261202    gcc-14
x86_64      buildonly-randconfig-1004-20261202    gcc-14
x86_64      buildonly-randconfig-1005-20261202    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-2000-20261201    gcc-14
x86_64                randconfig-2001-20261201    gcc-14
x86_64                randconfig-2002-20261201    gcc-14
x86_64                randconfig-2003-20261201    gcc-14
x86_64                randconfig-2004-20261201    gcc-14
x86_64                randconfig-2005-20261201    gcc-14
x86_64                randconfig-2100-20261201    clang-22   cocci
x86_64                randconfig-2101-20261201    clang-22   cocci
x86_64                randconfig-2102-20261201    clang-22   cocci
x86_64                randconfig-2103-20261201    clang-22   cocci
x86_64                randconfig-2104-20261201    clang-22   cocci
x86_64                randconfig-2105-20261201    clang-22   cocci
x86_64                randconfig-2200-20261201    gcc-14     smatch
x86_64                randconfig-2300-20261201    clang-22   sparse
x86_64                randconfig-2301-20261201    clang-22   sparse
x86_64                randconfig-2302-20261201    clang-22   sparse
x86_64               randconfig-r2100-20261201    gcc-16.2.0 cocci
x86_64               randconfig-r2105-20261201    gcc-14     cocci
x86_64               randconfig-r2300-20261201    gcc-14     sparse
x86_64               randconfig-r2303-20261201    gcc-15.3.0 sparse
x86_64               randconfig-r2308-20261201    clang-24   sparse
x86_64               randconfig-r2309-20261201    gcc-15.3.0 sparse
x86_64               randconfig-r2311-20261201    gcc-11.5.0 sparse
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
xtensa                             allnoconfig    gcc-16.2.0
xtensa                            allyesconfig    clang-20
xtensa                            allyesconfig    gcc-16.2.0
xtensa                randconfig-1000-20261202    gcc-16.2.0
xtensa                randconfig-1001-20261202    gcc-14.4.0
xtensa                randconfig-2000-20261201    clang-22
xtensa                randconfig-2000-20261201    gcc-12.5.0
xtensa                randconfig-2001-20261201    clang-22
xtensa                randconfig-2200-20261201    gcc-10.5.0 smatch
xtensa               randconfig-r2101-20261201    gcc-15.3.0 cocci
xtensa               randconfig-r2102-20261201    gcc-13.5.0 cocci
xtensa               randconfig-r2102-20261201    gcc-16.2.0 cocci
xtensa               randconfig-r2104-20261201    gcc-16.2.0 cocci
xtensa               randconfig-r2301-20261201    gcc-16.2.0 sparse
xtensa               randconfig-r2305-20261201    gcc-15.3.0 sparse
xtensa               randconfig-r2309-20261201    gcc-8.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

