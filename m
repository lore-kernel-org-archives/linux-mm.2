Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 940F6606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 02:46:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fkfn0K2k
Received: by kanga.kvack.org (Postfix)
	id 4708F6B05B0; Mon, 21 Dec 2026 21:46:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 448696B05B1; Mon, 21 Dec 2026 21:46:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 311EF6B05B2; Mon, 21 Dec 2026 21:46:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 09AF66B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:46:34 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5EA5AA13DF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:46:33 +0000 (UTC)
X-FDA: 85570080666.15.6BB5919
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	by imf29.hostedemail.com (Postfix) with ESMTP id B56DD120012
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:46:30 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Fkfn0K2k;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf29.hostedemail.com: domain of wangyang.guo@intel.com designates 192.198.163.14 as permitted sender) smtp.mailfrom=wangyang.guo@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797907591;
	b=vQdwiToE8QhageRiPBZd72KOOPaQzc+7a4e2qLpH2K824u5gJeTB1pqHR/KnGAf5Ec9TJf
	6U+r+b2lGPFCSr3KRUB2EJj4tnyD+PqLjy7jOISIuBeGCta0w2Nr+IQ0ARIp56Y9lQSEgn
	G4AjDfQlroB5/Xbo6T35uMDjDtukluc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797907591;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Roz4mljNDReKrKpifRgSgspBP3QQjTwtlMTxee+1PZQ=;
	b=XzMimamwqrHRCvg+GOsdSmrUaird0MW1vZjVacztatvoOpj6wWhUwP7TEjb2ktTUy7I90t
	8ApcDcAEWcLoxlpVJeAXLDjChkAKjydnPeqxjYUjniZ0fAEgH6u+7+lzTmpepHHgjHnE/r
	m1lJH19BBHjlXY70BoHAdTLPPc2uhrM=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Fkfn0K2k;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf29.hostedemail.com: domain of wangyang.guo@intel.com designates 192.198.163.14 as permitted sender) smtp.mailfrom=wangyang.guo@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797907591; x=1829443591;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Roz4mljNDReKrKpifRgSgspBP3QQjTwtlMTxee+1PZQ=;
  b=Fkfn0K2kaaxcBCG6Snz5LTpgTnvYTgu0e1WTVt8EGBfdNj3AWolNKKAI
   V5bOxgIUacLfeIsIjOeCWc6Qg2ARI5zs1O3oWD6w6FPPRqeMeIqz4Moqw
   QN9WNk3yXnkwg2gUhFES5Cf9HXgULyl0J6R1AagQKqngTFM85YViYcgqt
   mU/nz+ZbKhAqoGCyipqz25Ah2RItadglijSBdkqQUoQOCIX2FdbJc1Us0
   nM/ocYELOw8dhtR41O/yVSD3kWIDRQrtSttgpcutMkP9nMXYKV31YPAb/
   qHfyj+NcYEgUWeAa1SkcH5jcbkjamzn4n5jDV+AeXrHrE67AvcR+cEVrI
   A==;
X-CSE-ConnectionGUID: W6MkFVAiRSaxTmahYkdXAw==
X-CSE-MsgGUID: 5rWaPU5SScG78BrKP2L40g==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6981018"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6981018"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:46:29 -0800
X-CSE-ConnectionGUID: fqAYafWmSx+TkkBHYftBfg==
X-CSE-MsgGUID: jnJ8I8axQt25C0VoTvcV/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18816329"
Received: from linux-pnp-server-11.sh.intel.com ([10.239.176.178])
  by orviesa003.jf.intel.com with ESMTP; 21 Dec 2026 18:46:25 -0800
From: Wangyang Guo <wangyang.guo@intel.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	David Hildenbrand <david@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	"Liam R . Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Tim Chen <tim.c.chen@linux.intel.com>,
	Tianyou Li <tianyou.li@intel.com>,
	Pan Deng <pan.deng@intel.com>,
	linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wangyang Guo <wangyang.guo@intel.com>
