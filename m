Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F0739606A683
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 15:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A9ZvadDY
Received: by kanga.kvack.org (Postfix)
	id 0DB516B00EF; Mon, 28 Dec 2026 10:25:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 08BAA6B05B0; Mon, 28 Dec 2026 10:25:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EBBFF6B05B2; Mon, 28 Dec 2026 10:25:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id BC3FC6B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 10:25:35 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3C5C5A0689
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 15:25:35 +0000 (UTC)
X-FDA: 85593766230.10.B599EF5
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	by imf21.hostedemail.com (Postfix) with ESMTP id 1315B1C0013
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 15:25:31 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=A9ZvadDY;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf21.hostedemail.com: domain of lkp@intel.com designates 198.175.65.21 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798471533;
	b=xOx9Zut/Q+iWExjcchQhkvoIlgslkxzVyIZTrWEYO4DdjYIHTJ4S42rYEBpvBFwRCbLKxh
	NjD9We15/s6dQxJ3FvaSisoOk2yiHx2CtVOJdV7eMnSTITGMxkYEXIoX2Po9TPTlZp/Otv
	/3Ylq9V8j65L5PtCezXs/ctgtq/Y0dE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798471533;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cx3DAKyUTxST5iOeIXsUk7es7yDzx8Yo4bNJwDZIqe8=;
	b=ZhAjuS95VegnR6Y6dqahbd3rTu0hwTex43NlYQt+uOwdPBGT89rKIL4ntNo5uO7lN/cZvz
	696Udo4YP7SurjZDMzFF3HctAMQ18O2AnKK6vskRITBJabjEeI3ihfNsinqsKm8G8u2nQe
	4pG9CnpcU2+ZZp7n5AXWXIwSogfdoD0=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=A9ZvadDY;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf21.hostedemail.com: domain of lkp@intel.com designates 198.175.65.21 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798471532; x=1830007532;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=cx3DAKyUTxST5iOeIXsUk7es7yDzx8Yo4bNJwDZIqe8=;
  b=A9ZvadDY3Td8ALbl1rVRXqhV6eg/ab9ymEapjipNqkar82KvC1aKOISk
   1EEfSYkHWby3VUP/a84g8gRUzNLA+UyF93mBI+6PM8tD6d+kQmq/7nvgY
   2fgjxTPevR25HeKOyHsUwXGeRPkVfrgV6u3UaW5OYzC2gGue9tNACFxYK
   5bNNITp9dSBmCfwd3fJ0hFWmXiGOHL9A3N5upDe2MiYqfbvKaLlIoWWLl
   +q7Lph8Ii2OR41XS4PnrJ0s1SzhkbzcVQ3OvUQX5zM7ZLjiMzC3X6dPu+
   f9RlbekN19FzkrK638z7arZNBm7Wl9HWDThxX8v45G0dYxJbIh/J1AqxZ
   w==;
X-CSE-ConnectionGUID: I08BWBgoS/mlJzzbPfNRUA==
X-CSE-MsgGUID: 7ayVjXwSTCKeJUlRyrh6+g==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7546608"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7546608"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 07:25:31 -0800
X-CSE-ConnectionGUID: uRpkOcHqT1yovAbVOquLfg==
X-CSE-MsgGUID: AYHUdhCQR02HoJBoUcoVuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="22206351"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 28 Dec 2026 07:25:25 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiCbC-000000003l5-2yFD;
	Mon, 28 Dec 2026 15:25:22 +0000
Date: Mon, 28 Dec 2026 16:25:04 +0100
From: kernel test robot <lkp@intel.com>
To: Hongyu Xie <xiehongyu1@kylinos.cn>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>, Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: oe-kbuild-all@lists.linux.dev,
	Linux Memory Management List <linux-mm@kvack.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>, Juergen Gross <jgross@suse.com>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev,
	virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH 6/7] watchdog: add cross-CPU idle diagnostics and
 nohz_full heartbeat monitor
