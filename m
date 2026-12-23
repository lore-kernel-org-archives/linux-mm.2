Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 34A26606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 02:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z+cmlvJD
Received: by kanga.kvack.org (Postfix)
	id 043726B00EF; Tue, 22 Dec 2026 21:20:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F363F6B05B0; Tue, 22 Dec 2026 21:20:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E4CB06B05B2; Tue, 22 Dec 2026 21:20:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5FD856B00EF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:20:52 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id BE7EA160375
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 02:20:51 +0000 (UTC)
X-FDA: 85573644702.17.4C4F762
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	by imf11.hostedemail.com (Postfix) with ESMTP id 9A05840015
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 02:20:47 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Z+cmlvJD;
	spf=pass (imf11.hostedemail.com: domain of yi1.lai@intel.com designates 192.198.163.14 as permitted sender) smtp.mailfrom=yi1.lai@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797992449;
	b=oYYjuUT8zeVyk/SqCoiwwqKpst/aPptwYyo3Xofy7zZvRdNAsKW6ljAsMHcfO/ScE9qcDF
	3F45/2D7QVDo1/2rVb8Zbb/heaiPqqIiq8IVw0Y9EbfcVDDaVDel/zcbQfpWNXldKRKMg8
	TjYNmt/r4L9kvaTz3VtP4s6QcZcWq3Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797992449;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=5XBp2iHCPtnbDfPF4Y2nJKuYmFwQ3YBikbHMpLiTRiY=;
	b=hNm27raVPMDfmeYkYHqx6i0FclRR1UImIPJszDmGWqvEbUQRh/NbCZ8LPTxKDnjEym2gHI
	c5BYnXeEuxmPLV8m2CuzTLD3HMmfFT54Z2RacmgrvIqL6gTue91CsnT1urLzxzfV82CRbt
	D/FhPfLijhwjhA8JtDkCiR6Re4Xsff8=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Z+cmlvJD;
	spf=pass (imf11.hostedemail.com: domain of yi1.lai@intel.com designates 192.198.163.14 as permitted sender) smtp.mailfrom=yi1.lai@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797992448; x=1829528448;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=5XBp2iHCPtnbDfPF4Y2nJKuYmFwQ3YBikbHMpLiTRiY=;
  b=Z+cmlvJD7mefFklvBUdvmCojhF7zUTxdMt78h2Bs11OyM2HS8rjqf9dG
   OXEi2nxJrPVEfwZcpvzD9+QLl+uDCXmjK63MUpAnx+XT2OoEnGAokNeQC
   RJiPf8skfGWzn9l9JX9D4waWycyCAdtgl4qSM3BHxkqizjV43D7NzRuLl
   Ml3qyZL5Nr5NCt5FpQFAyadA4RVFZz84HQNubkLQaCrAFvewO97bbsLiE
   ATVuvMkNqW6Rs5Iu0e3TitlBTFKBZqw25QI2CsldQGMeJ8QwQnZhzB9uE
   vtNvh/r3IWp+shi5uF9qswmQcMZYKtwxnARY++UkoFBwhsxGQPKo1HytH
   g==;
X-CSE-ConnectionGUID: y/lc2csIR7i+PY5wZdFTAg==
X-CSE-MsgGUID: fd4eoT/CSIeOl+kH115N/w==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7079191"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7079191"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 18:20:46 -0800
X-CSE-ConnectionGUID: Go7bBxryRQKDmunRGz0v+Q==
X-CSE-MsgGUID: BExThaQnSEa7P1jbD0plWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="10759842"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 18:20:43 -0800
Date: Wed, 23 Dec 2026 10:20:39 +0800
From: kernel test robot <yi1.lai@intel.com>
To: David Hildenbrand <david@kernel.org>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org,
	Felix Kuehling <Felix.Kuehling@amd.com>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Simona Vetter <simona@ffwll.ch>, Chris Mason <mason@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>, linux-mm@kvack.org,
	yi1.lai@intel.com, Mastan Katragadda <mastanx.katragadda@intel.com>,
	Matthew Auld <matthew.auld@intel.com>,
	Chris Wilson <chris@chris-wilson.co.uk>,
	Tvrtko Ursulin <tvrtko.ursulin@intel.com>
Subject: [linus:master] [mm]  8ef1926aa7: igt/gem_mmap_offset
 assertion_failure
