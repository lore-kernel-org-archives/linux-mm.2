Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92628606A683
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 18:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M+Y7Q7G8
Received: by kanga.kvack.org (Postfix)
	id D16226B05B2; Thu, 31 Dec 2026 13:26:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CEDC86B05B3; Thu, 31 Dec 2026 13:26:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BDED26B05B4; Thu, 31 Dec 2026 13:26:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4F2D96B05B2
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 13:26:26 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B681D1A02EC
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 18:26:25 +0000 (UTC)
X-FDA: 85605108330.30.A693FA5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	by imf04.hostedemail.com (Postfix) with ESMTP id D0EB540010
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 18:26:22 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=M+Y7Q7G8;
	spf=pass (imf04.hostedemail.com: domain of lkp@intel.com designates 192.198.163.12 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798741583;
	b=QiAG2IkiTnD8ApwK6o1Uj5D6XPdGl/YL1bJIUkD00H2P3YhxlN1N0VKN97tV+N6XYTsms6
	MDS4HsloRO3Q0ElrgcAVcBecC5A9yYdaJQA86xJ2OwnkbX0h+Egj3tKNiYX2H/Atc7u+Xo
	LFo7ONrDDMZ9+i5EGtNB0F1L+cZ2YaI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798741583;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mUmPv9RpgquSRfcegwElo9eu4r9i0W9dq67XOL73J+o=;
	b=q5bC//5sSUC4euoTSoM94R4ZQ2Mf9+TVG/2ISyUB5wlC9ltmAjnkavK6Esc7hxJg2PdQe1
	+onfAjeCEkTRDfGMh3Vy3+VBXfmnsmkvJtOa908z/PmkfWXxoWEXlQTUWPg16EoFvumtgE
	0gNF6g58bc5hWmBLPzHdq2QPlHPV/fs=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=M+Y7Q7G8;
	spf=pass (imf04.hostedemail.com: domain of lkp@intel.com designates 192.198.163.12 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798741583; x=1830277583;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=mUmPv9RpgquSRfcegwElo9eu4r9i0W9dq67XOL73J+o=;
  b=M+Y7Q7G8Fs6+347xedrUpI/YycjcORso+zgcINaXFTJ3M1hvXOx0pyIP
   xxxs0bvI2t0i0bObmtvI4TOo1JlNegVpiQjxOo64mY/uPGPS88f4dw+0s
   Raa8VmcAHqpH5YHkyjwrAiG3Mz8wjx+kBFoCT4yEt25iDn7kOK1QZCK4A
   RgjcQTogAWFKmm/N4Cy33YrKjQM50wBztcpbYsInZ22Tn8B69WfDhkgf4
   ODfH7RjcNz56BTCtAJcF5OA+UWNjdx33lvXOR8OR/85XYj0pJuq32Ql7S
   rFKh1ckGlvbxQWVFubeUu1VM1O5ERKBhmd9QjaAf6t+pbQg4DDulQY0qj
   A==;
X-CSE-ConnectionGUID: XjLAc+bZRwSIXILYlVjMoQ==
X-CSE-MsgGUID: +kycSIhaRMmEtGVUsw/MGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7560569"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7560569"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 10:26:21 -0800
X-CSE-ConnectionGUID: oKCDvFPNT6udSVRCyzR1KQ==
X-CSE-MsgGUID: g+h8q1aPTbSRv9c4bhG5Ng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20863612"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 31 Dec 2026 10:26:16 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjKqs-000000000Xb-3FQj;
	Thu, 31 Dec 2026 18:26:14 +0000
Date: Thu, 31 Dec 2026 19:25:22 +0100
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
Message-ID: <20261231191509.fIqhlpxI-lkp@intel.com>
References: <20261231105725.293069-12-david.laight.linux@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261231105725.293069-12-david.laight.linux@gmail.com>
X-Rspam-User:
X-Rspamd-Queue-Id: D0EB540010
X-Rspamd-Server: rspam03
X-Stat-Signature: 4nncoycc1pgm59gp7p4qpkybrwrb8yfo
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798741582-926760
X-HE-Meta: U2FsdGVkX1/9fRBBQSv7jrSxUxcD1xzTSg4/qY/Uk1vU0t/ztjjiv4x7bewc4+HZGzALG2Lvkgl7NikjfU5/dVpTlXwD37ygJL5P+oI5ZhzGKv6ehUYUtZYxr7OSTJ2cuAXkLd0rifZJUl88fS9dVVRCFNoT+dgo5XjpWzp2/VDQNcL3nqvUNfMh3r6a6HKRMDByfAlccbw2eAB9Kci8ONo5U7ZBhhepChbVguhXL/jq4ZsIhVhyAJ3RYjnR4gcP3e/WgixKhCEMjCSukV4AsI77eDZWu6WFKwh6P1XmCweq5qnvwhe3/zJkUQjYBViwk5MegIqAAPTlJyKZhkIzVLmo5Wg1qNDy/QIgA32EwWr1cJWwaaf4nqPI9Mb0b3b8LmQ3xxrxC5o7S4E5J5stagPuuKYP8rfWk38R1yO7FS/XcLoVHAff/zCYhjFPaLVtDksDSbOjENY+KrYAdHzFAHEvFBN1737OPhy+ZTsaL/2nI1nB7obBlOjPqbYxOt97Ls4kyRhrh8gbOXiVdTX02EWGiVNH6wamsV8oBgnNys119Pp11EP8BqGIPqdyq8JXQ5Uj49tY3MXSjAA1xV3tps34fjoHZSntCZwNHsbeQPBHLhy70P+0WMA6BL1BDG3SVJsLRzMx/rYGF792gFcZ9/W6liDY8ln1rokEBmcEGT4Kqe9gNX4Rq7BEGWyOuJqwdLVxOeePboWwt9JOV2JBdd4k2++EObmgKB3jDZGM8TmB3TIAMa1+T+Q488H3LJOJVp3EeBR0QV1t0WvB25eUCQpR3k0RrT4YMUyWy5KugGrrJk0rKblVvcaelggz02MGkE3fqfOregJSUyTCim4jScfi9eHsIN9EyqcRPSc10fryyC8I1a8/ZfoiMnrWiwYf7kOXddwoUjX63CrMUQsIAqSxstlSuFxAFy+BGc4rs6F0qXUM62+W3k7bPvC83guKPXQyVL7Jmn5VKjtcsos
 /fY6I2mY
 Y2/Wgwv8kYfPdoUlv0qbD0t+m6nY1LgM8RBKoEyUmV4nRvMDMrQ4+LX10F/KtFRKp5wL6A3bLU75uT37QQWj6t3in1PXGGSDySXwjvm41L+0NiHHFIB1jzx7s+NMsCmxJl8i3zI7UUA4iSV+HaWXYFB2OnpXQvP9c87E4BGoy16VBO+Z2sB2tiOgdsz4Ve+qGr8gYOLsoEvpweE2ydw+A3AfN/PUxtzHPqsYfOPFOGieGCpekul7Ql3g29+TW6PjrJOkpL9E5MaAlGb0tEhyRY27toMNZK+KlNapErRZiiRiTz0t6xFcCK0/Zqo/AigAAimI3IpF0qeJXh2iTMgM16UX+v1Ywhm6HZ0/IhkqEVKUZcu2w4IqsMwDp6NabZXS/KA2bj0XXDfXw9BojHf4EomMZvFO8f+1zLGhT6hP52IcxjM65luM0mdAjCRrkrjWTatw4jf4BIopQnpXXYZAsYtMCPDojvC7/3u4ajvwSD251ynHUKcBF+DowFmIpJS1y5pnC0yIDsxim3XW5io0Cl/lhvy4g96xKx2dX9ClQ0ZmITK7b9dBH9vmAsIVfpd9qnMa6mJ77jQh1oEeNHqJFrkAZ23K1vD1IfJwg0KzDNpT7KsvP9dHw2UzEbbQ1PaLNShbOqtq5Ds+8wzK1uSUtM3f3RcrOZ1sPiI1hyKwERrAC5oCtdWgS8JWGKYxgKMuMGkoE9KxeKIWP6Gv1yx28BMyYbQ==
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
config: powerpc64-randconfig-2200-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231191509.fIqhlpxI-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 10.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231191509.fIqhlpxI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231191509.fIqhlpxI-lkp@intel.com/

All errors (new ones prefixed by >>):

   arch/powerpc/xmon/xmon.c: In function 'xmon_core':
>> arch/powerpc/xmon/xmon.c:498:21: error: implicit declaration of function 'tracing_is_on' [-Werror=implicit-function-declaration]
     498 |   tracing_enabled = tracing_is_on();
         |                     ^~~~~~~~~~~~~
>> arch/powerpc/xmon/xmon.c:499:3: error: implicit declaration of function 'tracing_off' [-Werror=implicit-function-declaration]
     499 |   tracing_off();
         |   ^~~~~~~~~~~
   arch/powerpc/xmon/xmon.c: In function 'cmds':
>> arch/powerpc/xmon/xmon.c:1110:5: error: implicit declaration of function 'tracing_on' [-Werror=implicit-function-declaration]
    1110 |     tracing_on();
         |     ^~~~~~~~~~
   arch/powerpc/xmon/xmon.c: In function 'dump_tracing':
>> arch/powerpc/xmon/xmon.c:2584:3: error: implicit declaration of function 'ftrace_dump' [-Werror=implicit-function-declaration]
    2584 |   ftrace_dump(DUMP_ORIG);
         |   ^~~~~~~~~~~
>> arch/powerpc/xmon/xmon.c:2584:15: error: 'DUMP_ORIG' undeclared (first use in this function)
    2584 |   ftrace_dump(DUMP_ORIG);
         |               ^~~~~~~~~
   arch/powerpc/xmon/xmon.c:2584:15: note: each undeclared identifier is reported only once for each function it appears in
>> arch/powerpc/xmon/xmon.c:2586:15: error: 'DUMP_ALL' undeclared (first use in this function)
    2586 |   ftrace_dump(DUMP_ALL);
         |               ^~~~~~~~
   cc1: some warnings being treated as errors


vim +/tracing_is_on +498 arch/powerpc/xmon/xmon.c

^1da177e4c3f415 arch/ppc64/xmon/xmon.c   Linus Torvalds       2005-04-16  491  
f13659e0b390754 arch/powerpc/xmon/xmon.c Anton Blanchard      2007-03-21  492  	local_irq_save(flags);
a71d64b4dc40678 arch/powerpc/xmon/xmon.c Anton Blanchard      2014-08-05  493  	hard_irq_disable();
^1da177e4c3f415 arch/ppc64/xmon/xmon.c   Linus Torvalds       2005-04-16  494  
69393cb03ccdf29 arch/powerpc/xmon/xmon.c Christopher M. Riedl 2019-09-07  495  	locked_down = xmon_is_locked_down();
69393cb03ccdf29 arch/powerpc/xmon/xmon.c Christopher M. Riedl 2019-09-07  496  
aaf06665f7ea3ee arch/powerpc/xmon/xmon.c Naveen N Rao         2019-06-27  497  	if (!fromipi) {
ed49f7fd6438dcc arch/powerpc/xmon/xmon.c Breno Leitao         2017-08-02 @498  		tracing_enabled = tracing_is_on();
ed49f7fd6438dcc arch/powerpc/xmon/xmon.c Breno Leitao         2017-08-02 @499  		tracing_off();
aaf06665f7ea3ee arch/powerpc/xmon/xmon.c Naveen N Rao         2019-06-27  500  	}
ed49f7fd6438dcc arch/powerpc/xmon/xmon.c Breno Leitao         2017-08-02  501  
^1da177e4c3f415 arch/ppc64/xmon/xmon.c   Linus Torvalds       2005-04-16  502  	bp = in_breakpoint_table(regs->nip, &offset);
^1da177e4c3f415 arch/ppc64/xmon/xmon.c   Linus Torvalds       2005-04-16  503  	if (bp != NULL) {
59dc5bfca0cb6a2 arch/powerpc/xmon/xmon.c Nicholas Piggin      2021-06-18  504  		regs_set_return_ip(regs, bp->address + offset);
^1da177e4c3f415 arch/ppc64/xmon/xmon.c   Linus Torvalds       2005-04-16  505  		atomic_dec(&bp->ref_count);
^1da177e4c3f415 arch/ppc64/xmon/xmon.c   Linus Torvalds       2005-04-16  506  	}
^1da177e4c3f415 arch/ppc64/xmon/xmon.c   Linus Torvalds       2005-04-16  507  
^1da177e4c3f415 arch/ppc64/xmon/xmon.c   Linus Torvalds       2005-04-16  508  	remove_cpu_bpts();
^1da177e4c3f415 arch/ppc64/xmon/xmon.c   Linus Torvalds       2005-04-16  509  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

