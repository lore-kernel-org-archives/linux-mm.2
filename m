Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A1328606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 13:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Y0QzBdbC
Received: by kanga.kvack.org (Postfix)
	id B939A6B05B0; Mon, 30 Nov 2026 08:20:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B44BD6B05B6; Mon, 30 Nov 2026 08:20:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A80C86B05B7; Mon, 30 Nov 2026 08:20:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 8C0F56B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:20:02 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2A32EA09E9
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:20:02 +0000 (UTC)
X-FDA: 85491843444.17.AF2C006
Received: from mta0.migadu.com (out-151.mta0.migadu.com [91.218.175.151])
	by imf16.hostedemail.com (Postfix) with ESMTP id 0BAB8180013
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:19:59 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Y0QzBdbC;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf16.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.151 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796044800;
	b=S7cc6MU8vZQ0yg4KZSEAUImNVUjjIukkU7OxQwtv625/bjpvNhYKNKoZEee6W7OWLx4e/F
	klGe77Rb0clxFElffSLW45cc8aByJWglZv/ia31dlHrJpIRsPgz8RfKBCu46StZlZLnf1M
	nyH2blkVWic62YpthFbv4zRizp+F5iM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796044800;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=myX+LvpohOVU9ywyYv92gWa7fvlrHAwV4f6io12cetk=;
	b=il4wOOTmUMb2zKVLt+ynaQqLk/vfiGXhN0rvHDLg288gf6xJpoeVxyD17u5fFeLCKZ/nA0
	2pR6IpNWihkdhVTtZH/+UVSnXYDUzkCtO0Msq2fNWcMYc5JJPlwPYza6/vXZWxPn2S87qA
	t3eCCTrQE7NElYovjPrW9CVqUwlj+m0=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Y0QzBdbC;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf16.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.151 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=myX+LvpohOVU9ywyYv92gWa7fvlrHAwV4f6io12cetk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796044798; v=1; x=1796649598;
 b=Y0QzBdbClUTd22PcwUJw3p59yUC8PXJxJzx4Sf5uti2LPK48omluzbTt4EOlflhPge5T0w6R
 liJ3F5JdRPF0Shx1j/6uNtNbkrZr8iZGf0+nU1YO8/BrPGhDryGhCvjnj2d91j+5WIQ888TZpQ1
 u9JFz4TfTq4LQjild4UcGOzk=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id e93b6fc50e018c25;
	Mon, 30 Nov 2026 13:19:58 +0000
X-Mizu-Trace-ID: e93b6fc50e018c25
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: songmuchun@bytedance.com
Cc: osalvador@suse.de,
	rppt@kernel.org,
	david@kernel.org,
	akpm@linux-foundation.org,
	muchun.song@linux.dev,
	lance.yang@linux.dev,
	qi.zheng@linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH 1/6] mm/hugetlb_vmemmap: remove the vmemmap savings boot message