Message-ID: <20261223100244.ef5dbc00-lkp@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 9A05840015
X-Rspam-User:
X-Stat-Signature: oanya4snfxuuoao4bzd8gq9fjmhk5dx8
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797992447-106031
X-HE-Meta: U2FsdGVkX1+npIGGSiH9Lq1KL9pCyAMeefrJIfrVNCcoCftDwYkknj3DDD0RdQgoK7S5sOEi4aMblPuoh/zKUl+abMgzk5QljSAaIUvcBJcFzSaJPJT9FyFI/OwKo1NAXjGJqnDEdZUjLtJr/qJBKuS3YF5Vmu/RRVvUDZxNDfKPbpK0NsafOPLxCKeNKv4kTo+Nb7qIi5ArPR1Rq8ijszasDbGw7F0BejGSobt8TMeTX1R/cRhR4Q3fhcbzVj085uQOMwcu/z/kodbQ3aaHysv8gG1d9M/rG/nhoUHVy34qwESh7/DZwLNLoexNczkZaPb25n+RWUxjJuG/sFhEud5khhtuKjt8SHRu17B2kmMedt97I7sfsH2L29F+baDGghGMTeWzKy2X8/sL/5B+gzQuxMhF1kaXEEf3rWsWPrvOezIgmrzUoN0kwDwZddJynfgdXdFuFpUleBJ/2sa0B7hDXNqlhvf+f4dPQz+2NAobwcPp+K8sBf5NG5oEy8l/brVyTanV5xN/yI+TPJE4iwZptPR93j5clTZ2onDjlErk2GQ74ULE3veNJ/U/RRU/4J2yHQ5Pa4ihd4uKOKC45MzIDExra3d5hP1kf9W/u/5dYjgDGc0YnclTiIxlGFEuExrvTPohMfNn0UKxdaKZ/7/R6McnWSGYOZMLPAMVUUUpPj2TiUgiqTC0s140tJkv3tqZT+K2MKRpImc2jhCpQeU5Tb9UCzVezTqY4S3dNh95Rn3aDk+gliY+AYCBik1P6842Ohrt9Hj/2Fn5Vbe6Jt4SSVTTVBOIswTYGeDexgLQldVvFKnrWb/V0aMwmvyo6bl9k3dd2QT0cU4odn98usscXCuIKtb3yjc337g/CetW4sztAc+ToNLXzMbDRdmo22acruBT5H0NYGZ4xgfqu0hdTa0vLh6XKeJKwwR2o8pOPtLfjNOARXXiWL+UIYi6tO071xxu1xNdXiM7WZn
 yJCixu1b
 QZnVJA8DIIc3qE5cbXWVupKT3bym98n9chvkvIMO0LGKKeS3WGF20Zv2oGhGah6ooFFHqyQbINpMzXOQ+JSWziuBqQh8BIXLtH4WLp6vtkGSxF9tqUtbcRHpHNi+JVKbtCVbMG8is2QW/j9y6A+jv2Q3IJxtz0SHoubZaKim26VtzaLEM0aOc67oWytxfeE8cUrglFvMeeS5JLd/OJrKOdgxpXM7dO5Wk0gJFy93vnJYQv+Ptylol81l20TX7LAakm+w37PVWrE19wI852SLbAaE2WufJdVPacOABee9w4NJeSpN3dqwwnVdwNORozWk+fHskTSssFHsAuntZcPXb8KkxD/El2iADcfgC5twJ2ngD2DNi9LJgnHR4Y7hgPiNT9+IZiWVQuwl25Vk1eFIQanX76gGeOG56OG1qQly2exzufKVfjUl/nkb4QCktLtn3tvhjOrG+9SwLoK8Yq8XLLEWSZtCylvLH/QH45hucRszn9Ps06E1ruXNyYNWyHC5HZJv27a5U/vXz7tKhiJO2kpJFRgy3r53oAz8WJQn/0y3zm8gC6P9wGjXx7B8EgvvBvPr0dF/XZhHbEl/NUy+rzP4GyiG5YdKNk1WETHwcJ/K8Ae2ReSiR00bFbePPU4qWRl5Z2C7vDl3FEijmaZdX0qTZ/g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Hello,

kernel test robot noticed "assertion_failure" on:

commit: 8ef1926aa7735ab22291ff1b5cc379e7b50b1db6 ("mm: check permissions and bounds for vm_ops->access") https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git master

[test failed on linux-next/master 742bc5bf1c12d4ca86de3d45fc3347781332dd54]

