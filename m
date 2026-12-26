Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48F1C606A321
	for <linux-mm@archiver.kernel.org>; Sat, 26 Dec 2026 16:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Krua8ofb
Received: by kanga.kvack.org (Postfix)
	id 259326B00EF; Sat, 26 Dec 2026 11:43:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 209E76B05B0; Sat, 26 Dec 2026 11:43:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0FA016B05B2; Sat, 26 Dec 2026 11:43:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8D9C16B00EF
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 11:43:37 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1073B1C3807
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 16:43:37 +0000 (UTC)
X-FDA: 85586705274.12.074F172
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	by imf01.hostedemail.com (Postfix) with ESMTP id 1EE1940012
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 16:43:33 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Krua8ofb;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf01.hostedemail.com: domain of lkp@intel.com designates 198.175.65.21 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798303415;
	b=Q6dxNBEyS3r6WIxsFpBLb1ZMfe+Xah/UNVCCyXpdNwJLhcQcb3VSLfCgGR0fEhvPNcdw/v
	0Oh0YUXKH5Mq0WxKa/3MDLOtMDLkEHjFfJ2Yt3uEK83Zzc6VOxqDwpKs7m2+zmp8bbbxwV
	PoLpG/tIB2coUN/dIsSINEtY8dSbldA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798303415;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7SmcdwQHmTSd3HbxukBXS4tb77d4pHxSYg/Et2FgToE=;
	b=O8YHkGNSrd1BdeemWpy8U0RMPUtM7r7TyneFKBEdcv5bv5oT3fwlaT/bJ70pGuF1rXmHf2
	ttPy6Uq0YITl0qzXozB/yfZ98leZCZGFBMdiEYzB/vLZitHvviuv4eeUYaGnQBguv5z3X7
	dbzqjBisy960sdT5/TNYK2p5yg5kvqg=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Krua8ofb;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf01.hostedemail.com: domain of lkp@intel.com designates 198.175.65.21 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798303415; x=1829839415;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=7SmcdwQHmTSd3HbxukBXS4tb77d4pHxSYg/Et2FgToE=;
  b=Krua8ofbINid399oOdwJVyL/6j9/sYahQj4+gw7XaEJqMXqptOjB8v7r
   U4zPkwqgA74O2YS9nmdaVlkrS+aD3wDhBxNrx96fFKwRC10vGGHuA5bEa
   1vozIKp0D06RnS/fYkmhriaBlHTImIt8HsmbgDa66cbucYFDP87VKkPHM
   WhIuPr2Gi44zWw1pDrFzm2dOK4HHGU56EuLBmeJGRP04vJqwyx8CbLfl7
   ed92u4qJvPzMIrFtoCs215R2am01lOwJdaszGGTuKf9twF/pGUjaf4x7G
   DI0FQZnaCzcNEev7NpLikM3ZzAp2+3uZSpT7KqDVaAH9zhwZchXX89uJW
   Q==;
X-CSE-ConnectionGUID: bukYsUqfSD+zs/4eAccCJQ==
X-CSE-MsgGUID: zbH2n8eRTd+mZXW8+yW2Jg==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="7450721"
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="7450721"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 08:43:33 -0800
X-CSE-ConnectionGUID: NgUNWc0GSyK/WAvddYMpwA==
X-CSE-MsgGUID: hKForjElQfy4/6IophmH0A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="19987522"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 26 Dec 2026 08:43:26 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhUrb-0000000030x-1lYK;
	Sat, 26 Dec 2026 16:43:23 +0000
