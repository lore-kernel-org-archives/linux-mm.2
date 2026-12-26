Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A3D7606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 26 Dec 2026 17:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=anb9X2IE
Received: by kanga.kvack.org (Postfix)
	id B19DF6B00EF; Sat, 26 Dec 2026 12:25:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AA3826B05B0; Sat, 26 Dec 2026 12:25:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 946716B05B2; Sat, 26 Dec 2026 12:25:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5F14D6B00EF
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 12:25:38 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id AC659140321
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 17:25:36 +0000 (UTC)
X-FDA: 85586811072.10.2C5C495
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	by imf11.hostedemail.com (Postfix) with ESMTP id DD24F40002
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 17:25:33 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=anb9X2IE;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf11.hostedemail.com: domain of lkp@intel.com designates 198.175.65.14 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798305934;
	b=B09dUm4ia2KXa1OekYY1f9CquzGzb9kxK94gmZ14vuWi9Xmeyh/rLrD/4OZyML56DNoWCJ
	MNFCHm5iwUDUtCcGkZ4u3z6LXQKBeUUgqkRh50oIgnFYUzbGz+/INmDxmZhM5MpnrMZxby
	EibCp8Z9A2L/auUQXFVrt2LoIWs9pTo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798305934;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mc1RaXRBJDfsZzpHH42e2oaB7wLx/vvNj+foVanBPt4=;
	b=2jcMULZmUj3tvz47MPPJTolBfmWU8D6frP/HkSL9OWI+vS0Xtv2UTwze7acwsOr39h3wlK
	c1TL7c4EbmjcgaRBOy8MLDTqRJ0ja8sPnW7z1ehxL8aszxfImzmlsS57TS4khMoYEUVEaL
	xqEsb0FbPsivZvE1xoMU18mvakPA4Ak=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=anb9X2IE;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf11.hostedemail.com: domain of lkp@intel.com designates 198.175.65.14 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798305934; x=1829841934;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=mc1RaXRBJDfsZzpHH42e2oaB7wLx/vvNj+foVanBPt4=;
  b=anb9X2IE/wdac4pdI2cFUNIeLJH0KRrX4LGyrEF+RR/LMTj05LqbGvhS
   czP8wXc8WKPeWxbd0WqCPfLbyM1pmb6fFxIQ3ilZ9pd8w9lJkOEHrvqbO
   AUFNsGIfYlcC5XR6SA5B5XkVRMFOnAFGmnNSOOFB8lSrVG8jZL57//V65
   KsFgFUQ0DtTSZttTnRUfikuDFoNydPDBvjiEPRcXO+rCKmcEwTHaaWSGu
   66ZDalkUjq7oLvYcNWnume2OZ5fLT9U2dF29ik4owOQqI/6jmWwTSQJjB
   ynRiaUKkvJnhJ/RavhLAcIJv+H43UvoLd3kPYoTDkXrkof9ELt3E0ZPtC
   A==;
X-CSE-ConnectionGUID: Iat1C7rBQf+jNDDyUShIZw==
X-CSE-MsgGUID: G6D55EbRTLacRvOKApxplw==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="7256515"
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="7256515"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 09:25:33 -0800
X-CSE-ConnectionGUID: LBGzif8jQz2Jedk7qXtoHA==
X-CSE-MsgGUID: FBJzrhZMTSiYc0fT8DzU7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="20250614"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 26 Dec 2026 09:25:26 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhVWG-0000000031n-0j2e;
	Sat, 26 Dec 2026 17:25:24 +0000
Date: Sat, 26 Dec 2026 18:24:52 +0100
From: kernel test robot <lkp@intel.com>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>,
	linux-pci@vger.kernel.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Sourabh Jain <sourabhjain@linux.ibm.com>,
	Oliver O'Halloran <oohall@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Bjorn Helgaas <helgaas@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Niklas Schnelle <schnelle@linux.ibm.com>,
	Gerd Bayer <gbayer@linux.ibm.com>,
	Alex Williamson <alex@shazbot.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Linux Memory Management List <linux-mm@kvack.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Kevin Tian <kevin.tian@intel.com>, Simon Song <xinmengs@nvidia.com>,
	Manish Honap <mhonap@nvidia.com>
