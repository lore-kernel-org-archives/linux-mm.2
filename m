Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D5865606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 14:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZIlNexqT
Received: by kanga.kvack.org (Postfix)
	id C0F946B05B0; Thu, 31 Dec 2026 09:59:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BBA626B05B1; Thu, 31 Dec 2026 09:59:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AA93F6B05B2; Thu, 31 Dec 2026 09:59:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 80FEC6B05B0
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 09:59:25 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0A4AC1C43BF
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 14:59:24 +0000 (UTC)
X-FDA: 85604586648.02.5F32C21
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	by imf13.hostedemail.com (Postfix) with ESMTP id 518BA20006
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 14:59:21 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=ZIlNexqT;
	spf=pass (imf13.hostedemail.com: domain of lkp@intel.com designates 192.198.163.4 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798729162;
	b=1QtLDdQSrN+YkXZk1rN2s/n8dkm21647lrbkNB0TDepFTuybJ8n0cNjYjc/nBvS5+VNKpR
	4vg3De/Oh3Qo/TgQrde9/GSTrsgTTZG5NspGjA1YmMrKpCZySqCZeCKJ3CeoIXroEKN7Z/
	eh7TF2uyZD27+u/B1LcVGclwmiXglGc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798729162;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=w2v0MDgq4No8dsIUZNIepU72K6+KdKZRff9DEFp1lNI=;
	b=7yxtsrOHD/m6v0ct9hFtxVK2YfOaKTI5JDGd+8ymuf/GQkLfnXILKrtCO1HlzJRVDs3dP9
	brJPbA0SlvYzmNLpai7vQiy09sAZOLmm6sii5DqfamyAKbZR188BmBgtyojMo5NsldkeDB
	tbfbc2C20vNO7sJMvJn/twhvkkyPd18=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=ZIlNexqT;
	spf=pass (imf13.hostedemail.com: domain of lkp@intel.com designates 192.198.163.4 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798729161; x=1830265161;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=bZrFhteVtuEbH5dTzm5JztCbujXvJ7qb/FLEBqsoFiM=;
  b=ZIlNexqTThcj+tJJhNn18bNz+tQqa8WUNV2tlRlsPGkSUCmoseenEgFV
   NTjez9gBuR1vrAmtkSZXVFfr0T4RUwgpg0KwfB/X6ViusLQadklu/Su+1
   NVEAjZ77INBMUP2wvnv9NfdLojJV2RwiIECFhMRoExPhdbN41bb2FmGxb
   uUjV5dVjQRgywSMMTNKyNCvEFQLXtv4NKEjPdOcjlHwY/GOnFRGbAf0os
   qYMkUxPwaLhv8C9Xqba4BtELKR4bNpk/YOjRQ3TFtUNGpn7ZJTcp2MEGd
   gbiWU+KyF1iElahfOo713ix8vdvMn3zytqGGMoG8Uy29bs9HPM4IXyMAJ
   g==;
X-CSE-ConnectionGUID: DwHOM2dtSdin+KHGasSx1w==
X-CSE-MsgGUID: IkmXjviRToSOgv5i9yB+iw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="2382249"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="2382249"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 06:59:20 -0800
X-CSE-ConnectionGUID: cY4Ri3EjS1WsVeCHe9Y8/A==
X-CSE-MsgGUID: 1KLe09YfSg6qGtTDn/DYTA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="18732094"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 31 Dec 2026 06:59:13 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjHcV-000000000UB-0DIz;
	Thu, 31 Dec 2026 14:59:11 +0000
Date: Thu, 31 Dec 2026 15:59:09 +0100
From: kernel test robot <lkp@intel.com>
To: Hongyu Xie <xiehongyu1@kylinos.cn>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>, Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: oe-kbuild-all@lists.linux.dev,
	Linux Memory Management List <linux-mm@kvack.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>, Juergen Gross <jgross@suse.com>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Tejun Heo <tj@kernel.org>, linux-arm-kernel@lists.infradead.org,
	linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev
Subject: Re: [PATCH v5 2/7] arm64: paravirt: implement
 kvm_check_and_clear_guest_paused() via PV_TIME_ST
Message-ID: <20261231155006.QnW7BTvK-lkp@intel.com>
References: <20261231073111.22366-3-xiehongyu1@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261231073111.22366-3-xiehongyu1@kylinos.cn>
X-Stat-Signature: 9prwaws9qaeyricktqmrqq5rdrr7ei16
X-Rspam-User:
X-Rspamd-Queue-Id: 518BA20006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798729161-624450
X-HE-Meta: U2FsdGVkX18sENmg9/PCcLmmxqMwasfrrBpC2wf0fZuV5/4LORYRB+u6qHvehz0unDIiFsRKwu2CoEOFr7s6tVFJ+QBb0ZL9vUXeotsvOCwierSTE78kkUs2tqcCtRKX2SnzsYCVlopcL2M+VySsSLqB1HsMjtpGHyE8U7S6NwMW0cy8uNurWAEVw0rQYctGorE9yq1Q4V8xu4boXDZEtbiWu8fpJc4QTxEqj1Ru4bkQ5iDT7JXIgotgSopgsb/ZRjvlbKRITwF5aekcAfQS0l9ZJwgzDxARd/1tcWsjeVl6jAOUUhllNSJSyf4+SeeFFdKVZgDIPOjuwb8c5c2HOpNW3sOiSP1RiCTvT7IG2UIVni0D+lYX95FaFiEElGujyCNDI/eE+YMITvrLLT59sX1Y7BK7AHHlEPVeJjMVAyPGSmjtaG4wNCzImMdcya0XotTmR5uP5uXgxYw5x+dQIirZ5QTYn0plIHOuGfV34hyR9bCebG4CHJEEDJBfzX6DN1Iddgc7nkovgK5Y5A8uMavO6SprZLEfEPsR/nFVu0TYj3oQBRuc9bY+eCXyVMOWazCJ3WaeNpQ0VPpXS3zX5Ak5R0uCHogMnjVBv2TqcSmftjio+Mmjwzfg4OE8V0IB4bjfImnBqjvdliGQ/msJpAmWEKCghqzPcpfR4B6Gqmm4YjO6aDTt29sGFB+oQb+zyYQmgkdKj56+6iIVKzY30cWnC8fpClgyAPSdj4QHYHpSMSuZH2QxO6RpZuxfTBA/OmZnKJkNqX9q9EF2uux8WLEeHPfYuj7lUgfc9UEblniERi+U6H1MDI+/IZKDley167es/fTq7GZ6Y/QtRPn3g03MJJYwknkBfw7L8dEvjPc73BQjbXd1UG0yyCMoxbiPYWzFHoQuwy5Vem3uTjgKCMAjYp9hPD4s4S8+KeEiVDZ+1TgXOrwknpPaOY410DNnFy21BqQMIetpJi6Csux
 1TJwNAb9
 VlOFlBHN8eYjhNUT4NJZtO8roMwelflNZrII3lDpkmyyWR4WezNqj9UhtvtU3Uj/XsVZcLM6z2fdqmk2W0bMaFMNfzUaKDguv3PfFpRQyqzrgJS7ZbgXhsKLgBg2gJf/q9/oIXKU5y1IJx8WvfJxt2EUGpmGnwhrFVMeqXoZZFsc4vSTpkDAP9/KIdLZ0SzznTG7yC/jffUIMG10QmynPqNfRrmnajDlB57vRfKfdPY+Ho0fbRmPbK+1KBJdvtGyBaOSOOTzimq6UF4y0xItWbFYvFAnP6e9Y5rNRqNlF0DaEMwVi4phf7mwx050CQpcK+NgIeiZSwS25F4+ZODbxtJSeLuXdIIz+E3KT294SSV9Bhm+4fJIVGnjMENGGeCRZ7Xj1IMV/GcRYoAbp9RCMtFUIDyHQZdycLhAQibwfNqRXQKybrlFczYamIJwjxQ/jYrMZVpUMWuUVCtyul8qSQUDZKs9Bz9J4FbZHDK5pPEQrDVVg1NwuqRQKkARq2E6qe6aEbg928pdZTtEFU5nIZRg5+xqQMVwKjno11Of4I2eP3T7GsKOR9r8HwGkwVuEt4IZI7luALs0MqLzTc2Eq6bYDgw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hongyu,

kernel test robot noticed the following build warnings:

[auto build test WARNING on ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7]

url:    https://github.com/intel-lab-lkp/linux/commits/Hongyu-Xie/watchdog-add-touch-budget-limit-to-detect-touch_nmi_watchdog-livelocks/20261231-153105
base:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
patch link:    https://lore.kernel.org/r/20261231073111.22366-3-xiehongyu1%40kylinos.cn
patch subject: [PATCH v5 2/7] arm64: paravirt: implement kvm_check_and_clear_guest_paused() via PV_TIME_ST
config: arm64-defconfig (https://download.01.org/0day-ci/archive/20261231/20261231155006.QnW7BTvK-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231155006.QnW7BTvK-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231155006.QnW7BTvK-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> arch/arm64/kernel/paravirt.c:481:23: warning: 'arm64_pv_steal_check_pause' defined but not used [-Wunused-function]
     481 | VISIBLE_IF_KUNIT bool arm64_pv_steal_check_pause(u64 now_steal, u64 now_mono,
         |                       ^~~~~~~~~~~~~~~~~~~~~~~~~~


vim +/arm64_pv_steal_check_pause +481 arch/arm64/kernel/paravirt.c

   480	
 > 481	VISIBLE_IF_KUNIT bool arm64_pv_steal_check_pause(u64 now_steal, u64 now_mono,
   482							 u64 *last_steal,
   483							 u64 *last_mono,
   484							 u64 *accum_ns,
   485							 bool *inited, u64 thresh_ns)
   486	{
   487		return __arm64_pv_steal_eval_pause(now_steal, now_mono, last_steal,
   488						   last_mono, accum_ns, inited,
   489						   thresh_ns, NULL);
   490	}
   491	EXPORT_SYMBOL_IF_KUNIT(arm64_pv_steal_check_pause);
   492	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

