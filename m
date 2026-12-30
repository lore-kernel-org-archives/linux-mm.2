Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 836D3606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 20:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ei2ZTXIf
Received: by kanga.kvack.org (Postfix)
	id 25D126B05B6; Wed, 30 Dec 2026 15:07:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E5AC6B05B7; Wed, 30 Dec 2026 15:07:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 05F976B05B8; Wed, 30 Dec 2026 15:07:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BDA626B05B6
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:07:41 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id E78501A0A6F
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 20:07:40 +0000 (UTC)
X-FDA: 85601734680.14.84DA7B9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	by imf18.hostedemail.com (Postfix) with ESMTP id 1BFCB1C0003
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 20:07:37 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Ei2ZTXIf;
	spf=pass (imf18.hostedemail.com: domain of lkp@intel.com designates 192.198.163.18 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798661259;
	b=N8BDszt0G30+pOGD08t9qXwgj3DeBdTDBV44Zs9s7jMH8dAubAsD/kx4MJnPyzSxDawN38
	NIXh5lv8VBZApi683uHvNA4ZJejORZnWa2Vic63//VhMQ5ttiX/XnX/jojcA03S/FwZUVd
	ItTRQ3SJ5ushKJCKgh9bHaLJkHtann4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798661259;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d/161XTqwKfWYpZCor/S+8syE+Dr5X+VIflKoQuf7ug=;
	b=Oa83jXu9cC6Kj5ZFWfZm5ZYhoxLpNGkYDbZfGrbXKfJNaGgAQ7gvKBgVpW4fXd4VUXO6/0
	5Fi0zNPCuRM1I8PZB0cRy6pdDkYV7Xms7rIehq861V987d/bQiK78/df/IGcLUUZtnQjxn
	iHP2miSxrucl29M5ousxj/85gz74q8E=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Ei2ZTXIf;
	spf=pass (imf18.hostedemail.com: domain of lkp@intel.com designates 192.198.163.18 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798661259; x=1830197259;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=d/161XTqwKfWYpZCor/S+8syE+Dr5X+VIflKoQuf7ug=;
  b=Ei2ZTXIfUGx8tKTxrm5boL0g2RJ8fRuyLwO0T6KFPl+/F/vrV0zwmq13
   mBZfFKvrSm8cNf1GeUwW4rnIV9SZdMHHmRgGXTTY6a/tZ7xY2RA1cPrX8
   fRAE9vaEOvSxH7pgBaSHlaN4Nw2nVN4iK+cysDZ8C/7LHWebcFWspSoZa
   yJw5WrH5/mIHAf80fZhdoELKfXqBCAvpZsVsHJXP9IDYmguWNiUBlx6bx
   GpV20hllmHgiG9bzwrHaA3ARjk4MGu9PkVOm7RkUsq6Nv2XWNoyu3q4VB
   0+sTO65KWjjhFbw/ALwYlYGbrI/ImWVXYVCHK360ad0CaPfirJE5Gu3hw
   A==;
X-CSE-ConnectionGUID: MfAgvCGfS/ux21ZqzyJdkg==
X-CSE-MsgGUID: gG9HgP7NSWivUDJBZgdSDg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7587327"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7587327"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 12:02:32 -0800
X-CSE-ConnectionGUID: YUEygLXeT5K4JxyVyFJyGA==
X-CSE-MsgGUID: xp5cIcOlQPaAFW29WioRSw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21053542"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 30 Dec 2026 12:02:30 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xizsR-0000000002V-1dfb;
	Wed, 30 Dec 2026 20:02:27 +0000
Date: Wed, 30 Dec 2026 21:02:19 +0100
From: kernel test robot <lkp@intel.com>
To: Hui Zhu <hui.zhu@linux.dev>, David Hildenbrand <david@kernel.org>,
	Xu Xin <xu.xin@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Stefan Roesch <shr@devkernel.io>
Cc: oe-kbuild-all@lists.linux.dev,
	Linux Memory Management List <linux-mm@kvack.org>,
	Hui Zhu <zhuhui@kylinos.cn>
Subject: Re: [PATCH] mm/ksm: use u64 for CPU time accounting in
 scan_time_advisor()
Message-ID: <20261230205359.Ezu1ZvFA-lkp@intel.com>
References: <20261230085430.101682-1-hui.zhu@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230085430.101682-1-hui.zhu@linux.dev>
X-Stat-Signature: brfqa5yamn8hzmt57xhutj74ceyr47f5
X-Rspam-User:
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1BFCB1C0003
X-Rspamd-Server: rspam01
X-HE-Tag: 1798661257-916159
X-HE-Meta: U2FsdGVkX18Bw6KYOj/Dbt2ze6JJ0xd0xXEUVqae1eKahDcc6YQ5y51oKxO5sQVLLQdA421VgiWfn6M02AOhy7YPFdNpdV+cDSeJzzMzwmAFj7nX+vYAeSLGIeyeA370R9q7VB4OtYuKtc60CP/tKObJPwjYNr//vz+8BYZoyTbe5AV706W7ves+D67dojO64duQCbj/nHLeAPsEcXh9QUwgtG/0tHiGAueGTba5xZjC9ADIh8qxr4mhAnnO3eI5iehhK1TrjTXFNbjSN6CufglfV03HxF417tENI8EJmQK8M4RVNtJg0u+tUqh8IUE7EKsSD5E/pS3Cc6Qeb+aendUEEYtNRbh+3eQ0ZRyY0+ci/MY5qJt0WPk8Fkza37kSYRY83EwqKsKWeslIgXrlH3pc/9CDC1PfmFG3LuVOp4kVS/EJ2U13g76lRloV2wstXMyXhURUZB4wv1RX01VO7Z9lcHlK33k2R+yZIWjuCFeUuCzRU16uaAZ2ucallqh2dHE7pYGSfhpZ0BDe2SkYqtEuLQ65dLA2BNskh4f4pccsaCuK5dPB2Ji3AsN7ja6G+0xxocXqitLln6Cc0Dze5UsQmnygvhvgkeMmfgaFfW12XghP3sX/auvuuITTPRAhWV+3q+a/hZTFstZ9LB+MnDQNZ1QAZwSaS4Ur7atHLGcLva3BbuEYe3nTx3ybOcMik6ILpfsR5fRSZFlI5fre5N17SB8W7iD4EJX8+eXeYeBnRzC5E+taTB1K7XtB6gLbHJvpf84uCBZKfr1M1nIyGV7KFbOlbsLobkVxrbdYxO0J2hg3lknM1UUDi79trGEhbOpsT0XCVKhj3icff6BODJKmnKyjc6IDJMEo8S8GVStAqPKBR4qhxDQ0trRK96C08kD3LKaQUsl3TShIgvUmLFvmrS1iuO8t+inWguXZFcMsuB0W3CE6ZUnKgspqYuLxWgmYorBSq5gATq6+EV1
 8Z83WTEb
 ABVqvJfn6CgI9yYDqa5CTdOP7asxBExt8Er8XIB6sqYn4d2c1Ziqb3a1MOWFuPpv8lvu2op0b8sPXFxpYulf//RL9WjmLRynd9urBbQeDu3eNVMbAH5NlvyeCU6iE4L5dkuMRyOJ3VEaXiZr729PzL4IE5d5BhBzJVDcrBpkxwOQaRBv44zmJkZ38nTYlu6R5oxzKi8k3Ni4Gvp0WgCBoAM5bU4PObAqPjvWWyfRsDOi/yBF71sHKHirBDDTpVnpoD3yv9BPhe/+82YIOG/N7dzkEszFhM7lGBfTOC/LaGFhbhxehxUH7eX3bAbT/ckpegGLjkwJfcdHgzAZCh5PmHqI8ouQa31G0q0Fy8ponXBwH+YD7R+YXBRDj8ijCgwWNFy30Xl/CllY6VkgRb93J54C5hEQqCmu3WpCne9yVFpl2F3OWOek4eRf9CtbmWCAT8JqQUrKsWsNuOLkLigpBJvs1AYZpYQixMg/KhpGZp0oQeyqcfgOKvXfPeMVgxv4MOutO1WzEk1Qv0StLRWiQ7R6uwDq82/ytNdEKYGieSVvU/13cC8RrF5WUXYsEEDsrg5X3sRi7DcN14WlHCjUCkyw1Rg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hui,

kernel test robot noticed the following build errors:

[auto build test ERROR on akpm-mm/mm-everything]

url:    https://github.com/intel-lab-lkp/linux/commits/Hui-Zhu/mm-ksm-use-u64-for-CPU-time-accounting-in-scan_time_advisor/20261230-165430
base:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-everything
patch link:    https://lore.kernel.org/r/20261230085430.101682-1-hui.zhu%40linux.dev
patch subject: [PATCH] mm/ksm: use u64 for CPU time accounting in scan_time_advisor()
config: i386-randconfig-2105-20261230 (https://download.01.org/0day-ci/archive/20261230/20261230205359.Ezu1ZvFA-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261230/20261230205359.Ezu1ZvFA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230205359.Ezu1ZvFA-lkp@intel.com/

All errors (new ones prefixed by >>):

   ld: mm/ksm.o: in function `scan_time_advisor':
   mm/ksm.c:430:(.text+0x2a90): undefined reference to `__udivdi3'
>> ld: mm/ksm.c:432:(.text+0x2ac2): undefined reference to `__udivdi3'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

