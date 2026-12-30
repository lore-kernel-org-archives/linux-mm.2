Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7A151606A683
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 21:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lqqwgogr
Received: by kanga.kvack.org (Postfix)
	id 949256B05B2; Wed, 30 Dec 2026 16:24:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8FA256B05B3; Wed, 30 Dec 2026 16:24:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8104D6B05B4; Wed, 30 Dec 2026 16:24:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 57F936B05B2
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 16:24:37 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8D544A01C4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 21:24:36 +0000 (UTC)
X-FDA: 85601928552.06.776C00D
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	by imf19.hostedemail.com (Postfix) with ESMTP id A6DBD1A000E
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 21:24:33 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Lqqwgogr;
	spf=pass (imf19.hostedemail.com: domain of lkp@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798665874;
	b=RZi0QmHwCZzngAA49TPQrv6q735EJNHRFsq+n9nspJJBAbXdbs/jVc390fi2k/toU+krJm
	vMcmx8ZNsX3Vw6DuxlYbJaCj6D7gMzKDQ1Fbsnid83PGFCX/28tQAF35GBe2PRiGOx6HJn
	ZCc5GYUNOPDcWZkMpZ9EfvvcQ9aOVUU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798665874;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tvOnAZdu02n4N40jT7vwgtpraPgGuB64Wpqu+TBqs2M=;
	b=w/AnSzXsh6kw3MGXsFM0BtmAgboH6UoU0IqtU0UVFpYWFrWx1PcZklTDUKLCRxZL8vkt30
	FnSrRX6sqGGi+DYejCAHuNQEUwk2fE5LqeHwkYTp7ebYcJzRMd3A0dQasVUuos2qApEXmR
	AY4+4sQWg8jH2EhCRKpdWFy3VPYGbXw=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Lqqwgogr;
	spf=pass (imf19.hostedemail.com: domain of lkp@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798665874; x=1830201874;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=tvOnAZdu02n4N40jT7vwgtpraPgGuB64Wpqu+TBqs2M=;
  b=Lqqwgogr8UdXbnqgZyIK/oTM1aUwcVBc/wrh7YZDnJjkSsWxmPCvIDcl
   c2VR82f2/0IoDb64i3GVzVDARXZXgfrlUx9W/3cm6y13maKbQAJhlA/vF
   R+aGtq5LOH8xYfEyjnat7Xny1fvDMeo4qDbHvGKwiDHaHYiIazTarJlYe
   jn3Y4HvzB4k+3yYKsASvNw1UMy2Y8Dr3g5MO2TUOj0BdJ6y68igYupji+
   L0BUnJYdALMMuRN3W09gYnwPDx8H0hzHmheESGPJ0CP48SYhbatwHx1v3
   k2vEXrszwjHG68ROZswbz4OpA4sWwc7AN/dfz9719Ayzb8lrK6zxkOu1k
   A==;
X-CSE-ConnectionGUID: 9kSe09K3QHGxtseB2qdAhQ==
X-CSE-MsgGUID: vta7wWyqSXGBIHcWmeZBFg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7613435"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7613435"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 13:24:33 -0800
X-CSE-ConnectionGUID: SAs2KZxXSVSZn6c1Uz3fcg==
X-CSE-MsgGUID: qDk6rG4HTeq7pQdwCNDlEg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="22728762"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 30 Dec 2026 13:24:31 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj19o-0000000003T-1WO3;
	Wed, 30 Dec 2026 21:24:28 +0000
Date: Wed, 30 Dec 2026 22:23:53 +0100
From: kernel test robot <lkp@intel.com>
To: Hui Zhu <hui.zhu@linux.dev>, David Hildenbrand <david@kernel.org>,
	Xu Xin <xu.xin@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Stefan Roesch <shr@devkernel.io>
Cc: oe-kbuild-all@lists.linux.dev,
	Linux Memory Management List <linux-mm@kvack.org>,
	Hui Zhu <zhuhui@kylinos.cn>
Subject: Re: [PATCH] mm/ksm: use u64 for CPU time accounting in
 scan_time_advisor()
Message-ID: <20261230222203.vHAaFQOE-lkp@intel.com>
References: <20261230085430.101682-1-hui.zhu@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230085430.101682-1-hui.zhu@linux.dev>
X-Rspam-User:
X-Rspamd-Queue-Id: A6DBD1A000E
X-Rspamd-Server: rspam03
X-Stat-Signature: enptse5p3ajoyhh79mxrxip3kxhs55i1
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798665873-980469
X-HE-Meta: U2FsdGVkX1+aVYIFnVRp6C+Lj1lBFfILSIL+o1Y8pgaUWCf8/b50EFXhfzLHJZNXwH6uuz9bum032QEe3Ycq+DJWNuYRmxVzt4uwAY9UK0FxSGgiQSbZXEKUjK4OV+4FGk2qyWkgqdXFI3VfG021xO5tooSU0kyglbTPIjk3zzBH1Wruqbieeg3Z7oTEvTS/qwBdrumqI+RGaxWzv4cGHk+8v+SoY6bDxvzdkkgyQfpe7lnHn0XIckH5OF2Y/rfTEw7keloJXD31Wie2Ig0Pp9JfKhHR53ypXuUETcqQXQ0tyWe0GJMZU9bqtRT6stiFH/H13W2QcPlhNrG5xaP+GY3lhjSdJmXq8PGVw1xYkwCV9vLPLltOWrRN+NQNt+pSEZrB4b71ieD5gynhz/2AwMDvYLrGvmWLjla6mr6cRAE4YCKeg4exZszlcKSrgkJDCNjdYB5KPic32vpisvuIr0B15LaHC3VtWJisZosHKfytPIZw+od1y1ixT9Gmp0THkbLHB8dIk1YilN0gIASnEt3Cc2AFS8VKl9+GDZ2f5nSVPm0AobhRC1YtB30r2BYgEVvYjYmTet+IRuFzNOkjcc/z6a/xmI/mmgTfFLqn8wXG2627lNanYoxv9Nw9nb/giwAzr7FoaxrJy3eZnXhOFUqNU4FAufWJ62j+FiLHqoxUJnqGmwP6BiwOjQR/j4M1qH7XPavaOI6vzmH5GC/z4yLWEVQKgl+7QIv2FQWG1b85CM5fumi7qhWHvqWusDPYXOTlY9m80Bol19xv3GEB++Iz7gQQwTruAhgeMtTj2bYXhCeWIhkv1txxPx8+m5w4OD85GkVRL51wKG8ayzdOaJflFgdvUhg1NrQxjWApqI9O9PplyNyLWws0d16+jIUIu71+Ql2SnUJ3F19u2PWBJl3PXGziItaVm/Pm2g4zBKTqQWIW8geDaUfjBXnDimPt4QRbgVVyxxO2S98VOoN
 DZi3T9u7
 NCiCVrPB/rGfIO8tmteE/IYmB7mA3/jH8SXYdHTLPZCyDdxQ1P++CyrbpxavmhmDyR5qbzs7dzZv6WLotLJCNcQZaegcbbQAtgwE8cO4yHpX5tkYM9r349DIi/XyqzG90N2E6pgh4SH+bOfC27N8FiYndcaRACPUSMPY9xQo8fcyMwd6WAeAVNaBhoGhGmoajZfKefnV9V35cxsdxG/1PU6Ul61kNo42Gu05zA/t/Y3ibQpm8Un8DiJy9kLTrGvUvHdTDDMF+/Env31Qa9hU4XBpgYM2rA3gF1puoF+AtsDsEuUMFfhEYU5KkEgPQ26mmmVyFh6vwPAGy5nVqWRPZsEhEbwMH5kfGa1nM5zi1TZfvHRgCTEJUKxnAf/TUFkdb5xYLtz4oLF8r9v7idGOVnMFmumq0qutJlgweSGWZsE5XwsirGLVrzlg4cyhWzXRTvjF+eD53/gElqPrFHSgMQyaNqZV/mk8tAd5MyDAfNNGhfQ2cf6mbUqTh7jMoSUroOKt1WgkfOH3QFpIiY2dB5/EhF0jVoC5lEuO9K4HHSGzBbFas/ntVjI2R5Cf4a6RU2nEBpX6WSWaIDRWRr3Ef2mf1yg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hui,

kernel test robot noticed the following build errors:

[auto build test ERROR on akpm-mm/mm-everything]

url:    https://github.com/intel-lab-lkp/linux/commits/Hui-Zhu/mm-ksm-use-u64-for-CPU-time-accounting-in-scan_time_advisor/20261230-165430
base:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-everything
patch link:    https://lore.kernel.org/r/20261230085430.101682-1-hui.zhu%40linux.dev
patch subject: [PATCH] mm/ksm: use u64 for CPU time accounting in scan_time_advisor()
config: openrisc-randconfig-2200-20261230 (https://download.01.org/0day-ci/archive/20261230/20261230222203.vHAaFQOE-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 15.3.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261230/20261230222203.vHAaFQOE-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230222203.vHAaFQOE-lkp@intel.com/

All errors (new ones prefixed by >>):

   or1k-linux-ld: mm/ksm.o: in function `scan_time_advisor':
>> ksm.c:(.text+0x131c): undefined reference to `__udivdi3'
>> ksm.c:(.text+0x131c): relocation truncated to fit: R_OR1K_INSN_REL_26 against undefined symbol `__udivdi3'
>> or1k-linux-ld: ksm.c:(.text+0x13ac): undefined reference to `__udivdi3'
>> ksm.c:(.text+0x13ac): relocation truncated to fit: R_OR1K_INSN_REL_26 against undefined symbol `__udivdi3'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

