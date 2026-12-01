Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7BB6C606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 00:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G+yrv4Tk
Received: by kanga.kvack.org (Postfix)
	id 96C9A6B00EF; Mon, 30 Nov 2026 19:22:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 944536B05B1; Mon, 30 Nov 2026 19:22:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 832F66B05B2; Mon, 30 Nov 2026 19:22:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4D08F6B00EF
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:22:12 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id BEB2040C2A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 00:22:11 +0000 (UTC)
X-FDA: 85493512062.22.113C046
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	by imf02.hostedemail.com (Postfix) with ESMTP id C40198000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 00:22:08 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=G+yrv4Tk;
	spf=pass (imf02.hostedemail.com: domain of lkp@intel.com designates 192.198.163.13 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796084530;
	b=wbNmoxk8bpRIVee2MjOfocpEEEAXejgx0bMjjlW4MQpTEQLV+Lp6H8A7hHxjF9RwTyj/rC
	jBifQBXNlfAWGfXSmSB3pdgVV4hDnUhdw7Ey9kOeNguwn1AJBZCp5ztBbhALfqb6ubGfYv
	ka9867d+ly9uQdLsCbR3ENQy9InptoE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796084530;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=BHWqrSSQvPgKbgzTWkkG0NeDb6OpITL1PRRfDFBPtpo=;
	b=IZWk/MbMz7tEGFnNbGTffjTFPc02SL9IXq0Q2E022siR3JIepCFQ55V1qef1J6saDNMbwA
	Hqu5kgyGYmmAOS6TgWW1PHAMCjthSzTwoAlm29LuDjWeaMS1q5XEWlDueD5aKb/G38WjJK
	VV3RNSRohqMJniYWtebyFKd0BUao5iE=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=G+yrv4Tk;
	spf=pass (imf02.hostedemail.com: domain of lkp@intel.com designates 192.198.163.13 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796084529; x=1827620529;
  h=date:from:to:cc:subject:message-id;
  bh=BHWqrSSQvPgKbgzTWkkG0NeDb6OpITL1PRRfDFBPtpo=;
  b=G+yrv4TkU0FD1VE8NBUdMoyVcNrGmPNboFFFwjdPQOpkijHsTKPzbklw
   ZYcPSruzBMxyc9JdQHdX4O8i9scibrtOWLh1ju70fEvGksxMZYt1TNg8/
   mmFU8l72+HxpPHqrhcvVLM+FT6vJyPi6H/VOHlkTMsVT4GU7IzIAQqvbu
   gzCGLR8AUESfU/QNfuxh47zk0l7gSXn36CmepF6xNvtG2gx6F+dFtkX8P
   CTINDrpt6R+bGF2y+Vx6SFciu9grKHzc6NxWbKIwKkOq2x9Sl/fNq32xH
   mSvwulZLss47qVwMp1MwKqU+DwpcBIXuf8iBr9kYpwbsB0lpvCEj5ZiuF
   A==;
X-CSE-ConnectionGUID: kevl5qd7R+Wril9SQ2XtbA==
X-CSE-MsgGUID: x5mPIa0eQEqfyrKmQAbiFA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4900990"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4900990"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 16:22:07 -0800
X-CSE-ConnectionGUID: v8Z5X7R2RQqZpeoAZVnaUw==
X-CSE-MsgGUID: 2EEPpzhcTOG/pqr3/CxZvw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13377512"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 30 Nov 2026 16:22:05 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYBdC-00000001bpn-3Usq;
	Tue, 01 Dec 2026 00:22:02 +0000
Date: Tue, 01 Dec 2026 08:21:11 +0800
From: kernel test robot <lkp@intel.com>
To: David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org
Subject: [akpm-mm:mm-new] BUILD SUCCESS
 0bbbdf85abf48b019cb8dd7a6e87f0a8995fdcd2
Message-ID: <20261201082111.KgnXpXi6-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: C40198000F
X-Rspam-User:
X-Stat-Signature: yy11iiq5k53egdf4z4s563xozziy6sff
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796084528-963295
X-HE-Meta: U2FsdGVkX1/r6rI7QY9/TX0RyJ+7+7ZbEqCw7iubYyuLjB5VjsVI8OMjWlpyjyCSo2jYFsg4hYGgt+BHee0WrDMl1EWd/6Vpel/8+EO+vH8R8wpIJxEsgLnuDH7bIG7Ofzo3hEZ5JCwye7L/ApTu5+8L+gHzFzsYmDT1rKjL7yrr2+9lON/6rrEw5L90ZZNHQfKZbqANrckPiOxPnLbkQIEQDxjSPFDOq/ygU+Q6essa9vQ88MYO0KG14uzMVTNT4ZZC5z5T/p3XEc8wvkgaVmYdSGbR65PoXDqh961FZGyB3YZ7Pl94r3IZEYQZ+HXVYsVBwDGZVYSjr5JxSs3hZ+RpGqaTAuGP2UuUFd31PT40sF4iVb2wI41Z7I8qHmna4SgBU43cXFo4r9qwKQw530YGKgqdFqLAPpwwxBrAkzdjgZk1Uqa8t5q5o9nClYiHQHPo7NKZPKQnRXESzXw2slKX3q3TW3FDIsa2LAR7zUQ90VIYpAwj2nvdTUz/6QQU6+aT8dfb4u9YzaS3eWK+kiJ1qxAHbaZoHF0YvTN4sQ2H9+sWhtVzipeptX9VVW7tK1IbHJcBRMLEZS1f4Dn6sDbk0W1Fr/mn7ppMwO36xM2qEGtCZ5C0+MM4xXKadUMmk4+aV28ekFI8tmYZ8qsOsdZsXC6IqqY09wW0bGL1OGCVeGeNxseRepLs6lU8wlEQOoTsRikeKBF6o5klfq1et9YZmKh1h/Tp415l6N9fsfaEa/TSv2Mu9LcKADN7buXwG4yI8ScPqMaO9u0iu//evmQTprXynPaOQKOzBvrXVrNgm2UKqm4HlY1osFeuRqr/IfEJX0cJ3dtH7wFEEp1hR3upj8JMsDoOCEf4oBkfeGjuhCHm51HMXDQ0cHxpD+KqCgaqLiLOqihWZlpM6cIpWifc91VbJl0CtikPsRxIit9YEbo5GTO6TQarUDCikUwhhIuJRycOyXlZoJ1SeGK
 /P2aommn
 IeNk4HlHmpBlBSFcXAXKg6N1ACobFC1fzpQI3tZsCewLwJkJ4v6A9NrGJXkPKoMavQrSOuZDWhgjkKbE3JbciNQ5IL5+WOo6+wkpbXQu9XuTvwh3DRUtOtJc4/kE5FqTwn0cSXrk5gD87pkM26NxTEztO2+uRw54hjL+nlHLsZqIcdYdaJhnKZVhSiFXWsx7+5DXS5KdruR2Qb/FbTpPR1meFAiFA6oEPmH9E8d+dXQ0LOugmATGx1iYd99RZW5HtKzHGdnGctbooPYuQ6N2KV2sHH6tlteEEFikcMsD8zdhTkBA3+4AOLapOSCcVue2GmDi8OafZzzBNuVmZb2XDTE2v/oUC3UZbX0iOnGTtUPr+A2hzQKoNnd9o1NMs/FxQ98N6CYYDTR2uQPvAhLn/LVAUesVUlH39gmhnHO82S0DXM7rtUxlbsqV2lhd/dIJF7aRDye+J2YtFu94HLbockx0HYElfqCOVtNGG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-new
branch HEAD: 0bbbdf85abf48b019cb8dd7a6e87f0a8995fdcd2  fs/proc/task_mmu: account device-private PMDs as present in smaps

elapsed time: 795m

configs tested: 564
configs skipped: 3

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261130    gcc-16.2.0
alpha                 randconfig-2000-20261130    gcc-8.5.0
alpha                 randconfig-2001-20261130    gcc-8.5.0
alpha                 randconfig-2200-20261130    gcc-14.4.0 smatch
alpha                randconfig-r2102-20261130    gcc-12.5.0 cocci
alpha                randconfig-r2102-20261130    gcc-13.5.0 cocci
alpha                randconfig-r2104-20261130    gcc-8.5.0  cocci
alpha                randconfig-r2107-20261130    clang-22   cocci
alpha                randconfig-r2306-20261130    clang-24   sparse
alpha                randconfig-r2306-20261130    gcc-10.5.0 sparse
alpha                randconfig-r2309-20261130    gcc-12.5.0 sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                         nsimosci_defconfig    clang-24
arc                   randconfig-1000-20261130    gcc-8.5.0
arc                   randconfig-1000-20261201    clang-24
arc                   randconfig-1001-20261130    gcc-8.5.0
arc                   randconfig-1001-20261201    clang-24
arc                   randconfig-2000-20261130    gcc-16.2.0
arc                   randconfig-2000-20261130    gcc-8.5.0
arc                   randconfig-2001-20261130    gcc-14.4.0
arc                   randconfig-2001-20261130    gcc-8.5.0
arc                   randconfig-2002-20261130    gcc-8.5.0
arc                   randconfig-2003-20261130    gcc-8.5.0
arc                   randconfig-2004-20261130    gcc-8.5.0
arc                   randconfig-2005-20261130    gcc-10.5.0
arc                   randconfig-2005-20261130    gcc-8.5.0
arc                   randconfig-2200-20261130    gcc-14.4.0 smatch
arc                  randconfig-r2100-20261130    gcc-13.5.0 cocci
arc                  randconfig-r2104-20261130    gcc-11.5.0 cocci
arc                  randconfig-r2104-20261130    gcc-16.2.0 cocci
arc                  randconfig-r2105-20261130    gcc-11.5.0 cocci
arc                  randconfig-r2106-20261130    clang-17   cocci
arc                  randconfig-r2107-20261130    clang-17   cocci
arc                  randconfig-r2110-20261130    gcc-14     cocci
arc                  randconfig-r2111-20261130    gcc-15.3.0 cocci
arc                  randconfig-r2302-20261130    gcc-11.5.0 sparse
arc                  randconfig-r2306-20261130    gcc-13.5.0 sparse
arc                  randconfig-r2307-20261130    gcc-15.3.0 sparse
arc                  randconfig-r2308-20261130    gcc-12.5.0 sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                         clps711x_defconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                   randconfig-1000-20261130    gcc-8.5.0
arm                   randconfig-1000-20261201    clang-24
arm                   randconfig-1001-20261130    gcc-8.5.0
arm                   randconfig-1001-20261201    clang-24
arm                   randconfig-1002-20261130    gcc-8.5.0
arm                   randconfig-1002-20261201    clang-24
arm                   randconfig-1003-20261130    gcc-8.5.0
arm                   randconfig-1003-20261201    clang-24
arm                   randconfig-2000-20261130    gcc-14.4.0
arm                   randconfig-2000-20261130    gcc-8.5.0
arm                   randconfig-2001-20261130    gcc-8.5.0
arm                   randconfig-2002-20261130    gcc-8.5.0
arm                   randconfig-2200-20261130    gcc-8.5.0  smatch
arm                  randconfig-r2100-20261130    gcc-16.2.0 cocci
arm                  randconfig-r2104-20261130    gcc-8.5.0  cocci
arm                  randconfig-r2111-20261130    clang-22   cocci
arm                  randconfig-r2311-20261130    clang-22   sparse
arm                  randconfig-r2311-20261130    clang-24   sparse
arm                  randconfig-r2311-20261130    gcc-12.5.0 sparse
arm                            u8500_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261130    gcc-16.2.0
arm64                 randconfig-1000-20261201    gcc-16.2.0
arm64                 randconfig-1001-20261130    gcc-16.2.0
arm64                 randconfig-1001-20261201    gcc-16.2.0
arm64                 randconfig-1002-20261130    gcc-16.2.0
arm64                 randconfig-1002-20261201    gcc-16.2.0
arm64                 randconfig-1003-20261130    gcc-16.2.0
arm64                 randconfig-1003-20261201    gcc-16.2.0
arm64                 randconfig-2000-20261130    gcc-8.5.0
arm64                 randconfig-2001-20261130    gcc-8.5.0
arm64                 randconfig-2002-20261130    gcc-8.5.0
arm64                 randconfig-2200-20261130    gcc-13.5.0 smatch
arm64                randconfig-r2304-20261130    gcc-15.3.0 sparse
arm64                randconfig-r2305-20261130    gcc-15.3.0 sparse
arm64                randconfig-r2307-20261130    gcc-13.5.0 sparse
arm64                randconfig-r2310-20261130    clang-24   sparse
arm64                randconfig-r2310-20261130    gcc-13.5.0 sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261130    gcc-16.2.0
csky                  randconfig-1000-20261201    gcc-16.2.0
csky                  randconfig-1001-20261130    gcc-16.2.0
csky                  randconfig-1001-20261201    gcc-16.2.0
csky                  randconfig-2000-20261130    gcc-12.5.0
csky                  randconfig-2000-20261130    gcc-8.5.0
csky                  randconfig-2001-20261130    gcc-14.4.0
csky                  randconfig-2001-20261130    gcc-8.5.0
csky                  randconfig-2200-20261130    gcc-16.2.0 smatch
csky                 randconfig-r2101-20261130    gcc-13.5.0 cocci
csky                 randconfig-r2103-20261130    gcc-8.5.0  cocci
csky                 randconfig-r2105-20261130    gcc-14     cocci
csky                 randconfig-r2106-20261130    gcc-13.5.0 cocci
csky                 randconfig-r2109-20261130    gcc-8.5.0  cocci
csky                 randconfig-r2110-20261130    clang-22   cocci
csky                 randconfig-r2303-20261130    gcc-16.2.0 sparse
csky                 randconfig-r2304-20261130    gcc-13.5.0 sparse
csky                 randconfig-r2310-20261130    gcc-12.5.0 sparse
csky                 randconfig-r2310-20261130    gcc-16.2.0 sparse
hexagon                           allmodconfig    clang-24
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261201    gcc-9.5.0
hexagon               randconfig-1001-20261201    gcc-9.5.0
hexagon               randconfig-2000-20261130    clang-24
hexagon               randconfig-2000-20261130    gcc-8.5.0
hexagon               randconfig-2001-20261130    clang-17
hexagon               randconfig-2001-20261130    gcc-8.5.0
hexagon               randconfig-2200-20261130    clang-19   smatch
hexagon              randconfig-r2102-20261130    gcc-16.2.0 cocci
hexagon              randconfig-r2102-20261130    gcc-8.5.0  cocci
hexagon              randconfig-r2109-20261130    gcc-14     cocci
hexagon              randconfig-r2308-20261130    gcc-14     sparse
hexagon              randconfig-r2309-20261130    gcc-10.5.0 sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261130    gcc-13
i386                  randconfig-1000-20261201    clang-22
i386                  randconfig-1001-20261130    gcc-13
i386                  randconfig-1001-20261201    clang-22
i386                  randconfig-1002-20261130    gcc-13
i386                  randconfig-1002-20261201    clang-22
i386                  randconfig-1003-20261130    gcc-13
i386                  randconfig-1003-20261201    clang-22
i386                  randconfig-1004-20261130    gcc-13
i386                  randconfig-1004-20261201    clang-22
i386                  randconfig-1005-20261130    gcc-13
i386                  randconfig-1005-20261201    clang-22
i386                  randconfig-1006-20261130    gcc-13
i386                  randconfig-1006-20261201    clang-22
i386                  randconfig-2000-20261130    gcc-14
i386                  randconfig-2001-20261130    gcc-14
i386                  randconfig-2002-20261130    gcc-14
i386                  randconfig-2003-20261130    gcc-14
i386                  randconfig-2004-20261130    gcc-14
i386                  randconfig-2005-20261130    gcc-14
i386                  randconfig-2100-20261130    clang-22   cocci
i386                  randconfig-2101-20261130    clang-22   cocci
i386                  randconfig-2101-20261130    gcc-14     cocci
i386                  randconfig-2102-20261130    clang-22   cocci
i386                  randconfig-2102-20261130    gcc-14     cocci
i386                  randconfig-2103-20261130    clang-22   cocci
i386                  randconfig-2104-20261130    clang-22   cocci
i386                  randconfig-2105-20261130    clang-22   cocci
i386                  randconfig-2105-20261130    gcc-14     cocci
i386                  randconfig-2200-20261130    gcc-14     smatch
i386                  randconfig-2300-20261130    clang-22   sparse
i386                  randconfig-2301-20261130    clang-22   sparse
i386                  randconfig-2302-20261130    clang-22   sparse
i386                 randconfig-r2100-20261130    clang-22   cocci
i386                 randconfig-r2101-20261130    gcc-14     cocci
i386                 randconfig-r2110-20261130    clang-22   cocci
i386                 randconfig-r2111-20261130    clang-22   cocci
i386                 randconfig-r2301-20261130    gcc-16.2.0 sparse
i386                 randconfig-r2303-20261130    gcc-13.5.0 sparse
i386                 randconfig-r2308-20261130    clang-22   sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261201    gcc-9.5.0
loongarch             randconfig-1001-20261201    gcc-9.5.0
loongarch             randconfig-2000-20261130    clang-18
loongarch             randconfig-2000-20261130    gcc-10.5.0
loongarch             randconfig-2001-20261130    gcc-10.5.0
loongarch             randconfig-2001-20261130    gcc-13.5.0
loongarch             randconfig-2200-20261130    gcc-16.2.0 smatch
loongarch            randconfig-r2101-20261130    gcc-8.5.0  cocci
loongarch            randconfig-r2106-20261130    gcc-8.5.0  cocci
loongarch            randconfig-r2107-20261130    clang-24   cocci
loongarch            randconfig-r2304-20261130    clang-24   sparse
loongarch            randconfig-r2304-20261130    gcc-11.5.0 sparse
loongarch            randconfig-r2305-20261130    clang-19   sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                           amiga_defconfig    gcc-16.2.0
m68k                                 defconfig    clang-24
m68k                             mac_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261130    gcc-13.5.0
m68k                  randconfig-2000-20261130    gcc-8.5.0
m68k                  randconfig-2001-20261130    gcc-15.3.0
m68k                  randconfig-2001-20261130    gcc-8.5.0
m68k                  randconfig-2200-20261130    gcc-11.5.0 smatch
m68k                 randconfig-r2100-20261130    gcc-13.5.0 cocci
m68k                 randconfig-r2101-20261130    gcc-9.5.0  cocci
m68k                 randconfig-r2102-20261130    gcc-16.2.0 cocci
m68k                 randconfig-r2105-20261130    gcc-16.2.0 cocci
m68k                 randconfig-r2108-20261130    clang-17   cocci
m68k                 randconfig-r2110-20261130    clang-17   cocci
m68k                 randconfig-r2302-20261130    gcc-13.5.0 sparse
m68k                 randconfig-r2304-20261130    gcc-16.2.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261130    gcc-16.2.0
microblaze            randconfig-2000-20261130    gcc-8.5.0
microblaze            randconfig-2001-20261130    gcc-8.5.0
microblaze            randconfig-2200-20261130    gcc-14.4.0 smatch
microblaze            randconfig-2200-20261201    gcc-12.5.0 smatch
microblaze           randconfig-r2102-20261130    gcc-11.5.0 cocci
microblaze           randconfig-r2102-20261130    gcc-9.5.0  cocci
microblaze           randconfig-r2106-20261130    gcc-8.5.0  cocci
microblaze           randconfig-r2107-20261130    gcc-8.5.0  cocci
microblaze           randconfig-r2108-20261130    gcc-12.5.0 cocci
microblaze           randconfig-r2111-20261130    gcc-14     cocci
microblaze           randconfig-r2308-20261130    gcc-15.3.0 sparse
microblaze           randconfig-r2311-20261130    clang-24   sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                           ath25_defconfig    clang-24
mips                  randconfig-2000-20261130    gcc-16.2.0
mips                  randconfig-2001-20261130    gcc-16.2.0
mips                  randconfig-2002-20261130    gcc-16.2.0
mips                  randconfig-2200-20261130    clang-20   smatch
mips                 randconfig-r2100-20261130    gcc-11.5.0 cocci
mips                 randconfig-r2101-20261130    gcc-8.5.0  cocci
mips                 randconfig-r2103-20261130    gcc-11.5.0 cocci
mips                 randconfig-r2103-20261130    gcc-16.2.0 cocci
mips                 randconfig-r2103-20261130    gcc-9.5.0  cocci
mips                 randconfig-r2104-20261130    gcc-15.3.0 cocci
mips                 randconfig-r2105-20261130    gcc-13.5.0 cocci
mips                 randconfig-r2105-20261130    gcc-8.5.0  cocci
mips                 randconfig-r2106-20261130    gcc-15.3.0 cocci
mips                 randconfig-r2107-20261130    gcc-15.3.0 cocci
mips                 randconfig-r2110-20261130    gcc-15.3.0 cocci
mips                 randconfig-r2110-20261130    gcc-8.5.0  cocci
mips                 randconfig-r2111-20261130    clang-24   cocci
mips                 randconfig-r2302-20261130    gcc-16.2.0 sparse
mips                 randconfig-r2305-20261130    gcc-13.5.0 sparse
mips                 randconfig-r2309-20261130    gcc-13.5.0 sparse
nios2                             allmodconfig    clang-20
nios2                             allmodconfig    gcc-11.5.0
nios2                              allnoconfig    clang-24
nios2                              allnoconfig    gcc-11.5.0
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261201    gcc-9.5.0
nios2                 randconfig-1001-20261201    gcc-9.5.0
nios2                 randconfig-2000-20261130    gcc-10.5.0
nios2                 randconfig-2000-20261130    gcc-8.5.0
nios2                 randconfig-2001-20261130    gcc-10.5.0
nios2                 randconfig-2001-20261130    gcc-8.5.0
nios2                 randconfig-2200-20261130    gcc-11.5.0 smatch
nios2                 randconfig-2200-20261201    gcc-8.5.0  smatch
nios2                randconfig-r2106-20261130    clang-22   cocci
nios2                randconfig-r2108-20261130    gcc-8.5.0  cocci
nios2                randconfig-r2111-20261130    gcc-8.5.0  cocci
nios2                randconfig-r2300-20261130    gcc-14     sparse
nios2                randconfig-r2302-20261130    gcc-11.5.0 sparse
nios2                randconfig-r2306-20261130    gcc-16.2.0 sparse
nios2                randconfig-r2307-20261130    gcc-10.5.0 sparse
nios2                randconfig-r2309-20261130    gcc-16.2.0 sparse
nios2                randconfig-r2310-20261130    gcc-10.5.0 sparse
nios2                randconfig-r2311-20261130    gcc-15.3.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                          allmodconfig    gcc-16.2.0
openrisc                           allnoconfig    clang-24
openrisc                           allnoconfig    gcc-16.2.0
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261130    gcc-16.2.0
openrisc              randconfig-2001-20261130    gcc-16.2.0
openrisc              randconfig-2002-20261130    gcc-16.2.0
openrisc              randconfig-2200-20261130    gcc-16.2.0 smatch
openrisc             randconfig-r2100-20261130    gcc-16.2.0 cocci
openrisc             randconfig-r2104-20261130    gcc-14     cocci
openrisc             randconfig-r2105-20261130    gcc-13.5.0 cocci
openrisc             randconfig-r2106-20261130    clang-22   cocci
openrisc             randconfig-r2107-20261130    clang-22   cocci
openrisc             randconfig-r2108-20261130    gcc-15.3.0 cocci
openrisc             randconfig-r2110-20261130    gcc-15.3.0 cocci
openrisc             randconfig-r2300-20261130    gcc-16.2.0 sparse
openrisc             randconfig-r2301-20261130    gcc-11.5.0 sparse
openrisc             randconfig-r2301-20261130    gcc-15.3.0 sparse
openrisc             randconfig-r2305-20261130    gcc-14     sparse
openrisc             randconfig-r2306-20261130    gcc-14     sparse
openrisc             randconfig-r2309-20261130    gcc-11.5.0 sparse
openrisc             randconfig-r2311-20261130    gcc-16.2.0 sparse
openrisc                        virt_defconfig    gcc-16.2.0
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                             allnoconfig    gcc-16.2.0
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261201    gcc-12.5.0
parisc                randconfig-1001-20261201    gcc-12.5.0
parisc                randconfig-2000-20261130    gcc-10.5.0
parisc                randconfig-2001-20261130    gcc-10.5.0
parisc                randconfig-2001-20261130    gcc-8.5.0
parisc               randconfig-r2100-20261130    gcc-8.5.0  cocci
parisc               randconfig-r2101-20261130    gcc-11.5.0 cocci
parisc               randconfig-r2102-20261130    gcc-8.5.0  cocci
parisc               randconfig-r2103-20261130    gcc-8.5.0  cocci
parisc               randconfig-r2104-20261130    gcc-9.5.0  cocci
parisc               randconfig-r2106-20261130    clang-24   cocci
parisc               randconfig-r2108-20261130    clang-22   cocci
parisc               randconfig-r2109-20261130    gcc-15.3.0 cocci
parisc               randconfig-r2110-20261130    clang-24   cocci
parisc               randconfig-r2306-20261130    gcc-12.5.0 sparse
parisc               randconfig-r2310-20261130    clang-22   sparse
parisc               randconfig-r2311-20261130    gcc-14     sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                            allnoconfig    gcc-16.2.0
powerpc                      ep8248e_defconfig    clang-24
powerpc                       pcm030_defconfig    gcc-16.2.0
powerpc                       pmac32_defconfig    clang-24
powerpc                        ppc64_defconfig    clang-24
powerpc                       ppc6xx_defconfig    gcc-16.2.0
powerpc               randconfig-1000-20261201    gcc-12.5.0
powerpc               randconfig-1001-20261201    gcc-12.5.0
powerpc               randconfig-2000-20261130    clang-24
powerpc               randconfig-2000-20261130    gcc-11.5.0
powerpc               randconfig-2001-20261130    gcc-11.5.0
powerpc               randconfig-2002-20261130    gcc-11.5.0
powerpc               randconfig-2002-20261130    gcc-9.5.0
powerpc               randconfig-2200-20261130    clang-24   smatch
powerpc              randconfig-r2100-20261130    gcc-14     cocci
powerpc              randconfig-r2103-20261130    clang-17   cocci
powerpc              randconfig-r2109-20261130    clang-17   cocci
powerpc              randconfig-r2109-20261130    clang-22   cocci
powerpc              randconfig-r2300-20261130    gcc-13.5.0 sparse
powerpc              randconfig-r2302-20261130    gcc-15.3.0 sparse
powerpc              randconfig-r2307-20261130    gcc-16.2.0 sparse
powerpc              randconfig-r2311-20261130    gcc-13.5.0 sparse
powerpc                   storcenter_defconfig    clang-24
powerpc64             randconfig-1000-20261201    gcc-12.5.0
powerpc64             randconfig-1001-20261201    gcc-12.5.0
powerpc64             randconfig-2000-20261130    clang-24
powerpc64             randconfig-2000-20261130    gcc-11.5.0
powerpc64             randconfig-2001-20261130    clang-21
powerpc64             randconfig-2001-20261130    gcc-11.5.0
powerpc64             randconfig-2002-20261130    gcc-11.5.0
powerpc64             randconfig-2200-20261130    gcc-10.5.0 smatch
powerpc64            randconfig-r2102-20261130    gcc-13.5.0 cocci
powerpc64            randconfig-r2104-20261130    gcc-13.5.0 cocci
powerpc64            randconfig-r2108-20261130    gcc-8.5.0  cocci
powerpc64            randconfig-r2109-20261130    clang-22   cocci
powerpc64            randconfig-r2111-20261130    gcc-8.5.0  cocci
powerpc64            randconfig-r2302-20261130    gcc-14     sparse
powerpc64            randconfig-r2310-20261130    gcc-15.3.0 sparse
powerpc64            randconfig-r2310-20261130    gcc-16.2.0 sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                              allnoconfig    gcc-16.2.0
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261130    gcc-15.3.0
riscv                 randconfig-2000-20261130    gcc-9.5.0
riscv                 randconfig-2001-20261130    clang-22
riscv                 randconfig-2001-20261130    gcc-15.3.0
riscv                 randconfig-2002-20261130    gcc-13.5.0
riscv                 randconfig-2002-20261130    gcc-15.3.0
riscv                 randconfig-2003-20261130    clang-24
riscv                 randconfig-2003-20261130    gcc-15.3.0
riscv                 randconfig-2004-20261130    gcc-13.5.0
riscv                 randconfig-2004-20261130    gcc-15.3.0
riscv                 randconfig-2005-20261130    gcc-15.3.0
riscv                 randconfig-2200-20261130    gcc-8.5.0  smatch
riscv                randconfig-r2101-20261130    gcc-13.5.0 cocci
riscv                randconfig-r2103-20261130    gcc-13.5.0 cocci
riscv                randconfig-r2105-20261130    gcc-9.5.0  cocci
riscv                randconfig-r2107-20261130    gcc-15.3.0 cocci
riscv                randconfig-r2107-20261130    gcc-8.5.0  cocci
riscv                randconfig-r2108-20261130    clang-24   cocci
riscv                randconfig-r2303-20261130    gcc-11.5.0 sparse
riscv                randconfig-r2306-20261130    gcc-15.3.0 sparse
riscv                randconfig-r2309-20261130    clang-22   sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261130    gcc-8.5.0
s390                  randconfig-2001-20261130    gcc-8.5.0
s390                  randconfig-2002-20261130    gcc-8.5.0
s390                  randconfig-2003-20261130    gcc-8.5.0
s390                  randconfig-2004-20261130    gcc-8.5.0
s390                  randconfig-2005-20261130    gcc-8.5.0
s390                  randconfig-2200-20261130    gcc-11.5.0 smatch
s390                 randconfig-r2100-20261130    gcc-8.5.0  cocci
s390                 randconfig-r2106-20261130    gcc-14     cocci
s390                 randconfig-r2108-20261130    gcc-15.3.0 cocci
s390                 randconfig-r2109-20261130    gcc-8.5.0  cocci
s390                 randconfig-r2308-20261130    gcc-15.3.0 sparse
s390                 randconfig-r2309-20261130    clang-24   sparse
s390                 randconfig-r2309-20261130    gcc-15.3.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                 allnoconfig    gcc-16.2.0
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                    randconfig-2000-20261130    gcc-12.5.0
sh                    randconfig-2000-20261130    gcc-16.2.0
sh                    randconfig-2001-20261130    gcc-14.4.0
sh                    randconfig-2001-20261130    gcc-16.2.0
sh                    randconfig-2002-20261130    gcc-16.2.0
sh                    randconfig-2003-20261130    gcc-16.2.0
sh                    randconfig-2004-20261130    gcc-16.2.0
sh                    randconfig-2005-20261130    gcc-16.2.0
sh                    randconfig-2200-20261130    gcc-16.2.0 smatch
sh                   randconfig-r2100-20261130    gcc-9.5.0  cocci
sh                   randconfig-r2103-20261130    gcc-14     cocci
sh                   randconfig-r2103-20261130    gcc-16.2.0 cocci
sh                   randconfig-r2106-20261130    gcc-15.3.0 cocci
sh                   randconfig-r2300-20261130    gcc-11.5.0 sparse
sh                   randconfig-r2301-20261130    gcc-14     sparse
sh                   randconfig-r2307-20261130    gcc-12.5.0 sparse
sh                   randconfig-r2308-20261130    clang-24   sparse
sh                           rsk7269_defconfig    clang-24
sh                            se7721_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                              allnoconfig    gcc-16.2.0
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261130    gcc-8.5.0
sparc                 randconfig-1000-20261201    gcc-14
sparc                 randconfig-1001-20261130    gcc-8.5.0
sparc                 randconfig-1001-20261201    gcc-14
sparc                 randconfig-2000-20261130    clang-22
sparc                 randconfig-2001-20261130    clang-22
sparc                 randconfig-2200-20261130    gcc-14.4.0 smatch
sparc                randconfig-r2111-20261130    gcc-15.3.0 cocci
sparc                randconfig-r2305-20261130    gcc-16.2.0 sparse
sparc                randconfig-r2306-20261130    gcc-16.2.0 sparse
sparc                randconfig-r2308-20261130    gcc-10.5.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261130    gcc-8.5.0
sparc64               randconfig-1000-20261201    gcc-14
sparc64               randconfig-1001-20261130    gcc-8.5.0
sparc64               randconfig-1001-20261201    gcc-14
sparc64               randconfig-2000-20261130    clang-22
sparc64               randconfig-2001-20261130    clang-22
sparc64               randconfig-2200-20261130    clang-24   smatch
sparc64              randconfig-r2101-20261130    clang-20   cocci
sparc64              randconfig-r2109-20261130    gcc-15.3.0 cocci
sparc64              randconfig-r2111-20261130    gcc-16.2.0 cocci
sparc64              randconfig-r2303-20261130    gcc-16.2.0 sparse
sparc64              randconfig-r2307-20261130    clang-24   sparse
sparc64              randconfig-r2311-20261130    gcc-10.5.0 sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-14
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261130    gcc-8.5.0
um                    randconfig-1000-20261201    gcc-14
um                    randconfig-1001-20261130    gcc-8.5.0
um                    randconfig-1001-20261201    gcc-14
um                    randconfig-2000-20261130    clang-22
um                    randconfig-2001-20261130    clang-22
um                    randconfig-2200-20261130    clang-17   smatch
um                   randconfig-r2105-20261130    gcc-8.5.0  cocci
um                   randconfig-r2107-20261130    gcc-14     cocci
um                   randconfig-r2108-20261130    gcc-14     cocci
um                   randconfig-r2110-20261130    gcc-8.5.0  cocci
um                   randconfig-r2111-20261130    clang-17   cocci
um                   randconfig-r2301-20261130    gcc-13.5.0 sparse
um                   randconfig-r2301-20261130    gcc-14     sparse
um                   randconfig-r2303-20261130    gcc-15.3.0 sparse
um                   randconfig-r2304-20261130    gcc-14     sparse
um                   randconfig-r2305-20261130    gcc-11.5.0 sparse
um                   randconfig-r2307-20261130    gcc-14     sparse
um                   randconfig-r2310-20261130    gcc-14     sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261201    clang-22
x86_64      buildonly-randconfig-1001-20261201    clang-22
x86_64      buildonly-randconfig-1002-20261201    clang-22
x86_64      buildonly-randconfig-1003-20261201    clang-22
x86_64      buildonly-randconfig-1004-20261201    clang-22
x86_64      buildonly-randconfig-1005-20261201    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261201    clang-22
x86_64                randconfig-1001-20261201    clang-22
x86_64                randconfig-1002-20261201    clang-22
x86_64                randconfig-1003-20261201    clang-22
x86_64                randconfig-1004-20261201    clang-22
x86_64                randconfig-1005-20261201    clang-22
x86_64                randconfig-2000-20261130    gcc-12
x86_64                randconfig-2000-20261130    gcc-14
x86_64                randconfig-2001-20261130    clang-22
x86_64                randconfig-2001-20261130    gcc-14
x86_64                randconfig-2002-20261130    gcc-12
x86_64                randconfig-2002-20261130    gcc-14
x86_64                randconfig-2003-20261130    clang-22
x86_64                randconfig-2003-20261130    gcc-14
x86_64                randconfig-2004-20261130    gcc-14
x86_64                randconfig-2005-20261130    clang-22
x86_64                randconfig-2005-20261130    gcc-14
x86_64                randconfig-2100-20261130    clang-22   cocci
x86_64                randconfig-2101-20261130    clang-22   cocci
x86_64                randconfig-2102-20261130    clang-22   cocci
x86_64                randconfig-2102-20261130    gcc-14     cocci
x86_64                randconfig-2103-20261130    clang-22   cocci
x86_64                randconfig-2104-20261130    clang-22   cocci
x86_64                randconfig-2105-20261130    clang-22   cocci
x86_64                randconfig-2200-20261130    gcc-14     smatch
x86_64                randconfig-2300-20261130    clang-22   sparse
x86_64                randconfig-2301-20261130    clang-22   sparse
x86_64                randconfig-2302-20261130    clang-22   sparse
x86_64               randconfig-r2104-20261130    gcc-13.5.0 cocci
x86_64               randconfig-r2105-20261130    gcc-16.2.0 cocci
x86_64               randconfig-r2107-20261130    clang-24   cocci
x86_64               randconfig-r2108-20261130    clang-22   cocci
x86_64               randconfig-r2300-20261130    gcc-14     sparse
x86_64               randconfig-r2300-20261130    gcc-15.3.0 sparse
x86_64               randconfig-r2303-20261130    gcc-14     sparse
x86_64               randconfig-r2306-20261130    clang-22   sparse
x86_64               randconfig-r2307-20261130    clang-22   sparse
x86_64               randconfig-r2307-20261130    gcc-12.5.0 sparse
x86_64               randconfig-r2308-20261130    gcc-16.2.0 sparse
x86_64               randconfig-r2309-20261130    gcc-14     sparse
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
xtensa                randconfig-1000-20261130    gcc-8.5.0
xtensa                randconfig-1000-20261201    gcc-14
xtensa                randconfig-1001-20261130    gcc-8.5.0
xtensa                randconfig-1001-20261201    gcc-14
xtensa                randconfig-2000-20261130    gcc-8.5.0
xtensa                randconfig-2001-20261130    gcc-12.5.0
xtensa                randconfig-2001-20261130    gcc-8.5.0
xtensa                randconfig-2200-20261130    gcc-8.5.0  smatch
xtensa               randconfig-r2101-20261130    gcc-16.2.0 cocci
xtensa               randconfig-r2102-20261130    gcc-14     cocci
xtensa               randconfig-r2104-20261130    gcc-16.2.0 cocci
xtensa               randconfig-r2105-20261130    gcc-13.5.0 cocci
xtensa               randconfig-r2109-20261130    clang-24   cocci
xtensa               randconfig-r2110-20261130    gcc-12.5.0 cocci
xtensa               randconfig-r2308-20261130    gcc-13.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

