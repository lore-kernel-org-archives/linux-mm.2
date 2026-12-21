Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E57F606A336
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 16:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OUk8jsdp
Received: by kanga.kvack.org (Postfix)
	id 69FBF6B05B0; Mon, 21 Dec 2026 11:10:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6501E6B05B1; Mon, 21 Dec 2026 11:10:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5184B6B05B2; Mon, 21 Dec 2026 11:10:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2B9486B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:10:12 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8C38A12158D
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 16:10:11 +0000 (UTC)
X-FDA: 85568477022.19.C1D1ABC
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	by imf06.hostedemail.com (Postfix) with ESMTP id 58EBA18000C
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 16:10:08 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=OUk8jsdp;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf06.hostedemail.com: domain of lkp@intel.com designates 198.175.65.14 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797869409;
	b=UMIH2KuSMRD76LGzz2LUWAYE+oBGHZl8ZxFzH6WaX5SlAj+TfVHVUJNUoNGDDeH/NuttVR
	uuMDyWjmNKLDRviZOfuKjoMIO7/U2e0hkzMnkMOnBu+kfhkYJ1nOL6iQMs2/s6MlQkQ1yU
	lo+CDlNwm3sycmgmwoKV5gFbD6+blIg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797869409;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6kqDgIhiyL5ULpeR4Hihy+mMGgLpshJbNlyMbZiHlOY=;
	b=FY4Q9PmpD//35Ezz1FkD2ceHEIyAnRlfIbYDKBQD7UqgumsneR/mH5SVQ08bMbB4rb2M1r
	vEarNCja0FFWws2JAGmHjyxEAh0ud37Gri6CvBie5Dk5qHsoihpNEdJ5FU7CxWjS+P7aG/
	EsEeroJ9WraC9738ML38D1yoinO6S/o=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=OUk8jsdp;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf06.hostedemail.com: domain of lkp@intel.com designates 198.175.65.14 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797869408; x=1829405408;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=6kqDgIhiyL5ULpeR4Hihy+mMGgLpshJbNlyMbZiHlOY=;
  b=OUk8jsdphHQAYb75sVFxREY25OXt4DBHcskfbuWq2tUDWl/OWKQWPZIR
   YLAKPh0iP9FzAU1AWaYc5EmIrti8+iQvtVUSaCaHxANrhAYrSfhEpbDLv
   G9neRtk0kzr2UmJoDlb3NfhG+X70ECoVtW/spRvb5r9z7INwm6LNtztjx
   7dS/WFxY6V5TZdzXw8W+B1CHyZndr4/3+HjQHTNxMaHnaqtRKuZTbiv2c
   zNrp1dOCLLhbLu/+ZMc66hFK/0VNPK0Ya+ClknctsYShtgun5157/of1J
   ny6A8Tarw2NzAY/quzo908UG++MOs35a9NySets4UbRtXCrsMC6W8G7xs
   w==;
X-CSE-ConnectionGUID: /ylzYVktRnKTNOS3rP/c6A==
X-CSE-MsgGUID: HQxVfFEpRi+F0MktaFavCw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6896879"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6896879"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 08:10:06 -0800
X-CSE-ConnectionGUID: yGDpbq1YQuiqM4liYuugVA==
X-CSE-MsgGUID: Gy1EJPuWRuSkTZvEYxZjwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18863578"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 21 Dec 2026 08:10:01 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xffxX-000000000RD-0QOC;
	Mon, 21 Dec 2026 16:09:59 +0000
