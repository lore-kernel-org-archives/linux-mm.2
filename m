Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 18065606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aVELk8/H
Received: by kanga.kvack.org (Postfix)
	id 398F06B05D3; Thu,  3 Dec 2026 10:16:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3498B6B05D4; Thu,  3 Dec 2026 10:16:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 25EC86B05D5; Thu,  3 Dec 2026 10:16:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F30906B05D3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:16:14 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8799B40742
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:16:14 +0000 (UTC)
X-FDA: 85503022668.17.1BC25F5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	by imf27.hostedemail.com (Postfix) with ESMTP id 13D2B40010
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:16:11 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="aVELk8/H";
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf27.hostedemail.com: domain of lkp@intel.com designates 192.198.163.19 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796310972;
	b=ZYkIVB4eKZMzQI4HDD0umjDbQOCv7FqegeXmd7+GQCkF5KUI5GfsdUHQ06tOHB3TRVJycz
	IhUypHgAFGtxj/qkGvJx9G044hWvri9SuS3Cfb8jcItAfLCND5FkFGiPZOEHLo/EmdTxnx
	1t8NhzDt0WvGMmDe3d2nB8zctKTFUho=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796310972;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=JJl65KXW8sqOchP2+iX/IRbWpc9NZK6yhAZpyxAU+DM=;
	b=QNaR5GNsWsA03h4+Nu3UuGc7M1RZgg6fdz2v/sunThDuaSzV4uOR9fUG3LQhilZ19Vc+X+
	798zBXdYGVfyo6QKilnbss9eWLW/8iuuzTU9D/nkdPORmhQvmqmUTUbIOZIarbOtE0iKtY
	SkBlObFeJZAgtzyoVnWnqXskv7cDJ74=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="aVELk8/H";
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf27.hostedemail.com: domain of lkp@intel.com designates 192.198.163.19 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796310973; x=1827846973;
  h=date:from:to:cc:subject:message-id;
  bh=JJl65KXW8sqOchP2+iX/IRbWpc9NZK6yhAZpyxAU+DM=;
  b=aVELk8/HuZiqzNAssepEtsZbDS4KYEXN8qvqTHl6hEXLG0bEJxfKu4v3
   i54xv9fzGee3uOvZuvWnx1VlrNJ0wPxtMNkSc8tkVsvzTBhCd6alot9Rz
   EFa/EJ8H/KWKTjb6av+uBop3zfIPSw5fTjRpZwNHS+5TaVHDVXhQN0KVv
   qSjSpBxSowFjbQxOLd/3AX5hR5PtRvyqgD+5uKnETp3+X/6QHdYdjWOOc
   VOZ9PuzdEaqnsqQBhZDenDAg1A8BM6IN1FHOzbIpgItrkkWigGtEKJESn
   TiAMiZh4hDj1vizDMDWFDLzrH9NsmPSPGhQW5N8+Uf9UczJrq/GZ1tjn4
   A==;
X-CSE-ConnectionGUID: 8P4VfXd1RyGV+HsCfxD+IQ==
X-CSE-MsgGUID: v1bdVeoTSa60ucgltWDMWg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5291574"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5291574"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 07:16:11 -0800
X-CSE-ConnectionGUID: s+jFLXLpQmSnHX/3ozjCoA==
X-CSE-MsgGUID: zHjmM+TzQlOBun1HHIsXPQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13668734"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 03 Dec 2026 07:16:08 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ8XW-000000003ne-0vzy;
	Thu, 03 Dec 2026 15:16:06 +0000
Date: Thu, 03 Dec 2026 16:15:41 +0100
From: kernel test robot <lkp@intel.com>
To: Arnd Bergmann <arnd@arndb.de>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Nathan Chancellor <nathan@kernel.org>
Subject: WARNING: modpost: vmlinux: section mismatch in reference:
 show_flags+0x18c (section: .text.unlikely) -> initcall_level_names (section:
 .init.data)
