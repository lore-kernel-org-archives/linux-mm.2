Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2B2E606A6B1
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 18:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ncrxyNHD
Received: by kanga.kvack.org (Postfix)
	id D17736B00EF; Sat, 12 Dec 2026 13:39:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CC12E6B05B1; Sat, 12 Dec 2026 13:39:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BAF366B05B2; Sat, 12 Dec 2026 13:39:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 79EDE6B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 13:39:30 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id F1A8D160CCB
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 18:39:29 +0000 (UTC)
X-FDA: 85536194058.07.49D8EF5
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	by imf08.hostedemail.com (Postfix) with ESMTP id 701B1160008
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 18:39:26 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=ncrxyNHD;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf08.hostedemail.com: domain of lkp@intel.com designates 198.175.65.19 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797100768;
	b=ojwUE7q8R9ozV8B+a20E/xH7lzvp3mJk/TJ9UdfBwY03e5yBza5/MNBArOjsyeLH/FMvdK
	V6PJM1wfsNR6ysayu+2Pc3THwpeYvvnNAqWFtecxZn7Y0e6cSvIuq+TBlm2Hh4Z7zhEzC7
	tQ53/ZAFZIiN6ecg88M9KDLBRlt3pqc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797100768;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=9qirvFcfeMLEPl9OeWJVkhRWZ4oBbSRz7dKn9mO2yfg=;
	b=hTm+7nwEQwuL++ZXdFurv7J43O4U7zCgQU2hMzF+dYx0Vk3hYAiWMA6LaJqwjYNUVmuam6
	70byerXrdOHVbYkLAzWkK+yvBVgw0z4bJiSrgg/vjh8K+Js2NeGANRb5AoF4belWCoDclm
	AcfP+o4LWxlJQdv/H4ll4TJsdwr7xPs=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=ncrxyNHD;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf08.hostedemail.com: domain of lkp@intel.com designates 198.175.65.19 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797100766; x=1828636766;
  h=date:from:to:cc:subject:message-id;
  bh=9qirvFcfeMLEPl9OeWJVkhRWZ4oBbSRz7dKn9mO2yfg=;
  b=ncrxyNHDWe4vVLblT9eMm6ie+KAptv8zGptU3YVuqsxgvTSeJ7hKzyGT
   OfgAwwkKvl2KywJuNB+Ulmxpz97mbiZzF7Zxx85wXr5sIXPA2H+h0jjkV
   iXifq0i+pdZ07oUd/KUvH+LLkkgifc9QzZsn46KFjMLiqX39iot4Ulwe4
   4wmWwVhsyj3Q62b/3FBpyoqyDbvos4Xe3knNqWAVvOvErcpNMtLdTu954
   27G5MFuAy96XEpVxffNmKAKwpm7jqhVrZkrGOrmilODiMAVbOEy34XvAP
   A0mz24nBXd94E+Gbep2k3Y70HIEwF0+EXtV/11hlSJPq6zVnvhgKXY4DO
   g==;
X-CSE-ConnectionGUID: JrlrDqoTRAmigqccRWNyLQ==
X-CSE-MsgGUID: 6JC0ZDbeR7y0y7WFM49jAA==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6205487"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6205487"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 10:39:25 -0800
X-CSE-ConnectionGUID: tQZPHBm3QiqIM4BtCey5IQ==
X-CSE-MsgGUID: lwzuEln1QUioTV8RvVxxkw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16321291"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa007.fm.intel.com with ESMTP; 12 Dec 2026 10:36:49 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcRxe-00000000DS1-2Afg;
	Sat, 12 Dec 2026 18:36:46 +0000
Date: Sun, 13 Dec 2026 02:35:52 +0800
From: kernel test robot <lkp@intel.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Linux Memory Management List <linux-mm@kvack.org>,
 Mark Brown <broonie@kernel.org>
Subject: [linux-next:master] BUILD REGRESSION
 b9e6e52465c9671bf006314041a9f8fd5277f9b1
