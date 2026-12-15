Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F0C88606A332
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 18:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RreZJlzq
Received: by kanga.kvack.org (Postfix)
	id 046F86B05B2; Tue, 15 Dec 2026 13:50:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F3A946B05B3; Tue, 15 Dec 2026 13:50:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E4FF06B05B4; Tue, 15 Dec 2026 13:50:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 82AC36B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:50:19 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C63CA407E5
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 18:50:18 +0000 (UTC)
X-FDA: 85547107716.06.E8093CA
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	by imf27.hostedemail.com (Postfix) with ESMTP id 014E740005
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 18:50:15 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=RreZJlzq;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf27.hostedemail.com: domain of lkp@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797360617;
	b=Gm2n2gHkx9Uu4DjCO3kG3l3P6jafvZMy7gTk8fK1h/iIPV5VoaJ3ofzXUU9D48oQGREfyr
	RiZJDfcqs3F7sqmjxwAjMuRtNWw2UIIrPFcKqW2SwRZfYOriJ16GyQu7pC563NOTRCxvkc
	qWh7zuX39B7EjKw82gXMu9NthfTqFhk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797360617;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=cLp9UG3/+ZONSPTmm6FATkhgXd7mCscfQTng+NqpUho=;
	b=8ftS5LdUEZKtKmOcB0e2vdJJiN6J6QEyhjJnyRrQqSxDQKrmukysEdKzF1G55h05dquLqz
	n4nSkjJFBXDFqKbXLKPDvD7Ffj6yLkVAW8hAey5Os4zRWMdcsY6pmfThB0EFAOki1pQWPn
	cJy+F/YMsiWzP2Qpp1yKojdDqHh3zAI=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=RreZJlzq;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf27.hostedemail.com: domain of lkp@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797360616; x=1828896616;
  h=date:from:to:cc:subject:message-id;
  bh=cLp9UG3/+ZONSPTmm6FATkhgXd7mCscfQTng+NqpUho=;
  b=RreZJlzq+1aPO7EfPI3R4BOPOzdJPw+IsIBXbmdHjgOEmAfZ9lKrvY/k
   7EmHiaE4ZrPNl2TZwzRxTNKw0AuC94wEgMHGUZTJBwe6bKFzRhr/Ua5tX
   cnlLdWA8t0ZIm8aoRZ+hahVqCGpahJSGsYxkjqVJOucsBP9kWRg9LBlcE
   Scuow0WzIG5HdTqNZZytdxm3k6h7S83SfHKxsHn88kEfCGCTlhqdoxJ9D
   4Uw17UVaFPnzFD8s7W+koH+2pWd1jIvqxIh3WpQHKEqYt1vGZe4rux37w
   YeWt5LEpiixI/ekSsOQr3waa2+4FIRNKtTempQIYHq2fSCBDjhBgZ6dOf
   w==;
X-CSE-ConnectionGUID: bgrBfc10QnyV/eJ06X2T7g==
X-CSE-MsgGUID: JM99sHpdS0CYMzaRSz4+1w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6452488"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6452488"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 10:50:15 -0800
X-CSE-ConnectionGUID: Wtv7Of/gShCB5JEDLEss0g==
X-CSE-MsgGUID: IIG2LfxsSq+uCols8aUljg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17338017"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 10:50:12 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdXbF-000000003Nt-3756;
	Tue, 15 Dec 2026 18:50:09 +0000
Date: Tue, 15 Dec 2026 19:50:05 +0100
From: kernel test robot <lkp@intel.com>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: oe-kbuild-all@lists.linux.dev, David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org,
 "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Subject: [akpm-mm:mm-unstable 174/211] WARNING: modpost: vmlinux:
 section mismatch in reference: tc_cls_act_func_proto+0x3c (section: .text) ->
 hung_task_init (section: .init.text)
