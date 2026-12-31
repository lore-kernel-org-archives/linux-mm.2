Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A514606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 23:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a5PmAQNx
Received: by kanga.kvack.org (Postfix)
	id 6E2F26B05B2; Thu, 31 Dec 2026 18:28:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 66B2D6B05B3; Thu, 31 Dec 2026 18:28:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 532D16B05B4; Thu, 31 Dec 2026 18:28:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 22CFF6B05B2
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 18:28:39 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7E8C4120379
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 23:28:38 +0000 (UTC)
X-FDA: 85605869916.25.1DF3E99
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	by imf26.hostedemail.com (Postfix) with ESMTP id A5F7D14000A
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 23:28:35 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=a5PmAQNx;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf26.hostedemail.com: domain of lkp@intel.com designates 198.175.65.9 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798759716;
	b=Hoadx+xwMdPeIXjfFvq4tZaUWb9TIqD429N+U79WwlGctj4ciZXTHwffwJHglD5UgHV4bs
	tu0+AUl0/S0VQ6FYPs6WqYSMFUxu/1MvtSrYvBcPpds2q+3aS3iUjSnIDImfoDln4E23q+
	wNLaqgSSXFtnAvZrzmH/xvAgOjTWW1o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798759716;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7hErfPWlvVI9Aot0Cg/MgTzdqr0Un4K4qAYeVBpxUPw=;
	b=5Vizi9uh6vAJasViZomEfoBIhbgFuaMWJLJIZf9eyeaCRinepi3e2IbasJT3GH/yLKWDrz
	rbfdLbgKOjx7qkrsAU8SnelbZJOZSwUgVZhSU7VNcF22vTgIldJ4rAk8J2LqLAcn+vR9jr
	OQmBn68Mj3phSEZhS+fitJrbFvJYy80=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=a5PmAQNx;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf26.hostedemail.com: domain of lkp@intel.com designates 198.175.65.9 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798759716; x=1830295716;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=7hErfPWlvVI9Aot0Cg/MgTzdqr0Un4K4qAYeVBpxUPw=;
  b=a5PmAQNxOHQCKvzfepQ1i7/7ispu937cxaa1rIST2NUWlpN8YS/Wq7x8
   CSzFPjfAD/sLryFBr0DUczffpzwRAj/yH0bsMfpnEFlRZLjwNjw9ipxSB
   cC2A0X7WB48sKbNQxBMcANCigc/pxxaKyIxmDaefItg4pmXnuLPOpwdQl
   EVdAq5UhojVJ9yrMRattG2pVeonjEdrAgP/J0nXr7wqAGVOzv1SHuTfO+
   FN1I5LcUke8JipzwoK5xNKF/SUntPj2+8z2j1b7zkAaeegP7VL/VtJnzI
   JCYuEJx1rCmeP467PJtOcz0wNyK+3TzfDaZBLlCBXIdkarEm4KeFqsocV
   g==;
X-CSE-ConnectionGUID: 0nKA9BqKRkaHPvw7HQ7h8g==
X-CSE-MsgGUID: 9VF8Y+cSTSiwZ8/jJuvOjw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7592625"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7592625"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 15:28:34 -0800
X-CSE-ConnectionGUID: hAiVCV1CTQ6S01g23OzaFA==
X-CSE-MsgGUID: jYWPO7QCS7Gk2AjogvHlGw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21304922"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 31 Dec 2026 15:28:27 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjPZJ-000000000hD-2TVE;
	Thu, 31 Dec 2026 23:28:25 +0000