Message-ID: <20261203161257.Vzx7Ez60-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Rspam-User:
X-Stat-Signature: kfoymxyxhorj1x8oiux9boy9d64934fz
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 13D2B40010
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796310971-463579
X-HE-Meta: U2FsdGVkX184Mtfs3gGY6xgBz/UHkBGGPvvwjgJALgnuTatFcXGAw/GaSsFShN89zsyeISbMUOWCWrXEqjYxlaf+11pQoDm7RcZbIIU1rtOzH2V9Re73rh3BMOLUWgn+Qli0CHFqBWHq4FcatmGyGhD4fpIRDIYQlxdz+S9z8eRdAeYo8kjAZ139YiXq/62bKRNcjvH6c1/o999Rj80GBnqV2FV1nEG7LfyWtuE/lZauIfYAmrCauILEI0VIzsAiv7mOh4G3IjetK5L8/wvmqOMD5QIAxuPAIU068fqjHArFWeXx8i7cxssZLqEe7pQMUjvDeWvDj2mBL2Q8jGwm9kZ1MXhRlZCB5Lx5+ithm1WEHopHiEn9u/PVbuapEkrrPYtcQN+PeDBXbX+qlZkGZ9369wJJdYzfI/fmsU9KZJiJys7qGg29RBTL1lO8zYOX0bCYGaiGylu/T8BnmVr7YS0FqEh22G7dWOC/VRDz/myS+53JSOoiomzQbVxiqzQDcWMyL3qYuOSDLutG16mh+RUMvjMpAvRrCoSuyOWEjh71J00P5PbzTgLRjEzE7xcMKZIlQQ4d0boyRnjqSekR7tKg5BdZluyhEMbbxnkJlOM/oMtZiqhsIBe3Zkw5l1V0JHf0qLuUZWlpn4qkB22JgZAzxPGYJ7WxoiYfshDTlqd6Yw4M5MtvaOabAL4666VfRr2aLHUL491PAkszZH6kYdQNPX7dvhepRC+Esxtsn5r7L+axrpgWu5en1M7C2mNt0jQl3dWXpFGkUdPi06MyV7BkAEaycY0PMZ8aFvFDo9KUF+Bt4ej/D0htztjsvO8RAIpRHmpIoaYOE80fJbpb4zjBqSu0XRyM/LXCHK9gHiqbH54gsFhmjC4CAqQzRNj/oPXOkzYwmr1YTCrEhiV2TPJmckMV85+kr6Sq3+Ql+GHRg+dX/WuRrQ6hEaAiFJf7t4eSbhkUBY23lbUyVE6
 uU0zrC+3
 +UHYP8CNw5tCv9HlohLF8F8jbwd120tu3EosKCKAl8VD6iGjF9M9QWvQyHAFqtujdgGVXqHAUoSUL2vjhr0BhNqEVuSAcHapOfMQ8RMVkHDxY627q51vmQ7EFLht91W0HalemIJGUBV1/ZV50WT02QynAuHrzrnAf2/E8PIPxf2IU3Ra/k/98nE8EpuseOwqGsGVIS19Fzjktr9CaiPSHJpMyWB2uGmvg0bTWrNizxuCFfqTK+ARoRwFNYB496nTB/IFELH3VDuO5EQkJZWJZ9DNBtriY/kGZLuQZl17eBwK1wg142KD7tfT4u7LzXhW7sVIMyHPpb6RzbZ+/aPBxw6aUWZquvTa/uVvb0ZB/xO04trzW0N8dgCDS9lMhpsysw+YIu22yIsUUoHTZ4hG2bf5lL7iK7cYsjcoSRVT6M9StTZqgqXg0jsJjmrefo/WAGlcLG5+PdBuqI56lUKLUV1sYHYbvXllleDuY3y8Lri/jHHstkocaaeW4XEjTZyqYpgRRni2mJwqkQFYmdtzKkiw0OlcGSZiIzRYtgUhRLtisSuU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Hi Arnd,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 94bfc7f3b0c7c33331ba4ff6cc64ff309dfcbce8 err.h: use __always_inline on all error pointer helpers
date:   6 months ago
config: xtensa-randconfig-r2307-20261202 (https://download.01.org/0day-ci/archive/20261203/20261203161257.Vzx7Ez60-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 14.4.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203161257.Vzx7Ez60-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 94bfc7f3b0c7 ("err.h: use __always_inline on all error pointer helpers")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203161257.Vzx7Ez60-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

WARNING: modpost: vmlinux: section mismatch in reference: strcpy.isra.0+0x14 (section: .text.unlikely) -> initcall_level_names (section: .init.data)
>> WARNING: modpost: vmlinux: section mismatch in reference: show_flags+0x18c (section: .text.unlikely) -> initcall_level_names (section: .init.data)
>> WARNING: modpost: vmlinux: section mismatch in reference: show_flags+0x190 (section: .text.unlikely) -> set_reset_devices (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __trace_event_discard_commit+0x43c (section: .text.unlikely) -> initcall_level_names (section: .init.data)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

