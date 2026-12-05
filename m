Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A58A606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 20:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gYM5XEXU
Received: by kanga.kvack.org (Postfix)
	id 6427F6B00EF; Sat,  5 Dec 2026 15:07:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5F3496B05B1; Sat,  5 Dec 2026 15:07:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4E1FD6B05B2; Sat,  5 Dec 2026 15:07:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D462B6B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 15:07:45 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5144D1206C3
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 20:07:45 +0000 (UTC)
X-FDA: 85511014890.13.1AA1216
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	by imf04.hostedemail.com (Postfix) with ESMTP id 92D7A40008
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 20:07:42 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=gYM5XEXU;
	spf=pass (imf04.hostedemail.com: domain of lkp@intel.com designates 198.175.65.12 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796501263;
	b=dYyZukTw4gUFiymC4EbTWrl+cz/Dp8Vi+/NoNiZX55rbW9kkmdqeLa4dEbc5gbJNyzY10+
	brTMSKVwmi0dVk/0XJv1ZrGs+OjijUDuIm/iU8x/xYCwNUOIrylULfJHLY9wBBwiERQ6Ay
	qyOpNfJ0yrN0xNZVkR6IUyhl7hTw3wI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796501263;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=zXtrXtWzn/R666jgvJZmelN7UukCJg4TlHPdAYBzJYs=;
	b=dZSMIBCw2GsIUw+u67+HtoLiNEFufrKOytfu2L9tWW27xBKuLrw8iTnMrP1aLkTMXVbkvv
	s8U8ldCuMPXgXNo8Ft6OZjwHQOUj8J0jJ2Si/VK89iYlf83dVyXBGn6tj+IajpixdFFOFZ
	O7vziY/io20zjZ0WJ+5OtyHOhMYoqF0=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=gYM5XEXU;
	spf=pass (imf04.hostedemail.com: domain of lkp@intel.com designates 198.175.65.12 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796501262; x=1828037262;
  h=date:from:to:cc:subject:message-id;
  bh=zXtrXtWzn/R666jgvJZmelN7UukCJg4TlHPdAYBzJYs=;
  b=gYM5XEXU3Kx1eAVjqzggq9eXTSkHGjGhg3JW7YMQUhyv1QiLnZ7AsxUY
   iYvtUXeIjGKv7ULfrDCzR1HxHbkn/lYUcjj4L4Y8nraMoYhD7GJrfK6PZ
   +RPzxP+aBtQ/VWyLVVO6VfzIC1qfMZhGYhVYYGhtUr/j9EttF6FmBSs/6
   z1x06BTR3TA2mPi/6xtwqgg1T8yL+94iAtccKaA9CZMv51dO9HuD/aVci
   ZvKh2lygyvopqJX4ELHhfIKpdOaNmnrEIJV0h+6uvchzKYAvq9BS9Hz0X
   anpDlNjm8hgndz1+wlWdBu68Zb/CXR321c8VbREfcc3k46oZqNgp8ah7k
   A==;
X-CSE-ConnectionGUID: 6QgtMAiITwKt0ujBb7nzvQ==
X-CSE-MsgGUID: NuRc91mFQf2JLePNQqJDmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5379242"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5379242"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 12:07:41 -0800
X-CSE-ConnectionGUID: E8nukcZ1RouPa/WANAsNvg==
X-CSE-MsgGUID: vdjQMdL3Rx6RmHUJs+LUGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14330504"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa002.jf.intel.com with ESMTP; 05 Dec 2026 12:07:40 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZw2j-00000001muz-2ZMc;
	Sat, 05 Dec 2026 20:07:37 +0000
Date: Sun, 06 Dec 2026 04:06:41 +0800
From: kernel test robot <lkp@intel.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Linux Memory Management List <linux-mm@kvack.org>,
 Mark Brown <broonie@kernel.org>
Subject: [linux-next:master] BUILD REGRESSION
 29beb21c21ada7207692b2d69fc58dcd15dab6e9
Message-ID: <20261206040641.Nb47kTrh-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Stat-Signature: 9o1p1iin6r5fmhqmp9wkt4n6oskodg3b
X-Rspam-User:
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 92D7A40008
X-Rspamd-Server: rspam01
X-HE-Tag: 1796501262-227447
X-HE-Meta: U2FsdGVkX1+1YWg7H/33ge/qygHwD7cDem1KpxK1AgbiMwJxJicqP6Bgu8GLaUGhBE5AejgSJNHlRpxIoFuKSlanioM6Ocm2x4LfhEdozPe00EZW3d8ElG0SYn38U2+07v11A4u0x3T1XzExjr2XxiZ5GD4vxNOTR3mxLtp+HDKpwQ4uFzN4bEfxXls7jqYE7tZhYMnrB0ytUOQJv+Po3PkC37bFLTLAU4nVc14uEbcpAXK3R5ipgODiRhpuphLNKhwX1uHX/N9DG5KTrsBzBkS1sxkUJHobVvmhfsPHh/a3MYzYVrWCJDitMc2uxTMW8ndEXjij4aM24nk2jmRR35OftViEjmrqYZIs5oAn1yaP3YH6qMQ4Wf0vnMZ6/4P2k+yxk5hkxfa1GAd1fGKj5bYoJrhWnvjVo6ZF+wPT72LM1qe+MFcuV6y36eC0Ktgfs6sf0sM91MzjxTj5kaDsLLMzV1HgUZVJHTKIxksLVpx0ItLIWFT02qggxqL4hVEXTepdje0PgSRte3wMTxuDiyCBEW+2WC4pGjnpyZ0ZeexQcukqL69mYQ6IuJotCASvbE52zwBJGhlpCioulxJKflTHPTYayaNx0SL4CgG60Du7zuThsdOB5UtiM7Sq7v0AUGhPl54bakXgici8pq2jgoVOn/jzxqThyRP9CslnEyrFRuHZCLllFmQACIRiXnyrIrlRiJuQLwcNsvSCngH1I6uy968ZRJ6jqYyF2+tapGpX6eoUUXCVSBc+tiq0IydpvwbX/ZKCcVluERsKpRFBeicwogp3V0du22pN04UoUep/JGKteTKLRq9/szTI4lavnBSOShFXfvv6A8R5Kp3ZRw8SIgp8FuUR8m7AweSnYAOfQagg+Q8TP47yF8c8JhQoOGgC+9R9rMh8LhzQpet1C3CTR35QIU3mMAcOzGmsoE9e84KbDP4+nVQaTy0qF3AyoL/FmwrDVr4ENxLnQar
 Ld20sqhr
 m3rKeQnXXZjNydq0c9ltUEqVPH1OcqXwDon5FgCEnafL6klvevR7PWZAuQnyEbhtmRk804NjmNQbK8jKQPjGbCMSm7FUGbSujORwqrCbv9gKCXal8hR/50s3dLEmUtJk71OSt/vbrPNsXueweEZMhnMF9NPjsTofCNzxXh/B0kb6zSYLUXr5yca/x8N+LriHCtrgafJ9WVEkQXMmXlT4wGR4jZ3zZuqRl6wfEOSEtkQg6l0gkglYduudg6FR4N/u+APcekytoCHfko1yEzvzKVINCQx6+3p+w+bkk8UV59BJN2wX+0mO1w85CPHgwxM6f97N2F31UG4c6g4vY408PDBSJP85pfbOvKmFXDcwuwwgS2uZu8ec/yv1PrzbXh8pKx2lkfSPywHVwSlmlZhwM9aQ+/Djw05ItsMAGXrn+MAZBPXhyy+r5pxAF4vc0bW65jyS1mj4KHyQPha0vs9jrzTdt3btjzGNqOofNIgNlql9X3Zhgti1uybJpLg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
branch HEAD: 29beb21c21ada7207692b2d69fc58dcd15dab6e9  Add linux-next specific files for 20261204

Error/Warning (recently discovered and may have been fixed):

    https://lore.kernel.org/oe-kbuild-all/20261205073001.jiz2aUe8-lkp@intel.com

    ERROR: modpost: drivers/media/platform/qcom/camss/qcom-camss.ko: symbol 'clk_set_rate_range' undefined!
    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: sdhci@d8000 (marvell,armada-380-sdhci): Unevaluated properties are not allowed ('#address-cells', '#size-cells', 'bus-width', 'no-1-8-v', 'non-removable', 'wifi@1', 'wp-inverted' were unexpected)
    include/asm-generic/pgtable-nop4d.h:9:18: error: unknown type name 'pgd_t'; did you mean 'pid_t'?
    include/linux/mm.h:3639:22: error: pointer/integer type mismatch in conditional expression [-Wint-conversion]
    include/linux/pgtable.h:1544:13: error: implicit declaration of function 'pgd_none'; did you mean 'pud_none'? [-Wimplicit-function-declaration]
    include/linux/pgtable.h:1546:22: error: implicit declaration of function 'pgd_bad'; did you mean 'pud_bad'? [-Wimplicit-function-declaration]

Unverified Error/Warning (likely false positive, kindly check if interested):

    https://lore.kernel.org/oe-kbuild/20261205134643.vN2WNFR0-lkp@intel.com

    kernel/bpf/core.c:1360:1-7: preceding lock on line 1284

Error/Warning ids grouped by kconfigs:

recent_errors
|-- arm-allnoconfig
|   `-- arch-arm-boot-dts-marvell-armada-linksys-rango.dtb:sdhci-d8000-(marvell-armada-sdhci):Unevaluated-properties-are-not-allowed-(-address-cells-size-cells-bus-width-no-v-non-removable-wifi-wp-inverted-we
|-- openrisc-allmodconfig
|   |-- include-asm-generic-pgtable-nop4d.h:error:unknown-type-name-pgd_t
|   |-- include-linux-mm.h:error:pointer-integer-type-mismatch-in-conditional-expression
|   |-- include-linux-pgtable.h:error:implicit-declaration-of-function-pgd_bad
|   `-- include-linux-pgtable.h:error:implicit-declaration-of-function-pgd_none
|-- sh-allmodconfig
|   `-- ERROR:drivers-media-platform-qcom-camss-qcom-camss.ko:symbol-clk_set_rate_range-undefined
`-- sh-randconfig-r2101-20261205
    `-- kernel-bpf-core.c:preceding-lock-on-line

elapsed time: 802m

configs tested: 356
configs skipped: 4

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261204    gcc-8.5.0
alpha                 randconfig-2001-20261204    gcc-8.5.0
alpha                 randconfig-2200-20261204    gcc-8.5.0  smatch
alpha                randconfig-r2107-20261204    gcc-8.5.0  cocci
alpha                randconfig-r2307-20261204    gcc-11.5.0 sparse
alpha                randconfig-r2308-20261204    gcc-12.5.0 sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261205    gcc-15.3.0
arc                   randconfig-1000-20261206    gcc-8.5.0
arc                   randconfig-1001-20261205    gcc-15.3.0
arc                   randconfig-1001-20261206    gcc-8.5.0
arc                   randconfig-2000-20261204    gcc-15.3.0
arc                   randconfig-2001-20261204    gcc-15.3.0
arc                   randconfig-2001-20261204    gcc-8.5.0
arc                   randconfig-2002-20261204    gcc-15.3.0
arc                   randconfig-2003-20261204    gcc-15.3.0
arc                   randconfig-2003-20261204    gcc-9.5.0
arc                   randconfig-2004-20261204    gcc-15.3.0
arc                   randconfig-2004-20261204    gcc-8.5.0
arc                   randconfig-2005-20261204    gcc-15.3.0
arc                   randconfig-2005-20261204    gcc-9.5.0
arc                   randconfig-2200-20261204    gcc-8.5.0  smatch
arc                  randconfig-r2300-20261204    gcc-10.5.0 sparse
arm                               alldefconfig    gcc-16.2.0
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                         clps711x_defconfig    gcc-16.2.0
arm                                  defconfig    gcc-16.2.0
arm                        omap2plus_defconfig    gcc-16.2.0
arm                           pxa168_defconfig    gcc-16.2.0
arm                           pxa910_defconfig    gcc-16.2.0
arm                   randconfig-1000-20261205    gcc-15.3.0
arm                   randconfig-1000-20261206    gcc-8.5.0
arm                   randconfig-1001-20261205    gcc-15.3.0
arm                   randconfig-1001-20261206    gcc-8.5.0
arm                   randconfig-1002-20261205    gcc-15.3.0
arm                   randconfig-1002-20261206    gcc-8.5.0
arm                   randconfig-1003-20261205    gcc-15.3.0
arm                   randconfig-1003-20261206    gcc-8.5.0
arm                   randconfig-2000-20261204    gcc-15.3.0
arm                   randconfig-2001-20261204    gcc-15.3.0
arm                   randconfig-2002-20261204    gcc-15.3.0
arm                   randconfig-2200-20261204    gcc-8.5.0  smatch
arm                  randconfig-r2302-20261204    gcc-10.5.0 sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261204    gcc-15.3.0
arm64                 randconfig-2001-20261204    gcc-15.3.0
arm64                 randconfig-2002-20261204    gcc-15.3.0
arm64                 randconfig-2200-20261204    gcc-14.4.0 smatch
arm64                randconfig-r2102-20261204    clang-17   cocci
arm64                randconfig-r2104-20261204    clang-17   cocci
arm64                randconfig-r2109-20261204    clang-24   cocci
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261204    clang-24
csky                  randconfig-2001-20261204    clang-24
csky                  randconfig-2200-20261204    gcc-16.2.0 smatch
csky                 randconfig-r2101-20261204    gcc-16.2.0 cocci
csky                 randconfig-r2303-20261204    gcc-10.5.0 sparse
csky                 randconfig-r2303-20261204    gcc-16.2.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261205    gcc-8.5.0
hexagon               randconfig-1000-20261206    gcc-10.5.0
hexagon               randconfig-1001-20261205    gcc-8.5.0
hexagon               randconfig-1001-20261206    gcc-10.5.0
hexagon               randconfig-2000-20261204    clang-24
hexagon               randconfig-2001-20261204    clang-24
hexagon               randconfig-2200-20261204    clang-17   smatch
hexagon              randconfig-r2100-20261204    clang-17   cocci
hexagon              randconfig-r2107-20261204    clang-24   cocci
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261206    gcc-12
i386                  randconfig-1001-20261206    gcc-12
i386                  randconfig-1002-20261206    gcc-12
i386                  randconfig-1003-20261206    gcc-12
i386                  randconfig-1004-20261206    gcc-12
i386                  randconfig-1005-20261206    gcc-12
i386                  randconfig-1006-20261206    gcc-12
i386                  randconfig-2000-20261204    gcc-14
i386                  randconfig-2001-20261204    gcc-14
i386                  randconfig-2002-20261204    gcc-14
i386                  randconfig-2003-20261204    gcc-14
i386                  randconfig-2004-20261204    gcc-14
i386                  randconfig-2005-20261204    gcc-14
i386                  randconfig-2100-20261204    clang-22   cocci
i386                  randconfig-2100-20261204    gcc-14     cocci
i386                  randconfig-2101-20261204    gcc-14     cocci
i386                  randconfig-2102-20261204    gcc-14     cocci
i386                  randconfig-2103-20261204    gcc-14     cocci
i386                  randconfig-2104-20261204    clang-22   cocci
i386                  randconfig-2104-20261204    gcc-14     cocci
i386                  randconfig-2105-20261204    gcc-12     cocci
i386                  randconfig-2105-20261204    gcc-14     cocci
i386                  randconfig-2200-20261204    gcc-14     smatch
i386                  randconfig-2300-20261204    gcc-14     sparse
i386                  randconfig-2301-20261204    gcc-14     sparse
i386                  randconfig-2302-20261204    gcc-14     sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261205    gcc-8.5.0
loongarch             randconfig-1000-20261206    gcc-10.5.0
loongarch             randconfig-1001-20261205    gcc-8.5.0
loongarch             randconfig-1001-20261206    gcc-10.5.0
loongarch             randconfig-2000-20261204    clang-24
loongarch             randconfig-2001-20261204    clang-24
loongarch             randconfig-2200-20261204    clang-18   smatch
loongarch            randconfig-r2105-20261204    clang-17   cocci
loongarch            randconfig-r2311-20261204    gcc-16.2.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                        m5208evb_defconfig    gcc-11.5.0
m68k                        m5275evb_defconfig    gcc-11.5.0
m68k                  randconfig-2000-20261204    gcc-8.5.0
m68k                  randconfig-2001-20261204    gcc-8.5.0
m68k                  randconfig-2200-20261204    gcc-16.2.0 smatch
m68k                 randconfig-r2106-20261204    gcc-8.5.0  cocci
m68k                 randconfig-r2111-20261204    gcc-8.5.0  cocci
m68k                 randconfig-r2305-20261204    gcc-10.5.0 sparse
m68k                 randconfig-r2310-20261204    gcc-12.5.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261204    gcc-8.5.0
microblaze            randconfig-2001-20261204    gcc-8.5.0
microblaze            randconfig-2200-20261204    gcc-13.5.0 smatch
microblaze           randconfig-r2103-20261204    gcc-13.5.0 cocci
microblaze           randconfig-r2304-20261204    gcc-10.5.0 sparse
microblaze           randconfig-r2305-20261204    gcc-8.5.0  sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                   cavium_octeon_defconfig    gcc-16.2.0
mips                      decstation_defconfig    gcc-11.5.0
mips                            ip22_defconfig    gcc-16.2.0
mips                       maltaaprp_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261204    gcc-15.3.0
mips                  randconfig-2001-20261204    gcc-15.3.0
mips                  randconfig-2002-20261204    gcc-15.3.0
mips                  randconfig-2200-20261204    gcc-11.5.0 smatch
mips                 randconfig-r2105-20261204    gcc-14.4.0 cocci
mips                 randconfig-r2109-20261204    gcc-8.5.0  cocci
mips                 randconfig-r2110-20261204    gcc-8.5.0  cocci
mips                 randconfig-r2306-20261204    gcc-8.5.0  sparse
nios2                             alldefconfig    gcc-11.5.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261205    gcc-8.5.0
nios2                 randconfig-1000-20261206    gcc-10.5.0
nios2                 randconfig-1001-20261205    gcc-8.5.0
nios2                 randconfig-1001-20261206    gcc-10.5.0
nios2                 randconfig-2000-20261204    clang-24
nios2                 randconfig-2000-20261204    gcc-11.5.0
nios2                 randconfig-2001-20261204    clang-24
nios2                 randconfig-2001-20261204    gcc-9.5.0
nios2                 randconfig-2200-20261204    gcc-8.5.0  smatch
nios2                randconfig-r2309-20261204    gcc-12.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261204    gcc-15.3.0
openrisc              randconfig-2001-20261204    gcc-15.3.0
openrisc              randconfig-2002-20261204    gcc-15.3.0
openrisc              randconfig-2200-20261204    gcc-9.5.0  smatch
openrisc             randconfig-r2307-20261204    gcc-12.5.0 sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-2000-20261204    clang-24
parisc                randconfig-2000-20261204    gcc-9.5.0
parisc                randconfig-2001-20261204    clang-24
parisc                randconfig-2001-20261204    gcc-8.5.0
parisc                randconfig-2200-20261204    gcc-11.5.0 smatch
parisc               randconfig-r2106-20261204    gcc-8.5.0  cocci
parisc               randconfig-r2302-20261204    gcc-16.2.0 sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                     amigaone_defconfig    gcc-16.2.0
powerpc                    currituck_defconfig    gcc-11.5.0
powerpc                        eiger_defconfig    gcc-11.5.0
powerpc                      powernv_defconfig    gcc-16.2.0
powerpc               randconfig-2000-20261204    clang-17
powerpc               randconfig-2000-20261204    gcc-14.4.0
powerpc               randconfig-2001-20261204    clang-17
powerpc               randconfig-2002-20261204    clang-17
powerpc               randconfig-2002-20261204    clang-18
powerpc               randconfig-2200-20261204    clang-24   smatch
powerpc64             randconfig-2000-20261204    clang-17
powerpc64             randconfig-2001-20261204    clang-17
powerpc64             randconfig-2001-20261204    gcc-8.5.0
powerpc64             randconfig-2002-20261204    clang-17
powerpc64             randconfig-2002-20261204    gcc-12.5.0
powerpc64             randconfig-2200-20261204    gcc-10.5.0 smatch
powerpc64            randconfig-r2101-20261204    clang-17   cocci
powerpc64            randconfig-r2301-20261204    gcc-10.5.0 sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261206    gcc-16.2.0
riscv                 randconfig-1001-20261206    gcc-16.2.0
riscv                 randconfig-2000-20261204    clang-17
riscv                 randconfig-2001-20261204    clang-17
riscv                 randconfig-2002-20261204    clang-17
riscv                 randconfig-2003-20261204    clang-17
riscv                 randconfig-2004-20261204    clang-17
riscv                 randconfig-2005-20261204    clang-17
riscv                 randconfig-2200-20261204    gcc-8.5.0  smatch
riscv                randconfig-r2102-20261204    clang-21   cocci
riscv                randconfig-r2108-20261204    gcc-12.5.0 cocci
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261205    gcc-15.3.0
s390                  randconfig-1000-20261206    gcc-16.2.0
s390                  randconfig-1001-20261205    gcc-15.3.0
s390                  randconfig-1001-20261206    gcc-16.2.0
s390                  randconfig-2000-20261204    gcc-8.5.0
s390                  randconfig-2001-20261204    gcc-8.5.0
s390                  randconfig-2002-20261204    gcc-8.5.0
s390                  randconfig-2003-20261204    gcc-8.5.0
s390                  randconfig-2004-20261204    gcc-8.5.0
s390                  randconfig-2005-20261204    gcc-8.5.0
s390                  randconfig-2200-20261204    gcc-8.5.0  smatch
s390                 randconfig-r2301-20261204    clang-24   sparse
s390                 randconfig-r2311-20261204    gcc-12.5.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                          apsh4a3a_defconfig    gcc-16.2.0
sh                                   defconfig    gcc-14
sh                             hp6xx_defconfig    gcc-16.2.0
sh                           lboxre2_defconfig    gcc-16.2.0
sh                    randconfig-1000-20261205    gcc-15.3.0
sh                    randconfig-1000-20261206    gcc-16.2.0
sh                    randconfig-1001-20261205    gcc-15.3.0
sh                    randconfig-1001-20261206    gcc-16.2.0
sh                    randconfig-2000-20261204    gcc-11.5.0
sh                    randconfig-2001-20261204    gcc-11.5.0
sh                    randconfig-2002-20261204    gcc-11.5.0
sh                    randconfig-2003-20261204    gcc-11.5.0
sh                    randconfig-2004-20261204    gcc-11.5.0
sh                    randconfig-2005-20261204    gcc-11.5.0
sh                    randconfig-2200-20261204    gcc-9.5.0  smatch
sh                   randconfig-r2103-20261204    clang-17   cocci
sh                   randconfig-r2104-20261204    gcc-15.3.0 cocci
sh                   randconfig-r2300-20261204    gcc-9.5.0  sparse
sh                   randconfig-r2306-20261204    gcc-12.5.0 sparse
sh                            se7206_defconfig    gcc-11.5.0
sh                            se7343_defconfig    gcc-16.2.0
sh                    secureedge5410_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261206    clang-17
sparc                 randconfig-1001-20261206    clang-17
sparc                 randconfig-2000-20261204    gcc-14
sparc                 randconfig-2000-20261204    gcc-8.5.0
sparc                 randconfig-2001-20261204    gcc-14
sparc                 randconfig-2001-20261204    gcc-8.5.0
sparc                 randconfig-2200-20261204    gcc-16.2.0 smatch
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261206    clang-17
sparc64               randconfig-1001-20261206    clang-17
sparc64               randconfig-2000-20261204    clang-24
sparc64               randconfig-2000-20261204    gcc-14
sparc64               randconfig-2001-20261204    clang-24
sparc64               randconfig-2001-20261204    gcc-14
sparc64               randconfig-2200-20261204    gcc-8.5.0  smatch
sparc64              randconfig-r2308-20261204    clang-20   sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261206    clang-17
um                    randconfig-1001-20261206    clang-17
um                    randconfig-2000-20261204    gcc-14
um                    randconfig-2001-20261204    gcc-14
um                    randconfig-2200-20261204    clang-21   smatch
um                   randconfig-r2108-20261204    gcc-8.5.0  cocci
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261205    gcc-14
x86_64      buildonly-randconfig-1001-20261205    gcc-14
x86_64      buildonly-randconfig-1002-20261205    gcc-14
x86_64      buildonly-randconfig-1003-20261205    gcc-14
x86_64      buildonly-randconfig-1004-20261205    gcc-14
x86_64      buildonly-randconfig-1005-20261205    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-2000-20261204    gcc-14
x86_64                randconfig-2001-20261204    gcc-14
x86_64                randconfig-2002-20261204    gcc-14
x86_64                randconfig-2003-20261204    gcc-14
x86_64                randconfig-2004-20261204    gcc-14
x86_64                randconfig-2005-20261204    gcc-14
x86_64                randconfig-2100-20261204    gcc-14     cocci
x86_64                randconfig-2101-20261204    gcc-14     cocci
x86_64                randconfig-2102-20261204    gcc-14     cocci
x86_64                randconfig-2103-20261204    gcc-14     cocci
x86_64                randconfig-2104-20261204    gcc-14     cocci
x86_64                randconfig-2105-20261204    gcc-14     cocci
x86_64                randconfig-2200-20261204    clang-22   smatch
x86_64                randconfig-2300-20261204    gcc-14     sparse
x86_64                randconfig-2301-20261204    gcc-14     sparse
x86_64                randconfig-2302-20261204    gcc-14     sparse
x86_64               randconfig-r2100-20261204    clang-17   cocci
x86_64               randconfig-r2111-20261204    gcc-14     cocci
x86_64               randconfig-r2304-20261204    clang-22   sparse
x86_64               randconfig-r2310-20261204    clang-22   sparse
x86_64                                rhel-9.4    clang-22
x86_64                                rhel-9.4    gcc-14
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                           rhel-9.4-func    gcc-14
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                     rhel-9.4-kselftests    gcc-14
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-1000-20261206    clang-17
xtensa                randconfig-1001-20261206    clang-17
xtensa                randconfig-2000-20261204    clang-24
xtensa                randconfig-2001-20261204    clang-24
xtensa                randconfig-2200-20261204    gcc-11.5.0 smatch
xtensa               randconfig-r2110-20261204    gcc-11.5.0 cocci
xtensa                          virt_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

