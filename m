Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7BD4A606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 15:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YUzfcQYi
Received: by kanga.kvack.org (Postfix)
	id A73106B05BA; Wed,  9 Dec 2026 10:40:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A23D96B05BF; Wed,  9 Dec 2026 10:40:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 960C06B05C0; Wed,  9 Dec 2026 10:40:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5C2BE6B05BA
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:40:47 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 22027120403
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:40:46 +0000 (UTC)
X-FDA: 85524857292.02.B71A29C
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	by imf07.hostedemail.com (Postfix) with ESMTP id 78C8140016
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:40:43 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=YUzfcQYi;
	spf=pass (imf07.hostedemail.com: domain of lkp@intel.com designates 198.175.65.10 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796830844;
	b=kZrLZ7SgNo/8h85MdJBJe3ScLVMxjNoCjKkhFQ+PGFcuA4Nt00LkKQwNfHfXr0zeM8zGRm
	X3Il1gep+llgA/UcjKr+Eyeab9o0LVSfMIrKZdyVt/LCNB4v7o4w29TfqxfCdXaGeJhq/L
	RxaC8j9KhU8VgfEbMZ0oJvRF7WvhmVE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796830844;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=pYumWLXShRjGQNtx77vftInpD2fYPBwd4AQWgWKbbtU=;
	b=N1mc98Gl6uBVGTwko4w1+beW1F8YGJzJZOALFy7bU0rj22bAO4zVUl3f4NOWtL8KrndN54
	RqdqIyK50gy2nNaukApts0+XAP1bpFjRiXyPT5P2Qub2xvrIEr8F0nZ+cOBy/+5Ov/HObC
	xaCo1Z2enDHCjez6rVQOeuRDW7uYBjM=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=YUzfcQYi;
	spf=pass (imf07.hostedemail.com: domain of lkp@intel.com designates 198.175.65.10 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796830844; x=1828366844;
  h=date:from:to:cc:subject:message-id;
  bh=pYumWLXShRjGQNtx77vftInpD2fYPBwd4AQWgWKbbtU=;
  b=YUzfcQYi6VjMntwA/5ufpmNIaLruT7gVt8l52LMqHlZrx3sJ+RBwYNxD
   Ly3OY6I930emVhopOmStEsNWbRLprNZx2Xp0xScgcyTy6X929KDoxb8GG
   hKqg508CiuOow9xdsyGJIdermmkktcpmKIGP2k4BVNdVhZKpTTj0lIiZp
   +6d9/Lx9Dhc/c3lMALEL9j0cA0xPAWSfF+PRLCe5iXHlnZS8RkFoR5PZ1
   TZTcYxYNWcG6VpMJ1lfhQfX2eZ0Y4QEHhrq8HbaYClxUgklbhwrVKl7ta
   toMFI5oVEESIf2ITVulLwN+EEgVuxUiDspIXrubmRBdV6YRHI0SOGwZoT
   A==;
X-CSE-ConnectionGUID: /YFhp+DuQE6RfJKO/hSlCA==
X-CSE-MsgGUID: zDq9JtAoShGaqzP23MN8Hg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5746377"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5746377"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:40:43 -0800
X-CSE-ConnectionGUID: ehJO33tNTzOJKprNPE92tw==
X-CSE-MsgGUID: IvpM1mU7Qd6hqdADKgUung==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17244087"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa013.fm.intel.com with ESMTP; 09 Dec 2026 07:40:38 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbJmU-000000003E3-41Cv;
	Wed, 09 Dec 2026 15:40:34 +0000
Date: Wed, 09 Dec 2026 23:40:08 +0800
From: kernel test robot <lkp@intel.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Linux Memory Management List <linux-mm@kvack.org>,
 Mark Brown <broonie@kernel.org>
Subject: [linux-next:master] BUILD REGRESSION
 9506959bd8b31926e29de94eb4edadf4ff2b1653
Message-ID: <20261209234008.TghoD4Va-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 78C8140016
X-Stat-Signature: 8i4xywk96jdtjz8zbgg9nhya8xi5k1fx
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796830843-878035
X-HE-Meta: U2FsdGVkX1+bXMuPGYSpWcnxven4jrqwmuh7qB62lQq65HjmHb7vaLTFzBiJWdHZYKotOwLnpV//9PteqDDWi1BL0s7++D7bNWfkc/TAU0WY5SgThee4/Qb+BY3TTfkNjBMc1puNgixw0nyFmeAneE+CdEUCuhs+ELSOPZveypbI9v6rZE7NrVvYnkgCRDyOVgwt9CGhrFdrTcGIcYB9kMDeMjt2TUxCIAb/ci/TW/BMZqPsa+naBNlNb9tq92ccvqfwmDqhZmVmqewmo+TVaOYurDAl95haj0SX+yTAXt1n+YpgB1OoyQUvZih6xaua+8+MLCkJ4lro/r+6Sk8rnRYCWdhxBKMs7vKBO8rwmK7f9gxL3vsC6eKdWZMjuGh4IwT3rBnW6lbUK6UmWFOaLMbP177ugnGmPQqkIDD9A0YLewYUN81QmvpYDEwVFHirh35hoO+eXhJg7p3Kqp5fnKFBDuw+aH03VvgaOk0CFP/ot8LqFCwvaHxRp/gLUId5OhmrzPFZXzT0kkW4X5phA3mVLZbIKmJs69D/4xYKO7JadJhOMfIliSUIWyJfjWCmrszOWV/crZFqpo5afRs0QU7Ad6tNem/IFYfk6ermZ5ZQnglfZSXcZg7Fa1Ib3bKzyknHUBoipzpDUA8PBPJX4tn+82f2fycLwdOCacqRYRwMO6vGkYkwUyUnPAgHbo40FjuuBrO/ZzbUMQh3cOKZxWPxzY99JAYPz+fkSDZYgjOmcmYdyamjGqpCkoS4qOXk+hSyRQN5PHmEyTbNdG6IYD6wAgHj7xjI+n6pQ9VFtmKOmV7yHIHgkrdOHFVCZG3kJI+sTApsLZ+J45MbIMyhLkUbP/KTRoJGg3ROY4ffszzsriyumgHD4y0qgvNzslLtk08ILhtbxZ4qwt4WVkMCuIeRC+7j9pWZ5lB3Tzknkl+qpG7gq3j/w2lPcWPWU/uI8UPoud8si02tPqZ/EeF
 Uso3dzBx
 AB9v02Bbqs7DiDKcUs7n5A2D87jBuF2jw8MnPgmadFMXH4V+4f/GUxnvzJTczmNLLgrCshORaLte+QOQtV/MRnHFHhlwWwDHapx8dAwj4j3hZ7EfqcbSx6cFixvKiHpbFnkmXRLenpwahigorYmfwN/KIh9eZ1DFaWGgTY81WZeznYQ6X5sKZjbk7yxFdSFvmZA+v8lFFQ2CQO53j0O6NmE5x+SES9gAwZ44eaWVs9fOZyUCM5oY19gXPzTcIrVFk4vxBeazXcPFG7kmRqZCxKrAGoIs/v4kO3C0wQE1qqbIvuL4YI136lJ0w1S0zhlYHYxXE9aJJsrggeS5Zv6BqHXL79k1aZS/md2gaedEhkuXy6bo2N7F4H/MqwvKZyeMO7nZjKnA+yp8IphcyBJFuME769Sc1qAmSFByCckVaQ69xOCaooNsXd5MNIkXh4rt2ZpQ7i3ICn63rHB+S9S1g+JXjVWkPLSuWj8JFrqekJJ7tqWILWupvJnEgvw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
branch HEAD: 9506959bd8b31926e29de94eb4edadf4ff2b1653  Add linux-next specific files for 20261208

Error/Warning (recently discovered and may have been fixed):

    https://lore.kernel.org/oe-kbuild-all/20261208225257.PnkWB16I-lkp@intel.com
    https://lore.kernel.org/oe-kbuild-all/20261209033830.p8L0Frod-lkp@intel.com
    https://lore.kernel.org/oe-kbuild-all/20261209050027.jevV5HiA-lkp@intel.com
    https://lore.kernel.org/oe-kbuild-all/20261209073750.NOyB33XQ-lkp@intel.com
    https://lore.kernel.org/oe-kbuild-all/20261209114023.KgaWKG5L-lkp@intel.com

    arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dtb: /ahb/apb/bus@1e7a0000/syscon@0: failed to match any schema with compatible: ['aspeed,ast2600-i3c-global', 'syscon']
    arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dtb: /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible: ['aspeed,ast2600-lhc']
    arch/arm/boot/dts/marvell/kirkwood-net5big.dtb: regulators (simple-bus): leds: 'ranges' is a required property
    arch/arm/mach-orion5x/pci.c:1016:4: error: call to undeclared function 'pci_bus_assign_resources'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    arch/arm/mach-orion5x/pci.c:1016:4: error: implicit declaration of function 'pci_bus_assign_resources'; did you mean 'pci_bus_claim_resources'? [-Werror=implicit-function-declaration]
    arch/arm64/boot/dts/qcom/kaanapali-mtp.dtb: display-controller@9801000 (qcom,kaanapali-dpu): 'power-domain-names' is a required property
    arch/arm64/boot/dts/qcom/kaanapali-mtp.dtb: display-controller@9801000 (qcom,kaanapali-dpu): power-domains: [[91, 6]] is too short
    arch/arm64/boot/dts/qcom/kaanapali-qrd.dtb: display-controller@9801000 (qcom,kaanapali-dpu): power-domains: [[91, 6]] is too short
    drivers/block/drbd/drbd_nl.c:1173:1-20: iterator with update on line 1178
    drivers/block/drbd/drbd_protocol.h:654:2: warning: field  within 'struct p_twopc_request' is less aligned than 'union p_twopc_request::(anonymous at drivers/block/drbd/drbd_protocol.h:654:2)' and is usually due to 'struct p_twopc_request' being packed, which can lead to unaligned accesses [-Wunaligned-access]
    drivers/block/drbd/drbd_receiver.c:1333:2-8: preceding lock on line 1402
    drivers/block/drbd/drbd_receiver.c:2042:15-20: ERROR: reference preceded by free on line 2013
    drivers/block/drbd/drbd_receiver.c:3591:50-51: WARNING opportunity for max()
    drivers/block/drbd/drbd_state.c:1764:10-22: opportunity for str_yes_no(fail_io [ OLD ])
    drivers/block/drbd/drbd_state.c:1765:10-22: opportunity for str_yes_no(fail_io [ NEW ])
    drivers/block/drbd/drbd_state.c:1805:11-27: opportunity for str_yes_no(have_quorum [ OLD ])
    drivers/block/drbd/drbd_state.c:1806:11-27: opportunity for str_yes_no(have_quorum [ NEW ])
    drivers/block/drbd/drbd_state.c:1840:12-28: opportunity for str_yes_no(replication [ OLD ])
    drivers/block/drbd/drbd_state.c:1841:12-28: opportunity for str_yes_no(replication [ NEW ])
    drivers/block/drbd/drbd_state.c:1845:12-33: opportunity for str_yes_no(peer_replication [ OLD ])
    drivers/block/drbd/drbd_state.c:1846:12-33: opportunity for str_yes_no(peer_replication [ NEW ])
    drivers/block/drbd/drbd_transport_tcp.c:1556:3-20: opportunity for str_yes_no(old_net_conf -> tls)
    drivers/block/drbd/drbd_transport_tcp.c:1556:37-54: opportunity for str_yes_no(new_net_conf -> tls)

Error/Warning ids grouped by kconfigs:

recent_errors
|-- arc-randconfig-r2108-20261209
|   |-- drivers-block-drbd-drbd_nl.c:iterator-with-update-on-line
|   |-- drivers-block-drbd-drbd_nl.c:opportunity-for-str_enabled_disabled(new_value)
|   |-- drivers-block-drbd-drbd_receiver.c:ERROR:reference-preceded-by-free-on-line
|   |-- drivers-block-drbd-drbd_receiver.c:preceding-lock-on-line
|   |-- drivers-block-drbd-drbd_receiver.c:WARNING-opportunity-for-max()
|   |-- drivers-block-drbd-drbd_sender.c:opportunity-for-str_enabled_disabled(peer_replication)
|   |-- drivers-block-drbd-drbd_sender.c:WARNING:do_div()-does-a-by-division-please-consider-using-div64_u64-instead.
|   |-- drivers-block-drbd-drbd_state.c:opportunity-for-str_yes_no(fail_io-NEW-)
|   |-- drivers-block-drbd-drbd_state.c:opportunity-for-str_yes_no(fail_io-OLD-)
|   |-- drivers-block-drbd-drbd_state.c:opportunity-for-str_yes_no(have_quorum-NEW-)
|   |-- drivers-block-drbd-drbd_state.c:opportunity-for-str_yes_no(have_quorum-OLD-)
|   |-- drivers-block-drbd-drbd_state.c:opportunity-for-str_yes_no(peer_replication-NEW-)
|   |-- drivers-block-drbd-drbd_state.c:opportunity-for-str_yes_no(peer_replication-OLD-)
|   |-- drivers-block-drbd-drbd_state.c:opportunity-for-str_yes_no(replication-NEW-)
|   |-- drivers-block-drbd-drbd_state.c:opportunity-for-str_yes_no(replication-OLD-)
|   |-- drivers-block-drbd-drbd_transport_tcp.c:opportunity-for-str_yes_no(new_net_conf-tls)
|   `-- drivers-block-drbd-drbd_transport_tcp.c:opportunity-for-str_yes_no(old_net_conf-tls)
|-- arm64-allnoconfig
|   |-- arch-arm64-boot-dts-qcom-kaanapali-mtp.dtb:display-controller-(qcom-kaanapali-dpu):power-domain-names-is-a-required-property
|   |-- arch-arm64-boot-dts-qcom-kaanapali-mtp.dtb:display-controller-(qcom-kaanapali-dpu):power-domains:is-too-short
|   `-- arch-arm64-boot-dts-qcom-kaanapali-qrd.dtb:display-controller-(qcom-kaanapali-dpu):power-domains:is-too-short
|-- arm-allnoconfig
|   |-- arch-arm-boot-dts-aspeed-aspeed-bmc-intel-avcrp.dtb:ahb-apb-bus-1e7a0000-syscon:failed-to-match-any-schema-with-compatible:aspeed-ast2600-i3c-global-syscon
|   |-- arch-arm-boot-dts-aspeed-aspeed-bmc-intel-avcrp.dtb:ahb-apb-lpc-1e789000-lhc-a0:failed-to-match-any-schema-with-compatible:aspeed-ast2600-lhc
|   `-- arch-arm-boot-dts-marvell-kirkwood-net5big.dtb:regulators-(simple-bus):leds:ranges-is-a-required-property
|-- arm-orion5x_defconfig
|   `-- arch-arm-mach-orion5x-pci.c:error:call-to-undeclared-function-pci_bus_assign_resources-ISO-C99-and-later-do-not-support-implicit-function-declarations
|-- arm-randconfig-2000-20261208
|   `-- arch-arm-mach-orion5x-pci.c:error:implicit-declaration-of-function-pci_bus_assign_resources
`-- arm-randconfig-2004-20261209
    `-- drivers-block-drbd-drbd_protocol.h:warning:field-within-struct-p_twopc_request-is-less-aligned-than-union-p_twopc_request::(anonymous-at-drivers-block-drbd-drbd_protocol.h)-and-is-usually-due-to-struc

elapsed time: 1394m

configs tested: 400
configs skipped: 7

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261208    gcc-8.5.0
alpha                 randconfig-2001-20261208    gcc-8.5.0
alpha                 randconfig-2200-20261208    gcc-9.5.0  smatch
alpha                randconfig-r2101-20261208    gcc-8.5.0  cocci
alpha                randconfig-r2107-20261208    clang-24   cocci
alpha                randconfig-r2310-20261208    gcc-10.5.0 sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                         nsim_700_defconfig    gcc-16.2.0
arc                   randconfig-2000-20261208    gcc-8.5.0
arc                   randconfig-2001-20261208    gcc-8.5.0
arc                   randconfig-2001-20261208    gcc-9.5.0
arc                   randconfig-2002-20261208    gcc-15.3.0
arc                   randconfig-2002-20261208    gcc-8.5.0
arc                   randconfig-2003-20261208    gcc-8.5.0
arc                   randconfig-2004-20261208    gcc-11.5.0
arc                   randconfig-2004-20261208    gcc-8.5.0
arc                   randconfig-2005-20261208    gcc-13.5.0
arc                   randconfig-2005-20261208    gcc-8.5.0
arc                   randconfig-2006-20261208    gcc-15.3.0
arc                   randconfig-2007-20261208    gcc-15.3.0
arc                   randconfig-2007-20261208    gcc-8.5.0
arc                   randconfig-2200-20261208    gcc-9.5.0  smatch
arc                   randconfig-2200-20261209    gcc-8.5.0  smatch
arc                  randconfig-r2109-20261208    clang-24   cocci
arc                  randconfig-r2304-20261208    clang-24   sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                          orion5x_defconfig    gcc-16.2.0
arm                   randconfig-2000-20261208    gcc-15.3.0
arm                   randconfig-2000-20261208    gcc-8.5.0
arm                   randconfig-2001-20261208    gcc-15.3.0
arm                   randconfig-2002-20261208    clang-20
arm                   randconfig-2002-20261208    gcc-15.3.0
arm                   randconfig-2003-20261208    gcc-15.3.0
arm                   randconfig-2003-20261208    gcc-8.5.0
arm                   randconfig-2004-20261208    gcc-10.5.0
arm                   randconfig-2004-20261208    gcc-15.3.0
arm                   randconfig-2005-20261208    gcc-15.3.0
arm                   randconfig-2006-20261208    gcc-13.5.0
arm                   randconfig-2006-20261208    gcc-15.3.0
arm                   randconfig-2200-20261208    gcc-8.5.0  smatch
arm                  randconfig-r2107-20261208    clang-21   cocci
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261208    clang-21
arm64                 randconfig-2000-20261208    gcc-15.3.0
arm64                 randconfig-2001-20261208    clang-22
arm64                 randconfig-2001-20261208    gcc-15.3.0
arm64                 randconfig-2002-20261208    clang-24
arm64                 randconfig-2002-20261208    gcc-15.3.0
arm64                 randconfig-2003-20261208    gcc-10.5.0
arm64                 randconfig-2004-20261208    clang-24
arm64                 randconfig-2004-20261208    gcc-10.5.0
arm64                 randconfig-2005-20261208    clang-24
arm64                 randconfig-2005-20261208    gcc-10.5.0
arm64                 randconfig-2006-20261208    clang-17
arm64                 randconfig-2006-20261208    gcc-10.5.0
arm64                 randconfig-2200-20261208    gcc-10.5.0 smatch
arm64                randconfig-r2110-20261208    clang-24   cocci
arm64                randconfig-r2301-20261208    clang-24   sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261208    clang-24
csky                  randconfig-2000-20261208    gcc-15.3.0
csky                  randconfig-2001-20261208    clang-24
csky                  randconfig-2001-20261208    gcc-13.5.0
csky                  randconfig-2002-20261208    gcc-10.5.0
csky                  randconfig-2002-20261208    gcc-15.3.0
csky                  randconfig-2003-20261208    gcc-10.5.0
csky                  randconfig-2003-20261208    gcc-9.5.0
csky                  randconfig-2200-20261208    gcc-13.5.0 smatch
csky                 randconfig-r2104-20261208    gcc-8.5.0  cocci
csky                 randconfig-r2306-20261208    gcc-16.2.0 sparse
csky                 randconfig-r2308-20261208    gcc-16.2.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    clang-24
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261208    clang-24
hexagon               randconfig-2001-20261208    clang-24
hexagon               randconfig-2002-20261208    gcc-9.5.0
hexagon               randconfig-2003-20261208    gcc-9.5.0
hexagon               randconfig-2200-20261208    clang-24   smatch
hexagon              randconfig-r2300-20261208    clang-24   sparse
hexagon              randconfig-r2311-20261208    clang-24   sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261209    clang-22
i386        buildonly-randconfig-1001-20261209    clang-22
i386        buildonly-randconfig-1002-20261209    clang-22
i386        buildonly-randconfig-1003-20261209    clang-22
i386        buildonly-randconfig-1004-20261209    clang-22
i386        buildonly-randconfig-1005-20261209    clang-22
i386                                 defconfig    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261208    clang-22
i386                  randconfig-2000-20261208    gcc-14
i386                  randconfig-2001-20261208    gcc-14
i386                  randconfig-2002-20261208    gcc-14
i386                  randconfig-2003-20261208    clang-22
i386                  randconfig-2003-20261208    gcc-14
i386                  randconfig-2004-20261208    gcc-14
i386                  randconfig-2005-20261208    gcc-14
i386                  randconfig-2006-20261208    gcc-14
i386                  randconfig-2007-20261208    gcc-14
i386                  randconfig-2008-20261208    gcc-14
i386                  randconfig-2009-20261208    gcc-14
i386                  randconfig-2010-20261208    gcc-14
i386                  randconfig-2011-20261208    gcc-14
i386                  randconfig-2012-20261208    gcc-14
i386                  randconfig-2100-20261208    clang-22   cocci
i386                  randconfig-2101-20261208    clang-22   cocci
i386                  randconfig-2102-20261208    clang-22   cocci
i386                  randconfig-2103-20261208    clang-22   cocci
i386                  randconfig-2104-20261208    clang-22   cocci
i386                  randconfig-2105-20261208    clang-22   cocci
i386                  randconfig-2200-20261208    clang-22   smatch
i386                  randconfig-2300-20261208    clang-22   sparse
i386                  randconfig-2300-20261208    gcc-12     sparse
i386                  randconfig-2301-20261208    clang-22   sparse
i386                  randconfig-2301-20261208    gcc-14     sparse
i386                  randconfig-2302-20261208    clang-22   sparse
i386                  randconfig-2302-20261208    gcc-14     sparse
i386                 randconfig-r2111-20261208    clang-24   cocci
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261208    clang-24
loongarch             randconfig-2000-20261208    gcc-16.2.0
loongarch             randconfig-2001-20261208    gcc-16.2.0
loongarch             randconfig-2002-20261208    gcc-9.5.0
loongarch             randconfig-2003-20261208    gcc-9.5.0
loongarch             randconfig-2200-20261208    clang-21   smatch
loongarch            randconfig-r2105-20261208    gcc-12.5.0 cocci
loongarch            randconfig-r2303-20261208    clang-24   sparse
loongarch            randconfig-r2310-20261208    gcc-16.2.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                                 defconfig    gcc-16.2.0
m68k                        m5329evb_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261208    gcc-8.5.0
m68k                  randconfig-2001-20261208    gcc-12.5.0
m68k                  randconfig-2001-20261208    gcc-8.5.0
m68k                  randconfig-2200-20261208    gcc-8.5.0  smatch
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze                           defconfig    gcc-16.2.0
microblaze                       mmu_defconfig    gcc-16.2.0
microblaze            randconfig-2000-20261208    gcc-8.5.0
microblaze            randconfig-2001-20261208    gcc-8.5.0
microblaze            randconfig-2200-20261208    gcc-9.5.0  smatch
microblaze           randconfig-r2103-20261208    gcc-8.5.0  cocci
microblaze           randconfig-r2104-20261208    gcc-15.3.0 cocci
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                            ip28_defconfig    gcc-16.2.0
mips                      loongson2k_defconfig    gcc-16.2.0
mips                         maltaup_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261208    clang-22
mips                  randconfig-2000-20261208    gcc-15.3.0
mips                  randconfig-2001-20261208    gcc-15.3.0
mips                  randconfig-2002-20261208    clang-24
mips                  randconfig-2002-20261208    gcc-15.3.0
mips                  randconfig-2200-20261208    clang-17   smatch
mips                  randconfig-2200-20261208    clang-24   smatch
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                                defconfig    gcc-11.5.0
nios2                 randconfig-2000-20261208    gcc-16.2.0
nios2                 randconfig-2000-20261208    gcc-8.5.0
nios2                 randconfig-2001-20261208    gcc-11.5.0
nios2                 randconfig-2001-20261208    gcc-16.2.0
nios2                 randconfig-2002-20261208    gcc-9.5.0
nios2                 randconfig-2003-20261208    gcc-9.5.0
nios2                 randconfig-2200-20261208    gcc-11.5.0 smatch
nios2                randconfig-r2105-20261208    gcc-8.5.0  cocci
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261208    gcc-15.3.0
openrisc              randconfig-2001-20261208    gcc-13.5.0
openrisc              randconfig-2001-20261208    gcc-15.3.0
openrisc              randconfig-2002-20261208    gcc-15.3.0
openrisc              randconfig-2200-20261208    gcc-13.5.0 smatch
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-2000-20261208    gcc-16.2.0
parisc                randconfig-2000-20261208    gcc-8.5.0
parisc                randconfig-2001-20261208    gcc-11.5.0
parisc                randconfig-2001-20261208    gcc-16.2.0
parisc                randconfig-2002-20261208    gcc-13.5.0
parisc                randconfig-2003-20261208    gcc-13.5.0
parisc                randconfig-2003-20261208    gcc-8.5.0
parisc                randconfig-2200-20261208    gcc-8.5.0  smatch
parisc64                             defconfig    clang-24
parisc64                             defconfig    gcc-16.2.0
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc               randconfig-2000-20261208    clang-24
powerpc               randconfig-2000-20261208    gcc-10.5.0
powerpc               randconfig-2001-20261208    clang-22
powerpc               randconfig-2001-20261208    clang-24
powerpc               randconfig-2002-20261208    clang-24
powerpc               randconfig-2003-20261208    clang-24
powerpc               randconfig-2003-20261208    gcc-13.5.0
powerpc               randconfig-2004-20261208    clang-24
powerpc               randconfig-2004-20261208    gcc-13.5.0
powerpc               randconfig-2200-20261208    gcc-12.5.0 smatch
powerpc              randconfig-r2101-20261208    gcc-8.5.0  cocci
powerpc              randconfig-r2108-20261208    clang-24   cocci
powerpc64             randconfig-2000-20261208    clang-24
powerpc64             randconfig-2001-20261208    clang-19
powerpc64             randconfig-2001-20261208    clang-24
powerpc64             randconfig-2002-20261208    clang-24
powerpc64             randconfig-2003-20261208    clang-24
powerpc64             randconfig-2003-20261208    gcc-13.5.0
powerpc64             randconfig-2004-20261208    clang-24
powerpc64             randconfig-2004-20261208    gcc-13.5.0
powerpc64             randconfig-2200-20261208    gcc-10.5.0 smatch
powerpc64            randconfig-r2100-20261208    gcc-8.5.0  cocci
powerpc64            randconfig-r2103-20261208    clang-22   cocci
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261208    clang-24
riscv                 randconfig-2001-20261208    clang-24
riscv                 randconfig-2001-20261208    gcc-8.5.0
riscv                 randconfig-2002-20261208    clang-24
riscv                 randconfig-2003-20261208    clang-17
riscv                 randconfig-2003-20261208    clang-24
riscv                 randconfig-2004-20261208    clang-24
riscv                 randconfig-2005-20261208    clang-24
riscv                 randconfig-2006-20261208    gcc-11.5.0
riscv                 randconfig-2007-20261208    gcc-11.5.0
riscv                 randconfig-2200-20261208    gcc-12.5.0 smatch
riscv                randconfig-r2302-20261208    clang-24   sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    clang-18
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261208    clang-17
s390                  randconfig-2001-20261208    clang-17
s390                  randconfig-2001-20261208    clang-24
s390                  randconfig-2002-20261208    clang-17
s390                  randconfig-2003-20261208    clang-17
s390                  randconfig-2004-20261208    clang-17
s390                  randconfig-2005-20261208    clang-17
s390                  randconfig-2005-20261208    clang-22
s390                  randconfig-2006-20261208    gcc-11.5.0
s390                  randconfig-2007-20261208    gcc-11.5.0
s390                  randconfig-2200-20261208    clang-17   smatch
s390                  randconfig-2200-20261208    clang-24   smatch
s390                 randconfig-r2106-20261208    clang-24   cocci
s390                 randconfig-r2111-20261208    gcc-8.5.0  cocci
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                    randconfig-2000-20261208    gcc-11.5.0
sh                    randconfig-2001-20261208    gcc-11.5.0
sh                    randconfig-2001-20261208    gcc-9.5.0
sh                    randconfig-2002-20261208    gcc-11.5.0
sh                    randconfig-2003-20261208    gcc-11.5.0
sh                    randconfig-2003-20261208    gcc-16.2.0
sh                    randconfig-2004-20261208    gcc-11.5.0
sh                    randconfig-2004-20261208    gcc-15.3.0
sh                    randconfig-2005-20261208    gcc-11.5.0
sh                    randconfig-2005-20261208    gcc-13.5.0
sh                    randconfig-2006-20261208    gcc-11.5.0
sh                    randconfig-2007-20261208    gcc-11.5.0
sh                   randconfig-r2109-20261208    gcc-9.5.0  cocci
sh                   randconfig-r2110-20261208    gcc-12.5.0 cocci
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261208    clang-17
sparc                 randconfig-2001-20261208    clang-17
sparc                 randconfig-2002-20261208    gcc-11.5.0
sparc                 randconfig-2003-20261208    gcc-11.5.0
sparc                 randconfig-2003-20261208    gcc-8.5.0
sparc                 randconfig-2200-20261208    gcc-16.2.0 smatch
sparc                randconfig-r2108-20261208    gcc-11.5.0 cocci
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261208    clang-17
sparc64               randconfig-2001-20261208    clang-17
sparc64               randconfig-2002-20261208    gcc-10.5.0
sparc64               randconfig-2002-20261208    gcc-11.5.0
sparc64               randconfig-2003-20261208    gcc-11.5.0
sparc64               randconfig-2003-20261208    gcc-8.5.0
sparc64               randconfig-2200-20261208    clang-24   smatch
sparc64               randconfig-2200-20261209    clang-20   smatch
sparc64              randconfig-r2102-20261208    gcc-8.5.0  cocci
sparc64              randconfig-r2305-20261208    clang-24   sparse
sparc64              randconfig-r2306-20261208    gcc-8.5.0  sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261208    clang-17
um                    randconfig-2001-20261208    clang-17
um                    randconfig-2002-20261208    gcc-11.5.0
um                    randconfig-2002-20261208    gcc-14
um                    randconfig-2003-20261208    clang-24
um                    randconfig-2003-20261208    gcc-11.5.0
um                    randconfig-2200-20261208    gcc-14     smatch
um                   randconfig-r2100-20261208    gcc-14     cocci
um                   randconfig-r2106-20261208    gcc-14     cocci
um                   randconfig-r2309-20261208    clang-24   sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261209    clang-22
x86_64      buildonly-randconfig-1001-20261209    clang-22
x86_64      buildonly-randconfig-1002-20261209    clang-22
x86_64      buildonly-randconfig-1003-20261209    clang-22
x86_64      buildonly-randconfig-1004-20261209    clang-22
x86_64      buildonly-randconfig-1005-20261209    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-2000-20261208    clang-22
x86_64                randconfig-2000-20261208    gcc-14
x86_64                randconfig-2001-20261208    clang-22
x86_64                randconfig-2001-20261208    gcc-14
x86_64                randconfig-2002-20261208    clang-22
x86_64                randconfig-2003-20261208    clang-22
x86_64                randconfig-2004-20261208    clang-22
x86_64                randconfig-2005-20261208    clang-22
x86_64                randconfig-2006-20261208    clang-22
x86_64                randconfig-2007-20261208    clang-22
x86_64                randconfig-2008-20261208    clang-22
x86_64                randconfig-2009-20261208    clang-22
x86_64                randconfig-2010-20261208    clang-22
x86_64                randconfig-2011-20261208    clang-22
x86_64                randconfig-2100-20261208    gcc-14     cocci
x86_64                randconfig-2101-20261208    clang-22   cocci
x86_64                randconfig-2101-20261208    gcc-14     cocci
x86_64                randconfig-2102-20261208    gcc-14     cocci
x86_64                randconfig-2103-20261208    clang-22   cocci
x86_64                randconfig-2103-20261208    gcc-14     cocci
x86_64                randconfig-2104-20261208    gcc-14     cocci
x86_64                randconfig-2105-20261208    gcc-14     cocci
x86_64                randconfig-2200-20261208    gcc-14     smatch
x86_64                randconfig-2300-20261208    clang-22   sparse
x86_64                randconfig-2300-20261208    clang-23   sparse
x86_64                randconfig-2301-20261208    clang-22   sparse
x86_64                randconfig-2301-20261208    gcc-14     sparse
x86_64                randconfig-2302-20261208    clang-22   sparse
x86_64                randconfig-2302-20261208    clang-23   sparse
x86_64               randconfig-r2311-20261208    gcc-16.2.0 sparse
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
x86_64                           rhel-9.4-rust    clang-23
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-2000-20261208    clang-24
xtensa                randconfig-2000-20261208    gcc-8.5.0
xtensa                randconfig-2001-20261208    clang-24
xtensa                randconfig-2001-20261208    gcc-8.5.0
xtensa                randconfig-2002-20261208    gcc-11.5.0
xtensa                randconfig-2002-20261208    gcc-13.5.0
xtensa                randconfig-2003-20261208    gcc-11.5.0
xtensa                randconfig-2200-20261208    gcc-11.5.0 smatch
xtensa               randconfig-r2102-20261208    gcc-8.5.0  cocci
xtensa               randconfig-r2308-20261208    gcc-10.5.0 sparse
xtensa                     xip_kc705_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

