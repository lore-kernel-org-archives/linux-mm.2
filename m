Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27C4160B0244
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 17:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ikLu5BRU
Received: by kanga.kvack.org (Postfix)
	id 8A0FB6B05B2; Mon, 21 Dec 2026 12:22:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 851B86B05B3; Mon, 21 Dec 2026 12:22:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 740886B05B4; Mon, 21 Dec 2026 12:22:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 46BA76B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 12:22:18 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 99FC841648
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 17:22:17 +0000 (UTC)
X-FDA: 85568658714.30.6CD7278
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	by imf20.hostedemail.com (Postfix) with ESMTP id 6F4A91C000F
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 17:22:14 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=ikLu5BRU;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf20.hostedemail.com: domain of lkp@intel.com designates 198.175.65.19 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797873735;
	b=HTdzi15Hjbn1tD262iCPpmOb8OczdY640M5vRy16WZlbbB0XTyR2XLkz2WTxq1jZu93js9
	wkSjZBKCx2MFn9IyACnHDMyQCtWb0yxrusWBDsWsYPckBv12wddkcy60binQ44DiunB8rN
	s5ZyurWinLntzn2fgjyEuEwv17FRuRU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797873735;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nFJzOB5jajKEjp2iDxEY9mGbo2m0gPtV8Rz20MThK7U=;
	b=rcPYiXJ19k71B//PNAANv6GjRFTfTf+oLdNaBy3uOX74sQ1uLZ1Oogn8U/nMS5jsjY+/40
	kfJQgVxmV8+KIa7Blhl+dcySb0tvgOfSwPx4hkAiG3Ivisx05TiebIXw7NIpDP4sFvlsJR
	Z2+YIBYnrKWsL+0I7DynGuIFswz7NvA=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=ikLu5BRU;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf20.hostedemail.com: domain of lkp@intel.com designates 198.175.65.19 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797873735; x=1829409735;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=nFJzOB5jajKEjp2iDxEY9mGbo2m0gPtV8Rz20MThK7U=;
  b=ikLu5BRUOZ1AWlmcg7GcXeZzsBuEcuuubR5o1HKjFpzl189rEAxu/Yt3
   NGMOJo7j4lFT43wmSIYeKndFGCTUd48Wi22yY8UaAaqZxzAes0i+IqWWf
   J6cNezq+eMg4pkAMQuDVr1rM4tvk1xfYqgrqD4l8dwLZ+I2Cv6ZI7voLG
   7H0I3dwcqHrPR3SE4HHK6sbQv/6ECJNxKVPeR1p8I2Jbvpnzs2Wfewg4D
   BPNVb+UsVWpEkLFDOXYGIiRj3mRnT951EW1bacJaz6DVcvEGy1Gh4fBOs
   w7+u6MZX43NMOCtjV6rWeJieCdzLAwHbzOsCd2J9C0Xyf5wm53BtMiQCF
   w==;
X-CSE-ConnectionGUID: Y6ndPL7jST6tx7tFNFEdvA==
X-CSE-MsgGUID: EDu9qC/wQ02mEtD3WXnf4Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7033088"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7033088"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 09:22:13 -0800
X-CSE-ConnectionGUID: O1UuAISNSg6iH+1hcwVfJQ==
X-CSE-MsgGUID: eqU6SiV3QvWHlrdEHdYDFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19090300"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 21 Dec 2026 09:22:09 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfh5L-000000000SN-0Pfh;
	Mon, 21 Dec 2026 17:22:07 +0000
