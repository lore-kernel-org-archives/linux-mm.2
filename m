Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C64B3606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 23:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U+yUWNnD
Received: by kanga.kvack.org (Postfix)
	id 841436B05B3; Sun, 29 Nov 2026 18:49:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7CAC46B05B4; Sun, 29 Nov 2026 18:49:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6928D6B05B5; Sun, 29 Nov 2026 18:49:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 88A896B05B3
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:49:13 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D67D81A05DC
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 23:49:12 +0000 (UTC)
X-FDA: 85489800144.30.84EC109
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	by imf07.hostedemail.com (Postfix) with ESMTP id 52BE440006
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 23:49:10 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=U+yUWNnD;
	spf=pass (imf07.hostedemail.com: domain of lkp@intel.com designates 192.198.163.18 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795996151;
	b=WxuOP+YCT0tYyuFg7rPNTGjx7zYKxeKxhkeeorSI/TaYJKPy2Rhdu8rTjTzYScwa0AuH78
	GIbJr3hositJFA2f8D1DplHBn7FMuWItL/cluaTa8wES9GLRhlI4jrhZY8Ak+4+IfuKM9j
	ZkXqKCmf5/BqJOa2ICJC/frYxSwL//Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795996151;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=gZG/Bg0XtKgE+l9LJd9DpjUBwZZ6A0fIT3omySf5tvU=;
	b=10qCwgzDBCENUBJjLJ0sN/1w6+8/ZkkMtdUIxCkqysdCmx3+fe8GX8vkUELNrY8AY4mmRa
	WP9p8d4KUtc0Zw5fsKjwfm3xJcD5gpY6zmmzdfJfEaxCPgb+KVoPw6rgEDYiBhNDMFIb3h
	8k/VnZj84cpmJwjF1OXx8TfeukItrBo=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=U+yUWNnD;
	spf=pass (imf07.hostedemail.com: domain of lkp@intel.com designates 192.198.163.18 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795996151; x=1827532151;
  h=date:from:to:cc:subject:message-id;
  bh=1knr4RknPC/s6PTX7RF6Qq3UzzA4ICLosKx/PnMTp9g=;
  b=U+yUWNnDZL6pRRYRCOlUVt16Cf2X953qY/HKXh4eYxHfPprNnR5pxcJU
   9GVq3iquL7k1CFT21GiYMJyaCTBnA/IlFxlBZ6Fp/qpiKSarQgsp9WLxr
   Vf3lBmTZcI/NeiIB4a1l4v/4zoQ/A4moclsUgHfYZtsCVF2ZfQff/Cj5f
   3J22uFAubno9+gMQuforw658aMyGnevzLBOzq2dtOENMR/IXrSoZFP/EK
   mmzAetj0e+hqNbwwcZVBYhz/zQdQAJhd/ctVNlBe7ZAXMUJGTEAO1a1D9
   amqL55c9d5vP1zdJrxKQOxfFyTVEnEdTu/MH9J29TyZy1hCLj87wMI+7y
   g==;
X-CSE-ConnectionGUID: vZx0EL6TSVq/AeKbVo1F0g==
X-CSE-MsgGUID: 6gdjNOvrQHuG/yrnytiTtA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4826309"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4826309"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 15:49:10 -0800
X-CSE-ConnectionGUID: 4rgSHP0IRemWWV3FRjaPoA==
X-CSE-MsgGUID: z0PG1GrhT5ui0h0wo+byuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="13180848"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa009.jf.intel.com with ESMTP; 29 Nov 2026 15:49:07 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXodl-00000001Zhn-01La;
	Sun, 29 Nov 2026 23:49:05 +0000
Date: Mon, 30 Nov 2026 07:48:21 +0800
From: kernel test robot <lkp@intel.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Linux Memory Management List <linux-mm@kvack.org>,
 Mark Brown <broonie@kernel.org>
Subject: [linux-next:master] BUILD SUCCESS WITH WARNING
 e5aad2bdbbee783611d32599f89cea3f12f9593d
Message-ID: <20261130074821.UClkwW9M-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 52BE440006
X-Stat-Signature: t8t37pi7bks35q4s66g763sjmi1nq9oe
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795996150-768782
X-HE-Meta: U2FsdGVkX1+4LiN84mBOOTjZADbMu2WcBpvzqr/0UfBsqaFJmdDRjGyfpKCZ6lvl0M0A5JpbYbQHkHJWlgsfEe3dtZmozOz6hzU5dKAq8SH7Pq2bUxRVZBwF48Tg1kO2cvtb4J4ViSkZDBSIFGBjok4g6xMczXvLu1eXIwcta0WAEM3Jj194eWfGQomNxTBSbw0t37dKsw66b79i6w1BE/pq7vkZECYWkhGi7FgfsziXS9ILb2QJLJILyJWdXNHp67W8q1PkhBJyX2018lMpk4Jv8v+DhCFmB9JhbfeYVqSV9N2xOji5hkQ5OLCE0vlVgAn1CP1h406bHLPz685LLZ7gzTER451opb1ZriwLf/EGnqIuSlnh0GHN4OZDYaTHxGy5p5Aw0Iw979SWcKOjTK2qUJkfBxOPo8/DfhIiEveS4/0gEi45hj6PtSQsdfus/CoV11rIuR8KBAHwj1hjYKoy9jLDUs265CEbJjl7KnILoKezjdCiYAzYzGgX3jGxRkrM5Sw7dwm/bNEVeDqRpYEYya0E0g39UwxsO/I+6SHsb/qRAtRQDC5pTWG71s6F26KItHu+aQIUAS4nZSdfLuJ5eRkrNewJ/AXtZsnnLyHjnfpdBiQSpGZlq43kiPVNYCQGeIldI2DOW//qxThYlee25S6sWXlJKyyIgSn42pWAmSATJZ/kmUzETOdaaTiyAFslESB3aXb/QpDdL1bk40qR/iD14IwX02s7RhKJvut0RLsB/HGt+EEIugGBMwVf53iNiA4fxydCWEBlt9RaPk1bco4iSXZbjWMSkb6HqtSHf2HQQ1zJXUMsCpmrxrvUaM1YCxwBQCP3ZWHAEf6wpWPbJHWIwNBPbgFsI6LWmcPI4OZFCxHY1FOc+M0ISPCCAWUOX/Sjp04ABk0ExhW+BmcVGXG6whUTgxae9konDZoTycY/IfOUXhlayU0MMfNUYW/uOVkGBtdxIyqQpKl
 W2z0qi/F
 tD5VAW36+30475r1W1pepMK7wQVU71lZvjkVHO+giMhSPnwa9+UgfwLaxfj7OxSJMrS4lRCRdzOfuRfQwi55BU5Z8c2gOnZC/VbPHqSvkbHsx+Pb37zx04kWA/cYD8uRG6diLwUG49Ea3umfCwqqQea2Nv1Q8W7Lf0zoT/7AB23LRIapFljtFNaUcPMX9oD9H+D8IPtjg87Peewjx5DBJ4X0ZGM62cK5VpEYp8xpbm4jBjNVk7TXeUPfRpBWCLSi7HlxkdpA59ZsNFE5NWZuGJRnTuksuzoshOx/2vFsBq+tcmROQ8kxS7c8GqIr+WYjReXG0lNkGXl2igbf2/ik21A6RBEE4HgDZKlybozo2qsC+MhTb1ncTlQnSaTPPZUO0aMywxasicACT8EXWcAuD/aC0rrCFF0iJ4tm6estLlcUptK6amcE6PBo4rFWPgLCvzbL7i/+BdW6uD7T8OpZhWBaC/SUqULdpAxKQjEGZ7ca9UcXfc2+ghvH+LQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
branch HEAD: e5aad2bdbbee783611d32599f89cea3f12f9593d  Add linux-next specific files for 20261127

Warning (recently discovered and may have been fixed):

    https://lore.kernel.org/oe-kbuild-all/20261128123056.jdS3jO2X-lkp@intel.com
    https://lore.kernel.org/oe-kbuild-all/20261128213429.toQ99Le6-lkp@intel.com

    arch/arm64/boot/dts/qcom/shikra-cqm-evk-imx577-camera.dtb: crypto@1b3a000 (qcom,shikra-qce): 'clock-names' is a required property
    arch/arm64/boot/dts/qcom/shikra-cqm-evk-imx577-camera.dtb: crypto@1b3a000 (qcom,shikra-qce): 'clocks' is a required property
    arch/arm64/boot/dts/qcom/shikra-cqm-evk-imx577-camera.dtb: crypto@1b3a000 (qcom,shikra-qce): compatible: 'oneOf' conditional failed, one must be fixed:
    arch/arm64/boot/dts/qcom/shikra-cqm-evk.dtb: crypto@1b3a000 (qcom,shikra-qce): 'clock-names' is a required property
    arch/arm64/boot/dts/qcom/shikra-cqm-evk.dtb: crypto@1b3a000 (qcom,shikra-qce): 'clocks' is a required property
    arch/arm64/boot/dts/qcom/shikra-cqm-evk.dtb: crypto@1b3a000 (qcom,shikra-qce): compatible: 'oneOf' conditional failed, one must be fixed:
    arch/arm64/boot/dts/qcom/shikra-cqs-evk-imx577-camera.dtb: crypto@1b3a000 (qcom,shikra-qce): 'clock-names' is a required property
    arch/arm64/boot/dts/qcom/shikra-cqs-evk-imx577-camera.dtb: crypto@1b3a000 (qcom,shikra-qce): 'clocks' is a required property
    arch/arm64/boot/dts/qcom/shikra-cqs-evk-imx577-camera.dtb: crypto@1b3a000 (qcom,shikra-qce): compatible: 'oneOf' conditional failed, one must be fixed:
    arch/arm64/boot/dts/qcom/shikra-cqs-evk.dtb: crypto@1b3a000 (qcom,shikra-qce): 'clock-names' is a required property
    arch/arm64/boot/dts/qcom/shikra-cqs-evk.dtb: crypto@1b3a000 (qcom,shikra-qce): 'clocks' is a required property
    arch/arm64/boot/dts/qcom/shikra-cqs-evk.dtb: crypto@1b3a000 (qcom,shikra-qce): compatible: 'oneOf' conditional failed, one must be fixed:
    arch/arm64/boot/dts/qcom/shikra-iqs-evk-imx577-camera.dtb: crypto@1b3a000 (qcom,shikra-qce): 'clock-names' is a required property
    arch/arm64/boot/dts/qcom/shikra-iqs-evk-imx577-camera.dtb: crypto@1b3a000 (qcom,shikra-qce): 'clocks' is a required property
    arch/arm64/boot/dts/qcom/shikra-iqs-evk-imx577-camera.dtb: crypto@1b3a000 (qcom,shikra-qce): compatible: 'oneOf' conditional failed, one must be fixed:
    arch/arm64/boot/dts/qcom/shikra-iqs-evk.dtb: crypto@1b3a000 (qcom,shikra-qce): 'clock-names' is a required property
    arch/arm64/boot/dts/qcom/shikra-iqs-evk.dtb: crypto@1b3a000 (qcom,shikra-qce): 'clocks' is a required property
    arch/arm64/boot/dts/qcom/shikra-iqs-evk.dtb: crypto@1b3a000 (qcom,shikra-qce): compatible: 'oneOf' conditional failed, one must be fixed:
    arch/openrisc/include/asm/pgtable.h:329:50: warning: parameter 'pmd' set but not used [-Wunused-but-set-parameter]

Unverified Warning (likely false positive, kindly check if interested):

    https://lore.kernel.org/oe-kbuild/20261127215247.un8m5F7b-lkp@intel.com

    drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c:705:25: sparse: sparse: cast to restricted __le32
    drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c:951:28: sparse: sparse: incorrect type in assignment (different base types)
    drivers/gpu/drm/amd/amdgpu/soc_v2_0.c:298:20: sparse: sparse: cast to restricted __le32
    drivers/gpu/drm/amd/amdgpu/soc_v2_0.c:301:24: sparse: sparse: cast to restricted __le64
    fs/smb/server/tests/secdesc_kunit.c:742 ksmbd_sd_decode_offset_in_header_test() error: dereferencing freed memory 'sd' (line 738)
    fs/smb/server/tests/secdesc_kunit.c:770 t_one_ace() warn: returning freed memory 'sd' (line 769)
    fs/smb/server/tests/secdesc_kunit.c:874 ksmbd_sd_decode_encode_max_dacl_test() error: dereferencing freed memory 'sd' (line 869)
    fs/smb/server/tests/secdesc_kunit.c:876 ksmbd_sd_decode_encode_max_dacl_test() error: dereferencing freed memory 'more' (line 875)

Warning ids grouped by kconfigs:

recent_errors
|-- arm64-allnoconfig
|   |-- arch-arm64-boot-dts-qcom-shikra-cqm-evk.dtb:crypto-1b3a000-(qcom-shikra-qce):clock-names-is-a-required-property
|   |-- arch-arm64-boot-dts-qcom-shikra-cqm-evk.dtb:crypto-1b3a000-(qcom-shikra-qce):clocks-is-a-required-property
|   |-- arch-arm64-boot-dts-qcom-shikra-cqm-evk.dtb:crypto-1b3a000-(qcom-shikra-qce):compatible:oneOf-conditional-failed-one-must-be-fixed:
|   |-- arch-arm64-boot-dts-qcom-shikra-cqm-evk-imx577-camera.dtb:crypto-1b3a000-(qcom-shikra-qce):clock-names-is-a-required-property
|   |-- arch-arm64-boot-dts-qcom-shikra-cqm-evk-imx577-camera.dtb:crypto-1b3a000-(qcom-shikra-qce):clocks-is-a-required-property
|   |-- arch-arm64-boot-dts-qcom-shikra-cqm-evk-imx577-camera.dtb:crypto-1b3a000-(qcom-shikra-qce):compatible:oneOf-conditional-failed-one-must-be-fixed:
|   |-- arch-arm64-boot-dts-qcom-shikra-cqs-evk.dtb:crypto-1b3a000-(qcom-shikra-qce):clock-names-is-a-required-property
|   |-- arch-arm64-boot-dts-qcom-shikra-cqs-evk.dtb:crypto-1b3a000-(qcom-shikra-qce):clocks-is-a-required-property
|   |-- arch-arm64-boot-dts-qcom-shikra-cqs-evk.dtb:crypto-1b3a000-(qcom-shikra-qce):compatible:oneOf-conditional-failed-one-must-be-fixed:
|   |-- arch-arm64-boot-dts-qcom-shikra-cqs-evk-imx577-camera.dtb:crypto-1b3a000-(qcom-shikra-qce):clock-names-is-a-required-property
|   |-- arch-arm64-boot-dts-qcom-shikra-cqs-evk-imx577-camera.dtb:crypto-1b3a000-(qcom-shikra-qce):clocks-is-a-required-property
|   |-- arch-arm64-boot-dts-qcom-shikra-cqs-evk-imx577-camera.dtb:crypto-1b3a000-(qcom-shikra-qce):compatible:oneOf-conditional-failed-one-must-be-fixed:
|   |-- arch-arm64-boot-dts-qcom-shikra-iqs-evk.dtb:crypto-1b3a000-(qcom-shikra-qce):clock-names-is-a-required-property
|   |-- arch-arm64-boot-dts-qcom-shikra-iqs-evk.dtb:crypto-1b3a000-(qcom-shikra-qce):clocks-is-a-required-property
|   |-- arch-arm64-boot-dts-qcom-shikra-iqs-evk.dtb:crypto-1b3a000-(qcom-shikra-qce):compatible:oneOf-conditional-failed-one-must-be-fixed:
|   |-- arch-arm64-boot-dts-qcom-shikra-iqs-evk-imx577-camera.dtb:crypto-1b3a000-(qcom-shikra-qce):clock-names-is-a-required-property
|   |-- arch-arm64-boot-dts-qcom-shikra-iqs-evk-imx577-camera.dtb:crypto-1b3a000-(qcom-shikra-qce):clocks-is-a-required-property
|   `-- arch-arm64-boot-dts-qcom-shikra-iqs-evk-imx577-camera.dtb:crypto-1b3a000-(qcom-shikra-qce):compatible:oneOf-conditional-failed-one-must-be-fixed:
|-- hexagon-randconfig-2200-20261127
|   |-- fs-smb-server-tests-secdesc_kunit.c-ksmbd_sd_decode_encode_max_dacl_test()-error:dereferencing-freed-memory-more-(line-)
|   |-- fs-smb-server-tests-secdesc_kunit.c-ksmbd_sd_decode_encode_max_dacl_test()-error:dereferencing-freed-memory-sd-(line-)
|   |-- fs-smb-server-tests-secdesc_kunit.c-ksmbd_sd_decode_offset_in_header_test()-error:dereferencing-freed-memory-sd-(line-)
|   `-- fs-smb-server-tests-secdesc_kunit.c-t_one_ace()-warn:returning-freed-memory-sd-(line-)
|-- openrisc-randconfig-2200-20261128
|   `-- arch-openrisc-include-asm-pgtable.h:warning:parameter-pmd-set-but-not-used
|-- openrisc-randconfig-r2300-20261125
|   |-- drivers-gpu-drm-amd-amdgpu-sdma_v8_0.c:sparse:sparse:cast-to-restricted-__le32
|   |-- drivers-gpu-drm-amd-amdgpu-sdma_v8_0.c:sparse:sparse:incorrect-type-in-assignment-(different-base-types)-expected-unsigned-int-usertype-got-restricted-__le32-usertype
|   |-- drivers-gpu-drm-amd-amdgpu-soc_v2_0.c:sparse:sparse:cast-to-restricted-__le32
|   `-- drivers-gpu-drm-amd-amdgpu-soc_v2_0.c:sparse:sparse:cast-to-restricted-__le64
`-- powerpc-randconfig-r2309-20261128
    |-- drivers-gpu-drm-amd-amdgpu-gfx_v13_0.c:sparse:sparse:incorrect-type-in-argument-(different-address-spaces)-expected-void-const-volatile-noderef-__iomem-s-got-struct-v13_compute_mqd-mqd
    |-- drivers-gpu-drm-amd-amdgpu-gfx_v13_0.c:sparse:sparse:incorrect-type-in-argument-(different-address-spaces)-expected-void-const-volatile-noderef-__iomem-s-got-struct-v13_gfx_mqd-mqd
    |-- drivers-gpu-drm-amd-amdgpu-gfx_v13_0.c:sparse:sparse:incorrect-type-in-argument-(different-address-spaces)-expected-void-volatile-noderef-__iomem-d-got-struct-v13_compute_mqd-mqd
    `-- drivers-gpu-drm-amd-amdgpu-gfx_v13_0.c:sparse:sparse:incorrect-type-in-argument-(different-address-spaces)-expected-void-volatile-noderef-__iomem-d-got-struct-v13_gfx_mqd-mqd

elapsed time: 1044m

configs tested: 460
configs skipped: 3

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261127    gcc-10.5.0
alpha                 randconfig-2000-20261128    gcc-13.5.0
alpha                 randconfig-2001-20261127    gcc-16.2.0
alpha                 randconfig-2001-20261128    gcc-13.5.0
alpha                 randconfig-2200-20261127    gcc-12.5.0 smatch
alpha                 randconfig-2200-20261128    gcc-11.5.0 smatch
alpha                randconfig-r2100-20261128    gcc-13.5.0 cocci
alpha                randconfig-r2104-20261128    gcc-13.5.0 cocci
alpha                randconfig-r2108-20261127    gcc-10.5.0 cocci
alpha                randconfig-r2305-20261128    gcc-8.5.0  sparse
alpha                randconfig-r2306-20261128    gcc-16.2.0 sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261129    gcc-11.5.0
arc                   randconfig-1001-20261129    gcc-11.5.0
arc                   randconfig-2000-20261127    gcc-14.4.0
arc                   randconfig-2000-20261128    gcc-15.3.0
arc                   randconfig-2001-20261127    gcc-16.2.0
arc                   randconfig-2001-20261128    gcc-15.3.0
arc                   randconfig-2002-20261127    gcc-14.4.0
arc                   randconfig-2002-20261128    gcc-15.3.0
arc                   randconfig-2003-20261127    gcc-12.5.0
arc                   randconfig-2003-20261128    gcc-15.3.0
arc                   randconfig-2004-20261127    gcc-14.4.0
arc                   randconfig-2004-20261128    gcc-15.3.0
arc                   randconfig-2005-20261127    gcc-16.2.0
arc                   randconfig-2005-20261128    gcc-15.3.0
arc                   randconfig-2200-20261127    gcc-16.2.0 smatch
arc                   randconfig-2200-20261128    gcc-15.3.0 smatch
arc                  randconfig-r2110-20261127    gcc-14.4.0 cocci
arc                  randconfig-r2303-20261127    gcc-13.5.0 sparse
arc                  randconfig-r2303-20261128    gcc-8.5.0  sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                   randconfig-1000-20261129    gcc-11.5.0
arm                   randconfig-1001-20261129    gcc-11.5.0
arm                   randconfig-1002-20261129    gcc-11.5.0
arm                   randconfig-1003-20261129    gcc-11.5.0
arm                   randconfig-2000-20261127    gcc-8.5.0
arm                   randconfig-2000-20261128    clang-21
arm                   randconfig-2000-20261128    clang-24
arm                   randconfig-2001-20261127    gcc-10.5.0
arm                   randconfig-2001-20261128    clang-24
arm                   randconfig-2002-20261127    gcc-16.2.0
arm                   randconfig-2002-20261128    clang-24
arm                   randconfig-2002-20261128    gcc-11.5.0
arm                   randconfig-2200-20261127    gcc-10.5.0 smatch
arm                   randconfig-2200-20261128    clang-24   smatch
arm                  randconfig-r2101-20261128    gcc-13.5.0 cocci
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261127    clang-24
arm64                 randconfig-2000-20261128    clang-24
arm64                 randconfig-2000-20261128    gcc-10.5.0
arm64                 randconfig-2001-20261127    gcc-8.5.0
arm64                 randconfig-2001-20261128    clang-24
arm64                 randconfig-2001-20261128    gcc-16.2.0
arm64                 randconfig-2002-20261127    gcc-8.5.0
arm64                 randconfig-2002-20261128    clang-24
arm64                 randconfig-2200-20261127    clang-24   smatch
arm64                 randconfig-2200-20261128    clang-24   smatch
arm64                randconfig-r2100-20261127    clang-17   cocci
arm64                randconfig-r2105-20261127    gcc-15.3.0 cocci
arm64                randconfig-r2111-20261128    gcc-15.3.0 cocci
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261127    gcc-10.5.0
csky                  randconfig-2000-20261128    gcc-16.2.0
csky                  randconfig-2000-20261128    gcc-9.5.0
csky                  randconfig-2001-20261127    gcc-12.5.0
csky                  randconfig-2001-20261128    gcc-16.2.0
csky                  randconfig-2200-20261127    gcc-16.2.0 smatch
csky                  randconfig-2200-20261128    gcc-11.5.0 smatch
csky                 randconfig-r2107-20261127    gcc-13.5.0 cocci
csky                 randconfig-r2301-20261128    gcc-12.5.0 sparse
csky                 randconfig-r2302-20261128    gcc-8.5.0  sparse
csky                 randconfig-r2306-20261128    gcc-10.5.0 sparse
csky                 randconfig-r2311-20261127    gcc-16.2.0 sparse
csky                 randconfig-r2311-20261128    gcc-16.2.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261127    clang-24
hexagon               randconfig-2000-20261128    clang-24
hexagon               randconfig-2000-20261128    gcc-16.2.0
hexagon               randconfig-2001-20261127    clang-17
hexagon               randconfig-2001-20261128    clang-17
hexagon               randconfig-2001-20261128    gcc-16.2.0
hexagon               randconfig-2200-20261127    clang-24   smatch
hexagon               randconfig-2200-20261128    clang-24   smatch
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261129    clang-22
i386        buildonly-randconfig-1001-20261129    clang-22
i386        buildonly-randconfig-1002-20261129    clang-22
i386        buildonly-randconfig-1003-20261129    clang-22
i386        buildonly-randconfig-1004-20261129    clang-22
i386        buildonly-randconfig-1005-20261129    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261129    clang-22
i386                  randconfig-1001-20261129    clang-22
i386                  randconfig-1002-20261129    clang-22
i386                  randconfig-1003-20261129    clang-22
i386                  randconfig-1004-20261129    clang-22
i386                  randconfig-1005-20261129    clang-22
i386                  randconfig-1006-20261129    clang-22
i386                  randconfig-2000-20261127    gcc-14
i386                  randconfig-2000-20261128    clang-22
i386                  randconfig-2001-20261127    clang-22
i386                  randconfig-2001-20261128    clang-22
i386                  randconfig-2002-20261127    gcc-14
i386                  randconfig-2002-20261128    clang-22
i386                  randconfig-2003-20261127    clang-22
i386                  randconfig-2003-20261128    clang-22
i386                  randconfig-2004-20261127    clang-22
i386                  randconfig-2004-20261128    clang-22
i386                  randconfig-2005-20261127    gcc-14
i386                  randconfig-2005-20261128    clang-22
i386                  randconfig-2100-20261127    clang-22   cocci
i386                  randconfig-2100-20261128    gcc-14     cocci
i386                  randconfig-2101-20261127    clang-22   cocci
i386                  randconfig-2101-20261128    gcc-14     cocci
i386                  randconfig-2102-20261127    gcc-14     cocci
i386                  randconfig-2102-20261128    gcc-14     cocci
i386                  randconfig-2103-20261127    clang-22   cocci
i386                  randconfig-2103-20261128    gcc-14     cocci
i386                  randconfig-2104-20261127    clang-22   cocci
i386                  randconfig-2104-20261128    gcc-14     cocci
i386                  randconfig-2105-20261127    clang-22   cocci
i386                  randconfig-2105-20261128    gcc-14     cocci
i386                  randconfig-2200-20261128    gcc-14     smatch
i386                  randconfig-2300-20261127    clang-22   sparse
i386                  randconfig-2300-20261128    gcc-14     sparse
i386                  randconfig-2301-20261127    gcc-14     sparse
i386                  randconfig-2301-20261128    gcc-14     sparse
i386                  randconfig-2302-20261127    clang-22   sparse
i386                  randconfig-2302-20261128    gcc-14     sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261127    clang-24
loongarch             randconfig-2000-20261128    clang-18
loongarch             randconfig-2001-20261127    gcc-15.3.0
loongarch             randconfig-2001-20261128    clang-18
loongarch             randconfig-2200-20261127    clang-18   smatch
loongarch             randconfig-2200-20261128    clang-22   smatch
loongarch            randconfig-r2109-20261128    gcc-15.3.0 cocci
loongarch            randconfig-r2309-20261128    gcc-16.2.0 sparse
loongarch            randconfig-r2311-20261128    gcc-16.2.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261127    gcc-11.5.0
m68k                  randconfig-2000-20261128    gcc-13.5.0
m68k                  randconfig-2001-20261127    gcc-13.5.0
m68k                  randconfig-2001-20261128    gcc-13.5.0
m68k                  randconfig-2200-20261127    gcc-9.5.0  smatch
m68k                  randconfig-2200-20261128    gcc-8.5.0  smatch
m68k                 randconfig-r2107-20261128    gcc-15.3.0 cocci
m68k                 randconfig-r2304-20261128    gcc-8.5.0  sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261127    gcc-14.4.0
microblaze            randconfig-2000-20261128    gcc-13.5.0
microblaze            randconfig-2001-20261127    gcc-12.5.0
microblaze            randconfig-2001-20261128    gcc-13.5.0
microblaze            randconfig-2200-20261127    gcc-16.2.0 smatch
microblaze            randconfig-2200-20261128    gcc-11.5.0 smatch
microblaze           randconfig-r2302-20261128    gcc-15.3.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                  randconfig-2000-20261127    gcc-8.5.0
mips                  randconfig-2000-20261128    gcc-15.3.0
mips                  randconfig-2000-20261128    gcc-16.2.0
mips                  randconfig-2001-20261127    clang-24
mips                  randconfig-2001-20261128    gcc-13.5.0
mips                  randconfig-2001-20261128    gcc-16.2.0
mips                  randconfig-2002-20261127    gcc-16.2.0
mips                  randconfig-2002-20261128    gcc-15.3.0
mips                  randconfig-2002-20261128    gcc-16.2.0
mips                  randconfig-2200-20261127    clang-24   smatch
mips                  randconfig-2200-20261128    clang-17   smatch
mips                 randconfig-r2103-20261127    gcc-11.5.0 cocci
mips                 randconfig-r2300-20261128    clang-24   sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261127    gcc-10.5.0
nios2                 randconfig-2000-20261128    clang-18
nios2                 randconfig-2001-20261127    gcc-11.5.0
nios2                 randconfig-2001-20261128    clang-18
nios2                 randconfig-2200-20261127    gcc-8.5.0  smatch
nios2                 randconfig-2200-20261128    gcc-8.5.0  smatch
nios2                randconfig-r2106-20261127    gcc-8.5.0  cocci
nios2                randconfig-r2301-20261128    gcc-8.5.0  sparse
nios2                randconfig-r2307-20261127    gcc-8.5.0  sparse
nios2                randconfig-r2309-20261127    gcc-11.5.0 sparse
nios2                randconfig-r2310-20261127    gcc-10.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261127    gcc-10.5.0
openrisc              randconfig-2000-20261128    gcc-13.5.0
openrisc              randconfig-2000-20261128    gcc-16.2.0
openrisc              randconfig-2001-20261127    gcc-12.5.0
openrisc              randconfig-2001-20261128    gcc-16.2.0
openrisc              randconfig-2002-20261127    gcc-14.4.0
openrisc              randconfig-2002-20261128    gcc-16.2.0
openrisc              randconfig-2200-20261127    gcc-12.5.0 smatch
openrisc              randconfig-2200-20261128    gcc-11.5.0 smatch
openrisc             randconfig-r2103-20261128    gcc-13.5.0 cocci
openrisc             randconfig-r2106-20261128    gcc-15.3.0 cocci
openrisc             randconfig-r2307-20261128    gcc-14.4.0 sparse
openrisc             randconfig-r2307-20261128    gcc-16.2.0 sparse
openrisc             randconfig-r2308-20261128    gcc-16.2.0 sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261129    gcc-14.4.0
parisc                randconfig-1000-20261130    gcc-11.5.0
parisc                randconfig-1001-20261129    gcc-14.4.0
parisc                randconfig-1001-20261130    gcc-11.5.0
parisc                randconfig-2000-20261127    gcc-16.2.0
parisc                randconfig-2000-20261128    clang-18
parisc                randconfig-2001-20261127    gcc-8.5.0
parisc                randconfig-2001-20261128    clang-18
parisc                randconfig-2200-20261127    gcc-10.5.0 smatch
parisc                randconfig-2200-20261128    gcc-9.5.0  smatch
parisc               randconfig-r2102-20261128    gcc-13.5.0 cocci
parisc               randconfig-r2104-20261127    gcc-8.5.0  cocci
parisc               randconfig-r2303-20261128    gcc-8.5.0  sparse
parisc               randconfig-r2310-20261128    gcc-16.2.0 sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc               randconfig-1000-20261129    gcc-14.4.0
powerpc               randconfig-1000-20261130    gcc-11.5.0
powerpc               randconfig-1001-20261129    gcc-14.4.0
powerpc               randconfig-1001-20261130    gcc-11.5.0
powerpc               randconfig-2000-20261127    gcc-8.5.0
powerpc               randconfig-2000-20261128    clang-24
powerpc               randconfig-2001-20261127    gcc-9.5.0
powerpc               randconfig-2001-20261128    clang-24
powerpc               randconfig-2002-20261127    gcc-15.3.0
powerpc               randconfig-2002-20261128    clang-24
powerpc               randconfig-2200-20261127    clang-24   smatch
powerpc               randconfig-2200-20261128    clang-24   smatch
powerpc              randconfig-r2304-20261127    gcc-11.5.0 sparse
powerpc              randconfig-r2309-20261128    clang-24   sparse
powerpc64             randconfig-1000-20261129    gcc-14.4.0
powerpc64             randconfig-1000-20261130    gcc-11.5.0
powerpc64             randconfig-1001-20261129    gcc-14.4.0
powerpc64             randconfig-1001-20261130    gcc-11.5.0
powerpc64             randconfig-2000-20261127    gcc-8.5.0
powerpc64             randconfig-2000-20261128    clang-24
powerpc64             randconfig-2001-20261127    gcc-15.3.0
powerpc64             randconfig-2001-20261128    clang-24
powerpc64             randconfig-2002-20261127    clang-24
powerpc64             randconfig-2002-20261128    clang-24
powerpc64             randconfig-2200-20261127    gcc-15.3.0 smatch
powerpc64             randconfig-2200-20261128    clang-22   smatch
powerpc64            randconfig-r2302-20261127    clang-17   sparse
powerpc64            randconfig-r2304-20261128    gcc-8.5.0  sparse
powerpc64            randconfig-r2305-20261128    clang-17   sparse
powerpc64            randconfig-r2310-20261128    gcc-10.5.0 sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261127    clang-17
riscv                 randconfig-2000-20261128    clang-24
riscv                 randconfig-2001-20261127    gcc-13.5.0
riscv                 randconfig-2001-20261128    clang-24
riscv                 randconfig-2002-20261127    clang-24
riscv                 randconfig-2002-20261128    clang-24
riscv                 randconfig-2003-20261127    gcc-8.5.0
riscv                 randconfig-2003-20261128    clang-24
riscv                 randconfig-2004-20261127    clang-24
riscv                 randconfig-2004-20261128    clang-24
riscv                 randconfig-2005-20261127    gcc-9.5.0
riscv                 randconfig-2005-20261128    clang-24
riscv                 randconfig-2200-20261127    gcc-13.5.0 smatch
riscv                 randconfig-2200-20261128    clang-24   smatch
riscv                randconfig-r2300-20261128    gcc-8.5.0  sparse
riscv                randconfig-r2305-20261127    clang-24   sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261127    gcc-11.5.0
s390                  randconfig-2000-20261128    clang-17
s390                  randconfig-2001-20261127    gcc-8.5.0
s390                  randconfig-2001-20261128    clang-17
s390                  randconfig-2002-20261127    clang-24
s390                  randconfig-2002-20261128    clang-17
s390                  randconfig-2003-20261127    clang-24
s390                  randconfig-2003-20261128    clang-17
s390                  randconfig-2004-20261127    clang-24
s390                  randconfig-2004-20261128    clang-17
s390                  randconfig-2005-20261127    gcc-8.5.0
s390                  randconfig-2005-20261128    clang-17
s390                  randconfig-2200-20261127    clang-18   smatch
s390                  randconfig-2200-20261128    clang-24   smatch
s390                 randconfig-r2101-20261127    clang-24   cocci
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                    randconfig-2000-20261127    gcc-14.4.0
sh                    randconfig-2000-20261128    gcc-13.5.0
sh                    randconfig-2000-20261128    gcc-15.3.0
sh                    randconfig-2001-20261127    gcc-16.2.0
sh                    randconfig-2001-20261128    gcc-15.3.0
sh                    randconfig-2002-20261127    gcc-16.2.0
sh                    randconfig-2002-20261128    gcc-15.3.0
sh                    randconfig-2002-20261128    gcc-16.2.0
sh                    randconfig-2003-20261127    gcc-12.5.0
sh                    randconfig-2003-20261128    gcc-15.3.0
sh                    randconfig-2004-20261127    gcc-16.2.0
sh                    randconfig-2004-20261128    gcc-13.5.0
sh                    randconfig-2004-20261128    gcc-15.3.0
sh                    randconfig-2005-20261127    gcc-12.5.0
sh                    randconfig-2005-20261128    gcc-15.3.0
sh                    randconfig-2005-20261128    gcc-16.2.0
sh                    randconfig-2200-20261127    gcc-16.2.0 smatch
sh                    randconfig-2200-20261128    gcc-11.5.0 smatch
sh                   randconfig-r2105-20261128    gcc-13.5.0 cocci
sh                   randconfig-r2308-20261128    gcc-15.3.0 sparse
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261129    gcc-14
sparc                 randconfig-1000-20261130    gcc-8.5.0
sparc                 randconfig-1001-20261129    gcc-14
sparc                 randconfig-1001-20261130    gcc-8.5.0
sparc                 randconfig-2000-20261127    gcc-8.5.0
sparc                 randconfig-2000-20261128    gcc-10.5.0
sparc                 randconfig-2001-20261127    gcc-8.5.0
sparc                 randconfig-2001-20261128    gcc-10.5.0
sparc                 randconfig-2200-20261127    gcc-12.5.0 smatch
sparc                 randconfig-2200-20261128    gcc-8.5.0  smatch
sparc                randconfig-r2109-20261127    gcc-12.5.0 cocci
sparc                randconfig-r2308-20261127    gcc-8.5.0  sparse
sparc64                           allmodconfig    clang-20
sparc64               randconfig-1000-20261129    gcc-14
sparc64               randconfig-1000-20261130    gcc-8.5.0
sparc64               randconfig-1001-20261129    gcc-14
sparc64               randconfig-1001-20261130    gcc-8.5.0
sparc64               randconfig-2000-20261127    clang-24
sparc64               randconfig-2000-20261128    gcc-10.5.0
sparc64               randconfig-2001-20261127    gcc-13.5.0
sparc64               randconfig-2001-20261128    gcc-10.5.0
sparc64               randconfig-2200-20261127    clang-20   smatch
sparc64               randconfig-2200-20261128    clang-24   smatch
sparc64              randconfig-r2110-20261128    gcc-15.3.0 cocci
sparc64              randconfig-r2301-20261127    gcc-8.5.0  sparse
sparc64              randconfig-r2306-20261127    gcc-13.5.0 sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                    randconfig-1000-20261129    gcc-14
um                    randconfig-1000-20261130    gcc-8.5.0
um                    randconfig-1001-20261129    gcc-14
um                    randconfig-1001-20261130    gcc-8.5.0
um                    randconfig-2000-20261127    gcc-13
um                    randconfig-2000-20261128    gcc-10.5.0
um                    randconfig-2001-20261127    clang-24
um                    randconfig-2001-20261128    gcc-10.5.0
um                    randconfig-2200-20261127    clang-24   smatch
um                    randconfig-2200-20261128    gcc-12     smatch
um                   randconfig-r2111-20261127    gcc-14     cocci
um                   randconfig-r2300-20261127    gcc-14     sparse
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261129    gcc-14
x86_64      buildonly-randconfig-1001-20261129    gcc-14
x86_64      buildonly-randconfig-1002-20261129    gcc-14
x86_64      buildonly-randconfig-1003-20261129    gcc-14
x86_64      buildonly-randconfig-1004-20261129    gcc-14
x86_64      buildonly-randconfig-1005-20261129    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261130    clang-22
x86_64                randconfig-1001-20261130    clang-22
x86_64                randconfig-1002-20261130    clang-22
x86_64                randconfig-1003-20261130    clang-22
x86_64                randconfig-1004-20261130    clang-22
x86_64                randconfig-1005-20261130    clang-22
x86_64                randconfig-2000-20261127    gcc-14
x86_64                randconfig-2000-20261128    gcc-14
x86_64                randconfig-2001-20261127    gcc-14
x86_64                randconfig-2001-20261128    gcc-14
x86_64                randconfig-2002-20261127    gcc-12
x86_64                randconfig-2002-20261128    gcc-14
x86_64                randconfig-2003-20261127    gcc-14
x86_64                randconfig-2003-20261128    gcc-14
x86_64                randconfig-2004-20261127    gcc-14
x86_64                randconfig-2004-20261128    gcc-14
x86_64                randconfig-2005-20261127    gcc-14
x86_64                randconfig-2005-20261128    gcc-14
x86_64                randconfig-2100-20261127    clang-22   cocci
x86_64                randconfig-2100-20261128    clang-22   cocci
x86_64                randconfig-2101-20261127    gcc-14     cocci
x86_64                randconfig-2101-20261128    clang-22   cocci
x86_64                randconfig-2102-20261127    clang-22   cocci
x86_64                randconfig-2102-20261128    clang-22   cocci
x86_64                randconfig-2103-20261127    gcc-14     cocci
x86_64                randconfig-2103-20261128    clang-22   cocci
x86_64                randconfig-2104-20261127    clang-22   cocci
x86_64                randconfig-2104-20261128    clang-22   cocci
x86_64                randconfig-2105-20261127    clang-22   cocci
x86_64                randconfig-2105-20261128    clang-22   cocci
x86_64                randconfig-2200-20261127    gcc-14     smatch
x86_64                randconfig-2200-20261128    clang-22   smatch
x86_64                randconfig-2300-20261127    clang-22   sparse
x86_64                randconfig-2300-20261128    gcc-14     sparse
x86_64                randconfig-2301-20261127    gcc-13     sparse
x86_64                randconfig-2301-20261128    gcc-14     sparse
x86_64                randconfig-2302-20261127    clang-22   sparse
x86_64                randconfig-2302-20261128    gcc-14     sparse
x86_64               randconfig-r2102-20261127    gcc-14     cocci
x86_64               randconfig-r2108-20261128    gcc-15.3.0 cocci
x86_64                                rhel-9.4    clang-22
x86_64                                rhel-9.4    gcc-14
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                           rhel-9.4-func    gcc-14
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                     rhel-9.4-kselftests    gcc-14
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-1000-20261129    gcc-14
xtensa                randconfig-1000-20261130    gcc-8.5.0
xtensa                randconfig-1001-20261129    gcc-14
xtensa                randconfig-1001-20261130    gcc-8.5.0
xtensa                randconfig-2000-20261127    gcc-8.5.0
xtensa                randconfig-2000-20261128    gcc-16.2.0
xtensa                randconfig-2000-20261128    gcc-8.5.0
xtensa                randconfig-2001-20261128    gcc-13.5.0
xtensa                randconfig-2001-20261128    gcc-16.2.0
xtensa                randconfig-2200-20261127    gcc-10.5.0 smatch
xtensa                randconfig-2200-20261128    gcc-8.5.0  smatch

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

