Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2EC7606A68F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 19:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SAKVcAmr
Received: by kanga.kvack.org (Postfix)
	id B7CB26B05B2; Thu, 31 Dec 2026 14:08:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B2D3D6B05B3; Thu, 31 Dec 2026 14:08:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A1B9B6B05B6; Thu, 31 Dec 2026 14:08:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 64BF46B05B2
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 14:08:29 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C2F3F140D0A
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 19:08:28 +0000 (UTC)
X-FDA: 85605214296.11.7D57C74
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	by imf16.hostedemail.com (Postfix) with ESMTP id EEDBA180012
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 19:08:25 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=SAKVcAmr;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf16.hostedemail.com: domain of lkp@intel.com designates 198.175.65.13 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798744106;
	b=u1yv2w4oltA/NHX7t3JZ7bbAyVvOPMsRKpKJMQoQLY0QIm44M4aTRfSc5bQI38TQQ8dRO0
	D/QENrwYeXWIynvFDkfjIcKRWrNm2NDsBoe79Trife6mZofUwRmm3ZmzBmSkWzK3ion59B
	OyrPg5a+Mne7+0cjEKRDTrZNO/LGQBI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798744106;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=k+USJlmLKjEdf40t2s4CibF8UUDIM6Gttd5hT5vtinM=;
	b=uoiqfwALWkuq+vADRixKcLNS5rcfH+GgK+8WBchbYE5YcG2msKglE41dwdkZtVlIZYSx5L
	Vllz7dLa7nUGfeT/qqeotP1yCmBcxCviYKABMPcmuGKGF4sUKQRT4/Ppmq5NaEmRd/oLBl
	0CPoSQflB0X3XPHo+XLGh82SYRJv0hA=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=SAKVcAmr;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf16.hostedemail.com: domain of lkp@intel.com designates 198.175.65.13 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798744106; x=1830280106;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=k+USJlmLKjEdf40t2s4CibF8UUDIM6Gttd5hT5vtinM=;
  b=SAKVcAmrcpwQOjE+MPSvlP9p9U7F1wpB11TEjIQna1HEyNH2Kc7aSE4w
   sDLuRuMSc9w/+Lz+7qwkSPIJPKbDqodSYOZRzRM4XAvE6wl5OE1fQz99R
   qAFfXCVOSdkIiB3O1zdLakrIAdN7axbnNwU7IMu1aPONARt8gfozpp3Ee
   HOKipMyF6wqQbWOXPe8s7EuEaB8djTzEciG3CBBTF+AcODswBmR8GGz7U
   xSBHVVetd06xKkMe0AM4Mhc+gJN1ukl65jDln1Yrkl+ZzORtw6RIVnvfk
   /WA0Abs1/sWEwPT1VbfJcBfsc1+WMQ0gORS4eDcBytf98AHC638/yQ6mm
   g==;
X-CSE-ConnectionGUID: vNepBltgSbSpLy3G6KWIRg==
X-CSE-MsgGUID: UwkabYAfSAmS43ggzXqkhQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7580720"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7580720"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 11:08:24 -0800
X-CSE-ConnectionGUID: hRgDJsTkQKeTrMhzldHyXA==
X-CSE-MsgGUID: EcCQXiPuRSWxgxFAMCEGBA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="12506370"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 31 Dec 2026 11:08:18 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjLVY-000000000Z1-09QH;
	Thu, 31 Dec 2026 19:08:16 +0000