Message-ID: <20261213023552.ZX9lNPXf-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Stat-Signature: j9bhk1wgeef9ddmxdimyywyh5h96byj8
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 701B1160008
X-HE-Tag: 1797100766-243222
X-HE-Meta: U2FsdGVkX18Kiu41I9xSk1pHoLBD2muH5HMABnAN9DuK2JRFJVas0RBZwwgYw+mAHoCLHTfZxwg3P1p9outymmI7LoiU2vqQsowVuQDqJTRGhDSVginStHGHSwUlm88kIqYaXc+ySo/25NMcdSxoFxXidvpMEzO4apYITz/Y/MkhrlMdpOkoiFdwKycA0qul97RjAo75qKgqaARpjZ9QDB4VeCCN7FQQZftm5v/70985CETCAyPxMJb0UNDJqnEVmwG9cWjjsB4YfUYKHYUaUyqH0BHarHA5ZmAXa8aBQd3cXMZ7LaPlsj2Ak9QZPtzTc2m8qI4mc8zrbqm1Cna+Ao1MvoVqkp7X63eWt7iNJjWx3OIYwjL6ZwApDhlDsowb0XL7+LLN50At4dO/Nf2jx6iYiDM4trIjoHGmHwU3WT01f9FDlke5vu4bCp+nfNpDKBiJtc7YMDblpBT7GLQDHa+sWYuKZGLeK5LSC7/FPGWOM5BctgnW6juEd+tqSQcWpZq59beDr/v445nMNw1j48zNd+n9MxmROy2KnHq8s29I9jhKZzueKGD/1kq9Felj+Z1y8OIXAHwVSSqeQuJ6IUU13hJ2zKSsP8U5nxybP43ly+fulXf3OBaF44RbQytIY619krkPCbmT0gID2IXsupl2JzatyG49vdgQ/rsLBSw7Sh/1r9ikl8KFGpNZwXWFccN+OPRwrIT0k6USSNr7HQTljzeFUjTxrDk7yZ1hh6yDAobd3oEkVb19EFQdhRfhX5VklrC78BKk1UAIyJ0Ahuh4Dg7UsykveXykN9q5//8A6fNuahC5ud4eD5QaXDuR/ryT2ekDk9bkiEOQCFbYu9+ChqWLsg80+RJMNd8ZiDdKcHKOke1P1EGAmWJrKV5J+O3+yiqwq0iydNfUPy9aIa/FCLHP6bfKzeytEeSlKTtf86XgKoDO4DOWkgDveivpuT3We3d7t1FIKuLM0kk
 KPGhj0wc
 b30w24YRJk9uqc+nHoG9l2fYJgxLVrkybZJCStyV2NcubMRO5cfvRqJCHWUiSNjU1HvGk+wXY/j3BAWbVn+pOSdUJ+M/k+6ngTfaChRSTrMu9Z/kPm7uK2hu7xRgozDdmhQk6nn5lK0L8s9xkMOkZHlhPTRaBciEZI5guENwlkhgEzJTD+/X+G6rfIUBAf5OOMcvENAnZdHlbALhObqMFPH77d9RkUXloBrXqmPnaXAGQ1teYbDPPXYU4YkIZsIs/sBCRIfQLOlXkF2BRrU+BJTJ21j5zeg8SyZryQNI9aqbsMD7GadXhF/Oo8AUJFwR426Dxe8W5uWmIwBnRdLnNhdeJJCRL3XlLp5b6bTo7gZ0demQDMEAKHZwC6fByd05N5yNkRue5pzSI7lvatL5/OY9nhoB3zt0lJuUk2U/g1uufnE3ndLVDjsRBiRt+rciga8AojI83esRVFr+i3aElzYRSCk02os9AuoiVHqgUgd2aZXQL3ZTlA3fklg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
branch HEAD: b9e6e52465c9671bf006314041a9f8fd5277f9b1  Add linux-next specific files for 20261211

Error/Warning (recently discovered and may have been fixed):

    https://lore.kernel.org/oe-kbuild-all/20261211212713.kErTrPVT-lkp@intel.com
    https://lore.kernel.org/oe-kbuild-all/20261212040010.oqlqSMUk-lkp@intel.com
    https://lore.kernel.org/oe-kbuild-all/20261212053950.k0iqQdgu-lkp@intel.com
    https://lore.kernel.org/oe-kbuild-all/20261212075826.tIV0x6Gk-lkp@intel.com

    ERROR: modpost: drivers/media/platform/qcom/camss/qcom-camss.ko: symbol 'clk_set_rate_range' undefined!
    arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dtb: /ahb/apb/bus@1e7a0000/syscon@0: failed to match any schema with compatible: ['aspeed,ast2600-i3c-global', 'syscon']
    arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dtb: /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible: ['aspeed,ast2600-lhc']
    arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: /ocp/target-module@48060000/mmc@0: failed to match any schema with compatible: ['ti,omap4-hsmmc']
    arch/mips/pci/pci-xtalk-bridge.c:820:9: error: implicit declaration of function 'pci_bus_assign_resources'; did you mean 'pci_bus_claim_resources'? [-Wimplicit-function-declaration]
    include/scsi/scsi_dbg.h:34:7: error: use of undeclared identifier 'VARIABLE_LENGTH_CMD'
    include/scsi/scsi_dbg.h:35:7: error: use of undeclared identifier 'MAINTENANCE_IN'
    include/scsi/scsi_dbg.h:36:7: error: use of undeclared identifier 'MAINTENANCE_OUT'
    include/scsi/scsi_dbg.h:37:7: error: use of undeclared identifier 'PERSISTENT_RESERVE_IN'
    include/scsi/scsi_dbg.h:38:7: error: use of undeclared identifier 'PERSISTENT_RESERVE_OUT'
    include/scsi/scsi_dbg.h:39:7: error: use of undeclared identifier 'SERVICE_ACTION_IN_12'
    include/scsi/scsi_dbg.h:40:7: error: use of undeclared identifier 'SERVICE_ACTION_OUT_12'
    include/scsi/scsi_dbg.h:41:7: error: use of undeclared identifier 'SERVICE_ACTION_BIDIRECTIONAL'
    include/scsi/scsi_dbg.h:42:7: error: use of undeclared identifier 'SERVICE_ACTION_IN_16'
    include/scsi/scsi_dbg.h:43:7: error: use of undeclared identifier 'SERVICE_ACTION_OUT_16'
    include/scsi/scsi_dbg.h:44:7: error: use of undeclared identifier 'EXTENDED_COPY'
    include/scsi/scsi_dbg.h:45:7: error: use of undeclared identifier 'RECEIVE_COPY_RESULTS'
    vmlinux.o: warning: objtool: bmi323_read_raw(): unexpected end of section .text.bmi323_read_raw

