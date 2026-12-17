Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 97DF6606A320
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 06:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=j7/+Bf5b
Received: by kanga.kvack.org (Postfix)
	id 280EA6B05B3; Thu, 17 Dec 2026 01:47:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 232BB6B05B4; Thu, 17 Dec 2026 01:47:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 120AD6B05B5; Thu, 17 Dec 2026 01:47:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E362E6B05B3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:47:52 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 76DCB14020B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:47:52 +0000 (UTC)
X-FDA: 85552544784.17.ABDB776
Received: from mta1.migadu.com (out-16.mta1.migadu.com [95.215.58.16])
	by imf23.hostedemail.com (Postfix) with ESMTP id 5351D14000B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:47:50 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="j7/+Bf5b";
	spf=pass (imf23.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.16 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797490070;
	b=rz8Xr7OleqcinW0b7pBZSg2biYSZ4i2CrPnLf8Itfmww/lXA1We4jHs1z2KB9SHD3/KMp0
	U2lSmH+bicx/Vn6UtjvVwJnYod9k3qir44GsMZGmpPxG5qWMk9L2V9K0tolQvYGVG0eF7N
	QRjwy3Q3edP1uGVIWoFv7AOxvrnQOFU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797490070;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xHY0y9t9Xl4G3lo2HRdNY9Xfs22WaVamJO7kwu6uwFY=;
	b=ekPYOvfu26b1Yu1BNuztUMnSLRetVA1KCqpXK76ZHdFcCY1kfjmiC440H9/W9XNakgWMtP
	tzvUbHwhepdYaCS5GbmhY7RVu2ou6O//Xztp2TGVNzxW/MlRlRI3Xxh4XeKzxEqzaKWOz8
	SfwvfgWCW1oIFIKa4YVimQ8estVPDas=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="j7/+Bf5b";
	spf=pass (imf23.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.16 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=dZAPdSkYzE5Q2r86+jCkoOmGk8QkUHz9u+7UpaFNsP0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797490068; v=1; x=1798094868;
 b=j7/+Bf5b3y5VeNcxC0EVLfGiLlVN6w/okMFVE/zCvOzem8dPZZ+zQky6HhZYhf5f8TyqdsDL
 IpCWWtMRb+DtQ8mmvHH59sYytsIaco+rywenbIBScgojFY/twW3QIDkBIZVGKyy4MUNlJOXuOyb
 Hjl+QRbp8ivn3J4olWXCIplI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 0847f31dc5d44c19;
	Thu, 17 Dec 2026 06:47:48 +0000
X-Mizu-Trace-ID: 0847f31dc5d44c19
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: david@kernel.org
Cc: ziy@nvidia.com,
	matthew.brost@intel.com,
	joshua.hahnjy@gmail.com,
	byungchul@sk.com,
	gourry@gourry.net,
	ying.huang@linux.alibaba.com,
	apopple@nvidia.com,
	akpm@linux-foundation.org,
	balbirs@nvidia.com,
	yang.yang29@zte.com.cn,
	xu.xin@linux.dev,
	ran.xiaokai@zte.com.cn,
	osalvador@suse.de,
	djbw@kernel.org,
	ryabinin.a.a@gmail.com,
	rppt@kernel.org,
	peterx@redhat.com,
	surenb@google.com,
	chengming.zhou@linux.dev,
	hughd@google.com,
	jgg@ziepe.ca,
	jhubbard@nvidia.com,
	ssengar@linux.microsoft.com,
	wei.liu@kernel.org,
	namjain@linux.microsoft.com,
	mhklinux@outlook.com,
	romank@linux.microsoft.com,
	airlied@redhat.com,
	kraxel@redhat.com,
	baolin.wang@linux.alibaba.com,
	liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	anshuman.khandual@arm.com,
	vbabka@kernel.org,
	mhocko@suse.com,
	axboe@kernel.dk,
	dhowells@redhat.com,
	willy@infradead.org,
	jack@suse.cz,
	muchun.song@linux.dev,
	dave.jiang@intel.com,
	steven.price@arm.com,
	rakie.kim@sk.com,
	mgorman@suse.de,
	rientjes@google.com,
	aneesh.kumar@kernel.org,
	shikemeng@huaweicloud.com,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	vivek.kasireddy@intel.com,
	ljs@kernel.org,
	richard.weiyang@gmail.com,
	linux-fsdevel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	sashiko-bot@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 01/28] mm/migrate_device: don't block on folio locks when splitting
Date: Thu, 17 Dec 2026 14:47:39 +0800
Message-ID: <20261217064739.65363-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261216-fixes_core_4-v1-1-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-1-294d43c772ab@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: o6idn9isn9gtz9n8r4ep7hy6mnr51459
X-Rspam-User:
X-Rspamd-Queue-Id: 5351D14000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797490070-566692
X-HE-Meta: U2FsdGVkX1/47Bge0PcijADM+nRNriRygLGzEWV7/xee08iZ5pfLy15zpFHTj58FZ9s/9l/SbFa2+zXnz+Og8t1QPS3tjuQ4WE+kT8xa9xlzpNL6ILokQW6J/CndY2jFBxcMLKGtfFAWxmA85A92ARg7i91YXVfvAUKVTN8QLSl/ssUxNpborPyhD01x/fwxsbrAwmmJdWhWNIZyA1nBVaJ9zll4SiyVvyUkRwCc5hOqM/8XorIqYORaPMbp9zCkGpUpOgBQkHhZ0YDGOUzj6zGB+3MU1sQMX46BemLBHC5m7jTDOpnYNKuiH0b1rLVUvsH2s5id5+vL1aAA9hffTtzopvHBdjtWZ6bhQ5I2lTHVwNQ7y2YjuULWEnVC4dTJeX9ULF3Ih+DcCSm6N1YU5TXLqMTM9mBTZNfdVD/bEmGaOJgcq8OK7mT/n7kr2PUohIdEt5qwpNu/x9i//M2DkZfMeOkOxJBUF+DI5ZtWijfUFtMh6L9wD2xmCzg57XCBDavSw+q1BHU4fIDtCRBWLu9IW+mjWOixddWDc76TTzcKMxlf6dbc3nxTYyTbgxqdf3WfmTpld2Zelp48LK1eeHwzZWmzhsv2THgGlWSGpQFHJHv3JggEl3/hae/B2dLwMdyZ6u8dwqW2JnnD6+4gfSiMuGoX6YhhPf9F645qt6pWOWb9udeWkXEPyHe3/80G8RLLZtKNYefVqfoKxjXb9SXRu121DDK24AkXBziszmfq603pOcJV4DoYfgbunkXWC/sj+cyrgqOFfQg4gCQOhnWcTEfa+p2k1vZfHXkD/D2GQRqTXC+PZITsYLwz1hJMf8tn0MuGTALdaXgkdHDLlzcdJZdHnJvzoCDN9wh3pgFysmGq/5G25yqcn4fo6dQNRtF3Q29xec316dBAG+vuib29rJ4ZlaWD5kYjDDA9gO85UH7b9rVLMpuiIodAKwCjssz2I/r9J5665CnX9Z0
 oOzRCKF3
 RsxfeI/P2UJ8PKM6B0FGg07xtEvanSl+RJ0/7ZNsKaoOJ+hXdL12iHNzzlBp95AmMAR9qnI2BZeiqeduOvDmLFDlfDgaCbn8YrA1tcfTfw0OPRob/YYoKl724uUVtNTXSlZGQlGkV7XXz4wMIk7PWoQNoVBLmKNVYVDdYKqUmL1Lb7eu0jBTtie3SYym/p4Nfjg0KIKFBtfegLODJddXjFbT0iI6ualaW9F9pKYqpp6l/zuLmxlTI8kK4YGLCjRDVB+EY3+e0vlOwG3PDL6cWAOKUr6MoIYklwoX7yO2JWj4dFI2y9ywLlESaP0268+CEZlvLvjm6JzhQgnR8+6s6IIn2b1JLFWwGlvUXUENZ+xxwKKT9ORL+znaAue1HGl575IiK5uf7OpD1kJ29fzOkDaRJPCY9lulr17nj0KxzFclXW9/Fsktu5ApoY4NBEDDm4snYLmwKc1thjVITilXveA0XPJpvJkOYvl8YLfK+aOeWME81KtzQfT50b44VdhcIooxEsYltTTIH1hwG0qc0CfQOYo6AxDiujd+sl0+NXrVmoPQ4v3bYhQJ75defY+xdpbsfJ4OZkHU2pWkeWqApnwvF/g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, Dec 16, 2026 at 09:03:01PM +0100, David Hildenbrand (Arm) wrote:
>In migrate_vma_collect_pmd(), the fault handler still has the fault folio
>locked, while the function collects and locks more folios.
>
>To avoid deadlocks, it only trylocks folios it collects, similar to
>other migration code that works in batches.
>
>However, migrate_vma_split_folio() uses folio_lock() on any large
>folio other than the fault folio. Therefore, a device-private page-fault
>can deadlock with a migration that already collected a THP as a whole and
>now wants to split the fault folio:
>
>  CPU0                              CPU1
>  do_swap_page()
>    folio_trylock(folio_B)
>                                    migrate_vma_collect_huge_pmd()
>                                      folio_trylock(folio_A)
>                                    migrate_vma_split_folio()
>                                      folio_lock(folio_B)
>    migrate_vma_split_folio()
>      folio_lock(folio_A)
>
>No in-tree driver can trigger this as is. But two page faults can deadlock
>the same way if a third thread zaps folio_A using MADV_DONTNEED at the
>right time.
>
>Consequently, both tasks hang while holding the mmap lock in read mode.
>
>Reproduced with a modified test_hmm that migrates larger ranges at once
>and sleeps in the fault handler: after fork(), the child faults on a THP
>while the parent migrates that THP and the one before it back to system
>memory.
>
>Let's fix it by only trylocking the folio, and failing the split if
>trylocking fails. The callers then skip the remaining range, which is
>fine as migration is only best effort.
>
>This has low-medium urgency as we can trigger a deadlock, but the race is
>hard to trigger.
>
>Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
>Reported-by: Sashiko <sashiko-bot@kernel.org>
>Cc: stable@vger.kernel.org
>Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>---

Reviewed-by: Lance Yang <lance.yang@linux.dev>

