Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08546606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 18:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cRsYTHb/
Received: by kanga.kvack.org (Postfix)
	id D68B76B00EF; Thu, 24 Dec 2026 13:09:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D18F36B05B0; Thu, 24 Dec 2026 13:09:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C08F06B05B2; Thu, 24 Dec 2026 13:09:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8D6C66B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 13:09:13 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E5839140C84
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 18:09:12 +0000 (UTC)
X-FDA: 85579663344.24.6EC6ED6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	by imf30.hostedemail.com (Postfix) with ESMTP id C4EDF8000E
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 18:09:09 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="cRsYTHb/";
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf30.hostedemail.com: domain of lkp@intel.com designates 192.198.163.7 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798135751;
	b=6/9q90umbE0c8sUEMTfSRRP0WTrmMS34G2UO07RGCbcW+WuYutxFwIY25qFaVIb466RXjT
	r/Y8/rbUI1qbpGb6pPIq1VoVMl/GLbroLo4fgETQXjhOig6cNGY8p9JUmChTJB7B4RecPK
	jVPlUCsmNowghPMdl8rLDoSmpjs430E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798135751;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=6nLvx8iMDsHo6AFwQi9YYOan8n8m03xCZy6e1soR34U=;
	b=mv5GXyE3Ii28JRvA2/eW7J/4hc35drPCukhd+wXJKCaYmERde+s4MMwj7bK37QH/PbAcsL
	QW4YX94KWLAEfOFIyizsKmP+h9GwotVJdRB03NfQZtYpZyk/9/gu5ngsdd9dFHkKvDfPE/
	JWuJ2FGqBmOl2pSWH39Apdw+CRRVFeI=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="cRsYTHb/";
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf30.hostedemail.com: domain of lkp@intel.com designates 192.198.163.7 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798135750; x=1829671750;
  h=date:from:to:cc:subject:message-id;
  bh=6nLvx8iMDsHo6AFwQi9YYOan8n8m03xCZy6e1soR34U=;
  b=cRsYTHb/wUUPKHvfm7sVCuG/xRqLCUs37sX7FblW/dVbZPmtnGONCKD+
   dgeUikvznCNaRNvYCB0nbsf9zlbnwF84J0IaVxJkbxhrzQCI0ldTI1jBr
   VP7ADcu9lUmuNahFOgs9xsocO+yPJZLfJXguJKUROlMYtykrMCJ3J2FCx
   B5EDeEGlOIcCCfAIafBycbdg+kVZDyi8NwtCsUm9R7ebf++aGj45cgIRk
   e7viTr+1yuFQJsytLJ2277ca2whugdm0RAOfmI0uFyDXFbFN5NPQSSFzT
   GyxfEefmZikhvr2SuNOpPtMAXL4HQpCe/k8aV6AXr3/ZeHURJFovJGncy
   Q==;
X-CSE-ConnectionGUID: Ziw3yJ/hQJuAdBXtb7wAbQ==
X-CSE-MsgGUID: MB8Ks5kFS1uYbLMnGFSLJA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7106910"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7106910"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 10:09:08 -0800
X-CSE-ConnectionGUID: YjcNeM2/RvyNhaDesvAkXQ==
X-CSE-MsgGUID: 9CgozvWgRvGKJPok2Lh88A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19747741"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 24 Dec 2026 10:09:06 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgnFQ-000000001vL-0wr7;
	Thu, 24 Dec 2026 18:09:04 +0000
Date: Thu, 24 Dec 2026 19:08:55 +0100
From: kernel test robot <lkp@intel.com>
To: Sasha Levin <sashal@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>
Subject: gen_lineinfo: error: no known absolute relocation type for
 ELF machine 94; refusing to emit line info from unrelocated DWARF
