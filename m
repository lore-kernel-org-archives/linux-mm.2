Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EAEB9606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 08:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YYmH8qqM
Received: by kanga.kvack.org (Postfix)
	id F396E6B00EF; Sat, 12 Dec 2026 03:00:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EEADA6B05B1; Sat, 12 Dec 2026 03:00:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DDA1D6B05B2; Sat, 12 Dec 2026 03:00:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 98C7C6B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 03:00:56 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C8360C0C1A
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 08:00:55 +0000 (UTC)
X-FDA: 85534584870.30.AF4A03B
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	by imf29.hostedemail.com (Postfix) with ESMTP id D3661120005
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 08:00:52 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=YYmH8qqM;
	spf=pass (imf29.hostedemail.com: domain of lkp@intel.com designates 198.175.65.20 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797062454;
	b=e0tjqCxu5XyLCVM5aLXDNa++2MS0V0+Glg5p8NtcXgBL154ASaLGK4EARwE6sDnZwa2z0s
	U/jXHGnEpWtkVFXUAGzrV4QKuo/cn06szyiss3rIiF7QP2WWwZR2GkUpHrVvvl2XHP91b2
	9egqnglyNmbMgSnqkILSDW59mpYXHFk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797062454;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=MyA3z++HJ3NWotyvim+e9blCCWUlLm4vh0QMq69AQg4=;
	b=QL6zaTxGlcb4hFun0rc7N82EoFvNGsScgEEgFY2RyT4ovsn1KrrIZeZCNj88rAZ+kNX6xT
	a7D0geyMXlfvY/2B7kwB4XLGUTPNM2PcjKuTu77qdHFMp8UtzSiGvX5IOfmJWX6MQY6Oqw
	1+WXjJFKAuxy9DNoG05t+G64b5WqeD4=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=YYmH8qqM;
	spf=pass (imf29.hostedemail.com: domain of lkp@intel.com designates 198.175.65.20 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797062453; x=1828598453;
  h=date:from:to:cc:subject:message-id;
  bh=MyA3z++HJ3NWotyvim+e9blCCWUlLm4vh0QMq69AQg4=;
  b=YYmH8qqM0Br1dyXb9a5TF9eFtM/S1VeH7gBmQnfHzBZpoEQ+2ZxxavN9
   a595VSsiYuTnD7Hy2srd+yK8hYQ5PalrcWXchjoX+rpP6EWMdXulCTqcB
   unhfpKclZYn7PfxN2Ng8jT3X+nA7SLfxgeUAJrRmiuI+KAWju3FCbvVj7
   yHosdzHzf5QVihMi9EHXVPd/Wk+Wpx3+BOGSv90gbZdFfwOFwOIIhYr2m
   iPQAXMo6pgD83VanefV/Tx3dQGole+dx8sBzkwbaUtPHKT2kcTr9FaTw6
   I41FakR2qN16m3uH9ZNNsNP+/iDi2hTJK/j8XNIWeplrGVT2glTqpku8q
   A==;
X-CSE-ConnectionGUID: oH16cHwpTCiA/SUslcSaUQ==
X-CSE-MsgGUID: XCaKPmo1RIaTHbGJzz+u3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6121414"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6121414"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 00:00:52 -0800
X-CSE-ConnectionGUID: Yyoc+d7dRQC2Z6FhCv6Csw==
X-CSE-MsgGUID: C188YzdMTpSloV5oU4IAEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16079742"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 12 Dec 2026 00:00:50 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcI2B-00000000CLX-2NG4;
	Sat, 12 Dec 2026 08:00:47 +0000
Date: Sat, 12 Dec 2026 16:00:27 +0800
From: kernel test robot <lkp@intel.com>
To: David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org
Subject: [akpm-mm:mm-new] BUILD SUCCESS
 4c0a6ba4032362f1949e83fdf882d2d288379080
Message-ID: <20261212160027.4CGhWbRp-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Stat-Signature: 5muey6daa1f546kziipn6qz4bawwm1up
X-Rspam-User:
X-Rspamd-Queue-Id: D3661120005
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797062452-329684
X-HE-Meta: U2FsdGVkX19ePUxvMCjpN26tiEPoB/DsGfqUwUEQN6TuRBB727JH+ExJSJtx/BSJhKEuIisplxZoiQLTff8HL+YuOKmJg7WOBFYl3nMfP3l1lzqgJtThw9nANoiEaubSPRodMMd9+bZ8Pqq5C8ZJb/JLAKxOrUCUlBwNK0ChYImIeJPy5BGM2SDZxRTpkbnGz9JXr7Ub6mDSb0VNBWiyWNxzpEIgAZ0LTFjfWx3OYO4Z5EQFhw3e3iC71YAYlHZovE99eLM46Q9jJJIhQpYdkFSBUoIxn//3WH3njQIhVKxwIO+UQyFr/k8hnSK3KnxtXnXLthbQsDnphn6CD7bTtHGKw1VsBcbYKS6x+Yaxx4hTPD3AkKOzD5u1/jc/VBJjjFWme3sgutFfdc84gmFjOTiQ5c707d9Lop/tYt56tJ8OHcDx9nmdRP/XcD8UsJSnpN4TCEgdSQrpikr3iPhArKFnge+5Km7irJth6AaxA7egw1CcI5X7MWODF8n/a4CC3WvfXcy3TPN8ZFFAYg9+DdsQOxdmFdEWmHy4+gVI7FqJa9+iz7Lu6gVfYmvQZ3LezbDOvRlMfW/jeQiuJMXtkr0lnBrU2qI1JmYUMhH0OZfyoLXRja4kHUorbdjLHWqVESMyBLz1XUPcFNLWQcUE/SZ1gX6ZzU1ZaU94XRDNcEV0xXvzIbsJJ805UmWFjOTsqsvHaDOhLDTB55YYsxNqG6SEbgA2RDiTcIl6GO/Bt7K06217reEvJmBUceUWFxvQDPBsI2BwZyTB9rgepfzAAC7fFZ3kT2Fjdz7ASWtV2FQgX+oNJjNAStokGrb63RfxjqTTAmTlDAmNPd7Mwx/HLrKOl64LeE0PSQnZfxpaNI79O/Qz5zcu+o69Ww6YuDNm+IHm2xE50/0NKPm1Wz3ItyBo444o9a0JvcAUATUoQEenMMXUh9mk1VEsqivG8004Ru7NuDaHNXsJ2TqPxCi
 bURj63pN
 d8uabvSA61tUemEUD5KAJ1bgImwB672icu5vVcV71J2wYiK8CttX1uTw3xi9MPdfgUvso4VSlMaqZ0ujmIkZTsg7ZsOWz+OGqTWRF6V3l5n/l2w4Vek6+fFwThzS+nPv65uRAgec3TGTgXgGbss+VlN6rKgsp4tomVjIACe9ngaJd/eS1iPMa/namhYwFAlbicrzLcbp4H2SgUhypC+Hq8wRFcp9VvOy+5kF0h20FoiEzl/gO1ropzcpE0w+OE6iSuJ1qwmEd2OFDCKdVioO8Qc5YJHEdME2Qsdn7W/SC3VHRuUnRynNKLlF5qEPPSOrvqwoM4UQvU7Zsw8KYRLxzUDR7II00IUns+ESQ2IXbdeS5BPHuzyUKHbGIP8rGTtQDIxIfNhfY+EzUvyydCNJxCVCBU1uYxxCgVhFzNqEu+QcWz/gvMeXpPdpYGlH89iqU+P9O98pDXOHwUr82tH18MzBKLZ1DfQA7mA7D
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-new
branch HEAD: 4c0a6ba4032362f1949e83fdf882d2d288379080  mm/hugetlb: use account_new_hugetlb_folio() in add_hugetlb_folio()

elapsed time: 1533m

configs tested: 562
configs skipped: 19

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       allnoconfig    gcc-16.2.0
alpha                      allyesconfig    gcc-16.2.0
alpha                         defconfig    gcc-16.2.0
alpha          randconfig-2000-20261211    gcc-8.5.0
alpha          randconfig-2001-20261211    gcc-8.5.0
alpha          randconfig-2200-20261211    gcc-8.5.0  smatch
alpha         randconfig-r2105-20261211    gcc-14.4.0 cocci
alpha         randconfig-r2109-20261211    clang-22   cocci
alpha         randconfig-r2109-20261211    gcc-8.5.0  cocci
alpha         randconfig-r2308-20261211    gcc-9.5.0  sparse
arc                        allmodconfig    clang-24
arc                        allmodconfig    gcc-16.2.0
arc                         allnoconfig    gcc-16.2.0
arc                    axs101_defconfig    gcc-16.2.0
arc                           defconfig    gcc-16.2.0
arc                   haps_hs_defconfig    gcc-16.2.0
arc            randconfig-2000-20261211    gcc-11.5.0
arc            randconfig-2000-20261211    gcc-8.5.0
arc            randconfig-2001-20261211    gcc-13.5.0
arc            randconfig-2001-20261211    gcc-8.5.0
arc            randconfig-2002-20261211    gcc-8.5.0
arc            randconfig-2003-20261211    gcc-8.5.0
arc            randconfig-2004-20261211    gcc-8.5.0
arc            randconfig-2005-20261211    gcc-8.5.0
arc            randconfig-2006-20261211    clang-19
arc            randconfig-2006-20261211    clang-24
arc            randconfig-2007-20261211    clang-19
arc            randconfig-2007-20261211    clang-24
arc            randconfig-2200-20261211    gcc-9.5.0  smatch
arc           randconfig-r2103-20261211    gcc-14.4.0 cocci
arc           randconfig-r2104-20261211    gcc-14.4.0 cocci
arc           randconfig-r2107-20261211    gcc-8.5.0  cocci
arc           randconfig-r2307-20261211    gcc-16.2.0 sparse
arc           randconfig-r2307-20261211    gcc-8.5.0  sparse
arc                  vdk_hs38_defconfig    clang-24
arm                         allnoconfig    gcc-16.2.0
arm                        allyesconfig    clang-24
arm                           defconfig    clang-24
arm                           defconfig    gcc-16.2.0
arm                    exynos_defconfig    clang-17
arm                integrator_defconfig    clang-24
arm                jornada720_defconfig    clang-24
arm                  keystone_defconfig    gcc-16.2.0
arm             milbeaut_m10v_defconfig    clang-17
arm                  mvebu_v7_defconfig    gcc-16.2.0
arm                     omap1_defconfig    gcc-16.2.0
arm                   orion5x_defconfig    clang-24
arm                    pxa168_defconfig    gcc-16.2.0
arm                      qcom_defconfig    gcc-16.2.0
arm            randconfig-2000-20261211    clang-19
arm            randconfig-2000-20261211    clang-21
arm            randconfig-2000-20261211    clang-24
arm            randconfig-2001-20261211    clang-17
arm            randconfig-2001-20261211    clang-21
arm            randconfig-2001-20261211    clang-24
arm            randconfig-2002-20261211    clang-21
arm            randconfig-2002-20261211    clang-24
arm            randconfig-2002-20261211    gcc-8.5.0
arm            randconfig-2003-20261211    clang-19
arm            randconfig-2003-20261211    clang-24
arm            randconfig-2004-20261211    clang-19
arm            randconfig-2004-20261211    clang-24
arm            randconfig-2005-20261211    clang-19
arm            randconfig-2005-20261211    clang-24
arm            randconfig-2006-20261211    clang-19
arm            randconfig-2006-20261211    clang-24
arm            randconfig-2200-20261211    gcc-8.5.0  smatch
arm           randconfig-r2102-20261211    gcc-8.5.0  cocci
arm           randconfig-r2108-20261211    gcc-8.5.0  cocci
arm           randconfig-r2311-20261211    gcc-9.5.0  sparse
arm              vt8500_v6_v7_defconfig    clang-24
arm64                      alldefconfig    clang-24
arm64                       allnoconfig    gcc-16.2.0
arm64                         defconfig    gcc-16.2.0
arm64          randconfig-2000-20261211    clang-21
arm64          randconfig-2000-20261211    clang-24
arm64          randconfig-2000-20261211    gcc-8.5.0
arm64          randconfig-2001-20261211    clang-21
arm64          randconfig-2001-20261211    clang-24
arm64          randconfig-2002-20261211    clang-17
arm64          randconfig-2002-20261211    clang-21
arm64          randconfig-2002-20261211    clang-24
arm64          randconfig-2003-20261211    gcc-8.5.0
arm64          randconfig-2003-20261211    gcc-9.5.0
arm64          randconfig-2004-20261211    clang-19
arm64          randconfig-2004-20261211    gcc-9.5.0
arm64          randconfig-2005-20261211    clang-24
arm64          randconfig-2005-20261211    gcc-9.5.0
arm64          randconfig-2006-20261211    gcc-12.5.0
arm64          randconfig-2006-20261211    gcc-9.5.0
arm64         randconfig-r2100-20261211    gcc-8.5.0  cocci
arm64         randconfig-r2302-20261211    gcc-12.5.0 sparse
arm64         randconfig-r2303-20261211    gcc-12.5.0 sparse
csky                       allmodconfig    gcc-16.2.0
csky                        allnoconfig    gcc-16.2.0
csky                          defconfig    gcc-16.2.0
csky           randconfig-2000-20261211    gcc-11.5.0
csky           randconfig-2001-20261211    gcc-11.5.0
csky           randconfig-2001-20261211    gcc-9.5.0
csky           randconfig-2002-20261211    gcc-11.5.0
csky           randconfig-2002-20261211    gcc-9.5.0
csky           randconfig-2003-20261211    gcc-9.5.0
csky           randconfig-2200-20261211    gcc-9.5.0  smatch
csky          randconfig-r2101-20261211    clang-20   cocci
csky          randconfig-r2102-20261211    gcc-14.4.0 cocci
csky          randconfig-r2102-20261211    gcc-8.5.0  cocci
csky          randconfig-r2104-20261211    gcc-14.4.0 cocci
csky          randconfig-r2105-20261211    gcc-12.5.0 cocci
csky          randconfig-r2106-20261211    gcc-12.5.0 cocci
csky          randconfig-r2106-20261211    gcc-8.5.0  cocci
csky          randconfig-r2110-20261211    gcc-13.5.0 cocci
csky          randconfig-r2300-20261211    gcc-16.2.0 sparse
hexagon                    allmodconfig    gcc-16.2.0
hexagon                     allnoconfig    gcc-16.2.0
hexagon                       defconfig    clang-24
hexagon                       defconfig    gcc-16.2.0
hexagon        randconfig-2000-20261211    clang-19
hexagon        randconfig-2000-20261211    gcc-11.5.0
hexagon        randconfig-2001-20261211    clang-24
hexagon        randconfig-2001-20261211    gcc-11.5.0
hexagon        randconfig-2002-20261211    clang-24
hexagon        randconfig-2003-20261211    clang-21
hexagon        randconfig-2003-20261211    clang-24
hexagon        randconfig-2200-20261211    clang-17   smatch
hexagon        randconfig-2200-20261211    clang-20   smatch
hexagon       randconfig-r2310-20261211    gcc-9.5.0  sparse
i386                       allmodconfig    clang-22
i386                        allnoconfig    gcc-16.2.0
i386                       allyesconfig    clang-22
i386                          defconfig    clang-22
i386                          defconfig    gcc-16.2.0
i386           randconfig-2000-20261211    clang-22
i386           randconfig-2001-20261211    clang-22
i386           randconfig-2001-20261211    gcc-14
i386           randconfig-2002-20261211    clang-22
i386           randconfig-2003-20261211    clang-22
i386           randconfig-2003-20261211    gcc-14
i386           randconfig-2004-20261211    clang-22
i386           randconfig-2004-20261211    gcc-14
i386           randconfig-2005-20261211    clang-22
i386           randconfig-2006-20261211    clang-22
i386           randconfig-2006-20261211    gcc-14
i386           randconfig-2007-20261211    clang-22
i386           randconfig-2007-20261211    gcc-14
i386           randconfig-2008-20261211    clang-22
i386           randconfig-2008-20261211    gcc-14
i386           randconfig-2009-20261211    gcc-14
i386           randconfig-2010-20261211    gcc-14
i386           randconfig-2011-20261211    gcc-14
i386           randconfig-2012-20261211    gcc-14
i386           randconfig-2100-20261211    clang-22   cocci
i386           randconfig-2100-20261211    clang-23   cocci
i386           randconfig-2100-20261211    gcc-14     cocci
i386           randconfig-2101-20261211    clang-22   cocci
i386           randconfig-2101-20261211    clang-23   cocci
i386           randconfig-2102-20261211    clang-22   cocci
i386           randconfig-2102-20261211    clang-23   cocci
i386           randconfig-2103-20261211    clang-22   cocci
i386           randconfig-2103-20261211    clang-23   cocci
i386           randconfig-2104-20261211    clang-22   cocci
i386           randconfig-2104-20261211    clang-23   cocci
i386           randconfig-2104-20261211    gcc-14     cocci
i386           randconfig-2105-20261211    clang-22   cocci
i386           randconfig-2105-20261211    clang-23   cocci
i386           randconfig-2200-20261211    clang-22   smatch
i386           randconfig-2300-20261211    clang-23   sparse
i386           randconfig-2300-20261211    gcc-14     sparse
i386           randconfig-2301-20261211    clang-23   sparse
i386           randconfig-2301-20261211    gcc-14     sparse
i386           randconfig-2302-20261211    gcc-14     sparse
i386          randconfig-r2105-20261211    clang-20   cocci
i386          randconfig-r2106-20261211    clang-22   cocci
i386          randconfig-r2110-20261211    gcc-12.5.0 cocci
i386          randconfig-r2304-20261211    gcc-14     sparse
i386          randconfig-r2305-20261211    gcc-12.5.0 sparse
i386          randconfig-r2307-20261211    clang-22   sparse
loongarch                   allnoconfig    gcc-16.2.0
loongarch                     defconfig    clang-24
loongarch          loongson64_defconfig    gcc-16.2.0
loongarch      randconfig-2000-20261211    gcc-9.5.0
loongarch      randconfig-2001-20261211    gcc-9.5.0
loongarch      randconfig-2002-20261211    clang-24
loongarch      randconfig-2002-20261211    gcc-16.2.0
loongarch      randconfig-2003-20261211    clang-24
loongarch      randconfig-2003-20261211    gcc-16.2.0
loongarch      randconfig-2200-20261211    clang-21   smatch
loongarch     randconfig-r2100-20261211    gcc-8.5.0  cocci
loongarch     randconfig-r2108-20261211    gcc-11.5.0 cocci
loongarch     randconfig-r2110-20261211    clang-22   cocci
loongarch     randconfig-r2110-20261211    gcc-8.5.0  cocci
loongarch     randconfig-r2302-20261211    clang-17   sparse
loongarch     randconfig-r2302-20261211    gcc-16.2.0 sparse
loongarch     randconfig-r2305-20261211    clang-17   sparse
m68k                       alldefconfig    gcc-16.2.0
m68k                       allmodconfig    gcc-16.2.0
m68k                        allnoconfig    gcc-16.2.0
m68k                       allyesconfig    clang-24
m68k                       allyesconfig    gcc-16.2.0
m68k                          defconfig    clang-24
m68k                 m5282evb_defconfig    gcc-16.2.0
m68k                      q40_defconfig    clang-24
m68k           randconfig-2000-20261211    gcc-8.5.0
m68k           randconfig-2001-20261211    gcc-8.5.0
m68k           randconfig-2200-20261211    gcc-16.2.0 smatch
m68k          randconfig-r2110-20261211    gcc-8.5.0  cocci
m68k          randconfig-r2304-20261211    gcc-16.2.0 sparse
m68k          randconfig-r2311-20261211    gcc-8.5.0  sparse
microblaze                 alldefconfig    gcc-16.2.0
microblaze                  allnoconfig    gcc-16.2.0
microblaze                 allyesconfig    gcc-16.2.0
microblaze                    defconfig    clang-24
microblaze     randconfig-2000-20261211    gcc-8.5.0
microblaze     randconfig-2001-20261211    gcc-8.5.0
microblaze     randconfig-2200-20261211    gcc-9.5.0  smatch
microblaze    randconfig-r2107-20261211    gcc-11.5.0 cocci
microblaze    randconfig-r2108-20261211    gcc-8.5.0  cocci
microblaze    randconfig-r2111-20261211    clang-22   cocci
microblaze    randconfig-r2300-20261211    clang-17   sparse
mips                        allnoconfig    gcc-16.2.0
mips                       allyesconfig    gcc-16.2.0
mips               cu1000-neo_defconfig    clang-20
mips               cu1830-neo_defconfig    gcc-16.2.0
mips                    eyeq5_defconfig    clang-20
mips                    eyeq6_defconfig    clang-24
mips               eyeq6lplus_defconfig    clang-24
mips                     gcw0_defconfig    clang-24
mips                     gcw0_defconfig    gcc-16.2.0
mips                 lemote2f_defconfig    clang-24
mips                maltasmvp_defconfig    gcc-16.2.0
mips           randconfig-2000-20261211    gcc-13.5.0
mips           randconfig-2000-20261211    gcc-15.3.0
mips           randconfig-2001-20261211    gcc-15.3.0
mips           randconfig-2002-20261211    gcc-13.5.0
mips           randconfig-2002-20261211    gcc-15.3.0
mips           randconfig-2200-20261211    clang-18   smatch
mips           randconfig-2200-20261211    clang-24   smatch
mips          randconfig-r2100-20261211    gcc-14.4.0 cocci
mips          randconfig-r2100-20261211    gcc-8.5.0  cocci
mips          randconfig-r2101-20261211    gcc-8.5.0  cocci
mips          randconfig-r2307-20261211    gcc-8.5.0  sparse
mips          randconfig-r2308-20261211    gcc-10.5.0 sparse
mips          randconfig-r2310-20261211    gcc-9.5.0  sparse
mips          randconfig-r2311-20261211    gcc-15.3.0 sparse
mips                  vocore2_defconfig    clang-20
nios2                      allmodconfig    clang-20
nios2                       allnoconfig    clang-19
nios2                       allnoconfig    clang-24
nios2                         defconfig    clang-24
nios2          randconfig-2000-20261211    gcc-9.5.0
nios2          randconfig-2001-20261211    gcc-9.5.0
nios2          randconfig-2002-20261211    clang-24
nios2          randconfig-2002-20261211    gcc-8.5.0
nios2          randconfig-2003-20261211    clang-24
nios2          randconfig-2003-20261211    gcc-9.5.0
nios2          randconfig-2200-20261211    gcc-8.5.0  smatch
nios2         randconfig-r2101-20261211    gcc-14.4.0 cocci
nios2         randconfig-r2105-20261211    gcc-14.4.0 cocci
nios2         randconfig-r2300-20261211    gcc-12.5.0 sparse
nios2         randconfig-r2301-20261211    gcc-12.5.0 sparse
nios2         randconfig-r2303-20261211    gcc-9.5.0  sparse
nios2         randconfig-r2311-20261211    gcc-16.2.0 sparse
openrisc                   allmodconfig    clang-20
openrisc                    allnoconfig    clang-19
openrisc                    allnoconfig    clang-24
openrisc                      defconfig    gcc-16.2.0
openrisc       randconfig-2000-20261211    gcc-15.3.0
openrisc       randconfig-2001-20261211    gcc-15.3.0
openrisc       randconfig-2001-20261211    gcc-16.2.0
openrisc       randconfig-2002-20261211    gcc-15.3.0
openrisc       randconfig-2200-20261211    gcc-9.5.0  smatch
openrisc      randconfig-r2107-20261211    clang-22   cocci
openrisc      randconfig-r2109-20261211    gcc-11.5.0 cocci
openrisc      randconfig-r2306-20261211    gcc-8.5.0  sparse
openrisc      randconfig-r2311-20261211    gcc-9.5.0  sparse
parisc                      allnoconfig    clang-19
parisc                      allnoconfig    clang-24
parisc                     allyesconfig    clang-17
parisc                     allyesconfig    clang-24
parisc                     allyesconfig    gcc-16.2.0
parisc                        defconfig    gcc-16.2.0
parisc         randconfig-2000-20261211    gcc-9.5.0
parisc         randconfig-2001-20261211    gcc-9.5.0
parisc         randconfig-2002-20261211    gcc-10.5.0
parisc         randconfig-2002-20261211    gcc-13.5.0
parisc         randconfig-2003-20261211    gcc-10.5.0
parisc         randconfig-2003-20261211    gcc-11.5.0
parisc         randconfig-2200-20261211    gcc-15.3.0 smatch
parisc        randconfig-r2111-20261211    gcc-15.3.0 cocci
parisc        randconfig-r2301-20261211    gcc-16.2.0 sparse
parisc        randconfig-r2307-20261211    gcc-9.5.0  sparse
parisc64                      defconfig    clang-24
powerpc                     allnoconfig    clang-19
powerpc                     allnoconfig    clang-24
powerpc                    g5_defconfig    clang-24
powerpc             microwatt_defconfig    clang-24
powerpc           mpc8315_rdb_defconfig    gcc-16.2.0
powerpc           mpc836x_rdk_defconfig    clang-24
powerpc        randconfig-2000-20261211    clang-24
powerpc        randconfig-2000-20261211    gcc-16.2.0
powerpc        randconfig-2001-20261211    clang-22
powerpc        randconfig-2001-20261211    gcc-16.2.0
powerpc        randconfig-2002-20261211    gcc-14.4.0
powerpc        randconfig-2002-20261211    gcc-16.2.0
powerpc        randconfig-2003-20261211    clang-17
powerpc        randconfig-2003-20261211    gcc-10.5.0
powerpc        randconfig-2004-20261211    gcc-10.5.0
powerpc        randconfig-2004-20261211    gcc-8.5.0
powerpc        randconfig-2200-20261211    clang-17   smatch
powerpc        randconfig-2200-20261211    clang-24   smatch
powerpc       randconfig-r2101-20261211    gcc-8.5.0  cocci
powerpc       randconfig-r2103-20261211    gcc-8.5.0  cocci
powerpc       randconfig-r2108-20261211    gcc-8.5.0  cocci
powerpc       randconfig-r2109-20261211    gcc-8.5.0  cocci
powerpc       randconfig-r2110-20261211    gcc-11.5.0 cocci
powerpc       randconfig-r2111-20261211    gcc-8.5.0  cocci
powerpc       randconfig-r2300-20261211    gcc-9.5.0  sparse
powerpc       randconfig-r2304-20261211    gcc-12.5.0 sparse
powerpc       randconfig-r2305-20261211    gcc-16.2.0 sparse
powerpc       randconfig-r2309-20261211    gcc-8.5.0  sparse
powerpc              socrates_defconfig    gcc-16.2.0
powerpc                  warp_defconfig    gcc-16.2.0
powerpc           xes_mpc85xx_defconfig    clang-20
powerpc64                  alldefconfig    clang-24
powerpc64      randconfig-2000-20261211    gcc-16.2.0
powerpc64      randconfig-2001-20261211    clang-24
powerpc64      randconfig-2001-20261211    gcc-16.2.0
powerpc64      randconfig-2002-20261211    gcc-16.2.0
powerpc64      randconfig-2003-20261211    gcc-10.5.0
powerpc64      randconfig-2004-20261211    gcc-10.5.0
powerpc64      randconfig-2004-20261211    gcc-8.5.0
powerpc64      randconfig-2200-20261211    clang-24   smatch
powerpc64     randconfig-r2103-20261211    clang-20   cocci
powerpc64     randconfig-r2107-20261211    gcc-12.5.0 cocci
powerpc64     randconfig-r2306-20261211    gcc-9.5.0  sparse
riscv                       allnoconfig    clang-19
riscv                       allnoconfig    clang-24
riscv                      allyesconfig    clang-24
riscv                         defconfig    clang-24
riscv                         defconfig    gcc-16.2.0
riscv       nommu_k210_sdcard_defconfig    gcc-16.2.0
riscv          randconfig-2000-20261211    clang-24
riscv          randconfig-2000-20261211    gcc-8.5.0
riscv          randconfig-2001-20261211    clang-24
riscv          randconfig-2002-20261211    clang-24
riscv          randconfig-2003-20261211    clang-24
riscv          randconfig-2004-20261211    clang-24
riscv          randconfig-2004-20261211    gcc-8.5.0
riscv          randconfig-2005-20261211    clang-24
riscv          randconfig-2006-20261211    clang-17
riscv          randconfig-2006-20261211    clang-24
riscv          randconfig-2007-20261211    clang-24
riscv          randconfig-2200-20261211    gcc-12.5.0 smatch
riscv         randconfig-r2107-20261211    gcc-8.5.0  cocci
riscv         randconfig-r2111-20261211    gcc-8.5.0  cocci
s390                       allmodconfig    clang-17
s390                       allmodconfig    clang-24
s390                        allnoconfig    clang-19
s390                        allnoconfig    clang-24
s390                          defconfig    clang-18
s390                          defconfig    gcc-16.2.0
s390           randconfig-2000-20261211    gcc-14.4.0
s390           randconfig-2000-20261211    gcc-8.5.0
s390           randconfig-2001-20261211    gcc-14.4.0
s390           randconfig-2001-20261211    gcc-16.2.0
s390           randconfig-2002-20261211    gcc-14.4.0
s390           randconfig-2003-20261211    gcc-14.4.0
s390           randconfig-2003-20261211    gcc-16.2.0
s390           randconfig-2004-20261211    clang-24
s390           randconfig-2004-20261211    gcc-14.4.0
s390           randconfig-2005-20261211    clang-17
s390           randconfig-2005-20261211    gcc-14.4.0
s390           randconfig-2006-20261211    clang-24
s390           randconfig-2006-20261211    gcc-8.5.0
s390           randconfig-2007-20261211    clang-24
s390           randconfig-2200-20261211    gcc-8.5.0  smatch
s390          randconfig-r2100-20261211    gcc-14.4.0 cocci
s390          randconfig-r2106-20261211    gcc-8.5.0  cocci
s390          randconfig-r2107-20261211    clang-19   cocci
s390          randconfig-r2301-20261211    gcc-9.5.0  sparse
s390          randconfig-r2310-20261211    gcc-8.5.0  sparse
sh                         allmodconfig    gcc-16.2.0
sh                          allnoconfig    clang-19
sh                          allnoconfig    clang-24
sh                         allyesconfig    clang-17
sh                         allyesconfig    clang-24
sh                         allyesconfig    gcc-16.2.0
sh                            defconfig    gcc-14
sh                            defconfig    gcc-16.2.0
sh          ecovec24-romimage_defconfig    clang-20
sh               magicpanelr2_defconfig    gcc-16.2.0
sh                    r7785rp_defconfig    clang-20
sh             randconfig-2000-20261211    gcc-15.3.0
sh             randconfig-2000-20261211    gcc-16.2.0
sh             randconfig-2001-20261211    gcc-16.2.0
sh             randconfig-2002-20261211    gcc-11.5.0
sh             randconfig-2002-20261211    gcc-16.2.0
sh             randconfig-2003-20261211    gcc-16.2.0
sh             randconfig-2003-20261211    gcc-9.5.0
sh             randconfig-2004-20261211    gcc-16.2.0
sh             randconfig-2005-20261211    gcc-16.2.0
sh             randconfig-2006-20261211    clang-24
sh             randconfig-2006-20261211    gcc-11.5.0
sh             randconfig-2007-20261211    clang-24
sh             randconfig-2007-20261211    gcc-13.5.0
sh             randconfig-2200-20261211    gcc-13.5.0 smatch
sh            randconfig-r2101-20261211    gcc-8.5.0  cocci
sh            randconfig-r2101-20261211    gcc-9.5.0  cocci
sh            randconfig-r2102-20261211    gcc-14.4.0 cocci
sh            randconfig-r2105-20261211    gcc-8.5.0  cocci
sh            randconfig-r2302-20261211    gcc-9.5.0  sparse
sh            randconfig-r2304-20261211    gcc-9.5.0  sparse
sh            randconfig-r2306-20261211    gcc-16.2.0 sparse
sh            randconfig-r2308-20261211    gcc-9.5.0  sparse
sh            randconfig-r2309-20261211    gcc-16.2.0 sparse
sh                    rsk7264_defconfig    clang-24
sh                    sdk7780_defconfig    gcc-16.2.0
sh                     se7722_defconfig    gcc-16.2.0
sh                       sh03_defconfig    clang-20
sh                       sh03_defconfig    gcc-16.2.0
sh                  sh7785lcr_defconfig    clang-24
sh                  sh7785lcr_defconfig    gcc-16.2.0
sparc                       allnoconfig    clang-19
sparc                       allnoconfig    clang-24
sparc                         defconfig    gcc-16.2.0
sparc          randconfig-2000-20261211    clang-24
sparc          randconfig-2000-20261211    gcc-15.3.0
sparc          randconfig-2001-20261211    clang-24
sparc          randconfig-2001-20261211    gcc-8.5.0
sparc          randconfig-2002-20261211    clang-24
sparc          randconfig-2003-20261211    clang-24
sparc          randconfig-2200-20261211    gcc-13.5.0 smatch
sparc         randconfig-r2100-20261211    gcc-15.3.0 cocci
sparc         randconfig-r2111-20261211    gcc-12.5.0 cocci
sparc         randconfig-r2303-20261211    gcc-16.2.0 sparse
sparc         randconfig-r2308-20261211    gcc-16.2.0 sparse
sparc         randconfig-r2310-20261211    gcc-16.2.0 sparse
sparc         randconfig-r2311-20261211    gcc-8.5.0  sparse
sparc64                    allmodconfig    clang-20
sparc64                       defconfig    clang-24
sparc64                       defconfig    gcc-14
sparc64        randconfig-2000-20261211    clang-24
sparc64        randconfig-2001-20261211    clang-24
sparc64        randconfig-2002-20261211    clang-24
sparc64        randconfig-2003-20261211    clang-24
sparc64        randconfig-2200-20261211    gcc-16.2.0 smatch
sparc64       randconfig-r2102-20261211    clang-20   cocci
sparc64       randconfig-r2103-20261211    gcc-8.5.0  cocci
sparc64       randconfig-r2104-20261211    gcc-8.5.0  cocci
sparc64       randconfig-r2105-20261211    gcc-8.5.0  cocci
sparc64       randconfig-r2106-20261211    gcc-11.5.0 cocci
sparc64       randconfig-r2106-20261211    gcc-8.5.0  cocci
um                         alldefconfig    clang-20
um                         allmodconfig    clang-17
um                         allmodconfig    clang-24
um                          allnoconfig    clang-19
um                          allnoconfig    clang-24
um                         allyesconfig    gcc-16.2.0
um                            defconfig    clang-24
um                            defconfig    gcc-14
um                       i386_defconfig    gcc-14
um             randconfig-2000-20261211    clang-24
um             randconfig-2000-20261211    gcc-14
um             randconfig-2001-20261211    clang-24
um             randconfig-2001-20261211    gcc-14
um             randconfig-2002-20261211    clang-24
um             randconfig-2003-20261211    clang-24
um             randconfig-2200-20261211    gcc-14     smatch
um            randconfig-r2101-20261211    gcc-14.4.0 cocci
um            randconfig-r2102-20261211    gcc-14     cocci
um            randconfig-r2108-20261211    clang-22   cocci
um            randconfig-r2109-20261211    gcc-12.5.0 cocci
um            randconfig-r2301-20261211    clang-17   sparse
um            randconfig-r2308-20261211    gcc-8.5.0  sparse
um                     x86_64_defconfig    clang-24
um                     x86_64_defconfig    gcc-14
x86_64                      allnoconfig    clang-19
x86_64                      allnoconfig    clang-24
x86_64                        defconfig    gcc-14
x86_64                            kexec    clang-22
x86_64                            kexec    clang-23
x86_64         randconfig-2000-20261211    clang-23
x86_64         randconfig-2000-20261211    gcc-14
x86_64         randconfig-2001-20261211    gcc-14
x86_64         randconfig-2002-20261211    clang-23
x86_64         randconfig-2002-20261211    gcc-14
x86_64         randconfig-2003-20261211    clang-23
x86_64         randconfig-2003-20261211    gcc-14
x86_64         randconfig-2004-20261211    gcc-13
x86_64         randconfig-2004-20261211    gcc-14
x86_64         randconfig-2005-20261211    gcc-14
x86_64         randconfig-2006-20261211    clang-22
x86_64         randconfig-2006-20261211    clang-23
x86_64         randconfig-2007-20261211    clang-22
x86_64         randconfig-2007-20261211    clang-23
x86_64         randconfig-2008-20261211    clang-22
x86_64         randconfig-2008-20261211    clang-23
x86_64         randconfig-2008-20261211    gcc-14
x86_64         randconfig-2009-20261211    clang-22
x86_64         randconfig-2009-20261211    clang-23
x86_64         randconfig-2010-20261211    clang-22
x86_64         randconfig-2010-20261211    clang-23
x86_64         randconfig-2011-20261211    clang-22
x86_64         randconfig-2011-20261211    clang-23
x86_64         randconfig-2011-20261211    gcc-12
x86_64         randconfig-2100-20261211    gcc-14     cocci
x86_64         randconfig-2101-20261211    gcc-14     cocci
x86_64         randconfig-2102-20261211    gcc-14     cocci
x86_64         randconfig-2103-20261211    clang-22   cocci
x86_64         randconfig-2103-20261211    gcc-14     cocci
x86_64         randconfig-2104-20261211    gcc-14     cocci
x86_64         randconfig-2105-20261211    clang-22   cocci
x86_64         randconfig-2105-20261211    gcc-14     cocci
x86_64         randconfig-2200-20261211    gcc-14     smatch
x86_64         randconfig-2300-20261211    gcc-14     sparse
x86_64         randconfig-2301-20261211    clang-23   sparse
x86_64         randconfig-2301-20261211    gcc-14     sparse
x86_64         randconfig-2302-20261211    gcc-14     sparse
x86_64        randconfig-r2104-20261211    gcc-14     cocci
x86_64        randconfig-r2104-20261211    gcc-8.5.0  cocci
x86_64        randconfig-r2303-20261211    clang-17   sparse
x86_64        randconfig-r2307-20261211    gcc-9.5.0  sparse
x86_64        randconfig-r2309-20261211    clang-22   sparse
x86_64                         rhel-9.4    clang-22
x86_64                         rhel-9.4    clang-23
x86_64                     rhel-9.4-bpf    clang-22
x86_64                     rhel-9.4-bpf    clang-23
x86_64                     rhel-9.4-bpf    gcc-14
x86_64                    rhel-9.4-func    clang-22
x86_64                    rhel-9.4-func    clang-23
x86_64              rhel-9.4-kselftests    clang-22
x86_64              rhel-9.4-kselftests    clang-23
x86_64                   rhel-9.4-kunit    clang-22
x86_64                   rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-kunit    gcc-14
x86_64                     rhel-9.4-ltp    clang-22
x86_64                     rhel-9.4-ltp    clang-23
x86_64                     rhel-9.4-ltp    gcc-14
x86_64                    rhel-9.4-rust    clang-22
x86_64                    rhel-9.4-rust    clang-22
x86_64                    rhel-9.4-rust    clang-23
xtensa                     alldefconfig    gcc-16.2.0
xtensa                      allnoconfig    clang-19
xtensa                      allnoconfig    clang-24
xtensa                     allyesconfig    clang-20
xtensa                 common_defconfig    gcc-16.2.0
xtensa            nommu_kc705_defconfig    gcc-16.2.0
xtensa         randconfig-2000-20261211    gcc-11.5.0
xtensa         randconfig-2000-20261211    gcc-8.5.0
xtensa         randconfig-2001-20261211    gcc-11.5.0
xtensa         randconfig-2002-20261211    clang-24
xtensa         randconfig-2003-20261211    clang-24
xtensa         randconfig-2200-20261211    gcc-8.5.0  smatch
xtensa        randconfig-r2100-20261211    clang-20   cocci
xtensa        randconfig-r2103-20261211    gcc-8.5.0  cocci
xtensa        randconfig-r2104-20261211    clang-20   cocci
xtensa        randconfig-r2108-20261211    gcc-12.5.0 cocci
xtensa        randconfig-r2109-20261211    gcc-10.5.0 cocci
xtensa        randconfig-r2111-20261211    gcc-11.5.0 cocci
xtensa        randconfig-r2300-20261211    gcc-10.5.0 sparse
xtensa        randconfig-r2304-20261211    clang-17   sparse
xtensa        randconfig-r2306-20261211    gcc-14.4.0 sparse
xtensa              smp_lx200_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

