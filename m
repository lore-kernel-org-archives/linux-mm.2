Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80F8C606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 20:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D2ukLxB0
Received: by kanga.kvack.org (Postfix)
	id 5B7EC6B00EF; Fri,  4 Dec 2026 15:51:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 568D36B05B1; Fri,  4 Dec 2026 15:51:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 457E06B05B2; Fri,  4 Dec 2026 15:51:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0FF5C6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:51:16 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 92D0B40517
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:51:14 +0000 (UTC)
X-FDA: 85507495668.10.F248CEF
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	by imf03.hostedemail.com (Postfix) with ESMTP id 737D62000C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:51:11 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=D2ukLxB0;
	spf=pass (imf03.hostedemail.com: domain of lkp@intel.com designates 192.198.163.4 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796417472;
	b=avLzO8iIfEf2UWBOYidEgN8Rfu7n8ak9PDD5/P/15NWGixRf+b54RN0zawuy9MQToCl3Oe
	XM13Ikoeg2GZEYz0mLcaB75fhsimyXrh76w4z9PvjRr3I8Rk45cJg4LQOqTHUwi/ixk52O
	v96H1jZOM7eFevw2w0NeWUWSUBtI/2Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796417472;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=AdHlJzPSkMTixQWGui6qX0hWnNntX1N90hRoFmLeAg8=;
	b=7OmhEb3YKI07BrHsa90raMXSOcNQc2KWAlRWvPEXxV04eMlPTaGfUVzgfI72Hfj1PBv5tQ
	M+Spm7l4yMCcOlw8OUbC1V0JxlDP1MhJcLZEjicXCSHbR13LFrnQ38zPqQp5Q6zHmR4gyF
	uXFXuTGWurxlFnr5Z/rUjRax8hR3jxU=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=D2ukLxB0;
	spf=pass (imf03.hostedemail.com: domain of lkp@intel.com designates 192.198.163.4 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796417472; x=1827953472;
  h=date:from:to:cc:subject:message-id;
  bh=bBDOGt6MlAujSk0l8pQbcqhBjBJJ7vTErG/CPh/F58g=;
  b=D2ukLxB0YmuLzgdlxMK1JO5PU5AVnqmP33sOeBKd+EqnMGpXP22nS6Q6
   YEFTGmLqYsm4EyV+36ftN3T9CRzYnATOF+QvRbaj37lv+YbHHUDeHSHlp
   6Po8wVKwQSYa0wVYV3g15MCv6sqAXt2cqsmgqN5u/XYm3a1KHL+QGKLO6
   9DD9euNxRG/Yt5a0M1rVrqy6JtrdaUijMaDtSEjHnlFzcERxOKfzYhMLP
   kVr3MM76gHJ/PSln4KXtafFzBPZiVevgMbxrSLOMYV+ndjLBwGbZ1XUtC
   wIAK1hIHbGdEw/03w+Ge8JevJ3UUlIond7GwE+bm8H26YOhtz36cuIKeY
   A==;
X-CSE-ConnectionGUID: qARMmqQFRvSODLV8U70m2g==
X-CSE-MsgGUID: EDi69rblS6agDvEOctM5QA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="161304"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="161304"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 12:51:11 -0800
X-CSE-ConnectionGUID: wJ2qhaloQbGunuvMeclQgA==
X-CSE-MsgGUID: /QwSCM46Qm+P6vykmjBqqg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="15923111"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 04 Dec 2026 12:51:08 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZaFG-00000001l7b-0ZiG;
	Fri, 04 Dec 2026 20:51:06 +0000
Date: Sat, 05 Dec 2026 04:50:40 +0800
From: kernel test robot <lkp@intel.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Linux Memory Management List <linux-mm@kvack.org>,
 Mark Brown <broonie@kernel.org>
Subject: [linux-next:master] BUILD REGRESSION
 0b5bb03d26a268f2606e3f574b277a1105136328
Message-ID: <20261205045040.0rABpPfx-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 737D62000C
X-Rspam-User:
X-Stat-Signature: r3qcznz9ix94wabyfe8iew1dxf8y8hy4
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796417471-740109
X-HE-Meta: U2FsdGVkX194KEk70mzEwfCP79MRbfKich4GLHU7tuFVQOQCvnVwPplOvpZF2NjkuD78jXWGxeauxNa3dnr8HqJpRphbbu+SOiIoBTq6fF1RJhCbiajIfQCbZGz9Awt1RTUjGrvqtiOX4bwqVqtAYPio/XTOfqEPTFZMsQ7trgp7WnsvIEjZRsphVQgPS+4xuKAv9V3g0tyJBJ56Mua8MOed1/f/N5jm+E/K7fAhLYAtHKEZgKQBziQAmAugCM+0SacHvph72jgpgLYoZktuGoREXz74DtnfGCwlISCHIhgczilCH9Y14/yH89mdRbe69gAHaaUAeP0czkHOfRPwErS5htsN57NA247Jy7owAGFsBRgtN9fxrj4AG/6yzoVBlYVvR2SccjTP/Okqu6DzxAL/PMpNUdfTATHqv5QYAt2segkmyIhdql/xqmXpjhp3RJFF5x++ruLlSGwr+MbgCaUO2xPX5Bzq6FItZbqIS/kfbMbrZprg9NiM9X7jWLolvTuuz8qeeKnyQgIQ7/O2MLvHZPTfflHAEPA2FhL628O+UpFyZvRKEV0yasoCSKRbzidfIFvh9hGT/p5Z/aGGLgNXWQ9lqiZJGwKxJLczBtPhCPrkVV4fGbrfTCeudEmvEWEu/7ezgd/uuGe/K59GmqBe7EJPpxLOB0DfcjjwW/eN+5+DDtCQZFzI3QwAZgf3jCYB766B/XZI+rDNXRUbyVZwdzILCsfCgj4iK7iNh8Mf0SPxKKRYl1r66k1czcQy5xHW/FMZNrE6Uf6ZEXVXKKsfxWvcRMeZkDziYPe/jLZI5QZDWfAt1tYLGnhouJbVjwB65TOs2zPlq9oTd0cYW9ZrNGgaAJ0sPWovGBniPfE+uZ08ql2R0eNesXfhRJE1zmyqXOGkKY6XJGWF6Xh7QlGEe0Lg92AKGOJMKOXMglIhduxazVAQ24njmSDO2I09mH4doxdmwfWxmmMy5sP
 G3aDtLCW
 oVTScpRl73uh+BCOKw6VDtYcChTRBx/GxihC03MFtK9XrNpwMZdjBuUfgAO0VAdNB1TndS0b6wuZKeKSImgCNvRHzm5V9FZXzuaI0020lxJELDHOnwjuEsgGB+W7cUcWs/xkqq1Sq4msBsr8qj7+CRErPqdM8vRKOMHvQyID5gCyAXTGD5E7u9Mk/jpC9VOagcSyLBHH6AfxlaBoU7ITxoQ+rOCRPvE/Uq15h8c1Jps2Qb6lZGmOKjqW8YScw/GzTrYV7xIdavLTL9oF3Ut4YCbJ7kaBwLKRdhFrxcIGhsnsIdiqgy3OnAVHj5Z9NT912uTeOEIORtQBl1j/E9nC+ds9DrSzA4rJx+cHIyHWidj0AcG41r21YJg6TKulO9UYeKW5E4bkE5ALqKZdPKZZletpGx2B0LI6wAqGqmDE1xlo/eE+1jW3UXUHD9tfvaYQRao2zEA1d7Hbqcey0P0+3C+fETSUEcDDFjs+Usfg3ZrFo0M1gpt6/7wyO2Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
branch HEAD: 0b5bb03d26a268f2606e3f574b277a1105136328  Add linux-next specific files for 20261203

Error/Warning (recently discovered and may have been fixed):

    https://lore.kernel.org/oe-kbuild-all/20261204091259.z9xlzWq2-lkp@intel.com
    https://lore.kernel.org/oe-kbuild-all/20261204105341.R4vUoLyg-lkp@intel.com
    https://lore.kernel.org/oe-kbuild-all/20261204121353.mXRPm5wL-lkp@intel.com
    https://lore.kernel.org/oe-kbuild-all/20261204151033.pkINVtfr-lkp@intel.com
    https://lore.kernel.org/oe-kbuild-all/20261204161436.vzWHrHAx-lkp@intel.com

    camss-vfe.c:(.text+0x1394): undefined reference to `clk_set_rate_range'
    drivers/bluetooth/btintel_pcie.c:1049:3: warning: releasing mutex 'data->hdev->req_lock' that was not held [-Wthread-safety-analysis]
    drivers/bluetooth/btintel_pcie.c:981:2: warning: mutex 'data->hdev->req_lock' is not held on every path through here [-Wthread-safety-analysis]
    drivers/gpu/drm/msm/msm_iommu.c:738:20: error: incomplete definition of type 'const struct iommu_domain_ops'
    drivers/media/platform/qcom/camss/camss-vfe.c:1040: undefined reference to `clk_set_rate_range'
    include/linux/clk.h:1239: undefined reference to `clk_set_rate_range'

Unverified Error/Warning (likely false positive, kindly check if interested):

    https://lore.kernel.org/oe-kbuild/20261203210833.btlt3yGp-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261203215148.0vkBKGrB-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261203215151.usj110Ns-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261203225006.ajmWoLLA-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261203225427.QfSx2CjS-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261203230801.GuFm2lDG-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261203233117.TKX84rRj-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261203234531.Rz9mksPX-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261203235154.tNgK8TZd-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261204000210.B3KEhbYU-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261204001208.a5VzJCea-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261204001936.dF8lXZ3p-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261204003204.rkRCZnrq-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261204005349.tK3JzHRQ-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261204012813.I9WvnMHC-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261204014813.ngTgAI9Q-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261204021329.syOveLVN-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261204021913.EPqrDLRO-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261204023131.jpKm8trf-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261204030203.GfKY7Yz7-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261204031139.4sC8IxD8-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261204094159.dLbRDDa4-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261204140710.TMVbguLz-lkp@intel.com

    ERROR: modpost: __ex_table+0x1d28 references non-executable section '.debug_line_str'
    drivers/acpi/pfr_update.c:599:20: sparse: sparse: Initializer entry defined twice
    drivers/acpi/pfr_update.c:628:20: sparse: sparse: Initializer entry defined twice
    drivers/bluetooth/btintel_pcie_debug.c:480:14: sparse: sparse: Initializer entry defined twice
    drivers/clk/mediatek/clk-mt8189-bus.c:183:9: sparse: sparse: Initializer entry defined twice
    drivers/clk/mediatek/clk-mt8189-scp.c:60:9: sparse: sparse: Initializer entry defined twice
    drivers/clk/qcom/dprxcc0-nord.c:124:9: sparse: sparse: Initializer entry defined twice
    drivers/clk/qcom/dprxcc1-nord.c:124:9: sparse: sparse: Initializer entry defined twice
    drivers/clk/sunxi-ng/ccu-sun60i-a733.c:457:9: sparse: sparse: Initializer entry defined twice
    drivers/crypto/dwc-spacc/spacc_ahash.c:26:9: sparse: sparse: Initializer entry defined twice
    drivers/crypto/dwc-spacc/spacc_device.c:321:9: sparse: sparse: Initializer entry defined twice
    drivers/crypto/dwc-spacc/spacc_device.c:64:16: sparse: sparse: Initializer entry defined twice
    drivers/firmware/arm/psci/psci.c:804:9: sparse: sparse: Initializer entry defined twice
    drivers/firmware/arm/scmi/transports/optee.c:532:9: sparse: sparse: Initializer entry defined twice
    drivers/firmware/arm/scmi/transports/smc.c:310:9: sparse: sparse: Initializer entry defined twice
    drivers/firmware/arm/sdei.c:1052:9: sparse: sparse: Initializer entry defined twice
    drivers/gpu/drm/msm/adreno/a6xx_gmu.c:2606:9: sparse: sparse: Initializer entry defined twice
    drivers/gpu/drm/msm/adreno/a8xx_gpu_state.c:1217:17: sparse: sparse: Initializer entry defined twice
    drivers/gpu/drm/msm/adreno/adreno_snapshot.h:408:43: sparse: sparse: Initializer entry defined twice
    drivers/hid/hid-logitech-headset.c:139:17: sparse: sparse: Initializer entry defined twice
    drivers/iio/adc/mt6397-auxadc.c:378:9: sparse: sparse: Initializer entry defined twice
    drivers/iio/adc/ti-ads1262.c:2113:9: sparse: sparse: Initializer entry defined twice
    drivers/iio/adc/ti-ads1262.c:904:9: sparse: sparse: Initializer entry defined twice
    drivers/interconnect/qcom/halliday.c:1753:9: sparse: sparse: Initializer entry defined twice
    drivers/net/dsa/microchip/lan9645x/lan9645x_main.c:446:9: sparse: sparse: Initializer entry defined twice
    drivers/phy/airoha/phy-an7581-pcie.c:1274:9: sparse: sparse: Initializer entry defined twice
    drivers/phy/aspeed/phy-aspeed-pcie.c:210:9: sparse: sparse: Initializer entry defined twice
    drivers/pinctrl/qcom/pinctrl-molokai.c:1701:9: sparse: sparse: Initializer entry defined twice
    drivers/ufs/host/ufs-starfive.c:264:9: sparse: sparse: Initializer entry defined twice
    drivers/usb/typec/fusb15201.c:570:9: sparse: sparse: Initializer entry defined twice
    kernel/bpf/failing_path.c:166:23: sparse: sparse: Initializer entry defined twice
    kernel/bpf/failing_path.c:168:23: sparse: sparse: Initializer entry defined twice
    kernel/bpf/precision.c:385:15: sparse: sparse: Initializer entry defined twice
    kernel/bpf/precision.c:948:15: sparse: sparse: Initializer entry defined twice
    kernel/liveupdate/kho_core.c:184:49: sparse: sparse: Initializer entry defined twice
    kernel/liveupdate/kho_debugfs.c:33:13: sparse: sparse: Initializer entry defined twice
    kernel/liveupdate/kho_debugfs.c:34:13: sparse: sparse: Initializer entry defined twice

Error/Warning ids grouped by kconfigs:

recent_errors
|-- alpha-randconfig-r2300-20261203
|   `-- drivers-gpu-drm-amd-amdgpu-mes_v13_0.c:sparse:sparse:cast-to-restricted-__le32
|-- arc-randconfig-r2304-20261203
|   |-- drivers-gpu-drm-amd-amdgpu-..-display-amdgpu_dm-tests-amdgpu_dm_dmub_test.c:sparse:sparse:incorrect-type-in-assignment-(different-base-types)-expected-unsigned-int-usertype-list_num-got-restricted-__l
|   |-- drivers-gpu-drm-amd-amdgpu-..-display-amdgpu_dm-tests-amdgpu_dm_dmub_test.c:sparse:sparse:incorrect-type-in-assignment-(different-base-types)-expected-unsigned-int-usertype-reserved_region_id-got-rest
|   |-- drivers-gpu-drm-amd-amdgpu-..-display-amdgpu_dm-tests-amdgpu_dm_dmub_test.c:sparse:sparse:incorrect-type-in-assignment-(different-base-types)-expected-unsigned-long-long-usertype-reserved_region_size-
|   |-- drivers-gpu-drm-amd-amdgpu-..-display-amdgpu_dm-tests-amdgpu_dm_dmub_test.c:sparse:sparse:incorrect-type-in-assignment-(different-base-types)-expected-unsigned-long-long-usertype-reserved_region_start
|   |-- drivers-gpu-drm-msm-adreno-a8xx_gpu_state.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- drivers-gpu-drm-msm-adreno-adreno_snapshot.h:sparse:sparse:Initializer-entry-defined-twice
|   `-- drivers-interconnect-qcom-halliday.c:sparse:sparse:Initializer-entry-defined-twice
|-- arm64-randconfig-r2306-20261203
|   |-- drivers-firmware-arm-psci-psci.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- drivers-firmware-arm-scmi-transports-optee.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- drivers-firmware-arm-scmi-transports-smc.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- drivers-firmware-arm-sdei.c:sparse:sparse:Initializer-entry-defined-twice
|   `-- drivers-usb-typec-fusb15201.c:sparse:sparse:Initializer-entry-defined-twice
|-- arm-imx_v6_v7_defconfig
|   `-- drivers-gpu-drm-msm-msm_iommu.c:error:incomplete-definition-of-type-const-struct-iommu_domain_ops
|-- arm-randconfig-r2307-20261204
|   |-- drivers-crypto-dwc-spacc-spacc_ahash.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- drivers-crypto-dwc-spacc-spacc_device.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- drivers-iio-adc-mt6397-auxadc.c:sparse:sparse:Initializer-entry-defined-twice
|   `-- drivers-net-dsa-microchip-lan9645x-lan9645x_main.c:sparse:sparse:Initializer-entry-defined-twice
|-- hexagon-randconfig-r2302-20261203
|   `-- kernel-bpf-precision.c:sparse:sparse:Initializer-entry-defined-twice
|-- hexagon-randconfig-r2305-20261204
|   |-- drivers-crypto-dwc-spacc-spacc_ahash.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- drivers-crypto-dwc-spacc-spacc_device.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- drivers-phy-aspeed-phy-aspeed-pcie.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- kernel-bpf-failing_path.c:sparse:sparse:Initializer-entry-defined-twice
|   `-- kernel-bpf-precision.c:sparse:sparse:Initializer-entry-defined-twice
|-- i386-randconfig-2302-20261203
|   `-- kernel-bpf-precision.c:sparse:sparse:Initializer-entry-defined-twice
|-- i386-randconfig-r2302-20261204
|   |-- drivers-crypto-dwc-spacc-spacc_device.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- kernel-bpf-failing_path.c:sparse:sparse:Initializer-entry-defined-twice
|   `-- kernel-bpf-precision.c:sparse:sparse:Initializer-entry-defined-twice
|-- loongarch-randconfig-r2308-20261203
|   |-- drivers-bluetooth-btintel_pcie_debug.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- drivers-crypto-dwc-spacc-spacc_ahash.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- drivers-crypto-dwc-spacc-spacc_device.c:sparse:sparse:Initializer-entry-defined-twice
|   `-- kernel-bpf-precision.c:sparse:sparse:Initializer-entry-defined-twice
|-- m68k-randconfig-r2107-20261203
|   |-- drivers-media-platform-qcom-camss-camss-vfe.c:undefined-reference-to-clk_set_rate_range
|   `-- include-linux-clk.h:undefined-reference-to-clk_set_rate_range
|-- m68k-randconfig-r2304-20261203
|   `-- drivers-ufs-host-ufs-starfive.c:sparse:sparse:Initializer-entry-defined-twice
|-- m68k-randconfig-r2308-20261203
|   `-- drivers-clk-mediatek-clk-mt8189-scp.c:sparse:sparse:Initializer-entry-defined-twice
|-- nios2-randconfig-r2303-20261204
|   |-- drivers-clk-mediatek-clk-mt8189-bus.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- drivers-clk-qcom-dprxcc0-nord.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- drivers-clk-qcom-dprxcc1-nord.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- drivers-iio-adc-mt6397-auxadc.c:sparse:sparse:Initializer-entry-defined-twice
|   `-- drivers-usb-typec-fusb15201.c:sparse:sparse:Initializer-entry-defined-twice
|-- nios2-randconfig-r2309-20261203
|   |-- drivers-clk-qcom-dprxcc0-nord.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- drivers-clk-qcom-dprxcc1-nord.c:sparse:sparse:Initializer-entry-defined-twice
|   `-- drivers-interconnect-qcom-halliday.c:sparse:sparse:Initializer-entry-defined-twice
|-- nios2-randconfig-r2310-20261203
|   |-- kernel-bpf-failing_path.c:sparse:sparse:Initializer-entry-defined-twice
|   `-- kernel-bpf-precision.c:sparse:sparse:Initializer-entry-defined-twice
|-- openrisc-randconfig-r2309-20261204
|   |-- drivers-clk-qcom-dprxcc0-nord.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- drivers-clk-qcom-dprxcc1-nord.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- drivers-iio-adc-mt6397-auxadc.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- drivers-iio-adc-ti-ads1262.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- drivers-phy-airoha-phy-an7581-pcie.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- drivers-phy-aspeed-phy-aspeed-pcie.c:sparse:sparse:Initializer-entry-defined-twice
|   `-- drivers-pinctrl-qcom-pinctrl-molokai.c:sparse:sparse:Initializer-entry-defined-twice
|-- parisc-randconfig-r2301-20261203
|   `-- drivers-hid-hid-logitech-headset.c:sparse:sparse:Initializer-entry-defined-twice
|-- parisc-randconfig-r2306-20261204
|   |-- drivers-clk-mediatek-clk-mt8189-bus.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- drivers-clk-mediatek-clk-mt8189-scp.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- drivers-clk-sunxi-ng-ccu-sun60i-a733.c:sparse:sparse:Initializer-entry-defined-twice
|   `-- drivers-phy-aspeed-phy-aspeed-pcie.c:sparse:sparse:Initializer-entry-defined-twice
|-- powerpc64-randconfig-r2302-20261203
|   `-- drivers-gpu-drm-msm-adreno-a6xx_gmu.c:sparse:sparse:Initializer-entry-defined-twice
|-- powerpc-randconfig-r2310-20261203
|   |-- drivers-gpu-drm-msm-adreno-a8xx_gpu_state.c:sparse:sparse:Initializer-entry-defined-twice
|   `-- drivers-gpu-drm-msm-adreno-adreno_snapshot.h:sparse:sparse:Initializer-entry-defined-twice
|-- riscv-allmodconfig
|   |-- drivers-bluetooth-btintel_pcie.c:warning:mutex-data-hdev-req_lock-is-not-held-on-every-path-through-here
|   `-- drivers-bluetooth-btintel_pcie.c:warning:releasing-mutex-data-hdev-req_lock-that-was-not-held
|-- riscv-randconfig-2004-20261203
|   `-- ERROR:__ex_table-references-non-executable-section-.debug_line_str
|-- riscv-randconfig-r2303-20261203
|   |-- drivers-crypto-dwc-spacc-spacc_ahash.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- drivers-crypto-dwc-spacc-spacc_device.c:sparse:sparse:Initializer-entry-defined-twice
|   `-- drivers-iio-adc-mt6397-auxadc.c:sparse:sparse:Initializer-entry-defined-twice
|-- riscv-randconfig-r2304-20261203
|   `-- drivers-pinctrl-qcom-pinctrl-molokai.c:sparse:sparse:Initializer-entry-defined-twice
|-- s390-randconfig-r2307-20261203
|   |-- drivers-iio-adc-ti-ads1262.c:sparse:sparse:Initializer-entry-defined-twice
|   `-- drivers-phy-aspeed-phy-aspeed-pcie.c:sparse:sparse:Initializer-entry-defined-twice
|-- s390-randconfig-r2309-20261203
|   `-- kernel-bpf-precision.c:sparse:sparse:Initializer-entry-defined-twice
|-- sh-allyesconfig
|   `-- camss-vfe.c:(.text):undefined-reference-to-clk_set_rate_range
|-- sparc-randconfig-r2310-20261203
|   `-- drivers-net-dsa-microchip-lan9645x-lan9645x_main.c:sparse:sparse:Initializer-entry-defined-twice
|-- um-randconfig-r2306-20261204
|   `-- drivers-gpu-drm-amd-amdgpu-..-amdkfd-kfd_mqd_manager_v13.c:sparse:sparse:cast-removes-address-space-__user-of-expression
|-- x86_64-randconfig-2301-20261203
|   |-- kernel-liveupdate-kho_core.c:sparse:sparse:Initializer-entry-defined-twice
|   `-- kernel-liveupdate-kho_debugfs.c:sparse:sparse:Initializer-entry-defined-twice
|-- x86_64-randconfig-r2301-20261203
|   |-- drivers-crypto-dwc-spacc-spacc_ahash.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- drivers-crypto-dwc-spacc-spacc_device.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- drivers-hid-hid-logitech-headset.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- kernel-bpf-precision.c:sparse:sparse:Initializer-entry-defined-twice
|   |-- kernel-liveupdate-kho_core.c:sparse:sparse:Initializer-entry-defined-twice
|   `-- kernel-liveupdate-kho_debugfs.c:sparse:sparse:Initializer-entry-defined-twice
|-- x86_64-randconfig-r2304-20261204
|   |-- drivers-acpi-pfr_update.c:sparse:sparse:Initializer-entry-defined-twice
|   `-- drivers-crypto-dwc-spacc-spacc_device.c:sparse:sparse:Initializer-entry-defined-twice
|-- x86_64-randconfig-r2308-20261203
|   `-- drivers-acpi-pfr_update.c:sparse:sparse:Initializer-entry-defined-twice
`-- x86_64-randconfig-r2311-20261204
    |-- drivers-iio-adc-ti-ads1262.c:sparse:sparse:Initializer-entry-defined-twice
    `-- drivers-usb-typec-fusb15201.c:sparse:sparse:Initializer-entry-defined-twice

elapsed time: 1496m

configs tested: 438
configs skipped: 7

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                    allyesconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261203    gcc-12.5.0
alpha        randconfig-2000-20261203    gcc-8.5.0
alpha        randconfig-2000-20261204    gcc-8.5.0
alpha        randconfig-2001-20261203    gcc-8.5.0
alpha        randconfig-2001-20261204    gcc-8.5.0
alpha        randconfig-2200-20261203    gcc-8.5.0  smatch
arc                       allnoconfig    gcc-16.2.0
arc                      allyesconfig    clang-24
arc                         defconfig    gcc-16.2.0
arc             haps_hs_smp_defconfig    gcc-16.2.0
arc          randconfig-2000-20261203    gcc-12.5.0
arc          randconfig-2000-20261204    gcc-15.3.0
arc          randconfig-2001-20261203    gcc-12.5.0
arc          randconfig-2001-20261203    gcc-14.4.0
arc          randconfig-2001-20261204    gcc-15.3.0
arc          randconfig-2002-20261203    gcc-12.5.0
arc          randconfig-2002-20261203    gcc-8.5.0
arc          randconfig-2002-20261204    gcc-15.3.0
arc          randconfig-2003-20261203    gcc-12.5.0
arc          randconfig-2003-20261203    gcc-14.4.0
arc          randconfig-2003-20261204    gcc-15.3.0
arc          randconfig-2004-20261203    gcc-12.5.0
arc          randconfig-2004-20261203    gcc-16.2.0
arc          randconfig-2004-20261204    gcc-15.3.0
arc          randconfig-2005-20261203    gcc-12.5.0
arc          randconfig-2005-20261203    gcc-14.4.0
arc          randconfig-2005-20261204    gcc-15.3.0
arc          randconfig-2200-20261203    gcc-8.5.0  smatch
arc          randconfig-2200-20261204    gcc-8.5.0  smatch
arc         randconfig-r2104-20261203    gcc-15.3.0 cocci
arc         randconfig-r2105-20261204    clang-24   cocci
arc         randconfig-r2304-20261203    clang-22   sparse
arm                       allnoconfig    gcc-16.2.0
arm                         defconfig    gcc-16.2.0
arm                  ixp4xx_defconfig    gcc-16.2.0
arm               omap2plus_defconfig    gcc-16.2.0
arm          randconfig-2000-20261203    clang-24
arm          randconfig-2000-20261203    gcc-10.5.0
arm          randconfig-2000-20261204    gcc-15.3.0
arm          randconfig-2001-20261203    clang-24
arm          randconfig-2001-20261204    gcc-15.3.0
arm          randconfig-2002-20261203    clang-24
arm          randconfig-2002-20261203    gcc-14.4.0
arm          randconfig-2002-20261204    gcc-15.3.0
arm          randconfig-2200-20261203    clang-24   smatch
arm          randconfig-2200-20261204    gcc-8.5.0  smatch
arm         randconfig-r2300-20261203    clang-24   sparse
arm         randconfig-r2307-20261204    gcc-14     sparse
arm64                    allmodconfig    clang-24
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261203    clang-24
arm64        randconfig-2000-20261203    gcc-8.5.0
arm64        randconfig-2000-20261204    gcc-15.3.0
arm64        randconfig-2001-20261203    clang-24
arm64        randconfig-2001-20261203    gcc-13.5.0
arm64        randconfig-2001-20261204    gcc-15.3.0
arm64        randconfig-2002-20261203    clang-24
arm64        randconfig-2002-20261204    gcc-15.3.0
arm64        randconfig-2200-20261203    clang-21   smatch
arm64        randconfig-2200-20261204    gcc-14.4.0 smatch
arm64       randconfig-r2111-20261204    gcc-16.2.0 cocci
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261203    clang-24
csky         randconfig-2000-20261204    clang-24
csky         randconfig-2001-20261203    clang-24
csky         randconfig-2001-20261204    clang-24
csky         randconfig-2200-20261203    gcc-10.5.0 smatch
csky         randconfig-2200-20261204    gcc-16.2.0 smatch
csky        randconfig-r2101-20261203    gcc-16.2.0 cocci
csky        randconfig-r2103-20261203    gcc-15.3.0 cocci
csky        randconfig-r2311-20261203    gcc-14     sparse
hexagon                  allmodconfig    gcc-16.2.0
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-1000-20261204    gcc-11.5.0
hexagon      randconfig-1001-20261204    gcc-11.5.0
hexagon      randconfig-2000-20261203    clang-24
hexagon      randconfig-2000-20261204    clang-24
hexagon      randconfig-2001-20261203    clang-24
hexagon      randconfig-2001-20261204    clang-24
hexagon      randconfig-2200-20261203    clang-17   smatch
hexagon      randconfig-2200-20261204    clang-17   smatch
hexagon     randconfig-r2108-20261204    gcc-16.2.0 cocci
hexagon     randconfig-r2110-20261204    gcc-16.2.0 cocci
hexagon     randconfig-r2302-20261203    clang-22   sparse
hexagon     randconfig-r2305-20261204    gcc-8.5.0  sparse
i386                     allmodconfig    clang-22
i386                      allnoconfig    gcc-16.2.0
i386                     allyesconfig    clang-22
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261203    clang-22
i386         randconfig-2000-20261203    gcc-14
i386         randconfig-2000-20261204    gcc-14
i386         randconfig-2001-20261203    gcc-14
i386         randconfig-2001-20261204    gcc-14
i386         randconfig-2002-20261203    gcc-12
i386         randconfig-2002-20261203    gcc-14
i386         randconfig-2002-20261204    gcc-14
i386         randconfig-2003-20261203    gcc-14
i386         randconfig-2003-20261204    gcc-14
i386         randconfig-2004-20261203    gcc-14
i386         randconfig-2004-20261204    gcc-14
i386         randconfig-2005-20261203    clang-22
i386         randconfig-2005-20261203    gcc-14
i386         randconfig-2005-20261204    gcc-14
i386         randconfig-2100-20261203    clang-22   cocci
i386         randconfig-2100-20261203    gcc-14     cocci
i386         randconfig-2100-20261204    gcc-14     cocci
i386         randconfig-2101-20261203    gcc-14     cocci
i386         randconfig-2101-20261204    gcc-14     cocci
i386         randconfig-2102-20261203    gcc-14     cocci
i386         randconfig-2102-20261204    gcc-14     cocci
i386         randconfig-2103-20261203    clang-22   cocci
i386         randconfig-2103-20261203    gcc-14     cocci
i386         randconfig-2103-20261204    gcc-14     cocci
i386         randconfig-2104-20261203    clang-22   cocci
i386         randconfig-2104-20261203    gcc-14     cocci
i386         randconfig-2104-20261204    gcc-14     cocci
i386         randconfig-2105-20261203    gcc-14     cocci
i386         randconfig-2105-20261204    gcc-14     cocci
i386         randconfig-2200-20261203    gcc-14     smatch
i386         randconfig-2200-20261204    gcc-14     smatch
i386         randconfig-2300-20261203    gcc-14     sparse
i386         randconfig-2300-20261204    gcc-14     sparse
i386         randconfig-2301-20261203    gcc-14     sparse
i386         randconfig-2301-20261204    gcc-14     sparse
i386         randconfig-2302-20261203    gcc-14     sparse
i386         randconfig-2302-20261204    gcc-14     sparse
i386        randconfig-r2100-20261204    clang-24   cocci
i386        randconfig-r2104-20261204    clang-24   cocci
i386        randconfig-r2302-20261204    gcc-8.5.0  sparse
loongarch                allmodconfig    clang-24
loongarch                 allnoconfig    gcc-16.2.0
loongarch    randconfig-1000-20261204    gcc-11.5.0
loongarch    randconfig-1001-20261204    gcc-11.5.0
loongarch    randconfig-2000-20261203    gcc-16.2.0
loongarch    randconfig-2000-20261204    clang-24
loongarch    randconfig-2001-20261203    gcc-16.2.0
loongarch    randconfig-2001-20261204    clang-24
loongarch    randconfig-2200-20261203    clang-24   smatch
loongarch    randconfig-2200-20261204    clang-18   smatch
loongarch   randconfig-r2105-20261203    clang-24   cocci
loongarch   randconfig-r2111-20261203    clang-22   cocci
loongarch   randconfig-r2308-20261203    gcc-14     sparse
m68k                      allnoconfig    gcc-16.2.0
m68k                m5307c3_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261203    gcc-13.5.0
m68k         randconfig-2000-20261203    gcc-8.5.0
m68k         randconfig-2000-20261204    gcc-8.5.0
m68k         randconfig-2001-20261203    gcc-15.3.0
m68k         randconfig-2001-20261203    gcc-8.5.0
m68k         randconfig-2001-20261204    gcc-8.5.0
m68k         randconfig-2200-20261203    gcc-11.5.0 smatch
m68k         randconfig-2200-20261204    gcc-16.2.0 smatch
m68k        randconfig-r2100-20261203    gcc-12.5.0 cocci
m68k        randconfig-r2107-20261204    gcc-16.2.0 cocci
microblaze                allnoconfig    gcc-16.2.0
microblaze   randconfig-2000-20261203    gcc-16.2.0
microblaze   randconfig-2000-20261203    gcc-8.5.0
microblaze   randconfig-2000-20261204    gcc-8.5.0
microblaze   randconfig-2001-20261203    gcc-10.5.0
microblaze   randconfig-2001-20261203    gcc-8.5.0
microblaze   randconfig-2001-20261204    gcc-8.5.0
microblaze   randconfig-2200-20261203    gcc-8.5.0  smatch
microblaze   randconfig-2200-20261204    gcc-13.5.0 smatch
microblaze  randconfig-r2109-20261203    clang-22   cocci
microblaze  randconfig-r2304-20261203    gcc-10.5.0 sparse
microblaze  randconfig-r2307-20261203    gcc-14     sparse
mips                      allnoconfig    gcc-16.2.0
mips         randconfig-2000-20261203    clang-18
mips         randconfig-2000-20261203    gcc-16.2.0
mips         randconfig-2000-20261204    gcc-15.3.0
mips         randconfig-2001-20261203    gcc-16.2.0
mips         randconfig-2001-20261204    gcc-15.3.0
mips         randconfig-2002-20261203    gcc-14.4.0
mips         randconfig-2002-20261203    gcc-16.2.0
mips         randconfig-2002-20261204    gcc-15.3.0
mips         randconfig-2200-20261203    clang-17   smatch
mips         randconfig-2200-20261204    gcc-11.5.0 smatch
mips        randconfig-r2102-20261203    clang-24   cocci
mips        randconfig-r2102-20261204    clang-24   cocci
mips        randconfig-r2300-20261203    clang-22   sparse
mips               rbtx49xx_defconfig    gcc-16.2.0
nios2                    allmodconfig    clang-20
nios2                     allnoconfig    clang-24
nios2        randconfig-1000-20261204    gcc-11.5.0
nios2        randconfig-1001-20261204    gcc-11.5.0
nios2        randconfig-2000-20261203    gcc-11.5.0
nios2        randconfig-2000-20261203    gcc-16.2.0
nios2        randconfig-2000-20261204    clang-24
nios2        randconfig-2001-20261203    gcc-16.2.0
nios2        randconfig-2001-20261203    gcc-8.5.0
nios2        randconfig-2001-20261204    clang-24
nios2        randconfig-2200-20261203    gcc-10.5.0 smatch
nios2        randconfig-2200-20261204    gcc-8.5.0  smatch
nios2       randconfig-r2101-20261203    clang-24   cocci
nios2       randconfig-r2105-20261203    gcc-8.5.0  cocci
nios2       randconfig-r2303-20261204    gcc-8.5.0  sparse
openrisc                 allmodconfig    clang-20
openrisc                  allnoconfig    clang-24
openrisc     randconfig-2000-20261203    gcc-16.2.0
openrisc     randconfig-2000-20261204    gcc-15.3.0
openrisc     randconfig-2001-20261203    gcc-16.2.0
openrisc     randconfig-2001-20261204    gcc-15.3.0
openrisc     randconfig-2002-20261203    gcc-12.5.0
openrisc     randconfig-2002-20261203    gcc-16.2.0
openrisc     randconfig-2002-20261204    gcc-15.3.0
openrisc     randconfig-2200-20261203    gcc-16.2.0 smatch
openrisc     randconfig-2200-20261204    gcc-9.5.0  smatch
openrisc    randconfig-r2103-20261203    clang-24   cocci
openrisc    randconfig-r2110-20261203    clang-22   cocci
openrisc    randconfig-r2305-20261203    gcc-15.3.0 sparse
openrisc    randconfig-r2309-20261204    gcc-14     sparse
parisc                    allnoconfig    clang-24
parisc       randconfig-1000-20261204    gcc-9.5.0
parisc       randconfig-1000-20261205    gcc-16.2.0
parisc       randconfig-1001-20261204    gcc-9.5.0
parisc       randconfig-1001-20261205    gcc-16.2.0
parisc       randconfig-2000-20261203    gcc-14.4.0
parisc       randconfig-2000-20261203    gcc-16.2.0
parisc       randconfig-2000-20261204    clang-24
parisc       randconfig-2001-20261203    gcc-12.5.0
parisc       randconfig-2001-20261203    gcc-16.2.0
parisc       randconfig-2001-20261204    clang-24
parisc       randconfig-2200-20261203    gcc-16.2.0 smatch
parisc       randconfig-2200-20261204    gcc-11.5.0 smatch
parisc      randconfig-r2106-20261204    gcc-16.2.0 cocci
parisc      randconfig-r2109-20261204    gcc-16.2.0 cocci
parisc      randconfig-r2306-20261204    gcc-14     sparse
powerpc                   allnoconfig    clang-24
powerpc              chrp32_defconfig    gcc-16.2.0
powerpc      randconfig-1000-20261204    gcc-9.5.0
powerpc      randconfig-1000-20261205    gcc-16.2.0
powerpc      randconfig-1001-20261204    gcc-9.5.0
powerpc      randconfig-1001-20261205    gcc-16.2.0
powerpc      randconfig-2000-20261203    clang-17
powerpc      randconfig-2000-20261203    gcc-8.5.0
powerpc      randconfig-2000-20261204    clang-17
powerpc      randconfig-2001-20261203    clang-17
powerpc      randconfig-2001-20261203    gcc-8.5.0
powerpc      randconfig-2001-20261204    clang-17
powerpc      randconfig-2002-20261203    clang-24
powerpc      randconfig-2002-20261203    gcc-8.5.0
powerpc      randconfig-2002-20261204    clang-17
powerpc      randconfig-2200-20261203    gcc-15.3.0 smatch
powerpc      randconfig-2200-20261204    clang-24   smatch
powerpc     randconfig-r2305-20261203    clang-22   sparse
powerpc64    randconfig-1000-20261204    gcc-9.5.0
powerpc64    randconfig-1000-20261205    gcc-16.2.0
powerpc64    randconfig-1001-20261204    gcc-9.5.0
powerpc64    randconfig-1001-20261205    gcc-16.2.0
powerpc64    randconfig-2000-20261203    gcc-8.5.0
powerpc64    randconfig-2000-20261204    clang-17
powerpc64    randconfig-2001-20261203    clang-24
powerpc64    randconfig-2001-20261203    gcc-8.5.0
powerpc64    randconfig-2001-20261204    clang-17
powerpc64    randconfig-2002-20261203    clang-24
powerpc64    randconfig-2002-20261203    gcc-8.5.0
powerpc64    randconfig-2002-20261204    clang-17
powerpc64    randconfig-2200-20261203    gcc-8.5.0  smatch
powerpc64    randconfig-2200-20261204    gcc-10.5.0 smatch
powerpc64   randconfig-r2104-20261203    clang-24   cocci
riscv                    allmodconfig    clang-24
riscv                     allnoconfig    clang-24
riscv        randconfig-2000-20261203    clang-22
riscv        randconfig-2000-20261204    clang-17
riscv        randconfig-2001-20261203    clang-22
riscv        randconfig-2001-20261204    clang-17
riscv        randconfig-2002-20261203    clang-22
riscv        randconfig-2002-20261204    clang-17
riscv        randconfig-2003-20261203    clang-22
riscv        randconfig-2003-20261204    clang-17
riscv        randconfig-2004-20261203    clang-22
riscv        randconfig-2004-20261204    clang-17
riscv        randconfig-2005-20261203    clang-22
riscv        randconfig-2005-20261204    clang-17
riscv        randconfig-2200-20261203    gcc-8.5.0  smatch
riscv        randconfig-2200-20261204    gcc-8.5.0  smatch
riscv       randconfig-r2103-20261204    clang-24   cocci
riscv       randconfig-r2302-20261203    clang-22   sparse
s390                      allnoconfig    clang-24
s390         randconfig-2000-20261203    clang-22
s390         randconfig-2000-20261203    gcc-11.5.0
s390         randconfig-2000-20261204    gcc-8.5.0
s390         randconfig-2001-20261203    clang-24
s390         randconfig-2001-20261203    gcc-11.5.0
s390         randconfig-2001-20261204    gcc-8.5.0
s390         randconfig-2002-20261203    clang-22
s390         randconfig-2002-20261203    gcc-11.5.0
s390         randconfig-2002-20261204    gcc-8.5.0
s390         randconfig-2003-20261203    gcc-11.5.0
s390         randconfig-2003-20261204    gcc-8.5.0
s390         randconfig-2004-20261203    gcc-11.5.0
s390         randconfig-2004-20261203    gcc-9.5.0
s390         randconfig-2004-20261204    gcc-8.5.0
s390         randconfig-2005-20261203    clang-17
s390         randconfig-2005-20261203    gcc-11.5.0
s390         randconfig-2005-20261204    gcc-8.5.0
s390         randconfig-2200-20261203    clang-17   smatch
s390         randconfig-2200-20261204    gcc-8.5.0  smatch
s390        randconfig-r2100-20261203    clang-24   cocci
s390        randconfig-r2101-20261204    clang-24   cocci
s390        randconfig-r2107-20261203    clang-22   cocci
s390        randconfig-r2309-20261203    gcc-14     sparse
sh                       allmodconfig    gcc-16.2.0
sh                        allnoconfig    clang-24
sh           randconfig-2000-20261203    gcc-12.5.0
sh           randconfig-2000-20261204    gcc-11.5.0
sh           randconfig-2001-20261203    gcc-12.5.0
sh           randconfig-2001-20261204    gcc-11.5.0
sh           randconfig-2002-20261203    gcc-12.5.0
sh           randconfig-2002-20261204    gcc-11.5.0
sh           randconfig-2003-20261203    gcc-12.5.0
sh           randconfig-2003-20261204    gcc-11.5.0
sh           randconfig-2004-20261203    gcc-12.5.0
sh           randconfig-2004-20261204    gcc-11.5.0
sh           randconfig-2005-20261203    gcc-12.5.0
sh           randconfig-2005-20261204    gcc-11.5.0
sh           randconfig-2200-20261203    gcc-10.5.0 smatch
sh           randconfig-2200-20261204    gcc-9.5.0  smatch
sparc                     allnoconfig    clang-24
sparc        randconfig-1000-20261205    clang-24
sparc        randconfig-1001-20261205    clang-24
sparc        randconfig-2000-20261203    clang-24
sparc        randconfig-2000-20261203    gcc-12.5.0
sparc        randconfig-2000-20261204    gcc-14
sparc        randconfig-2001-20261203    clang-24
sparc        randconfig-2001-20261203    gcc-8.5.0
sparc        randconfig-2001-20261204    gcc-14
sparc        randconfig-2200-20261203    gcc-14.4.0 smatch
sparc        randconfig-2200-20261204    gcc-16.2.0 smatch
sparc64                  allmodconfig    clang-20
sparc64      randconfig-1000-20261205    clang-24
sparc64      randconfig-1001-20261205    clang-24
sparc64      randconfig-2000-20261203    clang-20
sparc64      randconfig-2000-20261203    clang-24
sparc64      randconfig-2000-20261204    gcc-14
sparc64      randconfig-2001-20261203    clang-24
sparc64      randconfig-2001-20261203    gcc-11.5.0
sparc64      randconfig-2001-20261204    gcc-14
sparc64      randconfig-2200-20261203    clang-24   smatch
sparc64      randconfig-2200-20261204    gcc-8.5.0  smatch
sparc64     randconfig-r2108-20261203    clang-22   cocci
um                        allnoconfig    clang-24
um                       allyesconfig    gcc-16.2.0
um           randconfig-1000-20261205    clang-24
um           randconfig-1001-20261205    clang-24
um           randconfig-2000-20261203    clang-24
um           randconfig-2000-20261203    gcc-14
um           randconfig-2000-20261204    gcc-14
um           randconfig-2001-20261203    clang-24
um           randconfig-2001-20261204    gcc-14
um           randconfig-2200-20261203    clang-18   smatch
um           randconfig-2200-20261204    clang-21   smatch
um          randconfig-r2102-20261203    gcc-14     cocci
um          randconfig-r2300-20261204    gcc-8.5.0  sparse
um          randconfig-r2303-20261203    clang-22   sparse
x86_64                   allmodconfig    clang-22
x86_64                    allnoconfig    clang-24
x86_64                   allyesconfig    clang-22
x86_64                          kexec    clang-22
x86_64       randconfig-1000-20261204    clang-22
x86_64       randconfig-1001-20261204    clang-22
x86_64       randconfig-1002-20261204    clang-22
x86_64       randconfig-1003-20261204    clang-22
x86_64       randconfig-1004-20261204    clang-22
x86_64       randconfig-1005-20261204    clang-22
x86_64       randconfig-2000-20261203    gcc-14
x86_64       randconfig-2000-20261204    gcc-14
x86_64       randconfig-2001-20261203    gcc-14
x86_64       randconfig-2001-20261204    gcc-14
x86_64       randconfig-2002-20261203    gcc-14
x86_64       randconfig-2002-20261204    gcc-14
x86_64       randconfig-2003-20261203    gcc-14
x86_64       randconfig-2003-20261204    gcc-14
x86_64       randconfig-2004-20261203    gcc-14
x86_64       randconfig-2004-20261204    gcc-14
x86_64       randconfig-2005-20261203    gcc-14
x86_64       randconfig-2005-20261204    gcc-14
x86_64       randconfig-2100-20261203    clang-22   cocci
x86_64       randconfig-2100-20261204    gcc-14     cocci
x86_64       randconfig-2101-20261203    gcc-14     cocci
x86_64       randconfig-2101-20261204    gcc-14     cocci
x86_64       randconfig-2102-20261203    clang-22   cocci
x86_64       randconfig-2102-20261204    gcc-14     cocci
x86_64       randconfig-2103-20261203    clang-22   cocci
x86_64       randconfig-2103-20261204    gcc-14     cocci
x86_64       randconfig-2104-20261203    clang-22   cocci
x86_64       randconfig-2104-20261204    gcc-14     cocci
x86_64       randconfig-2105-20261203    gcc-14     cocci
x86_64       randconfig-2105-20261204    gcc-14     cocci
x86_64       randconfig-2200-20261203    gcc-14     smatch
x86_64       randconfig-2200-20261204    clang-22   smatch
x86_64       randconfig-2300-20261203    gcc-14     sparse
x86_64       randconfig-2300-20261204    gcc-14     sparse
x86_64       randconfig-2301-20261203    gcc-14     sparse
x86_64       randconfig-2301-20261204    gcc-14     sparse
x86_64       randconfig-2302-20261203    gcc-14     sparse
x86_64       randconfig-2302-20261204    gcc-14     sparse
x86_64      randconfig-r2106-20261203    clang-22   cocci
x86_64      randconfig-r2301-20261203    clang-22   sparse
x86_64      randconfig-r2304-20261204    gcc-8.5.0  sparse
x86_64      randconfig-r2306-20261203    gcc-14     sparse
x86_64      randconfig-r2310-20261203    gcc-14     sparse
x86_64      randconfig-r2311-20261204    gcc-14     sparse
x86_64                       rhel-9.4    clang-22
x86_64                       rhel-9.4    gcc-14
x86_64                   rhel-9.4-bpf    clang-22
x86_64                   rhel-9.4-bpf    gcc-14
x86_64                  rhel-9.4-func    clang-22
x86_64                  rhel-9.4-func    gcc-14
x86_64            rhel-9.4-kselftests    clang-22
x86_64            rhel-9.4-kselftests    gcc-14
x86_64                 rhel-9.4-kunit    clang-22
x86_64                 rhel-9.4-kunit    gcc-14
x86_64                   rhel-9.4-ltp    clang-22
x86_64                   rhel-9.4-ltp    gcc-14
x86_64                  rhel-9.4-rust    clang-22
x86_64                  rhel-9.4-rust    clang-22
xtensa                    allnoconfig    clang-24
xtensa                   allyesconfig    clang-20
xtensa        generic_kc705_defconfig    gcc-16.2.0
xtensa       randconfig-1000-20261205    clang-24
xtensa       randconfig-1001-20261205    clang-24
xtensa       randconfig-2000-20261203    clang-24
xtensa       randconfig-2000-20261204    clang-24
xtensa       randconfig-2001-20261203    clang-24
xtensa       randconfig-2001-20261204    clang-24
xtensa       randconfig-2200-20261203    gcc-12.5.0 smatch
xtensa       randconfig-2200-20261204    gcc-11.5.0 smatch
xtensa      randconfig-r2303-20261203    gcc-15.3.0 sparse
xtensa      randconfig-r2308-20261204    gcc-14     sparse
xtensa            smp_lx200_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

