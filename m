Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4EFF0606A321
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 05:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BlY+zjKB
Received: by kanga.kvack.org (Postfix)
	id 38CFA6B05B2; Sun,  6 Dec 2026 00:27:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 33DB96B05B3; Sun,  6 Dec 2026 00:27:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 22C336B05B4; Sun,  6 Dec 2026 00:27:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E676E6B05B2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 00:27:17 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 73EB31C4178
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:27:17 +0000 (UTC)
X-FDA: 85512424914.14.C38502C
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	by imf26.hostedemail.com (Postfix) with ESMTP id A09E7140003
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:27:14 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=BlY+zjKB;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf26.hostedemail.com: domain of lkp@intel.com designates 198.175.65.21 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796534835;
	b=z7sCvIPcpiGiM2Fd8uA1EvQxhi6Kea4jDX6IXDU/Xzk0NhDHNCtUSIYEjvNR5jtQ0ejo/Z
	cWptan58qacIJVAAqspyxao5ApRJ4iE9PAp2DTJ78Yt047JdtRYW365HDDjU5fqJjC9RP3
	FEGpBmpb7MGRMCDHwCbxZkTCb708tlQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796534835;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HQjeQczrv3AjHCN6OO96W6UgZghvkK5Q29hNSv2VpHw=;
	b=jttIe9LDWJVTOxin0Dp30TuojwoTbKJTs8GI+BvYZZIAzkQmbu4yn/01B2p1mWUbZ4eDqN
	giVT2OF8gIKLWNwkETZYBcET8r0UZJP77h/0DEjziLSFKyWGDbDX6RLVrwgZcyzxBMeVkt
	lmpZ+N4/O+6XGl0JjuHaFauoPncZBM0=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=BlY+zjKB;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf26.hostedemail.com: domain of lkp@intel.com designates 198.175.65.21 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796534835; x=1828070835;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=HQjeQczrv3AjHCN6OO96W6UgZghvkK5Q29hNSv2VpHw=;
  b=BlY+zjKBM2sNBPbFnRm8hX+vyBo4XJzbnigq26pJWttWSUOOYQXkuTK5
   iUfWMKXAQdCRGq5brfMJhSIgOoFeYM04EVO7WjxbIhvE+kgknDS8Datrn
   pQxFPf4Eq3ReWcaXfyjp/DKMKuxHEPT8RGwIWwTVEMOktpESNkK7/nESi
   no17RllrOhM9sCS7q5CFu3Vjiz8vg4w5sHEu6xU9B96HQejbxCNjTwcN6
   rV9FXzEwb6tGi3q03qahFwuWlIXWZlJnih7yQd7LUBCfL7kdg+n8oAAo7
   sT6X9H0Lt3AoZfRYA7cowN/m17nBXKyjJytkXbGdpZETD3yWVzqznFiQp
   w==;
X-CSE-ConnectionGUID: VnNONpZFRE6sCsoei+pB4w==
X-CSE-MsgGUID: CX1lKvM8Qair60S5lyWNdQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5570927"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5570927"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 21:27:14 -0800
X-CSE-ConnectionGUID: srbkOQ1bQbO5tyvB0OU56w==
X-CSE-MsgGUID: QEu1WW5mRmCraTGDHxxQKg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14430689"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 21:27:08 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xa4m9-00000001nSH-1FVH;
	Sun, 06 Dec 2026 05:27:05 +0000
Date: Sun, 6 Dec 2026 13:26:27 +0800
From: kernel test robot <lkp@intel.com>
To: =?iso-8859-1?Q?Andr=E9?= Almeida <andrealmeid@igalia.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, willy@infradead.org,
	mathieu.desnoyers@efficios.com,
	David Laight <david.laight.linux@gmail.com>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	akpm@linux-foundation.org, Yafang Shao <laoar.shao@gmail.com>,
	andrii.nakryiko@gmail.com, arnaldo.melo@gmail.com,
	Petr Mladek <pmladek@suse.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	LKML <linux-kernel@vger.kernel.org>, kernel-dev@igalia.com,
	linux-mm@kvack.org, linux-api@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	=?iso-8859-1?Q?Andr=E9?= Almeida <andrealmeid@igalia.com>
