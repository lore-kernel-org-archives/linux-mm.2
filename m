Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AEBF6606A334
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 15:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hAwX6jZ6
Received: by kanga.kvack.org (Postfix)
	id 3EC726B05D4; Fri, 18 Dec 2026 10:36:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3C3D16B05D5; Fri, 18 Dec 2026 10:36:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2B2C26B05D6; Fri, 18 Dec 2026 10:36:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A80F26B05D4
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:36:28 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2623EA07E9
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:36:28 +0000 (UTC)
X-FDA: 85557505656.06.D351AF1
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	by imf26.hostedemail.com (Postfix) with ESMTP id 46974140018
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:36:25 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=hAwX6jZ6;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf26.hostedemail.com: domain of lkp@intel.com designates 192.198.163.10 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797608186;
	b=KhFm69AsIzBLVUBtCDgBpF1ltqnNhLoYM5q2nXdpE8bW5TSA73118b5oM4XZuBzYRxKCZM
	o+BJJhN+VKpvuzYPMZGvFIOwjLowyf5mSK6+w5Y8pzgGb9qOPfkjB3KTjOlYCfYwJWpBzU
	DUAmT3ORnEmXotWD6mczWavFi1eAXus=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797608186;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4aw6/gkyRno6ZyzG7ByAVv2rmFHNOuk9czfgaV35Y1U=;
	b=r28DFbeaZjhkeJ7ChGASwptDrANrTdL5BDmeQiaz/lpHdljAjfjMWWY+HoP75Jiy84usGh
	DTj1Iem3iMmPq+by2GSng5ocL133o/WyG4q4pWj8oUDvjneHy5frybZbRI2cXnBFUq7nd9
	Mo3nP09uBfTx67eajcs86w2keYKbjow=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=hAwX6jZ6;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf26.hostedemail.com: domain of lkp@intel.com designates 192.198.163.10 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797608185; x=1829144185;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=4aw6/gkyRno6ZyzG7ByAVv2rmFHNOuk9czfgaV35Y1U=;
  b=hAwX6jZ6P6C+Asou8jixnJ1xVVmb1Zhj5g0kXjIoLr+aqQwlrSzhjrkH
   qlMl1S1l/yS6ROkVzxBCAyu5obmVbsgyyoNP+Sti/OBWzkrnLAEOLsmDl
   IHcd+xGdUpR4wes5cUWLpbHtOAFl1UH36Djc4aCWCTBAJxP+M1eD7cgH5
   xLO/MKsGBjdRSOnMQOJPYUoVenDsbe+Lcu6JSvnP/tdRPkco1Mql/x0b6
   dSFQdbG2yNGZuBT0hmkVbh/1S7QXiSlXdWRM7fjH4gYZKMxu4cjxm+aJ0
   NtbHlJVQnPH8jM1r2ns3Yfnwv4ERv7N4zw6aSsnn3VKRMNQA+WY1CHZVp
   Q==;
X-CSE-ConnectionGUID: zNloEktlTBW2yvR2tuZRwA==
X-CSE-MsgGUID: YNhYZX4nRN6N3ofemksBmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6654812"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6654812"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 07:36:08 -0800
X-CSE-ConnectionGUID: DF6tt19fSwKgMT41v22b1w==
X-CSE-MsgGUID: c5DVpK+LQQ6KadPJZjOAfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="20002046"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 18 Dec 2026 07:36:03 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xea00-000000004dt-1QHO;
	Fri, 18 Dec 2026 15:36:00 +0000
Date: Fri, 18 Dec 2026 16:35:27 +0100
From: kernel test robot <lkp@intel.com>
To: David Matlack <dmatlack@google.com>, amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	linux-scsi@vger.kernel.org, liveupdate@lists.linux.dev
Cc: oe-kbuild-all@lists.linux.dev, Alexander Graf <graf@amazon.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <helgaas@kernel.org>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	David Airlie <airlied@gmail.com>,
	David Matlack <dmatlack@google.com>,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	Jason Gunthorpe <jgg@nvidia.com>, Jonathan Corbet <corbet@lwn.net>,
	Josh Hilke <jrhilke@google.com>,
	Kenneth Feng <kenneth.feng@amd.com>, Lukas Wunner <lukas@wunner.de>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Oliver O'Halloran <oohall@gmail.com>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: Re: [PATCH v3 20/20] PCI: liveupdate: Add helpers to preserve struct
 pci_saved_state
