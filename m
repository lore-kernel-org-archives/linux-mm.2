Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D17CD606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 10:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QByaYxKs
Received: by kanga.kvack.org (Postfix)
	id DC6E76B05B0; Wed,  9 Dec 2026 05:43:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D77C06B05B1; Wed,  9 Dec 2026 05:43:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C8D726B05B2; Wed,  9 Dec 2026 05:43:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A29226B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:43:54 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 221A740367
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:43:54 +0000 (UTC)
X-FDA: 85524109188.21.7C61688
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	by imf25.hostedemail.com (Postfix) with ESMTP id A0548A000A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:43:51 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=QByaYxKs;
	spf=pass (imf25.hostedemail.com: domain of lkp@intel.com designates 192.198.163.9 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796813032;
	b=kMXHOJ/EWRbRO+YsTylr0PRfOzPhowpY0kMY+2MP36HSKRJ8YqpCckEjT36dmC643f2MH+
	+t2aZwpSiXNen4Y11QoiaaJNzI5+m2lZmbOgrfo+42aPiKMUT0fid1h+gREf9WOsHro7aq
	4rnwEeYRjjt9JaxXZ+K9/1COQlLrEyA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796813032;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=OrKx5JmOimU19hAEXTVx9xeDWIEr+PAKWvxR7ujQVmI=;
	b=x5dCXYYri4zIj36LUP01N508nvGdhhgvyIYUyz+6iAlRlwEplr23CNZ3tXyRLJ0+2jMTEY
	hfFJ5lr8s38I8xVEZ+/YDoHOqM1Rb+xqSVN2yT0SvGl0rUb+e+0YOwp1cVKaXCc+DN87uN
	ke5bZq+pw3bKdzDhRuwBndISxKn/AD4=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=QByaYxKs;
	spf=pass (imf25.hostedemail.com: domain of lkp@intel.com designates 192.198.163.9 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796813032; x=1828349032;
  h=date:from:to:cc:subject:message-id;
  bh=OrKx5JmOimU19hAEXTVx9xeDWIEr+PAKWvxR7ujQVmI=;
  b=QByaYxKsEos8JElY95+TfJ+CJrCbIxiZEgSmTTMxgJqJvFQZUogx5/5y
   /uU28kZp9jMfC4b26NiIsKhDEGyTN/SUVcuAHYtUp4+mRuGtPTZ1clwZD
   ryJlWXMtQ4etW3+OEpns2CYPDPdR1Y5T01vGwoDSoFuUPtnbAye/+La2x
   3G6tWGn4DMQyO15xfVzVx8siFFLBE35hlJJVGKwj3YHf7ljzvBdVIFL+d
   bNRoRvjhmnwfqT6xzrZMA65xnruv9SJ5eHb+cWMdGK92NtuZHcVptH3E1
   yw0RtCS7mZ2baiLnX9gRxDeQGvVTu9NUUPAbtzsZ8Gt+4pCIdBBzjUZb9
   g==;
X-CSE-ConnectionGUID: VkS8ExVDTNyFpF28U8kvKg==
X-CSE-MsgGUID: FYwPkItlSBaur2drkjpZDA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5645835"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5645835"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 02:43:50 -0800
X-CSE-ConnectionGUID: Cj2QxnV6RFyzu2rnpj0Yaw==
X-CSE-MsgGUID: JgoGdeL9R2afnxxKu5rVhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="16977009"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 09 Dec 2026 02:43:48 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbF9G-000000001FD-1BsI;
	Wed, 09 Dec 2026 10:43:46 +0000
Date: Wed, 09 Dec 2026 11:43:19 +0100
From: kernel test robot <lkp@intel.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org
Subject: [akpm-mm:mm-nonmm-unstable 225/236]
 security/integrity/digsig_v1.c:240:47: sparse: sparse: incorrect type in
 argument 1 (different base types)
Message-ID: <20261209113812.La1lBrcx-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A0548A000A
X-Stat-Signature: rz8cg1hpya3zupqpkirxxpoyor3jbiwg
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796813031-969542
X-HE-Meta: U2FsdGVkX18bSEq5BHpVUMQXM+oE1FAOVueYNXnfDled/86VFngfZe4JeCLm3bCLicDxcCCoHpopBtTYxStgxcDaqvfAFGjvwMHLzRrbz4bQb45fCVmMQO87gKMfmDFl6uduAKS+JviPTa+2Wz5vzYVnXHup0Cgr5GWguCkA7tzPPCIccl0xkIm048ZamXy4CjjNGm9RUSZ69IlHf2+UPZ+DbaQX1LtSKK3VoICVtaNA4XEvDWp9PzCo4vGh8/dxPX5wVTdQVzTRHbkbAKJEwiT9SRqd5LYUGSRnn9ejDeIpZfOHKXap/tpGMFnzTP/0MLpxjRpcN4npioQqhZ7jpIDVtc4iTuWWNS/mYw6G/yBprM98z1BbXtAzge+uHXIDc9GMVQOoma2pqZLRV3sRdwYKQcGnW/FFREtkiupsQO5Ff9dwv+KJgpSq89ynmjesXNk9vwuP3/YM0g2+oZSw5jxspZP2HObNBa5hN8rzTm4KfsvqOjszLnDYY0UlkCESuK2DIcsa5yLJ5IRrcu9PNvsEAnYY+nSGDqUFSgC+DoD4gyZysL0bJf4UsAY/fh4cL/sF/MFTRbxDRd7PkwXzCfKsMMC3B7BTNDNF1Yj0x288FeTh4drwxVp7trKz2B/PJWG3WE6apI6/kFoWXBa75EJcPlUtFtoxJP0mwuFgV4v6jGFnfgGE+BgIQSUoEeYurVaIcUcNHoVqysHnwJIqytTaanYhEif5MewLFMLcAdBMoSLoORNe+b1TYnMzYB0QQeAN03M7ewV/j8bDik2paquB2oOIL0fL6iIg5UgNZHiP8VDI3GfIg51Se63wnOk+HxImhoFTHH12tZLtP1BhuYq2iF++YFEMrwIR+brKZIr+HYelFEN4cN3vspZ0OO9l+uAMcVurY3+nKtpJoaR3o1w+1UJy2kqdV4oPvQitau/1aA7zW/gxrOUfa7KoKLaZQXqRj08MY9rPCYQoio0
 KN7msav9
 RhhQ2lcWZK36LFhCJdP24bD8vRFbnQQ9x9sX3sidyCzg5WiXNvkhQSR2ycAHY1GfpEsqIREmi3gmYm/0gSCHRjM0Wk0wogUQS0VGPRvDk1RZ3m97MxHxCreHR3DWL5q0dMlJm66RxThiHcTA+T2BZqa8lZvgDNiFGh9HfHNVYfSFMm3n6CX1I5iSSEwpmoWfjf1S2ATA3RvcLohWe30zPhcdhbV4k4w4kO56OSTbxEEjYTZUGS5Hd0Sj/B/xPckxFyMnZmA4w7zn40wSVvQZCHwCULP6T4cmwCOAy1qs+EzjoM3YmHdm3+0rsroc0ZHFJvpPst+XQsk2BgAIraqL2xAy65N+Ww585/YoaeeWt3W2XLf91n91dv9uzPK1icih02T9YFKfVXHxSLTbK0VKHAGPn9IHo7CMtc/iORsoi3fIsUCqri/IsRJIRY6ZQhWXVRFw6HIFDL0qcfQC9aO7RtAN6i6EF3vvUVZCmcyu8JSNPQbdBHUT7mUmFpE8W/OP7htmZ/Y3fA7CL4NSOL/BgmNjwdaZKHyR35SddYP9eUTwWZZ8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-nonmm-unstable
head:   1396601ad86117ac364bb191a24bc6c5d3ac7631
commit: 81ad9c1a8311040318ddf1f2609c23ffbb28cebf [225/236] lib, integrity: move digsig.c into security/integrity/
config: openrisc-randconfig-r2306-20261209 (https://download.01.org/0day-ci/archive/20261209/20261209113812.La1lBrcx-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 15.3.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209113812.La1lBrcx-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261209113812.La1lBrcx-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> security/integrity/digsig_v1.c:240:47: sparse: sparse: incorrect type in argument 1 (different base types) @@     expected restricted __be64 const [usertype] *p @@     got unsigned long long [usertype] * @@
   security/integrity/digsig_v1.c:240:47: sparse:     expected restricted __be64 const [usertype] *p
   security/integrity/digsig_v1.c:240:47: sparse:     got unsigned long long [usertype] *

vim +240 security/integrity/digsig_v1.c

051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  208  
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  209  /**
81ad9c1a83110403 security/integrity/digsig_v1.c Eric Biggers     2026-12-08  210   * integrity_digsig_v1_verify() - digital signature verification with public key
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  211   * @keyring:	keyring to search key in
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  212   * @sig:	digital signature
54b14f40c5b13aeb lib/digsig.c                   Fabian Frederick 2014-06-04  213   * @siglen:	length of the signature
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  214   * @data:	data
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  215   * @datalen:	length of the data
54b14f40c5b13aeb lib/digsig.c                   Fabian Frederick 2014-06-04  216   *
54b14f40c5b13aeb lib/digsig.c                   Fabian Frederick 2014-06-04  217   * Returns 0 on success, -EINVAL otherwise
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  218   *
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  219   * Verifies data integrity against digital signature.
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  220   * Currently only RSA is supported.
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  221   * Normally hash of the content is used as a data for this function.
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  222   *
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  223   */
81ad9c1a83110403 security/integrity/digsig_v1.c Eric Biggers     2026-12-08  224  int integrity_digsig_v1_verify(struct key *keyring, const char *sig, int siglen,
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  225  			       const char *data, int datalen)
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  226  {
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  227  	struct signature_hdr *sh = (struct signature_hdr *)sig;
191cac349c8eeeb6 lib/digsig.c                   Eric Biggers     2025-08-14  228  	struct sha1_ctx ctx;
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  229  	unsigned char hash[SHA1_DIGEST_SIZE];
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  230  	struct key *key;
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  231  	char name[20];
191cac349c8eeeb6 lib/digsig.c                   Eric Biggers     2025-08-14  232  	int err;
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  233  
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  234  	if (siglen < sizeof(*sh) + 2)
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  235  		return -EINVAL;
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  236  
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  237  	if (sh->algo != PUBKEY_ALGO_RSA)
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  238  		return -ENOTSUPP;
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  239  
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14 @240  	sprintf(name, "%llX", __be64_to_cpup((uint64_t *)sh->keyid));

:::::: The code at line 240 was first introduced by commit
:::::: 051dbb918c7fb7da8e64a2cd0d804ba73399709f crypto: digital signature verification support

:::::: TO: Dmitry Kasatkin <dmitry.kasatkin@intel.com>
:::::: CC: Dmitry Kasatkin <dmitry.kasatkin@intel.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

