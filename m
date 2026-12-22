Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 20763606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 18:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XKrVV7q3
Received: by kanga.kvack.org (Postfix)
	id 274D76B05B2; Tue, 22 Dec 2026 13:21:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 24AD96B05B3; Tue, 22 Dec 2026 13:21:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 161BF6B05B4; Tue, 22 Dec 2026 13:21:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5515A6B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 13:21:41 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id BD17E1403D9
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 18:21:40 +0000 (UTC)
X-FDA: 85572437160.07.CF1BEA7
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	by imf16.hostedemail.com (Postfix) with ESMTP id 261DD180019
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 18:21:37 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=XKrVV7q3;
	spf=pass (imf16.hostedemail.com: domain of lkp@intel.com designates 198.175.65.10 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797963699;
	b=TA1o+jzJ9nVhHK7+ow1cGjSSHRuEuly0oMuzHBWuq38sFcNqmS2HbYeHPOIdT/bnkO+W7e
	8fAk5iH8eQnUTD3JbsjxIGFK//rmiI5gCUKUD+faCO9wSff1eUg+XRw/QhrOYuJ0zpeMkL
	P7Oq4lpbt1Jiy+nG6B9ZNXu5oLehFF4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797963699;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=pXh5z7Eofc099Kj1YaToxXEWi5NquoSUgK5Bt5kT7eE=;
	b=F++ZBquly8fZ4LWLdUF820Y79BI6+mmXmO5+xdsQMYXSZonYtvzIvo+8EurfqXVLCpzP2e
	VOFWD270mpS17lXCWk4eNdeoXevXCksVvfrahrwcPYzpHi2SG6NBdBJgWi9m8rUSjHkt6r
	nsOog5WaHlfj0ns2o+ALYts9du8Wf/w=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=XKrVV7q3;
	spf=pass (imf16.hostedemail.com: domain of lkp@intel.com designates 198.175.65.10 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797963698; x=1829499698;
  h=date:from:to:cc:subject:message-id;
  bh=pXh5z7Eofc099Kj1YaToxXEWi5NquoSUgK5Bt5kT7eE=;
  b=XKrVV7q3byTL5Hn6TYsj5eRKjN8WMuZGZxB27kynbXAzlyjYawwkVISo
   PE7XNCi7s8BzmGgR7bqI97v1fjXM+h8XUBUWF4CMX29tukEZ3DfMewd/P
   EpV1WqoQ2z7Tw5gY4pFVS72dloJMXPsYKeYBb6TGAcYdV2E8B77RF4KGb
   nWKWe6UARDkrB6D4sgzjv49YqoCkGMM7gn9+ZsjTCZh9KSylmQP/9VwiC
   /1Hb+3b9HLoi3707hQU1jMxfIRvPW4nd2kgMcCVGPUci8UAVleiS6egX0
   OatLlZWzqEQlBwedbXAaij4Lb6vQqwA6KyvXcd0UU7Eisrg+JV6LUeJDj
   g==;
X-CSE-ConnectionGUID: cgGWZp2ORxua+kzymVNqvQ==
X-CSE-MsgGUID: Cc2llfmNS6Gl0tXmITBYlw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7040443"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7040443"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 10:21:36 -0800
X-CSE-ConnectionGUID: OEW4EKlPThef6MZgrvCCCA==
X-CSE-MsgGUID: mX1GKPVKTkSoPI2QhgIR/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="16242287"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by fmviesa001.fm.intel.com with ESMTP; 22 Dec 2026 10:21:35 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xg4UO-000000004g3-1Pux;
	Tue, 22 Dec 2026 18:21:32 +0000
Date: Wed, 23 Dec 2026 02:21:26 +0800
From: kernel test robot <lkp@intel.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Linux Memory Management List <linux-mm@kvack.org>,
 Mark Brown <broonie@kernel.org>
Subject: [linux-next:master] BUILD REGRESSION
 742bc5bf1c12d4ca86de3d45fc3347781332dd54
Message-ID: <20261223022126.NMLcyhvl-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 261DD180019
X-Rspam-User:
X-Stat-Signature: tf3n1ufxzmjw7sws6ewk9iq5ese7f7pa
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797963697-104077
X-HE-Meta: U2FsdGVkX1/NVfa3+xWnh9es4mvk9/w/mlqGA8l4nE9UUEWnmzRU+hHTuYZ8dgMVFIOpukk8UuIKqtvCRn9KB3vmM+7yLMozKvLd8/peBsGz0yssrI39ZtPCfGNFTp6Y36RXkntPgqhqp/T5cgwwBvvNn5ZRI4cJLNVrOyqSU5l9YZiR4HnQ7vwek9NBKFyyUFYAtcFZLJSUktw3JpTil5ih7R5XTcqIftj0HasPyxn0aBn2Vudvm7+kbFAxi7tuO5S54Er4BCtDQfsSyrqw1mJ2HHUOJ8TTUMtQc4KTboUCXvc2vdujpvCWWfDVqFC9HeFW5RVjDn3XdRvHIOY/jAhlgFJKiCL/TxQg+5uJo0mURgQONM2LFIJuclTWVxN3Zl0Q+je3vt6JzfRgcaOnY3RqKtSDMVuUIda0Kx22ZqO4pUZGijBAbvsijSynBD250qo3wKlDQbXN/EIDEZyjF3T4sAuOI5ONEpak41zldUocPRTkS0hgpb2T90K8QJQ0XI81DsQt/XAlTK+8nUpdtKVLj1ZXe3uCqFIcgzCYNEiLIvy1tSm2j6GUsfYFampLjfEqAfdJ6IVu8bhzVIUvTu3Rn90ZRPLnA5zbZ2dgv5GjLohg/2OiSR78rv0AnjSokOi0Ke5tzbhSdDeKGv1mQ8ljm28Ns3CAVEzc7/RcTVhtymMKxZx+jr7lHIsTmAoRwXp5sEFsOsI0f5/EdV6BFr6UEQoMhmjyYtXl9rGqfYghrEnc1RL/mOnQP0hNyEtUH5LMyBRIPrwaPGbf3c7VlKI2Qq60izG5iOnQN0sQvlowBO8BbOtWTmN9duJcyPaozgDb82ZScn9mEWPP8RfmaIunmwkAxum3LbLvidGEx2VPBjAOmIyywGE9mrO1/pNWc43e35Yt6arBRZ1oMJjoGmilPR0TOrcYkhBAMAaIw6w4ptPp9x5fYIH5LwgutmDWQxGa2pcODd3LjAXMEBw
 JWFEdS0f
 T3NI1ct8vpUx5E6AiTeta2KKDr9i4y9ZIXcdWihgtKyRuIfTODtFsl7a2OSY37iFODQDGcb9NYJOeqEULs+kReuD4WPlXkgUkv8j7SPLfSJeifSzYF3oPUUUgYDWeVGuWv2XMBv+5K3l51DxQbl4IrLxtmknJlOl9Ig9VxvrkrY9hCgoRrE+iItA4R8VS40GqlWMkqAtL4eWaT0Ih+NhKYpYLCNYm/u5KhrwaTncIGnvuOH43otzq7ec7LXXO9heZMMt6qBJ4/ujshHLdc3NrGCdVesW2JSbCVPLjjYZ8Uw7bA3a/A1SyaYwpGBNhjhovRCZXF3gjmmMoZu3yVEtHfAYm7SvdONhuXhS+5ZnzI/EedyKbqfN85Ju7VcVugXkgV5TENZMEyibmrG3FNaX/YrzlFkzeZh52yyMl2TEM5oUXjevG4Y5P8cS3qFSbiudARV2K30xq31Ysmz7GRdJa5VH7gMpviPJiOd9UnIEV0WvbLpQV8SCUD7/0iQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
branch HEAD: 742bc5bf1c12d4ca86de3d45fc3347781332dd54  Add linux-next specific files for 20261221

Error/Warning (recently discovered and may have been fixed):

    ERROR: modpost: drivers/media/platform/qcom/camss/qcom-camss.ko: symbol 'clk_set_rate_range' undefined!
    include/asm-generic/pgtable-nop4d.h:9:18: error: unknown type name 'pgd_t'
    include/linux/mm.h:3639:22: error: pointer/integer type mismatch in conditional expression [-Wint-conversion]
    include/linux/mm.h:3639:22: warning: pointer/integer type mismatch in conditional expression
    include/linux/mm.h:3962:8: warning: pointer/integer type mismatch in conditional expression
    include/linux/pgtable.h:1544:6: error: implicit declaration of function 'pgd_none'; did you mean 'pud_none'? [-Werror=implicit-function-declaration]
    include/linux/pgtable.h:1546:15: error: implicit declaration of function 'pgd_bad'; did you mean 'pud_bad'? [-Werror=implicit-function-declaration]
    include/scsi/scsi_dbg.h:34:14: error: 'VARIABLE_LENGTH_CMD' undeclared (first use in this function)
    include/scsi/scsi_dbg.h:34:7: error: use of undeclared identifier 'VARIABLE_LENGTH_CMD'
    include/scsi/scsi_dbg.h:35:14: error: 'MAINTENANCE_IN' undeclared (first use in this function)
    include/scsi/scsi_dbg.h:35:7: error: use of undeclared identifier 'MAINTENANCE_IN'
    include/scsi/scsi_dbg.h:36:14: error: 'MAINTENANCE_OUT' undeclared (first use in this function)
    include/scsi/scsi_dbg.h:36:7: error: use of undeclared identifier 'MAINTENANCE_OUT'
    include/scsi/scsi_dbg.h:37:14: error: 'PERSISTENT_RESERVE_IN' undeclared (first use in this function)
    include/scsi/scsi_dbg.h:37:7: error: use of undeclared identifier 'PERSISTENT_RESERVE_IN'
    include/scsi/scsi_dbg.h:38:14: error: 'PERSISTENT_RESERVE_OUT' undeclared (first use in this function)
    include/scsi/scsi_dbg.h:38:7: error: use of undeclared identifier 'PERSISTENT_RESERVE_OUT'
    include/scsi/scsi_dbg.h:39:14: error: 'SERVICE_ACTION_IN_12' undeclared (first use in this function)
    include/scsi/scsi_dbg.h:39:7: error: use of undeclared identifier 'SERVICE_ACTION_IN_12'
    include/scsi/scsi_dbg.h:40:14: error: 'SERVICE_ACTION_OUT_12' undeclared (first use in this function)
    include/scsi/scsi_dbg.h:40:7: error: use of undeclared identifier 'SERVICE_ACTION_OUT_12'
    include/scsi/scsi_dbg.h:41:14: error: 'SERVICE_ACTION_BIDIRECTIONAL' undeclared (first use in this function)
    include/scsi/scsi_dbg.h:41:7: error: use of undeclared identifier 'SERVICE_ACTION_BIDIRECTIONAL'
    include/scsi/scsi_dbg.h:42:14: error: 'SERVICE_ACTION_IN_16' undeclared (first use in this function)
    include/scsi/scsi_dbg.h:42:7: error: use of undeclared identifier 'SERVICE_ACTION_IN_16'
    include/scsi/scsi_dbg.h:43:14: error: 'SERVICE_ACTION_OUT_16' undeclared (first use in this function)
    include/scsi/scsi_dbg.h:43:7: error: use of undeclared identifier 'SERVICE_ACTION_OUT_16'
    include/scsi/scsi_dbg.h:44:14: error: 'EXTENDED_COPY' undeclared (first use in this function)
    include/scsi/scsi_dbg.h:44:7: error: use of undeclared identifier 'EXTENDED_COPY'
    include/scsi/scsi_dbg.h:45:14: error: 'RECEIVE_COPY_RESULTS' undeclared (first use in this function)
    include/scsi/scsi_dbg.h:45:7: error: use of undeclared identifier 'RECEIVE_COPY_RESULTS'

Unverified Error/Warning (likely false positive, kindly check if interested):

    https://lore.kernel.org/oe-kbuild/20261222051949.InNj4WF1-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261222061300.WocWsJxT-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261222082513.yIiZznNH-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261222100336.f5XnOffs-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261222113302.gRAUBTbp-lkp@intel.com

    arc-linux-ld: zstd_decompress_block.c:(.text+0x1c8): undefined reference to `__st_r13_to_r19'
    arc-linux-ld: zstd_decompress_block.c:(.text+0x1e4): undefined reference to `__ld_r13_to_r19_ret'
    arc-linux-ld: zstd_decompress_block.c:(.text+0x3adc): undefined reference to `__st_r13_to_r20'
    arc-linux-ld: zstd_decompress_block.c:(.text+0x3b5e): undefined reference to `__ld_r13_to_r20_ret'
    arc-linux-ld: zstd_decompress_block.c:(.text+0x3e8a): undefined reference to `__ld_r13_to_r22'
    drivers/pci/controller/pcie-mediatek-gen3.c:1209 mtk_pcie_setup() warn: assigning (-22) to unsigned variable 'pcie->max_link_speed'
    drivers/tty/tty_jobctrl.c:80:9: sparse: sparse: incorrect type in argument 1 (different address spaces)
    zstd_decompress_block.c:(.text+0x1c8): undefined reference to `__st_r13_to_r19'
    zstd_decompress_block.c:(.text+0x3adc): undefined reference to `__st_r13_to_r20'
    zstd_decompress_block.c:(.text+0x3f6e): undefined reference to `__ld_r13_to_r22_ret'

Error/Warning ids grouped by kconfigs:

recent_errors
|-- arc-randconfig-2007-20261222
|   |-- arc-linux-ld:zstd_decompress_block.c:(.text):undefined-reference-to-__ld_r13_to_r19_ret
|   |-- arc-linux-ld:zstd_decompress_block.c:(.text):undefined-reference-to-__ld_r13_to_r20_ret
|   |-- arc-linux-ld:zstd_decompress_block.c:(.text):undefined-reference-to-__ld_r13_to_r22
|   |-- arc-linux-ld:zstd_decompress_block.c:(.text):undefined-reference-to-__st_r13_to_r19
|   |-- arc-linux-ld:zstd_decompress_block.c:(.text):undefined-reference-to-__st_r13_to_r20
|   |-- zstd_decompress_block.c:(.text):undefined-reference-to-__ld_r13_to_r22_ret
|   |-- zstd_decompress_block.c:(.text):undefined-reference-to-__st_r13_to_r19
|   `-- zstd_decompress_block.c:(.text):undefined-reference-to-__st_r13_to_r20
|-- i386-randconfig-2300-20261222
|   `-- drivers-tty-tty_jobctrl.c:sparse:sparse:incorrect-type-in-argument-(different-address-spaces)-expected-struct-spinlock-usertype-got-struct-spinlock-noderef-__rcu
|-- i386-randconfig-2301-20261222
|   `-- drivers-tty-tty_jobctrl.c:sparse:sparse:incorrect-type-in-argument-(different-address-spaces)-expected-struct-spinlock-usertype-got-struct-spinlock-noderef-__rcu
|-- i386-randconfig-2302-20261222
|   `-- drivers-tty-tty_jobctrl.c:sparse:sparse:incorrect-type-in-argument-(different-address-spaces)-expected-struct-spinlock-usertype-got-struct-spinlock-noderef-__rcu
|-- i386-randconfig-r2301-20261222
|   `-- drivers-tty-tty_jobctrl.c:sparse:sparse:incorrect-type-in-argument-(different-address-spaces)-expected-struct-spinlock-usertype-got-struct-spinlock-noderef-__rcu
|-- microblaze-randconfig-r2305-20261222
|   `-- drivers-tty-tty_jobctrl.c:sparse:sparse:incorrect-type-in-argument-(different-address-spaces)-expected-struct-spinlock-usertype-got-struct-spinlock-noderef-__rcu
|-- openrisc-allmodconfig
|   |-- include-asm-generic-pgtable-nop4d.h:error:unknown-type-name-pgd_t
|   |-- include-linux-mm.h:error:pointer-integer-type-mismatch-in-conditional-expression
|   |-- include-linux-pgtable.h:error:implicit-declaration-of-function-pgd_bad
|   `-- include-linux-pgtable.h:error:implicit-declaration-of-function-pgd_none
|-- openrisc-randconfig-2002-20261222
|   |-- include-asm-generic-pgtable-nop4d.h:error:unknown-type-name-pgd_t
|   |-- include-linux-mm.h:warning:pointer-integer-type-mismatch-in-conditional-expression
|   |-- include-linux-pgtable.h:error:implicit-declaration-of-function-pgd_bad
|   `-- include-linux-pgtable.h:error:implicit-declaration-of-function-pgd_none
|-- openrisc-randconfig-2200-20261222
|   |-- include-asm-generic-pgtable-nop4d.h:error:unknown-type-name-pgd_t
|   |-- include-linux-mm.h:warning:pointer-integer-type-mismatch-in-conditional-expression
|   |-- include-linux-pgtable.h:error:implicit-declaration-of-function-pgd_bad
|   `-- include-linux-pgtable.h:error:implicit-declaration-of-function-pgd_none
|-- openrisc-randconfig-r2107-20261222
|   `-- include-linux-mm.h:error:pointer-integer-type-mismatch-in-conditional-expression
|-- powerpc64-randconfig-r2307-20261222
|   `-- drivers-tty-tty_jobctrl.c:sparse:sparse:incorrect-type-in-argument-(different-address-spaces)-expected-struct-spinlock-usertype-got-struct-spinlock-noderef-__rcu
|-- powerpc64-randconfig-r2309-20261222
|   `-- drivers-tty-tty_jobctrl.c:sparse:sparse:incorrect-type-in-argument-(different-address-spaces)-expected-struct-spinlock-usertype-got-struct-spinlock-noderef-__rcu
|-- riscv-randconfig-2001-20261222
|   |-- include-scsi-scsi_dbg.h:error:EXTENDED_COPY-undeclared-(first-use-in-this-function)
|   |-- include-scsi-scsi_dbg.h:error:MAINTENANCE_IN-undeclared-(first-use-in-this-function)
|   |-- include-scsi-scsi_dbg.h:error:MAINTENANCE_OUT-undeclared-(first-use-in-this-function)
|   |-- include-scsi-scsi_dbg.h:error:PERSISTENT_RESERVE_IN-undeclared-(first-use-in-this-function)
|   |-- include-scsi-scsi_dbg.h:error:PERSISTENT_RESERVE_OUT-undeclared-(first-use-in-this-function)
|   |-- include-scsi-scsi_dbg.h:error:RECEIVE_COPY_RESULTS-undeclared-(first-use-in-this-function)
|   |-- include-scsi-scsi_dbg.h:error:SERVICE_ACTION_BIDIRECTIONAL-undeclared-(first-use-in-this-function)
|   |-- include-scsi-scsi_dbg.h:error:SERVICE_ACTION_IN_12-undeclared-(first-use-in-this-function)
|   |-- include-scsi-scsi_dbg.h:error:SERVICE_ACTION_IN_16-undeclared-(first-use-in-this-function)
|   |-- include-scsi-scsi_dbg.h:error:SERVICE_ACTION_OUT_12-undeclared-(first-use-in-this-function)
|   |-- include-scsi-scsi_dbg.h:error:SERVICE_ACTION_OUT_16-undeclared-(first-use-in-this-function)
|   `-- include-scsi-scsi_dbg.h:error:VARIABLE_LENGTH_CMD-undeclared-(first-use-in-this-function)
|-- riscv-randconfig-2005-20261222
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
|-- s390-randconfig-r2302-20261222
|   `-- drivers-tty-tty_jobctrl.c:sparse:sparse:incorrect-type-in-argument-(different-address-spaces)-expected-struct-spinlock-usertype-got-struct-spinlock-noderef-__rcu
|-- sh-randconfig-2004-20261222
|   `-- ERROR:drivers-media-platform-qcom-camss-qcom-camss.ko:symbol-clk_set_rate_range-undefined
|-- sh-randconfig-r2300-20261222
|   `-- drivers-tty-tty_jobctrl.c:sparse:sparse:incorrect-type-in-argument-(different-address-spaces)-expected-struct-spinlock-usertype-got-struct-spinlock-noderef-__rcu
|-- sh-randconfig-r2310-20261222
|   `-- drivers-tty-tty_jobctrl.c:sparse:sparse:incorrect-type-in-argument-(different-address-spaces)-expected-struct-spinlock-usertype-got-struct-spinlock-noderef-__rcu
|-- sparc64-randconfig-r2304-20261222
|   `-- drivers-tty-tty_jobctrl.c:sparse:sparse:incorrect-type-in-argument-(different-address-spaces)-expected-struct-spinlock-usertype-got-struct-spinlock-noderef-__rcu
|-- sparc64-randconfig-r2308-20261222
|   `-- drivers-tty-tty_jobctrl.c:sparse:sparse:incorrect-type-in-argument-(different-address-spaces)-expected-struct-spinlock-usertype-got-struct-spinlock-noderef-__rcu
|-- um-randconfig-2200-20261222
|   `-- drivers-pci-controller-pcie-mediatek-gen3.c-mtk_pcie_setup()-warn:assigning-to-unsigned-variable-pcie-max_link_speed
|-- um-randconfig-r2311-20261222
|   `-- drivers-tty-tty_jobctrl.c:sparse:sparse:incorrect-type-in-argument-(different-address-spaces)-expected-struct-spinlock-usertype-got-struct-spinlock-noderef-__rcu
|-- x86_64-randconfig-2300-20261222
|   `-- drivers-tty-tty_jobctrl.c:sparse:sparse:incorrect-type-in-argument-(different-address-spaces)-expected-struct-spinlock-usertype-got-struct-spinlock-noderef-__rcu
|-- x86_64-randconfig-2301-20261222
|   `-- drivers-tty-tty_jobctrl.c:sparse:sparse:incorrect-type-in-argument-(different-address-spaces)-expected-struct-spinlock-usertype-got-struct-spinlock-noderef-__rcu
`-- x86_64-randconfig-2302-20261222
    `-- drivers-tty-tty_jobctrl.c:sparse:sparse:incorrect-type-in-argument-(different-address-spaces)-expected-struct-spinlock-usertype-got-struct-spinlock-noderef-__rcu

elapsed time: 1480m

configs tested: 546
configs skipped: 6

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261221    gcc-13.5.0
alpha        randconfig-2000-20261222    gcc-16.2.0
alpha        randconfig-2001-20261221    gcc-8.5.0
alpha        randconfig-2001-20261222    gcc-16.2.0
alpha        randconfig-2200-20261221    gcc-11.5.0 smatch
alpha        randconfig-2200-20261222    gcc-12.5.0 smatch
alpha       randconfig-r2101-20261222    gcc-16.2.0 cocci
alpha       randconfig-r2102-20261221    gcc-8.5.0  cocci
alpha       randconfig-r2111-20261222    gcc-15.3.0 cocci
alpha       randconfig-r2301-20261222    gcc-10.5.0 sparse
alpha       randconfig-r2306-20261221    gcc-15.3.0 sparse
arc                       allnoconfig    gcc-16.2.0
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261221    gcc-13.5.0
arc          randconfig-2000-20261222    gcc-10.5.0
arc          randconfig-2000-20261222    gcc-8.5.0
arc          randconfig-2001-20261221    gcc-8.5.0
arc          randconfig-2001-20261222    gcc-8.5.0
arc          randconfig-2002-20261221    gcc-9.5.0
arc          randconfig-2002-20261222    gcc-8.5.0
arc          randconfig-2003-20261221    gcc-11.5.0
arc          randconfig-2003-20261222    gcc-16.2.0
arc          randconfig-2003-20261222    gcc-8.5.0
arc          randconfig-2004-20261221    gcc-13.5.0
arc          randconfig-2004-20261222    gcc-14.4.0
arc          randconfig-2004-20261222    gcc-8.5.0
arc          randconfig-2005-20261221    gcc-8.5.0
arc          randconfig-2005-20261222    gcc-8.5.0
arc          randconfig-2006-20261221    gcc-13.5.0
arc          randconfig-2006-20261222    clang-24
arc          randconfig-2006-20261222    gcc-8.5.0
arc          randconfig-2007-20261221    gcc-8.5.0
arc          randconfig-2007-20261222    clang-24
arc          randconfig-2007-20261222    gcc-12.5.0
arc          randconfig-2200-20261221    gcc-11.5.0 smatch
arc          randconfig-2200-20261222    gcc-16.2.0 smatch
arc         randconfig-r2101-20261221    gcc-12.5.0 cocci
arc         randconfig-r2107-20261222    gcc-8.5.0  cocci
arc         randconfig-r2300-20261222    gcc-9.5.0  sparse
arm                       allnoconfig    gcc-16.2.0
arm               aspeed_g5_defconfig    gcc-16.2.0
arm                         defconfig    clang-20
arm                keystone_defconfig    gcc-16.2.0
arm                 lpc32xx_defconfig    gcc-16.2.0
arm                  moxart_defconfig    gcc-16.2.0
arm                mvebu_v5_defconfig    gcc-16.2.0
arm          randconfig-2000-20261221    gcc-8.5.0
arm          randconfig-2000-20261222    gcc-12.5.0
arm          randconfig-2000-20261222    gcc-13.5.0
arm          randconfig-2001-20261221    gcc-8.5.0
arm          randconfig-2001-20261222    clang-24
arm          randconfig-2001-20261222    gcc-13.5.0
arm          randconfig-2002-20261221    clang-24
arm          randconfig-2002-20261222    gcc-13.5.0
arm          randconfig-2002-20261222    gcc-16.2.0
arm          randconfig-2003-20261221    gcc-10.5.0
arm          randconfig-2003-20261222    clang-21
arm          randconfig-2003-20261222    clang-24
arm          randconfig-2004-20261221    clang-22
arm          randconfig-2004-20261222    clang-17
arm          randconfig-2004-20261222    clang-24
arm          randconfig-2005-20261221    gcc-8.5.0
arm          randconfig-2005-20261222    clang-24
arm          randconfig-2005-20261222    gcc-14.4.0
arm          randconfig-2006-20261221    gcc-8.5.0
arm          randconfig-2006-20261222    clang-24
arm          randconfig-2200-20261221    clang-24   smatch
arm          randconfig-2200-20261222    gcc-10.5.0 smatch
arm         randconfig-r2100-20261221    gcc-14.4.0 cocci
arm         randconfig-r2303-20261221    clang-17   sparse
arm                   sama5_defconfig    gcc-16.2.0
arm                spear3xx_defconfig    gcc-16.2.0
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261221    gcc-14.4.0
arm64        randconfig-2000-20261222    gcc-13.5.0
arm64        randconfig-2000-20261222    gcc-9.5.0
arm64        randconfig-2001-20261221    clang-24
arm64        randconfig-2001-20261222    gcc-11.5.0
arm64        randconfig-2001-20261222    gcc-13.5.0
arm64        randconfig-2002-20261221    clang-24
arm64        randconfig-2002-20261222    gcc-13.5.0
arm64        randconfig-2003-20261221    clang-24
arm64        randconfig-2003-20261222    clang-17
arm64        randconfig-2003-20261222    gcc-12.5.0
arm64        randconfig-2004-20261221    gcc-8.5.0
arm64        randconfig-2004-20261222    gcc-12.5.0
arm64        randconfig-2004-20261222    gcc-9.5.0
arm64        randconfig-2005-20261221    gcc-16.2.0
arm64        randconfig-2005-20261222    gcc-12.5.0
arm64        randconfig-2005-20261222    gcc-15.3.0
arm64        randconfig-2006-20261221    clang-24
arm64        randconfig-2006-20261222    gcc-12.5.0
arm64        randconfig-2006-20261222    gcc-8.5.0
arm64        randconfig-2200-20261221    gcc-12.5.0 smatch
arm64        randconfig-2200-20261222    gcc-8.5.0  smatch
arm64       randconfig-r2305-20261221    gcc-14.4.0 sparse
arm64       randconfig-r2305-20261222    gcc-8.5.0  sparse
arm64       randconfig-r2308-20261222    gcc-15.3.0 sparse
arm64       randconfig-r2309-20261222    gcc-8.5.0  sparse
csky                     alldefconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261221    gcc-13.5.0
csky         randconfig-2000-20261222    gcc-16.2.0
csky         randconfig-2000-20261222    gcc-8.5.0
csky         randconfig-2001-20261221    gcc-11.5.0
csky         randconfig-2001-20261222    gcc-16.2.0
csky         randconfig-2001-20261222    gcc-8.5.0
csky         randconfig-2002-20261221    gcc-13.5.0
csky         randconfig-2002-20261222    gcc-12.5.0
csky         randconfig-2002-20261222    gcc-14.4.0
csky         randconfig-2003-20261221    gcc-15.3.0
csky         randconfig-2003-20261222    gcc-12.5.0
csky         randconfig-2200-20261221    gcc-11.5.0 smatch
csky         randconfig-2200-20261222    gcc-12.5.0 smatch
csky        randconfig-r2304-20261221    gcc-16.2.0 sparse
csky        randconfig-r2311-20261221    gcc-16.2.0 sparse
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261221    clang-24
hexagon      randconfig-2000-20261222    clang-24
hexagon      randconfig-2000-20261222    gcc-8.5.0
hexagon      randconfig-2001-20261221    clang-24
hexagon      randconfig-2001-20261222    clang-20
hexagon      randconfig-2001-20261222    gcc-8.5.0
hexagon      randconfig-2002-20261221    clang-23
hexagon      randconfig-2002-20261222    clang-22
hexagon      randconfig-2002-20261222    gcc-8.5.0
hexagon      randconfig-2003-20261221    clang-17
hexagon      randconfig-2003-20261222    clang-24
hexagon      randconfig-2003-20261222    gcc-8.5.0
hexagon      randconfig-2200-20261221    clang-24   smatch
hexagon      randconfig-2200-20261222    clang-17   smatch
hexagon     randconfig-r2300-20261221    clang-24   sparse
hexagon     randconfig-r2306-20261222    clang-20   sparse
hexagon     randconfig-r2307-20261222    clang-18   sparse
hexagon     randconfig-r2309-20261221    clang-23   sparse
i386                      allnoconfig    gcc-16.2.0
i386                        defconfig    clang-23
i386         randconfig-2000-20261221    clang-23
i386         randconfig-2000-20261222    clang-23
i386         randconfig-2000-20261222    gcc-14
i386         randconfig-2001-20261221    clang-23
i386         randconfig-2001-20261222    clang-23
i386         randconfig-2001-20261222    gcc-14
i386         randconfig-2002-20261221    gcc-14
i386         randconfig-2002-20261222    gcc-14
i386         randconfig-2003-20261221    clang-23
i386         randconfig-2003-20261222    gcc-14
i386         randconfig-2004-20261221    clang-23
i386         randconfig-2004-20261222    gcc-14
i386         randconfig-2005-20261221    gcc-14
i386         randconfig-2005-20261222    gcc-14
i386         randconfig-2006-20261221    clang-23
i386         randconfig-2006-20261222    clang-23
i386         randconfig-2007-20261221    clang-23
i386         randconfig-2007-20261222    clang-23
i386         randconfig-2008-20261221    gcc-14
i386         randconfig-2008-20261222    clang-23
i386         randconfig-2009-20261221    gcc-14
i386         randconfig-2009-20261222    clang-23
i386         randconfig-2010-20261221    clang-23
i386         randconfig-2010-20261222    clang-23
i386         randconfig-2011-20261221    clang-23
i386         randconfig-2011-20261222    clang-23
i386         randconfig-2012-20261221    gcc-14
i386         randconfig-2012-20261222    clang-23
i386         randconfig-2100-20261221    gcc-14     cocci
i386         randconfig-2100-20261222    clang-23   cocci
i386         randconfig-2101-20261221    clang-23   cocci
i386         randconfig-2101-20261222    clang-23   cocci
i386         randconfig-2102-20261221    gcc-14     cocci
i386         randconfig-2102-20261222    clang-23   cocci
i386         randconfig-2103-20261221    clang-23   cocci
i386         randconfig-2103-20261222    clang-23   cocci
i386         randconfig-2104-20261221    gcc-14     cocci
i386         randconfig-2104-20261222    clang-23   cocci
i386         randconfig-2105-20261221    gcc-14     cocci
i386         randconfig-2105-20261222    clang-23   cocci
i386         randconfig-2200-20261221    clang-23   smatch
i386         randconfig-2200-20261222    clang-23   smatch
i386         randconfig-2300-20261221    gcc-12     sparse
i386         randconfig-2300-20261222    clang-23   sparse
i386         randconfig-2301-20261221    clang-23   sparse
i386         randconfig-2301-20261222    clang-23   sparse
i386         randconfig-2302-20261221    clang-23   sparse
i386         randconfig-2302-20261222    clang-23   sparse
i386        randconfig-r2301-20261222    gcc-9.5.0  sparse
i386        randconfig-r2302-20261221    clang-23   sparse
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261221    clang-18
loongarch    randconfig-2000-20261222    gcc-13.5.0
loongarch    randconfig-2000-20261222    gcc-8.5.0
loongarch    randconfig-2001-20261221    clang-23
loongarch    randconfig-2001-20261222    gcc-16.2.0
loongarch    randconfig-2001-20261222    gcc-8.5.0
loongarch    randconfig-2002-20261221    gcc-16.2.0
loongarch    randconfig-2002-20261222    clang-20
loongarch    randconfig-2002-20261222    gcc-8.5.0
loongarch    randconfig-2003-20261221    clang-24
loongarch    randconfig-2003-20261222    gcc-16.2.0
loongarch    randconfig-2003-20261222    gcc-8.5.0
loongarch    randconfig-2200-20261221    clang-24   smatch
loongarch    randconfig-2200-20261222    gcc-16.2.0 smatch
loongarch   randconfig-r2105-20261222    gcc-16.2.0 cocci
loongarch   randconfig-r2308-20261221    clang-24   sparse
m68k                      allnoconfig    gcc-16.2.0
m68k                 apollo_defconfig    gcc-16.2.0
m68k                        defconfig    gcc-16.2.0
m68k                mvme147_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261221    gcc-8.5.0
m68k         randconfig-2000-20261222    gcc-16.2.0
m68k         randconfig-2001-20261221    gcc-14.4.0
m68k         randconfig-2001-20261222    gcc-16.2.0
m68k         randconfig-2200-20261221    gcc-10.5.0 smatch
m68k         randconfig-2200-20261222    gcc-13.5.0 smatch
m68k        randconfig-r2103-20261221    gcc-15.3.0 cocci
m68k        randconfig-r2104-20261222    gcc-8.5.0  cocci
m68k        randconfig-r2107-20261221    gcc-15.3.0 cocci
m68k        randconfig-r2109-20261222    gcc-12.5.0 cocci
microblaze                allnoconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261221    gcc-13.5.0
microblaze   randconfig-2000-20261222    gcc-16.2.0
microblaze   randconfig-2001-20261221    gcc-11.5.0
microblaze   randconfig-2001-20261222    gcc-16.2.0
microblaze   randconfig-2200-20261221    gcc-15.3.0 smatch
microblaze   randconfig-2200-20261222    gcc-16.2.0 smatch
microblaze  randconfig-r2303-20261222    gcc-9.5.0  sparse
microblaze  randconfig-r2305-20261222    gcc-9.5.0  sparse
mips                      allnoconfig    gcc-16.2.0
mips          decstation_64_defconfig    gcc-16.2.0
mips        econet_en751221_defconfig    gcc-16.2.0
mips              loongson1_defconfig    gcc-16.2.0
mips                qi_lb60_defconfig    clang-22
mips         randconfig-2000-20261221    clang-17
mips         randconfig-2000-20261222    clang-17
mips         randconfig-2000-20261222    gcc-10.5.0
mips         randconfig-2001-20261221    clang-24
mips         randconfig-2001-20261222    clang-17
mips         randconfig-2001-20261222    gcc-10.5.0
mips         randconfig-2002-20261221    clang-24
mips         randconfig-2002-20261222    clang-24
mips         randconfig-2002-20261222    gcc-10.5.0
mips         randconfig-2200-20261221    gcc-9.5.0  smatch
mips         randconfig-2200-20261222    clang-17   smatch
nios2                 3c120_defconfig    gcc-11.5.0
nios2                    alldefconfig    gcc-11.5.0
nios2                    allmodconfig    gcc-16.2.0
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261221    gcc-9.5.0
nios2        randconfig-2000-20261222    gcc-10.5.0
nios2        randconfig-2000-20261222    gcc-8.5.0
nios2        randconfig-2001-20261221    gcc-8.5.0
nios2        randconfig-2001-20261222    gcc-8.5.0
nios2        randconfig-2002-20261221    gcc-11.5.0
nios2        randconfig-2002-20261222    gcc-10.5.0
nios2        randconfig-2002-20261222    gcc-8.5.0
nios2        randconfig-2003-20261221    gcc-11.5.0
nios2        randconfig-2003-20261222    gcc-8.5.0
nios2        randconfig-2200-20261221    gcc-8.5.0  smatch
nios2        randconfig-2200-20261222    gcc-11.5.0 smatch
nios2       randconfig-r2100-20261222    gcc-16.2.0 cocci
nios2       randconfig-r2102-20261222    gcc-11.5.0 cocci
nios2       randconfig-r2302-20261222    gcc-9.5.0  sparse
nios2       randconfig-r2304-20261222    gcc-9.5.0  sparse
openrisc                 allmodconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261221    gcc-16.2.0
openrisc     randconfig-2000-20261222    gcc-10.5.0
openrisc     randconfig-2001-20261221    gcc-11.5.0
openrisc     randconfig-2001-20261222    gcc-10.5.0
openrisc     randconfig-2001-20261222    gcc-16.2.0
openrisc     randconfig-2002-20261221    gcc-13.5.0
openrisc     randconfig-2002-20261222    gcc-10.5.0
openrisc     randconfig-2200-20261221    gcc-15.3.0 smatch
openrisc     randconfig-2200-20261222    gcc-12.5.0 smatch
openrisc    randconfig-r2101-20261222    gcc-11.5.0 cocci
openrisc    randconfig-r2108-20261222    gcc-9.5.0  cocci
openrisc         simple_smp_defconfig    gcc-16.2.0
parisc                      defconfig    gcc-16.2.0
parisc        generic-32bit_defconfig    gcc-16.2.0
parisc       randconfig-2000-20261221    gcc-8.5.0
parisc       randconfig-2000-20261222    gcc-16.2.0
parisc       randconfig-2000-20261222    gcc-8.5.0
parisc       randconfig-2001-20261221    gcc-8.5.0
parisc       randconfig-2001-20261222    gcc-8.5.0
parisc       randconfig-2002-20261221    gcc-11.5.0
parisc       randconfig-2002-20261222    gcc-10.5.0
parisc       randconfig-2002-20261222    gcc-8.5.0
parisc       randconfig-2003-20261221    gcc-13.5.0
parisc       randconfig-2003-20261222    gcc-10.5.0
parisc       randconfig-2003-20261222    gcc-8.5.0
parisc       randconfig-2200-20261221    gcc-9.5.0  smatch
parisc       randconfig-2200-20261222    gcc-10.5.0 smatch
parisc      randconfig-r2105-20261222    gcc-16.2.0 cocci
parisc64                    defconfig    gcc-16.2.0
powerpc             kmeter1_defconfig    gcc-16.2.0
powerpc         mpc836x_rdk_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261221    gcc-12.5.0
powerpc      randconfig-2000-20261222    gcc-10.5.0
powerpc      randconfig-2000-20261222    gcc-11.5.0
powerpc      randconfig-2001-20261221    gcc-10.5.0
powerpc      randconfig-2001-20261222    gcc-10.5.0
powerpc      randconfig-2001-20261222    gcc-9.5.0
powerpc      randconfig-2002-20261221    clang-23
powerpc      randconfig-2002-20261222    gcc-10.5.0
powerpc      randconfig-2002-20261222    gcc-11.5.0
powerpc      randconfig-2003-20261221    gcc-10.5.0
powerpc      randconfig-2003-20261222    gcc-10.5.0
powerpc      randconfig-2003-20261222    gcc-13.5.0
powerpc      randconfig-2004-20261221    gcc-12.5.0
powerpc      randconfig-2004-20261222    gcc-10.5.0
powerpc      randconfig-2004-20261222    gcc-8.5.0
powerpc      randconfig-2200-20261221    clang-17   smatch
powerpc      randconfig-2200-20261222    clang-17   smatch
powerpc     randconfig-r2103-20261222    gcc-15.3.0 cocci
powerpc     randconfig-r2300-20261222    clang-24   sparse
powerpc     randconfig-r2301-20261221    clang-21   sparse
powerpc     randconfig-r2306-20261222    gcc-14     sparse
powerpc     randconfig-r2310-20261221    gcc-8.5.0  sparse
powerpc64    randconfig-2000-20261221    gcc-10.5.0
powerpc64    randconfig-2000-20261222    gcc-10.5.0
powerpc64    randconfig-2000-20261222    gcc-8.5.0
powerpc64    randconfig-2001-20261221    gcc-12.5.0
powerpc64    randconfig-2001-20261222    gcc-10.5.0
powerpc64    randconfig-2001-20261222    gcc-8.5.0
powerpc64    randconfig-2002-20261221    gcc-8.5.0
powerpc64    randconfig-2002-20261222    gcc-10.5.0
powerpc64    randconfig-2003-20261221    clang-24
powerpc64    randconfig-2003-20261222    gcc-10.5.0
powerpc64    randconfig-2003-20261222    gcc-8.5.0
powerpc64    randconfig-2004-20261221    clang-24
powerpc64    randconfig-2004-20261222    gcc-10.5.0
powerpc64    randconfig-2200-20261222    clang-24   smatch
powerpc64   randconfig-r2102-20261222    gcc-16.2.0 cocci
powerpc64   randconfig-r2104-20261222    gcc-16.2.0 cocci
powerpc64   randconfig-r2307-20261222    gcc-14     sparse
powerpc64   randconfig-r2309-20261222    gcc-14     sparse
riscv                       defconfig    clang-19
riscv        randconfig-2000-20261221    gcc-12.5.0
riscv        randconfig-2000-20261222    clang-24
riscv        randconfig-2001-20261221    clang-24
riscv        randconfig-2001-20261222    clang-24
riscv        randconfig-2002-20261221    gcc-12.5.0
riscv        randconfig-2002-20261222    clang-24
riscv        randconfig-2003-20261221    gcc-10.5.0
riscv        randconfig-2003-20261222    clang-24
riscv        randconfig-2004-20261221    gcc-12.5.0
riscv        randconfig-2004-20261222    clang-24
riscv        randconfig-2005-20261221    clang-17
riscv        randconfig-2005-20261222    clang-24
riscv        randconfig-2006-20261221    clang-17
riscv        randconfig-2006-20261222    clang-22
riscv        randconfig-2006-20261222    gcc-12.5.0
riscv        randconfig-2007-20261221    gcc-10.5.0
riscv        randconfig-2007-20261222    gcc-12.5.0
riscv        randconfig-2007-20261222    gcc-13.5.0
riscv        randconfig-2200-20261221    gcc-8.5.0  smatch
riscv        randconfig-2200-20261222    gcc-13.5.0 smatch
riscv       randconfig-r2100-20261222    clang-24   cocci
riscv       randconfig-r2105-20261221    clang-24   cocci
s390                        defconfig    clang-23
s390                        defconfig    clang-23
s390         randconfig-2000-20261221    clang-19
s390         randconfig-2000-20261222    gcc-13.5.0
s390         randconfig-2000-20261222    gcc-15.3.0
s390         randconfig-2001-20261221    gcc-10.5.0
s390         randconfig-2001-20261222    clang-24
s390         randconfig-2001-20261222    gcc-13.5.0
s390         randconfig-2002-20261221    gcc-16.2.0
s390         randconfig-2002-20261222    gcc-13.5.0
s390         randconfig-2002-20261222    gcc-8.5.0
s390         randconfig-2003-20261221    gcc-14.4.0
s390         randconfig-2003-20261222    gcc-13.5.0
s390         randconfig-2003-20261222    gcc-9.5.0
s390         randconfig-2004-20261221    gcc-12.5.0
s390         randconfig-2004-20261222    gcc-13.5.0
s390         randconfig-2004-20261222    gcc-15.3.0
s390         randconfig-2005-20261221    clang-17
s390         randconfig-2005-20261222    gcc-13.5.0
s390         randconfig-2006-20261221    clang-17
s390         randconfig-2006-20261222    gcc-11.5.0
s390         randconfig-2006-20261222    gcc-12.5.0
s390         randconfig-2007-20261221    gcc-14.4.0
s390         randconfig-2007-20261222    clang-17
s390         randconfig-2007-20261222    gcc-12.5.0
s390         randconfig-2200-20261221    clang-17   smatch
s390         randconfig-2200-20261222    clang-24   smatch
s390        randconfig-r2106-20261222    clang-24   cocci
s390        randconfig-r2302-20261222    gcc-9.5.0  sparse
sh                apsh4ad0a_defconfig    gcc-16.2.0
sh                          defconfig    gcc-16.2.0
sh                edosk7760_defconfig    gcc-16.2.0
sh           randconfig-2000-20261221    gcc-16.2.0
sh           randconfig-2000-20261222    gcc-10.5.0
sh           randconfig-2000-20261222    gcc-16.2.0
sh           randconfig-2001-20261221    gcc-16.2.0
sh           randconfig-2001-20261222    gcc-16.2.0
sh           randconfig-2002-20261221    gcc-13.5.0
sh           randconfig-2002-20261222    gcc-14.4.0
sh           randconfig-2002-20261222    gcc-16.2.0
sh           randconfig-2003-20261221    gcc-15.3.0
sh           randconfig-2003-20261222    gcc-16.2.0
sh           randconfig-2004-20261221    gcc-13.5.0
sh           randconfig-2004-20261222    gcc-16.2.0
sh           randconfig-2005-20261221    gcc-16.2.0
sh           randconfig-2005-20261222    gcc-16.2.0
sh           randconfig-2006-20261221    gcc-9.5.0
sh           randconfig-2006-20261222    gcc-10.5.0
sh           randconfig-2006-20261222    gcc-12.5.0
sh           randconfig-2007-20261221    gcc-16.2.0
sh           randconfig-2007-20261222    gcc-12.5.0
sh           randconfig-2200-20261221    gcc-16.2.0 smatch
sh           randconfig-2200-20261222    gcc-16.2.0 smatch
sh          randconfig-r2103-20261222    gcc-16.2.0 cocci
sh          randconfig-r2104-20261221    gcc-16.2.0 cocci
sh          randconfig-r2310-20261222    gcc-14     sparse
sh          randconfig-r2310-20261222    gcc-16.2.0 sparse
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261221    gcc-8.5.0
sparc        randconfig-2000-20261222    gcc-14
sparc        randconfig-2000-20261222    gcc-8.5.0
sparc        randconfig-2001-20261221    gcc-15.3.0
sparc        randconfig-2001-20261222    gcc-14
sparc        randconfig-2001-20261222    gcc-8.5.0
sparc        randconfig-2002-20261221    gcc-8.5.0
sparc        randconfig-2002-20261222    gcc-8.5.0
sparc        randconfig-2003-20261221    gcc-8.5.0
sparc        randconfig-2003-20261222    gcc-12.5.0
sparc        randconfig-2200-20261221    gcc-11.5.0 smatch
sparc        randconfig-2200-20261222    gcc-12.5.0 smatch
sparc       randconfig-r2110-20261221    gcc-14.4.0 cocci
sparc               sparc64_defconfig    gcc-16.2.0
sparc64                  allmodconfig    gcc-16.2.0
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261221    clang-24
sparc64      randconfig-2000-20261222    gcc-14
sparc64      randconfig-2000-20261222    gcc-8.5.0
sparc64      randconfig-2001-20261221    clang-24
sparc64      randconfig-2001-20261222    gcc-14
sparc64      randconfig-2001-20261222    gcc-8.5.0
sparc64      randconfig-2002-20261221    clang-24
sparc64      randconfig-2002-20261222    gcc-11.5.0
sparc64      randconfig-2003-20261221    clang-21
sparc64      randconfig-2003-20261222    clang-20
sparc64      randconfig-2200-20261221    clang-21   smatch
sparc64      randconfig-2200-20261222    clang-20   smatch
sparc64     randconfig-r2106-20261221    clang-23   cocci
sparc64     randconfig-r2109-20261221    clang-21   cocci
sparc64     randconfig-r2110-20261222    gcc-16.2.0 cocci
sparc64     randconfig-r2304-20261222    gcc-9.5.0  sparse
sparc64     randconfig-r2308-20261222    gcc-14     sparse
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261221    clang-22
um           randconfig-2000-20261222    gcc-14
um           randconfig-2001-20261221    gcc-14
um           randconfig-2001-20261222    gcc-14
um           randconfig-2002-20261221    gcc-14
um           randconfig-2002-20261222    clang-19
um           randconfig-2003-20261221    clang-24
um           randconfig-2003-20261222    gcc-14
um           randconfig-2200-20261221    clang-24   smatch
um           randconfig-2200-20261222    gcc-14     smatch
um          randconfig-r2108-20261221    gcc-14     cocci
um          randconfig-r2311-20261222    gcc-14     sparse
um                   x86_64_defconfig    clang-24
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261221    gcc-14
x86_64       randconfig-2000-20261222    clang-23
x86_64       randconfig-2000-20261222    gcc-14
x86_64       randconfig-2001-20261221    clang-23
x86_64       randconfig-2001-20261222    gcc-14
x86_64       randconfig-2002-20261221    clang-23
x86_64       randconfig-2002-20261222    gcc-14
x86_64       randconfig-2003-20261221    gcc-14
x86_64       randconfig-2003-20261222    gcc-14
x86_64       randconfig-2004-20261221    gcc-14
x86_64       randconfig-2004-20261222    gcc-12
x86_64       randconfig-2004-20261222    gcc-14
x86_64       randconfig-2005-20261221    clang-23
x86_64       randconfig-2005-20261222    gcc-14
x86_64       randconfig-2006-20261221    clang-23
x86_64       randconfig-2006-20261222    clang-23
x86_64       randconfig-2006-20261222    gcc-14
x86_64       randconfig-2007-20261221    gcc-14
x86_64       randconfig-2007-20261222    gcc-14
x86_64       randconfig-2008-20261221    clang-23
x86_64       randconfig-2008-20261222    clang-23
x86_64       randconfig-2008-20261222    gcc-14
x86_64       randconfig-2009-20261221    gcc-14
x86_64       randconfig-2009-20261222    clang-23
x86_64       randconfig-2009-20261222    gcc-14
x86_64       randconfig-2010-20261221    gcc-14
x86_64       randconfig-2010-20261222    gcc-14
x86_64       randconfig-2011-20261221    clang-23
x86_64       randconfig-2011-20261222    gcc-14
x86_64       randconfig-2100-20261221    gcc-14     cocci
x86_64       randconfig-2100-20261222    clang-23   cocci
x86_64       randconfig-2101-20261221    clang-23   cocci
x86_64       randconfig-2101-20261222    clang-23   cocci
x86_64       randconfig-2102-20261221    clang-23   cocci
x86_64       randconfig-2102-20261222    clang-23   cocci
x86_64       randconfig-2103-20261221    clang-23   cocci
x86_64       randconfig-2103-20261222    clang-23   cocci
x86_64       randconfig-2104-20261221    gcc-14     cocci
x86_64       randconfig-2104-20261222    clang-23   cocci
x86_64       randconfig-2105-20261221    gcc-12     cocci
x86_64       randconfig-2105-20261222    clang-23   cocci
x86_64       randconfig-2200-20261221    clang-23   smatch
x86_64       randconfig-2200-20261222    gcc-12     smatch
x86_64       randconfig-2300-20261221    clang-23   sparse
x86_64       randconfig-2300-20261222    clang-23   sparse
x86_64       randconfig-2301-20261221    clang-23   sparse
x86_64       randconfig-2301-20261222    clang-23   sparse
x86_64       randconfig-2302-20261221    clang-23   sparse
x86_64       randconfig-2302-20261222    clang-23   sparse
x86_64      randconfig-r2307-20261221    gcc-14     sparse
x86_64                       rhel-9.4    gcc-14
x86_64                   rhel-9.4-bpf    gcc-14
x86_64                  rhel-9.4-func    gcc-14
x86_64            rhel-9.4-kselftests    gcc-14
x86_64                 rhel-9.4-kunit    gcc-14
x86_64                   rhel-9.4-ltp    gcc-14
x86_64                  rhel-9.4-rust    clang-23
xtensa                   allyesconfig    gcc-16.2.0
xtensa       randconfig-2000-20261221    gcc-15.3.0
xtensa       randconfig-2000-20261222    gcc-12.5.0
xtensa       randconfig-2000-20261222    gcc-8.5.0
xtensa       randconfig-2001-20261221    gcc-8.5.0
xtensa       randconfig-2001-20261222    gcc-8.5.0
xtensa       randconfig-2002-20261221    gcc-8.5.0
xtensa       randconfig-2002-20261222    gcc-16.2.0
xtensa       randconfig-2003-20261221    gcc-8.5.0
xtensa       randconfig-2003-20261222    gcc-14.4.0
xtensa       randconfig-2200-20261221    gcc-13.5.0 smatch
xtensa       randconfig-2200-20261222    gcc-14.4.0 smatch
xtensa      randconfig-r2111-20261221    gcc-15.3.0 cocci
xtensa      randconfig-r2303-20261222    gcc-9.5.0  sparse
xtensa      randconfig-r2311-20261222    gcc-14.4.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

