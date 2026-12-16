Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2488A606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 00:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BvfHxLcz
Received: by kanga.kvack.org (Postfix)
	id 807436B00EF; Tue, 15 Dec 2026 19:17:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 790A76B05B1; Tue, 15 Dec 2026 19:17:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 658E96B05B2; Tue, 15 Dec 2026 19:17:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2E17D6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:17:35 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2035914083C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:17:33 +0000 (UTC)
X-FDA: 85547932386.18.21F668E
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	by imf29.hostedemail.com (Postfix) with ESMTP id 458FE120012
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:17:30 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=BvfHxLcz;
	spf=pass (imf29.hostedemail.com: domain of lkp@intel.com designates 192.198.163.16 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797380251;
	b=k7N74H1DPYy1eIcdZaJUZHL3phqiqsdPWeeCVfKRCm34UPzBkdON9IrSnxW2xvTA9sNAS+
	7rAgSQmMFX/ZxjSMxLueVkGa/1teJytr1KaHqs4LVS9O7RI6jbaSyl2DliGbH9619Cp5YP
	K05hjNIvS2GoeG5e+zAW10oRyuWCywo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797380251;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=3OhSzxLdNLXc/8JLMe/73nuTgjYNcYu6zB3cKV4zlVg=;
	b=1V7S7o9S7R+HGvj6VOeYrcktXR9RAIoZix6LDgXjyeNJScy51oXCv4vEPgtb5nlmV0f/5x
	sCmYQV/8Xcv591kfSnD0gJDSVN9w6z5Teka/zE3laB64hlMq/ptDZgb3b0bVvACIbTHXvL
	taO0bL3rmVWrHyD4TVW9/VG03/V1z7E=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=BvfHxLcz;
	spf=pass (imf29.hostedemail.com: domain of lkp@intel.com designates 192.198.163.16 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797380251; x=1828916251;
  h=date:from:to:cc:subject:message-id;
  bh=3OhSzxLdNLXc/8JLMe/73nuTgjYNcYu6zB3cKV4zlVg=;
  b=BvfHxLczxpvmC4zwFNGaC6mEvWX5lWArVXaEH7WjcLQS3/LXEvsMZwrn
   gdLRcBrGxe/KhF8GKxHj5HAAqRmQmDnyHcVwwNaOdb22SmYJ5UAijFoTZ
   TXm7mYGLtXgkBYpMuwZarRVLPi+7WeIWHa2b+hrkPjiOe6FcPe5rLmbur
   CSvN9m0B3jUOOohnqvLAN5KSuFTZ++X1eVfwO2zigX0LmaYgBLMgv+3px
   5QKASRgVkfgJ2ZjwISoe+3r5mjrA5St1j+vMM33dQ7fCHQFTfNNsKniHE
   W5um0qZ20CyLFQP/xOGD4dDm0lmmP5lHjvFGQRYRWHNflBwy5Hz59wQx4
   Q==;
X-CSE-ConnectionGUID: C3gwq9hGS2q5y+prP8uu4w==
X-CSE-MsgGUID: oGQcHPDnQ/G1ycSiayejdg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6474383"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6474383"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:16:27 -0800
X-CSE-ConnectionGUID: wEwpSrj2RvOb5B2s4jX7og==
X-CSE-MsgGUID: GpA5wYDOTfm+0JXrMHHJag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="8699102"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 15 Dec 2026 16:16:23 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdcgu-000000003TR-432s;
	Wed, 16 Dec 2026 00:16:20 +0000
Date: Wed, 16 Dec 2026 01:15:51 +0100
From: kernel test robot <lkp@intel.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: oe-kbuild-all@lists.linux.dev, David Hildenbrand <david@kernel.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org, Muchun Song <songmuchun@bytedance.com>,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: [akpm-mm:mm-unstable 180/211] WARNING: modpost: vmlinux:
 section mismatch in reference: tc_cls_act_func_proto+0x20c (section: .text)
 -> watchdog_hardlockup_probe (section: .init.text)
Message-ID: <20261216011337.EDzg1tQT-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 458FE120012
X-Stat-Signature: cww6ksfetcsfhf4uqu94t1u38gsumdzt
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797380250-325496
X-HE-Meta: U2FsdGVkX18JjqiOMDI6zHpBx5HxFy9IxMcIeHdllwl/SuKyVQ5IepYUkgq41CiNFt1TQnpWltUHLo34V5UTdHS0d6iQ8usZ2PprONycsrKSm4t4s8+MKbu5EH8AUTwW1PDPzAbWSlfQ4YoWi9nAKOHRRzbg8kJlaxcSK57Wzz8gfI+kk8WeSTjcJMuwCNR/R5qyH39cZXGm/nHv4lkt/MgTMrG4+QBB+I2qwcd3TT3jmLoNyf/7+HZTuNEukGtyAJlaj1tYUis69+4hS1YbHOTArxf2K6oi40LT+STuMrX66Q2RDYftcVwL/ImYauy90vs2+viz9T87d4pzwLCPLYbQS2KW3Mg8LZPcW/TsW/sNOwRsK8VjHyeQl3RhmdpIfQ1g5wcnZ1+y8JGZdqNdp6GRa7kLMvV92qcpsosuPOYkfiRtjA4gOSztXjtjIJ2x2KI3dyTtmAZ1ThWtrBjnWHdKCar/PHafZqq85KUPw/7WCLiAKdSf7HK1uBuAqCNXlWgFUMSArEoO2P9dcQftRUbK40qs86SUgQ+5kcGlqXFHEndNHWkhyfO8MgXBjp627D2/369pD370OS/YImcE38kLGgC66Eob8EOqa7M5R+ZL6TTpbn2Sauip823HURXuHV8UzgdBX6PfklyhyjZz3SNCrSS+vcRVRJpA7uZ9vyzmDxXZsOvpC7uFCntnEWuzFR/1QzJaIEiHKjwItpDZ3g/DUccblc4O+cp6vO603RNA4/ck0rz+J9AvY/QNLNuKa08yauZAQNuqwgBmZBGt6qQQfqYlTmVT8P5A83WBNyAnDeycMYhhff0LO0hfolVEE+lB9TjigI+L5BaRwDaEc4ZoXSalXeHBf+HrtSa26f0DHUdyRDMoDM8ipXZK1Wo4blIndJH13EvwzcNOiuea0hFCLfwmLxCO0zDzla6MWpu+wkLAt9euSnF72HjUHeFfdCFWgb62we67+BIeH5U
 3dvH0NfE
 7Y2ptWu93xbqnR4YkJKcI385otiQsyZD0M2zv1UtRFV9e/H5HiiZaz8u3YbCf/1O7js1k3NLYYe66/5QN96FZNo6EEglS9RnxAzSDwdV8g74TJFAyrdwBcKZICJqss7Hejmz3WfUD1zlB2NjJ5UTedC9Lnyc42dUqo1WW3B1oPUQj+5wB0pOmjZL2+D74eXyd8ddUH6KJecPcvsXAHzl4AZDOBLX6zQZhfHhRGuDnDTiF3dUof+YNmOptB1zH2FJbUx4h2UJLMG2ENUyEA14F889JQdujlLpoMpEtPW/WxybqUmfSYJTKApQLpo88p/YVaOZnUazd17Nhz1lRqAdAsjKQNvI1IEmpHRqQT3y7HqH4zeZyienAS2+8Z8tK/W8JbrN+vdMyuly8/BObrsrz/F3Q7MEwZD4ttjPjHjCmLOl1wShaLV03c5f2hjxOfaGuVw6YIOtxuibZVOc6ywkK6yyi7GTaageVJmcuqQfFGOQT58Cqy3d7v26xJz32BXCaYdbd8mMGVqC+Wrxn3KOlQaLh9o4KV+M00h3/Kpz44vBJAyxbhZMMHnPSrOOaFlKo8ybKP9BQ9inTr17PoJ//ESlg760fNDD/X8cftrNJiOTyZ+U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Hi Andrew,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-unstable
head:   975abc6aeb25995e4f55de6872f055e66734b2c6
commit: 2635f7837b5579df5ea57ff08212a92b80a17fc3 [180/211] userfaultfd: fix lost wakeup after UFFDIO_WRITEPROTECT unprotect
config: loongarch-randconfig-2002-20261215 (https://download.01.org/0day-ci/archive/20261216/20261216011337.EDzg1tQT-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216011337.EDzg1tQT-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216011337.EDzg1tQT-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_get+0x144 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_get+0x158 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_get+0x178 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_get+0xc0 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_get+0x104 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_get+0x168 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_get+0x19c (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_get+0x1fc (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_get+0x23c (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_get+0x294 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_get+0x2c8 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_get+0x2f8 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_del+0x88 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_del+0xe0 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_del+0x118 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_del+0x164 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_del+0x178 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_del+0x19c (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_del+0x1d4 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_linkprop.isra.0+0x74 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_linkprop.isra.0+0xe8 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_linkprop.isra.0+0x1e8 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: validate_linkmsg+0x88 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: validate_linkmsg+0xec (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: validate_linkmsg+0x144 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: validate_linkmsg+0x180 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: validate_linkmsg+0x1c4 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: validate_linkmsg+0x214 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_create_link+0x150 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_create_link+0x194 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: do_setlink.isra.0+0xb14 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: do_setlink.isra.0+0xbf4 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: do_setlink.isra.0+0xc94 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __rtnl_newlink+0xb0 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __rtnl_newlink+0x360 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_del+0x80 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_del+0xdc (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_del+0x13c (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_del+0x188 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_del+0x1e0 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_del+0x21c (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_del+0x284 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_add+0x68 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_add+0xb8 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_add+0xfc (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_add+0x140 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_add+0x174 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_add+0x1bc (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_add+0x1fc (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_newlink+0x1a0 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_newlink+0x4f0 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_setlink+0x88 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnetlink_rcv_msg+0x318 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_dellink+0x7c (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_dellink+0xe8 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_stats_get+0xc0 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_stats_dump+0xa0 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_stats_set+0x88 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_stats_set+0xcc (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_stats_set+0x114 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_getlink+0x88 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_getlink+0xc4 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_getlink+0x148 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_getlink+0x208 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_getlink+0x2a8 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_dump_ifinfo+0xa8 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_dump_ifinfo+0x10c (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_dump_ifinfo+0x154 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_dump_ifinfo+0x1f0 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_dump_ifinfo+0x470 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_dump_ifinfo+0x590 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sk_msg_func_proto+0x124 (section: .text) -> audit_backlog_limit_set (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sk_msg_func_proto+0x1c4 (section: .text) -> .LVL17 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sk_msg_func_proto+0x1e4 (section: .text) -> .LVL18 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_btf_struct_access+0x20 (section: .text) -> .LVL19 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_btf_struct_access+0x24 (section: .text) -> .LVL20 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_btf_struct_access+0x38 (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_btf_struct_access+0x70 (section: .text) -> .LVL19 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_btf_struct_access+0x74 (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_get_skb_set_tunnel_proto+0x8 (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_get_skb_set_tunnel_proto+0x3c (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_get_skb_set_tunnel_proto+0x70 (section: .text) -> .LVL1003 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_get_skb_set_tunnel_proto+0x78 (section: .text) -> .LVL1004 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_get_skb_set_tunnel_proto+0xa8 (section: .text) -> audit_watch_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_get_skb_set_tunnel_proto+0xb0 (section: .text) -> .LVL1006 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x14 (section: .text) -> .LVL1007 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x18 (section: .text) -> .LVL1009 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x2c (section: .text) -> audit_backlog_limit_set (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x3c (section: .text) -> .LVL1011 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x5c (section: .text) -> lockup_detector_retry_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x8c (section: .text) -> lockup_detector_check (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0xac (section: .text) -> .LBI5430 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0xbc (section: .text) -> .LBB5430 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x11c (section: .text) -> .LVL1048 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x16c (section: .text) -> cgroup_v1_proc (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x17c (section: .text) -> .LBB5439 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x1ac (section: .text) -> .LVL1053 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x1bc (section: .text) -> .LVL1055 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x1cc (section: .text) -> .LBB5443 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x1fc (section: .text) -> .LBI5444 (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x20c (section: .text) -> watchdog_hardlockup_probe (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x23c (section: .text) -> .LVL1059 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x24c (section: .text) -> .LBI5426 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x25c (section: .text) -> .LBB5426 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x28c (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x29c (section: .text) -> .LBI5433 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lwt_xmit_func_proto+0x44 (section: .text) -> .LVL1040 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lwt_xmit_func_proto+0x68 (section: .text) -> nosoftlockup_setup (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lwt_xmit_func_proto+0xc4 (section: .text) -> .LVL1042 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lwt_xmit_func_proto+0xe4 (section: .text) -> lockup_detector_delay_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lwt_xmit_func_proto+0x104 (section: .text) -> .LVL1044 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lwt_xmit_func_proto+0x124 (section: .text) -> .LVL1051 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lwt_xmit_func_proto+0x144 (section: .text) -> .LVL1052 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lwt_xmit_func_proto+0x164 (section: .text) -> softlockup_panic_setup (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lwt_xmit_func_proto+0x184 (section: .text) -> lockup_detector_delay_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tracing_iter_filter+0x14 (section: .text) -> .LVL19 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tracing_iter_filter+0x34 (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tracing_iter_filter+0x78 (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tracing_iter_filter+0x94 (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xdp_btf_struct_access+0x20 (section: .text) -> .LVL19 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xdp_btf_struct_access+0x38 (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xdp_btf_struct_access+0x70 (section: .text) -> .LVL19 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_skb_set_tunnel_opt+0xc0 (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_skb_set_tunnel_opt+0x1a8 (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_skb_set_tunnel_key+0x1c (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __bpf_redirect_no_mac+0x218 (section: .text) -> .LBB3617 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_prog_create_from_user+0xb8 (section: .text) -> .Lpcadd_hi26 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __get_filter+0xd8 (section: .text) -> .Lpcadd_hi26 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sk_get_filter+0x118 (section: .text) -> .Lpcadd_hi26 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_ifconf+0x4c (section: .text) -> .Lpcadd_hi26 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_set_hwtstamp+0x84 (section: .text) -> .Lpcadd_hi26 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_set_hwtstamp+0x238 (section: .text) -> .Lpcadd_hi26 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_ifsioc+0x7a4 (section: .text) -> .Lpcadd_hi26 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_nl_read_rxq_bitmap+0x7c (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_nl_napi_fill_one+0x124 (section: .text) -> .LBI3602 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_nl_bind_rx_doit+0xd0 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_nl_bind_rx_doit+0x350 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_nl_bind_tx_doit+0x178 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_nl_bind_tx_doit+0x240 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_nl_queue_create_doit+0x134 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_nl_queue_create_doit+0x2c4 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_nl_queue_create_doit+0x590 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_phys_is_visible+0xc (section: .text) -> .LVL5730 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_phys_is_visible+0x44 (section: .text) -> .LVL5731 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_phys_is_visible+0x84 (section: .text) -> .LVL5734 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: net_initial_ns+0xc (section: .text) -> .LVL5735 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_uevent+0x20 (section: .text) -> .LVL5739 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_uevent+0x24 (section: .text) -> .LVL5740 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_uevent+0x4c (section: .text) -> .LVL5742 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_uevent+0x50 (section: .text) -> .LVL5755 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: carrier_down_count_show+0x24 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: carrier_down_count_show+0x28 (section: .text) -> .LVL5758 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: carrier_up_count_show+0x24 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: carrier_up_count_show+0x28 (section: .text) -> .LVL5760 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_proto_down+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_proto_down+0x18 (section: .text) -> .LVL5761 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_napi_defer_hard_irqs+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_napi_defer_hard_irqs+0x18 (section: .text) -> .LVL5763 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_gro_flush_timeout+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_gro_flush_timeout+0x18 (section: .text) -> .LVL5764 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_tx_queue_len+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_tx_queue_len+0x18 (section: .text) -> .LVL5766 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_flags+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_flags+0x18 (section: .text) -> .LVL5771 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_mtu+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_mtu+0x18 (section: .text) -> .LVL5772 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: carrier_changes_show+0x34 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: carrier_changes_show+0x38 (section: .text) -> .LVL5785 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: operstate_show+0x28 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: operstate_show+0x2c (section: .text) -> .LVL5786 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: operstate_show+0x40 (section: .text) -> .LVL5787 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: operstate_show+0x44 (section: .text) -> .LVL5788 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: operstate_show+0x48 (section: .text) -> .LVL5792 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: operstate_show+0x4c (section: .text) -> .LVL5798 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: testing_show+0x18 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: testing_show+0x1c (section: .text) -> .LVL5824 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dormant_show+0x18 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dormant_show+0x1c (section: .text) -> .LVL5826 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_link_mode+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_link_mode+0x18 (section: .text) -> .LVL5827 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_addr_len+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_addr_len+0x18 (section: .text) -> .LVL5828 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_addr_assign_type+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_addr_assign_type+0x18 (section: .text) -> .LVL5830 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_name_assign_type+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_ifindex+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_dev_port+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_dev_id+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_type+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_group+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tx_timeout_show+0x1c (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ifalias_show+0x5c (section: .text) -> .LVL5792 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: iflink_show+0x30 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: of_find_net_device_by_node+0x10 (section: .text) -> .LVL6074 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: of_find_net_device_by_node+0x1c (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_class_create_file_ns+0x10 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_class_remove_file_ns+0x10 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netstat_show.isra.0+0xf8 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_queue_namespace+0x1c (section: .text) -> .LBB20060 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rx_queue_namespace+0x1c (section: .text) -> .LBB20060 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rx_queue_get_ownership+0x28 (section: .text) -> .LBB20060 (section: .init.text)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

