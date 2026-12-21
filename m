Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 307CD606A334
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 08:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lp2VPRPB
Received: by kanga.kvack.org (Postfix)
	id 2D31C6B05B0; Mon, 21 Dec 2026 03:18:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 284246B05B1; Mon, 21 Dec 2026 03:18:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 172496B05B2; Mon, 21 Dec 2026 03:18:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E03746B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 03:18:16 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3B9841213DA
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 08:18:16 +0000 (UTC)
X-FDA: 85567287792.10.9DAF45A
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	by imf10.hostedemail.com (Postfix) with ESMTP id C5579C0015
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 08:18:12 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=lp2VPRPB;
	spf=pass (imf10.hostedemail.com: domain of lkp@intel.com designates 192.198.163.5 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797841094;
	b=bB0RjbDnr78ERn00ayztFRo3pnE8vCqWe5FNfD+WMmv8/OyQnlyFACBRhE4RjZB+bERF8D
	PcYnzjhNqL08HrqJmPPSgbYdBhtxw2zX+FKI8Vtw2ANT/aPlz7G2SMl9MHl9RiEicUEsqi
	QAH3u9tpCJoj6d/DJ/dnxyIC+RF597Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797841094;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=J600rJ0ZeKJtmY/kJn8iC12zEbyi8XlmEL0sBncdd84=;
	b=7/qxOzpFPLqodjWo/vNGsU8Qbpu68sFRFQL474psUa/Jd9v7uiydN+vHqVsBEafE7RoNUI
	qnl3whdnIrx3N6Yl74Gwa6KtlCr7KyibV0q8nkb/KO/Q91T8vyI9BXxwD6LzgNhTuqiR/m
	VyqbCIRR0JBWXNQ0UOVBmKyB/NunQTk=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=lp2VPRPB;
	spf=pass (imf10.hostedemail.com: domain of lkp@intel.com designates 192.198.163.5 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797841093; x=1829377093;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=dmQ39ftHoPXaueX3fH1tleTUZE//Yg/7sxZ+tW24Fkw=;
  b=lp2VPRPBf0WSVXgf9t0BLSxFsp3kg3d3MySqn68ke4CIk/Ik/jiE3N8t
   iXYij4Znkh6DwYECh4e2N830mfWe51IfiXKtWosO5W85K2vNUjf0j4TNJ
   aJrrio6xwVbj/yUGP9CNoGjfPn5gPE1QeQz49+CbOuUtCgnSncl6/rF1h
   qqHz3y9y1BgRA04t5616aNQ0O/TO+vNcS/UCAVqIkyItsJt3+LV+2KZAc
   nGrVtWFmkJouDP5mPvy6Zj5s46kDO6/lUM3IgwivoF58XaGUlDNp2aNkY
   4YCDogHqzbUOmaFlofLOIo5Uh/tk7bEqDW0xrFGqPWP2CS5eLiNecCF0e
   g==;
X-CSE-ConnectionGUID: KEc/fmiCRLu84UpYZIbq5g==
X-CSE-MsgGUID: anHwryEQTuy9o3jwZq1mTA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="944848"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="944848"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 00:18:12 -0800
X-CSE-ConnectionGUID: BNbUJDzbSnKjZz1uuugiFA==
X-CSE-MsgGUID: EaZ5W76XTE2JmjOuyEnrIg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20318682"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 21 Dec 2026 00:18:07 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfYaq-000000000MJ-3fJS;
	Mon, 21 Dec 2026 08:18:04 +0000
Date: Mon, 21 Dec 2026 09:17:53 +0100
From: kernel test robot <lkp@intel.com>
To: Sasha Levin <sashal@kernel.org>, Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>, linux-kbuild@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, Sasha Levin <sashal@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-kselftest@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>,
	Andrew Morton <akpm@linux-foundation.org>,
	Linux Memory Management List <linux-mm@kvack.org>,
	Thorsten Leemhuis <linux@leemhuis.info>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 9/9] kbuild: build the tools selected in tools/Kconfig
 as part of "make all"
Message-ID: <20261221091128.mQKBQFea-lkp@intel.com>
References: <20261220024640.1480089-10-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220024640.1480089-10-sashal@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: C5579C0015
X-Stat-Signature: xjjrdipjjpms7pw6e34n967nzqarhciz
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797841092-836754
X-HE-Meta: U2FsdGVkX1/kN9GWz9jI1qT4OrgnQFWtPjQf7OZWPx6Ev9e13EdPSdc7RGqgfuT/Yf7glQ8begdTdYyRCPwI885eG4HSG4076bM4bYnIsp7B/BDV/V92gykf9LxhaLKxPzUh7wjQ+EvzTZkdhAz8J3T7Vf04Vma9dvgCwuARW/De1OuLBX2Uk741zS79TZqnAyJnSpAVEweoQrO/nfaWRtfEDQQi5OrwkWC68P2LO6HJPpa9RQvfBzjIEY3heWuKZEYm0az7FtZwNnMcEzdz2kjfzurMxA0QPpCVPrnKuujq7LAkS+RN5ZrSNHZJby/pFyEwmG8nY8zC3mzbLWY6l5vmzVMgp2GXs4uYI9seasEG2COMt3FFxc+s1TfYzqtehP4LsKuTk1LMHI5P07hUjr/TfRYj7tYKvXZGYDFacmm//YqaW0sPqyNGX30UHZsHA2oGGWsu7PXIED+JeXlh6eZs/9Ic63aqLFWi+l0r2h/qnE5PKtjqhxdXfWe6N4NjFBrCuaOI2PIK25olZJvF0XrSVVRkn9O9LuPHxlIRDGPpmoHmzNu6+Stdqu54gGQIGeOUiHmp5vlJzLhoOl9ZiQLEZ3wVTcwK+VcC5wtu5Dw2p8UwiTT+XV4F1IZi6mfQ+9D/S4Y4q3xfVnVKNArEq1egRET7BK3PfqWp8++clrqeKypAF1//bTaYYj4990yLZqndZ5OyPpi7pkxHHXDO/xjL6G9lB7qCfJxhbgoraNLtRI+xA5bZsIGiBmxWlTvX5QVY7bmYUEuJ8v2rZtrw5JTiWz7sAsnwqpf/uRdNqvjq52vsvwvmbQESlQ3TrMCwv0DUS8wJvCoGFvzewcM+G6kUr4IazdIcELWlf7SVvSfHR0MBnKdszX+OdxFUf8mju8Sl0EhhJBC+0mbjT327EpbkvTVCcHc1/3QeMmLvPRiseosCQjk4sJBGreUd9rsd65/V8npwTDR240cqq+N
 JqpARZ9X
 dLQcjDg5q3/DCyUc3cobVPmi3r4GtE5WBPjj69lFQPakvizp1gAfCMoMVLxwrPbHeBFZw4kgS6mxQf3jFEfm1C/NU9KUdpycrRStNQ8g0M1BiN/5HFPl010d9fvq1zFisXSZXKzZWYwDKaDEj+kMuJR+pxwmE8Yo7K/g82ee8CLX2wdbqKutxWUpbKfxmBu1WMBHIMjvcoMJQhkxvBK+nHez2NVLiel0n/x8qVPGMmidz3U4BCDyQbtX14Opv2YR87xe09LWOttr/dVNTBGgwpfrzo3qtpQCYLZhaC4AsG+ZL5BsNB3tujdK8tMz6xIcazg2ahUZZZIWfpseRzwPfk4Xdi97wWhBg/h3iehklGdeLGvbhvIkGcgLfIFZHXzpUxWzKflo8P8RxZSyJSq+mbx+63UqARogGsANKr4Azf2II7yM1Z72oTv22+ASUq6GdlOoCIfO0Eah8SREdXczLwqzlVcY4RBLH8ZsjZtFKsVCQPcHINVHT54nUY+JPnzlbsB37soLVbYSXcUkz4ZCqyg9fWqyx+b6sRjQ/e9/Qk5+01jY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sasha,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 0c2bc7e77f8a46125d6da37a048612fe7dd4be24]

url:    https://github.com/intel-lab-lkp/linux/commits/Sasha-Levin/selftests-lib-mk-define-LINK-c-COMPILE-S-and-LINK-S-when-make-has-none/20261219-214632
base:   0c2bc7e77f8a46125d6da37a048612fe7dd4be24
patch link:    https://lore.kernel.org/r/20261220024640.1480089-10-sashal%40kernel.org
patch subject: [PATCH v5 9/9] kbuild: build the tools selected in tools/Kconfig as part of "make all"
config: um-randconfig-r2302-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221091128.mQKBQFea-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221091128.mQKBQFea-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221091128.mQKBQFea-lkp@intel.com/

All warnings (new ones prefixed by >>):

   ffs-test.c: In function 'descs_to_legacy':
>> ffs-test.c:235:40: warning: taking address of packed member of 'struct <anonymous>' may result in an unaligned pointer value [-Waddress-of-packed-member]
     235 |                 const __le32 *counts = in->counts;
         |                                        ^~

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