Date: Thu, 31 Dec 2026 20:08:05 +0100
From: kernel test robot <lkp@intel.com>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>,
	linux-pci@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, Sourabh Jain <sourabhjain@linux.ibm.com>,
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
Subject: Re: [PATCH v4 9/9] PCI: KUnit: Test IOMMU-aware slot and bus resets
Message-ID: <20261231195745.GxVF4g5W-lkp@intel.com>
References: <06ba2e16cedab3e191b757c8e8eb5d04ce80f591.1798619407.git.jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <06ba2e16cedab3e191b757c8e8eb5d04ce80f591.1798619407.git.jiangtianfeng@linux.alibaba.com>
X-Rspamd-Queue-Id: EEDBA180012
X-Stat-Signature: yq3wb6k1guor5ux7ip45xf779bbosht9
X-Rspam-User:
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798744105-815054
X-HE-Meta: U2FsdGVkX1/t9IYW6pgoE4Pqz19wxEPtjNyet4EV6Y0nOyUGiFvMedt3csqsIeyLEKjtR937uz06D3M6MN80taBJtsdUWYRHcHuCeNBDqeoN6zrxB73QgqKe3kr2DrrMcGdFW386PMELlO0carI95pRwmN0RyqHcnLFtSB2tPnyA0dWFgVLSyRACFnWBlk3b1lIy9d5TzkZ4apqrVjWWofUem20uxvZRtCofHH5zUmYNkKYgB7PATJk1qtkKpXCwHCDn4JPMVblCQUAxpHo+Ibi2fTPOtcvMRsjTbc5HTpaunqOMA1zy/LdfvCkN3Pt17M1/sfVpMhQNhIYZcWx9rmve/QWMhU3tCUgm2JsxtNENvYDRKIWC+OOKEuLkz44TQMn5Ji3hY9fp2eudAKtWwUQSYgXQ++jaoQfD3VXZdHCXqmkg1i8nyVqJs29ioxwBy5vormaFCogIa3UHOveMZ0KXmioR/PzP7w8u4WeKEmc/tW/pEEvNBLCrUJzrLpmYslF4LAkyKS9k8Tj8GF9m31AtCSGB1v6nVgC34dwAWxs7A5KR9UwcOKdC/rB2lWpgBtn1kWK7SRfWUZnLZxX9Q+mv49TVwOHQOZ5PE8RozChertJ4UaLitnJnaxNTBTa1zpDSzblwSF06ceBOusk11aGyoxg5CQimFs/ypAFmeBuOD6w9jOoKlcpBNcdSouzLubdXm582ql0z3mPRlFk5By2jhP2POJH9zpXCIoNSEbaUhxlyIR5zP5hkTpk6ahtaebSSqsrRGmFKGm48Hpf6zPzR0rj79mW3EPXWFmR3232PntUWUz+mtUPEoQtRyf9e7Onh+QtNEn0QEFnBgdtkTF8dVieFdL7aBz3Y3GMWclC3wd956dHqDQlkyvcUF6PEVbvzCTln3j84L0W0vw/Zbl32Dso9duFRU78cmuatx2zEV/ke+FaQO00Z0lBHa/PYIWO0a4VDyCjvf+hElJC
 bTvkZt8K
 SSL1/9nI85Tr+J12HSNelWyUWMjexfVTG8qpahjD4XhC4P7dPKO3DQOvrIyrkxB/3viHXBbS2nnt8PGR5MZnNT3ZjIRe12IXzCePaTkrBZGbewoXhZlZwNEEyV74F87gDa4GupSBdxdtpR/uxVREzCrE5tR277y++uik6eJPAg2Dxu6Q+yZT41RKXfWuoISxT1bx+u3A4+fbskDJvwZg4xVtdpDQdhz4HgxYyTAncJG7DfamoR5cybIaYGfvZnAz/I8E8BvgTz5t3bJYexOsYVkbRxcjDMTTnGuBpixGjUAySKZznbZ+4mmhV9GWwH0p2c+zuOf1TaSHXQQ7LXjCG0q7bkRcUiGw8eq8t+K7m+L/FVzXag/DHIwwfvUxVOm8T7CjND3dcACXghvRXNWBFsm3UxeG8MyyPh+HG+lkEbdU/YZUZj7ddUlLg6We/5stCvqlWB6O4RNbyx+HWJHpG9i0n/UXGnQYf0lXjUuF5E9vqwdvg2oaYvQ8cKJNDMJMBNDVBn3so2j7UxHpDdf3QiYFR+TekMX3ilv0Dw70E/sqA5ao0vKRJMEGrE+mpCEk1d5U6XaTH6bdUQG5UylJkSeUwr9e95jttk+pb0kexbsCKjgR6bOWefwxILekQta5FzRfIn+mFYSHeewE=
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

url:    https://github.com/intel-lab-lkp/linux/commits/Jiangtian-Feng/IOMMU-Add-safe-group-handling-for-PCI-resets/20261230-170226
base:   c912c0c963de8cfd561de2f7711a06eb3a623f6c
patch link:    https://lore.kernel.org/r/06ba2e16cedab3e191b757c8e8eb5d04ce80f591.1798619407.git.jiangtianfeng%40linux.alibaba.com
patch subject: [PATCH v4 9/9] PCI: KUnit: Test IOMMU-aware slot and bus resets
config: arc-randconfig-2200-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231195745.GxVF4g5W-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 10.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231195745.GxVF4g5W-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231195745.GxVF4g5W-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from drivers/pci/pci.c:7707:
   drivers/pci/pci_kunit_test.c: In function 'reset_test_restore_pasid_stage':
>> drivers/pci/pci_kunit_test.c:931:8: error: 'struct pci_dev' has no member named 'pasid_cap'; did you mean 'pcie_cap'?
     931 |  pdev->pasid_cap = 0x100;
         |        ^~~~~~~~~
         |        pcie_cap
>> drivers/pci/pci_kunit_test.c:950:8: error: 'struct pci_dev' has no member named 'pasid_cap'; did you mean 'pcie_cap'?
     950 |  pdev->pasid_cap = 0;
         |        ^~~~~~~~~
         |        pcie_cap


vim +931 drivers/pci/pci_kunit_test.c

   919	
   920	static void reset_test_restore_pasid_stage(struct kunit *test)
   921	{
   922		struct reset_test_fixture *fx = test->priv;
   923		struct pci_dev *pdev = &fx->dev[0];
   924		struct pci_ops ops = {
   925			.read = reset_test_config_read,
   926			.write = reset_test_config_write,
   927		};
   928		struct pci_ops *saved_ops = fx->bus[0].ops;
   929	
   930		pdev->pasid_enabled = 1;
 > 931		pdev->pasid_cap = 0x100;
   932		fx->bus[0].ops = &ops;
   933		pci_restore_state_early(pdev, true);
   934		KUNIT_EXPECT_EQ(test, fx->config_writes, 1);
   935		KUNIT_EXPECT_EQ(test, fx->last_config_where,
   936				0x100 + PCI_PASID_CTRL);
   937		KUNIT_EXPECT_EQ(test, fx->last_config_value, PCI_PASID_CTRL_ENABLE);
   938	
   939		fx->config_writes = 0;
   940		pci_restore_state_late(pdev, true);
   941		KUNIT_EXPECT_EQ(test, fx->config_writes, 0);
   942		pci_restore_state_early(pdev, false);
   943		KUNIT_EXPECT_EQ(test, fx->config_writes, 0);
   944		pci_restore_state_late(pdev, false);
   945		KUNIT_EXPECT_EQ(test, fx->config_writes, 1);
   946		KUNIT_EXPECT_EQ(test, fx->last_config_where,
   947				0x100 + PCI_PASID_CTRL);
   948		fx->bus[0].ops = saved_ops;
   949		pdev->pasid_enabled = 0;
   950		pdev->pasid_cap = 0;
   951	}
   952	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