in testcase: igt (https://gitlab.freedesktop.org/drm/igt-gpu-tools.git)
version: igt-x86_64-5f58939ec-1_20261220 with following parameters:

	group: gem_mmap_offset

config: x86_64-rhel-9.4-func
compiler: gcc-14
test machine: 4 threads Intel(R) Core(TM) i5-6500 CPU @ 3.20GHz (Skylake) with 32G memory

(please refer to attached dmesg/kmsg for entire log/backtrace)


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261223100244.ef5dbc00-lkp@intel.com


[  206.989446][ T1852] [IGT] gem_mmap_offset: finished dynamic subtest smem0, SUCCESS
[  206.989666][ T1852] [IGT] gem_mmap_offset: finished subtest mmap-unmap, SUCCESS
[  206.990412][  T276] Dynamic subtest smem0: SUCCESS (86.869s)
[  206.990423][  T276]
[  206.990628][ T1852] [IGT] gem_mmap_offset: exiting, ret=0
[  206.991171][  T276] Subtest mmap-unmap: SUCCESS (86.870s)
[  206.991179][  T276]
[  207.167910][  T276] 2026-12-22 13:38:03 build/tests/gem_mmap_offset --run-subtest oob-read
[  207.167923][  T276]
[  207.201940][ T2990] [IGT] gem_mmap_offset: executing
[  207.203214][ T2990] [IGT] gem_mmap_offset: starting subtest oob-read
[  207.203658][  T276] IGT-Version: 2.7-g5f58939ec (x86_64) (Linux: 7.4.0-rc4+ x86_64)
[  207.203668][  T276]
[  207.204590][  T276] Using IGT_SRANDOM=1797946683 for randomisation
[  207.204598][  T276]
[  207.205169][  T276] Opened device: /dev/dri/card0
[  207.205176][  T276]
[  207.205685][  T276] Starting subtest: oob-read
[  207.205692][  T276]
[  207.208684][  T276]
[204.323522] (gem_mmap_offset:2990) CRITICAL: Test assertion failure function test_oob_read, file ../tests/intel/gem_mmap_offset.c:502:
[  207.208695][  T276]
[  207.211381][  T276]
[204.323528] (gem_mmap_offset:2990) CRITICAL: Failed assertion: ret == -1 && errno == EIO
[  207.211392][  T276]
[  207.211646][  T276] Stack trace:
[  207.211653][  T276]
[  207.213267][  T276]   #0 [__igt_fail_assert+0x100]
[  207.213276][  T276]
[  207.215987][  T276]   #1 ../tests/intel/gem_mmap_offset.c:79 __igt_unique____real_main1148()
[  207.215996][  T276]
[  207.217552][  T276]   #2 ../tests/intel/gem_mmap_offset.c:1148 main()
[  207.217561][  T276]
[  207.270181][  T276]   #3 ../sysdeps/nptl/libc_start_call_main.h:74 __libc_start_call_main()
[  207.270193][  T276]
[  207.272322][ T2990] [IGT] gem_mmap_offset: finished subtest oob-read, FAIL
[  207.272340][  T276]   #4 ../csu/libc-start.c:128 __libc_start_main@@GLIBC_2.34()
[  207.272597][ T2990] [IGT] gem_mmap_offset: exiting, ret=98
[  207.273100][  T276]
[  207.273476][  T276]   #5 [_start+0x21]
[  207.273484][  T276]
[  207.274233][  T276] Subtest oob-read failed.
[  207.274265][  T276]
[  207.274574][  T276] **** DEBUG ****
[  207.274581][  T276]
[  207.279263][  T276]
[204.323463] (gem_mmap_offset:2990) DEBUG: Test requirement passed: memfd != -1
[  207.279273][  T276]
[  207.282224][  T276]
[204.323522] (gem_mmap_offset:2990) CRITICAL: Test assertion failure function test_oob_read, file ../tests/intel/gem_mmap_offset.c:502:
[  207.282234][  T276]
[  207.284097][  T276]
[204.323528] (gem_mmap_offset:2990) CRITICAL: Failed assertion: ret == -1 && errno == EIO
[  207.284106][  T276]
[  207.285932][  T276]
[204.324604] (gem_mmap_offset:2990) igt_core-INFO: Stack trace:
[  207.285940][  T276]
[  207.287569][  T276]
[204.327102] (gem_mmap_offset:2990) igt_core-INFO:   #0 [__igt_fail_assert+0x100]
[  207.287578][  T276]
[  207.290127][  T276]
[204.327905] (gem_mmap_offset:2990) igt_core-INFO:   #1 ../tests/intel/gem_mmap_offset.c:79 __igt_unique____real_main1148()
[  207.290135][  T276]
[  207.292171][  T276]
[204.327980] (gem_mmap_offset:2990) igt_core-INFO:   #2 ../tests/intel/gem_mmap_offset.c:1148 main()
[  207.292178][  T276]
[  207.294729][  T276]
[204.388638] (gem_mmap_offset:2990) igt_core-INFO:   #3 ../sysdeps/nptl/libc_start_call_main.h:74 __libc_start_call_main()
[  207.294745][  T276]
[  207.297285][  T276]
[204.388879] (gem_mmap_offset:2990) igt_core-INFO:   #4 ../csu/libc-start.c:128 __libc_start_main@@GLIBC_2.34()
[  207.297294][  T276]
[  207.298680][  T276]
[204.389268] (gem_mmap_offset:2990) igt_core-INFO:   #5 [_start+0x21]
[  207.298688][  T276]
[  207.299085][  T276] ****  END  ****


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261223/20261223100244.ef5dbc00-lkp@intel.com


--
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