Subject: Re: [PATCH v3 9/9] PCI: KUnit: Test IOMMU-aware slot and bus resets
Message-ID: <20261226181942.atkZvxCs-lkp@intel.com>
References: <20261223074336.1022834-10-jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223074336.1022834-10-jiangtianfeng@linux.alibaba.com>
X-Stat-Signature: 56st94zdwuot1qc41b937smzqn9at67m
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: DD24F40002
X-HE-Tag: 1798305933-208448
X-HE-Meta: U2FsdGVkX19+TXui1L3RDS3KUHyrVYJ5uBJqWnSqKzpYkzzXWk44iVxMFQrDSee4CObls3NFJZvdGAMbibRWq1UJU3sNBDB9O00ouV1yH4AxuffZc9mU/4sRegmk+p/xrY3q+Jfv5uv7gHh0dZv2/iSyddgaiN0qIbUBYWRiHCtnCTpieDrlwChydOWeFwFkg+923CW8fTghqGuGioJPdQR1bbPB/0Hzv24DX3i10ggfwsr6DGxKGGumylpb9CzU59/VOCi6alWt0WJsu6tLabHlRC5TgD2I/q8NMkd6bclSnK/2qLE7VEpCLy9bTp2gxjKTJSlauIe87g5BKp7n/9xtARKz9S8oCwmef30bqmwC6YZf5v5bIPT5LuxCKYQQfPsw0RDD5lay3VRr2WKP9iJ3C0UE8D0xLDN+n2P+VynsA0HWzwwhHv0HKlo6kqmRlJVzdNwYHsV2A2NDIkbUdybrMnzJBP7gom7EIPF7qR/PWFJKYECPHv0z9lB0q+R129PRnpNw4EPWia5Os28cJVne52ReggHp1Wmu1Me1dZQKVGlER3FHxahTZQCFq/0WIyjbedIYASUAezHMaPtwdaPKMDsTShjSsQST7azdXKuB0yLeTeWb+5eF6g8QuJBdvnyv9Q0zp2bgQjtIq7mLOrl8z+mFuurllWQ/JwyU9CE2NB0SfclGowQ66/F+5qKO2zVZPcLzHqOVCQfCSkD773iu8Un3hUJwCgbtpq1xe7mTu7GckdpMrIk6ak32eI6vKjkaguPRjdKj9z+RdF3GS8sKXMxjyzguvXBQ4QnFQDWe1jkXnC5Pmzzso+kTOxPJxxVW0wmTaQG/3WZe4WJAb1tRksyd6HtlR5LQHHGZc+InwXDQ8hWamwRKUGPztMmkfvVIviCYOQiLUY/5u8ON5Lj0mC4hGqwFY5t228NrBPG1Y4Fz0l4luFN1EO8Cco3Ikw3eljTK3q9smkLDq4z
 5LOQixuk
 yZ5r4q0WABXipc/hSDfzIoUbpAoXUyncOPO+jkfwL7pWXSkaaUjh19XnelAOqIobMgARIlBOluDpgqIjpEDd+kH+Qo+Y+IyQSIRT/ru7gqDWJPQcnqvHJlV1Tw5xhqNGM83+qf3u+f0AURcsNDV5YaCjC8AzmH8tAlbe8k/PA4l2CMKIlf7GBpfoIyCAn4YRsI37gfyogOEm7hz2cwnVzoMhTiHn6soewZkFCGgWMPwr8doLfGjh1f3ghKS/A6pgWbjb17iwZDxywkzDbNS8JHPxDPFMpmBD3AATtJoLMJ9yPpRQf93EU6Qx6/JCR3OfP1HvPWWEnNIij8lWUL2g6EUesrqVwvwX6DHaQg/MBK8NCEv1uDYwGebAFYnFMHCX6D9f/Uf87KGRlQEBRNp/N2v5rfU1rtYbaveYNvLcfZgnL74zAkEg2U6A4i9psGJvcjFK6rr3GSdTYUE3GA/qTfcdl+HIF3IzJnOxH4gpcaZszWSL84iFA4J/QeCR2XS7OrkYNVVLLGHrSIsAHwqSEQB71SAxfD3lmyF24ewqeVrLRz2TutzhHC9goBJdAmaCWLmZQJDezWLoF0pT2QasLyK3YNdVr1GlCD9efH7KaVq0VFEu56gRasNP/A+ix907FxzMHR/hCVf10bD0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jiangtian,

kernel test robot noticed the following build errors:

[auto build test ERROR on c912c0c963de8cfd561de2f7711a06eb3a623f6c]

