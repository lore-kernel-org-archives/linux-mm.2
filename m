Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 772E5606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ls9ADHM9
Received: by kanga.kvack.org (Postfix)
	id 88FA16B05B2; Mon, 21 Dec 2026 06:22:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 840D76B05B3; Mon, 21 Dec 2026 06:22:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7310C6B05B4; Mon, 21 Dec 2026 06:22:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id F35A56B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:22:41 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 76C99121457
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:22:41 +0000 (UTC)
X-FDA: 85567752522.18.90DBEAA
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	by imf15.hostedemail.com (Postfix) with ESMTP id D1E22A0003
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:22:38 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Ls9ADHM9;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf15.hostedemail.com: domain of lkp@intel.com designates 192.198.163.8 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797852159;
	b=bm2/S1P1dny287dI8+lQ+dGCnFDqgomYVgGK+bnk078VmtQHd6Dh+PpoFcEN0jEjoqmsSD
	uvqTEE1jDmMUTfF5JTQc6e3wqOL/UxTzawFxP+NbN6lMzGr5qdUbJ5InwxwOx+Dy7DFL4V
	xJ58ookrar7/3BF7gCAv2snifj/3sfI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797852159;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Kq2gykbi0/Xlb3n8kqQbXv79Bqc4i71R+KSYVkG8ne8=;
	b=27LFNXSEjvY4J1MQEJtatrpyH10MfBBszzTSboNrxM6+TynCXdTRoepQfLFBkWGhFR7+iV
	k1UiimHCZUOCmGOFczL/K1Zv6RHtmgOep0/rz0AL6IoflJQWyoGrQgeu9xm7z7CGY+Xg2m
	8lep2AjJmNC+LlputAW7nZlfb2JxJFM=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Ls9ADHM9;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf15.hostedemail.com: domain of lkp@intel.com designates 192.198.163.8 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797852159; x=1829388159;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Kq2gykbi0/Xlb3n8kqQbXv79Bqc4i71R+KSYVkG8ne8=;
  b=Ls9ADHM9xqon10ijRaLsmm+OfWHFydE6N2zCqYD3uI0YNs8SsQwEO2/9
   Xde794YeYcDzHOHXUXLSc/FQhse+y+uNQSQiEqxLCGy+183ALdOrz/n8H
   vQEonDA7gfD9IDWUMCKBJtrI2E+5PW3rbo3nf/hhXiVVEtsU2EsIg6xQe
   LjLyTb0mJ6YwHd1g70zRRkfJlhXC6fXKwkk7yCkIfZs+tEKMeHm4GXk3I
   dlnS+7prBfZKx75u8e8FHgWbr7w846Fd2xt9juDi48Ri4lFgLRhEqMWDr
   xfOafjYt9+aNCsj5DBNkQyvNTgLHQ3eaDRlfqycd8Yh77CzRXxzKbe77W
   w==;
X-CSE-ConnectionGUID: GTPI7V0QT9WAuoljEe/xTQ==
X-CSE-MsgGUID: ExmUmKJZTNWh4Wl8ekKkCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6817585"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6817585"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 03:22:37 -0800
X-CSE-ConnectionGUID: nvoWnDAuQse0IU9Elnv65w==
X-CSE-MsgGUID: /mTJgE1eT/CLvbkfKqXxhw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20361773"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 21 Dec 2026 03:22:33 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfbTH-000000000Nv-0Sl8;
	Mon, 21 Dec 2026 11:22:27 +0000
Date: Mon, 21 Dec 2026 12:21:58 +0100
From: kernel test robot <lkp@intel.com>
To: Chris Down <chris@chrisdown.name>, Pasha Tatashin <tatashin@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, Alexander Graf <graf@amazon.com>,
	Baoquan He <baoquan.he@linux.dev>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/8] liveupdate: expose incoming session state in sysfs