Message-ID: <20261224190129.pw4If1QJ-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Rspamd-Queue-Id: C4EDF8000E
X-Stat-Signature: q6dkakd6jfj3tzgutktwktipgwgsxp9k
X-Rspam-User:
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798135749-441871
X-HE-Meta: U2FsdGVkX1+9n8aFfTwgdK6cdiRVfyCWEVmYWKnx+V3MGGW0nAPB7tNtuQ69OCEQhWqlllePyqh0t/te+W9mBk/r+A/FJNQjjlnb2mi5sZ1GHAs9HFSjFjGr9Q2BBTIaRzMhUKyV/uXQvomMJxfqBgBmrc+ny4JyK7Xtxl+GLVd1meFwudEspiCb82afvefYpYfAzrRhgvnxsQhmKRgvqDdn/b5qT4bUvAYvIq7eXVNJNpOdnjQkRuDaWDUPIQtka6hIuSg11qu43M9b/h89DMEqRvfdkWEIWHt5DY84jr6cP/UL7WZNGLtD11c2JrCs5qSM/1DqoOWYVxCskhjn6gad1v7nxehJpHbZQDnbjG4YXlYhg6sEQwQcEnb3DQjObDY+ZkVMur8zDQnNLig+5YYppVtQnoC7CFWiBtnkmZLVlU0UvR9ABRTnp0nSLW6qy09K7kKYmoQeaspU/1XsrQ4d0y8oWVfGobY6Em73nalkqC2ZVp4jNP6B1IALMMd5ft/aBlOVJuVCu2Dd9MpqqWDaeoQzvVEUIP0hfdQvDI5NWITFyGCI12TKthxr8tZ+tml0NL8h7vFcnTClqbzGd5vCmsgfMbRufRVVZouafLMqwMLFeUVweFzaJx1WKswoPi/R2mXsf62ih38NDeqfidhLQJ3S8Pj5K1SmzR6XjoqxU1ss8v0lW8A5ITLRyj1Jbb2YyktPgVftG1OBqSwW6HACJsgtRmXWXo12Eeb8Go75//xMUPGbtyMo67MRsod+enx4w26d2uw911+bgv94DpVvb/Hp7tuWk0wQ2ImhFs3zjjHiASjukNlzmmzbyVuH+DDke2flpABaWh+l4ff3EYATtk3JG8zF0kOwSJ6HR53i4HVcM26MqGuynUliXoIWoc3YjJKHUObtlY5UhcX4JCXs8eOwy9SeOBH1WTm4zYlEkLVFFUhlrTnKrLzEcU3xEnfQNEFHe2Rm6xQx8jL
 BXlW2uaC
 f0q3K50ezCOvVrqxArOfNnW7ecjckQ9lguCTUVl125yE/YQL9iZV99sgDKRQu2imZcnuQ+30MQ3mBU7G6dWcujvTlX7IG8OQWEYdoHiVfWtf2add4ZkfCS87mET/UGrYP4tCXdeh6EdzGY7SN9kMire/+59MF4c3JbGvABUboMD6Sy9/YBLIdufW2LuJgtmFqFbMs34r7Nb2imX7A4Zx1UqaVWDrm3el5m0iYsBO9jxQudgithYLMfsrS/IPIuaWcftPwmM4t9clVsMgtprU2EqfFIkZ/bexQ7iH3mz3QhIrauGEOnbORknbE2fASK3jXKdFVzaiQvd52bQWZwIvoiJgJO/YDykH215Tslyl4JdwDDI8HQASK4N8MaLqYRbiqFLnvrxVJG+kJGUEjCyxllmxFp+Isx3olR+9Hp4t+fScg6ZQyj4rEqOqmWHNY3QqBfIh9+v7YZHG1fCyjyJ0wvocFBru0wI8sCsuqSlW3qHsKgjiBOFzdDKiqntls7UnE92zvVP8b855XXeG60VhQbCv6C8atYe/aZWpXFzf/V+20IeA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   19ccdec18fd37b0d8444f1eccf231f2e344450a2
commit: 407872437c31fa810fabc1257f0863383ccb41dc kallsyms: extend lineinfo to loadable modules
date:   2 weeks ago
config: xtensa-randconfig-r2305-20261222 (https://download.01.org/0day-ci/archive/20261224/20261224190129.pw4If1QJ-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224190129.pw4If1QJ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 407872437c31 ("kallsyms: extend lineinfo to loadable modules")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224190129.pw4If1QJ-lkp@intel.com/

All errors (new ones prefixed by >>):

>> gen_lineinfo: error: no known absolute relocation type for ELF machine 94; refusing to emit line info from unrelocated DWARF

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