Message-ID: <20261215194853.JJ9WajCp-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Stat-Signature: zazjupxxzweokhbazkd73anmcp7me31r
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 014E740005
X-HE-Tag: 1797360615-915842
X-HE-Meta: U2FsdGVkX18P7AChF8ipnmzgW4sAS0VJDHmBdn6pySddUr3cEu3tvMWuzEsCGHKpVsqREyvyM71soUXGDYXkQ+tf9/UJb3k4x4FmyIlAsjd27wNAuynBgZ3w0OdrjJXclQ3oD5qQLYK6Nc7OUcs/B9jNko92CAAiSSjTJu4lrYuArd+Bt/SmxA4j5LKFo5XlrTRp9sNGGNf6tv0Awo8jW1GxSIY/L9w7TNNXWuk5v6AGnOXIOfe1g/Nb8YkgxKhNwoJivRVDcklt8U2fZDH4oIoOHxn+tqUP0lj0BG+SWscnBift31NxK66C15nC5+YcTSXR58cVQSw5ri1F4nHg9FXKtvCQ7UGa68Y2Q7ld5S7KlrbA3Nh5iEL+8ixXumBT2ta/f8KBh0NKdjjII8M/QZgq/RZdb0y2gzTzrH3PcD+Tu6kmxtuVj7D4N//e6DQycGrnQ1iy1DSMNm9rqIadP8eIo3AMzNZdy+qG031Nz1WypnknIbYk81XG26CI9E6n1ld+hioXvr5lFSldKRD+5UJ1oNU01cJSYD40MiHQML+zff5fZlhhFehWPYaRyoapaNXAjo5FhuZJtY6Y1awShAQJBRbL+6YkR78p174ZmvGisGT6FiPWABwjq0hrxTKTMwImwQ13MzHReSqG3g/XlWxu93gPlbkIOk9iXuVKaBsyqC4NxGjyEo0LnCwB8AuufoHSgTY5JJqn3xdpy0hhsb3m2sTUZ5wkRFJT1M8bmlHDWWwY4eGYzJ/cd2eK0jlWzAeB+fG5WJ1R4G76E4n9AIs3HYOoKoBhet4j0h7/bKpOrA84TyVXnZ/kaX4VHCxiIJykgT+/wY2dYbV+B7J/IK+iHugWdVegQjmKSIPUwTgrlUD/Tauc/S9+AhpqqoDOi14y5kstBsdv93cU4/Ds50G/6ZM2JwmatrmXvT6MmiCZUwISAuz5Qb3qfV6y835TVWw4Q2bXB93QXWDlaD+
 BeRf98FY
 6mmFbCpvqGEWHs9X/attLIPvr1HsUaJVxRinFPWPTfXwsVWjBtJv+EqGHWpmHGWWAV6ugOgL+3QeQ7kkKJgjLnKXYTaRuct6GkfPdpiGdpVmSJnmDkAxsTP1hT8KdIz7VTqUK4aXY4VtDmKykVYWT4yP/u5AohMC0nmkEIsP1fCO98UVPzJNyzCtt0W4lkOlRGeBheIO1hekQFaTIOUCgaORzYg+YMXwK9RooY/CygcVK3XxRZae3WY9wABR2l+xK4ozM5kt3vjF/feCzQAqsdRFMUGeTomMCVhpnvnCG5sPR/Ui21A9tW9DVa76mHbtjtJ/82SR76XbxTjPDLAm3qJ2Xbmde7eYc3D6wuIGxDu3/UwFWjOnsKWJ1VxIYOYnJBUGowzIFcIq00rtObLrXz3N3yVepn5f26mR+L6twdS/McYQzspYyoUzH9BGxrYhCpGUaQvzUrbSxV9sl0qB1iVOkpLg7ckYeiY7J1rDdtW1RyfBBJfjLj0KVqzrJb+3W9emeKPVkn5judQzbii9JWvXBDklvvH1vxpFx2tfzhsC+HhtwUiyvj7vqSLfH5L3dJsT3HHG1HINQPiVSuaT78QLvzZ0SKeU7eyDJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-unstable
head:   975abc6aeb25995e4f55de6872f055e66734b2c6
commit: 187ac67229d69ddb39d773c66a7f36d86d31ec86 [174/211] mm/vmalloc: acquire init_mm write lock in vread_iter()
config: loongarch-randconfig-2002-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215194853.JJ9WajCp-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215194853.JJ9WajCp-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215194853.JJ9WajCp-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

