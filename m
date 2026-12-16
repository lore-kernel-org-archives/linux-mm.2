Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9167F606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 02:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=It1J4CRa
Received: by kanga.kvack.org (Postfix)
	id 80D3B6B05B2; Tue, 15 Dec 2026 21:01:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7BE466B05B3; Tue, 15 Dec 2026 21:01:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6D4586B05B4; Tue, 15 Dec 2026 21:01:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AD4F76B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:01:45 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 374E0A819A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 02:01:45 +0000 (UTC)
X-FDA: 85548194970.05.EDDE7D7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	by imf07.hostedemail.com (Postfix) with ESMTP id 07BEB4000E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 02:01:41 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=It1J4CRa;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf07.hostedemail.com: domain of lkp@intel.com designates 192.198.163.6 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797386503;
	b=urdr2CD0p9igDPh+qkOeyjKSPwYwc3PgG3w92jFFUimnwbG1yF8FUl2pCYhAi4U1Zv4QQG
	/2ZfdETy9ZB32h6lVuRcQSRxR2tjeBzSkKvpJ0mx91v7Wr6jdRp4CAjxZO/pl/AFM+vW5w
	zzply409Ef017MM8rPZK+TDuw8s0eh0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797386503;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tAdvfMT+wxa+YRa5iLgsgNLZ1vAf9mY47mm2ILGgDgI=;
	b=eF1VXFG7gA95jyTfYHJLrE0+W0vpMEht9J4h3o1/CLlzAw1vGTQCDt1nIWetUSvtg2psSL
	z+KYaed6EEht0Wdw7poQIhsVaska7vRPqrzpUiJRL0DZecqyEEeWuwHM9QrzDyJa5rc8V8
	suziROpX7K8I82ygSqsXsw9KhZA/K7Y=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=It1J4CRa;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf07.hostedemail.com: domain of lkp@intel.com designates 192.198.163.6 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797386503; x=1828922503;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=uDq4pHpjiH1zUGFNp/FBW+FD2v4vp3dUrFobE7ZQirc=;
  b=It1J4CRav/RNAzHhGedRlKF0Bjgf0n7//iXkmU2vR/y8uRjVfVQZa2KJ
   Cn56/DB9U/RuLECKNQm4r8GjSV1QLBJGJggkzgdgA29nk3rT/zrnQ21Jm
   3CTM8iO441e5dULNUDttZYKXk89BukQ3lc5FCHEFvZd+zU+V1Ku01cRqk
   G7/KXl/3JvSCAfuS1x8DNctp/0L8MNvsJD3t6VLzVOahB22zBfQX7YrMt
   iywQbFxhJ0i5hwujX1hefxziIbULkNdsU2iKGa/BMXJE1WH//WZnUFvE2
   27hE4nI4e/9bOSfKGDf4IcZMILGcx0gnXjGhBenVX/yzo5fFUb174CNxv
   w==;
X-CSE-ConnectionGUID: eVbNlimzQS2apQlPGayy5g==
X-CSE-MsgGUID: IImIiE5DT3GRP570UUegSA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="147229"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="147229"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 18:01:41 -0800
X-CSE-ConnectionGUID: A5UnpKYYTVei4P8w15RhtQ==
X-CSE-MsgGUID: Jz55zOqLQ5WxnxDf+k2aUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17435971"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 18:01:35 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdeKg-00000000KCh-2GMw;
	Wed, 16 Dec 2026 02:01:30 +0000
Date: Wed, 16 Dec 2026 10:01:05 +0800
From: kernel test robot <lkp@intel.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, linux-kernel@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, Andrea Arcangeli <aarcange@redhat.com>,
	Dave Hansen <dave.hansen@intel.com>,
	David Hildenbrand <david@redhat.com>,
	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
	Luiz Capitulino <lcapitulino@redhat.com>,
	Matthew Wilcox <willy@infradead.org>,
	Michal Hocko <mhocko@kernel.org>,
	Nitesh Narayan Lal <nitesh@redhat.com>,
	Oscar Salvador <osalvador@suse.de>,
	Pankaj Gupta <pagupta@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@suse.cz>,
	Yang Zhang <yang.zhang.wz@gmail.com>, wei qi <weiqi4@huawei.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>,
	Alexander Duyck <alexander.h.duyck@linux.intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Linux Memory Management List <linux-mm@kvack.org>,
	Mel Gorman <mgorman@suse.de>, linux-pm@vger.kernel.org