Date: Mon, 21 Dec 2026 18:21:49 +0100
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
Subject: Re: [PATCH v3 5/8] kho: expose handover status in sysfs
Message-ID: <20261221181722.OAJ9bHlb-lkp@intel.com>
References: <de00cdeb8932174206b803cdffffc7f0ca536696.1797802756.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <de00cdeb8932174206b803cdffffc7f0ca536696.1797802756.git.chris@chrisdown.name>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: nbemfpr3jttbpfwgf8znip1oy4ptu3xi
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6F4A91C000F
X-HE-Tag: 1797873734-338391
X-HE-Meta: U2FsdGVkX195PlNPBMtNsm/tFTfhRYfe9fNG7aHPEbiXslUjtqDJGljZFRqOWxA16PXE4RWtLVV5TrBSsrCexd4v5iO98Zn8z0JJRwshRNeg5xRlZybRsriHLUtVD5dv+L1yRiDmrzjPUlJYHMvFneo9y2lW0uf9hX60Rk3ZOTpECHr71J59FWVavEtaTUoZ1LyRM6nnIEW93Iz9yaq1XRLut8fFsbfpUOQ0WqQf9xFL/DsFa3hPdzfNPwxovOX106FMxG3SS5vGANvnFFPkJ4O7ElTYMG1ZRKxDuIrt7sHC537BG6Wv6ggnaRANiRYv2SHXm7lywCFMjk2o1y2QFKE7aDP1AWdUMfNk/LDfLwSXtKlw8JqlRywlpRWNAxSR8t8Qv4ep1GOX6skoLeTyFmbw3xAaTj++L9wE+Sz3rDYyYLaCMRGFAh9LluxvTFc+nwTVrjCaB36WGjaLj+FtM3yyAgS/N2wYY9ZOXkxft6ncdXVR9inX1nngWQGXK+Hyid5BfEFOBSgAUZgUDP+/k4FSU5C92bvtJJHJRix30sbQSqIbt04Txvjm6Spb9wz8+2dtlw7NO7VcujXNYWSOTNe0x3Z4Gb7XGozt/YVEm2gyQJBRrhFPICw6mm8i1B1EPl7ZvIoyiakPTE0oSnPIWDqxGUu+RlXIBH5A6SJim2f83wPHW6qs1LJ5g97ALnh7DPYTkfd1g+Ls3WsGnBAsYy5HT41Y6eMW9jc4qJKeoxEkTSE7WzVJLC4hlI/IbAGZ1mMS5SNGKT0k/6XHjtJ/VEWkzdf82/uE9hMg/L3W3YLSPt2jubusTk3aVO/376YlA8doe+s6SDVCZ7SD99+rh5IwQUvw7AFuBcSa5dy3H58jwVcAIRyTuDBLL1tSR+4UnnzKNBMaiEfqkx5ZerBJbFAGPcYzHIpAhbI1WZs2OT3uLh9DMRr2/XCeJ8TZjHFISMubXaRLAknXjhmeWUR
 9SBJAGk8
 gfnbKO8Ea3EUkIJb4P3lsgk1Dfl35uF6vujIXVvFtQ0A8gAua4X0rWYugpHBnDTtK37/vPCtuwctHsEliwRDoASHEDkjnHdtxGFmVc3G91xvxqMEbe1Q62AwHKKM4LD9P2Z8JH+SbscN0z33IFIUJhPNkI8YkGZXFpV4uVxTPtC3QF+xDJ7qggwXQDrKTH4esTOv2jONBdK95iMdXzGVROWNyme2gf+izRrJ9gf+u2EOi1QR9YGsX1sNWdCVU38Ue/fOABR4FAFRxyg6OyFHAlgxJZTktJdYbx3qXaUFIxzX7ZL7QVUMTdxVOIY+p0niu+MOQlxY6r/gFch9sWidMOan+ckSY0t5T8wXXrNVbO9Jm3OxozzsN47h7OLBL4Foxz7nUgEfwHwl0ET0GmBqEAXScFtnPsKhZrHcSWNIRjkKcI9k0+PLadDySTSl82w52LbJvGbEIk4xtg5sXLQaTZ+jOCfaDNhwy9dZEZN3MrZJ+jab+lwUgEy2zF2M9weFYLoCBwz+JwOy9ktch5DjCDhjgvwYwB6T+f+ncQQUtQ+uq3vU=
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
patch link:    https://lore.kernel.org/r/de00cdeb8932174206b803cdffffc7f0ca536696.1797802756.git.chris%40chrisdown.name
patch subject: [PATCH v3 5/8] kho: expose handover status in sysfs
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
docutils: docutils (Docutils 0.23.2, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261221/20261221181722.OAJ9bHlb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221181722.OAJ9bHlb-lkp@intel.com/

All warnings (new ones prefixed by >>):

   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:636; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:252
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled_index is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:645; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:261
   Documentation/ABI/testing/sysfs-class-power-rt9467:1: WARNING: Inline emphasis start-string without end-string. [docutils]
   Documentation/ABI/testing/sysfs-class-power-rt9471:1: WARNING: Inline emphasis start-string without end-string. [docutils]
   Documentation/ABI/testing/sysfs-kernel-kho:1: ERROR: Unexpected indentation. [docutils]
>> Documentation/ABI/testing/sysfs-kernel-kho:1: WARNING: Block quote ends without a blank line; unexpected unindent. [docutils]
   Documentation/ABI/testing/sysfs-kernel-liveupdate:10: ERROR: Unexpected indentation. [docutils]
   Documentation/ABI/testing/sysfs-kernel-liveupdate:10: WARNING: Block quote ends without a blank line; unexpected unindent. [docutils]
   Documentation/ABI/testing/sysfs-kernel-liveupdate:10: ERROR: Unexpected indentation. [docutils]
   Documentation/driver-api/basics:42: ./kernel/time/time.c:387: WARNING: Duplicate C declaration, also defined at driver-api/basics:436.
   Declaration is '.. c:function:: unsigned int jiffies_to_msecs (const unsigned long j)'. [duplicate_declaration.c]


vim +1 Documentation/ABI/testing/sysfs-kernel-kho

   > 1	What:		/sys/kernel/kho/incoming/state

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

