Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F0B5D606A683
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 19:19:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EDxWJ/Av
Received: by kanga.kvack.org (Postfix)
	id E7B106B05B1; Thu, 31 Dec 2026 14:19:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E2C4A6B05B5; Thu, 31 Dec 2026 14:19:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D44266B05B6; Thu, 31 Dec 2026 14:19:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6CA1B6B05B1
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 14:19:30 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id DE4D44035D
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 19:19:27 +0000 (UTC)
X-FDA: 85605241974.09.DDD8FC1
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	by imf24.hostedemail.com (Postfix) with ESMTP id 2D79D180014
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 19:19:24 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="EDxWJ/Av";
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf24.hostedemail.com: domain of lkp@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798744766;
	b=iF+ADSsgqfGXO/RHO1zaMLSQmeSpx15QnsRrxnBSZ1LeZf+Y+ww80sdzVqnK2fb+Lt+wPi
	BKqaC/StW/xIR8QzsurDvXvhROtiUar8MzGBRzMgnVu/qf1KRG43h4zqtu1SCgJxSVxa8f
	VO45SyrY2Rdjxx+Ds+42oFX0oDXNzuU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798744766;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ed+57N6L3XntjkGN+a7pGANSIHAch+anD5rSCBgWJPk=;
	b=BQRKBlJyumI7x7OIy3TL+1FpqgHinj6IvBJxXe21lLTrxpX36wZE5ehPJUzEB9uEca7X6Q
	LpFijXX0sFm3UlaW3WYNalgZkS69LlVR/+Zmc6IhPaIiiVFiKfQ94dH/88z/V0gFj6ZfFj
	HYQetdxEUdff/jF5vVVDtlBaCjnYt3w=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="EDxWJ/Av";
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf24.hostedemail.com: domain of lkp@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798744766; x=1830280766;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ed+57N6L3XntjkGN+a7pGANSIHAch+anD5rSCBgWJPk=;
  b=EDxWJ/Av/qHsfPI7l2Lff9hfw5xg0SpkQItBpmq0rzQmnhUn6OH5UQ3H
   AoI8ng7GOL7IYgUw1mMYbsFeWhTYPVFIiX9PpLHOwIyLVegIXLxnBdHaQ
   ecGLnHqiS/CBELnEK+7fA8JGcqwPgSEKhElWO5wm43jzG9gaDAiUxwhbi
   ul1yp1YIKaziZvkFF5EIPtQ0hwYAVpdBtRjeP+vpyQQhnM0PE3sUnEyAV
   Ey+x+vFfYIOEvwfHSAWTlkSFuojrGVRNz2sieitooSB81pz1P3nNpf8G4
   c3aE8Vbsc+7jk7T4g7WohmqL1Pr6r381itGSlNmk5dVVgNkAU1Hu5rHh7
   Q==;
X-CSE-ConnectionGUID: y0Si/pazRRWCfA2MbGdSwg==
X-CSE-MsgGUID: vRbwJzYLT4+UP5FvfomAOg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7671397"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7671397"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 11:19:24 -0800
X-CSE-ConnectionGUID: a3bqaYowT/C8AC8aPw4G+w==
X-CSE-MsgGUID: +gbbyrTrRSC3zdM+mrpdVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="21644191"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 31 Dec 2026 11:19:19 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjLgC-000000000ZT-20II;
	Thu, 31 Dec 2026 19:19:16 +0000
