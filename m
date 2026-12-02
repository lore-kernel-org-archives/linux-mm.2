Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3AE37606A33E
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 13:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cAqvEwq2
Received: by kanga.kvack.org (Postfix)
	id 63F5C6B05B1; Wed,  2 Dec 2026 08:23:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5EF596B05F7; Wed,  2 Dec 2026 08:23:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 505186B05F8; Wed,  2 Dec 2026 08:23:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1D7CD6B05F7
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:23:14 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A59371602EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:23:13 +0000 (UTC)
X-FDA: 85499109066.05.6D58567
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	by imf12.hostedemail.com (Postfix) with ESMTP id 10B4640017
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:23:10 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=cAqvEwq2;
	spf=pass (imf12.hostedemail.com: domain of lkp@intel.com designates 198.175.65.17 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796217791;
	b=Jx2KclJdqeTot9YPDD6FyvqFXsCQXe3vWZ0nBZrTK6+Wed1aLOJphXqHs57J+3F8hu4ua9
	X9AACmIuprgs6wb6+wFbGvga4TLeJTWylNk47SVsCT0YByeWjMXfe9YdyorSAZ9eJem2bd
	KbSX7VMj3/7JCiWOEoKx1iK01hzh4Fo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796217791;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=RjeySmtvQKPUZGlURH3zhnCqBn24xdaMxGH7534klEM=;
	b=c4tHkBB02S6Iw2jX4dznZaHitnOImsVS9SNsk0sTqq2fQvSQ1MFWuqual+M4dk1NbIMxnG
	U1xMBPEG7KHXLQlSNRtS7SXK5vL2wKBecPe/lynURcwYNaZLV24WE33bk4Yzenn8KRjuEU
	5yrOhbLdybrBSGDCtje65r72JclbZ5E=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=cAqvEwq2;
	spf=pass (imf12.hostedemail.com: domain of lkp@intel.com designates 198.175.65.17 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796217792; x=1827753792;
  h=date:from:to:cc:subject:message-id;
  bh=RjeySmtvQKPUZGlURH3zhnCqBn24xdaMxGH7534klEM=;
  b=cAqvEwq2rgYszFs+Q7JwZk0nQqaRcbtlk+vgHX536s/Yrgybhj/pBAAc
   hhGqGAWwiqcx8yUaKYVTvHfxtbzWukuaMKiWlXe/hfyp8mlx++mulVxJi
   GDOFtUHmeeVEET97kabkM+sIpOng3eXKo7Xi/dUiWL4q0L3ueaRMHaUAf
   q1cckZ/sC7MrkK5HsjZj2qePILLaiI3lavq9E3SCPmebPlK1H/3t7qGq5
   wIFkQdoFJ/5e5Sk0aSGOAcRr9QO8wV1a1vDvDy4OkdMGR3uCjGQOspqAt
   OTGElDls0hB4sDIxa8Stg6v8Py6s5mzkp9Iwew1m5Td3sDxQ60fenPv5x
   g==;
X-CSE-ConnectionGUID: yfnzEqUnT/CNOtxYMKat1g==
X-CSE-MsgGUID: sPDkNw1gRfOm1rMwhAesOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5140714"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5140714"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 05:23:11 -0800
X-CSE-ConnectionGUID: 6QyHrFPbR2u5vIRcVeASXg==
X-CSE-MsgGUID: Jy6l19ieTTu3zjAmzn0Pcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13896408"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa009.jf.intel.com with ESMTP; 02 Dec 2026 05:22:53 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYkIL-00000001f58-2QdP;
	Wed, 02 Dec 2026 13:22:49 +0000
Date: Wed, 02 Dec 2026 21:22:13 +0800
From: kernel test robot <lkp@intel.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Linux Memory Management List <linux-mm@kvack.org>,
 Mark Brown <broonie@kernel.org>
Subject: [linux-next:master] BUILD REGRESSION
 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
Message-ID: <20261202212213.ZPIGGyHm-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 10B4640017
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: dduhcukrwi4xzwu18d81fzzdxh3dxh74
X-HE-Tag: 1796217790-419061
X-HE-Meta: U2FsdGVkX1/Bu9BnYouW5N6ZnMmdqaxLV/aiy8mzW4FI4Bu39CrxruiLjAWirfVB8wHnYcFQzxL8Ke88cQri+rDLs1k+XbhLNUcIqXJ4w7oq+8ssrgzv/npuBX7v5YbltW79X4WKl5Qpl/2E2KG8CTCMeRI/qD2P8IAWOsiB1Nqg0boN0a6xXRhyuWPKBu7I9Rh3AEAkkOb9XttlSb0Cs2eo4KkK0bK8tOWeP4aqV9r0d0r+sXhJ28xzPa1LIDkmMcZAYdYMZJait8599EbDKtKglcZAA+RH2kY9lIicj2ZJQtiENWL1JI5I1fY55HmDPZtSTTLk2uP6Mr/f0vkxvUDRRNxMXVPbqSvcjdDtZPTU2amg+tqrnCFnt/jqFgClwLzMvvBj3Y131WsKYCuFTIp9MSGNNctThNIrSgRSiu5xroU1+EG+lv7aKP369QyOpvbrvaDxf80jKySzuj1hF4Oaxfi5lQBbvMwqwxeWwA3H3xsDgLHuTV6YSLXhZWkZWjOuT1nkYOj9GdWllRanSGVeMG4FDQfPHYfKkCInfHLA3Ckeg/XsI4uzT6dNgslUSgYfKKtHJQS4uTUUJOCuLocfvRgS62rH4g3OQYFVGAOcYpYwmlvYlCwrQp9jF1h/0ciMff4qdBkrnTdjqhKDFzX8S4cmfh7UU5yK9epCxwTDMqqGuQZrjZ0yyD6sya6UPxd04Jv/HA6xS/QeaiE5rb9M2V5elsuZBlR7MVjWHc0E8ZhMQYZGjwWKn+KaQ4cXAoG7SIcw4QjIXbetQw8Gt4XieJiXGJSSFis6P274rJNSjCOlaWjzVY/7uaxXCiL9m8nHYZrqU7AWqE7a2kqjv20j+qgG2NJWuMjhsRoLKICDNIDIB1s/5tes6kvjn0hjVro7FSCamICpHIqPW+cGzPwCSqOJI4N0x9I0AgfgGVmj0TKJZQqDLEyL0BRdIImBlgVc0dmpu2ulW0Pg3up
 bocuQ9Nx
 GHU9JUx0MhYMI89qWvf6EE7WGOaau+Rswa5QCB4MU+cKNshkXqCg7VnMapAK0RYVv5O1oD8WxnfXNMe7SjaxZ9Agnh6GUtwmUFpZ0KmuYpmv/wpNdYFj9H7GRSJ7oVgVkpUkfQpKn/bsA5j7nqVf1OQwW7MS13EuPz0cg9F/8TkfaNZfBDEjcR427UcqQSfCT8mS14wuOpJHNhRNXZVdSKUvqYYLRirdk6I1XTWshQ/Zu7upTxEY4ZRpsA4hQKIMKF9uNJYj676YsRtnIqnTwIXeDk8f/giCOu/PcSn+DCLHy2QdHkt6KX1NUCfwIbTMBglWYpJV/SD4buI+voQ6kOBeLRkLEkvCrKmkdxT+g4ghIfIvmNQgv24xhgWP2HuE6xspKN3CFw0mL596mWkq1drpfGFCcunZYJH2Cna5cqr0hVl4D3mjCI0CoW0qI492+o9cZRRj19nOXUmOcPOvYTAi8jkJbd7KjPemIShSeScfbhxvg9wc/TnTFsQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
branch HEAD: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8  Add linux-next specific files for 20261130

Error/Warning (recently discovered and may have been fixed):

    https://lore.kernel.org/oe-kbuild-all/20261201184346.vLLg2FTv-lkp@intel.com

    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: sdhci@d8000 (marvell,armada-380-sdhci): Unevaluated properties are not allowed ('#address-cells', '#size-cells', 'bus-width', 'no-1-8-v', 'non-removable', 'wifi@1', 'wp-inverted' were unexpected)
    drivers/gpu/drm/msm/msm_iommu.c:228:34: error: initialization of 'size_t (*)(void *, u64,  size_t,  size_t)' {aka 'long unsigned int (*)(void *, long long unsigned int,  long unsigned int,  long unsigned int)'} from incompatible pointer type 'void (*)(void *)' [-Werror=incompatible-pointer-types]

Unverified Error/Warning (likely false positive, kindly check if interested):

    https://lore.kernel.org/oe-kbuild/20261202064343.eypI7kHv-lkp@intel.com

    arc-linux-ld: zstd_decompress_block.c:(.text+0x168): undefined reference to `__ld_r13_to_r18_ret'
    arc-linux-ld: zstd_decompress_block.c:(.text+0x1cc): undefined reference to `__st_r13_to_r19'
    arc-linux-ld: zstd_decompress_block.c:(.text+0x32a): undefined reference to `__ld_r13_to_r19_ret'
    arc-linux-ld: zstd_decompress_block.c:(.text+0x334): undefined reference to `__st_r13_to_r22'
    arc-linux-ld: zstd_decompress_block.c:(.text+0x3a9c): undefined reference to `__st_r13_to_r21'
    arc-linux-ld: zstd_decompress_block.c:(.text+0x3c24): undefined reference to `__ld_r13_to_r21_ret'
    arc-linux-ld: zstd_decompress_block.c:(.text+0x3d92): undefined reference to `__ld_r13_to_r22'
    arc-linux-ld: zstd_decompress_block.c:(.text+0x3e0): undefined reference to `__ld_r13_to_r22_ret'
    arc-linux-ld: zstd_decompress_block.c:(.text+0x3e8): undefined reference to `__st_r13_to_r23'
    arc-linux-ld: zstd_decompress_block.c:(.text+0x4a0): undefined reference to `__ld_r13_to_r23_ret'
    arc-linux-ld: zstd_decompress_block.c:(.text+0x4a8): undefined reference to `__st_r13_to_r24'
    arc-linux-ld: zstd_decompress_block.c:(.text+0x8d2): undefined reference to `__ld_r13_to_r24_ret'
    arc-linux-ld: zstd_decompress_block.c:(.text+0x8dc): undefined reference to `__st_r13_to_r15'
    arc-linux-ld: zstd_decompress_block.c:(.text+0x98e): undefined reference to `__ld_r13_to_r15_ret'
    arc-linux-ld: zstd_decompress_block.c:(.text+0xe4): undefined reference to `__st_r13_to_r18'
    zstd_decompress_block.c:(.text+0x1cc): undefined reference to `__st_r13_to_r19'
    zstd_decompress_block.c:(.text+0x334): undefined reference to `__st_r13_to_r22'
    zstd_decompress_block.c:(.text+0x3a9c): undefined reference to `__st_r13_to_r21'
    zstd_decompress_block.c:(.text+0x3de8): undefined reference to `__ld_r13_to_r22_ret'
    zstd_decompress_block.c:(.text+0x3e8): undefined reference to `__st_r13_to_r23'
    zstd_decompress_block.c:(.text+0x4a8): undefined reference to `__st_r13_to_r24'
    zstd_decompress_block.c:(.text+0x8dc): undefined reference to `__st_r13_to_r15'
    zstd_decompress_block.c:(.text+0xe4): undefined reference to `__st_r13_to_r18'

Error/Warning ids grouped by kconfigs:

recent_errors
|-- arc-randconfig-1001-20261202
|   |-- arc-linux-ld:zstd_decompress_block.c:(.text):undefined-reference-to-__ld_r13_to_r15_ret
|   |-- arc-linux-ld:zstd_decompress_block.c:(.text):undefined-reference-to-__ld_r13_to_r18_ret
|   |-- arc-linux-ld:zstd_decompress_block.c:(.text):undefined-reference-to-__ld_r13_to_r19_ret
|   |-- arc-linux-ld:zstd_decompress_block.c:(.text):undefined-reference-to-__ld_r13_to_r21_ret
|   |-- arc-linux-ld:zstd_decompress_block.c:(.text):undefined-reference-to-__ld_r13_to_r22
|   |-- arc-linux-ld:zstd_decompress_block.c:(.text):undefined-reference-to-__ld_r13_to_r22_ret
|   |-- arc-linux-ld:zstd_decompress_block.c:(.text):undefined-reference-to-__ld_r13_to_r23_ret
|   |-- arc-linux-ld:zstd_decompress_block.c:(.text):undefined-reference-to-__ld_r13_to_r24_ret
|   |-- arc-linux-ld:zstd_decompress_block.c:(.text):undefined-reference-to-__st_r13_to_r15
|   |-- arc-linux-ld:zstd_decompress_block.c:(.text):undefined-reference-to-__st_r13_to_r18
|   |-- arc-linux-ld:zstd_decompress_block.c:(.text):undefined-reference-to-__st_r13_to_r19
|   |-- arc-linux-ld:zstd_decompress_block.c:(.text):undefined-reference-to-__st_r13_to_r21
|   |-- arc-linux-ld:zstd_decompress_block.c:(.text):undefined-reference-to-__st_r13_to_r22
|   |-- arc-linux-ld:zstd_decompress_block.c:(.text):undefined-reference-to-__st_r13_to_r23
|   |-- arc-linux-ld:zstd_decompress_block.c:(.text):undefined-reference-to-__st_r13_to_r24
|   |-- zstd_decompress_block.c:(.text):undefined-reference-to-__ld_r13_to_r22_ret
|   |-- zstd_decompress_block.c:(.text):undefined-reference-to-__st_r13_to_r15
|   |-- zstd_decompress_block.c:(.text):undefined-reference-to-__st_r13_to_r18
|   |-- zstd_decompress_block.c:(.text):undefined-reference-to-__st_r13_to_r19
|   |-- zstd_decompress_block.c:(.text):undefined-reference-to-__st_r13_to_r21
|   |-- zstd_decompress_block.c:(.text):undefined-reference-to-__st_r13_to_r22
|   |-- zstd_decompress_block.c:(.text):undefined-reference-to-__st_r13_to_r23
|   `-- zstd_decompress_block.c:(.text):undefined-reference-to-__st_r13_to_r24
|-- arm64-randconfig-2001-20261130
|   `-- drivers-gpu-drm-msm-msm_iommu.c:error:initialization-of-size_t-(-)(void-u64-size_t-size_t)-aka-long-unsigned-int-(-)(void-long-long-unsigned-int-long-unsigned-int-long-unsigned-int)-from-incompatible-
`-- arm-allnoconfig
    `-- arch-arm-boot-dts-marvell-armada-linksys-rango.dtb:sdhci-d8000-(marvell-armada-sdhci):Unevaluated-properties-are-not-allowed-(-address-cells-size-cells-bus-width-no-v-non-removable-wifi-wp-inverted-we

elapsed time: 1533m

configs tested: 434
configs skipped: 13

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261130    gcc-16.2.0
alpha                 randconfig-2000-20261201    gcc-8.5.0
alpha                 randconfig-2001-20261130    gcc-8.5.0
alpha                 randconfig-2001-20261201    gcc-8.5.0
alpha                 randconfig-2200-20261130    gcc-14.4.0 smatch
alpha                 randconfig-2200-20261201    gcc-16.2.0 smatch
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-19
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261202    gcc-12.5.0
arc                   randconfig-1001-20261202    gcc-12.5.0
arc                   randconfig-2000-20261130    gcc-16.2.0
arc                   randconfig-2000-20261201    gcc-8.5.0
arc                   randconfig-2001-20261130    gcc-14.4.0
arc                   randconfig-2001-20261201    gcc-8.5.0
arc                   randconfig-2002-20261130    gcc-8.5.0
arc                   randconfig-2002-20261201    gcc-8.5.0
arc                   randconfig-2003-20261130    gcc-8.5.0
arc                   randconfig-2003-20261201    gcc-8.5.0
arc                   randconfig-2004-20261130    gcc-8.5.0
arc                   randconfig-2004-20261201    gcc-8.5.0
arc                   randconfig-2005-20261130    gcc-10.5.0
arc                   randconfig-2005-20261201    gcc-8.5.0
arc                  randconfig-r2111-20261130    gcc-8.5.0  cocci
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                   randconfig-1000-20261202    gcc-12.5.0
arm                   randconfig-1001-20261202    gcc-12.5.0
arm                   randconfig-1002-20261202    gcc-12.5.0
arm                   randconfig-1003-20261202    gcc-12.5.0
arm                   randconfig-2000-20261130    gcc-14.4.0
arm                   randconfig-2000-20261201    gcc-10.5.0
arm                   randconfig-2001-20261130    gcc-8.5.0
arm                   randconfig-2001-20261201    gcc-10.5.0
arm                   randconfig-2002-20261130    gcc-8.5.0
arm                   randconfig-2002-20261201    gcc-10.5.0
arm                   randconfig-2200-20261130    gcc-8.5.0  smatch
arm                   randconfig-2200-20261201    clang-24   smatch
arm                  randconfig-r2306-20261130    clang-24   sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261202    clang-20
arm64                 randconfig-1001-20261202    clang-20
arm64                 randconfig-1002-20261202    clang-20
arm64                 randconfig-1003-20261202    clang-20
arm64                 randconfig-2000-20261130    gcc-8.5.0
arm64                 randconfig-2000-20261201    gcc-10.5.0
arm64                 randconfig-2001-20261130    gcc-8.5.0
arm64                 randconfig-2001-20261201    gcc-10.5.0
arm64                 randconfig-2002-20261130    gcc-8.5.0
arm64                 randconfig-2002-20261201    gcc-10.5.0
arm64                 randconfig-2200-20261130    gcc-13.5.0 smatch
arm64                 randconfig-2200-20261201    gcc-8.5.0  smatch
arm64                randconfig-r2110-20261130    clang-17   cocci
arm64                randconfig-r2310-20261130    clang-24   sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261202    clang-20
csky                  randconfig-1001-20261202    clang-20
csky                  randconfig-2000-20261130    gcc-12.5.0
csky                  randconfig-2001-20261130    gcc-14.4.0
csky                  randconfig-2200-20261201    gcc-16.2.0 smatch
csky                 randconfig-r2108-20261130    gcc-13.5.0 cocci
csky                 randconfig-r2307-20261201    gcc-10.5.0 sparse
csky                 randconfig-r2310-20261201    gcc-10.5.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261201    gcc-9.5.0
hexagon               randconfig-1000-20261202    gcc-8.5.0
hexagon               randconfig-1001-20261201    gcc-9.5.0
hexagon               randconfig-1001-20261202    gcc-8.5.0
hexagon               randconfig-2000-20261130    clang-24
hexagon               randconfig-2001-20261130    clang-17
hexagon               randconfig-2200-20261130    clang-19   smatch
hexagon               randconfig-2200-20261201    clang-24   smatch
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261202    gcc-14
i386        buildonly-randconfig-1001-20261202    gcc-14
i386        buildonly-randconfig-1002-20261202    gcc-14
i386        buildonly-randconfig-1003-20261202    gcc-14
i386        buildonly-randconfig-1004-20261202    gcc-14
i386        buildonly-randconfig-1005-20261202    gcc-14
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261130    gcc-14
i386                  randconfig-2000-20261201    gcc-14
i386                  randconfig-2001-20261130    gcc-14
i386                  randconfig-2001-20261201    gcc-14
i386                  randconfig-2002-20261130    clang-22
i386                  randconfig-2002-20261201    gcc-14
i386                  randconfig-2003-20261130    clang-22
i386                  randconfig-2003-20261201    gcc-14
i386                  randconfig-2004-20261130    gcc-14
i386                  randconfig-2004-20261201    gcc-14
i386                  randconfig-2005-20261130    gcc-14
i386                  randconfig-2005-20261201    gcc-14
i386                  randconfig-2100-20261130    clang-22   cocci
i386                  randconfig-2100-20261201    gcc-14     cocci
i386                  randconfig-2101-20261130    gcc-14     cocci
i386                  randconfig-2101-20261201    gcc-14     cocci
i386                  randconfig-2102-20261130    gcc-14     cocci
i386                  randconfig-2102-20261201    gcc-14     cocci
i386                  randconfig-2103-20261130    clang-22   cocci
i386                  randconfig-2103-20261201    gcc-14     cocci
i386                  randconfig-2104-20261130    clang-22   cocci
i386                  randconfig-2104-20261201    gcc-14     cocci
i386                  randconfig-2105-20261130    gcc-14     cocci
i386                  randconfig-2105-20261201    gcc-14     cocci
i386                  randconfig-2300-20261130    clang-22   sparse
i386                  randconfig-2300-20261201    clang-22   sparse
i386                  randconfig-2301-20261130    gcc-14     sparse
i386                  randconfig-2301-20261201    clang-22   sparse
i386                  randconfig-2302-20261130    clang-22   sparse
i386                  randconfig-2302-20261201    clang-22   sparse
i386                 randconfig-r2102-20261201    gcc-16.2.0 cocci
i386                 randconfig-r2300-20261201    gcc-16.2.0 sparse
loongarch                         allmodconfig    clang-19
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261201    gcc-9.5.0
loongarch             randconfig-1000-20261202    gcc-8.5.0
loongarch             randconfig-1001-20261201    gcc-9.5.0
loongarch             randconfig-1001-20261202    gcc-8.5.0
loongarch             randconfig-2000-20261201    gcc-13.5.0
loongarch             randconfig-2000-20261201    gcc-16.2.0
loongarch             randconfig-2001-20261201    gcc-16.2.0
loongarch             randconfig-2200-20261201    clang-19   smatch
loongarch            randconfig-r2104-20261201    gcc-16.2.0 cocci
loongarch            randconfig-r2105-20261201    gcc-16.2.0 cocci
loongarch            randconfig-r2106-20261130    clang-24   cocci
loongarch            randconfig-r2302-20261201    gcc-16.2.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                           atari_defconfig    gcc-16.2.0
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261130    gcc-13.5.0
m68k                  randconfig-2000-20261201    gcc-8.5.0
m68k                  randconfig-2001-20261130    gcc-15.3.0
m68k                  randconfig-2001-20261201    gcc-8.5.0
m68k                  randconfig-2200-20261130    gcc-11.5.0 smatch
m68k                  randconfig-2200-20261201    gcc-9.5.0  smatch
m68k                 randconfig-r2103-20261201    gcc-16.2.0 cocci
m68k                 randconfig-r2109-20261130    gcc-14.4.0 cocci
m68k                 randconfig-r2304-20261130    gcc-14.4.0 sparse
m68k                           sun3x_defconfig    gcc-16.2.0
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261130    gcc-16.2.0
microblaze            randconfig-2000-20261201    gcc-8.5.0
microblaze            randconfig-2001-20261130    gcc-8.5.0
microblaze            randconfig-2001-20261201    gcc-8.5.0
microblaze            randconfig-2200-20261201    gcc-12.5.0 smatch
microblaze           randconfig-r2104-20261130    gcc-8.5.0  cocci
microblaze           randconfig-r2301-20261130    gcc-8.5.0  sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                            jazz_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261201    clang-20
mips                  randconfig-2000-20261201    gcc-16.2.0
mips                  randconfig-2001-20261201    clang-22
mips                  randconfig-2001-20261201    gcc-16.2.0
mips                  randconfig-2002-20261201    clang-24
mips                  randconfig-2002-20261201    gcc-16.2.0
mips                  randconfig-2200-20261130    clang-20   smatch
mips                  randconfig-2200-20261201    clang-24   smatch
mips                 randconfig-r2101-20261201    gcc-16.2.0 cocci
mips                 randconfig-r2305-20261130    gcc-8.5.0  sparse
mips                 randconfig-r2308-20261130    gcc-13.5.0 sparse
mips                            rs90_defconfig    gcc-16.2.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261201    gcc-9.5.0
nios2                 randconfig-1000-20261202    gcc-8.5.0
nios2                 randconfig-1001-20261201    gcc-9.5.0
nios2                 randconfig-1001-20261202    gcc-8.5.0
nios2                 randconfig-2000-20261201    gcc-11.5.0
nios2                 randconfig-2000-20261201    gcc-16.2.0
nios2                 randconfig-2001-20261201    gcc-16.2.0
nios2                 randconfig-2001-20261201    gcc-8.5.0
nios2                 randconfig-2200-20261201    gcc-8.5.0  smatch
nios2                randconfig-r2311-20261201    gcc-10.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261201    gcc-16.2.0
openrisc              randconfig-2001-20261201    gcc-16.2.0
openrisc              randconfig-2002-20261201    gcc-14.4.0
openrisc              randconfig-2002-20261201    gcc-16.2.0
openrisc              randconfig-2200-20261130    gcc-16.2.0 smatch
openrisc              randconfig-2200-20261201    gcc-16.2.0 smatch
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261202    gcc-11.5.0
parisc                randconfig-1001-20261202    gcc-11.5.0
parisc                randconfig-2000-20261201    gcc-16.2.0
parisc                randconfig-2001-20261201    gcc-16.2.0
parisc                randconfig-2001-20261201    gcc-8.5.0
parisc                randconfig-2200-20261201    gcc-10.5.0 smatch
parisc               randconfig-r2306-20261201    gcc-10.5.0 sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                       ppc44x_defconfig    gcc-16.2.0
powerpc               randconfig-1000-20261202    gcc-11.5.0
powerpc               randconfig-1001-20261202    gcc-11.5.0
powerpc               randconfig-2000-20261130    clang-24
powerpc               randconfig-2000-20261201    clang-24
powerpc               randconfig-2001-20261130    gcc-11.5.0
powerpc               randconfig-2001-20261201    clang-24
powerpc               randconfig-2002-20261130    gcc-9.5.0
powerpc               randconfig-2002-20261201    clang-24
powerpc               randconfig-2200-20261130    clang-24   smatch
powerpc               randconfig-2200-20261201    gcc-13.5.0 smatch
powerpc64             randconfig-1000-20261202    gcc-11.5.0
powerpc64             randconfig-1001-20261202    gcc-11.5.0
powerpc64             randconfig-2000-20261130    clang-24
powerpc64             randconfig-2000-20261201    clang-24
powerpc64             randconfig-2001-20261130    clang-21
powerpc64             randconfig-2001-20261201    clang-24
powerpc64             randconfig-2002-20261130    gcc-11.5.0
powerpc64             randconfig-2002-20261201    clang-24
powerpc64             randconfig-2200-20261130    gcc-10.5.0 smatch
powerpc64             randconfig-2200-20261201    gcc-15.3.0 smatch
powerpc64            randconfig-r2100-20261130    gcc-13.5.0 cocci
powerpc64            randconfig-r2103-20261130    clang-17   cocci
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261130    gcc-9.5.0
riscv                 randconfig-2000-20261201    gcc-8.5.0
riscv                 randconfig-2001-20261130    clang-22
riscv                 randconfig-2001-20261201    gcc-8.5.0
riscv                 randconfig-2002-20261130    gcc-13.5.0
riscv                 randconfig-2002-20261201    gcc-8.5.0
riscv                 randconfig-2003-20261130    clang-24
riscv                 randconfig-2003-20261201    gcc-8.5.0
riscv                 randconfig-2004-20261130    gcc-13.5.0
riscv                 randconfig-2004-20261201    gcc-8.5.0
riscv                 randconfig-2005-20261130    gcc-15.3.0
riscv                 randconfig-2005-20261201    gcc-8.5.0
riscv                 randconfig-2200-20261130    gcc-8.5.0  smatch
riscv                 randconfig-2200-20261201    gcc-8.5.0  smatch
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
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
s390                  randconfig-2200-20261130    gcc-11.5.0 smatch
s390                  randconfig-2200-20261201    clang-19   smatch
s390                 randconfig-r2107-20261130    clang-19   cocci
s390                 randconfig-r2303-20261201    gcc-16.2.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                  kfr2r09-romimage_defconfig    gcc-16.2.0
sh                    randconfig-2000-20261130    gcc-12.5.0
sh                    randconfig-2000-20261201    gcc-14.4.0
sh                    randconfig-2001-20261130    gcc-14.4.0
sh                    randconfig-2001-20261201    gcc-14.4.0
sh                    randconfig-2002-20261130    gcc-16.2.0
sh                    randconfig-2002-20261201    gcc-14.4.0
sh                    randconfig-2003-20261130    gcc-16.2.0
sh                    randconfig-2003-20261201    gcc-14.4.0
sh                    randconfig-2004-20261130    gcc-16.2.0
sh                    randconfig-2004-20261201    gcc-14.4.0
sh                    randconfig-2005-20261130    gcc-16.2.0
sh                    randconfig-2005-20261201    gcc-14.4.0
sh                    randconfig-2200-20261130    gcc-16.2.0 smatch
sh                    randconfig-2200-20261201    gcc-16.2.0 smatch
sh                   randconfig-r2307-20261130    gcc-12.5.0 sparse
sh                    sh7724_generic_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261201    gcc-14
sparc                 randconfig-1000-20261202    gcc-13
sparc                 randconfig-1001-20261201    gcc-14
sparc                 randconfig-1001-20261202    gcc-13
sparc                 randconfig-2000-20261130    gcc-16.2.0
sparc                 randconfig-2000-20261201    gcc-13
sparc                 randconfig-2001-20261130    gcc-14.4.0
sparc                 randconfig-2001-20261201    gcc-13
sparc                 randconfig-2200-20261130    gcc-14.4.0 smatch
sparc                 randconfig-2200-20261201    gcc-8.5.0  smatch
sparc                randconfig-r2302-20261130    gcc-16.2.0 sparse
sparc                randconfig-r2305-20261201    gcc-16.2.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261201    gcc-14
sparc64               randconfig-1000-20261202    gcc-13
sparc64               randconfig-1001-20261201    gcc-14
sparc64               randconfig-1001-20261202    gcc-13
sparc64               randconfig-2000-20261130    gcc-13.5.0
sparc64               randconfig-2000-20261201    gcc-13
sparc64               randconfig-2001-20261130    gcc-8.5.0
sparc64               randconfig-2001-20261201    gcc-13
sparc64               randconfig-2200-20261130    clang-24   smatch
sparc64               randconfig-2200-20261201    gcc-9.5.0  smatch
sparc64              randconfig-r2105-20261130    gcc-11.5.0 cocci
sparc64              randconfig-r2303-20261130    clang-24   sparse
sparc64              randconfig-r2304-20261201    gcc-16.2.0 sparse
sparc64              randconfig-r2308-20261201    gcc-10.5.0 sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261201    gcc-14
um                    randconfig-1000-20261202    gcc-13
um                    randconfig-1001-20261201    gcc-14
um                    randconfig-1001-20261202    gcc-13
um                    randconfig-2000-20261130    clang-17
um                    randconfig-2000-20261201    gcc-13
um                    randconfig-2001-20261130    clang-22
um                    randconfig-2001-20261201    gcc-13
um                    randconfig-2200-20261130    clang-17   smatch
um                    randconfig-2200-20261201    gcc-14     smatch
um                   randconfig-r2100-20261201    gcc-16.2.0 cocci
um                   randconfig-r2101-20261130    gcc-14     cocci
um                   randconfig-r2311-20261130    clang-24   sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261202    gcc-14
x86_64      buildonly-randconfig-1001-20261202    gcc-14
x86_64      buildonly-randconfig-1002-20261202    gcc-14
x86_64      buildonly-randconfig-1003-20261202    gcc-14
x86_64      buildonly-randconfig-1004-20261202    gcc-14
x86_64      buildonly-randconfig-1005-20261202    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261201    clang-22
x86_64                randconfig-1000-20261202    clang-22
x86_64                randconfig-1001-20261201    clang-22
x86_64                randconfig-1001-20261202    clang-22
x86_64                randconfig-1002-20261201    clang-22
x86_64                randconfig-1002-20261202    clang-22
x86_64                randconfig-1003-20261201    clang-22
x86_64                randconfig-1003-20261202    clang-22
x86_64                randconfig-1004-20261201    clang-22
x86_64                randconfig-1004-20261202    clang-22
x86_64                randconfig-1005-20261201    clang-22
x86_64                randconfig-1005-20261202    clang-22
x86_64                randconfig-2000-20261130    gcc-12
x86_64                randconfig-2000-20261201    gcc-14
x86_64                randconfig-2001-20261130    clang-22
x86_64                randconfig-2001-20261201    gcc-14
x86_64                randconfig-2002-20261130    gcc-12
x86_64                randconfig-2002-20261201    gcc-14
x86_64                randconfig-2003-20261130    clang-22
x86_64                randconfig-2003-20261201    gcc-14
x86_64                randconfig-2004-20261130    gcc-14
x86_64                randconfig-2004-20261201    gcc-14
x86_64                randconfig-2005-20261130    clang-22
x86_64                randconfig-2005-20261201    gcc-14
x86_64                randconfig-2100-20261130    clang-22   cocci
x86_64                randconfig-2100-20261201    clang-22   cocci
x86_64                randconfig-2101-20261130    clang-22   cocci
x86_64                randconfig-2101-20261201    clang-22   cocci
x86_64                randconfig-2102-20261130    gcc-14     cocci
x86_64                randconfig-2102-20261201    clang-22   cocci
x86_64                randconfig-2103-20261130    clang-22   cocci
x86_64                randconfig-2103-20261201    clang-22   cocci
x86_64                randconfig-2104-20261130    clang-22   cocci
x86_64                randconfig-2104-20261201    clang-22   cocci
x86_64                randconfig-2105-20261130    clang-22   cocci
x86_64                randconfig-2105-20261201    clang-22   cocci
x86_64                randconfig-2200-20261130    gcc-14     smatch
x86_64                randconfig-2200-20261201    gcc-14     smatch
x86_64                randconfig-2300-20261130    clang-22   sparse
x86_64                randconfig-2300-20261201    clang-22   sparse
x86_64                randconfig-2301-20261130    clang-22   sparse
x86_64                randconfig-2301-20261201    clang-22   sparse
x86_64                randconfig-2302-20261130    clang-22   sparse
x86_64                randconfig-2302-20261201    clang-22   sparse
x86_64               randconfig-r2300-20261130    gcc-14     sparse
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
xtensa                randconfig-1000-20261201    gcc-14
xtensa                randconfig-1000-20261202    gcc-13
xtensa                randconfig-1001-20261201    gcc-14
xtensa                randconfig-1001-20261202    gcc-13
xtensa                randconfig-2000-20261130    gcc-8.5.0
xtensa                randconfig-2001-20261130    gcc-12.5.0
xtensa                randconfig-2200-20261130    gcc-8.5.0  smatch
xtensa                randconfig-2200-20261201    gcc-10.5.0 smatch
xtensa               randconfig-r2102-20261130    gcc-11.5.0 cocci
xtensa               randconfig-r2301-20261201    gcc-16.2.0 sparse
xtensa               randconfig-r2309-20261130    gcc-11.5.0 sparse
xtensa               randconfig-r2309-20261201    gcc-10.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

