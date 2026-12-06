Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6275D606A32F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 04:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k0+eJMRs
Received: by kanga.kvack.org (Postfix)
	id D33516B00EF; Sat,  5 Dec 2026 23:06:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CE3D76B05B1; Sat,  5 Dec 2026 23:06:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BD2116B05B2; Sat,  5 Dec 2026 23:06:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 96BFA6B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 23:06:09 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 087E712072D
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 04:06:09 +0000 (UTC)
X-FDA: 85512220458.05.8890D35
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	by imf25.hostedemail.com (Postfix) with ESMTP id 51AA8A000E
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 04:06:06 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=k0+eJMRs;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf25.hostedemail.com: domain of lkp@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796529967;
	b=B6DMVclMF7xc2Uw02zv/0MOQu/0X1ExitdbC5qsAzEnxIH3q1hCfjF9kT8CWt2HAa1Q7TF
	kLkU3AljjB+I0QrX1prCA+XCnr2PwcNNoKq1tV5GjV1M5ezCf5DebzHqqfyBsHCSiEjuLf
	5O7O8ZTsXxcpkyThXQ1QoA+cIYXVavI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796529967;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CwUqvb0J5Myl4+ChZo270NWWxRXWCOrkBKLlfW30KZc=;
	b=02qS4GHNsnQlcDFla1HCQYotM/M9R6kgK024BPhgSWQaqrf7yQ6vCHgDenmQtP2VK2VJ/m
	YrmCs8kw+pa2Y2QzLVXVBZUeIABMsEqsojYezyD7vTcskqPzX/hkqNzbmfYNjemlK+IGvB
	ypgQyXz7o1giczzb6Qyl2B3ZbKUBDN8=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=k0+eJMRs;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf25.hostedemail.com: domain of lkp@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796529967; x=1828065967;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=CwUqvb0J5Myl4+ChZo270NWWxRXWCOrkBKLlfW30KZc=;
  b=k0+eJMRs+OCr5730P2UYvkAG8m5y89NNR8Ez4YNAzzVrjo7fE7pFNY5V
   Q1FJ4Uiq3Ou+mKlXSXIiR9UWhzIamhaunO4ImQhiGdSFz774lnAjt/5Lb
   CpDMHCiBuC37x5pa899c65He83Zua/sksIkRz0exZedyFTJPyv3MvQZNK
   slk3i06SB8aaqNGfTh3j19eg+kDCmbUvwN0MgLOXl/oWEKGhX3b8A6s23
   E2xy/gEZr5rlvqfpe12Ry2ewONYPMZD46+2IYRsc8/PAWxBrFUKO3wULB
   p3bgdYmu4hCZLLt3+Z/pZTn80ukYFER8aVoVk7Ss4t5C0pW5vhJIIWO30
   Q==;
X-CSE-ConnectionGUID: 65VF90ikRg+eGEb4VUIgzw==
X-CSE-MsgGUID: 4HEizp2aRPqAI1wrVwjVkg==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5484562"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5484562"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 20:06:05 -0800
X-CSE-ConnectionGUID: aymvd9KIQfORtTTPUj+t9w==
X-CSE-MsgGUID: 2hb4uQWXRrG2wYfwtY2yDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14630307"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa003.fm.intel.com with ESMTP; 05 Dec 2026 20:05:59 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xa3Vc-00000001nOX-1aCv;
	Sun, 06 Dec 2026 04:05:56 +0000
Date: Sun, 6 Dec 2026 12:05:40 +0800
From: kernel test robot <lkp@intel.com>
To: =?iso-8859-1?Q?Andr=E9?= Almeida <andrealmeid@igalia.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, willy@infradead.org,
	mathieu.desnoyers@efficios.com,
	David Laight <david.laight.linux@gmail.com>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	akpm@linux-foundation.org, Yafang Shao <laoar.shao@gmail.com>,
	andrii.nakryiko@gmail.com, arnaldo.melo@gmail.com,
	Petr Mladek <pmladek@suse.com>
Cc: oe-kbuild-all@lists.linux.dev, LKML <linux-kernel@vger.kernel.org>,
	kernel-dev@igalia.com, linux-mm@kvack.org,
	linux-api@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	=?iso-8859-1?Q?Andr=E9?= Almeida <andrealmeid@igalia.com>
