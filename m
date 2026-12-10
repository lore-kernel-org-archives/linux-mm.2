Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80EEF606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e3GKCDfG
Received: by kanga.kvack.org (Postfix)
	id 6DDC46B061E; Wed,  9 Dec 2026 21:17:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 68E196B061F; Wed,  9 Dec 2026 21:17:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A3D96B0620; Wed,  9 Dec 2026 21:17:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2C40D6B061E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:17:51 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 7BC62C0634
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:17:50 +0000 (UTC)
X-FDA: 85526462700.05.DF2681C
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	by imf29.hostedemail.com (Postfix) with ESMTP id 99A97120006
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:17:47 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=e3GKCDfG;
	spf=pass (imf29.hostedemail.com: domain of lkp@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796869068;
	b=W+PWUqL8FeyXE8jV6fvz0NOUD8z2dlVpSTbkcCloz84OgYSWPzC/K8J1tvMgFMO/Gz3RDK
	J/sqe2jXvoWYuqrQ9qCiXS1QPIJNd5hLcyhRwQJ81ylnPXVapYM3zYBKnxcGUtEjdf7bbT
	n8yZ4jdX1hrTE2SbA102FxwFgZsi7oM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796869068;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iH36DIALvnuHIffonvF7UwNZzsNWA/7FmCIxVaTPyVw=;
	b=ICvEwI+u16iyv/XT1373f/K37mHtCNDvi9tHVJS1ygVSmOYfw3fncI9SOkxHEseXvMQ+Hi
	fENYoxFsVLtWmOeaPA5XOtcm4rMdJiNUPcYmPdqDvKE9PEroyu1DdrcOJLZb9as00AtCzh
	vZjd95NelJEx5vfuQMw04go/7YwgfCs=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=e3GKCDfG;
	spf=pass (imf29.hostedemail.com: domain of lkp@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796869068; x=1828405068;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=iH36DIALvnuHIffonvF7UwNZzsNWA/7FmCIxVaTPyVw=;
  b=e3GKCDfGHKXbcdSKhfzSlzvazDOjWXT71zJlfBPvSfHHO9JYhjuIWAvN
   6k4HOrsDk6ZJIfTZIXWyN9bClDYIyy/V2dWj/et6jPEFEhOoXkhvCnRax
   +1a3wg6wUHrquhDF45emGYp2ZqKa0s2KQ2BbtSsUR8CB6llL3hFjJ3Ibq
   MbcQZrm8CvB1o58nabKEYxoZ+ryVGIdLxmfX+iL2dF58w/gGxExhkqHwf
   AczNjhpPDM8mN2p0raKZB4/SwDOX2ohsoCKSuMYzLPvsyYVFv1JswO6Gd
   o/GVV2yZ2gKN75Ls8Kp7mUUnHq49rlIMSkuziOhxAFoL2K7VT3ZJc925R
   A==;
X-CSE-ConnectionGUID: VjotiZ1WSL+SIEpLUjIFlA==
X-CSE-MsgGUID: EVrUp0+ARWmy+eB81wVnDA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5875715"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5875715"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 18:17:47 -0800
X-CSE-ConnectionGUID: JwNwz11ZSRGLtU9M10cPWg==
X-CSE-MsgGUID: jhJag02hSxC3MtONrrWj8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15668875"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa001.jf.intel.com with ESMTP; 09 Dec 2026 18:17:43 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbTj1-000000004VH-2LpG;
	Thu, 10 Dec 2026 02:17:39 +0000
Date: Thu, 10 Dec 2026 10:17:06 +0800
From: kernel test robot <lkp@intel.com>
To: Shakeel Butt <shakeel.butt@linux.dev>, Tejun Heo <tj@kernel.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Linux Memory Management List <linux-mm@kvack.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Suren Baghdasaryan <surenb@google.com>,
	"T . J . Mercier" <tjmercier@google.com>,
	Usama Arif <usama.arif@linux.dev>,
	Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 6/8] cgroup: don't hold cgroup_mutex for cgroup.kill
Message-ID: <20261210100239.wTsbEqh2-lkp@intel.com>
References: <20261209165525.3433580-7-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209165525.3433580-7-shakeel.butt@linux.dev>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 99A97120006
X-Rspam-User:
X-Stat-Signature: dfpdg661g6p5csmiid6ioyyh8r1mngkr
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796869067-699988
X-HE-Meta: U2FsdGVkX18Fb40TcYBT+/dyKxh+mA+7metA3+5iDqinu4LGtWh1sK/0e1YTRy9XveqWPZDcB+FI69sTgqxKGgBquxTFr3qx5In3q+PVFQBYUXD0G4D8jx4U5ef2HLN+Ih7RUOYgw5KSpbkj//JZiI1swo7q1mZZWzldGkfZJooHqjE48JlNMcdMeSQJ9OHIxgu8RAMCd4SLByCpGbeLcswgWN6zrKGWz3P/bXasjY9L3qOQ77vcOlT2IqL7Ywx6WSHbmHNdysECmEVKLwZis5951JcRZu/hOYiL+YnbvYej/vYjRmCUx9jh+eLFQomCfgtpWQ9oXL8egtZ8xZWWaFquYfnr55l5GkANJKCoq5FrUcdnNMfdrPk2YIceKnxDLG7smrI6gQe21e7NjzUO7dXbEeRU3RYvd3aUMaZDMaaU2+24JEbkeW4LjFiDo5QF2SubZXc8mlZlp7Iz/3Rt8T6vKdT0RuBn8tIgJPEf/8aqJs27RJM3QoJLm6vTem69gf62Bi138S0pR7cYrNKrToClLLXA+Boik2i38jnPbjzwrr9zyyfu9F/JLUjxYPdELBCmyzMI1qUQYIedjyZLF1uYOJX8zypApJEHg+rw7JJeQhSgSohaW3AZhkHuv1Vrclahm8+lUi8RunXqP00ZL58o52RHOpGpD9t5pHhqEQfuDrMmeqjv8CtEpwEHKx1AnbAXDL7lW6t82dizQEWW7htUYJ8z//18WCd82ThcvLO7C4KBpg5n5Jeb/Kqo4pvro6vbsfrnnN1oSiS18URwdZ2pQDSeaKS2WUABc4p1+z+zGBON1Vvs794LXIqRrBtW251FFkxBMPXyj2f/lTRNj57JIMPnqitY6msncjNCFdXgeIZNh35IKpqpnilvP8ZgJ2MHQL4LwbOGoWpcyZvZ0f/CakeoLLsdiGLsiNyf4awfa6z93BBqp/lZemGzkn7yngInQTwaluGHUbqTzOh
 MZhVWUl/
 568hIigDs8rMptF2PvBcnCC3HrBjJAkdYjU4S79Pbf5TJve/Bi9iMXoJ9E/xqyeIgxehH7fXLdQ+PTP1YhoeUmDYSuD0MAjur92myOiFQJEsavIaaqdWS+2pqUdoeXpxoUeaYlRPJECjBX7KqebpwljVkvZdcOssIT2vkTJilbkOq7bDQqvj34iiTpYVCwgHMFkbYRgA5SeuQRwbFKS0KdZFEkcqHNi6tczs7t5xkxAzvpbtbn3pMLKlrogBQBiWpV0XEWlRxtRhDcbBmRfgT70Np2NWCznpGaEjTOyBFjbfZdZiYZkO+6ji3rah0PrXQ+WYnJz0uhsdzeg/idBLRpUIokcGMLg3oqrm9QoPFl+QSyWNSJPH0aknKrdxn3/iAMd/53n8YeEkr5eSW/JDk6SFKuyHoI1169sEqN5oteu0OAShqqK5wCQO10NOA4gaIk3E/16dH/MlDI/mif4hVtu9d4gzThZ70+/bQsoxFp3T+RiVVAYwAxv3KiKKIsgZ36XaYx8pmtC27hG8hBOq07d9D701HJHMiaX8eqbQFuiQWhUK+cAhUTTakioJZKR0Q/HXiPJUbqq6le49XF9nDB4KopIPrtLLoZO2BKzPrtq1QJYbX/v5UV3Mq0A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shakeel,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 84e7509ec95215c0b1de8318a69a3800e7f91581]

url:    https://github.com/intel-lab-lkp/linux/commits/Shakeel-Butt/cgroup-kill-a-child-forked-while-cgroup-kill-runs/20261209-085518
base:   84e7509ec95215c0b1de8318a69a3800e7f91581
patch link:    https://lore.kernel.org/r/20261209165525.3433580-7-shakeel.butt%40linux.dev
patch subject: [PATCH v4 6/8] cgroup: don't hold cgroup_mutex for cgroup.kill
config: x86_64-kexec (https://download.01.org/0day-ci/archive/20261210/20261210100239.wTsbEqh2-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210100239.wTsbEqh2-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261210100239.wTsbEqh2-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: kernel/cgroup/cgroup.c:2772 function parameter 'src' not described in 'cgroup_subtree_migrated'
>> Warning: kernel/cgroup/cgroup.c:2772 function parameter 'dst' not described in 'cgroup_subtree_migrated'
>> Warning: kernel/cgroup/cgroup.c:2772 expecting prototype for cgroup_migrate_execute(). Prototype was for cgroup_subtree_migrated() instead

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