Subject: Re: [PATCH v9 6/7] prctl: Add support for long user thread names
Message-ID: <20261206132123.M3PJzQtF-lkp@intel.com>
References: <20261205-tonyk-long_name-v9-6-98244983d8b3@igalia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261205-tonyk-long_name-v9-6-98244983d8b3@igalia.com>
X-Rspamd-Queue-Id: A09E7140003
X-Stat-Signature: fe758eq8exmmscfqtx6aum3scudta96o
X-Rspam-User:
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796534834-152940
X-HE-Meta: U2FsdGVkX191o09643Hl0gbfsJt7g6sVOQXsORmwkctNj6ghfTURQKApc0R2Q3ATnjNVK3FPVwXYQp3R99qV4k6xaU3kkklTlMRLxHSTR3X04gm8Rsjhplh36P6n2TuJN/dV9fzUWuS9/qfl22sdxnshgu2nPF0hil8QUSdEeAcGcqk+4EwaVfYCDMFjB3FeCaTqecGpmFrt9a9veU1bOsh/gehKpusYJ3Xqh1Vj+YsyXQLLqygzxMDFla5UHV6TuHioEzon6t//ureFoCY5Np3IKoc2y+EC5osdfjhUORdmr0fI4pt4LuXT51ljoSY/DGvk07Nn+VQBPZWvKf9ID9t+0sNKvs+dO7vpakAIWl8ZJA+KCIhNjrs78uEC6eYBJw5bOvxmgPRFyCwFn4wD/HYkUe1VTWt2zltFViVKhsIwOw9Ef08JvOsdU7g4VpWsyZHmj7UXUB9WoW5JeSF92kJgk5aZSj09MKK3mSuljGznKS+kVChCvtTkW76urRN23RSXOj9Sagoa3g1+ge8NzNNi0jWWBQc0D7RvlmiFVgD7TP7gilbpa3Tg8MZsoprXYc8InFqgi1CX+3NDZyD0GAkv8rRMK433kNmiROPWnIqLSLr2pK3vqNjjqlYMbfdCOgqK9pwYOHLxSjigPt0ZajinOWTux2St746tyRIpED2hSl0Xlma8vIQWSOefhRFnrP043R1P//D1WDZSFSjAUHuKJNEeR1SGA/LL73dNQRFDsGkmxEJqGdEocRXMhoO0c4CL2WgSLICemla51pbvo4FwST+LumjzLoA2h9LQxUzyyTEqyI0/TeVgZV3SeoPzxHfqAOaInoZuZdjuSMcXKGcIczUBippBcrpspD7060skuVhlXhXbx9dbE2wMAgBP0wDvFifBx/b2C160dVRI4E59jwZBAxzNGtuls0pQYjC3fIWV1W0lxeFCGaNTTo2Re9l+Kd1nSNEY67lwi82
 /Kxt6YC+
 xzhCwLploIknBoZQvgbspPex1X4yeWKkDTXUEmsZtkfh5y4H9Ia61cFGgBYa6UO+jEFUVci2G+srzC9Wr54qU+iJ83TWgqBryazbJsnDtmJf+8CbkxbrBxbEJSEf992H4nrlr7SbChIVJgrxcN/gjbKVhNXpL1vfVwWnlx58wC0nLMrl54BiybrJyvlrNPM0qKB3so6/4gy0smIK+wfnK0nhm/tFt8sCLElXMWagJCsmvXulg78S5QvvWy8ciyay244Gm9wo5mYMXt3Z3drc7TtGj/lTRIKwDN16Lk1Sg6KHcHjTA5YawIC7lZcWaOg0Tf4xgzY0NpDGHbmgr0odTA+WpjmEBE9XD038HHvAsKREOi+Te8lPHKquQUBqeJ9M+F+XjHs8DE1I+uQcxnYztyblHy43bkCQu6c1BlYECzBt+vadZTpwrqu4k+L5JWFvgN5DmqPaOtj2o2JtBOuU2ky0Gbl/qZyLEPqME8ZUECoP1pDcdBwBVq11vjYRx3N2URDiIrC6GW0YJVhOcl/fw6LFItEQBawHVEU6ZUkeRi1Gmom8omHjGKJwRLfCwPzL3EoZarHRn4qFCy1pXllhJPzudV3ZO/8BqxfOx+1J1r9MvcQ/BZEVvJSkDyvXFbXvr2nmhh1uk/wFBs8d9D3vLAPFou5d6PeAtQMIaTCDB0iUJqag3dqwqo6rU3gKIO3VCCMlpgwn1dATvb5s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi André,