WARNING: modpost: vmlinux: section mismatch in reference: rtnl_stats_get_parse+0x108 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_stats_get_parse+0x1a8 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_add+0x60 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_add+0xbc (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_add+0xf8 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_add+0x144 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_add+0x158 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_add+0x178 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_get+0x68 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_get+0xbc (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_get+0xf8 (section: .text) -> .LBI3713 (section: .init.text)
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
WARNING: modpost: vmlinux: section mismatch in reference: sk_msg_func_proto+0xe4 (section: .text) -> .LFB7518 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sk_msg_func_proto+0x164 (section: .text) -> .LVL17 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sk_msg_func_proto+0x184 (section: .text) -> .LVL18 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sk_msg_func_proto+0x1c4 (section: .text) -> .LVL19 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sk_msg_func_proto+0x1e4 (section: .text) -> .LVL20 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_btf_struct_access+0x20 (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_btf_struct_access+0x38 (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_btf_struct_access+0x70 (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_get_skb_set_tunnel_proto+0x8 (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_get_skb_set_tunnel_proto+0xc (section: .text) -> .LVL1003 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_get_skb_set_tunnel_proto+0x3c (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_get_skb_set_tunnel_proto+0x40 (section: .text) -> .LVL1004 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_get_skb_set_tunnel_proto+0x70 (section: .text) -> audit_fsnotify_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_get_skb_set_tunnel_proto+0x78 (section: .text) -> audit_watch_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_get_skb_set_tunnel_proto+0xa8 (section: .text) -> .LVL1007 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_get_skb_set_tunnel_proto+0xb0 (section: .text) -> audit_tree_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x14 (section: .text) -> .LVL1010 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x18 (section: .text) -> audit_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x3c (section: .text) -> hung_task_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x6c (section: .text) -> .LBB5429 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x8c (section: .text) -> lockup_detector_check (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x9c (section: .text) -> lockup_detector_setup (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0xfc (section: .text) -> .LVL1048 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x13c (section: .text) -> .LBI5439 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x154 (section: .text) -> .LBB5439 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x18c (section: .text) -> .LVL1053 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x19c (section: .text) -> audit_backlog_limit_set (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x1ac (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x1dc (section: .text) -> utsname_sysctl_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x1ec (section: .text) -> .LBB5444 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x21c (section: .text) -> .LVL1059 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x22c (section: .text) -> lockup_detector_setup (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x23c (section: .text) -> pid_namespaces_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x26c (section: .text) -> .LBB5428 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x27c (section: .text) -> .LBI5433 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lwt_xmit_func_proto+0x24 (section: .text) -> .LVL1040 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lwt_xmit_func_proto+0x28 (section: .text) -> .LVL1041 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lwt_xmit_func_proto+0x44 (section: .text) -> .LVL1042 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lwt_xmit_func_proto+0x68 (section: .text) -> kernel_softlockup_sysfs_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lwt_xmit_func_proto+0xc4 (section: .text) -> .LVL1044 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lwt_xmit_func_proto+0xe4 (section: .text) -> .LVL1051 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lwt_xmit_func_proto+0x104 (section: .text) -> .LVL1052 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lwt_xmit_func_proto+0x124 (section: .text) -> cgroup_no_v1 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lwt_xmit_func_proto+0x144 (section: .text) -> .LVL1060 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tracing_iter_filter+0x14 (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tracing_iter_filter+0x34 (section: .text) -> .LVL21 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tracing_iter_filter+0x78 (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tracing_iter_filter+0x94 (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xdp_btf_struct_access+0x20 (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xdp_btf_struct_access+0x38 (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xdp_btf_struct_access+0x70 (section: .text) -> audit_enable (section: .init.text)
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
WARNING: modpost: vmlinux: section mismatch in reference: netdev_phys_is_visible+0x8 (section: .text) -> .LVL5731 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_phys_is_visible+0xc (section: .text) -> .LVL5734 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_phys_is_visible+0x40 (section: .text) -> .LVL5731 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_phys_is_visible+0x44 (section: .text) -> .LVL5735 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_phys_is_visible+0x80 (section: .text) -> .LVL5731 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_phys_is_visible+0x84 (section: .text) -> .LVL5739 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: net_initial_ns+0xc (section: .text) -> .LVL5740 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_uevent+0x20 (section: .text) -> .LVL5742 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_uevent+0x24 (section: .text) -> .LVL5755 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_uevent+0x4c (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_uevent+0x50 (section: .text) -> .LVL5758 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: carrier_down_count_show+0x24 (section: .text) -> .LVL5760 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: carrier_down_count_show+0x28 (section: .text) -> .LVL5761 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: carrier_up_count_show+0x24 (section: .text) -> .LVL5760 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: carrier_up_count_show+0x28 (section: .text) -> .LVL5763 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_proto_down+0x14 (section: .text) -> .LVL5760 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_proto_down+0x18 (section: .text) -> .LVL5764 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_napi_defer_hard_irqs+0x14 (section: .text) -> .LVL5760 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_napi_defer_hard_irqs+0x18 (section: .text) -> .LVL5766 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_gro_flush_timeout+0x14 (section: .text) -> .LVL5760 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_gro_flush_timeout+0x18 (section: .text) -> .LVL5771 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_tx_queue_len+0x14 (section: .text) -> .LVL5760 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_tx_queue_len+0x18 (section: .text) -> .LVL5772 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_flags+0x14 (section: .text) -> .LVL5760 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_flags+0x18 (section: .text) -> .LVL5785 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_mtu+0x14 (section: .text) -> .LVL5760 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_mtu+0x18 (section: .text) -> .LVL5786 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: carrier_changes_show+0x34 (section: .text) -> .LVL5760 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: carrier_changes_show+0x38 (section: .text) -> .LVL5787 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: operstate_show+0x28 (section: .text) -> .LVL5760 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: operstate_show+0x2c (section: .text) -> .LVL5788 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: operstate_show+0x40 (section: .text) -> .LVL5792 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: operstate_show+0x44 (section: .text) -> .LVL5798 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: operstate_show+0x48 (section: .text) -> .LVL5824 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: operstate_show+0x4c (section: .text) -> .LVL5826 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: testing_show+0x18 (section: .text) -> .LVL5760 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: testing_show+0x1c (section: .text) -> .LVL5827 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dormant_show+0x18 (section: .text) -> .LVL5760 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dormant_show+0x1c (section: .text) -> .LVL5828 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_link_mode+0x14 (section: .text) -> .LVL5760 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_link_mode+0x18 (section: .text) -> .LVL5830 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_addr_len+0x14 (section: .text) -> .LVL5760 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_addr_assign_type+0x14 (section: .text) -> .LVL5760 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_name_assign_type+0x14 (section: .text) -> .LVL5760 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_ifindex+0x14 (section: .text) -> .LVL5760 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_dev_port+0x14 (section: .text) -> .LVL5760 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_dev_id+0x14 (section: .text) -> .LVL5760 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_type+0x14 (section: .text) -> .LVL5760 (section: .init.text)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

