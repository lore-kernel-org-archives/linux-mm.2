Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BCF5D606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 01:16:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UKvhcmHb
Received: by kanga.kvack.org (Postfix)
	id DBAEB6B00EF; Tue,  1 Dec 2026 20:16:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D6C076B05B3; Tue,  1 Dec 2026 20:16:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C5B5A6B0600; Tue,  1 Dec 2026 20:16:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A61A96B00EF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:16:05 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B132740161
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:16:04 +0000 (UTC)
X-FDA: 85497276648.19.8B96118
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	by imf09.hostedemail.com (Postfix) with ESMTP id EA20414000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:16:01 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=UKvhcmHb;
	spf=pass (imf09.hostedemail.com: domain of yi1.lai@intel.com designates 198.175.65.9 as permitted sender) smtp.mailfrom=yi1.lai@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796174162;
	b=vMlpzSwDSZ1pcSwALRdCXKATeleI4qqFsm33Chf5LK+zSe4+2aQ8YirbXuqgl5fUqFLdpn
	cJqIGjmUqZw0c4Sht8FxO8NN8faCH98xhLqIapTyYmyeylBBWqtF6NkofPsS9G4pHm0Hdr
	GP+lHXUOcHs872oJiyTjs+KqSzESE0E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796174162;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=W/KqXYXo2V6QCenpkIm8sIj4DhyKGLxOVogmvhoZVoE=;
	b=bf78Tf4lLfMxWLeKLk8XMaN/gfrkujPsP9Xd7y1jXl1/oJbpBvI/kR75Qkz2q/bl/HxLs0
	hiqUcNgf/k1kqDHQEOHvrg0HnAyQdYSuU9N7yiP3JJK6qWyEL0DYv315EmVfqZTSML3obh
	U9mWefAh7Q7zdfmJUQ6C2c4NIJUB+84=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=UKvhcmHb;
	spf=pass (imf09.hostedemail.com: domain of yi1.lai@intel.com designates 198.175.65.9 as permitted sender) smtp.mailfrom=yi1.lai@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796174162; x=1827710162;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=W/KqXYXo2V6QCenpkIm8sIj4DhyKGLxOVogmvhoZVoE=;
  b=UKvhcmHbh6GZHTT7CkbIrNmAdZmo/PBNln1iYjvIiOFtynGwgt5KtbfD
   6meD0/vww3+ulS9WfwbBcpONPmSnxZN96B9XrBT1OPzbzf50po3LkM+BC
   3f0ej1j0sA6NfhULvfxsRBTh+FNMlT3xVBpaasCqWeXS2u24AWCNGhhK5
   DAnAw0ip47lXfXWlCACVyE6EsRsb9o2t07Dtl1/ShT6b7u5A/EmREPEOp
   bxSgF87YVoEr9mjbigx1QqHQM1q1k/MTAQ+LQgjb+ngRk5HGdkyQJlI3L
   z1xglgQunSdmX0KGqwPXhEZqYfI2Ip9WqpdftZOHOvsr9GXoUTVjwYlI3
   A==;
X-CSE-ConnectionGUID: WSXWFZOuQ8O0GdelRLPsNQ==
X-CSE-MsgGUID: N58Q0xsuTk62uCEn6obrrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4983269"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4983269"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 17:16:00 -0800
X-CSE-ConnectionGUID: bEa3NnlQQI2YMlmnmF20RQ==
X-CSE-MsgGUID: fI/eYFq+RJOPqJa6Ypi0Vg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13610916"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 17:15:58 -0800
Date: Wed, 2 Dec 2026 09:15:55 +0800
From: kernel test robot <yi1.lai@intel.com>
To: David Hildenbrand <david@kernel.org>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Pedro Falcato <pfalcato@suse.de>, linux-mm@kvack.org,
	yi1.lai@intel.com
Subject: [linus:master] [mm/gup]  2d9bcd3805:  will-it-scale.per_process_ops
 7.5% regression