kernel test robot noticed the following build errors:

[auto build test ERROR on 1f9c740f15dae336d5dea23faf51e451e7e9f55b]

url:    https://github.com/intel-lab-lkp/linux/commits/Andr-Almeida/treewide-Get-rid-of-get_task_comm/20261205-223915
base:   1f9c740f15dae336d5dea23faf51e451e7e9f55b
patch link:    https://lore.kernel.org/r/20261205-tonyk-long_name-v9-6-98244983d8b3%40igalia.com
patch subject: [PATCH v9 6/7] prctl: Add support for long user thread names
config: arm64-randconfig-1000-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206132123.M3PJzQtF-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6848dd71890aaccc282832edd53a6091230d6bb3)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206132123.M3PJzQtF-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261206132123.M3PJzQtF-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/arm64/kernel/asm-offsets.c:11:
   In file included from include/linux/arm_sdei.h:8:
   In file included from include/acpi/ghes.h:5:
   In file included from include/acpi/apei.h:9:
   In file included from include/linux/acpi.h:14:
   In file included from include/linux/resource_ext.h:11:
   In file included from include/linux/slab.h:17:
   In file included from include/linux/gfp.h:7:
   In file included from include/linux/mmzone.h:22:
   In file included from include/linux/mm_types.h:11:
   In file included from include/linux/rbtree.h:24:
   In file included from include/linux/rcupdate.h:27:
>> include/linux/sched.h:326:2: error: expected identifier
     326 |         TASK_COMM_EXT_LEN = 64,
         |         ^
   include/uapi/linux/prctl.h:62:27: note: expanded from macro 'TASK_COMM_EXT_LEN'
      62 | #define TASK_COMM_EXT_LEN 64
         |                           ^
   In file included from arch/arm64/kernel/asm-offsets.c:11:
   In file included from include/linux/arm_sdei.h:8:
   In file included from include/acpi/ghes.h:5:
   In file included from include/acpi/apei.h:9:
   In file included from include/linux/acpi.h:15:
   In file included from include/linux/device.h:32:
   In file included from include/linux/device/driver.h:21:
   In file included from include/linux/module.h:20:
   In file included from include/linux/elf.h:6:
   In file included from arch/arm64/include/asm/elf.h:133:
   In file included from include/linux/fs.h:5:
   In file included from include/linux/fs/super.h:5:
   In file included from include/linux/fs/super_types.h:13:
   In file included from include/linux/percpu-rwsem.h:7:
   In file included from include/linux/rcuwait.h:6:
   In file included from include/linux/sched/signal.h:7:
   include/linux/signal.h:98:11: warning: array index 3 is past the end of the array (that has type 'unsigned long[1]') [-Warray-bounds]
      98 |                 return (set->sig[3] | set->sig[2] |
         |                         ^        ~
   include/uapi/asm-generic/signal.h:62:2: note: array 'sig' declared here
      62 |         unsigned long sig[_NSIG_WORDS];
         |         ^
   In file included from arch/arm64/kernel/asm-offsets.c:11:
   In file included from include/linux/arm_sdei.h:8:
   In file included from include/acpi/ghes.h:5:
   In file included from include/acpi/apei.h:9:
   In file included from include/linux/acpi.h:15:
   In file included from include/linux/device.h:32:
   In file included from include/linux/device/driver.h:21:
   In file included from include/linux/module.h:20:
   In file included from include/linux/elf.h:6:
   In file included from arch/arm64/include/asm/elf.h:133:
   In file included from include/linux/fs.h:5:
   In file included from include/linux/fs/super.h:5:
   In file included from include/linux/fs/super_types.h:13:
   In file included from include/linux/percpu-rwsem.h:7:
   In file included from include/linux/rcuwait.h:6:
   In file included from include/linux/sched/signal.h:7:
   include/linux/signal.h:98:25: warning: array index 2 is past the end of the array (that has type 'unsigned long[1]') [-Warray-bounds]
      98 |                 return (set->sig[3] | set->sig[2] |
         |                                       ^        ~
   include/uapi/asm-generic/signal.h:62:2: note: array 'sig' declared here
      62 |         unsigned long sig[_NSIG_WORDS];
         |         ^
   In file included from arch/arm64/kernel/asm-offsets.c:11:
   In file included from include/linux/arm_sdei.h:8:
   In file included from include/acpi/ghes.h:5:
   In file included from include/acpi/apei.h:9:
   In file included from include/linux/acpi.h:15:
   In file included from include/linux/device.h:32:
   In file included from include/linux/device/driver.h:21:
   In file included from include/linux/module.h:20:
   In file included from include/linux/elf.h:6:
   In file included from arch/arm64/include/asm/elf.h:133:
   In file included from include/linux/fs.h:5:
   In file included from include/linux/fs/super.h:5:
   In file included from include/linux/fs/super_types.h:13:
   In file included from include/linux/percpu-rwsem.h:7:
   In file included from include/linux/rcuwait.h:6:
   In file included from include/linux/sched/signal.h:7:
   include/linux/signal.h:99:4: warning: array index 1 is past the end of the array (that has type 'unsigned long[1]') [-Warray-bounds]
      99 |                         set->sig[1] | set->sig[0]) == 0;
         |                         ^        ~
   include/uapi/asm-generic/signal.h:62:2: note: array 'sig' declared here
      62 |         unsigned long sig[_NSIG_WORDS];
         |         ^
   In file included from arch/arm64/kernel/asm-offsets.c:11:
   In file included from include/linux/arm_sdei.h:8:
   In file included from include/acpi/ghes.h:5:
   In file included from include/acpi/apei.h:9:
   In file included from include/linux/acpi.h:15:
   In file included from include/linux/device.h:32:
   In file included from include/linux/device/driver.h:21:
   In file included from include/linux/module.h:20:
   In file included from include/linux/elf.h:6:
   In file included from arch/arm64/include/asm/elf.h:133:
   In file included from include/linux/fs.h:5:
   In file included from include/linux/fs/super.h:5:
   In file included from include/linux/fs/super_types.h:13:
   In file included from include/linux/percpu-rwsem.h:7:
   In file included from include/linux/rcuwait.h:6:
   In file included from include/linux/sched/signal.h:7:
   include/linux/signal.h:101:11: warning: array index 1 is past the end of the array (that has type 'unsigned long[1]') [-Warray-bounds]
     101 |                 return (set->sig[1] | set->sig[0]) == 0;
         |                         ^        ~
   include/uapi/asm-generic/signal.h:62:2: note: array 'sig' declared here
      62 |         unsigned long sig[_NSIG_WORDS];
         |         ^
   In file included from arch/arm64/kernel/asm-offsets.c:11:
   In file included from include/linux/arm_sdei.h:8:
   In file included from include/acpi/ghes.h:5:
   In file included from include/acpi/apei.h:9:
   In file included from include/linux/acpi.h:15:
   In file included from include/linux/device.h:32:
   In file included from include/linux/device/driver.h:21:


vim +326 include/linux/sched.h

d6c23bb3a2ad2f Peter Zijlstra 2021-06-11  319  
3087c61ed2c485 Yafang Shao    2022-01-19  320  /*
3087c61ed2c485 Yafang Shao    2022-01-19  321   * Define the task command name length as enum, then it can be visible to
3087c61ed2c485 Yafang Shao    2022-01-19  322   * BPF programs.
3087c61ed2c485 Yafang Shao    2022-01-19  323   */
3087c61ed2c485 Yafang Shao    2022-01-19  324  enum {
3087c61ed2c485 Yafang Shao    2022-01-19  325  	TASK_COMM_LEN = 16,
bd37df8d916310 André Almeida  2026-12-05 @326  	TASK_COMM_EXT_LEN = 64,
3087c61ed2c485 Yafang Shao    2022-01-19  327  };
^1da177e4c3f41 Linus Torvalds 2005-04-16  328  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