Error/Warning ids grouped by kconfigs:

recent_errors
|-- arm-allnoconfig
|   |-- arch-arm-boot-dts-aspeed-aspeed-bmc-intel-jncrp.dtb:ahb-apb-bus-1e7a0000-syscon:failed-to-match-any-schema-with-compatible:aspeed-ast2600-i3c-global-syscon
|   |-- arch-arm-boot-dts-aspeed-aspeed-bmc-intel-jncrp.dtb:ahb-apb-lpc-1e789000-lhc-a0:failed-to-match-any-schema-with-compatible:aspeed-ast2600-lhc
|   `-- arch-arm-boot-dts-ti-omap-dm8168-evm.dtb:ocp-target-module-mmc:failed-to-match-any-schema-with-compatible:ti-omap4-hsmmc
|-- arm-randconfig-2005-20261212
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-EXTENDED_COPY
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-MAINTENANCE_IN
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-MAINTENANCE_OUT
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-PERSISTENT_RESERVE_IN
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-PERSISTENT_RESERVE_OUT
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-RECEIVE_COPY_RESULTS
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_BIDIRECTIONAL
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_IN_12
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_IN_16
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_OUT_12
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_OUT_16
|   `-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-VARIABLE_LENGTH_CMD
|-- hexagon-randconfig-2000-20261212
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-EXTENDED_COPY
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-MAINTENANCE_IN
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-MAINTENANCE_OUT
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-PERSISTENT_RESERVE_IN
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-PERSISTENT_RESERVE_OUT
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-RECEIVE_COPY_RESULTS
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_BIDIRECTIONAL
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_IN_12
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_IN_16
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_OUT_12
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_OUT_16
|   `-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-VARIABLE_LENGTH_CMD
|-- i386-randconfig-2301-20261212
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-EXTENDED_COPY
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-MAINTENANCE_IN
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-MAINTENANCE_OUT
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-PERSISTENT_RESERVE_IN
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-PERSISTENT_RESERVE_OUT
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-RECEIVE_COPY_RESULTS
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_BIDIRECTIONAL
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_IN_12
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_IN_16
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_OUT_12
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_OUT_16
|   `-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-VARIABLE_LENGTH_CMD
|-- i386-randconfig-2302-20261212
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-EXTENDED_COPY
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-MAINTENANCE_IN
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-MAINTENANCE_OUT
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-PERSISTENT_RESERVE_IN
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-PERSISTENT_RESERVE_OUT
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-RECEIVE_COPY_RESULTS
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_BIDIRECTIONAL
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_IN_12
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_IN_16
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_OUT_12
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_OUT_16
|   `-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-VARIABLE_LENGTH_CMD
|-- loongarch-randconfig-2000-20261211
|   `-- vmlinux.o:warning:objtool:bmi323_read_raw:unexpected-end-of-section-.text.bmi323_read_raw
|-- mips-ip27_defconfig
|   `-- arch-mips-pci-pci-xtalk-bridge.c:error:implicit-declaration-of-function-pci_bus_assign_resources
|-- mips-randconfig-2200-20261212
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-EXTENDED_COPY
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-MAINTENANCE_IN
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-MAINTENANCE_OUT
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-PERSISTENT_RESERVE_IN
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-PERSISTENT_RESERVE_OUT
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-RECEIVE_COPY_RESULTS
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_BIDIRECTIONAL
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_IN_12
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_IN_16
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_OUT_12
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_OUT_16
|   `-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-VARIABLE_LENGTH_CMD
|-- sh-allmodconfig
|   `-- ERROR:drivers-media-platform-qcom-camss-qcom-camss.ko:symbol-clk_set_rate_range-undefined
|-- um-randconfig-2000-20261212
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-EXTENDED_COPY
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-MAINTENANCE_IN
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-MAINTENANCE_OUT
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-PERSISTENT_RESERVE_IN
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-PERSISTENT_RESERVE_OUT
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-RECEIVE_COPY_RESULTS
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_BIDIRECTIONAL
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_IN_12
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_IN_16
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_OUT_12
|   |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_OUT_16
|   `-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-VARIABLE_LENGTH_CMD
`-- x86_64-randconfig-2301-20261211
    |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-EXTENDED_COPY
    |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-MAINTENANCE_IN
    |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-MAINTENANCE_OUT
    |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-PERSISTENT_RESERVE_IN
    |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-PERSISTENT_RESERVE_OUT
    |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-RECEIVE_COPY_RESULTS
    |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_BIDIRECTIONAL
    |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_IN_12
    |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_IN_16
    |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_OUT_12
    |-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-SERVICE_ACTION_OUT_16
    `-- include-scsi-scsi_dbg.h:error:use-of-undeclared-identifier-VARIABLE_LENGTH_CMD

