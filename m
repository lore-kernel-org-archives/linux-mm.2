Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06EB3606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MyFXmUnb
Received: by kanga.kvack.org (Postfix)
	id 16D7B6B05BB; Thu,  3 Dec 2026 08:47:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F6AB6B05BC; Thu,  3 Dec 2026 08:47:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F27456B05BD; Thu,  3 Dec 2026 08:47:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CEA656B05BB
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:47:57 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 35EE61A0678
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:47:57 +0000 (UTC)
X-FDA: 85502800194.02.47FF411
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id A0F038000C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:47:55 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MyFXmUnb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796305675;
	b=CX/7vMTZ/1Yz8rhH6m8dn+NJOe+HBl82LH7jI3jtjIxQ5Ldh+1N/FUKilIGca39MSJIevd
	16/b7S1mV4IEDQXtS4W4nFGuIyi7wm/tqmdtIDwJ5Xj1i9f1bwinmv595dZa4namYi5tPX
	tRazTXKd8U86nmJWjmDS319gaM4x+lM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796305675;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MrQgf9GeNMqkNOXrrRhmuum4+Cns7LznHnFPEGltUSc=;
	b=p1QD4TF/Mzu7rHF8NhbC2lCKuMNchuoKCOXidtGVF86wYKQzjLn6koCcMxkBhkNFDvpImO
	QgdXAwwGKSU3R1eFqJlf6wKbJMBkUjodtAgE3w4ih4luy6GUSbpKXPIrD3d4k7DuHZ/1pS
	5CBT7jFMmVJ4bdR6BVNyEjsbifDpZWw=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MyFXmUnb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 077EB60EF7;
	Thu,  3 Dec 2026 13:47:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48BA51F00896;
	Thu,  3 Dec 2026 13:47:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305674;
	bh=MrQgf9GeNMqkNOXrrRhmuum4+Cns7LznHnFPEGltUSc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MyFXmUnbyHd6V7JaX5otBIRcqe57bpiw1RqEOSKZZCJjC92/GUrEFapjvw32xDZbz
	 oo96MVGPxzweOulSGV11I/j4U81ugNI/lV90EWkLoHYKKviId+FOb9bzxNt3BHfybN
	 AQ0Ceg6qjzyr6zvIfhithMOrA3mMCHh8Z8QA/2jioC2yyX9ER2YkoQV2pnP8+iDMFp
	 LYLsCx/T5vS89Nem9CThMJsAoICXbgZqQvaHzxG36TtgQq0n0UHMCXiK2VRgD2NfPc
	 sDhZsu8w4ma/pHM9xGNxC8oUExeOk3v1uVIs3u2rJ5JRphK7tjOeygznErQUhYgSC2
	 x3Ud75BEa5yPA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	regressions@lists.linux.dev,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Kiryl Shutsemau <kas@kernel.org>,
	Muchun Song <muchun.song@linux.dev>,
	Muchun Song <songmuchun@bytedance.com>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	Jason Baron <jbaron@akamai.com>