Message-ID: <20261221121842.6RpCe6Ib-lkp@intel.com>
References: <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
X-Stat-Signature: ckb83aztw94ausytp7ijdc1bgzune1c4
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D1E22A0003
X-HE-Tag: 1797852158-698875
X-HE-Meta: U2FsdGVkX18SC8vcJsOj2K4IUk9CC3Q33+GgsM5zXkD1Vf0BC0i9Y0OZpR7tS3Yzrpyv4fy31ewsT+FlnHAriEBHtlLeO3mEPmtYu6dCwekCu8ZF5XwPGR4gDtkYtLFT+rAKjopYdFrfEu/+xrj5myuIxwriLxgfPpmgLmdCGZI8qEdkrkDnCSaXDYW4tGcT46Kwgr7Xqww3naJhxqzV3BQntYHJPwZbdyHojDbty67YdDz5bA2nlPAfQe1vPfnWrjxNpW1fv0W4g7sA5HGPpuYsdqRDSRTvyAVJmR5a6Dk1hbb28JnO9g0XQ19itllgwUPYSFKvoc9CTJR/Dfn2Sa4fgUKXyTsDJIIHNZCM0UrS1Kwr9OGV8XqQizobapV0cvsjqG/rrTAyY1tGXYXR1+j03R6g+n3dTm1Ys0aYNZV6pcVzLoSYk87oS6VNZkO7MOZlBvsYAQXQ7Y9uHpuyPftg0U5dywMzNrbQXKQS2xCbZjBJmNs85I05P3FlQkAumKUZ7Qhy4o2SHjmsN/OCsd+efRYcsU211YqwhJlJFEdcfXjTBN49g/HuwgeNkYyEwtOiVioEUn+PJ4Y+ZnYfKMd5mVKXo/YCiOwZss4BpEqcI5nkCfsCNmZx5YUdjjgMBBfPqq4WuRlQjWINWohuS/vdSZnmLlmMapBRRYn+33/VHK7flh6BE3w3u7Bv832dC1b5M0lRKX8gxOGuOkM+uKPrgrhs3C4nrEXKEt/98AWI2cpuICBPjl49bmTd+zJ3bJhcDKTRLGCibFH4OkWdHw5qqR7sZBF+PObaFrXBbcA0NL/jiRi3fEotNiJhZRlHOQ+x0Z6YwXVToZlz3/0Vg2IOtoAxRhibWep36HqPKAt8e2N6jaFP4Bw+AjDkp8GcbyQEyh5BGRtAQ0thz/MqngAxbCKWMfVMQWSH2LB43ZWXU65q3CjfwTpOPL+nIMjq2SqM5rUdT3qWcS7vvnS
 yc4+Zj8i
 METsFsrIA4epRWPINUHc3yPS1/mv1QlRSCD50C5Frz/eQ+Aj4ZBbog3a6pFzjpAGOlfmr9xf3mAYYyeVj7cOuJl9x6GR1qp/px6+6H45FMFOotFYmuVguYwL57f8oxEF5D7OTc7WLLzi8sK6WhdsAe6TdbKzEIoJhSw/hmnzsDlVgY82TxMDw7Uu5w19lXQWlIiL5aScbf7QIZHKGcTVZPHvDYXGQokEDNlLxu52PphRQyqoR3yEySoSgwM+tXmk9F6sAGtDdlmpsODjJyCmi9/lglr1/NxEXalZ31x+2SBabBfpVYaViVrzFPNuS38ky4nfm53/+Xetr5i0BS6OR5yjDB+KK2WSIq2KMEg8ibms9sWHxVVd/NqiVvGF3bMm6d9oVn+D/4uc+1CFAEkRuVi8R6Y5GKhpq5EX7Vwp8OC+YqqhdOMl+WzdD4/KvJRDi3EZBdnmLX8Vc+Vdl+CZN/7VkKWjurxGxtPrlu4GT/T3EOcXqddfdHcyww4Ki6J+rjppYAYSYBsiCVZfs7C36jvnIU/se0Gf/0ca+LPKaKEuRkCY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 507b1167dcd868ab7ad0fdb92051a723aa4bb44d]

url:    https://github.com/intel-lab-lkp/linux/commits/Chris-Down/kho-reclaim-the-metadata-page-left-reserved-after-kexec/20261220-134116
base:   507b1167dcd868ab7ad0fdb92051a723aa4bb44d
patch link:    https://lore.kernel.org/r/5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris%40chrisdown.name
patch subject: [PATCH v3 2/8] liveupdate: expose incoming session state in sysfs
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
docutils: docutils (Docutils 0.23.2, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261221/20261221121842.6RpCe6Ib-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221121842.6RpCe6Ib-lkp@intel.com/

All warnings (new ones prefixed by >>):

   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:636; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:252
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled_index is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:645; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:261
   Documentation/ABI/testing/sysfs-class-power-rt9467:1: WARNING: Inline emphasis start-string without end-string. [docutils]
   Documentation/ABI/testing/sysfs-class-power-rt9471:1: WARNING: Inline emphasis start-string without end-string. [docutils]
   Documentation/ABI/testing/sysfs-kernel-liveupdate:10: ERROR: Unexpected indentation. [docutils]
>> Documentation/ABI/testing/sysfs-kernel-liveupdate:10: WARNING: Block quote ends without a blank line; unexpected unindent. [docutils]
   Documentation/ABI/testing/sysfs-kernel-liveupdate:10: ERROR: Unexpected indentation. [docutils]
   Documentation/driver-api/basics:42: ./kernel/time/time.c:387: WARNING: Duplicate C declaration, also defined at driver-api/basics:436.
   Declaration is '.. c:function:: unsigned int jiffies_to_msecs (const unsigned long j)'. [duplicate_declaration.c]
   Documentation/driver-api/basics:42: ./kernel/time/time.c:410: WARNING: Duplicate C declaration, also defined at driver-api/basics:453.
   Declaration is '.. c:function:: unsigned int jiffies_to_usecs (const unsigned long j)'. [duplicate_declaration.c]


vim +10 Documentation/ABI/testing/sysfs-kernel-liveupdate

     9	
  > 10	What:		/sys/kernel/liveupdate/incoming/state

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

