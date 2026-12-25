Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6A0C8606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 15:37:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O+TFUnk5
Received: by kanga.kvack.org (Postfix)
	id 20BA76B05B2; Fri, 25 Dec 2026 10:37:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1BBF06B05B3; Fri, 25 Dec 2026 10:37:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0D19B6B05B4; Fri, 25 Dec 2026 10:37:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E38266B05B2
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 10:37:55 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 52240C0158
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 15:37:55 +0000 (UTC)
X-FDA: 85582910910.24.F3AE2D2
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	by imf12.hostedemail.com (Postfix) with ESMTP id C65954000E
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 15:37:52 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=O+TFUnk5;
	spf=pass (imf12.hostedemail.com: domain of lkp@intel.com designates 192.198.163.8 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798213073;
	b=fgYIR8282NMnNcmbPI/BK1LJyBkVWNhJQXQkoHTDlPzhW7KOZCBYqkViGmfrUGj42tsyEm
	P/KICXU1T/kTGqxn7xwz2JG5H/tXz7hoexh6NNgct5rU3fYajF+XRnxY7/lAqI1zpXqeYz
	LRLMLhDxXNk1Fg0PM+C40XloKqSjn6Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798213073;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=kQES8weB/eVKNuVPvoFaTKEHRt6RFHYyIXonxRMdZ/A=;
	b=pSFoIpf6pfx8r5LkXQBHUvvykBbO8+WfCeap4PfO2JRfdCcO8x7C0cYhaslqrLpYAWgMBW
	snurtjIAnMnQ71L3T9hOIZ/6HAQDRJKoF472l2n8vkPbGx+YW6vgzFffyb2s74sGVYrj9x
	FITcY9ixnTKeIw53PE2fPtdiMhhHOWE=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=O+TFUnk5;
	spf=pass (imf12.hostedemail.com: domain of lkp@intel.com designates 192.198.163.8 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798213074; x=1829749074;
  h=date:from:to:cc:subject:message-id;
  bh=kQES8weB/eVKNuVPvoFaTKEHRt6RFHYyIXonxRMdZ/A=;
  b=O+TFUnk5SY/ELjBbrqtUU+EeMPxZn6a+Pe8bkKWILBBZ9DpMBTBPLJiB
   WJePgqEisPQMg+KjTQF3cBHhCZ+vYcgH6w2zgQmdBg/Em/hjq/pGU1oPb
   /z+5D7quMelxDrVRwV+VfVRnGnsI6TaLHuLGn1vTOjzl5W64/vygnkGOb
   ln3Fwjx5eWPFo/0FYkisijNWllpOZWpWh9l1lRTL3KMzbnKkiY9m7YqIq
   Vh74kIYNWvGc8FWG4xlgEjCq5XeXIjbKwS8gBKHjYbi0Wo1PcBwgjUjuf
   gKbww9BG1CdplBXJmsUcyJu4efluG9oyWHfgeLTE4znVE8jql6qHvGjtB
   A==;
X-CSE-ConnectionGUID: YM4wwpi6TLqfqAHjxOVEMA==
X-CSE-MsgGUID: Wo/kgyclQ86HF0U5e5MpKA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7173290"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7173290"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 07:37:51 -0800
X-CSE-ConnectionGUID: UwXFjWLBS7CHlYN1wXbCAA==
X-CSE-MsgGUID: cMZr1CudRFmDqeYLvajLpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="16389121"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 25 Dec 2026 07:37:49 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh7MZ-000000002Sl-05aP;
	Fri, 25 Dec 2026 15:37:47 +0000
Date: Fri, 25 Dec 2026 16:37:25 +0100
From: kernel test robot <lkp@intel.com>
To: "Levin, Alexander (Sasha Levin)" <alexander.levin@verizon.com>
Cc: oe-kbuild-all@lists.linux.dev, Mark Brown <broonie@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>
Subject: [himanshujha199640-next:pr/1 6598/6703] warning:
 (FAULT_INJECTION_STACKTRACE_FILTER && ..) selects FRAME_POINTER which has
 unmet direct dependencies (DEBUG_KERNEL && ..) || ..)
Message-ID: <20261225163101.W8MRlSvk-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C65954000E
X-Rspam-User:
X-Stat-Signature: xxzgonfphptoajnsz6463hazzgyq8xyc
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798213072-473193
X-HE-Meta: U2FsdGVkX1/JApaWU/PFrOZqccCw2c4cq6U455d4MMFZVwn+aL8xX86jgO85TviVwsCxuC0LdVCdPM55VMrJBWEYrrWuSaSVALpfwfyJBVj8AKLxVw0D2WNBelvEzXEFfUJxFHJfyW24vWpYNk6z2IelVYbGGt4+G3tILH4BGBGM4vlZu5vucWAjoYHqS+BsO6tlyHMpNcgd3R61A1AJ/cC1mbHx5/GMQoR5XTRTzhNiRkQQ6bs1b8neW1shqqvQMrRcE0E5TS0+WvOeiRPqpjownJ4P2lfWjXJIrZLn8SANIjdOaOQs3zeNpKaZk27EsDxNq++eKEaNJnvqpGOVmxZ1ESIyw7dho9lylE/FgZZEAruNrmdRAi7YyeYAGzkT6LWlUVJabh2c3kNNAufOvsHWKdLn2WWvuwwK7qZedo5gFc0iJr73KP3W8T77o9o5MpCR6/QUT02HRNmU7idJtbZjIA6QrwpZ7NeOcVS8nHJZubH+7XYT1cU+SdK47xnJhInGhg6x6ybIx6/0v42yw2Ra4ADc0UJqFtgnJW8W2+iyV6DpA+2DcVSr/IdjBwIoAL/ckGWR2J9KqJhRFbKkE96o4DdyKb+AFgfFjkIZFqudtlX5Sz52R/JYW4qedSNpO34fnjx6kDw9010Qn0s3hNMI2WLuUm9NUI1ecyntRloGuRwTmK/XJ+DclOYa0BbySdnxXnODvhx/lesdGg/hXJscsu63Co632ROufg3qLRhyxh1RzWkqCBjBdQ9hL/nSJS06A17OVoOl/8SyGU2Nf9tuBEu7cP8hmKaYinXxhOf8q1J+2d3WNY7XIfCRjvrbOyoTY2+s21+riz+cdwiVdRkujbTAl8ypx6D6n8gDmfUEida6sQ3a1efUIq2TeV0GXE9a/PCSZYqtHtkg6WmwHrLvJtl9ELTXZx4M2GY9GFDx4D9Pr4WSyf5T3hqv1BsazKse6/lDHDpZQ3LH9OD
 GYV0wWF9
 +owK1yq6XM+hkl9n8NPRrJLLoDUazUFIizG0q06ytHj7/JP4HWd4GmWa4IBijDIPglSJbwP9ijQKkf1nI7C/bq29Z5svQXIgO8fAiANrNCB4HBg9l+JOxIfVyXPEbrZKJK9vI+H52QPPJbEmieJOFBklz/6lzym+S6WP0lyHmAXgvZ/68QQNn+GBmo0lf6fBc8AhTDlWChpoz2iZqNUxpSowBzL+PvDtMQONaNYK0KlVzyYyKwOsyKBqv1dWppZobDjOZC4kQkx1k4kMSz7oXSWiStP5twYLuEK+8En/H7U86TrC5tuz4UHLX8mLr/kUc+Yv/7qqdFjknNTDjsXpEGsubHX+4ikWlg9V5ucv3Q5bfRqPcB80vuulOuxdXjJkoznnJKzySTTcM68AXg4fP+fkJYhJsly7ub/eilLNCKtCnFTJhBC0ldM+bpGiCZdrkD/NwVMkzwtAiuhZyeEt24JSQIp97Oed60bVnKSvHOtwY/oPUrDCVeFaWNf+TtbgrHPnB8FMvQx7+2Z2gR4WA8Lp89NrHyYsc/xLri2fQCljdFMo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree:   https://github.com/himanshujha199640/linux-next pr/1
head:   84e5773cd09bf48a2960f0e8372e9eb8e18a307a
commit: 6f5a8511fec16b9e6a9c19f2017015407e391ad1 [6598/6703] kmemcheck: rip it out
config: sparc64-randconfig-2200-20261222 (https://download.01.org/0day-ci/archive/20261225/20261225163101.W8MRlSvk-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 7.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225163101.W8MRlSvk-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225163101.W8MRlSvk-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> warning: (FAULT_INJECTION_STACKTRACE_FILTER && LATENCYTOP && LOCKDEP) selects FRAME_POINTER which has unmet direct dependencies (DEBUG_KERNEL && (CRIS || M68K || FRV || UML || SUPERH || BLACKFIN || MN10300 || METAG) || ARCH_WANT_FRAME_POINTERS || MCOUNT)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

