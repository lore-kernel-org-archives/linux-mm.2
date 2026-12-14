Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 64D80606A685
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 17:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TCELKFaM
Received: by kanga.kvack.org (Postfix)
	id 4995D6B05B2; Mon, 14 Dec 2026 12:24:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 44A4B6B05B3; Mon, 14 Dec 2026 12:24:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 360676B05B4; Mon, 14 Dec 2026 12:24:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 977956B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:24:36 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0C11E1C4624
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:24:36 +0000 (UTC)
X-FDA: 85543262952.17.A36ADC3
Received: from mta1.migadu.com (out-132.mta1.migadu.com [95.215.58.132])
	by imf17.hostedemail.com (Postfix) with ESMTP id CA35B40015
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:24:33 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=TCELKFaM;
	spf=pass (imf17.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.132 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797269074;
	b=3n/Grq+R7hEApY0B/UfU/5iQyPhB12tWUamfrwabEAhLyUAYZ14tbGAQtV0ulnC56eg2xv
	oR6763ZwOu3WOlLeBX2HdI0AfMAAQ+F2xJNlyWtrJJS5SNkob+V/UfGdxoildSXLOzbmN0
	a8gJuJ7YBam492Du4hK5uJ9q/QIyOB8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797269074;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=k6hD60hyaGUel/OGx/f93r9IrvK7/XpMmDBxsbBiEi8=;
	b=b9BR2CZRja8X5NCefHriNmxVYcuaPjoCoLIbbAZiW1YMlaqXXcYVnIwBGRokvy2xCJ3D4D
	bRIiAr31lnriZ5SACSNfm73kevdzMB9FiLtnp/bI3C0JjVuDQMrPQH7yu96FbzUETgr9rH
	kiLq18KkVzABXe9UB5Nx0JYRmTSF9qg=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=TCELKFaM;
	spf=pass (imf17.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.132 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=193YffVgyPsqIEcvuUNAuzYhnfVMQwVe/nLJypnsWAM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797269072; v=1; x=1797873872;
 b=TCELKFaMJ55M3saSgmY07XsKKvlRUa3eIZNLwhogzUMAXdHCZKEPAhLXxzra10RkKwQYNQqU
 LQDk6Gzfhd97qTgthE06DZwfbRegxtXbc3gtUUVXsdIugLzsoVJ5WRaM0wqr3sYFaRxQUsz0ojv
 qj3tmf4SMnQ+7QagXUrLyIkQ=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id cc3d2c5e66faeb94;
	Mon, 14 Dec 2026 17:24:32 +0000
X-Mizu-Trace-ID: cc3d2c5e66faeb94
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	david@kernel.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	ljs@kernel.org,
	ziy@nvidia.com,
	linux-mm@kvack.org,
	chenhuacai@kernel.org,
	ying.huang@linux.alibaba.com,
	Baoquan He <baoquan.he@linux.dev>,
	willy@infradead.org,
	youngjun.park@lge.com,
	hannes@cmpxchg.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	alex@ghiti.fr,
	kas@kernel.org,
	baohua@kernel.org,
	dev.jain@arm.com,
	baolin.wang@linux.alibaba.com,
	Nico Pache <nico.pache@linux.dev>,
	"Liam R . Howlett" <liam@infradead.org>,
	ryan.roberts@arm.com,
	Vlastimil Babka <vbabka@kernel.org>,
	lance.yang@linux.dev,
	linux-kernel@vger.kernel.org,
	nphamcs@gmail.com,
	shikemeng@huaweicloud.com,
	yosry@kernel.org,
	qi.zheng@linux.dev,
	luizcap@redhat.com,
	kernel-team@meta.com
Subject: Re: [PATCH v9 00/32] mm: PMD-level swap entries for anonymous THPs
Date: Mon, 14 Dec 2026 09:24:24 -0800
Message-ID: <20261214172425.3716147-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261105183940.2236717-1-usama.arif@linux.dev>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: CA35B40015
X-Rspam-User:
X-Stat-Signature: n34d35pmsnrgzousniyhydw4fy1eb83j
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797269073-49608
X-HE-Meta: U2FsdGVkX191gnyYxDp5Fte9eZBJqYOXW6POIHUJcF97USKch+B75xfgX2De72ue1EPr5+xtPxu3kttm44YTkRYjUSN7PSsQT936SWjjpYUJBsjH8IjQprUNOH9fMsC2I9Kjr2saOWz1nEmocwdS18Lbx9VbWYLqSAC8+NYew2P+OZBh7WsqfC50KnRclURquKZ4y1bU8I/ZqYVvKnLFvv6dg5a01O2nM9QVUMmEtDwNeRN4BvU1a4J8NKGBVIPRs8ZRXGLXSwlH8gCyRujpyOkoYw6gY1o8yI6QtRHfHbaLebSV11IOiyOWKwiH6cwPDiu5cxGOstGHl20hi1g4ZCVaYdiC1oV0TkZf3QXdqzBHrBzFZ5b+NwX+f/9cG855oew6suMenN0xOCZohQGdjm0NGXcJFg3LCixpcLaNiUNIjYomPPZlyWVq3MGD1MEu1hciC5kZ+x+WFrkZKIaKDgn63J7iS/xrHFAZYD+aXKyRm2bXU7YhhZWKu90E7zFtWweDWidNJBdnO80TLsbW8UeCMwS/7FZX9cpK9zw6MRfUowSPVvAOz+hxXH2yAiZpsFn8q2oVMG6TSRNs8by4vASqgGBkD850ygDjLVSQRP0l2lLf+p4xWF78O1C48RmXS9rfdn5Tfj3Olh9OkQLAN2WqR3UAzvELrq6jnM9hK9Q47CnBxihNKmfp9X5rVuDKQRteaCKKCIn1sP8LMnxA6TYIvmAvEqEWy1lagGHm4ykG+tynKH4zgXfbUW01vKUQfLvr7orgq7EGB0Neyv63zkuAE5L113hmvpAJ7oNZ3xkqp0iehM00myNBzrbP7QAnhuIJJBs7f2UIsJqkCVAJRkAYgvOWhjZf/gxZtw85JpKAHx6tRO9GLwx6fqE8vwP5z9g8X5NEgQXE+gXI3MfrjqxyQpuhRAf8G+qL0DOXjHpWUiY/CEZaHcDXukBEH/RBsksRgBwIuDOiLBXD5zH
 jMz3rxZw
 TTzw1yoDYuEx2BUBJobQfDNdK3KQ/doRz9ndieyNO4eAbg9t/ABNoliC4FF4k7UnOUSbOpfwytK5unohvxh7ZD/C70rNd2EY4/dOS8RmIEWnqUqfngk+FYSecRLzCCydvNJNM0Li6xRzpDXc8Sf3RDe39FOWeiBhBvgA1ngsl3p1QG72aVfmVSODhhlOM1DW2IrFre9vmLgFECM2AiBt6hYi1jwvVQ7vw7hvjjyublGL685fOnaThxkFzsfRc1NZGgHsAU9Usoo1AYkMO8X/ZRQSbTsP5l6/eFM4MuBx2U8LLXEZoiTVWORyYJea0gWsz0uSObJt6/QUELQYSMLuPnbpt9ozBb+L6GslHJwrWTzagc8n3sD6TaZY87Lm/CD1/P04hxV79E27wv8EpKNujVOc4slyepyiewjiF8WBW1qcH+wJhl4Fb4NszGhu8+Dhdp4Xq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu,  5 Nov 2026 10:38:44 -0800 Usama Arif <usama.arif@linux.dev> wrote:

> When reclaim swaps out a PMD-mapped anonymous THP today, the PMD is
> split into HPAGE_PMD_NR PTE-level swap entries via TTU_SPLIT_HUGE_PMD
> before unmap. This series introduces a PMD-level swap entry so the
> huge mapping can survive the swap round-trip and do_huge_pmd_swap_page()
> can restore the PMD mapping directly on swap-in, without waiting for
> khugepaged to collapse the range later.
> 

Hello!

The fixes from this series are now merged in the respective trees.

Are there any objections to me rebasing and sending this series next week
(with sashiko feedback addressed) when the merge window opens?

I know we have been in firefighting mode with all the bug fixes but I do
hope we can target this for next release.

Thanks!
Usama