Subject: Re: [REGRESSION] 6.18.y: HugeTLB vmemmap restore leaves stale struct pages since v6.18.51
Date: Thu,  3 Dec 2026 08:47:29 -0500
Message-ID: <2026-12-03-1-daily-reply-0001@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <fbf6a8b3-5e02-4661-93c7-eec45b243f16@akamai.com>
References: <fbf6a8b3-5e02-4661-93c7-eec45b243f16@akamai.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: A0F038000C
X-Rspam-User:
X-Stat-Signature: d5oex3rg7zskmpaxqs5ufagau5376ebk
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796305675-753519
X-HE-Meta: U2FsdGVkX18Pyi3XHQxhPnP6ERTRigKs9EMqzzMY9kDQSzGZJaetXbF7rRkf4zFiF2i48G6jQdB5uIspKjRYL9L2YyYB7kDnS7+Bv8gkqylzJ/OjOD4UvtNlCLL7wwxwJb715VMt793KW+HEAfSg+yC3nw3yyvebbozJdP82+fMkl64+cXOQERjhFzR2aIM/So6ux8IwwFHKnUhY/AvqHr5CFUPsAACAh4n/RlnxKsYCOauN1slXgWZXGHMKaxTS5VB/YxITFa913XntUK3E4Mt/hrjxmv1ibZ5gZ6PVPUlA4DGUef82zV2ZG5FzQddBtRtW/gJUNh66TYFzvXMREfQTJXWJk4AkdGHxizcqL5rxAVSOnk8jeELrsiCEgXcrI9QPRxvM25RdWpY+FGORMGvHeFFi6P3QlZtqi8oQ/H4WyiPEPSK80ocqXiljSzHfTyXHjEbfn7VdtAePKBshi+zm4t1oVq3vNxt5paLukiBRz1vH7XnA1Lp1iO90oIeczHKK44IFY6LD9Sf3QCmY3GPMNUPnBm0jC3Z92Y49WonvIyYKa67YcJC572ElDhmnaT7lThyxGDwKUZpqxHtFpqxxYkyGkenm/OUwrnXLbPbnjchVC9bmZPxobX6w16TSZ3J/UmkVl7fX08WfWyPxdWCzZdKmzBg41zx9CT2qFh0xwkRbT3TpGRtRif7RYyz18a4AmwI/q7kQUK1We/cMp03AP1Z2sO1/a5422FEBwoPx3Ls8pHdPPHnMGhQP/xe7CEwjtUM2xXYrK/9APMfXeNShR9TPK8PARsur3GVwYS4WnsxpGhBj/tcfy6NEdARIQ48B++amjkfC3OhMDhXQ4zFAGVftLpJM9zomaGpFz2G1WSuLuR/CARH4b6RpuzyIVE1TTzwmXsFAXZ5ANttlH9Ng+RhpirUzAZ2PjjJXhTfiUZyxitNFtweKoDLW9NX9Rers9e7bJcYGV0DWjrK
 5AgPqLiU
 gOjCKhl/lXaXOFG9cMNJHZZjmSkWW/UGbIKihS9s6ZM0pp+jpTpbTyWeUdkgBRgqVSv6dGn/8mL4mz1Ryj6QuvNPcr0ZNrFJWYxi5YhkjEqRLKHqjE9m7JSfP6hUdO4sP8+sJNJFLn6oGdPjOzaqu/Zd9Ecj9s2OxS/TbAXcerayB8yo4ZOCBUqmc1M5CTo5iCVQEyjanCoqe4m5rcpu2O5QsRJbNAKXXGgzUdj5H6hF6xZaYemtwn97FjhOY2WqW3VcqzZLoZ/a1lr0JXaFaTjQJ+7sq0GaGGY9WN7p0cbihnpNVXmtlyqOhdGIjxKPFHmP8mP+n2gq3xJYufjI5RJzgXZGfVgTyirUBcp8zgqaLRb5Q/Kly2n99omwudmGjteyuZLJvtA95RkXanB4YzgLZDid3FtiBbBg/9HJvdqktDcYImCOZtF2N9w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> I've tested v6.18.66 with only d73f79d1a2c2 reverted (git revert
> d73f79d1a2c2), x86-64, CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP=y with HVO
> enabled, booted with init_on_free=1 so the page sanity checks are on.
>
> The reproducer from my first mail now exits 0 and dmesg has no "Bad page
> state" reports. Unmodified v6.18.66 reports on the first run.

Thanks for testing, Jason. The revert is queued for the next 6.18 and 6.12
releases.

Muchun, given that the revert alone fixes this, do you still prefer
reverting the 6.18 and 6.12 backports of c0b495b91a47 ("mm/hugetlb:
refactor code around vmemmap_walk") as well? If so, could you send the
fix that b1b7c045e808 ("mm/hugetlb: initialize gigantic bootmem hugepage
struct pages earlier") then needs? Otherwise I'll queue your adapted
c7bde43f6daf ("mm/hugetlb_vmemmap: fix incorrect vmemmap restore in
rollback") on top of the revert.

-- 
Thanks,
Sasha

