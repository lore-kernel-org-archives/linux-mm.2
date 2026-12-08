Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B713606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L9z690bG
Received: by kanga.kvack.org (Postfix)
	id 5390D6B00EF; Tue,  8 Dec 2026 01:54:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5112E6B05B0; Tue,  8 Dec 2026 01:54:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3FFFB6B05B1; Tue,  8 Dec 2026 01:54:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9564B6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:54:33 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 7AD5380BB7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:54:32 +0000 (UTC)
X-FDA: 85519902384.24.69CDCCC
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	by imf13.hostedemail.com (Postfix) with ESMTP id CF5E820008
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:54:29 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=L9z690bG;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf13.hostedemail.com: domain of lkp@intel.com designates 198.175.65.15 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796712870;
	b=r3Gv1slRS/dtcXnTYz4ZVud9/eSuMWL8lSnDIvtz5k3bli5g9z0qvPH+0QtKs7NFjJ6yZc
	mKxv9NWoR/TSRgM9wFkroW5p5257P8o6ehJp3O05b7S2r3yua41ofxghvjek4yg9SLLPFN
	dC11BW8lcB13CUDrp4umfiehhhtr8VI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796712870;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=FwLkpvC+1XhPLq/VFrYtba5Cs21LUAkKSm7ZgNYkJaE=;
	b=ZNd8WG7Bvy+eW/+0CUD847YZUNws9d9NCLqsaiWYwwf6qiOs3uw+P4qIWaMrHXKj1DNGJ6
	E82d73dCJy0gbk/WF4DDbj4UKE/WzYdkf8TvnX0eYH5dYPuQm9ODX8YpK1yTANK30UZIIM
	J0ImNwlIEom8yG+Mblb/jDQQkajbYwc=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=L9z690bG;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf13.hostedemail.com: domain of lkp@intel.com designates 198.175.65.15 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796712870; x=1828248870;
  h=date:from:to:cc:subject:message-id;
  bh=FwLkpvC+1XhPLq/VFrYtba5Cs21LUAkKSm7ZgNYkJaE=;
  b=L9z690bGK11oDGg1hM3W7sowr2SJ44S7P2SDaQyjBgKcxXX++7PVetME
   yhxMsxbVVr6TnvSzynyavT9yQUHIUz+JkP6cxXgIXA4r8oHGfSQFUHovK
   /tL0fFEoTBKaYnERpYlqs1hnvgpGN0nQVSXVIJuv8I6iOL48i9lsROLNl
   23GfOREAHY2ab/fSMo9GZ+HaRancWjYPNafQjXo6yywnDNhPVcavfZFX8
   EiYebXEyhQs3krxydS2/696KsfXDBkk8Flbzk+/TC74NDKSp5KbsI3Ayy
   DSt3fh8/nLK5ooZ2gUPEh+bHdVZ2mvcadqFhVLsW/f2mda4OYwPjoNVFN
   w==;
X-CSE-ConnectionGUID: 7AkQsCwsTKuGS/85V36FxQ==
X-CSE-MsgGUID: UkGiHpoTSfCgQVntNbdvYw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5648755"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5648755"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 22:54:28 -0800
X-CSE-ConnectionGUID: In0vxXd+SiW4EaFaZay1nQ==
X-CSE-MsgGUID: jMPiK1PqS1mR9QzpKCqeOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14781947"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa004.fm.intel.com with ESMTP; 07 Dec 2026 22:54:27 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xap5j-00000001rKL-2UqI;
	Tue, 08 Dec 2026 06:54:23 +0000
Date: Tue, 08 Dec 2026 14:53:50 +0800
From: kernel test robot <lkp@intel.com>
To: David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org
Subject: [akpm-mm:mm-new] BUILD SUCCESS
 7591a647c7f31081a71c7092c2529b0dd36cd016