Message-ID: <202612020918.777eaba8-lkp@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: EA20414000E
X-Rspam-User:
X-Stat-Signature: akmm8xfp5qgsep4xsu1jtjhmsempffuc
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796174161-520937
X-HE-Meta: U2FsdGVkX1+0871d06ZMGLo4B7Y5jvUbeFapDao1CRN1mLHYmEatL7C9I4aY0wRffD9xjztIBrTLPOELGn1R/B1bjiVsbHjeidu/oHl1IdmNY72bu31XUee0YzwJrv80Q/9l+/8Fy+xJh1ZyIsPbyCTqDIe6xOgQ+CHQ/RsONdPSBb9RgqmNpECT3Oh44t7yHCH3Kh5F5gBVzCM3xlTx5cf3QHwqUA5I7ilyTL2jJeE1d+I0v7RRdlJDibzDS8BilVqZKe+uUpknJOjT2ovmzsiwFnQMWmXHD+4txWCFcBirLGMNXhnd6IG1sTAo9A0G6F6TwpNzHtLGh8NR4P6pKqPdWVo1C1IG0K0fs29iCxEDzrbP2bFGEoMSeumcmV/WkZ18zGkPfebI1G46MGsjNCOIDr4Zh7gWTXd2e1ybOVtKkcgKg6XlWaUacfdq7lHEoZklJGu0l1EXyzGvSoyUPAJpbzMw7Qg5X5hdKujMtA8G1EzojB4sQCP+e7A+ENWPcZEBjjsNFPhRhd7PJmVQkeiNgO6m5AVi4TiNY1xh/tL8lrroOUEEMzwdB8Saj/STAlLVGSK8znrAv5dK1QtpGp5r2SfltMr+oDjZzkxsMBE+VyQ/+rBIPGS8/hADDavP6RnNp7Na8Ba09v2QW3HslBk46N/RJ9s+N3/QHRRDgLxArWMYc1HG+b4JbHg4azQEg5ZeJ0m6aSy2x6rorvXmmIoZjwXnx6Mo7ZgKMeD39FH+9XIxUpkw8+xOOqqp7u1qwDQJU33ztl5nDqL+T4qaJUfFNOzqZKoEKLeo+vdXNExUe3AzuDwplKrkgHUYcM/EX04s+RtodDrDRxllm3mB24Z/6w1Fq+9fyKL3R7uoRgUjozSlQ4BOncJfcPWUUnpGlzW2BinqChyIa541tzoIaOnvrLwAeypUFEwkjNg0e3QZEHmDZHk27C1H0W8AORV1gaThTsJ8Ha3MmY4l7dM
 blA0fpSd
 Acd7jBz2XZJbwbB8uyaeikVdrkvINyGfKYbK925TZEwChzocndrlKWy5SFCGyxugaYNo/sI0kwlBxgI7mxhdjjAsC6IEgSqL9lZoTRPYZr+vGcsRVKgkRvf7SqfrtJopC1XVaVhHG1S7nAr8YkSOcbRxz01DvhyooFLxIh3GQ8UEyX2S0bO0Kf3zWpKAVtq65Y0v9YrpOa6vkgwemka9neuCl0p3p7OWOb/Br7CokEOwLMhFekmbmkR11waxQ5PLuJsOGHBuO+eefU4XrurLTZkdtIXMfGEY2FJt46V1h56+z48Ix/Sd0GGCld5KQ/0wUQgPjtPaH9NRfzAT6Fwh0B2/qVBQ3POnjgHn8ETExEgeBhYHCCFmy7WS/He8z7MxZiv5xS3StjqPE5Tf7GW7sroDgDthafpkE5prxjIEXfEEjF3YKp6OEKhIkRwRqiCwVMd67d4vNj6kfB0Z894nlJrxMt8Z83IjtFiE0wesABuGPgEwMlf4Ny//ttm9AF1zxOb0/HEu7I8zTP5H03eZ4y8A1h/T6U5Y5t9WON9a9/u3kE4yyNFoltJvHoB9iVKfWZttmDHL/T+LXvSa2d5jWNwYYefsJP4PzIsfsR0X/v8TAzFc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Hello,

kernel test robot noticed a 7.5% regression of will-it-scale.per_process_ops on:


commit: 2d9bcd380585abc436f055fbb618b34f98882004 ("mm/gup: limit pagecache folio refcount when grabbing references") https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git master

testcase: will-it-scale
config: x86_64-rhel-9.4
compiler: gcc-14
test machine: 224 threads 2 sockets Intel(R) Xeon(R) Platinum 8480CTDX (Sapphire Rapids) with 512G memory
parameters:

	nr_task: 100%
	mode: process
	test: futex1
	cpufreq_governor: performance




If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/202612020918.777eaba8-lkp@intel.com


Details are as below:
-------------------------------------------------------------------------------------------------->


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261202/202612020918.777eaba8-lkp@intel.com

=========================================================================================
compiler/cpufreq_governor/kconfig/mode/nr_task/rootfs/tbox_group/test/testcase:
  gcc-14/performance/x86_64-rhel-9.4/process/100%/debian-13-x86_64-20250902.cgz/lkp-spr-2sp5/futex1/will-it-scale

commit: 
  b8ba6cc994 ("iommufd: fix cleanup when adding memfd folio pins fails")
  2d9bcd3805 ("mm/gup: limit pagecache folio refcount when grabbing references")

b8ba6cc994322267 2d9bcd380585abc436f055fbb61
---------------- --------------------------- 
         %stddev     %change         %stddev
             \          |                \  
 9.199e+08            -7.5%  8.506e+08 ±  4%  will-it-scale.224.processes
   4106830            -7.5%    3797536 ±  4%  will-it-scale.per_process_ops
 9.199e+08            -7.5%  8.506e+08 ±  4%  will-it-scale.workload


Disclaimer:
Results have been estimated based on internal Intel analysis and are provided
for informational purposes only. Any difference in system hardware or software
design or configuration may affect actual performance.


-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