Subject: Re: [PATCH v2] hibernation: clear PG_reported before saving image
Message-ID: <20261216094402.JcVqKmuT-lkp@intel.com>
References: <e3cf069554b2e274599c8f89016e81ad4228b7af.1797253228.git.mst@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e3cf069554b2e274599c8f89016e81ad4228b7af.1797253228.git.mst@redhat.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: bdarnpncyu3jt669ba9wixmf598g1kfo
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 07BEB4000E
X-HE-Tag: 1797386501-447506
X-HE-Meta: U2FsdGVkX18Ng7A5cl9B9p5qkfNOX80spE6LaMTaB8xAmd2Gpg4McFpGWhOqwjUNysEauPM8xnFcMdJAc16QlG8a41yEe/1jP63ZZ+Bsr6cbIIhTdBNW3ndpAnZ0ePsjvOzZK3WVyL+ym1o+hf3VqpHxdB+dTEF7dop/Bwit5+K6JONpTAJ98A0T8MZGiNFcjhipQ7ukmimPSnCQUesJvE/LGWcri5vlndf9wjMCL3W57mA0a2zNA0KUAageio4loCE43ms3pX5Z4jucb2N1+wN/Y7P8xnZGkA5i526RuHqH5nvbS3+L/rCgaqSg7HNe62/58NSDv9w06w95A++hWMRCHq8idSRoD/SaEan/lvREk7NgaW0NPmXnj7b9PaSLj4Zz4nxmJnctgg29zZ13TJAHSyyV/hKvvaB6pmO/dNXfZr+YU5KWRiNDPKSVX0Xfm6WFYi1H0mkosWNLBcnE5+YYcYGT/LjSCXv9rB3sCdoor2pHFVlEjsQ1wfv1qictQshxvCDVplxGi3rE3AXLrBD6NKDI4zv8rSeYllr7OqNITq5/kBEX18NF0AWLMurpHB/E/dq6+rgFgRpz4QKPbvgcvfi4PwRd8hTLrUvZSOkPK8CqtX4BpvR0yBtWFYIdCN8d+Hv61wRSASMyd6OP0JLfCfWaWTUbDe6ogfytf5nhLhJx8+toIb2YK2+QPs9ccNCUmaPAAEdg10+S3CkRQIu2HifHmBTSJFxy7ycTvEXxFV/9XvYkl01R/m0eZZ6QWk89wWLQPuzZBF3QGeOj8ORwWolznxR46UlPhKIK0m39d285yIpJM0N9fIdOWzBbLRL7hUwoTi2HfcsTz3jbVBiVkyCLQX/n0FoUdCqvcbL5YE8rcTiab8/WLUAsv9ktxSmaIAXJ5F2jiysQIS6vSUZoUVlqlDVbsxqRIkjbfnWMoIV1+otXYgsmHyZkIjAJxh469lV2Y2nmsDFIdeN
 x13BgrHJ
 v1GRaXdZri90WoyM2nmZD2NaZyusC1FkjJBUPYBCyxJbGgh4Rrk+zk/0W6TNqI8rWE1JV5LVikNObyACbvKoh//vCaYYzAIEtENkdxXHsxVhGjv6Kl5SMPjbRQXasocVj+dFCdfAvCsvqmasIPtOnnmCs9bluB8C9GKNrqfiLEk0l35fkx8ff/C0OQ6jSyShjlbnw2QqlWgNh9ioZ5jVfkpj2YhV2vUnPGF/sMuw4LvxTDvLH1F8vnee5dBKcUrPWxEydS1Rv1HN5YfAvJY1OINKofyxNrkSUMc+16AKdmQPAGjuRd2k/S8z86b1FJqrIY/8HoK1/MWhHxmL5ZO8qzgewpevNIC0LzpJjDuPNnFBN9AsRceUBCcuAjgQYBKoCuHdzURB8Hw66NCwgtAkCCd2ywhbIec/kKLNtFkcNo7fWVipLeLJmAiOfR42O0DmkNyvieaZLpQnDifaPg8aJh3fFsyViErFbzQC1MGOGlsSFGlp3lhVszBK2xD/pb5QWyKDz9ff2v17cfrJzHWSX33QylWklT5ai2aAAqXqXls43wVp/evmn7JH9G7hj4/E1pcPkDYatsPuME402jiOFBk63qiM89u5xII3jU7Vjqy959QLvc0VcCyPYB8nsYb+g+j4mmBiUfChMrnqyS14GcyLgajn3UjUD70n4gETE7BKJZHzSV90u+xYNlCrflCM+P/jU0oecG0LgbioJuc+Vie9NCA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michael,