elapsed time: 1582m

configs tested: 435
configs skipped: 7

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261211    gcc-15.3.0
alpha        randconfig-2000-20261212    gcc-8.5.0
alpha        randconfig-2001-20261211    gcc-13.5.0
alpha        randconfig-2001-20261212    gcc-8.5.0
alpha        randconfig-2200-20261211    gcc-8.5.0  smatch
alpha        randconfig-2200-20261212    gcc-10.5.0 smatch
alpha       randconfig-r2302-20261211    gcc-8.5.0  sparse
alpha       randconfig-r2306-20261212    gcc-14.4.0 sparse
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261211    gcc-11.5.0
arc          randconfig-2000-20261212    gcc-14.4.0
arc          randconfig-2001-20261211    gcc-13.5.0
arc          randconfig-2001-20261212    gcc-14.4.0
arc          randconfig-2002-20261211    gcc-8.5.0
arc          randconfig-2002-20261212    gcc-14.4.0
arc          randconfig-2003-20261211    gcc-8.5.0
arc          randconfig-2003-20261212    gcc-14.4.0
arc          randconfig-2004-20261211    gcc-8.5.0
arc          randconfig-2004-20261212    gcc-14.4.0
arc          randconfig-2005-20261211    gcc-8.5.0
arc          randconfig-2005-20261212    gcc-14.4.0
arc          randconfig-2006-20261211    gcc-8.5.0
arc          randconfig-2006-20261212    gcc-8.5.0
arc          randconfig-2007-20261211    gcc-8.5.0
arc          randconfig-2007-20261212    gcc-8.5.0
arc          randconfig-2200-20261211    gcc-9.5.0  smatch
arc          randconfig-2200-20261212    gcc-8.5.0  smatch
arc         randconfig-r2309-20261212    gcc-8.5.0  sparse
arc         randconfig-r2310-20261212    gcc-8.5.0  sparse
arm                         defconfig    clang-24
arm                         defconfig    gcc-16.2.0
arm          randconfig-2000-20261211    clang-19
arm          randconfig-2000-20261212    gcc-9.5.0
arm          randconfig-2001-20261211    clang-17
arm          randconfig-2001-20261212    gcc-9.5.0
arm          randconfig-2002-20261211    gcc-8.5.0
arm          randconfig-2002-20261212    gcc-9.5.0
arm          randconfig-2003-20261211    gcc-11.5.0
arm          randconfig-2003-20261212    gcc-8.5.0
arm          randconfig-2004-20261211    gcc-10.5.0
arm          randconfig-2004-20261212    gcc-8.5.0
arm          randconfig-2005-20261211    gcc-11.5.0
arm          randconfig-2005-20261212    gcc-8.5.0
arm          randconfig-2006-20261211    clang-19
arm          randconfig-2006-20261212    gcc-8.5.0
arm          randconfig-2200-20261211    gcc-8.5.0  smatch
arm          randconfig-2200-20261212    clang-17   smatch
arm         randconfig-r2107-20261211    gcc-10.5.0 cocci
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261211    gcc-8.5.0
arm64        randconfig-2000-20261212    gcc-9.5.0
arm64        randconfig-2001-20261211    clang-24
arm64        randconfig-2001-20261212    gcc-9.5.0
arm64        randconfig-2002-20261211    clang-17
arm64        randconfig-2002-20261212    gcc-9.5.0
arm64        randconfig-2003-20261211    gcc-8.5.0
arm64        randconfig-2003-20261212    gcc-14.4.0
arm64        randconfig-2004-20261211    clang-24
arm64        randconfig-2004-20261212    gcc-14.4.0
arm64        randconfig-2005-20261211    clang-24
arm64        randconfig-2005-20261212    gcc-14.4.0
arm64        randconfig-2006-20261211    gcc-12.5.0
arm64        randconfig-2006-20261212    gcc-14.4.0
arm64        randconfig-2200-20261212    gcc-8.5.0  smatch
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261211    gcc-11.5.0
csky         randconfig-2000-20261212    gcc-16.2.0
csky         randconfig-2001-20261211    gcc-9.5.0
csky         randconfig-2001-20261212    gcc-16.2.0
csky         randconfig-2002-20261211    gcc-11.5.0
csky         randconfig-2002-20261212    gcc-14.4.0
csky         randconfig-2003-20261211    gcc-9.5.0
csky         randconfig-2003-20261212    gcc-14.4.0
csky         randconfig-2200-20261211    gcc-9.5.0  smatch
csky         randconfig-2200-20261212    gcc-10.5.0 smatch
csky        randconfig-r2305-20261212    gcc-11.5.0 sparse
csky        randconfig-r2309-20261212    gcc-16.2.0 sparse
hexagon                     defconfig    clang-24
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261211    clang-19
hexagon      randconfig-2000-20261212    gcc-16.2.0
hexagon      randconfig-2001-20261211    clang-24
hexagon      randconfig-2001-20261212    gcc-16.2.0
hexagon      randconfig-2002-20261211    clang-24
hexagon      randconfig-2002-20261212    clang-24
hexagon      randconfig-2003-20261211    clang-21
hexagon      randconfig-2003-20261212    clang-24
hexagon      randconfig-2200-20261211    clang-20   smatch
hexagon      randconfig-2200-20261212    clang-24   smatch
i386                        defconfig    clang-22
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261211    clang-22
i386         randconfig-2000-20261212    clang-22
i386         randconfig-2001-20261211    gcc-14
i386         randconfig-2001-20261212    clang-22
i386         randconfig-2002-20261211    clang-22
i386         randconfig-2002-20261212    clang-22
i386         randconfig-2003-20261211    gcc-14
i386         randconfig-2003-20261212    clang-22
i386         randconfig-2004-20261211    gcc-14
i386         randconfig-2004-20261212    clang-22
i386         randconfig-2005-20261211    clang-22
i386         randconfig-2005-20261212    clang-22
i386         randconfig-2006-20261212    clang-22
i386         randconfig-2006-20261212    gcc-14
i386         randconfig-2007-20261212    clang-22
i386         randconfig-2007-20261212    gcc-14
i386         randconfig-2008-20261212    clang-22
i386         randconfig-2008-20261212    gcc-14
i386         randconfig-2009-20261212    clang-22
i386         randconfig-2010-20261212    clang-22
i386         randconfig-2011-20261212    clang-22
i386         randconfig-2012-20261212    clang-22
i386         randconfig-2012-20261212    gcc-14
i386         randconfig-2100-20261211    gcc-14     cocci
i386         randconfig-2100-20261212    clang-22   cocci
i386         randconfig-2101-20261211    clang-23   cocci
i386         randconfig-2101-20261212    clang-22   cocci
i386         randconfig-2102-20261211    clang-23   cocci
i386         randconfig-2102-20261212    clang-22   cocci
i386         randconfig-2103-20261211    clang-23   cocci
i386         randconfig-2103-20261212    clang-22   cocci
i386         randconfig-2104-20261211    gcc-14     cocci
i386         randconfig-2104-20261212    clang-22   cocci
i386         randconfig-2105-20261211    clang-23   cocci
i386         randconfig-2105-20261212    clang-22   cocci
i386         randconfig-2200-20261212    gcc-14     smatch
i386         randconfig-2300-20261211    clang-22   sparse
i386         randconfig-2300-20261212    clang-22   sparse
i386         randconfig-2301-20261211    clang-22   sparse
i386         randconfig-2301-20261212    clang-22   sparse
i386         randconfig-2302-20261211    gcc-14     sparse
i386         randconfig-2302-20261212    clang-22   sparse
i386        randconfig-r2108-20261211    clang-22   cocci
loongarch                   defconfig    clang-24
loongarch    randconfig-2000-20261211    clang-24
loongarch    randconfig-2000-20261212    gcc-10.5.0
loongarch    randconfig-2001-20261211    gcc-16.2.0
loongarch    randconfig-2001-20261212    gcc-10.5.0
loongarch    randconfig-2002-20261211    gcc-16.2.0
loongarch    randconfig-2002-20261212    clang-24
loongarch    randconfig-2003-20261211    gcc-16.2.0
loongarch    randconfig-2003-20261212    clang-24
loongarch    randconfig-2200-20261211    clang-21   smatch
loongarch    randconfig-2200-20261212    clang-24   smatch
loongarch   randconfig-r2109-20261211    clang-24   cocci
loongarch   randconfig-r2308-20261212    gcc-16.2.0 sparse
m68k                 amcore_defconfig    gcc-16.2.0
m68k                        defconfig    clang-24
m68k                        defconfig    gcc-16.2.0
m68k               m5275evb_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261211    gcc-14.4.0
m68k         randconfig-2000-20261212    gcc-8.5.0
m68k         randconfig-2001-20261211    gcc-8.5.0
m68k         randconfig-2001-20261212    gcc-8.5.0
m68k         randconfig-2200-20261211    gcc-16.2.0 smatch
m68k         randconfig-2200-20261212    gcc-15.3.0 smatch
m68k        randconfig-r2101-20261211    gcc-9.5.0  cocci
m68k        randconfig-r2106-20261211    gcc-8.5.0  cocci
microblaze                  defconfig    clang-24
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261211    gcc-15.3.0
microblaze   randconfig-2000-20261212    gcc-8.5.0
microblaze   randconfig-2001-20261211    gcc-8.5.0
microblaze   randconfig-2001-20261212    gcc-8.5.0
microblaze   randconfig-2200-20261211    gcc-9.5.0  smatch
microblaze   randconfig-2200-20261212    gcc-8.5.0  smatch
microblaze  randconfig-r2102-20261211    gcc-15.3.0 cocci
microblaze  randconfig-r2104-20261211    gcc-15.3.0 cocci
mips             cu1000-neo_defconfig    gcc-16.2.0
mips                   ip27_defconfig    gcc-16.2.0
mips                   ip32_defconfig    clang-17
mips         randconfig-2000-20261211    gcc-13.5.0
mips         randconfig-2000-20261212    clang-22
mips         randconfig-2001-20261211    gcc-15.3.0
mips         randconfig-2001-20261212    clang-22
mips         randconfig-2002-20261211    gcc-13.5.0
mips         randconfig-2002-20261212    clang-22
mips         randconfig-2200-20261211    clang-18   smatch
mips         randconfig-2200-20261212    clang-20   smatch
mips        randconfig-r2107-20261212    clang-18   cocci
mips                 rt305x_defconfig    gcc-16.2.0
nios2                       defconfig    clang-24
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261211    gcc-11.5.0
nios2        randconfig-2000-20261212    gcc-10.5.0
nios2        randconfig-2001-20261211    gcc-8.5.0
nios2        randconfig-2001-20261212    gcc-10.5.0
nios2        randconfig-2002-20261211    gcc-8.5.0
nios2        randconfig-2002-20261212    clang-24
nios2        randconfig-2003-20261211    gcc-9.5.0
nios2        randconfig-2003-20261212    clang-24
nios2        randconfig-2200-20261211    gcc-8.5.0  smatch
nios2        randconfig-2200-20261212    gcc-10.5.0 smatch
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261211    gcc-15.3.0
openrisc     randconfig-2000-20261212    clang-22
openrisc     randconfig-2001-20261211    gcc-16.2.0
openrisc     randconfig-2001-20261212    clang-22
openrisc     randconfig-2002-20261211    gcc-15.3.0
openrisc     randconfig-2002-20261212    clang-22
openrisc     randconfig-2200-20261211    gcc-9.5.0  smatch
openrisc     randconfig-2200-20261212    gcc-14.4.0 smatch
openrisc    randconfig-r2103-20261211    gcc-16.2.0 cocci
openrisc    randconfig-r2106-20261212    clang-18   cocci
openrisc    randconfig-r2302-20261212    gcc-11.5.0 sparse
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261211    gcc-9.5.0
parisc       randconfig-2000-20261212    gcc-10.5.0
parisc       randconfig-2001-20261211    gcc-8.5.0
parisc       randconfig-2001-20261212    gcc-10.5.0
parisc       randconfig-2002-20261211    gcc-13.5.0
parisc       randconfig-2002-20261212    clang-24
parisc       randconfig-2003-20261211    gcc-11.5.0
parisc       randconfig-2003-20261212    clang-24
parisc       randconfig-2200-20261211    gcc-15.3.0 smatch
parisc       randconfig-2200-20261212    gcc-12.5.0 smatch
parisc64                    defconfig    clang-24
parisc64                    defconfig    gcc-16.2.0
powerpc         canyonlands_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261212    clang-24
powerpc      randconfig-2000-20261212    gcc-8.5.0
powerpc      randconfig-2001-20261212    clang-24
powerpc      randconfig-2001-20261212    gcc-8.5.0
powerpc      randconfig-2002-20261212    gcc-8.5.0
powerpc      randconfig-2003-20261211    clang-17
powerpc      randconfig-2003-20261212    clang-24
powerpc      randconfig-2004-20261211    gcc-8.5.0
powerpc      randconfig-2004-20261212    clang-24
powerpc      randconfig-2200-20261211    clang-17   smatch
powerpc     randconfig-r2110-20261211    gcc-11.5.0 cocci
powerpc             sequoia_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261212    gcc-11.5.0
powerpc64    randconfig-2000-20261212    gcc-8.5.0
powerpc64    randconfig-2001-20261212    gcc-10.5.0
powerpc64    randconfig-2001-20261212    gcc-8.5.0
powerpc64    randconfig-2002-20261212    gcc-8.5.0
powerpc64    randconfig-2003-20261211    gcc-10.5.0
powerpc64    randconfig-2003-20261212    clang-24
powerpc64    randconfig-2004-20261211    gcc-8.5.0
powerpc64    randconfig-2004-20261212    clang-24
powerpc64    randconfig-2200-20261211    clang-24   smatch
powerpc64    randconfig-2200-20261212    gcc-8.5.0  smatch
powerpc64   randconfig-r2109-20261212    clang-18   cocci
powerpc64   randconfig-r2111-20261212    clang-18   cocci
powerpc64   randconfig-r2303-20261211    clang-24   sparse
powerpc64   randconfig-r2307-20261212    gcc-13.5.0 sparse
powerpc64   randconfig-r2311-20261212    gcc-10.5.0 sparse
riscv                       defconfig    clang-24
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261211    gcc-8.5.0
riscv        randconfig-2000-20261212    gcc-11.5.0
riscv        randconfig-2001-20261211    clang-24
riscv        randconfig-2001-20261212    gcc-11.5.0
riscv        randconfig-2002-20261211    clang-24
riscv        randconfig-2002-20261212    gcc-11.5.0
riscv        randconfig-2003-20261211    clang-24
riscv        randconfig-2003-20261212    gcc-11.5.0
riscv        randconfig-2004-20261211    gcc-8.5.0
riscv        randconfig-2004-20261212    gcc-11.5.0
riscv        randconfig-2005-20261211    clang-24
riscv        randconfig-2005-20261212    gcc-11.5.0
riscv        randconfig-2006-20261211    clang-17
riscv        randconfig-2006-20261212    gcc-11.5.0
riscv        randconfig-2007-20261211    clang-24
riscv        randconfig-2007-20261212    gcc-11.5.0
riscv        randconfig-2200-20261211    gcc-12.5.0 smatch
riscv        randconfig-2200-20261212    gcc-15.3.0 smatch
riscv       randconfig-r2105-20261211    clang-24   cocci
riscv       randconfig-r2305-20261211    gcc-16.2.0 sparse
riscv       randconfig-r2307-20261212    clang-17   sparse
s390                     alldefconfig    gcc-16.2.0
s390                        defconfig    clang-18
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261211    gcc-8.5.0
s390         randconfig-2000-20261212    gcc-13.5.0
s390         randconfig-2001-20261211    gcc-16.2.0
s390         randconfig-2001-20261212    gcc-13.5.0
s390         randconfig-2002-20261211    gcc-14.4.0
s390         randconfig-2002-20261212    gcc-13.5.0
s390         randconfig-2003-20261211    gcc-16.2.0
s390         randconfig-2003-20261212    gcc-13.5.0
s390         randconfig-2004-20261211    clang-24
s390         randconfig-2004-20261212    gcc-13.5.0
s390         randconfig-2005-20261211    clang-24
s390         randconfig-2005-20261212    gcc-13.5.0
s390         randconfig-2006-20261211    gcc-8.5.0
s390         randconfig-2006-20261212    gcc-11.5.0
s390         randconfig-2007-20261211    clang-24
s390         randconfig-2007-20261212    gcc-11.5.0
s390         randconfig-2200-20261211    gcc-8.5.0  smatch
s390         randconfig-2200-20261212    clang-19   smatch
s390        randconfig-r2300-20261211    clang-24   sparse
s390        randconfig-r2306-20261212    clang-17   sparse
sh                          defconfig    gcc-14
sh                          defconfig    gcc-16.2.0
sh                  r7785rp_defconfig    gcc-16.2.0
sh           randconfig-2000-20261211    gcc-15.3.0
sh           randconfig-2000-20261212    gcc-16.2.0
sh           randconfig-2001-20261211    gcc-16.2.0
sh           randconfig-2001-20261212    gcc-16.2.0
sh           randconfig-2002-20261211    gcc-11.5.0
sh           randconfig-2002-20261212    gcc-16.2.0
sh           randconfig-2003-20261211    gcc-9.5.0
sh           randconfig-2003-20261212    gcc-16.2.0
sh           randconfig-2004-20261211    gcc-16.2.0
sh           randconfig-2004-20261212    gcc-16.2.0
sh           randconfig-2005-20261211    gcc-16.2.0
sh           randconfig-2005-20261212    gcc-16.2.0
sh           randconfig-2006-20261211    gcc-11.5.0
sh           randconfig-2006-20261212    gcc-11.5.0
sh           randconfig-2007-20261211    gcc-13.5.0
sh           randconfig-2007-20261212    gcc-11.5.0
sh           randconfig-2200-20261211    gcc-13.5.0 smatch
sh           randconfig-2200-20261212    gcc-10.5.0 smatch
sh          randconfig-r2108-20261212    clang-18   cocci
sh                   se7619_defconfig    gcc-16.2.0
sh          sh7785lcr_32bit_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261211    gcc-15.3.0
sparc        randconfig-2000-20261212    gcc-8.5.0
sparc        randconfig-2001-20261211    gcc-8.5.0
sparc        randconfig-2001-20261212    gcc-8.5.0
sparc        randconfig-2002-20261212    clang-24
sparc        randconfig-2002-20261212    gcc-16.2.0
sparc        randconfig-2003-20261212    clang-24
sparc        randconfig-2003-20261212    gcc-16.2.0
sparc        randconfig-2200-20261211    gcc-13.5.0 smatch
sparc       randconfig-r2100-20261211    gcc-15.3.0 cocci
sparc       randconfig-r2110-20261212    clang-18   cocci
sparc       randconfig-r2304-20261211    gcc-8.5.0  sparse
sparc64                     defconfig    clang-24
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261211    clang-24
sparc64      randconfig-2000-20261212    gcc-8.5.0
sparc64      randconfig-2001-20261211    clang-20
sparc64      randconfig-2001-20261212    gcc-8.5.0
sparc64      randconfig-2002-20261212    clang-24
sparc64      randconfig-2002-20261212    gcc-13.5.0
sparc64      randconfig-2003-20261212    clang-20
sparc64      randconfig-2003-20261212    clang-24
sparc64      randconfig-2200-20261211    gcc-16.2.0 smatch
sparc64      randconfig-2200-20261212    clang-20   smatch
sparc64     randconfig-r2300-20261212    gcc-11.5.0 sparse
sparc64     randconfig-r2303-20261212    gcc-11.5.0 sparse
um                          defconfig    clang-24
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261211    gcc-14
um           randconfig-2000-20261212    gcc-8.5.0
um           randconfig-2001-20261211    gcc-14
um           randconfig-2001-20261212    gcc-8.5.0
um           randconfig-2002-20261212    clang-24
um           randconfig-2002-20261212    gcc-14
um           randconfig-2003-20261212    clang-24
um           randconfig-2200-20261211    gcc-14     smatch
um           randconfig-2200-20261212    clang-24   smatch
um          randconfig-r2111-20261211    gcc-14     cocci
um          randconfig-r2304-20261212    gcc-11.5.0 sparse
um                   x86_64_defconfig    clang-24
um                   x86_64_defconfig    gcc-14
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-22
x86_64       randconfig-2000-20261211    clang-22
x86_64       randconfig-2000-20261212    clang-22
x86_64       randconfig-2001-20261211    gcc-14
x86_64       randconfig-2001-20261212    clang-22
x86_64       randconfig-2002-20261211    clang-22
x86_64       randconfig-2002-20261212    clang-22
x86_64       randconfig-2003-20261211    clang-22
x86_64       randconfig-2003-20261212    clang-22
x86_64       randconfig-2004-20261211    gcc-13
x86_64       randconfig-2004-20261212    clang-22
x86_64       randconfig-2005-20261211    gcc-14
x86_64       randconfig-2005-20261212    clang-22
x86_64       randconfig-2006-20261211    clang-22
x86_64       randconfig-2006-20261212    clang-22
x86_64       randconfig-2007-20261211    clang-22
x86_64       randconfig-2007-20261212    clang-22
x86_64       randconfig-2008-20261211    gcc-14
x86_64       randconfig-2008-20261212    clang-22
x86_64       randconfig-2009-20261211    clang-22
x86_64       randconfig-2009-20261212    clang-22
x86_64       randconfig-2010-20261211    clang-22
x86_64       randconfig-2010-20261212    clang-22
x86_64       randconfig-2011-20261211    gcc-12
x86_64       randconfig-2011-20261212    clang-22
x86_64       randconfig-2100-20261211    gcc-14     cocci
x86_64       randconfig-2100-20261212    clang-23   cocci
x86_64       randconfig-2101-20261211    gcc-14     cocci
x86_64       randconfig-2101-20261212    clang-23   cocci
x86_64       randconfig-2102-20261211    gcc-14     cocci
x86_64       randconfig-2102-20261212    clang-23   cocci
x86_64       randconfig-2103-20261211    clang-22   cocci
x86_64       randconfig-2103-20261212    clang-23   cocci
x86_64       randconfig-2104-20261211    gcc-14     cocci
x86_64       randconfig-2104-20261212    clang-23   cocci
x86_64       randconfig-2105-20261211    clang-22   cocci
x86_64       randconfig-2105-20261212    clang-23   cocci
x86_64       randconfig-2200-20261211    gcc-14     smatch
x86_64       randconfig-2200-20261212    clang-23   smatch
x86_64       randconfig-2300-20261211    gcc-14     sparse
x86_64       randconfig-2300-20261212    clang-22   sparse
x86_64       randconfig-2301-20261211    clang-22   sparse
x86_64       randconfig-2301-20261212    clang-22   sparse
x86_64       randconfig-2302-20261211    gcc-14     sparse
x86_64       randconfig-2302-20261212    clang-22   sparse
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
xtensa          cadence_csp_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261211    gcc-8.5.0
xtensa       randconfig-2000-20261212    gcc-16.2.0
xtensa       randconfig-2001-20261211    gcc-11.5.0
xtensa       randconfig-2001-20261212    gcc-16.2.0
xtensa       randconfig-2002-20261212    clang-24
xtensa       randconfig-2002-20261212    gcc-14.4.0
xtensa       randconfig-2003-20261212    clang-24
xtensa       randconfig-2003-20261212    gcc-16.2.0
xtensa       randconfig-2200-20261211    gcc-8.5.0  smatch
xtensa       randconfig-2200-20261212    gcc-8.5.0  smatch
xtensa      randconfig-r2301-20261212    gcc-11.5.0 sparse
xtensa      randconfig-r2310-20261212    gcc-8.5.0  sparse
xtensa      randconfig-r2311-20261212    gcc-16.2.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

