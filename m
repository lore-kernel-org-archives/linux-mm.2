Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 633CA606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 09:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XPoFxaTn
Received: by kanga.kvack.org (Postfix)
	id 7071B6B05B3; Wed, 30 Dec 2026 04:30:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6B78D6B05B4; Wed, 30 Dec 2026 04:30:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5F4326B05B5; Wed, 30 Dec 2026 04:30:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 41AB86B05B3
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 04:30:57 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9A20E1C4546
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:30:56 +0000 (UTC)
X-FDA: 85600130112.30.996092F
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	by imf12.hostedemail.com (Postfix) with ESMTP id 127D540006
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:30:53 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=XPoFxaTn;
	spf=pass (imf12.hostedemail.com: domain of lkp@intel.com designates 192.198.163.10 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798623054;
	b=tfCt7U6csJDqD2ez0zELQERAfVUKYpzk+ViZRJy9rJZxy71QY4wRhwYp0cEwuy+qozEMgB
	En6JBPAwUrKgsrbftLiCntbbAjEjtCCevUYFxpFPXsRb8JHvWtBGdPmd6Ec/uyWv4oRpdt
	hY2yWSdgq/kVefVI2udnh9lZRbMGJ1Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798623054;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=VzkrWYWKR/OWeOUC17BdxeQ89u5vCpY2oXwt2VPhU8U=;
	b=S7AY7iKbScKfTnvZKAYW3udWQNTC4rWmwnf6P9bnsAgMVoub/xiUVQf+i1lSnqSCghlGkQ
	pYl7DTtH0EgMByb9/3PSc4i6v9g03pmtDPakRaPfWkbem00upGtRHJ54UN1/aCWHGXrN5O
	617rR2DiaOG1/iAgW7YCePZlm1EzyWU=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=XPoFxaTn;
	spf=pass (imf12.hostedemail.com: domain of lkp@intel.com designates 192.198.163.10 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798623054; x=1830159054;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=VzkrWYWKR/OWeOUC17BdxeQ89u5vCpY2oXwt2VPhU8U=;
  b=XPoFxaTn3zozz0iEyQc4Wrntgd1+aq4UgJzM/4+8KVnYKGYsKblt07Mz
   OmjuJvV7axYB79Vv1iK6RgHQe+ywzGZvoeLU74zCg7Xi+WlG0bjdYeon0
   Wu8PrPjsO9/W12QoRSh3pXcEeGWDtIfiu2sNGVspmXENx5nZkenma16ft
   cBWltd3jWmZUks2IJMc9KWhanMXXBMzh4/jkjBEMqYlPF/aXigMC7A3pL
   JEv1HIcJbHlz2ubcR4K6Q/vOZmxJJMClIh+VgOSylr1aGe0IPbRPTSH43
   lbNIbHF7CfT6BZl/IaZO0gRfmNue3MZvyIjbuEuOSAV6Cgep3PckdPC4M
   Q==;
X-CSE-ConnectionGUID: OiU3XWQxQ6CcZrYEAQwP4w==
X-CSE-MsgGUID: N6/yrMyyRZuzl1huGyMcTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7437749"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7437749"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 01:30:53 -0800
X-CSE-ConnectionGUID: gqNwaEh6RuykiLfRL+XHIw==
X-CSE-MsgGUID: tT4xzQCAR5WGGtj1GZ9/CA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="22302236"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 30 Dec 2026 01:30:51 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiq1A-000000004ZR-3Wvw;
	Wed, 30 Dec 2026 09:30:48 +0000
Date: Wed, 30 Dec 2026 10:30:15 +0100
From: kernel test robot <lkp@intel.com>
To: Sasha Levin <sashal@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>
Subject: powerpc-linux-ld:
 =?us-ascii?Q?drivers/gpu/drm/amd/display/modules/hdcp/hdcp1=5Fexecutio?=
 =?us-ascii?Q?n.o:(.debug=5Faddr+0x278):?= undefined reference to
 `__popcountdi2'
Message-ID: <20261230102248.rjzkUJkt-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Stat-Signature: 45k79rhqpjzrga46wh7bj88gt5hwrjye
X-Rspam-User:
X-Rspamd-Queue-Id: 127D540006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798623053-827949
X-HE-Meta: U2FsdGVkX1+jxqB/hHSLACFVBGtYTWmI39MyH03EGjbRd00eV6Gzu59rmlnbKXxW/MzUtThhP200X3IWmqCn3H+d3WZ0paQmkrPfvZWzl/p+xI3gWC4gUmZODs6Af1wTMST6Qq5ywiTof/5IigB8MVtZsaHfAsGJaHY38IcCC89EcGYNbo3+zg30X0qixXWNxigocUzZ2qb9x5jSA1j0qE1n9J9adb/e69GcKuJip2butEDy9iQEv9/F07xA1pEhGARWKa3qGLBmZoBIHK7IbDdEIpX4C/ejEZhPVfe7e/kpha/UYLRUT4gi8v5+MeGXr50/z43iD2W+taJgOdO8xFwJ7R0QvwNw2aJ7lDou8Dr3znBKTsRV+A/c3+SCBysyC9SBHg2vvstjtIVCKocPR2OPg0Dz3zcltYla7kpcfMVyyM90LfaMGTnTTKX/5At9gxcYhbZ1XKBTEFNyylYfsqS17KyJTHFhW5pb8VI2LKiC+3h6QGmvROjIrG1ZSd2oiq0SisQTRLIeahpYdrYansBdqzt7IpHOD/IlHPcHVLr366jFsYrl+Aij4RaVg6OzzUBFs2BHZvZNY/YPcme85/uA5+m06dD3Ggq8zIe50mJf311u620eGozjEHgRs8Tobq3LtpbUgApuJr/be7l8qk80rFeDSECMJdP8RvoHbjaMSxrr2MNGcPgfNf9wsyN69RA3e5VcjVRDSox3dqUTwwTcC9/7uugi73odzn+A9aa3RqNo38DzujQXZ83Z9wJCAylXa9ht5bvKb3QDhz25gN1XCpeyd1/dG20oCJrzBV88TOaTZGemnqosG+m5DNbKbb8jbRSqg0BzlIIaiI/2YJNeS/BFbgW+6C3ggeBQmn0QvojPvaM/VkbS5Ey3NKgnIxkwUhdee3+hKs+tdxMyjdlLNgRxlD5Txh5/3mIJpF47X8lYvb6crNv4SeXzKXSj9r+4hMmkq5VG8sh7fr6
 vV73U970
 crTXi8fNzAHvp5uaaDnug73decXU/+b+IVVVcD8l/nf6/FN/rx915z2r42ljtNBSsGRBtWyjeh/bbK84ng/RJmF8y6k9g9EgLCLrbzdBuILhfvQauTXwuzGGarQUsJ1bipnpAQ1oKeotMHohMDmrCExYyB4O5Ors5xKD8wPDxi1Jhy074IokY/uNKt0jFDAUmWROrHbNr4AvJxDmpX0lj0TFGtEWbucX/SE1FwP1XPu101kQGXfYVbnQRRE79MDYsNLYKRNW9ls7OdMIDNRdsKoa2kMFgvl9tlQ+K4hppHJr18qS1Ffg4Zxw32O4GASWYn8iOM7j+/vkNZRjesk0NkMC0wqAV0UKBRnTX9/oxuhkPEA+c4+qm1/35Hy95W79QNJu7sC6oCh2dARMhtCwUpGKI9TaFkCmErZF+VvI2Ev5YQpimvXhvhk47LA/riZyV1mkihcqxwR/625Um+xE4lu7hs8Cj672k9FOFx6/uVayrYmi5P3xIshZ+3IJp6F64F797ss5ewVCXOcht/Cv78tEb81SwaefuvtONN51v9XmujeJ1plZ4XmnxKd1Spo6jplWVX4MOO4Gjr2l5CV+g6KS8YNrOJ2J/SGZOquIIy6yZOCt2lhMBM+Dw6w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sasha,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: 6a058de2c2fb44cd8576e0bff01b4cb1f2812f85 kallsyms: embed source file:line info in kernel stack traces
date:   3 weeks ago
config: powerpc-randconfig-r2103-20261230 (https://download.01.org/0day-ci/archive/20261230/20261230102248.rjzkUJkt-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261230/20261230102248.rjzkUJkt-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 6a058de2c2fb ("kallsyms: embed source file:line info in kernel stack traces")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230102248.rjzkUJkt-lkp@intel.com/

All errors (new ones prefixed by >>):

   powerpc-linux-ld: drivers/gpu/drm/amd/display/modules/hdcp/hdcp1_execution.o: in function `validate_bksv':
   drivers/gpu/drm/amd/amdgpu/../display/modules/hdcp/hdcp1_execution.c:38:(.text+0xb30): undefined reference to `__popcountdi2'
>> powerpc-linux-ld: drivers/gpu/drm/amd/display/modules/hdcp/hdcp1_execution.o:(.debug_addr+0x278): undefined reference to `__popcountdi2'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

