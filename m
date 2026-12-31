Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83A02606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 18:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=islA5cx1
Received: by kanga.kvack.org (Postfix)
	id 9B7A16B05B8; Thu, 31 Dec 2026 13:58:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9679F6B05B9; Thu, 31 Dec 2026 13:58:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 87D866B05BA; Thu, 31 Dec 2026 13:58:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5E3666B05B8
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 13:58:27 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id BD077A77CF
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 18:58:26 +0000 (UTC)
X-FDA: 85605189012.05.5108749
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	by imf16.hostedemail.com (Postfix) with ESMTP id 5A49218000A
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 18:58:23 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=islA5cx1;
	spf=pass (imf16.hostedemail.com: domain of lkp@intel.com designates 198.175.65.11 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798743504;
	b=SYmTRae0sIfVGR4kz3eHJSV7pgFemtSzq0+/mc7fQzklBNstqAHeF58xObmrfHTz8o0UH5
	3DyT1ZY8vjr+VoDlO0tfYt2xQb1NOYXBHmNLntgq5IZGQ+TpRbg85eWwVfRJOPh4spagHI
	rwLKEVq3PHAIEPvo+5VHA8ALizwo9Ks=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798743504;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JDzBZC+0uqvrmY6gcPBPh4InJX8eqaly4JwKhjf0E/I=;
	b=wC1agHm0XFeW75DV7fbjxCllQ4HChkEBWmokqkRlfnfZWQDZsDkq4ANDqNGt+pcEYVa5XH
	V1tDI+6TlwZ5mv4bCXlp331QMwco3k8JnnGpQhjUEHW6tu6vAK8CbvfSDNcPYtrz60F/+A
	XrC5TzBixns0LoqT7zvqS6IgkK9f5uo=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=islA5cx1;
	spf=pass (imf16.hostedemail.com: domain of lkp@intel.com designates 198.175.65.11 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798743503; x=1830279503;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=JDzBZC+0uqvrmY6gcPBPh4InJX8eqaly4JwKhjf0E/I=;
  b=islA5cx19IjPCjcoYcc48SOeYvCn6VnfnWy51CXuO7GaVbUTaGQhvfU7
   k/0fsKDq0Q+gb08S00Mu7jqmCysJcX4t2GLUlIPKDccHpu9blHJsDJmlX
   IcokUWOqrebziXtS6WFC1UrmvTD4dRTHg9yYLbjRZuD2kvllFoml3abiE
   IOzjUNRtFnv1n05FibIPf6bR555W7LngKZXAe9DClrVBMHdt7dA2cWD6S
   LeLJSTCiK1vR9EuzMpKK3PTMTcC+lBCgVSXjqSzXWyQ0z7NJIUQhqM8ig
   KQjBGbu2MTENdsDkbP4DlwO/Euw16DExIco9mz23Yc5eP6hLQX4N9o4LX
   A==;
X-CSE-ConnectionGUID: faRsFXYnRFu/8b5oyGNzcg==
X-CSE-MsgGUID: RDqi8oXWSs6t5T9lzz2zXg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7547101"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7547101"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 10:58:22 -0800
X-CSE-ConnectionGUID: mSplDr94R76xu2jqwH8dZw==
X-CSE-MsgGUID: RbJTXRxHSx6Dz1W3HA9xEg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="21250525"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 31 Dec 2026 10:58:18 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjLLr-000000000Yh-3JED;
	Thu, 31 Dec 2026 18:58:15 +0000
Date: Thu, 31 Dec 2026 19:57:34 +0100
From: kernel test robot <lkp@intel.com>
To: David Laight <david.laight.linux@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Chuck Lever <chuck.lever@oracle.com>,
	Daniel Thompson <danielt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jason Wessel <jason.wessel@windriver.com>,
	Jeff Layton <jlayton@kernel.org>, Jiri Slaby <jirislaby@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	linux-kernel@vger.kernel.org, Mark Rutland <mark.rutland@arm.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	"Paul E . McKenney" <paulmck@kernel.org>,
	Puranjay Mohan <puranjay@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Yury Norov <ynorov@nvidia.com>
Cc: oe-kbuild-all@lists.linux.dev,
	Linux Memory Management List <linux-mm@kvack.org>,
	David Laight <david.laight.linux@gmail.com>
Subject: Re: [PATCH next 11/11] tracing: Remove trace_printk.h from kernel.h
Message-ID: <20261231195105.EA7xeTO1-lkp@intel.com>
References: <20261231105725.293069-12-david.laight.linux@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261231105725.293069-12-david.laight.linux@gmail.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 5A49218000A
X-Rspamd-Server: rspam03
X-Stat-Signature: 4zbu5gchw3wp96qd3wfqzmfj4opquc8q
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798743503-648103
X-HE-Meta: U2FsdGVkX1/BSO8sKc/KF7PhElcy5VPZhumtACkBaKIqxkQv9cmPl1h4c3B5VvrOYVYZgyYZHdcDz0nOWCEFkMhtU/olPntZhhTyK8YIwP/4s0dDp1qmsPoIHLOy+288a4Zv06JkaInldFPduzZTELyB8VLjUe5yFPyTFSqEtsKiz1jpSaOjAbCB00uNtl7NPRB5G2viIAJJcaaLWcUUsc3JPvLjrjDKDt5Sdc5k0DalNlAM+VtjNMNm1s8o+EDIqi95fDjyCZdTx1+NWaYUtoQuLbbwyuA6EGVJvXpTn2sPDf4CFHCT3vxsOGCiY2f1piJD299wCdYh0Sj2+KtVs4tkd1Iwln7uwXSgPoxhNfhohGgfSaPxEASl7Noeshll+w5pc+uJo2yHUIssnkEFwitDSSQXWUYxgfTXxbt89RxlaP6aQ2dn/5TmEyOdE+G0i0V0qvLbqFI/DiPlAB6cNYXyBUrGCUjQD+e2Jxs9NTNRhzlKiUPy74k3e7N7UXEIjaa/sknaiDHgLRBvZDX9Mtg+RaD5Jnqq2geMwzzD+k5lIeV+qFFKOw3ZkfeWPe1Go0apD/j0j+aptGyMVIonOOiuOBq4Sq9RHAhYE+4K5B3OsPPhxkHHds5EfifvgGDcI20h5zbsAAg9D/z9x9M69JEp8U0LV9NG53tsZLgJoQ3LYiyM72LHJet4pu0FXSqFmwnC6OyCcqqeMa9BQ4orPvpHyulKp3fk+RbWwCuqxs9D82XN45m3rCw2lYignA9A58VIyIjKiQmJjf7hCH9y1jPq3yFIPhrB1NAhnrc9mJp93XFd6ZhmNWSe1sGX0EB0T8l6C9VKO7myns1HM3WRH5oWJcZn3kde+EnRHasaxraELHhZNAwsQw9r7P04VPQJmNpG8o2c5xYWp3hJgx5F6BPjhz6pJ5CH9dMhNcEMwJikaS1QZx4blybtXtEMtN5sfzFXskIbiwrU9EQBhu9
 FFyDZkbR
 uE8SGZWhVOVv9VPqQVM7cIDEckyO3ekE+Yjgh9+k8D7BBlwDaBH32+iCLx+IOiMNuaU/EfBpexc+ve4RSw7MZdRGAy2ij48gEli1sV1E9FjcEsf3IIU0CVQgAV0XBRpsOiiaUJbQxYDvb3UdxyKz598K5zqkE1/Xun1OThYfxrYMaBCDa060KFvYGEn5Gh0E+cDMdw358lchWkvTmna9IKfyuGU8ot8fD16ktrxnweoyviG0fd1/khrYzMj+DjQqeUPY4eLRBVUZffInWojPY08SEFYXxfT6NDT2fwXq/kFMMYtyKYJ43Nhd4krDw5onTb+68ccDWIq8g/WNkueccNOCXBS7YQ7G73Og6DvzdNy9N82QAvJPjHtpaH8wHiz48Q3xATI4gy+gzNG3FxCEfIUoIggHsVk7Mihia6g5qEEzMV/EAlDbXVA6AY7eZTCT7yhe2/o22iRfq8mMgGLAvgNvwcrHRDLTdrcbwYq9YbZ9QfQfbcKlYevdb6hoAY3bI4dBtJmIQiKCHKtMPEwGFAysPF8U7qyZ3PdPWYPWo8qoSThrsiE+Av2Hzt0K/VSa57eaqcOWNfuLPR8/7bFXifJrp7Tlom1K/n7Dqm4a1RaaSWfYZoctB12gIQ9qzal/tJIgEcdXFf70EyJCk5uL4dfrc/ecvgRsLVd78CIactsZrw7uFGPu0oGPXiDpLbBWaGDSU2ENvTLAOPw1MbKfyOSixHg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

kernel test robot noticed the following build errors:

[auto build test ERROR on cel/nfsd-next]
[also build test ERROR on cel/nfsd-testing trondmy-nfs/linux-next rcu/rcu/dev v7.4]
[cannot apply to next-20261229 trace/for-next akpm-mm/mm-everything tty/tty-testing tty/tty-next tty/tty-linus akpm-mm/mm-nonmm-unstable linus/master next-20261229]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/David-Laight/tracing-Fix-nested-includes-in-trace_printk-h/20261231-105715
base:   https://git.kernel.org/pub/scm/linux/kernel/git/cel/linux nfsd-next
patch link:    https://lore.kernel.org/r/20261231105725.293069-12-david.laight.linux%40gmail.com
patch subject: [PATCH next 11/11] tracing: Remove trace_printk.h from kernel.h
config: s390-randconfig-2200-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231195105.EA7xeTO1-lkp@intel.com/config)
compiler: s390-linux-gcc (GCC) 15.3.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231195105.EA7xeTO1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231195105.EA7xeTO1-lkp@intel.com/

All errors (new ones prefixed by >>):

   arch/s390/kernel/ipl.c: In function 'do_restart':
>> arch/s390/kernel/ipl.c:2176:9: error: implicit declaration of function 'tracing_off' [-Wimplicit-function-declaration]
    2176 |         tracing_off();
         |         ^~~~~~~~~~~
--
   arch/s390/kernel/machine_kexec.c: In function '__machine_kexec':
>> arch/s390/kernel/machine_kexec.c:255:9: error: implicit declaration of function 'tracing_off' [-Wimplicit-function-declaration]
     255 |         tracing_off();
         |         ^~~~~~~~~~~


vim +/tracing_off +2176 arch/s390/kernel/ipl.c

7dd6b3343fdc19 Michael Holzheu    2011-08-03  2173  
b44913fceb1324 Alexander Gordeev  2021-04-06  2174  void do_restart(void *arg)
8b646bd759086f Martin Schwidefsky 2012-03-11  2175  {
3ab121ab186692 Michael Holzheu    2012-03-11 @2176  	tracing_off();
3ab121ab186692 Michael Holzheu    2012-03-11  2177  	debug_locks_off();
3ab121ab186692 Michael Holzheu    2012-03-11  2178  	lgr_info_log();
a795eeaf851b91 Sven Schnelle      2024-07-16  2179  	smp_call_ipl_cpu(__do_restart, arg);
8b646bd759086f Martin Schwidefsky 2012-03-11  2180  }
8b646bd759086f Martin Schwidefsky 2012-03-11  2181  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