Date: Mon, 21 Dec 2026 17:09:40 +0100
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
Message-ID: <20261221170532.V1QeQtzu-lkp@intel.com>
References: <20261220024640.1480089-10-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220024640.1480089-10-sashal@kernel.org>
X-Rspamd-Queue-Id: 58EBA18000C
X-Stat-Signature: 8jujbd95s8s1cbndnpasfdgp5wkotwz8
X-Rspam-User:
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797869408-504761
X-HE-Meta: U2FsdGVkX1/+x55DAZok36grHDIw80o4HiAdzl3eZGJlPT/0Z34gpz6mNj0bFNA80CrT46/SO1HrHJQ+i/C7gDTMNTJOqBcJfUF9U9sPkkMJe+jWoOp5g3Qqns5ZbG+9mRy0tJDQRbkiS9nEiEdT1h9ob0I0Vvk8d4dFf7rYQ19qKiRy4EDFaQJIkQkbqVIHA25uXJBo8mxAkM7vIN1qOBbefzQLqFohILZa5UWL8fXsylVctMUahB5iXqZgCuqaogr5+pw6vLoW5cZigMYEAXu10YQQPXkQ25BH4Sq4u4oXpFyP8moeFp8GTXMbruzvYeai4xIr+jYu7d+lKbkipDScXWUMr5UB/ZPqc6taeJKu3jz8w5pkSzolnH3zw5hisfSz8hDzaWsTrusSdZTc3Wt/9K7HaBEqLXTGKRtnRbGB1B+vnLm2cvwU78v7n2xGhrBe5WzRcK9B76wA6eER+1zb/v8qwJ24fY/KmeoVA50lEmbFmq964hErVUjIbfvlzB1RP3zcPXan+jcEl+wloOLkwjD8N3TlzbkkybRdn76HQZPCb8jhFjqp7rWDLAKSuNgz/EI1qlNcWgo3t1Cc7KFaDl820AQrYCkPJrd0l7jeahx9E2oCtP0T2ax4EA6wNQ/tcyGeTcDGf0ABxNW9ldCWPvK7jc7i2lJwlJWe180pC9un3rtO+xpEiy/1BO3XJVgvRMWSXWQTM01EzK+5AJCM0ocW3oDhCvnibmJ99DEMg7BJzCh6pa3Cx1iox8LmfWYpfzbEEHfwB1aEBdB+BUPi11KFEv7kLpgv4G9uW/cwxoiMdh2SCWLus7UScIw5dKe9d6QaNK2ayVFB0lGhJ2tpljWZOZf3vQYJVA7yy4CqVOvFp3IaHYbTqRGY78JydlOcYk3uPTsj0Nafnb1X+q/S7E3brPrpp9DUnOts1vbjdgIEeajGi0WxFnsuBGvTfVVkjuzYw5v8v0xrv58
 YODW41x2
 +wdjjPfWYmXWZ2Rz+A3zEXWSgqCnp6qRynCoYU8SAfSmmPrW6Z8vOzVnEyA94hGAvQ/Wtl6ghdR7SzIUxviEgSL+a7SaB2cet7hJjZMF6QVI7jHN0GhUBrsvyBBLeXYv/SLYXOfw399xyx+jVoNz3P0d5ystB1sVj8LWsP27bVDEdPyGpLqk3ptS6TgFdi+y0d1wTecpf/NHidvE8IdJSDTyByHdsjde+R+SpPbN/j5ku23vMCbIT4hPgpvzArD0DjyNQyejbwxW4Db2Ezbkk/GYscfiBbzWFH9IULCZixODGlIp13//61dU42pfaQVtMP/etFR3gSEtMGwMXww07K2LTRLeP2xhtBOu2AuGjKzQLdKyWQe0LhTSj1w1LQktuifKmfzAz+OY2vSWhAs2Ilvc1OhJuEZYgkRPNN5LFA0cQXkosA1VWzOx9l+7m8HRdzMjw+THzUcx75edPgUEFYIRWMN85dQ/MNNYeJlM7VnBV3s/a0H7smLenQU1u8J7qacobSh/qievWPbL9+eeZoiUijWGEpZg75oSEafsgSvOwVoQ=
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
config: x86_64-randconfig-r2109-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221170532.V1QeQtzu-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221170532.V1QeQtzu-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221170532.V1QeQtzu-lkp@intel.com/

All warnings (new ones prefixed by >>):

   coredump_worker_test.c: In function 'find_thread':
>> coredump_worker_test.c:241:61: warning: '%s' directive output may be truncated writing up to 255 bytes into a region of size between 41 and 51 [-Wformat-truncation=]
     241 |                 snprintf(path, sizeof(path), "/proc/%d/task/%s/comm", pid, de->d_name);
         |                                                             ^~
   coredump_worker_test.c:241:17: note: 'snprintf' output between 19 and 284 bytes into a destination of size 64
     241 |                 snprintf(path, sizeof(path), "/proc/%d/task/%s/comm", pid, de->d_name);
         |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   coredump_worker_test.c: In function 'log_threads':
   coredump_worker_test.c:317:61: warning: '%s' directive output may be truncated writing up to 255 bytes into a region of size between 41 and 51 [-Wformat-truncation=]
     317 |                 snprintf(path, sizeof(path), "/proc/%d/task/%s/status", pid, de->d_name);
         |                                                             ^~
   coredump_worker_test.c:317:17: note: 'snprintf' output between 21 and 286 bytes into a destination of size 64
     317 |                 snprintf(path, sizeof(path), "/proc/%d/task/%s/status", pid, de->d_name);
         |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