Subject: [PATCH 0/2] mm/compaction: reduce zone cacheline contention
Date: Tue, 22 Dec 2026 10:39:30 +0800
Message-ID: <20261222023932.2685672-1-wangyang.guo@intel.com>
X-Mailer: git-send-email 2.52.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 936ggzbyz9wjm9snku4bfi98cqm8ff69
X-Rspamd-Queue-Id: B56DD120012
X-HE-Tag: 1797907590-344932
X-HE-Meta: U2FsdGVkX1+MCnKHe8USwtIkB5OwKTdb0/S4cv2NAH3gCgaZ+BPXy+sChQoZKCFXBKUW8SWGw+8pjTsyFh09aGsmvy2IVL/eUKNZt2COTSSGQRUNBqXZ7PhaAtSUl2GvJ+5C8stT6dMziXHQVf4+aeMzRb0ffGEIH9Ck4IxYngnpCSU11/Ht50edAwTwYnoKZc2R1X/OkKokpf0yv7cVVud+Ae/wYD+KXldKcgB7mEYOwejiraM2daL5uulekq6EHjSJNwpHiSUbotqs9jHvVBPWRxU0fIiiEv1DTaPfQWiQ4BX/h6xa1OnXLXmjMBbbARHejI+7r0btF2smki2HfSJ5mqEz8Y4nEq9W1+egRqdrq0iW+tzvVjl0rpdrJ8+uhFonutgajHPzWESSlkIf9L4Zb0OEs9tOCDzEyRP2/UYBSuX8KuXwJXmjF+AakQtkShvtOFExYBoolWOwt+owDpR/unOWFaVgHAbVNrNfililbTd9MoJwnnjPHDtAUTWp2Qa9kmPhD18OCksl+ocfKB2h4LD5rziTDjuxqo6K0uEsCWe1ApADDlWBvpjyKkrZP5Xy8X8ttSIX+mKEL2L1oQztELSUGafadXHkHNHQPFosnZoGWysHIwkXaoQbVMiH8BKGhwrllB0hvYjhyIp/szPRaK8TEL2GfF0Ea2M2uYMGFQFmo20RHtpQ070i0opkVXh6mlP/qL7fE5DNQ3lzzl3IBXufCpeUnRdlFeD5YyQYrzAAjrh14tLkAco6ObhKywdgr8YncLy7dMWNc3KKXZ7Pr+uVvIPtMFX+Q/x1K9GtnSaJxZjsLtGldrSoNdL198On4sBSu1fihACe6Ipynn80t0BL919Jkzld5vH8/IJlEjffrvtj6y8AXtZ/cv0+VEpCTqEWRuPqMaU8YWTCjGKI4aCCemUpdsNWGX6F64ec10MRthXr/6B1+oKJ0ytOdJfXLF4uBC4Gt6APHI6
 I/kz82lF
 69zXpOERgW+jAPKkCvzPKS5wk7ITAcNupzMY03bTPZK7E0ZsE7xGme3SGMIPfMMSG0iOErBLRej5UPxkU1uMcaC6hvgZN3kBt7h5DFYmQAXGFRcZs6V+P6l0dW5Iac9G1Lph4pXUiOEFnJqZDZdJlZ53tdTQ2T3ifXV/znNXBxWbmx7PubuNfXs8IIk6s+c+ruV+/7v8u+Vdzu1sBdRgZUIa3Iso2Rx6dABwXI2LHwe9uoMAXQgXHEeeTjJD6uoGHNx+Mw5JoBGsSSbR8AFCphuRnqrRfXnNAbrFnz5NPVTgcNyvOxBBLroUWLmPyckwI6m7dmkRhA28YGK0nPQve7svSUFCIJlJHiC+DcKoLErAs5bzJANxpyNErpQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Under concurrent direct compaction, isolate_migratepages() triggers heavy
cacheline contention on struct zone's compaction cacheline.  Threads
scanning runs of unsuitable pageblocks repeatedly write to
zone->compact_cached_migrate_pfn[], bouncing that cacheline across CPUs,
and also read read-mostly zone->contiguous from the same cacheline on
every pageblock.

This series addresses both issues:

1. Defer update_cached_migrate() in isolate_migratepages() using a local
   variable, flushing before cond_resched(), before isolating a block, or
   on loop exit.
2. Move zone->contiguous into a read-mostly cacheline, filling an existing
   4-byte hole on 64-bit without changing sizeof(struct zone).

Tested on a 2-socket Intel Xeon 6767P (128 CPUs/node, ~125 GiB/node),
mean of 3 cold boots running 64-thread MMTests thpchallenge after
fragmenting Node 1 (details in patch 1).  Combined results vs v7.4-rc5:

  fault-huge Amean:  -81.0%
  System CPU:        -83.8%
  Elapsed time:      -76.5%

In perf cycles profile, isolate_migratepages() takes 88.1% of total cycles
before this series.  Together, these patches cut its cycle count by 96.5%.

Wangyang Guo (2):
  mm/compaction: defer update_cached_migrate() in isolate_migratepages()
  mm: move zone->contiguous out of compaction cacheline

 Documentation/mm/physical_memory.rst |  6 +++---
 include/linux/mmzone.h               |  4 ++--
 mm/compaction.c                      | 18 ++++++++++++++++--
 3 files changed, 21 insertions(+), 7 deletions(-)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.47.1

