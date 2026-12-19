Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 00DBA606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 19:11:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YowSNa6L
Received: by kanga.kvack.org (Postfix)
	id D6E4F6B05C7; Sat, 19 Dec 2026 14:11:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CF77A6B05C9; Sat, 19 Dec 2026 14:11:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BE6626B05CA; Sat, 19 Dec 2026 14:11:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 8ECD46B05C7
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 14:11:18 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 0D2D6C0DAC
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 19:11:18 +0000 (UTC)
X-FDA: 85561675836.30.C2F8833
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	by imf29.hostedemail.com (Postfix) with ESMTP id BC0CD12000E
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 19:11:13 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=YowSNa6L;
	spf=pass (imf29.hostedemail.com: domain of lkp@intel.com designates 192.198.163.16 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797707474;
	b=DxhSQkRpvy04wIEfuT1HTSB6b50sDf7oCxut6aBoWlYTyVAYTXHhKaqySCh4F/80bHi0Ql
	A2Hq96H67GfTxT+T5xxV78lDwOIcsnWKEKLVSQaO8GZzCwes/xWV2Fr+y0S5J3jHNXB9ml
	RsYxA4iIWzC1ntLhGcF4MPNf/IMsEZ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797707474;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=HaKqV4rjZTPfwK9xa0VC0hG7taBjV/rJ2vfQAJ0d7wc=;
	b=MKa76BuMzr/BClxkpa/70+LGrDjB/yRWYhC4kCSpj3FPDHaESokYK0hFy1q5KRHEsFGpyd
	ILNTUiyIHdveZvuAPfSH5ziQ1s/+Lkj3YXnE6628reAyYQSYlxmfG+brYs5dsYg9MDa/Gh
	nkXUow6JpQAcRoRMA35aw8rbvoeuQ8U=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=YowSNa6L;
	spf=pass (imf29.hostedemail.com: domain of lkp@intel.com designates 192.198.163.16 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797707474; x=1829243474;
  h=date:from:to:cc:subject:message-id;
  bh=HaKqV4rjZTPfwK9xa0VC0hG7taBjV/rJ2vfQAJ0d7wc=;
  b=YowSNa6Lkh+JiuYiRFYb9s7Zr4L3HBAQNfs/5KVATgQ+jZfR/zO28TCK
   475za2qydqQ3KPPLJ/MjfZHmJ9cliGe9FI1mSOmNkv3Xf1ov7ZfB/2c1k
   CcEsCLx57QGv7Q7v3rz9c9EdSBMxFrodnowg2D9sqnm/Y4Bdwylb/PN2F
   oQwoidTw44iduDQ33TJrX6n45GZ929oXtGDPZ/mkeYyORP4BeuDheOWYu
   yRJIEHdtIEwbp2xJ3LYXB1TVH+mA8vx8MWhVk9Y+cennnRVPNVMQ3A6Te
   f20D1euuV/jAmXPdgyfcPsiQISow00bdSFnTPywqKKHesiVj68ILWswM9
   w==;
X-CSE-ConnectionGUID: tcmxXZstSvWUcPZxI9vBHg==
X-CSE-MsgGUID: XqZlQVhRT8qGs9D2CbC0Og==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6869611"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6869611"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 11:11:12 -0800
X-CSE-ConnectionGUID: XqiKpxO5TXmhpQ4Fb+JF2A==
X-CSE-MsgGUID: gQtsd5VcRt+MBvfD8t3VcA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18214429"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa003.jf.intel.com with ESMTP; 19 Dec 2026 11:11:10 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xezpk-00000000ToQ-1Z1o;
	Sat, 19 Dec 2026 19:11:08 +0000
Date: Sun, 20 Dec 2026 03:10:56 +0800
From: kernel test robot <lkp@intel.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Linux Memory Management List <linux-mm@kvack.org>,
 Mark Brown <broonie@kernel.org>
Subject: [linux-next:master] BUILD REGRESSION
 1c7085b7b1c1af7a491a7c8275f02acb853e4045
Message-ID: <20261220031056.ijHhTe9H-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: BC0CD12000E
X-Rspam-User:
X-Stat-Signature: a66ngbk5qw1a7rqf7jtqku6co511jj73
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797707473-924615
X-HE-Meta: U2FsdGVkX1/tzyoUAbrkARm0bfjPviCiKivhMFHxb03xtHEHW6uvJjQcBelOS/KAI6k7ioLlQ/765z8CaXsOjHznTiWfxT9u0KoqdeK3r3yJr2jCd7YfMushKnzcV5SDPn5qsNwY6z3PDmSQbsF5JikIffkAF+o1T/Rphneu7Q1dwyOu8Nj675rAapyvbbpQjzRauVhKPaWxJE6r59Z3B8opQp0z8Ma05HgpVqYlL9LXa3gcuLTRhGapl7gTAMxWQGhYrIEFKpsie9WnpEJYBt/S+t0Z2jzhTNu2EVnmjZXJLwbI9+GqkcwcAex/2rgk0orLjqTiqizN1nBTfB0PuC+j0qDfQOkI5lB5GyasHohLf78/PaMpfrscYTYjLJ2Au7GsuF8u4YqXJ70ayqLIv6ZPNnrsXzAfpOXlyy/T4AAvC+kpD7MPX70iYtxxjGIn3xnUe73WcCLRECAM/CgrL9IOw+aHs+p+cZSrxu+CxrK3oIGJdYdD7oaCX/uiPGlkgnhNMQnotYKFORD5QUwptoQDKQTrfKRfx0CqvBjE4sERqGOQVo+ECXIm5lbYpDjHuxg4iPfpVAQ+QsAe22I5IBc2Ar+nFNT+skO8iP5Mmxcpx2aVFfV/xOgZjAMBrdGB3SwmxPP2OvfJjZEIoFSty1fE+4N8HlPDjdDLAFW4lzWFEbxw5vMqtmYaZVI4hMyabnMW/m45+c2zADaqSFDF/ueM3O5BBUunwWgViznFHUKqGvVuP/3n5bMtHnMJhM8gl09oMwAvLSGwoYrR8jGm94GxSgEvDXr1XHCv2zOqNtNnd3Pbeoux1rXp8M2PUfo4ev8fQEuxQ71w37gng2MVQ5Ve+jITAyefpJdlpuIDkY43e1Ip1BXNN7c6taEHh40At1yaaThgAgleMezMbqmC/LJrvrqu33aZBHI7EMIEf9V84L72jpu29sD8wEYoe+89jR9V5E5rwMgDaDxITWG
 iOxEEdBA
 LDAXpOutegb0d3ZpjUWyzFG451F5WyFBwp+kc6EI17NifP/dK0xzbJb+MV6ayLK3uJthNJQz2J2zGKwsz7hPc3X90TNq8G/Voq4qQNTmwYAivr7xw6JaPZzBrLBwt+mV62gQantFpq9+TN3dnCjoCjs1LQbzxTzZH2smSpzDNwzbLG07ko2+enkqBfZTeUo1A7gH1Hym+qWv/KT0CfuW3pW0O1VatqS9U/jxs9jFBUqyZ5akuw5qNiBSj8PiEamBxEm+3nm4f2Nty993CUR+qoKWesDWYBez1u2B9pT/vPYV69/kDIwWoAljs+8Mv17RHSRxTAw+ZaT4QzfydtIPHE8z7hKb089uWwkKpNBofRO9lqLmmJax6lelDLT5M3J8KwCTIVXK++0ouF/IyJQnfAOwRO2X9nmxrSSmdFSN93LANHI6wHg58VIsWTF2bk3meA9TmNucfYKH8hZHKyKyv0hl2CdmYfR+BMbi5E78E66kyhsGL+1A3Ddn2gg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
branch HEAD: 1c7085b7b1c1af7a491a7c8275f02acb853e4045  Add linux-next specific files for 20261218

Unverified Error/Warning (likely false positive, kindly check if interested):

    https://lore.kernel.org/oe-kbuild/20261219163109.nWNr3C9Y-lkp@intel.com

    drivers/gpu/drm/amd/amdgpu/gfx_v13_0.o: warning: objtool: gfx_v13_0_ring_emit_fence+0x6c: unreachable instruction

Error/Warning ids grouped by kconfigs:

recent_errors
|-- i386-randconfig-r2309-20261218
|   `-- drivers-platform-asus-asus-wmi.c:sparse:sparse:incorrect-type-in-argument-(different-base-types)-expected-unsigned-int-usertype-val-got-restricted-__le32-usertype
`-- loongarch-randconfig-2000-20261218
    `-- drivers-gpu-drm-amd-amdgpu-gfx_v13_0.o:warning:objtool:gfx_v13_0_ring_emit_fence:unreachable-instruction

elapsed time: 1514m

configs tested: 440
configs skipped: 5

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261218    gcc-8.5.0
alpha        randconfig-2000-20261219    gcc-13.5.0
alpha        randconfig-2001-20261218    gcc-16.2.0
alpha        randconfig-2001-20261219    gcc-13.5.0
alpha        randconfig-2200-20261218    gcc-12.5.0 smatch
alpha        randconfig-2200-20261219    gcc-13.5.0 smatch
alpha       randconfig-r2100-20261218    gcc-14.4.0 cocci
alpha       randconfig-r2103-20261219    clang-24   cocci
alpha       randconfig-r2302-20261218    gcc-8.5.0  sparse
alpha       randconfig-r2309-20261218    gcc-10.5.0 sparse
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261218    gcc-10.5.0
arc          randconfig-2000-20261219    gcc-13.5.0
arc          randconfig-2001-20261218    gcc-8.5.0
arc          randconfig-2001-20261219    gcc-13.5.0
arc          randconfig-2002-20261218    gcc-10.5.0
arc          randconfig-2002-20261219    gcc-13.5.0
arc          randconfig-2003-20261218    gcc-12.5.0
arc          randconfig-2003-20261219    gcc-13.5.0
arc          randconfig-2004-20261218    gcc-10.5.0
arc          randconfig-2004-20261219    gcc-13.5.0
arc          randconfig-2005-20261218    gcc-8.5.0
arc          randconfig-2005-20261219    gcc-13.5.0
arc          randconfig-2006-20261218    gcc-8.5.0
arc          randconfig-2006-20261219    gcc-8.5.0
arc          randconfig-2007-20261218    gcc-8.5.0
arc          randconfig-2007-20261219    gcc-8.5.0
arc          randconfig-2200-20261218    gcc-12.5.0 smatch
arc          randconfig-2200-20261219    gcc-13.5.0 smatch
arc         randconfig-r2102-20261218    gcc-9.5.0  cocci
arc         randconfig-r2303-20261219    gcc-8.5.0  sparse
arc         randconfig-r2309-20261219    gcc-8.5.0  sparse
arc                vdk_hs38_defconfig    gcc-16.2.0
arm             davinci_all_defconfig    clang-24
arm                         defconfig    clang-20
arm                multi_v7_defconfig    gcc-16.2.0
arm          randconfig-2000-20261218    clang-17
arm          randconfig-2000-20261219    gcc-16.2.0
arm          randconfig-2001-20261218    gcc-8.5.0
arm          randconfig-2001-20261219    gcc-16.2.0
arm          randconfig-2002-20261218    clang-19
arm          randconfig-2002-20261219    gcc-16.2.0
arm          randconfig-2003-20261218    gcc-14.4.0
arm          randconfig-2003-20261219    gcc-8.5.0
arm          randconfig-2004-20261218    clang-23
arm          randconfig-2004-20261219    gcc-8.5.0
arm          randconfig-2005-20261218    clang-24
arm          randconfig-2005-20261219    gcc-8.5.0
arm          randconfig-2006-20261218    clang-24
arm          randconfig-2006-20261219    gcc-8.5.0
arm          randconfig-2200-20261218    gcc-10.5.0 smatch
arm          randconfig-2200-20261219    gcc-15.3.0 smatch
arm         randconfig-r2301-20261218    gcc-13.5.0 sparse
arm                vexpress_defconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261218    clang-24
arm64        randconfig-2000-20261219    gcc-16.2.0
arm64        randconfig-2001-20261218    clang-18
arm64        randconfig-2001-20261219    gcc-16.2.0
arm64        randconfig-2002-20261218    gcc-13.5.0
arm64        randconfig-2002-20261219    gcc-16.2.0
arm64        randconfig-2003-20261218    gcc-8.5.0
arm64        randconfig-2003-20261219    gcc-9.5.0
arm64        randconfig-2004-20261218    gcc-13.5.0
arm64        randconfig-2004-20261219    gcc-9.5.0
arm64        randconfig-2005-20261218    gcc-8.5.0
arm64        randconfig-2005-20261219    gcc-9.5.0
arm64        randconfig-2006-20261218    gcc-13.5.0
arm64        randconfig-2006-20261219    gcc-9.5.0
arm64        randconfig-2200-20261218    gcc-11.5.0 smatch
arm64        randconfig-2200-20261219    clang-17   smatch
arm64       randconfig-r2107-20261218    gcc-8.5.0  cocci
arm64       randconfig-r2301-20261219    gcc-8.5.0  sparse
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261218    gcc-16.2.0
csky         randconfig-2000-20261219    gcc-15.3.0
csky         randconfig-2001-20261218    gcc-12.5.0
csky         randconfig-2001-20261219    gcc-15.3.0
csky         randconfig-2002-20261218    gcc-14.4.0
csky         randconfig-2002-20261219    gcc-9.5.0
csky         randconfig-2003-20261218    gcc-16.2.0
csky         randconfig-2003-20261219    gcc-9.5.0
csky         randconfig-2200-20261218    gcc-16.2.0 smatch
csky         randconfig-2200-20261219    gcc-13.5.0 smatch
csky        randconfig-r2104-20261218    gcc-16.2.0 cocci
csky        randconfig-r2105-20261219    clang-24   cocci
csky        randconfig-r2305-20261219    gcc-8.5.0  sparse
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261218    clang-24
hexagon      randconfig-2000-20261219    gcc-15.3.0
hexagon      randconfig-2001-20261218    clang-20
hexagon      randconfig-2001-20261219    gcc-15.3.0
hexagon      randconfig-2002-20261218    clang-24
hexagon      randconfig-2002-20261219    gcc-8.5.0
hexagon      randconfig-2003-20261218    clang-17
hexagon      randconfig-2003-20261219    gcc-8.5.0
hexagon      randconfig-2200-20261218    clang-24   smatch
hexagon      randconfig-2200-20261219    clang-23   smatch
hexagon     randconfig-r2109-20261218    clang-24   cocci
hexagon     randconfig-r2300-20261219    gcc-8.5.0  sparse
hexagon     randconfig-r2307-20261218    clang-24   sparse
i386                        defconfig    clang-23
i386         randconfig-2000-20261218    clang-23
i386         randconfig-2000-20261219    gcc-14
i386         randconfig-2001-20261218    gcc-14
i386         randconfig-2001-20261219    gcc-14
i386         randconfig-2002-20261218    gcc-14
i386         randconfig-2002-20261219    gcc-14
i386         randconfig-2003-20261218    clang-23
i386         randconfig-2003-20261219    gcc-14
i386         randconfig-2004-20261218    gcc-14
i386         randconfig-2004-20261219    gcc-14
i386         randconfig-2005-20261218    clang-23
i386         randconfig-2005-20261219    gcc-14
i386         randconfig-2006-20261218    gcc-14
i386         randconfig-2006-20261219    clang-23
i386         randconfig-2007-20261218    gcc-14
i386         randconfig-2007-20261219    clang-23
i386         randconfig-2007-20261219    gcc-14
i386         randconfig-2008-20261218    clang-23
i386         randconfig-2008-20261219    clang-23
i386         randconfig-2009-20261218    gcc-14
i386         randconfig-2009-20261219    clang-23
i386         randconfig-2010-20261218    gcc-14
i386         randconfig-2010-20261219    clang-23
i386         randconfig-2011-20261218    clang-23
i386         randconfig-2011-20261219    clang-23
i386         randconfig-2011-20261219    gcc-14
i386         randconfig-2012-20261218    gcc-14
i386         randconfig-2012-20261219    clang-23
i386         randconfig-2100-20261218    clang-23   cocci
i386         randconfig-2100-20261219    gcc-14     cocci
i386         randconfig-2101-20261218    clang-23   cocci
i386         randconfig-2101-20261219    gcc-14     cocci
i386         randconfig-2102-20261218    clang-23   cocci
i386         randconfig-2102-20261219    gcc-12     cocci
i386         randconfig-2102-20261219    gcc-14     cocci
i386         randconfig-2103-20261218    gcc-14     cocci
i386         randconfig-2103-20261219    gcc-14     cocci
i386         randconfig-2104-20261218    clang-23   cocci
i386         randconfig-2104-20261219    clang-23   cocci
i386         randconfig-2104-20261219    gcc-14     cocci
i386         randconfig-2105-20261218    clang-23   cocci
i386         randconfig-2105-20261219    gcc-14     cocci
i386         randconfig-2200-20261218    gcc-14     smatch
i386         randconfig-2200-20261219    clang-23   smatch
i386         randconfig-2300-20261219    clang-23   sparse
i386         randconfig-2301-20261218    clang-23   sparse
i386         randconfig-2301-20261219    clang-23   sparse
i386         randconfig-2302-20261218    clang-23   sparse
i386         randconfig-2302-20261219    gcc-14     sparse
i386        randconfig-r2106-20261218    gcc-14     cocci
i386        randconfig-r2110-20261219    gcc-14.4.0 cocci
i386        randconfig-r2306-20261219    gcc-8.5.0  sparse
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261218    gcc-16.2.0
loongarch    randconfig-2000-20261219    gcc-15.3.0
loongarch    randconfig-2001-20261218    gcc-16.2.0
loongarch    randconfig-2001-20261219    gcc-15.3.0
loongarch    randconfig-2002-20261218    clang-20
loongarch    randconfig-2002-20261219    gcc-8.5.0
loongarch    randconfig-2003-20261218    clang-24
loongarch    randconfig-2003-20261219    gcc-8.5.0
loongarch    randconfig-2200-20261218    gcc-16.2.0 smatch
loongarch    randconfig-2200-20261219    clang-21   smatch
loongarch   randconfig-r2311-20261219    gcc-8.5.0  sparse
m68k                        defconfig    gcc-16.2.0
m68k         randconfig-2000-20261218    gcc-11.5.0
m68k         randconfig-2000-20261219    gcc-13.5.0
m68k         randconfig-2001-20261218    gcc-9.5.0
m68k         randconfig-2001-20261219    gcc-13.5.0
m68k         randconfig-2200-20261218    gcc-13.5.0 smatch
m68k         randconfig-2200-20261219    gcc-16.2.0 smatch
m68k        randconfig-r2308-20261218    gcc-8.5.0  sparse
m68k        randconfig-r2310-20261218    gcc-11.5.0 sparse
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261218    gcc-8.5.0
microblaze   randconfig-2000-20261219    gcc-13.5.0
microblaze   randconfig-2001-20261218    gcc-16.2.0
microblaze   randconfig-2001-20261219    gcc-13.5.0
microblaze   randconfig-2200-20261219    gcc-9.5.0  smatch
microblaze  randconfig-r2106-20261219    gcc-14.4.0 cocci
microblaze  randconfig-r2109-20261219    gcc-14.4.0 cocci
microblaze  randconfig-r2308-20261219    gcc-8.5.0  sparse
mips                   ip22_defconfig    gcc-16.2.0
mips                omega2p_defconfig    clang-24
mips              pic32mzda_defconfig    gcc-16.2.0
mips         randconfig-2000-20261218    clang-23
mips         randconfig-2000-20261219    gcc-13.5.0
mips         randconfig-2001-20261218    clang-24
mips         randconfig-2001-20261219    clang-24
mips         randconfig-2002-20261218    clang-24
mips         randconfig-2002-20261219    gcc-9.5.0
mips         randconfig-2200-20261218    clang-21   smatch
mips         randconfig-2200-20261219    gcc-8.5.0  smatch
mips        randconfig-r2102-20261219    clang-24   cocci
mips        randconfig-r2111-20261219    gcc-14.4.0 cocci
nios2                    allmodconfig    gcc-16.2.0
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261218    gcc-10.5.0
nios2        randconfig-2000-20261219    gcc-15.3.0
nios2        randconfig-2001-20261218    gcc-11.5.0
nios2        randconfig-2001-20261219    gcc-15.3.0
nios2        randconfig-2002-20261218    gcc-10.5.0
nios2        randconfig-2002-20261219    gcc-8.5.0
nios2        randconfig-2003-20261218    gcc-11.5.0
nios2        randconfig-2003-20261219    gcc-8.5.0
nios2        randconfig-2200-20261218    gcc-8.5.0  smatch
nios2        randconfig-2200-20261219    gcc-8.5.0  smatch
nios2       randconfig-r2311-20261218    gcc-8.5.0  sparse
openrisc                 allmodconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261218    gcc-14.4.0
openrisc     randconfig-2000-20261219    gcc-16.2.0
openrisc     randconfig-2001-20261218    gcc-16.2.0
openrisc     randconfig-2001-20261219    gcc-16.2.0
openrisc     randconfig-2002-20261218    gcc-10.5.0
openrisc     randconfig-2002-20261219    gcc-11.5.0
openrisc     randconfig-2200-20261218    gcc-12.5.0 smatch
openrisc     randconfig-2200-20261219    gcc-16.2.0 smatch
openrisc    randconfig-r2306-20261218    gcc-15.3.0 sparse
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261218    gcc-12.5.0
parisc       randconfig-2000-20261219    gcc-15.3.0
parisc       randconfig-2001-20261218    gcc-14.4.0
parisc       randconfig-2001-20261219    gcc-15.3.0
parisc       randconfig-2002-20261218    gcc-12.5.0
parisc       randconfig-2002-20261219    gcc-9.5.0
parisc       randconfig-2003-20261218    gcc-14.4.0
parisc       randconfig-2003-20261219    gcc-15.3.0
parisc       randconfig-2200-20261218    gcc-8.5.0  smatch
parisc       randconfig-2200-20261219    gcc-15.3.0 smatch
parisc64                    defconfig    gcc-16.2.0
powerpc         linkstation_defconfig    clang-17
powerpc      randconfig-2000-20261218    gcc-15.3.0
powerpc      randconfig-2000-20261219    clang-24
powerpc      randconfig-2001-20261218    clang-24
powerpc      randconfig-2001-20261219    clang-24
powerpc      randconfig-2002-20261218    gcc-8.5.0
powerpc      randconfig-2002-20261219    clang-24
powerpc      randconfig-2003-20261218    gcc-8.5.0
powerpc      randconfig-2003-20261219    clang-17
powerpc      randconfig-2004-20261218    gcc-11.5.0
powerpc      randconfig-2004-20261219    gcc-14.4.0
powerpc      randconfig-2200-20261218    clang-24   smatch
powerpc      randconfig-2200-20261219    clang-23   smatch
powerpc     randconfig-r2307-20261219    gcc-8.5.0  sparse
powerpc64    randconfig-2000-20261218    clang-17
powerpc64    randconfig-2000-20261219    clang-24
powerpc64    randconfig-2001-20261218    gcc-15.3.0
powerpc64    randconfig-2001-20261219    clang-24
powerpc64    randconfig-2002-20261218    gcc-8.5.0
powerpc64    randconfig-2002-20261219    clang-24
powerpc64    randconfig-2003-20261218    clang-18
powerpc64    randconfig-2003-20261219    gcc-14.4.0
powerpc64    randconfig-2004-20261218    gcc-8.5.0
powerpc64    randconfig-2004-20261219    clang-23
powerpc64    randconfig-2200-20261218    gcc-8.5.0  smatch
powerpc64    randconfig-2200-20261219    clang-21   smatch
powerpc64   randconfig-r2100-20261219    clang-24   cocci
powerpc64   randconfig-r2304-20261219    gcc-8.5.0  sparse
riscv                       defconfig    clang-19
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261218    clang-24
riscv        randconfig-2000-20261219    gcc-16.2.0
riscv        randconfig-2001-20261218    clang-20
riscv        randconfig-2001-20261219    gcc-16.2.0
riscv        randconfig-2002-20261218    gcc-11.5.0
riscv        randconfig-2002-20261219    gcc-16.2.0
riscv        randconfig-2003-20261218    clang-17
riscv        randconfig-2003-20261219    gcc-16.2.0
riscv        randconfig-2004-20261218    gcc-11.5.0
riscv        randconfig-2004-20261219    gcc-16.2.0
riscv        randconfig-2005-20261218    clang-24
riscv        randconfig-2005-20261219    gcc-16.2.0
riscv        randconfig-2006-20261218    gcc-8.5.0
riscv        randconfig-2006-20261219    gcc-16.2.0
riscv        randconfig-2007-20261218    gcc-9.5.0
riscv        randconfig-2007-20261219    gcc-16.2.0
riscv        randconfig-2200-20261218    clang-17   smatch
riscv        randconfig-2200-20261219    gcc-12.5.0 smatch
riscv       randconfig-r2101-20261218    gcc-15.3.0 cocci
riscv       randconfig-r2107-20261219    gcc-14.4.0 cocci
riscv       randconfig-r2110-20261218    gcc-14.4.0 cocci
riscv       randconfig-r2303-20261218    gcc-13.5.0 sparse
s390                        defconfig    clang-23
s390         randconfig-2000-20261218    gcc-11.5.0
s390         randconfig-2000-20261219    gcc-14.4.0
s390         randconfig-2001-20261218    clang-24
s390         randconfig-2001-20261219    clang-19
s390         randconfig-2002-20261218    clang-24
s390         randconfig-2002-20261219    gcc-14.4.0
s390         randconfig-2003-20261218    gcc-13.5.0
s390         randconfig-2003-20261219    clang-24
s390         randconfig-2004-20261218    gcc-11.5.0
s390         randconfig-2004-20261219    clang-17
s390         randconfig-2005-20261218    clang-24
s390         randconfig-2005-20261219    gcc-12.5.0
s390         randconfig-2006-20261218    clang-17
s390         randconfig-2006-20261219    gcc-16.2.0
s390         randconfig-2007-20261218    clang-24
s390         randconfig-2007-20261219    gcc-16.2.0
s390         randconfig-2200-20261218    clang-17   smatch
s390         randconfig-2200-20261219    clang-17   smatch
s390        randconfig-r2103-20261218    clang-24   cocci
s390        randconfig-r2108-20261218    gcc-8.5.0  cocci
s390        randconfig-r2108-20261219    gcc-14.4.0 cocci
s390        randconfig-r2305-20261218    clang-24   sparse
sh                          defconfig    gcc-16.2.0
sh                edosk7705_defconfig    gcc-16.2.0
sh             magicpanelr2_defconfig    gcc-16.2.0
sh           randconfig-2000-20261218    gcc-10.5.0
sh           randconfig-2000-20261219    gcc-16.2.0
sh           randconfig-2001-20261218    gcc-12.5.0
sh           randconfig-2001-20261219    gcc-16.2.0
sh           randconfig-2002-20261218    gcc-14.4.0
sh           randconfig-2002-20261219    gcc-16.2.0
sh           randconfig-2003-20261218    gcc-12.5.0
sh           randconfig-2003-20261219    gcc-16.2.0
sh           randconfig-2004-20261218    gcc-10.5.0
sh           randconfig-2004-20261219    gcc-16.2.0
sh           randconfig-2005-20261218    gcc-16.2.0
sh           randconfig-2005-20261219    gcc-16.2.0
sh           randconfig-2006-20261218    gcc-16.2.0
sh           randconfig-2006-20261219    gcc-16.2.0
sh           randconfig-2007-20261218    gcc-16.2.0
sh           randconfig-2007-20261219    gcc-16.2.0
sh           randconfig-2200-20261218    gcc-16.2.0 smatch
sh           randconfig-2200-20261219    gcc-13.5.0 smatch
sh          randconfig-r2101-20261219    clang-24   cocci
sh          randconfig-r2105-20261218    gcc-16.2.0 cocci
sparc                    alldefconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261218    gcc-14.4.0
sparc        randconfig-2000-20261219    gcc-14
sparc        randconfig-2001-20261218    gcc-16.2.0
sparc        randconfig-2001-20261219    gcc-14
sparc        randconfig-2002-20261218    gcc-16.2.0
sparc        randconfig-2002-20261219    gcc-15.3.0
sparc        randconfig-2003-20261218    gcc-8.5.0
sparc        randconfig-2003-20261219    gcc-15.3.0
sparc        randconfig-2200-20261218    gcc-8.5.0  smatch
sparc        randconfig-2200-20261219    gcc-16.2.0 smatch
sparc       randconfig-r2300-20261218    gcc-8.5.0  sparse
sparc       randconfig-r2310-20261219    gcc-8.5.0  sparse
sparc64                  allmodconfig    gcc-16.2.0
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261218    clang-22
sparc64      randconfig-2000-20261219    gcc-14
sparc64      randconfig-2001-20261218    gcc-13.5.0
sparc64      randconfig-2001-20261219    gcc-14
sparc64      randconfig-2002-20261218    gcc-15.3.0
sparc64      randconfig-2002-20261219    gcc-15.3.0
sparc64      randconfig-2003-20261218    clang-24
sparc64      randconfig-2003-20261219    gcc-15.3.0
sparc64      randconfig-2200-20261218    gcc-8.5.0  smatch
sparc64      randconfig-2200-20261219    clang-24   smatch
sparc64     randconfig-r2302-20261219    gcc-8.5.0  sparse
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261218    clang-24
um           randconfig-2000-20261219    gcc-14
um           randconfig-2001-20261218    clang-24
um           randconfig-2001-20261219    gcc-14
um           randconfig-2002-20261218    gcc-13
um           randconfig-2002-20261219    gcc-15.3.0
um           randconfig-2003-20261218    clang-17
um           randconfig-2003-20261219    gcc-15.3.0
um           randconfig-2200-20261218    clang-17   smatch
um           randconfig-2200-20261219    gcc-14     smatch
um          randconfig-r2104-20261219    clang-24   cocci
um          randconfig-r2304-20261218    gcc-14     sparse
um                   x86_64_defconfig    clang-24
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261218    gcc-14
x86_64       randconfig-2000-20261219    gcc-14
x86_64       randconfig-2001-20261218    clang-23
x86_64       randconfig-2001-20261219    gcc-14
x86_64       randconfig-2002-20261218    clang-23
x86_64       randconfig-2002-20261219    gcc-14
x86_64       randconfig-2003-20261218    gcc-14
x86_64       randconfig-2003-20261219    gcc-14
x86_64       randconfig-2004-20261218    clang-23
x86_64       randconfig-2004-20261219    gcc-14
x86_64       randconfig-2005-20261218    gcc-14
x86_64       randconfig-2005-20261219    gcc-14
x86_64       randconfig-2006-20261218    gcc-14
x86_64       randconfig-2006-20261219    gcc-14
x86_64       randconfig-2007-20261218    gcc-14
x86_64       randconfig-2007-20261219    gcc-14
x86_64       randconfig-2008-20261218    gcc-14
x86_64       randconfig-2008-20261219    gcc-14
x86_64       randconfig-2009-20261218    clang-23
x86_64       randconfig-2009-20261219    gcc-14
x86_64       randconfig-2010-20261218    clang-23
x86_64       randconfig-2010-20261219    gcc-14
x86_64       randconfig-2011-20261218    clang-23
x86_64       randconfig-2011-20261219    gcc-14
x86_64       randconfig-2100-20261218    clang-23   cocci
x86_64       randconfig-2100-20261219    gcc-14     cocci
x86_64       randconfig-2101-20261218    clang-23   cocci
x86_64       randconfig-2101-20261219    gcc-14     cocci
x86_64       randconfig-2102-20261218    clang-23   cocci
x86_64       randconfig-2102-20261219    gcc-14     cocci
x86_64       randconfig-2103-20261218    clang-23   cocci
x86_64       randconfig-2103-20261219    gcc-14     cocci
x86_64       randconfig-2104-20261218    clang-23   cocci
x86_64       randconfig-2104-20261219    gcc-14     cocci
x86_64       randconfig-2105-20261218    gcc-14     cocci
x86_64       randconfig-2105-20261219    gcc-14     cocci
x86_64       randconfig-2200-20261218    clang-23   smatch
x86_64       randconfig-2200-20261219    clang-23   smatch
x86_64       randconfig-2300-20261218    clang-23   sparse
x86_64       randconfig-2300-20261219    gcc-14     sparse
x86_64       randconfig-2301-20261218    gcc-13     sparse
x86_64       randconfig-2301-20261219    gcc-12     sparse
x86_64       randconfig-2302-20261218    gcc-14     sparse
x86_64       randconfig-2302-20261219    gcc-14     sparse
x86_64                       rhel-9.4    gcc-14
x86_64                   rhel-9.4-bpf    gcc-14
x86_64                  rhel-9.4-func    gcc-14
x86_64            rhel-9.4-kselftests    gcc-14
x86_64                 rhel-9.4-kunit    gcc-14
x86_64                   rhel-9.4-ltp    gcc-14
x86_64                  rhel-9.4-rust    clang-23
xtensa                   allyesconfig    gcc-16.2.0
xtensa          nommu_kc705_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261218    gcc-12.5.0
xtensa       randconfig-2000-20261219    gcc-15.3.0
xtensa       randconfig-2001-20261218    gcc-8.5.0
xtensa       randconfig-2001-20261219    gcc-15.3.0
xtensa       randconfig-2002-20261218    gcc-12.5.0
xtensa       randconfig-2002-20261219    gcc-15.3.0
xtensa       randconfig-2003-20261218    gcc-10.5.0
xtensa       randconfig-2003-20261219    gcc-15.3.0
xtensa       randconfig-2200-20261218    gcc-8.5.0  smatch
xtensa       randconfig-2200-20261219    gcc-8.5.0  smatch
xtensa      randconfig-r2111-20261218    gcc-16.2.0 cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