Message-ID: <20261208145350.WdSBQFkv-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Stat-Signature: dxsio63k9pz1g9aops7uz75y9iggb6fs
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: CF5E820008
X-Rspamd-Server: rspam07
X-HE-Tag: 1796712869-743131
X-HE-Meta: U2FsdGVkX1/LM74v5qlGGCDxeOtq96z/amq4uHIn/NEo/i53pMcIA0yyFfcAQ1VrPRamNTy3VcWDYYj1MG2LVQ7kfGc6zGELFpOGXntrLGyOtDBY9J+IYxDEg0px7XpZ99pTxL40sgpfxSaCvODf8gkM4tZVszPYZWNOfVajWESuBvIzHotj8RHdFpSzFOVWDvAi28I/adJ/cyIGvG2qztuXRV5oeS1pnKnL8Xr76t4fGOgLGmXlJsaS8gwBnR889p+M+oAds+uIqkPyaEfbDXUvFWol5TW/kmRZtUJg9b6aaZMRHp539aqb6b30dIbD9in+FtcUKTLdEyyslZI9QSFSBpH0epoK9g0JCr72vLT/ixM/cb4TjK5/zNWap82uqWVMySZuO9GLffi3Oh4vqpoGCqcXWa/ufzA6is17gM5vcIqAZU2M6jXZ7yllm0iOnJHY3IIL/CEWpvJx81YTxluVRrQ7S8sq0yirkMza7pw2xuukVcYMKCGdymGMn7KBnCYxlRyCM4MKJ4SuMtOF/NrAWAQm1bnszD8JNbAjg/i8LqKlDQbHIbV3JfDqYnKFCieLFIyVrhGY9auFGOD0FsPwN8feJFVCDQ6sA7smpIhTNsqFgTvnSHMvj+exjH5x4b1sj6IHlwoAzlqw9TxsDORbYqqxK3ZR2/KyoRKlDYzViaEBgR46s/Yq9J9N2aRWiMRxdmJ17rybrX8AMAXvyPqaDtdmz4idoX7yLWL73smr7oaf1dPMsJBI38lIhtz6Yo4YVx8VyLimDXTI8TgAaqmEGM9Kp5v7roc3jeNKUlLFZBUqB+mrqDmYE8CmGz97GWxgYGRqCFvQUoqlKwmAFS2uSWMdCrUaet5u8ZhYr82FIF8QFKP7Bdm7D50E+NptP3J9NvqKxkCC7SW8W4k+XwsuC8jlsbM6gnFd70Z8Pr0B8KCZmKdsLO04UDiXVI88nQlcrxecNDRTpjCC6z2
 o/BZXXSF
 FniGic1x1AQom5wcMivdWkxgnnJkNUr5QFLGJ/evAj09YIRp7Xx2urNfjMUb/XycdtcMRP8ZdLJf0cBd/tmTJdAOXgLebrOE/Y1+yS0siBUfIJOjkuuL0xY1y7V94KHGFabAM8ZsJdwRvbq+baMJ46CTaU59b6DWllNYMwxoX8hsDTazHHlyT/74VseC2AVgLgvmHaoj8lkr/bU4gn1DJ83c7gZzvCKkaQo3XVrsA5kMvxyu/uUypFpsVPZG6ijxpd2XaU4pvZsMMExFOzortk2HKntlyCbJ7ExYBh2sFTcpJpw4HIzbZaJKm5lL496q6Gy11eHj1PwT7GIPzPsq8Qtohe7CH1Bvc10nIg4EFh2vBmUoqQQSsClvH+a6Zn+XWEzGc/20Iq6T0SuuO+k89OvkIC6UvLmG2a8a7RoQO6ryK1bq+7Fo2y5JFdOqLcHxHDJQzy9lFfz3KH+1KjwICDtLhev7GSWZs4VDM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-new
branch HEAD: 7591a647c7f31081a71c7092c2529b0dd36cd016  mm/madvise: make MADV_WILLNEED read all of a large shmem swap entry

elapsed time: 1272m