kernel test robot noticed the following build errors:

[auto build test ERROR on linus/master]
[also build test ERROR on v7.4-rc7 next-20261214]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Michael-S-Tsirkin/hibernation-clear-PG_reported-before-saving-image/20261214-080404
base:   linus/master
patch link:    https://lore.kernel.org/r/e3cf069554b2e274599c8f89016e81ad4228b7af.1797253228.git.mst%40redhat.com
patch subject: [PATCH v2] hibernation: clear PG_reported before saving image
config: x86_64-rhel-9.4-ltp (https://download.01.org/0day-ci/archive/20261216/20261216094402.JcVqKmuT-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216094402.JcVqKmuT-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216094402.JcVqKmuT-lkp@intel.com/

All errors (new ones prefixed by >>):

   kernel/power/snapshot.c: In function 'mark_free_pages':
>> kernel/power/snapshot.c:1280:25: error: implicit declaration of function 'ClearPageReported'; did you mean 'ClearPageReserved'? [-Wimplicit-function-declaration]
    1280 |                         ClearPageReported(page);
         |                         ^~~~~~~~~~~~~~~~~
         |                         ClearPageReserved


vim +1280 kernel/power/snapshot.c

  1243	
  1244	static void mark_free_pages(struct zone *zone)
  1245	{
  1246		unsigned long pfn, max_zone_pfn, page_count = WD_PAGE_COUNT;
  1247		struct list_head *free_list;
  1248		unsigned long flags;
  1249		unsigned int order;
  1250		struct page *page;
  1251	
  1252		if (zone_is_empty(zone))
  1253			return;
  1254	
  1255		spin_lock_irqsave(&zone->lock, flags);
  1256	
  1257		max_zone_pfn = zone_end_pfn(zone);
  1258		for_each_valid_pfn(pfn, zone->zone_start_pfn, max_zone_pfn) {
  1259			page = pfn_to_page(pfn);
  1260	
  1261			if (!--page_count) {
  1262				touch_nmi_watchdog();
  1263				page_count = WD_PAGE_COUNT;
  1264			}
  1265	
  1266			if (page_zone(page) != zone)
  1267				continue;
  1268	
  1269			if (!swsusp_page_is_forbidden(page))
  1270				swsusp_unset_page_free(page);
  1271		}
  1272	
  1273		for_each_free_list(free_list, zone, order) {
  1274			list_for_each_entry(page, free_list, buddy_list) {
  1275				unsigned long i;
  1276	
  1277				/*
  1278				 * Free page contents are not preserved across hibernation.
  1279				 */
> 1280				ClearPageReported(page);
  1281	
  1282				pfn = page_to_pfn(page);
  1283				for (i = 0; i < (1UL << order); i++) {
  1284					if (!--page_count) {
  1285						touch_nmi_watchdog();
  1286						page_count = WD_PAGE_COUNT;
  1287					}
  1288					swsusp_set_page_free(pfn_to_page(pfn + i));
  1289				}
  1290			}
  1291		}
  1292		spin_unlock_irqrestore(&zone->lock, flags);
  1293	}
  1294	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

