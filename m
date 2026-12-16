Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D6369606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 04:48:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QCfom7T1
Received: by kanga.kvack.org (Postfix)
	id 0884B6B00EF; Tue, 15 Dec 2026 23:48:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 038926B05B1; Tue, 15 Dec 2026 23:48:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E68CC6B05B2; Tue, 15 Dec 2026 23:48:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 871666B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 23:48:38 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 795858091C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 04:48:37 +0000 (UTC)
X-FDA: 85548615474.05.0D37576
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	by imf03.hostedemail.com (Postfix) with ESMTP id 71EA420005
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 04:48:33 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=QCfom7T1;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf03.hostedemail.com: domain of lkp@intel.com designates 198.175.65.21 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797396514;
	b=Amotle+RNh0uAP9bDMe7hsILFw/wolBvLj7qrDsx2ztLKhvX0HxG4MGXrNLHW2RCL/i7tz
	0HbGUJk1rh49diH+OOBDBb74NukLl7NpabGCEMWWykzbwZLh4IpuDTKYYz/ep6/ReWp6Yc
	G6v0mwzqt35nuSxYhx13gz2KArwSzZY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797396514;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=SpeR5TEjWJJ8CwHmd4TDLYhZUPjhSvRn0Q6p517GPtg=;
	b=nwIgVLtpVxK7Rr8zEiK/6yQX5Ms0G0f0Mf93Qs2J3CPcRnhZci2/XUk0e5Mu5p+hXxrlJB
	tkssQy2TaYOCYo0y9PyZvAvuN5/6dlL+PqPfFEo4p2tEAqkh62kHLGVf8+DtddQdXNx9F2
	QQuSGvgzGxdGaxiCpTQYvJ4UZfnRlKU=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=QCfom7T1;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf03.hostedemail.com: domain of lkp@intel.com designates 198.175.65.21 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797396514; x=1828932514;
  h=date:from:to:cc:subject:message-id;
  bh=SpeR5TEjWJJ8CwHmd4TDLYhZUPjhSvRn0Q6p517GPtg=;
  b=QCfom7T1s54qre7xlyIl0Ef/6vj/wIdzqo1eZKMcYTys5mfsEigPsipe
   GXziXB0fu+W8ZtA72mzHPtUKFm76kuK1FgNba8zbttU9vxtavXDptqnyW
   0RDe0b7N0v41pINcbggShEVYdDmTWdEtIsGZGGBYaGSq1NM7x4Y0sUqzl
   +ARAUVFymmQonth+J0y7G8zwoJ05HPcau58DivWegWr14B12F9VW1z96N
   aeIaR8Ud7OsMzevP5oUbCRl9Hvs0qqljq2Ub5YPT91uK6aWG2LhRKGASy
   Tr7ZymPCYufn9Pgup/3h+D8AvUaQDB4IeB1wr+pA90i3uiJ4IUafsRU6P
   A==;
X-CSE-ConnectionGUID: HD2a9AfqRw6oxEgRIVynjA==
X-CSE-MsgGUID: JMegr7VITPya8SfKZaaLiQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6600329"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6600329"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 20:48:32 -0800
X-CSE-ConnectionGUID: UWxF4QosSfO2fuTo9YHqPA==
X-CSE-MsgGUID: wpXVVVGAToGGPqogjXJhyA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="19222136"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 15 Dec 2026 20:48:29 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdgwF-000000003Wf-31o4;
	Wed, 16 Dec 2026 04:48:27 +0000
Date: Wed, 16 Dec 2026 05:47:54 +0100
From: kernel test robot <lkp@intel.com>
To: Stefan Wiehler <stefan.wiehler@nokia.com>
Cc: oe-kbuild-all@lists.linux.dev, David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org, Catalin Marinas <catalin.marinas@arm.com>
Subject: [akpm-mm:mm-unstable 38/39] mm/kmemleak.c:2430
 dump_str_object_info() warn: always true condition '(addr <= (~0)) =>
 (0-u64max <= u64max)'