Message-ID: <20261218163314.WGNCRBMm-lkp@intel.com>
References: <20261215215406.985352-21-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215215406.985352-21-dmatlack@google.com>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 7wpuis5bijpgxngjerfw3dcft1sun3cb
X-Rspamd-Queue-Id: 46974140018
X-HE-Tag: 1797608185-702859
X-HE-Meta: U2FsdGVkX18tVFldtM7tjV1KWhkXaz3qhylSoVX0Gwiqb/rjpIB2veUc08AjLDiCBZdNFvaukKH+1bFFIopbK4/84ZZ6cZxy1oCFLOXCnZZgxvch+tCH4+p6wvbVl6PLr1dnHxOE5eId/gakJ8XiAk/agNycllQAHIJdv05xB+PI2XgHz7Tzmj1J1+ZVsjtd77+QP2/f3p3wcA10/Fu0VE71n6NT8ZW5sou0BVsi8yqNbPcCAnOpG36BurRvHrZv2L/HZ+E+Zl5X2zmLs/sMfD3Lt8/7VzIO5+8gzeFsD3bKy4kqc+DmJwNeQqYK1q4hVhR7K794gnCW+JQ6qzj9bZuaiTT/pnlAAvdTWXU94LozL41KbWN9gQZBvUvahO7va5iSjb5aUDddC789YIuDfUu739jXykThfIHjYKTCzg9pgv/jHRgLbKRGR3uMhAYx06Y8ixgrzumwZSHL0/xXUYnu+Kyekk0wAI61cjO5/DFCwmgxB6BN4080wADZkE1zHcYAYOftADgj7crt7uxR4mD+/bffgAx3DxXFIKqA2aoeC4X/Tt4pHjGHLXU3KeOmc5IfQnxSQCt2f2vlaYS96y7RPusNIMlfiuHlHUb0oYjxZh0HxfRUN5/bgaoQ6Pi9KEbL426DuZBykX7lAlEPVpQUcbh1HMrUAlHjXeg+b6l48ZE6+G+g8N/snzYNBhxnAmFtOSNbIbDSfJwtngz8oBt1mA3ZqdApsoaQDbTxj8KV3ymafcFJgbwAl5LzR5PbmMybjJWft0hyOu/8Nsq8FIQWX2PoQzUENeW38N6XyQ9WX3K2A14kp5WyG3NkueEXIG1VycNVtipDDhUdwR6Mhej96p+JBK3hwToD101nDIJnLqzdjL8chLkUvHk6krjBgG+0Au2KorMrBF0hQBr8tGFKKAKsu15CLgM933iwhnzLGu3SY9PmjkB4NYBA2FqsIeK+2bLdWp+MuZl0PUe
 lBXkink4
 IMMlKgTKAlzS8DisGxTU4tSEREUZh252FTrMvocYTWlw+/hflGjffemGABXZfFwb3YezteEmr60fz++ZIQJepryUbOjNKvDeLy5PUdOl2ffOWmSFUXvT9YX2TgAVZ1uVamsMdSeh7VclQ8Ycuib+gKlN7l0XT5k7IHo9H4Ogu1Rw04JmYAGp+SERgHaTnbhWJwkXJbYRzA3Wgb5WytUGz/u/n/Trt9o6AGUno6wZhCloQ3tyjC7QQt6HkAni1JoD7UN+f14knkb4+bf+yjAv6GjBPDo1ltBKeUXZXJYOj22CnKM7cvrn1eRENZvXKBtVx3QEw0Gzue0eiMdxVLhE54Bu8h1P2Csb8IHXQhzEynlPtLZmsJTzykYd9Kc03zIJ8P0t48c+mf6lv9h0fSTp1UX1ePTaZdXdFFYi23BErzgMD3IGuDY+YCYELWfbdWPSWG1d3LHAmlx13ST+DT9LEafeY+8mNyrktn0UHejVoT5lyMLY5GIM6t8dTEJuh+G5gq+OuKK7xUePOqmkNV1VqlfT7RGLCYA7fRmGdRJnOHmy/LwIPoiXt/jyNQA0V3JljjJsA8moxgBZ0rGhLyrzIXZN6N/QoY3PE8I3rjP8yzgbHQnz/R7WH5mvQ6A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 507b1167dcd868ab7ad0fdb92051a723aa4bb44d]

url:    https://github.com/intel-lab-lkp/linux/commits/David-Matlack/scsi-stex-Don-t-use-pci_dev-saved_config_space-as-a-scratch-buffer/20261215-215347
base:   507b1167dcd868ab7ad0fdb92051a723aa4bb44d
patch link:    https://lore.kernel.org/r/20261215215406.985352-21-dmatlack%40google.com
patch subject: [PATCH v3 20/20] PCI: liveupdate: Add helpers to preserve struct pci_saved_state
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
docutils: docutils (Docutils 0.23.1, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261218/20261218163314.WGNCRBMm-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218163314.WGNCRBMm-lkp@intel.com/

All warnings (new ones prefixed by >>):

   [WARNING] /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/os_mode is defined 2 times: ./Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:364; ./Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:234
   [WARNING] /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/os_mode_index is defined 2 times: ./Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:373; ./Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:243
   [WARNING] /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled is defined 2 times: ./Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:636; ./Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:252
   [WARNING] /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled_index is defined 2 times: ./Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:645; ./Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:261
   Using alabaster theme
>> Documentation/PCI/liveupdate:31: ./include/linux/kho/abi/pci.h:118: WARNING: Inline strong start-string without end-string. [docutils]
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/os_mode is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:364; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:234
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/os_mode_index is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:373; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:243
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:636; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:252
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled_index is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:645; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:261
   Documentation/ABI/testing/sysfs-class-power-rt9467:1: WARNING: Inline emphasis start-string without end-string. [docutils]

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

