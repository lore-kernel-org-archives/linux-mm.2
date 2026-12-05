Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 136B3606A32F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 19:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AEryB50Z
Received: by kanga.kvack.org (Postfix)
	id 273AE6B05B1; Sat,  5 Dec 2026 14:50:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 24B266B05B2; Sat,  5 Dec 2026 14:50:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 13A566B05B3; Sat,  5 Dec 2026 14:50:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DC37C6B05B1
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 14:50:43 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6A5231A059E
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 19:50:43 +0000 (UTC)
X-FDA: 85510971966.14.6A2E8C4
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	by imf03.hostedemail.com (Postfix) with ESMTP id 86E5920011
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 19:50:40 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=AEryB50Z;
	spf=pass (imf03.hostedemail.com: domain of lkp@intel.com designates 198.175.65.11 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796500241;
	b=w5PqhXuRGeU3vmTL02C2QtpG21cbu8Z4LvT23aYEKsC8WVkFnIbBm8jHfbhbtXtE/hKex1
	EGF2Vrf/QX4KyDFiqts3/MzdADMgP6vJrIBvCoMi6LyDEFQh5UGcVZOoeb5GVm3UaQjTqu
	Se2GEAR3RX3kLEP+OuksssynWC1jIEQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796500241;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=L9tg8I9vkQ0qLLgE5UqNvvFPUUlTayTsPX5BZwYvQC0=;
	b=EReznKZkhuhNZOV2BYz+VQjyC0s51MrkjKy2JF8xvJSoHwG+5nq6smqExior7BCsM7CyJd
	qhdifWHRJRN81JYTGz9C3GWjWIc+Lf28UUbtdv+kJWbEtylIVpG5pM4QM/SsQt6rtpiVYx
	gP5XR35XCtAHkJXdqcddtkfOIYl3Ig4=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=AEryB50Z;
	spf=pass (imf03.hostedemail.com: domain of lkp@intel.com designates 198.175.65.11 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796500241; x=1828036241;
  h=date:from:to:cc:subject:message-id;
  bh=L9tg8I9vkQ0qLLgE5UqNvvFPUUlTayTsPX5BZwYvQC0=;
  b=AEryB50ZkweaRI20+6oVO9JfY6l60kMnBmpM9XPMVXRVh9Mv2Ew4PFxH
   QQYNq/SgqRdziwJI1Ys2xb0eLEKC1EZF+oYmgLEr3O45Nc+cCywCWK/FU
   FOoy4QwRmVV9k4z61OZCSshXOAamP85s1qSu/h+RCHZnIw+OvGSZRKO0K
   z56D3mDEusokAqw4l1pWM4RoZjHVL92pxkWgY0pBlzZwNqSAJSgI2QyaL
   q4PutcLDAj/kVY65NZBZIv26TuAGCd+piyd3UDUyP7xRTkvoetDTXdQaw
   SzSKnZdQDaqACAdegoRYOkj/B6I+1/uw/MitupW0lmyLluyqwfARHwjVW
   g==;
X-CSE-ConnectionGUID: q5/NoMKzR4CggsxdEi93KQ==
X-CSE-MsgGUID: 8YcDdh2+T3+rYJiJ/EAZqw==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5360439"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5360439"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:50:39 -0800
X-CSE-ConnectionGUID: CZYOP+ROQOGphDY2tvgHrg==
X-CSE-MsgGUID: t57r/Gt5SMeyZseq4RNGeQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14128321"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 05 Dec 2026 11:50:37 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZvmE-00000001mrV-49Vz;
	Sat, 05 Dec 2026 19:50:34 +0000
Date: Sun, 06 Dec 2026 03:49:50 +0800
From: kernel test robot <lkp@intel.com>
To: David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org
Subject: [akpm-mm:mm-new] BUILD SUCCESS
 d0d65ff2e433e741c23715e8359c4a248d432179
Message-ID: <20261206034950.QVDxVaQh-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Stat-Signature: z6yg99y8fi9jq1dutgyr61trbu5u7eni
X-Rspam-User:
X-Rspamd-Queue-Id: 86E5920011
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796500240-612316
X-HE-Meta: U2FsdGVkX184WlzXfajcLlqwNXfkTOmVf72f2RRQRUGZBl8E1MYhS0bdXFaquhTYSmg1p5LDUXiaDji2EmD4P7w3VtxtXb0yD1YgEYlVJSyJNHV746TCMC74OGQpNWa1qsGHgqvpNBtfqzWFpHdGnYbsxHRFacz4zN2A0B2Zl8tcX9rNs0znZ4V4oUwBIy78p5YYByeYMYbLvwbaORO49nT17kuqSGwcU68dKpd80TBuJcqj01zrLUUERyQYIBnYmBT6KpY9Ga0q++zapBVwZc9AIQWfJxdGqrL2eH0pbBDtk1qxeyjHmGli+/9Ng4dzZXkMBjuOxP0gPtNsUgi8WO6bS7atFucHa97iZ7/c7XnUpjpcG8qOUzOjF6rXN+DsxnjorH8sVC0giW29D6BZRAZkfhP5NKsRCDfrW1872mC/fcGtjBOjnNd1MH0+gs+tcnSHmp2Y+nqf3FOhlCY5kICJabOHOXiw+8/UljS8E8o3N4e/YIaYeRIIEhTnVZGjf/M/J48gX0gTgpEdHX7X3F3IzdEu1exz+iUmGWUs58iWHivUy58Pzr3X63KI3ZagHbpDw9o2c+7OJs4QAMfC1g7GHCPDDiEop6eLNg4qP+RwBSVniAoh+AX6ajgodtttP/An83I/zmhDYW7oenhS/a1uoWUYRl2QsQeFwy/6oyo0HvQQNXw8xXhOObLYKvpbn2DCSLQM/kCcOUZvIcbN4PElkAzX5FAcISb8KoGVOK6PDO1V1tll4wo/Ikd9LGosX+k9zE81OGcgejYvM3qze5Y7XO/4kczrBAi3OMunvfxYhSbz0cfE5+o/0RoskvXREDDPPDji2eNwHT5z1Pgbzka66hVIdoKscz6zbJbGPS/U9LjAZJ5RZqNHaklHFpkYtGCkZ0cs6GeFWPmob4GXVmskvL5HWMm8YWzD8DYAOZZpfS9ltrR2AMtvCJv0ml+Izip6Q6OI5PAJF4K4qlI
 NhXkDE6S
 FzEKA8tIKnDQL967mxq5VwbHF2g8XPH73N7kh6dbMImaniWwkdrShRAAUaQWiod2k9EW/EsEzIp51KsoTQ4mct1t3iYGl8ToOUmZ/1R4Wj4aqEIXHr2ayu8+5xLOd2socMxg52ArOR5QEEKWx/SvGdb0TpK29+2cPfmbBFxSHqpg58E/ZdgN0xheH6BeC6pBCpH9aPuyrXmq8m6Uc8qURSENMJRaF8ML+XrzpSCHy4tNN6FCApgF65yUL/yA1poLyZkEJhCOBS3vY/zzJSD/Kl7USPrwC9tS6aYeD5/oKH5ohNrhUvlIJW8NLZ0JDKKDl+kfy67aFQcp8qTGIKq4ZkFdmjHjCX1lST0LmHa7IDUwKlyEvV0p7TMyJSRiTNiLt1bPMUGhe1XqjKlIa+cvlPE04b/nzdRA3yALSp3JpiSJT/d5Klh81Gfad4TXXJiITCT7stcgyq79IAZWQU6Mxnc98L1RNE4YBE1NK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-new
branch HEAD: d0d65ff2e433e741c23715e8359c4a248d432179  selftests/mm: free the test context when uffd_test_ctx_init() fails

elapsed time: 797m

configs tested: 528
configs skipped: 31

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261204    gcc-8.5.0
alpha                 randconfig-2001-20261204    gcc-8.5.0
alpha                 randconfig-2200-20261204    gcc-8.5.0  smatch
alpha                randconfig-r2100-20261204    gcc-8.5.0  cocci
alpha                randconfig-r2102-20261204    gcc-14     cocci
alpha                randconfig-r2107-20261204    gcc-16.2.0 cocci
alpha                randconfig-r2109-20261204    clang-20   cocci
alpha                randconfig-r2300-20261204    gcc-11.5.0 sparse
alpha                randconfig-r2300-20261204    gcc-16.2.0 sparse
alpha                randconfig-r2304-20261204    gcc-16.2.0 sparse
alpha                randconfig-r2311-20261204    gcc-12.5.0 sparse
arc                               allmodconfig    clang-24
arc                               allmodconfig    gcc-16.2.0
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                               allyesconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                      nsimosci_hs_defconfig    gcc-16.2.0
arc                   randconfig-1000-20261205    gcc-15.3.0
arc                   randconfig-1001-20261205    gcc-15.3.0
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
arc                  randconfig-r2109-20261204    gcc-16.2.0 cocci
arc                  randconfig-r2110-20261204    clang-20   cocci
arc                  randconfig-r2300-20261204    gcc-10.5.0 sparse
arc                  randconfig-r2307-20261204    gcc-8.5.0  sparse
arc                  randconfig-r2308-20261204    clang-17   sparse
arc                  randconfig-r2309-20261204    clang-20   sparse
arc                     vdk_hs38_smp_defconfig    clang-24
arm                                allnoconfig    clang-17
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                      davinci_all_defconfig    clang-24
arm                      davinci_all_defconfig    gcc-16.2.0
arm                                  defconfig    gcc-16.2.0
arm                             mmp2_defconfig    gcc-16.2.0
arm                         multi_v7_defconfig    gcc-16.2.0
arm                           pxa168_defconfig    gcc-16.2.0
arm                              pxa_defconfig    gcc-16.2.0
arm                             qcom_defconfig    clang-24
arm                   randconfig-1000-20261205    gcc-15.3.0
arm                   randconfig-1001-20261205    gcc-15.3.0
arm                   randconfig-1002-20261205    gcc-15.3.0
arm                   randconfig-1003-20261205    gcc-15.3.0
arm                   randconfig-2000-20261204    gcc-13.5.0
arm                   randconfig-2000-20261204    gcc-15.3.0
arm                   randconfig-2001-20261204    gcc-15.3.0
arm                   randconfig-2002-20261204    gcc-15.3.0
arm                   randconfig-2002-20261204    gcc-8.5.0
arm                   randconfig-2200-20261204    gcc-8.5.0  smatch
arm                  randconfig-r2100-20261204    clang-24   cocci
arm                  randconfig-r2101-20261204    gcc-14.4.0 cocci
arm                  randconfig-r2101-20261204    gcc-8.5.0  cocci
arm                  randconfig-r2102-20261204    gcc-8.5.0  cocci
arm                  randconfig-r2110-20261204    gcc-16.2.0 cocci
arm                  randconfig-r2301-20261204    gcc-16.2.0 sparse
arm                  randconfig-r2309-20261204    clang-24   sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261205    clang-17
arm64                 randconfig-1001-20261205    clang-17
arm64                 randconfig-1002-20261205    clang-17
arm64                 randconfig-1003-20261205    clang-17
arm64                 randconfig-2000-20261204    clang-24
arm64                 randconfig-2000-20261204    gcc-15.3.0
arm64                 randconfig-2001-20261204    clang-24
arm64                 randconfig-2001-20261204    gcc-15.3.0
arm64                 randconfig-2002-20261204    clang-20
arm64                 randconfig-2002-20261204    gcc-15.3.0
arm64                 randconfig-2200-20261204    gcc-14.4.0 smatch
arm64                randconfig-r2100-20261204    gcc-8.5.0  cocci
arm64                randconfig-r2103-20261204    gcc-8.5.0  cocci
arm64                randconfig-r2104-20261204    gcc-8.5.0  cocci
arm64                randconfig-r2105-20261204    clang-24   cocci
arm64                randconfig-r2107-20261204    gcc-14     cocci
arm64                randconfig-r2108-20261204    gcc-16.2.0 cocci
arm64                randconfig-r2109-20261204    gcc-14     cocci
arm64                randconfig-r2109-20261204    gcc-8.5.0  cocci
arm64                randconfig-r2302-20261204    gcc-16.2.0 sparse
arm64                randconfig-r2304-20261204    gcc-16.2.0 sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261205    clang-17
csky                  randconfig-1001-20261205    clang-17
csky                  randconfig-2000-20261204    clang-24
csky                  randconfig-2000-20261204    gcc-11.5.0
csky                  randconfig-2001-20261204    clang-24
csky                  randconfig-2001-20261204    gcc-9.5.0
csky                  randconfig-2200-20261204    gcc-16.2.0 smatch
csky                 randconfig-r2103-20261204    gcc-10.5.0 cocci
csky                 randconfig-r2105-20261204    gcc-14     cocci
csky                 randconfig-r2107-20261204    clang-20   cocci
csky                 randconfig-r2305-20261204    gcc-16.2.0 sparse
csky                 randconfig-r2306-20261204    clang-24   sparse
csky                 randconfig-r2308-20261204    gcc-8.5.0  sparse
hexagon                           allmodconfig    clang-24
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    clang-24
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261205    gcc-8.5.0
hexagon               randconfig-1001-20261205    gcc-8.5.0
hexagon               randconfig-2000-20261204    clang-24
hexagon               randconfig-2001-20261204    clang-24
hexagon               randconfig-2200-20261204    clang-17   smatch
hexagon              randconfig-r2104-20261204    clang-24   cocci
hexagon              randconfig-r2106-20261204    gcc-16.2.0 cocci
hexagon              randconfig-r2111-20261204    gcc-14     cocci
hexagon              randconfig-r2303-20261204    gcc-8.5.0  sparse
hexagon              randconfig-r2306-20261204    clang-17   sparse
hexagon              randconfig-r2308-20261204    clang-24   sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-14
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261205    gcc-14
i386                  randconfig-1000-20261206    gcc-12
i386                  randconfig-1001-20261205    gcc-14
i386                  randconfig-1001-20261206    gcc-12
i386                  randconfig-1002-20261205    gcc-14
i386                  randconfig-1002-20261206    gcc-12
i386                  randconfig-1003-20261205    gcc-14
i386                  randconfig-1003-20261206    gcc-12
i386                  randconfig-1004-20261205    gcc-14
i386                  randconfig-1004-20261206    gcc-12
i386                  randconfig-1005-20261205    gcc-14
i386                  randconfig-1005-20261206    gcc-12
i386                  randconfig-1006-20261205    gcc-14
i386                  randconfig-1006-20261206    gcc-12
i386                  randconfig-2000-20261204    gcc-14
i386                  randconfig-2001-20261204    gcc-14
i386                  randconfig-2002-20261204    clang-22
i386                  randconfig-2002-20261204    gcc-14
i386                  randconfig-2003-20261204    gcc-14
i386                  randconfig-2004-20261204    gcc-14
i386                  randconfig-2005-20261204    gcc-13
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
i386                  randconfig-2301-20261204    clang-22   sparse
i386                  randconfig-2301-20261204    gcc-14     sparse
i386                  randconfig-2302-20261204    gcc-14     sparse
i386                 randconfig-r2101-20261204    gcc-14     cocci
i386                 randconfig-r2108-20261204    gcc-14     cocci
i386                 randconfig-r2110-20261204    gcc-14     cocci
i386                 randconfig-r2302-20261204    gcc-11.5.0 sparse
loongarch                         allmodconfig    clang-19
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    clang-20
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261205    gcc-8.5.0
loongarch             randconfig-1001-20261205    gcc-8.5.0
loongarch             randconfig-2000-20261204    clang-24
loongarch             randconfig-2001-20261204    clang-24
loongarch             randconfig-2200-20261204    clang-18   smatch
loongarch            randconfig-r2106-20261204    clang-20   cocci
loongarch            randconfig-r2106-20261204    gcc-14     cocci
loongarch            randconfig-r2106-20261204    gcc-8.5.0  cocci
loongarch            randconfig-r2301-20261204    gcc-16.2.0 sparse
loongarch            randconfig-r2302-20261204    clang-20   sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                              allyesconfig    gcc-16.2.0
m68k                          amcore_defconfig    clang-24
m68k                                 defconfig    clang-24
m68k                                 defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261204    gcc-8.5.0
m68k                  randconfig-2001-20261204    gcc-8.5.0
m68k                  randconfig-2200-20261204    gcc-16.2.0 smatch
m68k                 randconfig-r2104-20261204    gcc-14.4.0 cocci
m68k                 randconfig-r2104-20261204    gcc-8.5.0  cocci
m68k                 randconfig-r2303-20261204    gcc-11.5.0 sparse
m68k                 randconfig-r2304-20261204    gcc-11.5.0 sparse
m68k                 randconfig-r2305-20261204    gcc-8.5.0  sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze                           defconfig    gcc-16.2.0
microblaze            randconfig-2000-20261204    gcc-15.3.0
microblaze            randconfig-2000-20261204    gcc-8.5.0
microblaze            randconfig-2001-20261204    gcc-8.5.0
microblaze            randconfig-2200-20261204    gcc-13.5.0 smatch
microblaze           randconfig-r2101-20261204    clang-24   cocci
microblaze           randconfig-r2105-20261204    gcc-8.5.0  cocci
microblaze           randconfig-r2108-20261204    gcc-14     cocci
microblaze           randconfig-r2109-20261204    gcc-16.2.0 cocci
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                           ath25_defconfig    gcc-16.2.0
mips                          cobalt_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261204    clang-20
mips                  randconfig-2000-20261204    gcc-15.3.0
mips                  randconfig-2001-20261204    gcc-11.5.0
mips                  randconfig-2001-20261204    gcc-15.3.0
mips                  randconfig-2002-20261204    gcc-13.5.0
mips                  randconfig-2002-20261204    gcc-15.3.0
mips                  randconfig-2200-20261204    gcc-11.5.0 smatch
mips                 randconfig-r2103-20261204    clang-24   cocci
mips                 randconfig-r2105-20261204    gcc-14.4.0 cocci
mips                 randconfig-r2304-20261204    clang-24   sparse
mips                 randconfig-r2305-20261204    gcc-8.5.0  sparse
mips                 randconfig-r2306-20261204    gcc-8.5.0  sparse
nios2                          10m50_defconfig    gcc-16.2.0
nios2                             allmodconfig    clang-20
nios2                             allmodconfig    gcc-11.5.0
nios2                              allnoconfig    clang-24
nios2                              allnoconfig    gcc-11.5.0
nios2                                defconfig    clang-24
nios2                                defconfig    gcc-11.5.0
nios2                 randconfig-1000-20261205    gcc-8.5.0
nios2                 randconfig-1001-20261205    gcc-8.5.0
nios2                 randconfig-2000-20261204    clang-24
nios2                 randconfig-2001-20261204    clang-24
nios2                 randconfig-2200-20261204    gcc-8.5.0  smatch
nios2                randconfig-r2102-20261204    gcc-10.5.0 cocci
nios2                randconfig-r2110-20261204    gcc-8.5.0  cocci
nios2                randconfig-r2301-20261204    gcc-11.5.0 sparse
nios2                randconfig-r2309-20261204    gcc-8.5.0  sparse
openrisc                          allmodconfig    clang-20
openrisc                          allmodconfig    gcc-16.2.0
openrisc                           allnoconfig    clang-24
openrisc                           allnoconfig    gcc-16.2.0
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261204    gcc-15.3.0
openrisc              randconfig-2001-20261204    gcc-13.5.0
openrisc              randconfig-2001-20261204    gcc-15.3.0
openrisc              randconfig-2002-20261204    gcc-15.3.0
openrisc              randconfig-2002-20261204    gcc-16.2.0
openrisc             randconfig-r2106-20261204    gcc-16.2.0 cocci
openrisc             randconfig-r2111-20261204    gcc-16.2.0 cocci
openrisc             randconfig-r2308-20261204    clang-17   sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                             allnoconfig    gcc-16.2.0
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261206    gcc-12.5.0
parisc                randconfig-1001-20261206    gcc-14.4.0
parisc                randconfig-2000-20261204    clang-24
parisc                randconfig-2001-20261204    clang-24
parisc                randconfig-2200-20261204    gcc-11.5.0 smatch
parisc               randconfig-r2102-20261204    clang-24   cocci
parisc               randconfig-r2104-20261204    gcc-8.5.0  cocci
parisc               randconfig-r2105-20261204    clang-24   cocci
parisc               randconfig-r2107-20261204    gcc-16.2.0 cocci
parisc               randconfig-r2109-20261204    gcc-16.2.0 cocci
parisc               randconfig-r2303-20261204    gcc-10.5.0 sparse
parisc               randconfig-r2303-20261204    gcc-16.2.0 sparse
parisc               randconfig-r2309-20261204    clang-17   sparse
parisc64                             defconfig    clang-24
parisc64                             defconfig    gcc-16.2.0
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                            allnoconfig    gcc-16.2.0
powerpc                  canyonlands_defconfig    gcc-16.2.0
powerpc                      ep8248e_defconfig    clang-24
powerpc                      ep8248e_defconfig    gcc-16.2.0
powerpc                      ppa8548_defconfig    clang-24
powerpc                      ppa8548_defconfig    gcc-16.2.0
powerpc               randconfig-1000-20261206    gcc-8.5.0
powerpc               randconfig-2000-20261204    clang-17
powerpc               randconfig-2000-20261204    gcc-14.4.0
powerpc               randconfig-2001-20261204    clang-17
powerpc               randconfig-2002-20261204    clang-17
powerpc               randconfig-2002-20261204    clang-18
powerpc               randconfig-2200-20261204    clang-24   smatch
powerpc              randconfig-r2100-20261204    gcc-8.5.0  cocci
powerpc              randconfig-r2104-20261204    gcc-14     cocci
powerpc              randconfig-r2106-20261204    gcc-16.2.0 cocci
powerpc              randconfig-r2107-20261204    gcc-16.2.0 cocci
powerpc              randconfig-r2109-20261204    clang-24   cocci
powerpc              randconfig-r2301-20261204    gcc-16.2.0 sparse
powerpc              randconfig-r2303-20261204    clang-24   sparse
powerpc              randconfig-r2304-20261204    gcc-10.5.0 sparse
powerpc              randconfig-r2304-20261204    gcc-16.2.0 sparse
powerpc              randconfig-r2306-20261204    clang-24   sparse
powerpc                      tqm8540_defconfig    gcc-16.2.0
powerpc                      tqm8548_defconfig    gcc-16.2.0
powerpc64             randconfig-1000-20261206    clang-24
powerpc64             randconfig-1001-20261206    gcc-15.3.0
powerpc64             randconfig-2000-20261204    clang-17
powerpc64             randconfig-2001-20261204    clang-17
powerpc64             randconfig-2001-20261204    gcc-8.5.0
powerpc64             randconfig-2002-20261204    clang-17
powerpc64             randconfig-2002-20261204    gcc-12.5.0
powerpc64             randconfig-2200-20261204    gcc-10.5.0 smatch
powerpc64            randconfig-r2101-20261204    gcc-8.5.0  cocci
powerpc64            randconfig-r2304-20261204    clang-24   sparse
powerpc64            randconfig-r2307-20261204    clang-17   sparse
powerpc64            randconfig-r2311-20261204    clang-17   sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                              allnoconfig    gcc-16.2.0
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261205    gcc-15.3.0
riscv                 randconfig-1001-20261205    gcc-15.3.0
riscv                 randconfig-2000-20261204    clang-17
riscv                 randconfig-2000-20261204    clang-24
riscv                 randconfig-2001-20261204    clang-17
riscv                 randconfig-2001-20261204    gcc-8.5.0
riscv                 randconfig-2002-20261204    clang-17
riscv                 randconfig-2002-20261204    clang-24
riscv                 randconfig-2003-20261204    clang-17
riscv                 randconfig-2003-20261204    gcc-8.5.0
riscv                 randconfig-2004-20261204    clang-17
riscv                 randconfig-2005-20261204    clang-17
riscv                 randconfig-2005-20261204    clang-24
riscv                 randconfig-2200-20261204    gcc-8.5.0  smatch
riscv                randconfig-r2101-20261204    gcc-10.5.0 cocci
riscv                randconfig-r2102-20261204    clang-21   cocci
riscv                randconfig-r2103-20261204    clang-24   cocci
riscv                randconfig-r2103-20261204    gcc-14     cocci
riscv                randconfig-r2103-20261204    gcc-8.5.0  cocci
riscv                randconfig-r2105-20261204    gcc-10.5.0 cocci
riscv                randconfig-r2105-20261204    gcc-8.5.0  cocci
riscv                randconfig-r2111-20261204    gcc-16.2.0 cocci
riscv                randconfig-r2111-20261204    gcc-8.5.0  cocci
riscv                randconfig-r2300-20261204    clang-24   sparse
riscv                randconfig-r2301-20261204    gcc-8.5.0  sparse
riscv                randconfig-r2305-20261204    clang-24   sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261205    gcc-15.3.0
s390                  randconfig-1001-20261205    gcc-15.3.0
s390                  randconfig-2000-20261204    gcc-8.5.0
s390                  randconfig-2001-20261204    gcc-8.5.0
s390                  randconfig-2002-20261204    gcc-8.5.0
s390                  randconfig-2003-20261204    gcc-8.5.0
s390                  randconfig-2004-20261204    gcc-8.5.0
s390                  randconfig-2005-20261204    gcc-8.5.0
s390                  randconfig-2200-20261204    gcc-8.5.0  smatch
s390                 randconfig-r2101-20261204    clang-24   cocci
s390                 randconfig-r2101-20261204    gcc-8.5.0  cocci
s390                 randconfig-r2110-20261204    clang-17   cocci
s390                 randconfig-r2303-20261204    gcc-16.2.0 sparse
s390                 randconfig-r2305-20261204    gcc-10.5.0 sparse
s390                 randconfig-r2307-20261204    clang-24   sparse
s390                 randconfig-r2308-20261204    clang-24   sparse
s390                 randconfig-r2311-20261204    clang-24   sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                 allnoconfig    gcc-16.2.0
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                                   defconfig    gcc-16.2.0
sh                      magicpanelr2_defconfig    gcc-16.2.0
sh                           r7785rp_defconfig    clang-24
sh                    randconfig-1000-20261205    gcc-15.3.0
sh                    randconfig-1001-20261205    gcc-15.3.0
sh                    randconfig-2000-20261204    gcc-11.5.0
sh                    randconfig-2001-20261204    gcc-11.5.0
sh                    randconfig-2002-20261204    gcc-11.5.0
sh                    randconfig-2003-20261204    gcc-11.5.0
sh                    randconfig-2004-20261204    gcc-11.5.0
sh                    randconfig-2005-20261204    gcc-11.5.0
sh                    randconfig-2200-20261204    gcc-9.5.0  smatch
sh                   randconfig-r2100-20261204    gcc-14     cocci
sh                   randconfig-r2103-20261204    gcc-14.4.0 cocci
sh                   randconfig-r2106-20261204    gcc-16.2.0 cocci
sh                   randconfig-r2107-20261204    gcc-13.5.0 cocci
sh                   randconfig-r2111-20261204    clang-20   cocci
sh                   randconfig-r2309-20261204    gcc-15.3.0 sparse
sh                           rsk7201_defconfig    gcc-16.2.0
sh                            se7750_defconfig    clang-24
sparc                              allnoconfig    clang-24
sparc                              allnoconfig    gcc-16.2.0
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261205    clang-24
sparc                 randconfig-1001-20261205    clang-24
sparc                 randconfig-2000-20261204    gcc-14
sparc                 randconfig-2000-20261204    gcc-8.5.0
sparc                 randconfig-2001-20261204    gcc-14
sparc                 randconfig-2001-20261204    gcc-8.5.0
sparc                 randconfig-2200-20261204    gcc-16.2.0 smatch
sparc                randconfig-r2110-20261204    gcc-16.2.0 cocci
sparc                randconfig-r2111-20261204    gcc-8.5.0  cocci
sparc                randconfig-r2302-20261204    gcc-8.5.0  sparse
sparc                randconfig-r2310-20261204    clang-24   sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    clang-24
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261205    clang-24
sparc64               randconfig-1001-20261205    clang-24
sparc64               randconfig-2000-20261204    clang-24
sparc64               randconfig-2000-20261204    gcc-14
sparc64               randconfig-2001-20261204    clang-24
sparc64               randconfig-2001-20261204    gcc-14
sparc64               randconfig-2200-20261204    gcc-8.5.0  smatch
sparc64              randconfig-r2100-20261204    clang-24   cocci
sparc64              randconfig-r2100-20261204    gcc-14.4.0 cocci
sparc64              randconfig-r2102-20261204    gcc-14.4.0 cocci
sparc64              randconfig-r2104-20261204    clang-24   cocci
sparc64              randconfig-r2105-20261204    clang-24   cocci
sparc64              randconfig-r2108-20261204    clang-20   cocci
sparc64              randconfig-r2108-20261204    gcc-16.2.0 cocci
sparc64              randconfig-r2303-20261204    gcc-10.5.0 sparse
sparc64              randconfig-r2307-20261204    clang-20   sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-14
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    clang-24
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261205    clang-24
um                    randconfig-1001-20261205    clang-24
um                    randconfig-2000-20261204    gcc-14
um                    randconfig-2001-20261204    gcc-14
um                    randconfig-2200-20261204    clang-21   smatch
um                   randconfig-r2104-20261204    gcc-10.5.0 cocci
um                   randconfig-r2108-20261204    gcc-16.2.0 cocci
um                   randconfig-r2307-20261204    clang-24   sparse
um                   randconfig-r2309-20261204    clang-24   sparse
um                            x86_64_defconfig    clang-24
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261205    clang-22
x86_64      buildonly-randconfig-1000-20261205    gcc-14
x86_64      buildonly-randconfig-1001-20261205    clang-22
x86_64      buildonly-randconfig-1001-20261205    gcc-14
x86_64      buildonly-randconfig-1002-20261205    clang-22
x86_64      buildonly-randconfig-1002-20261205    gcc-14
x86_64      buildonly-randconfig-1003-20261205    gcc-14
x86_64      buildonly-randconfig-1004-20261205    clang-22
x86_64      buildonly-randconfig-1004-20261205    gcc-14
x86_64      buildonly-randconfig-1005-20261205    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261205    gcc-14
x86_64                randconfig-1000-20261206    gcc-14
x86_64                randconfig-1001-20261205    gcc-14
x86_64                randconfig-1001-20261206    gcc-14
x86_64                randconfig-1002-20261205    gcc-14
x86_64                randconfig-1002-20261206    gcc-14
x86_64                randconfig-1003-20261205    gcc-14
x86_64                randconfig-1003-20261206    gcc-14
x86_64                randconfig-1004-20261205    gcc-14
x86_64                randconfig-1004-20261206    gcc-14
x86_64                randconfig-1005-20261205    gcc-14
x86_64                randconfig-1005-20261206    gcc-14
x86_64                randconfig-2000-20261204    gcc-14
x86_64                randconfig-2001-20261204    gcc-14
x86_64                randconfig-2002-20261204    gcc-14
x86_64                randconfig-2003-20261204    gcc-14
x86_64                randconfig-2004-20261204    gcc-14
x86_64                randconfig-2005-20261204    gcc-14
x86_64                randconfig-2100-20261204    gcc-14     cocci
x86_64                randconfig-2101-20261204    gcc-14     cocci
x86_64                randconfig-2102-20261204    clang-22   cocci
x86_64                randconfig-2102-20261204    gcc-14     cocci
x86_64                randconfig-2103-20261204    clang-22   cocci
x86_64                randconfig-2103-20261204    gcc-14     cocci
x86_64                randconfig-2104-20261204    clang-22   cocci
x86_64                randconfig-2104-20261204    gcc-14     cocci
x86_64                randconfig-2105-20261204    gcc-14     cocci
x86_64                randconfig-2200-20261204    clang-22   smatch
x86_64                randconfig-2300-20261204    gcc-14     sparse
x86_64                randconfig-2301-20261204    gcc-14     sparse
x86_64                randconfig-2302-20261204    gcc-14     sparse
x86_64               randconfig-r2103-20261204    gcc-14     cocci
x86_64               randconfig-r2110-20261204    gcc-16.2.0 cocci
x86_64               randconfig-r2301-20261204    gcc-10.5.0 sparse
x86_64               randconfig-r2302-20261204    gcc-10.5.0 sparse
x86_64               randconfig-r2302-20261204    gcc-16.2.0 sparse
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
xtensa                randconfig-1000-20261205    clang-24
xtensa                randconfig-1001-20261205    clang-24
xtensa                randconfig-2000-20261204    clang-24
xtensa                randconfig-2000-20261204    gcc-8.5.0
xtensa                randconfig-2001-20261204    clang-24
xtensa                randconfig-2001-20261204    gcc-8.5.0
xtensa                randconfig-2200-20261204    gcc-11.5.0 smatch
xtensa               randconfig-r2100-20261204    gcc-10.5.0 cocci
xtensa               randconfig-r2102-20261204    clang-24   cocci
xtensa               randconfig-r2107-20261204    gcc-8.5.0  cocci
xtensa               randconfig-r2108-20261204    gcc-8.5.0  cocci
xtensa               randconfig-r2300-20261204    gcc-8.5.0  sparse
xtensa               randconfig-r2305-20261204    gcc-16.2.0 sparse
xtensa               randconfig-r2307-20261204    clang-17   sparse
xtensa               randconfig-r2310-20261204    clang-17   sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