Message-ID: <20261228162355.WOG1AQKF-lkp@intel.com>
References: <20261228055646.13626-7-xiehongyu1@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228055646.13626-7-xiehongyu1@kylinos.cn>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 99ouo6zfncdxgx5juyyd84km9fzkgxg5
X-Rspamd-Queue-Id: 1315B1C0013
X-HE-Tag: 1798471531-707362
X-HE-Meta: U2FsdGVkX19G/jOqJznIkdDNZeazuyW67AyuRpvOcmOgWnvAyb06ehoRsyoGnDzjxCwMQvwdWX5nqw7hlS1ybFIGyQyGcJSwHJRQuKWzuEGZL7VQ58EcuTRA3xyv2bkUGxmG6GZkAR9dMTB2ctJw+2eamJAkh/wmqdDnUWSONPxKyvnqeJnyqI9mEzIWZXkPkoIXKGDYfB84BvFb8NUtIEYZhyUMh9xsiqSs146dD5c5HFz3vSg9q3f9OdwQXuOqg20B5V+Ozzx/iXXVaGRjdXXGvWQrLSLg51A2sfCVmPC33WJcyG/LgVkrwh83E0dnyZ+XO1N+TAusCgxaV/u4LznlY1BCk2M10nKj5R/fMkZZBqeVAXjO34F3b9zcB3ykz+yExsaOSjctPBZUUkEOIJqVnb3LPPvgz4yfvGKeXU7Hux2yfb5kAxmXA7T06iK40g/+vEXy8RUHGszG2GirdxA9OP1FCCCkUlcRFYUwmpzfd7bO9fVfS4u7c+BMginxmAG2ZsUrGSA5eB3oVl4igDswc8XN2v+k+wrTB/LyEnzTPZ8mGckdod3ZxvlyKHknW9N2+3kDrNtXNmGEPiRixLfn67/olbu+NAnYMeRygESMUKp+6NvApgTZI3d4lDbMPtLvRbuYCBhybOfpCa/KtfGwg8yOFkhg6xtOFVK5nPpbX4NcphYZmUWkl+xJc3LTrbsn0T4vJJk6Crokne4abe2sjJFZ3C86upP9WZhkVc5E7oYvlXrcBBZQ7X0MCgUdwfsgtkxzikXmNnHbRP7An6YWz3TRfzgJdlT7/V1uG3oqpyjBG99cn4NjLmSTcC6hxChECPtxVDgadN2KxSr8Fdl5DyZFqqFUw1pMm5Sak5tU3etkf+nFwYzNqHvoVpYNjWQ6bI/owoOlhZQ1woN5ShLSWiYJR1uFKElpV+5fMTLlSxYBKSL+VWJOFua6ynS5GfNY2oxaduo1U0GHZ4x
 KZdbkt0X
 fkTKsC9vp6ftub5np1TwDBOYeLWuwSzmKrCBrZMAM2dFdGixVyTP0OEL4CKkWAy+6Mp6lBrPAmu7ZE7oQQxA4DTiFbq4LGaDuDZLMbyk2wg0G+34rItfB2SaBaNJ2TqqEv+Dx9siao3fe685TWkyqJQsc/MwMbVPONZQDoYKiCML9tU/nPd+UkqK9Y7kSYewTKwsQKivMGqmL14lKwdLBVGrDEJ3LRKTqPCOLpkIqGP975ZORJbBBw+alIbpOYwooR7RGvT2tZer32hMZOXrA7eIRRA/WacIjYm5csOdhmPhKo+LQ9u8ZXKaMqvFUAI5z09g+ldvP9XxZtWrt+d3fgKGOp3kV/5BLOxKPPOIFCdIX74LpJlBc9CNQYKpHXxmbmuz9B2tg8Gu/vJj9Z4jGHbHUnDBqhORF0B8dPbP2rTjUBpEVK7i2o84ds9YSW0B8jV+Us4ZA1gL7Atu4VLmuQVdu1uMpRJ+RB9iMx87lVRuOaxsV3PiMaZCQPK7ehuryVMJi++GzMX0tcxtlqInFcqoEUuurnxdRZK3uwJa0+xvHTDldGH+jFe3GSak+SRApkmA3KRl0q2kf8FKvkaeAHfA21omtZ2jWN5F0T4USxwT8DzY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hongyu,

kernel test robot noticed the following build warnings:

[auto build test WARNING on linus/master]
[also build test WARNING on next-20261221]
[cannot apply to groeck-staging/hwmon groeck-staging/hwmon-next groeck-staging/watchdog groeck-staging/watchdog-next arm64/for-next/core v7.4]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Hongyu-Xie/watchdog-add-touch-budget-limit-to-detect-touch_nmi_watchdog-livelocks/20261228-135640
base:   linus/master
patch link:    https://lore.kernel.org/r/20261228055646.13626-7-xiehongyu1%40kylinos.cn
patch subject: [PATCH 6/7] watchdog: add cross-CPU idle diagnostics and nohz_full heartbeat monitor
config: i386-randconfig-2002-20261228 (https://download.01.org/0day-ci/archive/20261228/20261228162355.WOG1AQKF-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261228/20261228162355.WOG1AQKF-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261228162355.WOG1AQKF-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> kernel/watchdog.c:509:22: warning: 'watchdog_nohz_heartbeat_read_beats' defined but not used [-Wunused-function]
     509 | VISIBLE_IF_KUNIT u64 watchdog_nohz_heartbeat_read_beats(unsigned int cpu)
         |                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>> kernel/watchdog.c:501:23: warning: 'watchdog_nohz_heartbeat_is_registered' defined but not used [-Wunused-function]
     501 | VISIBLE_IF_KUNIT bool watchdog_nohz_heartbeat_is_registered(unsigned int cpu)
         |                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~


vim +/watchdog_nohz_heartbeat_read_beats +509 kernel/watchdog.c

   500	
 > 501	VISIBLE_IF_KUNIT bool watchdog_nohz_heartbeat_is_registered(unsigned int cpu)
   502	{
   503		if (cpu >= nr_cpu_ids)
   504			return false;
   505		return READ_ONCE(per_cpu_ptr(&watchdog_nohz_hb_mons, cpu)->registered);
   506	}
   507	EXPORT_SYMBOL_IF_KUNIT(watchdog_nohz_heartbeat_is_registered);
   508	
 > 509	VISIBLE_IF_KUNIT u64 watchdog_nohz_heartbeat_read_beats(unsigned int cpu)
   510	{
   511		if (cpu >= nr_cpu_ids)
   512			return 0;
   513		return atomic64_read(&per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu)->beats);
   514	}
   515	EXPORT_SYMBOL_IF_KUNIT(watchdog_nohz_heartbeat_read_beats);
   516	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