Date: Mon, 30 Nov 2026 21:19:47 +0800
Message-ID: <20261130131947.62012-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261124110530.3004071-2-songmuchun@bytedance.com>
References: <20261124110530.3004071-2-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 0BAB8180013
X-Stat-Signature: ixyjyqn5i1y6tdrf19pu9srmhswcuqr4
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1796044799-672885
X-HE-Meta: U2FsdGVkX18XzjnbPodGHCsDKmoGXqa27qZZ3d5nDenkUkbNCC1ZSY2ELdbS9MXnpUBkzNpT0D9DSZn8RBR3cuvl/g7EMsWTJUU7Z6FvVcKDpnW/lHm6dLi0AX+taXia7reOp9XuWD1uMXPKQ6KSYxEG0j50kBmSvrTHMO0oQQLOlGDmwD8nyzXd7ipn0SYGQfFFmYyMRHLen/UsCX3PlzXSQHlSUbhYbTuUkiqYcUD1y9iQJGWMr0ifxqPrFQFSvHGyk0q2YYBzXzbSU4xq674imO4IXfk2uH7AxLly+8LtKRRomG8Q2OI+aldDFjQDnfW7/rO2BIHX5mrE3JskJGWX0m48aI3aC7/6e/we/Nq/Bgq8RKGWrSj/Hkbjezdy3fFJewAjxfNU0psZ2K873ielMgmADilp6BYjQ8/md4EtshmFH1W3iS2NJeLeQdjyfIK2oMnKhu1sfeJ0i+04jatT07LJaTly2C7m14KdsMUnLNg99iFD5cOLtvB8b/y0BQgj1ZwzdM/MSrY4kWslels5JMfJf0SYBLPIvOnhm22VbmSnH1vHmtxodZXam2wJ1PGfc52tsCE6eM9s0RyfYXiz1Q4FeE0EAjFpaLNwhc90dd+vbeq0PgpvlXA/RIDXijCxQXstcMaGMmZLldbjLZgkkhathgDKuntHmawvs1O7F7azbG2uz40rZEKHTqLxTCWf2f2NPihabqyI5sr6WRHxJt84ZHAA0EPUvzprIB7/w5AALWS4VRcM08qgj8Wn2vms4WoSqNdfA+Eep+XUI7bs3Xc3apv8eabvM8dxm0JBXEjmgRNeAxGoRR+gDg35tiVKMA2aOwyze2/t3hSUF9Xg77JW2WQ6IlvGB+HzHS8qffLWErgse5YAKZEk092QvbZScPyQ42BdUG5rqlvoMfKO0PnOpb4NVpp09F8JR5VqD7VetyVbhh4RlDsaErCXbQbaE/V+al4zu8801UY
 ODObBLqW
 IYLDSyqpTkF7CyOVZQ17kbhG+iVO1zaSKUUtJ582FnjyTvAhjigVcBmW/tlmagio52he6HZVeuwamBy/nMO6WxsFy50hyrZ423mByB4jG2z8Y98z9VxH2JLzuoYkgfzAysGDvLMgFJC9kCthV1FXuTZuA7tvVBnM8r46hQtvl50KmKoAVkDkGK/3Hdm1S8aOSPRdbZei8Rbx+BzBEWeZI8SbR0QPIuWuHOMCF6OCHAhROrx45MOy+csNDoeQW+QB/ChKaYJwbDCrIC7/9Gd1EXap4tAxcXJ0fuRsHwRkjtoDmTbnkBKp2wRqvCLQ4wzGeRg9o3zGqqXcU6ywrvyUMkxG4i4y4YmRm88iI3BxKUDNKGLWQbGGNHpMooJMhTAvUtebFgF2RJoweol19B9hFahLEMVW7mX/Bp1lqb6+zx37Y5q1dVauxtSYafl5Y7f3JftrpixoiIHjt7hwO84jlBzUB8T1adrKbQA+DgpY/lcVCMLWY8dqUY8ciVOtXy7VpoMMDUqEZOABJmFo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, Nov 24, 2026 at 07:05:25PM +0800, Muchun Song wrote:
>The boot message reports the potential vmemmap savings for each HugeTLB
>page size. It is a static estimate and does not indicate whether HVO is
>enabled or how much vmemmap memory is actually in use.
>
>Users can query vm.hugetlb_optimize_vmemmap for the HVO enable policy
>and inspect nr_memmap_pages and nr_memmap_boot_pages in /proc/vmstat
>for the actual vmemmap usage.

Nit: these totals include page_ext allocations too, as documented in
mm/vmstat.c.

/*
 * Count number of pages "struct page" and "struct page_ext" consume.
 * nr_memmap_boot_pages: # of pages allocated by boot allocator
 * nr_memmap_pages: # of pages that were allocated by buddy allocator
 */

>
>Remove the boot message and hugetlb_vmemmap_optimizable_size(), which is
>only used to calculate the reported estimate.
>
>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>---

Otherwise, with the const fix Sashiko suggested, LGTM, feel free to add:

Reviewed-by: Lance Yang <lance.yang@linux.dev>