url:    https://github.com/intel-lab-lkp/linux/commits/Jiangtian-Feng/IOMMU-Add-safe-group-handling-for-PCI-resets/20261223-154327
base:   c912c0c963de8cfd561de2f7711a06eb3a623f6c
patch link:    https://lore.kernel.org/r/20261223074336.1022834-10-jiangtianfeng%40linux.alibaba.com
patch subject: [PATCH v3 9/9] PCI: KUnit: Test IOMMU-aware slot and bus resets
config: arm-randconfig-2005-20261226 (https://download.01.org/0day-ci/archive/20261226/20261226181942.atkZvxCs-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261226/20261226181942.atkZvxCs-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261226181942.atkZvxCs-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from drivers/pci/pci.c:7590:
>> drivers/pci/pci_kunit_test.c:415:70: error: use of undeclared identifier 'LOCK_STATE_HELD'
     415 |         KUNIT_EXPECT_TRUE(test, lockdep_is_held(&pci_rescan_remove_lock) == LOCK_STATE_HELD);
         |                                                                             ^~~~~~~~~~~~~~~
   drivers/pci/pci_kunit_test.c:422:70: error: use of undeclared identifier 'LOCK_STATE_HELD'
     422 |         KUNIT_EXPECT_TRUE(test, lockdep_is_held(&pci_rescan_remove_lock) == LOCK_STATE_HELD);
         |                                                                             ^~~~~~~~~~~~~~~
   drivers/pci/pci_kunit_test.c:443:60: error: use of undeclared identifier 'LOCK_STATE_HELD'
     443 |         KUNIT_EXPECT_FALSE(test, lockdep_is_held(&pci_bus_sem) == LOCK_STATE_HELD);
         |                                                                   ^~~~~~~~~~~~~~~
   drivers/pci/pci_kunit_test.c:461:60: error: use of undeclared identifier 'LOCK_STATE_HELD'
     461 |         KUNIT_EXPECT_FALSE(test, lockdep_is_held(&pci_bus_sem) == LOCK_STATE_HELD);
         |                                                                   ^~~~~~~~~~~~~~~
   drivers/pci/pci_kunit_test.c:497:60: error: use of undeclared identifier 'LOCK_STATE_HELD'
     497 |         KUNIT_EXPECT_FALSE(test, lockdep_is_held(&pci_bus_sem) == LOCK_STATE_HELD);
         |                                                                   ^~~~~~~~~~~~~~~
   drivers/pci/pci_kunit_test.c:509:60: error: use of undeclared identifier 'LOCK_STATE_HELD'
     509 |         KUNIT_EXPECT_FALSE(test, lockdep_is_held(&pci_bus_sem) == LOCK_STATE_HELD);
         |                                                                   ^~~~~~~~~~~~~~~
   drivers/pci/pci_kunit_test.c:522:60: error: use of undeclared identifier 'LOCK_STATE_HELD'
     522 |         KUNIT_EXPECT_FALSE(test, lockdep_is_held(&pci_bus_sem) == LOCK_STATE_HELD);
         |                                                                   ^~~~~~~~~~~~~~~
   7 errors generated.


vim +/LOCK_STATE_HELD +415 drivers/pci/pci_kunit_test.c

   390	
   391	static void reset_test_reentrant_lock(struct kunit *test)
   392	{
   393		static const u16 expected[] = {
   394			RESET_EVENT('S', 0), RESET_EVENT('S', 2),
   395			RESET_EVENT('S', 4), RESET_EVENT('S', 5),
   396			RESET_EVENT('S', 3),
   397			RESET_EVENT('P', 0), RESET_EVENT('P', 2),
   398			RESET_EVENT('P', 4), RESET_EVENT('P', 5),
   399			RESET_EVENT('P', 3), RESET_EVENT('H', 0),
   400			RESET_EVENT('I', 0), RESET_EVENT('R', 0),
   401			RESET_EVENT('I', 2), RESET_EVENT('R', 2),
   402			RESET_EVENT('I', 4), RESET_EVENT('R', 4),
   403			RESET_EVENT('I', 5), RESET_EVENT('R', 5),
   404			RESET_EVENT('I', 3), RESET_EVENT('R', 3),
   405			RESET_EVENT('C', 0), RESET_EVENT('C', 2),
   406			RESET_EVENT('C', 4), RESET_EVENT('C', 5),
   407			RESET_EVENT('C', 3),
   408		};
   409		struct reset_test_fixture *fx = test->priv;
   410		int rc;
   411	
   412		reset_test_activate_stubs(test);
   413		fx->recovery_remaining = 5;
   414		pci_lock_rescan_remove();
 > 415		KUNIT_EXPECT_TRUE(test, lockdep_is_held(&pci_rescan_remove_lock) == LOCK_STATE_HELD);
   416		rc = pci_reset_bus(&fx->dev[0]);
   417		KUNIT_EXPECT_EQ(test, rc, 0);
   418		KUNIT_EXPECT_EQ(test, fx->hotplug_probes, 2);
   419		KUNIT_EXPECT_EQ(test, fx->physical_resets, 1);
   420		KUNIT_EXPECT_EQ(test, fx->recovery_remaining, 0);
   421		KUNIT_EXPECT_EQ(test, fx->callback_failures, 0);
   422		KUNIT_EXPECT_TRUE(test, lockdep_is_held(&pci_rescan_remove_lock) == LOCK_STATE_HELD);
   423		reset_test_expect_events(test, expected, ARRAY_SIZE(expected));
   424		pci_unlock_rescan_remove();
   425		reset_test_deactivate_stubs(test);
   426	}
   427	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

