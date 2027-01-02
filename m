Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 54AA5606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 03:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JNajDoVg
Received: by kanga.kvack.org (Postfix)
	id 290506B00EF; Fri,  1 Jan 2027 22:23:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 240ED6B05B1; Fri,  1 Jan 2027 22:23:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 130516B05B2; Fri,  1 Jan 2027 22:23:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D44786B00EF
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 22:23:12 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 43030A8C0D
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 03:23:12 +0000 (UTC)
X-FDA: 85610089824.04.AF7DE93
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	by imf24.hostedemail.com (Postfix) with ESMTP id 3C8C2180006
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 03:23:09 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=JNajDoVg;
	spf=pass (imf24.hostedemail.com: domain of lkp@intel.com designates 198.175.65.20 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798860190;
	b=RbAbJXWeblIgsxltSQsXLphi63Ru3pg/rasDmG8UYJGSQX3gEJvlF7ZiemYLaQHKcvRA4q
	rdJbnMYPRzC37ozCFVs7oWoa4QcJDETCppsYwK+4Bz2ncGesfKHzzHwDcRCaFVWrytX262
	PCRMac8bGgGrHRLZR8BaTLyUKH812k0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798860190;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IC09q0bmlbbwdT0eMPLTWXqkD3QQBNJZWn7bG76JqDM=;
	b=v2pQ3qvP2zeTJpGoAsgEiWkVX3kx7t7iYT/eRx57osFnAgImeeZeI5ejQOjYdpi2iIqYHT
	8JgCsrYa/6Txb3Y7cZ5PPlviGpybef8BczltQUp2tX6Gx/kiiu6+FX8WsvJI1XiYfH69Vl
	kAdZiOYGFiv2NPC6y9qrQ+Vr/LHo9c4=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=JNajDoVg;
	spf=pass (imf24.hostedemail.com: domain of lkp@intel.com designates 198.175.65.20 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798860190; x=1830396190;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=IC09q0bmlbbwdT0eMPLTWXqkD3QQBNJZWn7bG76JqDM=;
  b=JNajDoVgtQOo3G2RxfjisHBkI4++8AwZNq9NU4hyooUJkzaipQKpSAj8
   TIt037SxPGXWnnLCDYchYtLObkAFAl5KW8C012IFmxqCT+KNtSAu8s6pX
   fx9pUaUDe+hfYIpjpxtdRrcdeQv1rqIoVv/FEOZKiOhbYdbtiKdAGPwqC
   0OxSMdD2mtULjqwvDerqAUW2+BXBJLTxKooU0LmwXBzGanvIWlmKVAR8O
   4knblpI5uNr+C7Ru5/MbQaWT+g066Ll3jjwnE+on40ik+ZknWIjwEzF7a
   qbf35oDgfnZBy/J3u4psrdMtFlkuHDbFvikVpKAjy+abXF2JG6/BwwYna
   A==;
X-CSE-ConnectionGUID: jnt5wC2YRiWjuSIBKkl8zQ==
X-CSE-MsgGUID: U0Fq5J5PTP6b/dCRZGSIuw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7738398"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7738398"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 19:23:08 -0800
X-CSE-ConnectionGUID: /4UMTlLhSHqO9mh3MP6/6Q==
X-CSE-MsgGUID: Q1d/j+SKTf+73hxohTK7Sg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="19028131"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 01 Jan 2027 19:23:02 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjphr-00000000183-21E6;
	Sat, 02 Jan 2027 03:22:59 +0000
Date: Sat, 2 Jan 2027 04:22:43 +0100
From: kernel test robot <lkp@intel.com>
To: Hongyu Xie <xiehongyu1@kylinos.cn>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>, Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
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
Subject: Re: [PATCH v4 6/7] watchdog: add cross-CPU idle diagnostics and
 nohz_full heartbeat monitor
Message-ID: <20270102041214.5k9PbMXI-lkp@intel.com>
References: <20261229063607.31193-7-xiehongyu1@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229063607.31193-7-xiehongyu1@kylinos.cn>
X-Stat-Signature: zjr6k5yippdiotfya7r4499w1iaiozuy
X-Rspam-User:
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3C8C2180006
X-Rspamd-Server: rspam01
X-HE-Tag: 1798860189-569346
X-HE-Meta: U2FsdGVkX19FJkDCPQAwPpYOwbWOBp05HunO+d5e0Be4gCPQmjhRWe/3JV4W6jAs4htePl4bSBrBhi1pslA7iUqYH12BMmen4OdAklqn2RZDbSDNCijE9suJD1FT72d8A4UxDAAT2WzHwPiXDXBitQjSCBnTWTZ4TggBVfXotEIkU5Gh9BaJZZuskY/peLPkqxCZR/bskJxp9YIvtk4bapgZVVOxZ7e943ELUfaPbUuHBsiLlRvNuD9P0yGj4flo4Ab24j8jY424DCr2HOcPKyODQ4zWqPktmaGnpvgtDDP9LB0K5euS7XLj6K7H7lg0ymu+d6uOBMpORb2quKOQTja1ZTTryJQE4vey6GraQNh8YzfBRpass6iqrfryR6Pe3zbiE1eoo/rTxkZnkT6bZcD6o3NzT5lmeA4wzZBT+9zHbuiFmcpniCHV72gB1D87eAByRYJTm+Iiknl6Nk6O2/YnbCUsfge8y33bTMpyneSpr5EKh5tP1NJ46NsaWhYXvVoLwPG28t6gq1Rui+7oPwGfhBccSZQkwNOBW/Fq6ZsVkNxXVTbaNEBu8ykfklGzln0gThYTiwcLf4PtoPgUs9jkWop4ibWeJ+kR9I90jShmc5PPwH21Rf4xGtWI2b8POC24aoiy4KRrlp1u+p4TFSG5Qu1ii89lHjpdgOfJH+HbiKAEVod4xejwGjODT6yF7MjRhovCwM5FkugbxU4Jyjzedr45JN3Kgj2akmrppUTh3WjvGDGJ6x//bTSd8uZl3eThjq/1if78UuoA+eyQ8jux4Av85Sfj1T6AN3wxmUMYfRSuUWBDsCslrMRnu8uzStzS7hl1vQnrFQlRU6ieX8EcAyrN0mnTAPwppQoc6/iU5F63xTa8Z+LugevOBgP/WjxkSvQT1qMBU0ZM22dOWRUZycoOmofxXraH6M+wv30TlrgDbpdtJhcC/5IOsVkoBoy7Fd5P3ckjHjF3c7r
 OM12TOl3
 TE5Z8gKNxRXuA5JOSdkmtiRjzPhJTf0RbdLtx2IJLyQ6cB8oBjXmpQKq9JuQXD9ciXIU4dzYuMOTXROVWzzKoRb8LS4zrMYPFDQlQhDH7ed7JZhwvspMLdMxziBv3Rt1VewxELtfl9BRZDiNyGjVRxw6B7d0wskU4EgvVoY8z0U1n0L9EHIdMtJAumAG/iCQ1VKlr5HjU6uU1xxVnSGHvnQWr1qoyYDpYJPREvr++WdBF0GYLanJQCskcYeSjCKqQ2tcur6fDod2Y2kj2+rubQgdxY5NG5Adtjd8fsY3SLzLSdtcPqmqiIyfMezHtwdL6tsp2EQ54EdxpN9Cki7pvBGbLXflq6yr6kDXKEcknlrVBpTbQqZnjkJ2MfM3fk5ibfNsUGatOz5WKVuv0f1dvf6xxmcWVN7Sy0tiu2ru+B8lijpKz6M/bkAYXBIcPoHTZe69kt6vXShWoeo8QYcGoMOk+fue1I0AjjX6UXVZzjNgMefJyVTF46s1vV7ZRAkW1R1xJXMsokiar5KCWCPYJL6G1pa+PC+NDtkQWt1110G0duZ2NXjHEt3Gzgw+KvKYYPTRW+XnTumLBy5NCnNQJbFtIOwaBjr/MMeVH38neigYMBeiqUvIZ3qxWrB5e20XiHKWOl35w+5PHJbHBIeuDoCayFlqejjXVxsf3BP3uCAx7CWk=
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
[also build test WARNING on next-20261229]
[cannot apply to groeck-staging/hwmon groeck-staging/hwmon-next groeck-staging/watchdog groeck-staging/watchdog-next arm64/for-next/core v7.4]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Hongyu-Xie/watchdog-add-touch-budget-limit-to-detect-touch_nmi_watchdog-livelocks/20261229-143601
base:   linus/master
patch link:    https://lore.kernel.org/r/20261229063607.31193-7-xiehongyu1%40kylinos.cn
patch subject: [PATCH v4 6/7] watchdog: add cross-CPU idle diagnostics and nohz_full heartbeat monitor
config: powerpc-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20270102/20270102041214.5k9PbMXI-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102041214.5k9PbMXI-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> kernel/watchdog.c:562:1-20: watchdog_nohz_arm_mon_locked() asserts &watchdog_nohz_mask_lock is held but lacks __must_hold(&watchdog_nohz_mask_lock) or __must_hold_shared(&watchdog_nohz_mask_lock)

vim +562 kernel/watchdog.c

   559	
   560	static void watchdog_nohz_arm_mon_locked(void)
   561	{
 > 562		lockdep_assert_held(&watchdog_nohz_mask_lock);
   563	
   564		if (watchdog_nohz_mon_armed)
   565			return;
   566	
   567		/*
   568		 * Queue onto the unbound system_dfl_long_wq so monitoring respects
   569		 * HK_TYPE_DOMAIN (isolcpus=domain and dynamic cpuset isolation) and
   570		 * cannot be starved if a monitored CPU stops preempting kworkers.
   571		 * The work item re-arms the unpinned global timer via mod_timer()
   572		 * from a housekeeping CPU.
   573		 */
   574		watchdog_nohz_mon_armed = true;
   575		queue_work(system_dfl_long_wq, &watchdog_nohz_mon_work);
   576	}
   577	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