Subject: Re: [PATCH v9 6/7] prctl: Add support for long user thread names
Message-ID: <20261206115743.H5syVLf6-lkp@intel.com>
References: <20261205-tonyk-long_name-v9-6-98244983d8b3@igalia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261205-tonyk-long_name-v9-6-98244983d8b3@igalia.com>
X-Rspamd-Queue-Id: 51AA8A000E
X-Stat-Signature: wmuofcbtauwhrc6o3qq36c5pdg1ytypz
X-Rspam-User:
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796529966-773834
X-HE-Meta: U2FsdGVkX1/fjl45UsWmkwqgDWp7+AQT7WCiwslAEoWm3obxhyU+dCbyTjFqZNmynv5mN19zvo5kqIv/9CkiqIZpD11Yay0PDZQsFUaCjnpZsjVVvvC4R4rQ87RZUpmJuYUUpc11eWrJlDiuRsXPAcOG6QNo7el4MLfALySJbLCI9U8I0gyeYfWEcVswr1IXWWVws+/snCzWXMbSnCbePp0a54kBS1DHsIhwC2ooVRhy+9zFYdBjM//qdaxKH0krthGS0jaCiWTCbf+QWgUlya0e8CXDa5bahLJTji5V13smN4cYRGPQgOpP1xZ6p0RwMiReBPsABiM0JzI5V35LETqicfzeUu6syBiqFPxTp+YlVRfIyjJu86G6x4b/W9ku3zeGaQ8UAKj0ZjUoYt3dF2aTPK914n2/ycstvXKsXE0vjQ0p35KvTDGK6sBTiHoJoauSDqXazmv2e9ErdGGy0PLDQMb+URbmeWh+V+FxYpWepH5qPPjy+A590F7r4YoRQPGL/yItz+ok6eosYGVjxKYe2aYSWaeeRgGwOpg49GG2ncXgQul3gCAswYuP9ZmUHdYVahwKTeidm/uVfwX6wo6Td2LhTkaarJxgngpLZlgsfefhHzvT1uo5eoFf0TR5SwdKSWIv3BbhPgh2Ru+JMjd8YxKdh8RonulW+R+7ZepqSfc+hlZTm0jTdUZlRXjLL1oisPI7tV9j8+F+lDJxnPWRaXVTFvvMhzSs60ECfgXEVHvdjxEQLJwiPpNuDSbPaMr7NAe6e6sxfEzogk+XwuPio0ZJUNYK9Bu+fiZYmELFdNarHw29Fvz1V/QR2DcW78SrH80c/d5iEwlPu6dEHAQyCiupHdK11WAFVDij2vbZqJkwW9d6dEL0vkqEmpqwILjQ3Pm4IX3uDVTKT37bzE1Owl1tqK7d6CHJlGOKLKMAyvquXDZw+w+MEucaRZs2Wr2HzMTNFe4XW1MSIDk
 Rg+hbsze
 XFGzE1tXNBqZDmfyaFas2ZAM3rwnOgwzranNSJ6oTVlf762Y2k2IuXq+d2AqG6jjbqTkqHniFkvzv4ytukDjdYgRcftsKoE46R6JJu1XTXUtjEaTkmsi+cd2idpDt2T2+cfhAZIKc6xewhsv2eKQZkYaMIUuNgI6wq+rVg7lzIBlXIXJXlc7H1opbRM63IXfh2rVtOohl7GgB6fYkfpMzRibPKuRb+45c2KrS1DMO/DOft/RuBuvCEBCP7JgrYyKW6+4RT1YnZN9G5C7F1D37WhvTrvp+PHHn7Kd/6SNbOZQ10k8/wI2kt1+yK0ABC6SX0hb+1jcy37ctynDyU4044RKoVdy7tKMJKT+G0yXGjEQQm3oSvhu3xFgE0sTFI6EudM7OB2HdlEMj0EHK1LwM+afRgfQjg9wc58i0wGwx1UTodyhiqhwO0AHOZYEieh0fIjpY8dJsxYp64T2Cm3hYDbzPKx0f67mrFzWO407WOq2YW4PO47n4tJrXBluEzsePQsUV1AHA1VQ97QjlF1exRpFFhLO1zyVcM49gRKQYxN2idGlK7qkYC2jo0o63U2yCBd50a6zHxKqe8kt5oe/SLvjBdsqD68V7ZrllWNBFpd7RN+9JWoBzYVXMbuJrWISlooMrtXHTzLh7mC8wL9gbis/D9OFUzhNWMOLSAwBy+5FS/NebTf+swItctuRxYUE1mjKtUKNfhZ8ne8A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi André,

kernel test robot noticed the following build errors:

[auto build test ERROR on 1f9c740f15dae336d5dea23faf51e451e7e9f55b]

url:    https://github.com/intel-lab-lkp/linux/commits/Andr-Almeida/treewide-Get-rid-of-get_task_comm/20261205-223915
base:   1f9c740f15dae336d5dea23faf51e451e7e9f55b
patch link:    https://lore.kernel.org/r/20261205-tonyk-long_name-v9-6-98244983d8b3%40igalia.com
patch subject: [PATCH v9 6/7] prctl: Add support for long user thread names
config: arm64-randconfig-1001-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206115743.H5syVLf6-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206115743.H5syVLf6-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261206115743.H5syVLf6-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/arm64/include/asm/pointer_auth.h:6,
                    from arch/arm64/include/asm/processor.h:45,
                    from include/linux/processor.h:6,
                    from include/linux/interrupt_rc.h:17,
                    from include/linux/spinlock.h:60,
                    from include/linux/mmzone.h:8,
                    from include/linux/gfp.h:7,
                    from include/linux/slab.h:17,
                    from include/linux/resource_ext.h:11,
                    from include/linux/acpi.h:14,
                    from include/acpi/apei.h:9,
                    from include/acpi/ghes.h:5,
                    from include/linux/arm_sdei.h:8,
                    from arch/arm64/kernel/asm-offsets.c:11:
>> include/uapi/linux/prctl.h:62:27: error: expected identifier before numeric constant
      62 | #define TASK_COMM_EXT_LEN 64
         |                           ^~
   include/linux/sched.h:326:9: note: in expansion of macro 'TASK_COMM_EXT_LEN'
     326 |         TASK_COMM_EXT_LEN = 64,
         |         ^~~~~~~~~~~~~~~~~
   make[3]: *** [scripts/Makefile.build:185: arch/arm64/kernel/asm-offsets.s] Error 1 shuffle=1059348822
   make[3]: Target 'prepare' not remade because of errors.
   make[2]: *** [Makefile:1417: prepare0] Error 2 shuffle=1059348822
   make[2]: Target 'prepare' not remade because of errors.
   make[1]: *** [Makefile:248: __sub-make] Error 2 shuffle=1059348822
   make[1]: Target 'prepare' not remade because of errors.
   make: *** [Makefile:248: __sub-make] Error 2 shuffle=1059348822
   make: Target 'prepare' not remade because of errors.


vim +62 include/uapi/linux/prctl.h

    61	
  > 62	#define TASK_COMM_EXT_LEN 64
    63	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