configs tested: 494
configs skipped: 28

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                      allnoconfig    gcc-16.2.0
alpha                     allyesconfig    gcc-16.2.0
alpha                        defconfig    gcc-16.2.0
alpha         randconfig-2000-20261207    gcc-10.5.0
alpha         randconfig-2000-20261207    gcc-16.2.0
alpha         randconfig-2001-20261207    gcc-10.5.0
alpha         randconfig-2200-20261207    gcc-10.5.0 smatch
alpha        randconfig-r2102-20261207    gcc-15.3.0 cocci
alpha        randconfig-r2106-20261207    clang-24   cocci
alpha        randconfig-r2109-20261207    gcc-14     cocci
alpha        randconfig-r2109-20261207    gcc-14.4.0 cocci
arc                       allmodconfig    clang-24
arc                       allmodconfig    gcc-16.2.0
arc                        allnoconfig    gcc-16.2.0
arc                       allyesconfig    clang-24
arc                       allyesconfig    gcc-16.2.0
arc                          defconfig    gcc-16.2.0
arc           randconfig-2000-20261207    gcc-12.5.0
arc           randconfig-2001-20261207    gcc-10.5.0
arc           randconfig-2001-20261207    gcc-12.5.0
arc           randconfig-2002-20261207    gcc-12.5.0
arc           randconfig-2002-20261207    gcc-16.2.0
arc           randconfig-2003-20261207    gcc-10.5.0
arc           randconfig-2003-20261207    gcc-12.5.0
arc           randconfig-2004-20261207    gcc-12.5.0
arc           randconfig-2004-20261207    gcc-8.5.0
arc           randconfig-2005-20261207    gcc-10.5.0
arc           randconfig-2005-20261207    gcc-12.5.0
arc           randconfig-2006-20261207    gcc-16.2.0
arc           randconfig-2007-20261207    gcc-16.2.0
arc           randconfig-2200-20261207    gcc-8.5.0  smatch
arc          randconfig-r2102-20261207    gcc-16.2.0 cocci
arc          randconfig-r2105-20261207    clang-17   cocci
arc          randconfig-r2105-20261207    clang-20   cocci
arc          randconfig-r2106-20261207    gcc-8.5.0  cocci
arc          randconfig-r2108-20261207    gcc-8.5.0  cocci
arc                    tb10x_defconfig    gcc-16.2.0
arm                        allnoconfig    gcc-16.2.0
arm                       allyesconfig    clang-24
arm                       allyesconfig    gcc-16.2.0
arm                          defconfig    gcc-16.2.0
arm           randconfig-2000-20261207    clang-24
arm           randconfig-2001-20261207    clang-24
arm           randconfig-2002-20261207    clang-24
arm           randconfig-2003-20261207    gcc-16.2.0
arm           randconfig-2004-20261207    gcc-16.2.0
arm           randconfig-2005-20261207    gcc-16.2.0
arm           randconfig-2006-20261207    gcc-16.2.0
arm           randconfig-2200-20261207    clang-24   smatch
arm          randconfig-r2101-20261207    clang-17   cocci
arm          randconfig-r2102-20261207    gcc-16.2.0 cocci
arm          randconfig-r2104-20261207    clang-17   cocci
arm          randconfig-r2106-20261207    gcc-11.5.0 cocci
arm          randconfig-r2107-20261207    gcc-8.5.0  cocci
arm          randconfig-r2109-20261207    gcc-8.5.0  cocci
arm          randconfig-r2306-20261207    clang-17   sparse
arm                 realview_defconfig    gcc-16.2.0
arm                    tegra_defconfig    gcc-16.2.0
arm64                     allmodconfig    clang-24
arm64                      allnoconfig    gcc-16.2.0
arm64                        defconfig    gcc-16.2.0
arm64         randconfig-1000-20261207    gcc-10.5.0
arm64         randconfig-1001-20261207    gcc-10.5.0
arm64         randconfig-1002-20261207    gcc-10.5.0
arm64         randconfig-1003-20261207    gcc-10.5.0
arm64         randconfig-2000-20261207    clang-24
arm64         randconfig-2001-20261207    clang-24
arm64         randconfig-2002-20261207    clang-24
arm64         randconfig-2200-20261207    gcc-8.5.0  smatch
arm64        randconfig-r2103-20261207    gcc-15.3.0 cocci
arm64        randconfig-r2104-20261207    clang-20   cocci
arm64        randconfig-r2104-20261207    gcc-8.5.0  cocci
arm64        randconfig-r2106-20261207    gcc-15.3.0 cocci
arm64        randconfig-r2107-20261207    clang-19   cocci
arm64        randconfig-r2109-20261207    clang-24   cocci
arm64        randconfig-r2110-20261207    gcc-8.5.0  cocci
csky                      allmodconfig    gcc-16.2.0
csky                       allnoconfig    gcc-16.2.0
csky                         defconfig    gcc-16.2.0
csky          randconfig-1000-20261207    gcc-10.5.0
csky          randconfig-1001-20261207    gcc-10.5.0
csky          randconfig-2000-20261207    clang-17
csky          randconfig-2001-20261207    clang-17
csky          randconfig-2200-20261207    gcc-14.4.0 smatch
csky         randconfig-r2107-20261207    gcc-11.5.0 cocci
csky         randconfig-r2107-20261207    gcc-8.5.0  cocci
csky         randconfig-r2109-20261207    clang-24   cocci
csky         randconfig-r2109-20261207    gcc-15.3.0 cocci
csky         randconfig-r2111-20261207    clang-24   cocci
csky         randconfig-r2301-20261207    gcc-14     sparse
csky         randconfig-r2306-20261207    gcc-14     sparse
hexagon                   allmodconfig    clang-24
hexagon                   allmodconfig    gcc-16.2.0
hexagon                    allnoconfig    gcc-16.2.0
hexagon                      defconfig    gcc-16.2.0
hexagon       randconfig-2000-20261207    clang-17
hexagon       randconfig-2001-20261207    clang-17
hexagon       randconfig-2002-20261207    gcc-8.5.0
hexagon       randconfig-2003-20261207    gcc-8.5.0
hexagon       randconfig-2200-20261207    clang-17   smatch
hexagon      randconfig-r2100-20261207    gcc-15.3.0 cocci
hexagon      randconfig-r2100-20261207    gcc-16.2.0 cocci
hexagon      randconfig-r2108-20261207    gcc-16.2.0 cocci
hexagon      randconfig-r2310-20261207    clang-17   sparse
hexagon      randconfig-r2311-20261207    gcc-16.2.0 sparse
i386                      allmodconfig    clang-22
i386                       allnoconfig    gcc-16.2.0
i386                      allyesconfig    clang-22
i386                         defconfig    gcc-16.2.0
i386          randconfig-1000-20261207    gcc-14
i386          randconfig-1001-20261207    gcc-14
i386          randconfig-1002-20261207    gcc-14
i386          randconfig-1003-20261207    gcc-14
i386          randconfig-1004-20261207    gcc-14
i386          randconfig-1005-20261207    gcc-14
i386          randconfig-1006-20261207    gcc-14
i386          randconfig-2000-20261207    clang-22
i386          randconfig-2000-20261207    gcc-14
i386          randconfig-2001-20261207    clang-22
i386          randconfig-2001-20261207    gcc-14
i386          randconfig-2002-20261207    clang-22
i386          randconfig-2002-20261207    gcc-14
i386          randconfig-2003-20261207    gcc-14
i386          randconfig-2004-20261207    gcc-14
i386          randconfig-2005-20261207    clang-22
i386          randconfig-2005-20261207    gcc-14
i386          randconfig-2006-20261207    gcc-14
i386          randconfig-2007-20261207    gcc-14
i386          randconfig-2008-20261207    gcc-14
i386          randconfig-2009-20261207    gcc-14
i386          randconfig-2010-20261207    gcc-14
i386          randconfig-2011-20261207    gcc-14
i386          randconfig-2012-20261207    gcc-14
i386          randconfig-2100-20261207    clang-22   cocci
i386          randconfig-2100-20261207    gcc-14     cocci
i386          randconfig-2101-20261207    clang-22   cocci
i386          randconfig-2102-20261207    clang-22   cocci
i386          randconfig-2103-20261207    clang-22   cocci
i386          randconfig-2103-20261207    gcc-14     cocci
i386          randconfig-2104-20261207    clang-22   cocci
i386          randconfig-2104-20261207    gcc-14     cocci
i386          randconfig-2105-20261207    clang-22   cocci
i386          randconfig-2105-20261207    gcc-13     cocci
i386          randconfig-2200-20261207    clang-22   smatch
i386          randconfig-2300-20261207    clang-22   sparse
i386          randconfig-2301-20261207    clang-22   sparse
i386          randconfig-2301-20261207    gcc-14     sparse
i386          randconfig-2302-20261207    clang-22   sparse
i386         randconfig-r2100-20261207    gcc-16.2.0 cocci
i386         randconfig-r2103-20261207    gcc-16.2.0 cocci
i386         randconfig-r2104-20261207    gcc-16.2.0 cocci
i386         randconfig-r2106-20261207    gcc-16.2.0 cocci
i386         randconfig-r2107-20261207    clang-24   cocci
i386         randconfig-r2107-20261207    gcc-15.3.0 cocci
i386         randconfig-r2109-20261207    clang-22   cocci
i386         randconfig-r2310-20261207    gcc-16.2.0 sparse
loongarch                 allmodconfig    clang-19
loongarch                 allmodconfig    clang-24
loongarch                  allnoconfig    gcc-16.2.0
loongarch                    defconfig    clang-24
loongarch                    defconfig    clang-24
loongarch     randconfig-2000-20261207    clang-24
loongarch     randconfig-2000-20261207    gcc-16.2.0
loongarch     randconfig-2001-20261207    gcc-16.2.0
loongarch     randconfig-2002-20261207    gcc-8.5.0
loongarch     randconfig-2003-20261207    gcc-8.5.0
loongarch     randconfig-2200-20261207    clang-24   smatch
loongarch    randconfig-r2100-20261207    clang-20   cocci
loongarch    randconfig-r2101-20261207    gcc-16.2.0 cocci
loongarch    randconfig-r2105-20261207    gcc-16.2.0 cocci
loongarch    randconfig-r2105-20261207    gcc-8.5.0  cocci
loongarch    randconfig-r2107-20261207    gcc-16.2.0 cocci
loongarch    randconfig-r2108-20261207    clang-24   cocci
loongarch    randconfig-r2108-20261207    gcc-13.5.0 cocci
loongarch    randconfig-r2108-20261207    gcc-8.5.0  cocci
loongarch    randconfig-r2109-20261207    gcc-14     cocci
loongarch    randconfig-r2300-20261207    gcc-14     sparse
loongarch    randconfig-r2302-20261207    gcc-14     sparse
loongarch    randconfig-r2310-20261207    gcc-8.5.0  sparse
m68k                      allmodconfig    gcc-16.2.0
m68k                       allnoconfig    gcc-16.2.0
m68k                      allyesconfig    clang-24
m68k                      allyesconfig    gcc-16.2.0
m68k                         defconfig    clang-24
m68k                         defconfig    clang-24
m68k          randconfig-2000-20261207    gcc-10.5.0
m68k          randconfig-2000-20261207    gcc-13.5.0
m68k          randconfig-2001-20261207    gcc-10.5.0
m68k          randconfig-2001-20261207    gcc-8.5.0
m68k          randconfig-2200-20261207    gcc-11.5.0 smatch
m68k         randconfig-r2102-20261207    clang-20   cocci
m68k         randconfig-r2103-20261207    gcc-16.2.0 cocci
m68k         randconfig-r2111-20261207    gcc-14     cocci
m68k         randconfig-r2111-20261207    gcc-8.5.0  cocci
m68k         randconfig-r2309-20261207    gcc-16.2.0 sparse
microblaze                 allnoconfig    gcc-16.2.0
microblaze                allyesconfig    gcc-16.2.0
microblaze                   defconfig    clang-24
microblaze                   defconfig    clang-24
microblaze    randconfig-2000-20261207    gcc-10.5.0
microblaze    randconfig-2000-20261207    gcc-12.5.0
microblaze    randconfig-2001-20261207    gcc-10.5.0
microblaze    randconfig-2200-20261207    gcc-14.4.0 smatch
microblaze   randconfig-r2106-20261207    gcc-14     cocci
microblaze   randconfig-r2106-20261207    gcc-8.5.0  cocci
microblaze   randconfig-r2109-20261207    gcc-8.5.0  cocci
microblaze   randconfig-r2110-20261207    gcc-8.5.0  cocci
mips                      allmodconfig    gcc-16.2.0
mips                       allnoconfig    gcc-16.2.0
mips                      allyesconfig    gcc-16.2.0
mips          randconfig-2000-20261207    gcc-16.2.0
mips          randconfig-2001-20261207    gcc-16.2.0
mips          randconfig-2002-20261207    gcc-16.2.0
mips          randconfig-2200-20261207    gcc-8.5.0  smatch
mips         randconfig-r2102-20261207    gcc-16.2.0 cocci
mips         randconfig-r2103-20261207    gcc-16.2.0 cocci
mips         randconfig-r2104-20261207    gcc-15.3.0 cocci
mips         randconfig-r2105-20261207    gcc-16.2.0 cocci
mips         randconfig-r2106-20261207    gcc-14     cocci
mips         randconfig-r2108-20261207    gcc-15.3.0 cocci
mips         randconfig-r2111-20261207    gcc-8.5.0  cocci
mips         randconfig-r2309-20261207    gcc-8.5.0  sparse
nios2                     allmodconfig    clang-20
nios2                     allmodconfig    gcc-11.5.0
nios2                      allnoconfig    clang-24
nios2                        defconfig    clang-24
nios2                        defconfig    clang-24
nios2         randconfig-2000-20261207    gcc-16.2.0
nios2         randconfig-2000-20261207    gcc-8.5.0
nios2         randconfig-2001-20261207    gcc-10.5.0
nios2         randconfig-2001-20261207    gcc-16.2.0
nios2         randconfig-2002-20261207    gcc-8.5.0
nios2         randconfig-2003-20261207    gcc-8.5.0
nios2         randconfig-2200-20261207    gcc-8.5.0  smatch
nios2        randconfig-r2101-20261207    gcc-15.3.0 cocci
nios2        randconfig-r2106-20261207    gcc-8.5.0  cocci
nios2        randconfig-r2107-20261207    gcc-14.4.0 cocci
nios2        randconfig-r2110-20261207    gcc-11.5.0 cocci
nios2        randconfig-r2110-20261207    gcc-16.2.0 cocci
nios2        randconfig-r2111-20261207    gcc-11.5.0 cocci
nios2        randconfig-r2303-20261207    gcc-14     sparse
openrisc                  allmodconfig    clang-20
openrisc                  allmodconfig    gcc-16.2.0
openrisc                   allnoconfig    clang-24
openrisc                     defconfig    gcc-16.2.0
openrisc      randconfig-2000-20261207    gcc-16.2.0
openrisc      randconfig-2001-20261207    gcc-16.2.0
openrisc      randconfig-2002-20261207    gcc-16.2.0
openrisc      randconfig-2200-20261207    gcc-16.2.0 smatch
openrisc     randconfig-r2100-20261207    gcc-16.2.0 cocci
openrisc     randconfig-r2103-20261207    gcc-8.5.0  cocci
openrisc     randconfig-r2104-20261207    gcc-16.2.0 cocci
openrisc     randconfig-r2110-20261207    gcc-8.5.0  cocci
parisc                    allmodconfig    gcc-16.2.0
parisc                     allnoconfig    clang-24
parisc                    allyesconfig    clang-17
parisc                    allyesconfig    gcc-16.2.0
parisc                       defconfig    gcc-16.2.0
parisc        randconfig-2000-20261207    gcc-10.5.0
parisc        randconfig-2000-20261207    gcc-16.2.0
parisc        randconfig-2001-20261207    gcc-16.2.0
parisc        randconfig-2002-20261207    gcc-14.4.0
parisc        randconfig-2003-20261207    gcc-14.4.0
parisc        randconfig-2200-20261207    gcc-16.2.0 smatch
parisc       randconfig-r2100-20261207    gcc-15.3.0 cocci
parisc       randconfig-r2109-20261207    gcc-11.5.0 cocci
parisc       randconfig-r2306-20261207    gcc-8.5.0  sparse
parisc       randconfig-r2309-20261207    gcc-14     sparse
parisc       randconfig-r2311-20261207    gcc-14     sparse
parisc64                     defconfig    clang-24
parisc64                     defconfig    clang-24
powerpc                   allmodconfig    gcc-16.2.0
powerpc                    allnoconfig    clang-24
powerpc               chrp32_defconfig    gcc-16.2.0
powerpc               ep88xc_defconfig    gcc-16.2.0
powerpc       randconfig-2000-20261207    gcc-8.5.0
powerpc       randconfig-2001-20261207    gcc-8.5.0
powerpc       randconfig-2002-20261207    gcc-8.5.0
powerpc       randconfig-2003-20261207    gcc-14.4.0
powerpc       randconfig-2004-20261207    gcc-14.4.0
powerpc       randconfig-2200-20261207    gcc-8.5.0  smatch
powerpc      randconfig-r2101-20261207    clang-20   cocci
powerpc      randconfig-r2110-20261207    gcc-14     cocci
powerpc      randconfig-r2111-20261207    gcc-11.5.0 cocci
powerpc      randconfig-r2111-20261207    gcc-14     cocci
powerpc      randconfig-r2307-20261207    gcc-14     sparse
powerpc      randconfig-r2307-20261207    gcc-8.5.0  sparse
powerpc      randconfig-r2308-20261207    gcc-8.5.0  sparse
powerpc                  wii_defconfig    gcc-16.2.0
powerpc64     randconfig-2000-20261207    gcc-8.5.0
powerpc64     randconfig-2001-20261207    gcc-8.5.0
powerpc64     randconfig-2002-20261207    gcc-8.5.0
powerpc64     randconfig-2003-20261207    gcc-14.4.0
powerpc64     randconfig-2004-20261207    gcc-14.4.0
powerpc64     randconfig-2200-20261207    gcc-8.5.0  smatch
powerpc64    randconfig-r2101-20261207    gcc-15.3.0 cocci
powerpc64    randconfig-r2105-20261207    gcc-15.3.0 cocci
powerpc64    randconfig-r2110-20261207    clang-24   cocci
powerpc64    randconfig-r2111-20261207    clang-24   cocci
powerpc64    randconfig-r2306-20261207    gcc-16.2.0 sparse
riscv                     allmodconfig    clang-24
riscv                      allnoconfig    clang-24
riscv                     allyesconfig    clang-24
riscv                        defconfig    gcc-16.2.0
riscv         randconfig-1000-20261207    gcc-13.5.0
riscv         randconfig-1001-20261207    gcc-13.5.0
riscv         randconfig-2000-20261207    clang-17
riscv         randconfig-2000-20261207    gcc-13.5.0
riscv         randconfig-2001-20261207    gcc-13.5.0
riscv         randconfig-2001-20261207    gcc-8.5.0
riscv         randconfig-2002-20261207    gcc-13.5.0
riscv         randconfig-2002-20261207    gcc-8.5.0
riscv         randconfig-2003-20261207    gcc-13.5.0
riscv         randconfig-2004-20261207    gcc-13.5.0
riscv         randconfig-2005-20261207    clang-24
riscv         randconfig-2005-20261207    gcc-13.5.0
riscv         randconfig-2006-20261207    gcc-16.2.0
riscv         randconfig-2007-20261207    gcc-16.2.0
riscv         randconfig-2200-20261207    gcc-8.5.0  smatch
riscv        randconfig-r2102-20261207    gcc-16.2.0 cocci
riscv        randconfig-r2110-20261207    gcc-14.4.0 cocci
s390                      allmodconfig    clang-17
s390                      allmodconfig    clang-24
s390                       allnoconfig    clang-24
s390                      allyesconfig    gcc-16.2.0
s390                         defconfig    gcc-16.2.0
s390          randconfig-1000-20261207    gcc-13.5.0
s390          randconfig-1001-20261207    gcc-13.5.0
s390          randconfig-2000-20261207    clang-17
s390          randconfig-2000-20261207    gcc-8.5.0
s390          randconfig-2001-20261207    gcc-11.5.0
s390          randconfig-2001-20261207    gcc-8.5.0
s390          randconfig-2002-20261207    gcc-8.5.0
s390          randconfig-2003-20261207    gcc-8.5.0
s390          randconfig-2004-20261207    clang-24
s390          randconfig-2004-20261207    gcc-8.5.0
s390          randconfig-2005-20261207    gcc-15.3.0
s390          randconfig-2005-20261207    gcc-8.5.0
s390          randconfig-2006-20261207    gcc-16.2.0
s390          randconfig-2007-20261207    gcc-16.2.0
s390          randconfig-2200-20261207    gcc-11.5.0 smatch
s390         randconfig-r2100-20261207    gcc-8.5.0  cocci
s390         randconfig-r2106-20261207    gcc-14.4.0 cocci
s390         randconfig-r2108-20261207    clang-24   cocci
s390         randconfig-r2108-20261207    gcc-11.5.0 cocci
s390         randconfig-r2108-20261207    gcc-14     cocci
s390         randconfig-r2307-20261207    clang-17   sparse
sh                        allmodconfig    gcc-16.2.0
sh                         allnoconfig    clang-24
sh                        allyesconfig    clang-17
sh                        allyesconfig    gcc-16.2.0
sh                           defconfig    gcc-14
sh          kfr2r09-romimage_defconfig    gcc-16.2.0
sh            randconfig-1000-20261207    gcc-13.5.0
sh            randconfig-1001-20261207    gcc-13.5.0
sh            randconfig-2000-20261207    gcc-16.2.0
sh            randconfig-2001-20261207    gcc-16.2.0
sh            randconfig-2002-20261207    gcc-16.2.0
sh            randconfig-2003-20261207    gcc-16.2.0
sh            randconfig-2004-20261207    gcc-16.2.0
sh            randconfig-2005-20261207    gcc-16.2.0
sh            randconfig-2006-20261207    gcc-16.2.0
sh            randconfig-2007-20261207    gcc-16.2.0
sh            randconfig-2200-20261207    gcc-10.5.0 smatch
sh           randconfig-r2100-20261207    clang-17   cocci
sh           randconfig-r2103-20261207    gcc-16.2.0 cocci
sh           randconfig-r2104-20261207    gcc-16.2.0 cocci
sh           randconfig-r2108-20261207    gcc-14.4.0 cocci
sh           randconfig-r2110-20261207    gcc-11.5.0 cocci
sh           randconfig-r2110-20261207    gcc-14     cocci
sh           randconfig-r2111-20261207    gcc-14.4.0 cocci
sh           randconfig-r2111-20261207    gcc-15.3.0 cocci
sh           randconfig-r2305-20261207    gcc-14     sparse
sh           randconfig-r2308-20261207    clang-17   sparse
sparc                      allnoconfig    clang-24
sparc                        defconfig    gcc-16.2.0
sparc         randconfig-1000-20261207    clang-17
sparc         randconfig-1001-20261207    clang-17
sparc         randconfig-2000-20261207    gcc-14
sparc         randconfig-2000-20261207    gcc-8.5.0
sparc         randconfig-2001-20261207    gcc-14
sparc         randconfig-2001-20261207    gcc-14.4.0
sparc         randconfig-2002-20261207    gcc-16.2.0
sparc         randconfig-2003-20261207    gcc-16.2.0
sparc         randconfig-2200-20261207    gcc-14.4.0 smatch
sparc        randconfig-r2102-20261207    gcc-15.3.0 cocci
sparc        randconfig-r2102-20261207    gcc-8.5.0  cocci
sparc        randconfig-r2105-20261207    gcc-16.2.0 cocci
sparc        randconfig-r2108-20261207    gcc-8.5.0  cocci
sparc        randconfig-r2110-20261207    clang-24   cocci
sparc        randconfig-r2111-20261207    gcc-16.2.0 cocci
sparc        randconfig-r2308-20261207    gcc-16.2.0 sparse
sparc64                   allmodconfig    clang-20
sparc64                      defconfig    gcc-14
sparc64       randconfig-1000-20261207    clang-17
sparc64       randconfig-1001-20261207    clang-17
sparc64       randconfig-2000-20261207    gcc-14
sparc64       randconfig-2000-20261207    gcc-9.5.0
sparc64       randconfig-2001-20261207    gcc-14
sparc64       randconfig-2001-20261207    gcc-8.5.0
sparc64       randconfig-2002-20261207    gcc-16.2.0
sparc64       randconfig-2003-20261207    gcc-16.2.0
sparc64       randconfig-2200-20261207    gcc-15.3.0 smatch
sparc64      randconfig-r2101-20261207    gcc-8.5.0  cocci
sparc64      randconfig-r2102-20261207    clang-17   cocci
sparc64      randconfig-r2103-20261207    clang-20   cocci
sparc64      randconfig-r2105-20261207    gcc-15.3.0 cocci
sparc64      randconfig-r2106-20261207    clang-24   cocci
sparc64      randconfig-r2107-20261207    clang-24   cocci
sparc64      randconfig-r2107-20261207    gcc-8.5.0  cocci
sparc64      randconfig-r2110-20261207    gcc-15.3.0 cocci
sparc64      randconfig-r2311-20261207    clang-17   sparse
um                        allmodconfig    clang-17
um                         allnoconfig    clang-24
um                        allyesconfig    gcc-14
um                        allyesconfig    gcc-16.2.0
um                           defconfig    gcc-14
um                      i386_defconfig    gcc-14
um            randconfig-1000-20261207    clang-17
um            randconfig-1001-20261207    clang-17
um            randconfig-2000-20261207    clang-24
um            randconfig-2000-20261207    gcc-14
um            randconfig-2001-20261207    gcc-14
um            randconfig-2002-20261207    gcc-16.2.0
um            randconfig-2003-20261207    gcc-16.2.0
um            randconfig-2200-20261207    clang-24   smatch
um           randconfig-r2100-20261207    gcc-16.2.0 cocci
um           randconfig-r2101-20261207    gcc-16.2.0 cocci
um           randconfig-r2103-20261207    clang-17   cocci
um           randconfig-r2103-20261207    gcc-15.3.0 cocci
um           randconfig-r2108-20261207    gcc-14     cocci
um           randconfig-r2109-20261207    gcc-16.2.0 cocci
um           randconfig-r2109-20261207    gcc-8.5.0  cocci
um           randconfig-r2111-20261207    gcc-8.5.0  cocci
um           randconfig-r2304-20261207    gcc-14     sparse
um           randconfig-r2307-20261207    gcc-16.2.0 sparse
um           randconfig-r2309-20261207    clang-17   sparse
um           randconfig-r2311-20261207    gcc-8.5.0  sparse
um                    x86_64_defconfig    gcc-14
x86_64                     allnoconfig    clang-24
x86_64                       defconfig    gcc-14
x86_64                           kexec    clang-22
x86_64        randconfig-2000-20261207    gcc-14
x86_64        randconfig-2001-20261207    gcc-14
x86_64        randconfig-2002-20261207    gcc-14
x86_64        randconfig-2003-20261207    gcc-14
x86_64        randconfig-2004-20261207    gcc-14
x86_64        randconfig-2005-20261207    gcc-14
x86_64        randconfig-2006-20261207    gcc-12
x86_64        randconfig-2007-20261207    gcc-12
x86_64        randconfig-2008-20261207    gcc-12
x86_64        randconfig-2009-20261207    gcc-12
x86_64        randconfig-2010-20261207    gcc-12
x86_64        randconfig-2011-20261207    gcc-12
x86_64        randconfig-2100-20261207    gcc-13     cocci
x86_64        randconfig-2101-20261207    gcc-13     cocci
x86_64        randconfig-2102-20261207    gcc-13     cocci
x86_64        randconfig-2103-20261207    gcc-13     cocci
x86_64        randconfig-2104-20261207    gcc-13     cocci
x86_64        randconfig-2105-20261207    gcc-13     cocci
x86_64        randconfig-2200-20261207    gcc-14     smatch
x86_64        randconfig-2300-20261207    clang-22   sparse
x86_64        randconfig-2301-20261207    clang-22   sparse
x86_64        randconfig-2301-20261207    gcc-14     sparse
x86_64        randconfig-2302-20261207    clang-22   sparse
x86_64        randconfig-2302-20261207    gcc-13     sparse
x86_64       randconfig-r2106-20261207    clang-22   cocci
x86_64       randconfig-r2106-20261207    gcc-8.5.0  cocci
x86_64       randconfig-r2107-20261207    gcc-14     cocci
x86_64       randconfig-r2310-20261207    gcc-14     sparse
x86_64                        rhel-9.4    clang-22
x86_64                    rhel-9.4-bpf    clang-22
x86_64                    rhel-9.4-bpf    gcc-14
x86_64                   rhel-9.4-func    clang-22
x86_64             rhel-9.4-kselftests    clang-22
x86_64                  rhel-9.4-kunit    clang-22
x86_64                  rhel-9.4-kunit    gcc-14
x86_64                    rhel-9.4-ltp    clang-22
x86_64                    rhel-9.4-ltp    gcc-14
x86_64                   rhel-9.4-rust    clang-22
x86_64                   rhel-9.4-rust    clang-22
xtensa                     allnoconfig    clang-24
xtensa                    allyesconfig    clang-20
xtensa                    allyesconfig    gcc-16.2.0
xtensa                   iss_defconfig    gcc-16.2.0
xtensa        randconfig-1000-20261207    clang-17
xtensa        randconfig-1001-20261207    clang-17
xtensa        randconfig-2000-20261207    clang-17
xtensa        randconfig-2001-20261207    clang-17
xtensa        randconfig-2002-20261207    gcc-16.2.0
xtensa        randconfig-2003-20261207    gcc-16.2.0
xtensa        randconfig-2200-20261207    gcc-16.2.0 smatch
xtensa       randconfig-r2101-20261207    gcc-16.2.0 cocci
xtensa       randconfig-r2108-20261207    gcc-8.5.0  cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