Date: Thu, 31 Dec 2026 20:18:37 +0100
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
Subject: Re: [PATCH next 01/11] tracing: Fix nested includes in trace_printk.h
Message-ID: <20261231201156.9rR01cTl-lkp@intel.com>
References: <20261231105725.293069-2-david.laight.linux@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261231105725.293069-2-david.laight.linux@gmail.com>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 2D79D180014
X-Stat-Signature: npz3r7nebhae3ckzypgxknsq5kdrhdqe
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798744764-485257
X-HE-Meta: U2FsdGVkX19M1z0tz48zdU9cdZv9vWM4xCSo0m49fKlYNWQXp5vCYDDDboojjOqC3WNCZmH0nGOSvgIhGan4LMnjqW5+xj9LaeQ8lNiVkF5ANqQ8kpUMAaax6mSPSKLTFQpU4hRP3lRXiOo4t2N1WbQvVFTq7VKJhXromox4dEa/zzEL67ENUMCIcp/sxaWZW7ym5WRw6uizYdRzeF9N0/e/s30bRJeJI7xq2nob+q2Z3EtiRQ9fxNjZ+yspivPIMtxN8J9J0sVM4SEqDhujZV9WqPv70Ha5On3hLYcqZ+OeYXBoHHBR70yI/H7ypkCxBuN5xpu4wY/lCRK3tlbuSFTAZ7aklYkHAZJGIU1VMfYt5rpfrhEO0++hjOoE3yFexC0t54haEkGPovymlvRbDnpo58eIWIQaSq1KBxv0JIOlElystxN1FKJIbuZp7G+6pD8yauuBX5mHO5SWF8fSu8D+a1V+soT/x8IkBSntNdyVmHbfIzePjUiX7IJOqDVd9A1+y/EzOJtVmaRtsX3J66qQFOFTSvt1dDhlD9Eb7+X2ykSjMdTlrP4DXn9X/MzJweFHi1hVlGr4VBJ3PZUpkdt/azHl580Fq3gPEgw76Jxx/LzKKsC+iQUckjNyW8k6X+Tnt6yLaayfCpNtMpxNpPclaXfQk61mLTDX37POzwj207FDExaGnF6zGSDzwzElKJcJERXTx/WuST9mSgqhKEtxptHLWSGf7Md3ESNI4l46fYzLBJXgniTAQH78WqT/usqV0666C3+A/zg+dvsuaYr2qwHw8RPlUxoQGUmEZzzD2ruKhgXXlQ8QXgwzfQ+/KVxLqc962IBMyqG6ILt3AQtJWl58HfDQgwkoCqcYxz+z3f8QUanDG56tKBI6eaROWcUfPiprbcnzr3gCBngah/dRhtzCFeZMBeNCmV3EGkMOjGHyy1EVLWoSoqs44ERb4NtLwOgVJWk6tdHRnqP
 7OJ6AGgd
 WGKXx1t3fyQ7+7KDLfbEwIVPm8q/FZn5sT3coY13FXMWmtNpZzOIBPlkxmGrGXKQlY69+Owj4Zi3MyJseZITxFKh1mR9m2CAPFBX0OWL6+n1iF0VycVB1itZFIlP74RmWxZAYuUWPF7qZ6vkdLw316bruSPYAo13DZNshlrikizgG5fVrnMffqXUqgR/3VVpfOZnPZVcbC13fikmcL/LUeU4fNHybQo+MpOT2wAO8ajbBHCP65GCeD5sLNLFV+jOoUNuPWEsj/h/WDDB/u/dyjZvJ7sletgeAL68I2ud5AyJkGGEBT95TAoW4dDCPYg0hj6U0VlkBm34i0hNQ84aWXqbscB++x2LvBFlBtevuqIw0mvoVUDuZhZ1CloNQhgTbNuzJK33QQ8aLph2baBLTWtUERGn0zPW0IUNMcetJopsDbHL1bV5eFHCHg7YxPCyMNi2qksreUKNn520cvTCpy3/+oBjXBUiDXM5X348FLMFvKcpguFVTM23ajTwMT7YPY/nFr4BRacVbDBfzm5Bio1UlIn3d0ftuNDYrlpfxjscDbVnps+HG7CP6QJs4pzamfdu05tKQ1/BvoGM4nFbzw7caDeQBhaszAUAAzJouuL2TY8pTUK1nhxiq+i0SzCrAP4rgqwm9uJ8b1GiX/rb3Q8Qe0+zCMlMNGA2lDuvwg9ARrGAXYOb7vfLENzl84osnGC1Znveb1cgS9u1XoTey2VfW0g==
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
patch link:    https://lore.kernel.org/r/20261231105725.293069-2-david.laight.linux%40gmail.com
patch subject: [PATCH next 01/11] tracing: Fix nested includes in trace_printk.h
config: i386-randconfig-2200-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231201156.9rR01cTl-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231201156.9rR01cTl-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231201156.9rR01cTl-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from lib/test_context-analysis.c:9:
   In file included from include/linux/local_lock.h:5:
>> include/linux/local_lock_internal.h:46:2: error: use of undeclared identifier '_THIS_IP_'
      46 |         lock_map_acquire(&l->dep_map);
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/lockdep.h:544:69: note: expanded from macro 'lock_map_acquire'
     544 | #define lock_map_acquire(l)                     lock_acquire_exclusive(l, 0, 0, NULL, _THIS_IP_)
         |                                                                                       ^~~~~~~~~
   In file included from lib/test_context-analysis.c:9:
   In file included from include/linux/local_lock.h:5:
>> include/linux/local_lock_internal.h:53:2: error: use of undeclared identifier '_THIS_IP_'
      53 |         lock_map_acquire_try(&l->dep_map);
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/lockdep.h:545:73: note: expanded from macro 'lock_map_acquire_try'
     545 | #define lock_map_acquire_try(l)                 lock_acquire_exclusive(l, 0, 1, NULL, _THIS_IP_)
         |                                                                                       ^~~~~~~~~
   In file included from lib/test_context-analysis.c:9:
   In file included from include/linux/local_lock.h:5:
>> include/linux/local_lock_internal.h:62:2: error: use of undeclared identifier '_THIS_IP_'
      62 |         lock_map_release(&l->dep_map);
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/lockdep.h:548:47: note: expanded from macro 'lock_map_release'
     548 | #define lock_map_release(l)                     lock_release(l, _THIS_IP_)
         |                                                                 ^~~~~~~~~
   3 errors generated.


vim +/_THIS_IP_ +46 include/linux/local_lock_internal.h

0aaddfb06882504 Sebastian Andrzej Siewior 2025-02-21  31  
91710728d1725de Thomas Gleixner           2020-05-27  32  #ifdef CONFIG_DEBUG_LOCK_ALLOC
d8bbd97ad0b99a9 Thomas Gleixner           2021-08-15  33  # define LOCAL_LOCK_DEBUG_INIT(lockname)		\
91710728d1725de Thomas Gleixner           2020-05-27  34  	.dep_map = {					\
91710728d1725de Thomas Gleixner           2020-05-27  35  		.name = #lockname,			\
91710728d1725de Thomas Gleixner           2020-05-27  36  		.wait_type_inner = LD_WAIT_CONFIG,	\
dfd5e3f5fe27bda Peter Zijlstra            2020-12-09  37  		.lock_type = LD_LOCK_PERCPU,		\
d8bbd97ad0b99a9 Thomas Gleixner           2021-08-15  38  	},						\
d8bbd97ad0b99a9 Thomas Gleixner           2021-08-15  39  	.owner = NULL,
91710728d1725de Thomas Gleixner           2020-05-27  40  
51339d99c0131bc Alexei Starovoitov        2025-04-02  41  # define LOCAL_TRYLOCK_DEBUG_INIT(lockname)		\
212b0f07cf02157 Alexei Starovoitov        2025-09-03  42  	LOCAL_LOCK_DEBUG_INIT(lockname)
51339d99c0131bc Alexei Starovoitov        2025-04-02  43  
91710728d1725de Thomas Gleixner           2020-05-27  44  static inline void local_lock_acquire(local_lock_t *l)
91710728d1725de Thomas Gleixner           2020-05-27  45  {
91710728d1725de Thomas Gleixner           2020-05-27 @46  	lock_map_acquire(&l->dep_map);
91710728d1725de Thomas Gleixner           2020-05-27  47  	DEBUG_LOCKS_WARN_ON(l->owner);
91710728d1725de Thomas Gleixner           2020-05-27  48  	l->owner = current;
91710728d1725de Thomas Gleixner           2020-05-27  49  }
91710728d1725de Thomas Gleixner           2020-05-27  50  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