Date: Sat, 26 Dec 2026 17:42:59 +0100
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
Subject: Re: [PATCH v3 9/9] PCI: KUnit: Test IOMMU-aware slot and bus resets
Message-ID: <20261226173733.K9FjSZby-lkp@intel.com>
References: <20261223074336.1022834-10-jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223074336.1022834-10-jiangtianfeng@linux.alibaba.com>
X-Stat-Signature: 84pa1p7mpcno9wafporqtnwxyexdw8so
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1EE1940012
X-HE-Tag: 1798303413-173202
X-HE-Meta: U2FsdGVkX1+MzuXudcqDdDpPCCeWbOtSKM7DYbYp+XPMwyTKpyWZ7ofkQcIUSvhkAGw5+2lgIoMaHe/fC/dPPKvzZ/T1/1A0EVpVl9QmGksJuDQ61VqTBogfUyNKDndgbYXJvcWwaLhWWkHG/fwrdmufQQ/yOfQGDKtppovlykp6VGTbXXRWJFdJ6tdrTlJTJXI7K6xHwYmBQ7Gv0t54WHjTqO+r9gVyYLxz80L5aD3lgkxD1lG4hpIXtsxT0IYNS8es+GYq7wjkOqV7SUeeX2cPODvu3FUpBxFdExL3O0/0LifF7g3rtz4qB+H7SRCShVJ14++iSLmr0xcx2X7dYx+w300hcBZYsLIY/Lllm/tLjHdbjA0bI2T+su+5/UFuTzUY0Z6VnMp7LN4i2llLVBYLFY8pSaRJxV0RS0fMiC2kPZxGM/oz28Pb6IqXfCZsp7QryOvnm0YnAqsWMOhlFyRzAyXhzDJ/1+sPr2T/tkB87m8PNVisIU70JJUIRTjVq0u2RJR7JdleewcLZje8aFVRLGvuZWK8HQALslPGVt7HoMzXPQ+kyLoAY9BHsi8tBjvMxRsRzlqQa9U86VUFBIH35c/2pB/Zgr+KF6a5lmKRmdSD/I//9b9p/PXF/TIppQisOjbk/BoYq1xoL1bKj2kWC0JT/7v74YnpQ9wHZUlCXzl9670jBENQtsikkX9rzzYHcNHPgYBF7RgZz+p9MKIbYeY9boR5ktp4+0C+YSJBocCursyHO5z9WHFamvjDyJ572QujixzdJqPe2FRlgOs760XWbRH6d+eCixfEexGl4VNi1vVD1UOrlq6gvNfFn8vJMXRctvYe8F7tDvG0VF0pnKUUPPtdEQ6UPdPsxcDpnP/MpEW3RqYwJN3puFrMHrMOPEH5rz/6OiZShrGgobZyIvvIzkwH/6D03AjhYcTf30boBLaQouZINby+e9ksGQH63x46y7NHyMNP6g9
 5LeQXVTm
 8R1Dz41iXbYkPEIoeHVnFbdcTAzW8QXctEUH3Mwz3B8jKkIO9Iufi9vY0phZkhiF2rynKimvccfOQ/hSMCDeAd7dLkZ+VIgnvjxdbNnsc6Zupzz2LHX+NisQA2G/zLSPXoX3UU6DB0pvsmlYaLObk8WKw21YaNjPZ5BoZwb58zCjFUCaS1Yo3pqHvP8dwJWNsGFOZsW1msOGq0kzGIipAloVKofnFpB3jnNLG9h1BwxbO8/YGiYf+PDoeD3BqPpJYu5dbyW+zylPsFVvUUb+r9bXZWDjUKuxfFv761aUkFo7hdl7xTTUZkR3joz/G9oCO/PLu/zCcYXg4aCIoggTj2kRea+7A9Yh2zQMsTShNgqosUAcYiXH+tYwjidD2PPkWAP2eWXCEctkWvWiDi/JRMfc1gHzrYX1cUttS4VNJmEQ9eYbrzjx+At5BnrBO44628xq5DX4NZKC8lTLE/ralIlRZgbw8+74qPy0DJF2hCxUasm8rwh9uQFfxe0LtvjK8QzyA0fCMQvJNeeRLIJ6b0JsRbkgeeAVIg8ZmS95SBSoksS8Liu65WI6zWkn6gtcx3DrG0vMIDEfnYe1cp2H/DkHiUyPKTZBSW4y5uWLuvq+ttVX71YrG983nb/8g/Kttg3vjKkxHexRmxw8=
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
config: parisc-randconfig-r2109-20261226 (https://download.01.org/0day-ci/archive/20261226/20261226173733.K9FjSZby-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261226/20261226173733.K9FjSZby-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261226173733.K9FjSZby-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/linux/cleanup.h:5,
                    from include/linux/acpi.h:11,
                    from drivers/pci/pci.c:11:
   drivers/pci/pci_kunit_test.c: In function 'reset_test_reentrant_lock':
>> drivers/pci/pci_kunit_test.c:415:70: error: 'LOCK_STATE_HELD' undeclared (first use in this function); did you mean 'CT_STATE_END'?
     KUNIT_EXPECT_TRUE(test, lockdep_is_held(&pci_rescan_remove_lock) == LOCK_STATE_HELD);
                                                                         ^~~~~~~~~~~~~~~
   include/linux/compiler.h:57:52: note: in definition of macro '__trace_if_var'
    #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
                                                       ^~~~
   include/kunit/test.h:787:2: note: in expansion of macro 'if'
     if (likely(!!(condition_) == !!expected_true_))          \
     ^~
   include/linux/compiler.h:44:22: note: in expansion of macro '__branch_check__'
    #  define likely(x) (__branch_check__(x, 1, __builtin_constant_p(x)))
                         ^~~~~~~~~~~~~~~~
   include/kunit/test.h:787:6: note: in expansion of macro 'likely'
     if (likely(!!(condition_) == !!expected_true_))          \
         ^~~~~~
   include/kunit/test.h:801:2: note: in expansion of macro 'KUNIT_UNARY_ASSERTION'
     KUNIT_UNARY_ASSERTION(test,            \
     ^~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:997:2: note: in expansion of macro 'KUNIT_TRUE_MSG_ASSERTION'
     KUNIT_TRUE_MSG_ASSERTION(test,            \
     ^~~~~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:994:2: note: in expansion of macro 'KUNIT_EXPECT_TRUE_MSG'
     KUNIT_EXPECT_TRUE_MSG(test, condition, NULL)
     ^~~~~~~~~~~~~~~~~~~~~
   drivers/pci/pci_kunit_test.c:415:2: note: in expansion of macro 'KUNIT_EXPECT_TRUE'
     KUNIT_EXPECT_TRUE(test, lockdep_is_held(&pci_rescan_remove_lock) == LOCK_STATE_HELD);
     ^~~~~~~~~~~~~~~~~
   drivers/pci/pci_kunit_test.c:415:70: note: each undeclared identifier is reported only once for each function it appears in
     KUNIT_EXPECT_TRUE(test, lockdep_is_held(&pci_rescan_remove_lock) == LOCK_STATE_HELD);
                                                                         ^~~~~~~~~~~~~~~
   include/linux/compiler.h:57:52: note: in definition of macro '__trace_if_var'
    #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
                                                       ^~~~
   include/kunit/test.h:787:2: note: in expansion of macro 'if'
     if (likely(!!(condition_) == !!expected_true_))          \
     ^~
   include/linux/compiler.h:44:22: note: in expansion of macro '__branch_check__'
    #  define likely(x) (__branch_check__(x, 1, __builtin_constant_p(x)))
                         ^~~~~~~~~~~~~~~~
   include/kunit/test.h:787:6: note: in expansion of macro 'likely'
     if (likely(!!(condition_) == !!expected_true_))          \
         ^~~~~~
   include/kunit/test.h:801:2: note: in expansion of macro 'KUNIT_UNARY_ASSERTION'
     KUNIT_UNARY_ASSERTION(test,            \
     ^~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:997:2: note: in expansion of macro 'KUNIT_TRUE_MSG_ASSERTION'
     KUNIT_TRUE_MSG_ASSERTION(test,            \
     ^~~~~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:994:2: note: in expansion of macro 'KUNIT_EXPECT_TRUE_MSG'
     KUNIT_EXPECT_TRUE_MSG(test, condition, NULL)
     ^~~~~~~~~~~~~~~~~~~~~
   drivers/pci/pci_kunit_test.c:415:2: note: in expansion of macro 'KUNIT_EXPECT_TRUE'
     KUNIT_EXPECT_TRUE(test, lockdep_is_held(&pci_rescan_remove_lock) == LOCK_STATE_HELD);
     ^~~~~~~~~~~~~~~~~
   drivers/pci/pci_kunit_test.c: In function 'reset_test_public_slot_prepare_failure':
   drivers/pci/pci_kunit_test.c:443:60: error: 'LOCK_STATE_HELD' undeclared (first use in this function); did you mean 'CT_STATE_END'?
     KUNIT_EXPECT_FALSE(test, lockdep_is_held(&pci_bus_sem) == LOCK_STATE_HELD);
                                                               ^~~~~~~~~~~~~~~
   include/linux/compiler.h:57:52: note: in definition of macro '__trace_if_var'
    #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
                                                       ^~~~
   include/kunit/test.h:787:2: note: in expansion of macro 'if'
     if (likely(!!(condition_) == !!expected_true_))          \
     ^~
   include/linux/compiler.h:44:22: note: in expansion of macro '__branch_check__'
    #  define likely(x) (__branch_check__(x, 1, __builtin_constant_p(x)))
                         ^~~~~~~~~~~~~~~~
   include/kunit/test.h:787:6: note: in expansion of macro 'likely'
     if (likely(!!(condition_) == !!expected_true_))          \
         ^~~~~~
   include/kunit/test.h:809:2: note: in expansion of macro 'KUNIT_UNARY_ASSERTION'
     KUNIT_UNARY_ASSERTION(test,            \
     ^~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:1016:2: note: in expansion of macro 'KUNIT_FALSE_MSG_ASSERTION'
     KUNIT_FALSE_MSG_ASSERTION(test,            \
     ^~~~~~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:1013:2: note: in expansion of macro 'KUNIT_EXPECT_FALSE_MSG'
     KUNIT_EXPECT_FALSE_MSG(test, condition, NULL)
     ^~~~~~~~~~~~~~~~~~~~~~
   drivers/pci/pci_kunit_test.c:443:2: note: in expansion of macro 'KUNIT_EXPECT_FALSE'
     KUNIT_EXPECT_FALSE(test, lockdep_is_held(&pci_bus_sem) == LOCK_STATE_HELD);
     ^~~~~~~~~~~~~~~~~~
   drivers/pci/pci_kunit_test.c: In function 'reset_test_public_bus_entry':
   drivers/pci/pci_kunit_test.c:497:60: error: 'LOCK_STATE_HELD' undeclared (first use in this function); did you mean 'CT_STATE_END'?
     KUNIT_EXPECT_FALSE(test, lockdep_is_held(&pci_bus_sem) == LOCK_STATE_HELD);
                                                               ^~~~~~~~~~~~~~~
   include/linux/compiler.h:57:52: note: in definition of macro '__trace_if_var'
    #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
                                                       ^~~~
   include/kunit/test.h:787:2: note: in expansion of macro 'if'
     if (likely(!!(condition_) == !!expected_true_))          \
     ^~
   include/linux/compiler.h:44:22: note: in expansion of macro '__branch_check__'
    #  define likely(x) (__branch_check__(x, 1, __builtin_constant_p(x)))
                         ^~~~~~~~~~~~~~~~
   include/kunit/test.h:787:6: note: in expansion of macro 'likely'
     if (likely(!!(condition_) == !!expected_true_))          \
         ^~~~~~
   include/kunit/test.h:809:2: note: in expansion of macro 'KUNIT_UNARY_ASSERTION'
     KUNIT_UNARY_ASSERTION(test,            \
     ^~~~~~~~~~~~~~~~~~~~~


vim +415 drivers/pci/pci_kunit_test.c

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