Message-ID: <20261216054002.mzY1dJ1Z-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Rspamd-Queue-Id: 71EA420005
X-Stat-Signature: 1e8abdthbjbttj16tny4ejx63n9wtzph
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797396513-542082
X-HE-Meta: U2FsdGVkX19gAcaZg6O6Y2d79R8T9e7HoCY56MaMUqowTZtLVNaYpwMFi7OurDz7XpHwAuJ9iAj9dNKw6zy471G2zQbt/kPG5zRA6scstQxugj6JIIIp2KYuLk1Y+jczVQNFDbf7qxWwg+/I/uHmFpRY4mWLUgBU4tx3TAO8DVG8l4wIWZPfiJGP4bJSK1tofld2lQqdIz2YQQM//QSBMcirfx2qerx8z4wtleH3CEGcAQc+KktReZCHVlnPodV2Rljl9LIrv/agZZcZ/40FE/phou7h/+cTLj2QTSyioZO+8u40m49oT8C53sJv1hlGQbd8OSNFlKXCoTLKvzVY9ANiirjh1MH1t+pYSH/TCinB8BnIAHha8VZcBN7Ua8p5tyNs1bTHVs0Nyith/twg6wViKJZKHRzClq9GAF9EzD9VuJP6q/jYyv41ZecFE4nFzxYCqg3ItnMfxObX1dXY9P4hVjplflJK+q8I33uJ5sDyXOFGFZub/RmDtJW0tmrCOoUfhernIVS3pW7qh7JcMlR6xRKkNxoeZmfUvc5H5ElgGpBu8hI70hKys+ncTYnniXiuYbEkeXCyDV51wmTTzLtcworamlZkV19Smhyn1PQXFflnkhjkku1XYVEH/M/FrFNs8dKQH/L38G1/yqPbfmHrPglri4GwX8riUpOueaSOOMDQt51p75p/rWKwS8K0L7yZRjKneTunBvT55qwkdyxg+9btHu/Jdz08VwsStQpoaZYdk3VuTKZBWsfeI5nEt0y0JWqrmJ+KpH2v4aG65whZieRiIDC9DzJ3KHnuVwpb9erVFSklcMOwRFigywaOYV5tCdpRt0F1Dx1bg6k1pPqhJGBvtYgoMNcF7nUKT9Na3oCrjNviybk+gcWPq9agR8jqCFywg1BCgLZNkTak4cPSOC9CZvmv8Jdv5EfjHeI0D6YaXkjPX+6YFLE1GYQ2U68r7xdgK+nsKdEZdED
 pZXTTDin
 Sn+YQe1sAci9bYQAsBYfAwpXTgd/GSAECxNo6BjmnztAFyqCw01BZsacXmwqmzC8TIR0gCMOQvrog7BiGCaGrCZeBH6orUsByeW9/lnZZ/GT2mRvEjco4Q0jIn8Wfmzb/V4yiHcgNbeCdWCYlNVlNcZ6wSgKymdqF1FxSTpIlZAqUz/hpcegrTbKtTp6BjwejJap6P+yC1h8cKKM3BMMJBbCahSJt//T5s2cbqmy7WGjAkezV9GfTHbujZA4p0JsV7KCykKmW08ibRbKujdRk65M4JE9WiLVWMSb0y5yNDNe8ewjkxmxUPPg8H55+bYIuH6EWWbDxVMZNgt/eqiHebprTbZMzKBkPfz6WXWVxAQbc4YSWlso0cpY1tF0SF78Msm8Ie7FayIzIzTIgdO7i4IpR3N4m6hm9TmR6dNTB+9FXL4xSSIsBvtbt8knHGNnPP3FNcDpJOg9XJnzKV3AN715FgP4hhN5IDFWXaqwyddYE9kwKylzv8OD0t3sexWoO+J9OCdiodSgu7hmAsWqRP05Qy8bPmiv3djFYVVhQGkhfyIg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-unstable
head:   dc65416022d6df8ee393b8a190ac35a56a2bfd03
commit: d6bcdc38a1252cdee6dc81d46a908b31d36f42c7 [38/39] mm: kmemleak: keep full physical address for OBJECT_PHYS objects
config: arm64-randconfig-2200-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216054002.mzY1dJ1Z-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 13.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216054002.mzY1dJ1Z-lkp@intel.com/

smatch warnings:
mm/kmemleak.c:2430 dump_str_object_info() warn: always true condition '(addr <= (~0)) => (0-u64max <= u64max)'

vim +2430 mm/kmemleak.c

  2421	
  2422	static int dump_str_object_info(const char *str)
  2423	{
  2424		bool found = false;
  2425		u64 addr;
  2426	
  2427		if (kstrtou64(str, 0, &addr))
  2428			return -EINVAL;
  2429	
> 2430		if (addr <= ULONG_MAX) {
  2431			found |= __dump_str_object_info(addr, 0);
  2432			found |= __dump_str_object_info(addr, OBJECT_PERCPU);
  2433		}
  2434		if (addr <= PHYS_ADDR_MAX)
  2435			found |= __dump_str_object_info(addr, OBJECT_PHYS);
  2436	
  2437		if (!found) {
  2438			pr_info("Unknown object at 0x%08llx\n",
  2439				(unsigned long long)addr);
  2440			return -EINVAL;
  2441		}
  2442	
  2443		return 0;
  2444	}
  2445	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