Date: Fri, 1 Jan 2027 00:27:47 +0100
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
Message-ID: <20270101001808.1zQZ5knV-lkp@intel.com>
References: <06ba2e16cedab3e191b757c8e8eb5d04ce80f591.1798619407.git.jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <06ba2e16cedab3e191b757c8e8eb5d04ce80f591.1798619407.git.jiangtianfeng@linux.alibaba.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: nt7gd4i96scmiubsfmtrcd1ehox7rht5
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A5F7D14000A
X-HE-Tag: 1798759715-805490
X-HE-Meta: U2FsdGVkX1+uirVi8SbZG5IT3GOfrFYugIolSOAY/U5jY3NRiOGiZ4ipYfRqyk25OlL1O6VgIITl/eo7t2cahOcXOQPL7nicyBydVJ+HLwmRPWBCFvsYRqloJN/ywXmSc3xkkXbO1GyI0b8lxPzcp7r2CDHZbJDiAyUybDgrjPnwZ2L0kIH/d0dSjbTS3PI3bopIbLUcfQ57G3E8GQwQ0T2yhzoRIm8mABJeLjRBI6Zc0Nsgg6RFGVQhDu1S9DXpckAHINZK6G9c2WrHsGRnWvhHgAoxPRFi28T9cRwRNmBt98Egg7YX7AAOvQaEcUG9hAXTufX1EtCYXxhSb8rIs3S2VX1pjbOkHOL8mRa3OFg3/sPlYknjzQ2iUwPldmKmjHoUpZlEt95CbnQSJa4bIzpBVAl4kQ1/UdYMwMj1hGm2Uo6ZMaxkKxrg5dRj/x53hlq8ZTWRhEJEobUQrRdXlCB1keXCNEC1Prh8BXCJ36sQmj1hRNG9V0LJmPrLiKFL+RgyjC1oPJa4iJP9EV4q86n4VrT5F6vDq4cBWFKVN5oeKMoCXPKmLSUxnQ/s7k6yA1N5ERlNT79C2KDtiPh7myW/PfCXJ+BIvmZBWxKy0w0j+y3ItMtyDQm9hfa+1lGfUBwEeCGSS+n27sACWgq5iYKzubTNoniVoCTfu8uWszX86r/4VZ99wRx7w+F8JB1ho2Cgw2FgeKrhf0ozXaDjtHYdUCXtrdLNbCMFgPzmcirsBUnu9hrpHV0rDhfbc+9yhX8oWi6VdjlLnJqadCMjShO0NKbZa1GTZu+x322D0x1igieAsbf4FjYEXOzCqtQZ1aYhqeZfQaRbTLH/P2H6lG6CSkMHS6a62moZckZbNi9wAX/tspDMXS5mbltwGwqugHsFGJ+y0bqBHqI8RMJft/viHjSbXDV6eZ+3NzI4/81DMYWE7pcRMNXUDheUVhJZYiVkFRSywstKlfSEBQ0
 SbbMVI7A
 XKZFy9aM8JQP2WVX1BEKsqLR50l6tlWSNrlU2V+KjcCUEOcNpz63gA6lzyjCeqsSvaJGzZx4IKZc+ZKLENrd/R/g4qA20vegYUeuHpGfWGduuWVyB/Kzjlmta2dh72NcS3KLKNw7u59AS4QmH+QueOGm2E7q/rDy4fMfy2/zIEzPH6oYQuOgSwswYELmaIqvF2wPCX2FJ+sKAD9PxB3OD0mbnRA2+uDLRjbSkWm+OLA121jY8A8plqdczoq8KmAymkjmvUkATEHhz02B/zN4ZB2xctEn/pf3YC+9+lKAFmAW8SNES6ZArayEhydvOSSkuCnvSGKPTImqdPIVyiWaSngICxmi69f5R4Gff3crawJ/RhMcLQhM+lAov0XqA03CxO/HUV/ZHPlS7BD8+lJylXWFg2HWD+i9si8Tq/Xa5Kbnplr2LqO9PGgGkfWs2BAFX1czKCnwymavk7X2+Y0R3zyGnYq7bavGifvaNfGw0b4Bj2o0WMafFGUSWapmhrHwO/tK7+S0U1uHmKzxbR75oUCC0daKstTYqMr1T3o6n6ugYaqk02lVINItyPUJV94B8hfisVCaVi0+F/EBDy3oqk2lB1xy/usoHdoN4QO0+giRmatG1ZfF6+ZgeoBgt5OyEbCjxtc3vO6L1qDJ1Fi6zYrizli7ot//z7zczlUZKQ3U42FGzeyYZ+GDrvlsIWltzCDnrYubOZfy+xXc=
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
config: x86_64-randconfig-2103-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101001808.1zQZ5knV-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101001808.1zQZ5knV-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101001808.1zQZ5knV-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from drivers/pci/pci.c:7707:
>> drivers/pci/pci_kunit_test.c:931:8: error: no member named 'pasid_cap' in 'struct pci_dev'
     931 |         pdev->pasid_cap = 0x100;
         |         ~~~~  ^
>> drivers/pci/pci_kunit_test.c:950:8: error: no member named 'pasid_cap' in 'struct pci_dev'
     950 |         pdev->pasid_cap = 0;
         |         ~~~~  ^
   2 errors generated.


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

