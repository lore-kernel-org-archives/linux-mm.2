Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C0C12606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 03:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=oQj9DV2v
Received: by kanga.kvack.org (Postfix)
	id 9D5466B05B1; Thu,  3 Dec 2026 22:45:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 988E36B05B2; Thu,  3 Dec 2026 22:45:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 89C1F6B05B3; Thu,  3 Dec 2026 22:45:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6721B6B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:45:45 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B0D4C40255
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:45:44 +0000 (UTC)
X-FDA: 85504911408.05.EE053A7
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	by imf28.hostedemail.com (Postfix) with ESMTP id 68694C000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:45:40 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=oQj9DV2v;
	spf=pass (imf28.hostedemail.com: domain of jiangtianfeng@linux.alibaba.com designates 115.124.30.124 as permitted sender) smtp.mailfrom=jiangtianfeng@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796355943;
	b=oQj2z1QWhWTQT0U5UZ4B+H0btWj4KUFDHm8Bq2Qu2ZlaU4fmwWQFuowIbPFrLSeGiCoAy6
	2hvnWCLXggRaPGTFH1J8ny8Kw3fvlDxYmPtS3WvYmVNktCLT7EeHolaXRvaJxf8tI52hwt
	1C9pUUta6Fs56C9Fx8RJzqti/IfHm14=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796355943;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bN3tenzIceispf5XdDPsIopJ7BXCQZFoVNLY/e5NinQ=;
	b=ipBgMuBcSGF5fuk0OA+V14icD47hfA0M0sWwwd7O2ajwG2sRpOr3mtDJcUzwJfbftIw4Z+
	nuZBEspeZVXBKp7WIrLnstv68unyeN1C/SvdaM6pO3MSv/w9IAJqQRIZSz0FRRbOtqPFvp
	TJCgHizC89wFLdRYoE4ReemtdWhvj6A=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=oQj9DV2v;
	spf=pass (imf28.hostedemail.com: domain of jiangtianfeng@linux.alibaba.com designates 115.124.30.124 as permitted sender) smtp.mailfrom=jiangtianfeng@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796355936; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=bN3tenzIceispf5XdDPsIopJ7BXCQZFoVNLY/e5NinQ=;
	b=oQj9DV2v7ZX2dUP4vmZI8oEKPRgEiXhX0MwY3qDZHnyyNMdIuxZbyI4sgmGAHhRGAFHPrW6FH7/blYXhDkQGI5BMG/vpDN4fdRrCTjJEj53fhly5szuwHVxk1f/pNSY/ZPbyp0hOhePU0XioYvOUdDuuzmDpChuD6EL6iohmxwk=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=42;SR=0;TI=SMTPD_---0XGFrhlE_1796355925;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGFrhlE_1796355925 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 04 Dec 2026 11:45:34 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: shivankg@amd.com
Cc: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>,
	akpm@linux-foundation.org,
	david@kernel.org,
	ljs@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	surenb@google.com,
	mhocko@suse.com,
	bp@alien8.de,
	ankur.a.arora@oracle.com,
	dave.hansen@linux.intel.com,
	tglx@kernel.org,
	bharata@amd.com,
	hsalunke@amd.com,
	mingo@redhat.com,
	hpa@zytor.com,
	david.laight.linux@gmail.com,
	rientjes@google.com,
	torvalds@linuxfoundation.org,
	tejavojjala@google.com,
	nhuhuan@google.com,
	pfalcato@suse.de,
	peterz@infradead.org,
	ziy@nvidia.com,
	baolin.wang@linux.alibaba.com,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	ying.huang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	x86@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	catalin.marinas@arm.com,
	will@kernel.org,
	tianruidong@linux.alibaba.com
Subject: Re: [PATCH v4 1/6] mm/highmem: introduce copy_mc_can_batch() and __copy_mc_pages()
Date: Fri,  4 Dec 2026 11:45:22 +0800
Message-ID: <20261204034522.302814-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-batpagecopy-v4-1-dd82a573e573@amd.com>
References: <20261201-batpagecopy-v4-1-dd82a573e573@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 8j4ehf79hdqn9qcmjegkre5cx3pom79c
X-Rspam-User:
X-Rspamd-Queue-Id: 68694C000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796355940-500466
X-HE-Meta: U2FsdGVkX1/aaaAtlz15K/PCqfHmxH+wi51ibYtHwCLgDZCaE+RfdOlWVY5Se/nKFtI87+BeYIRvfXj93HXpyge6gXHvYQBC6+I9EuFJ9GsRNPj+VwDBcT1hoz02TIfQBEMfiZl3fYzk/i2L4EKdZedqOdFRge2eMXIDyKnl/6zIqxU74gSUhfvf+KManZk5WitmDz1gkmeSuP8HI/yWtEjtjaDX40gJy3edwk95Oup1lmasUMtbt70ZnEP6oSpzEB+jLZyp9SKY3qMp/LtQ6kesPIScUSyN3W9Lqydvojr0/Va3wF9vN8ZIM4G1xAgav/NLqFmxPivR6aMml8EYOcYlTGSdMKbPkQabTqiTXZJJF1VfXBlDOcbAvh3eLhZCTk0bElzMR04n6LE2S1YPngokm1u/pM4Wnf51tlVf5eJZ3IZeswfzU0fHAfKIsBkslcDpTht9TJl0tnB3oABXAm/o3pXZgOuz+frtiqKtiR7Ukw80lKorPHmVD2vQq907vhNySG7+3Ld+84MQV/D/XEeRpNbmdP0/OH626uNtwQH9JO2X8DgIo0N7F4OCsvqQOdGIg4CZ7eqaI6kcF+cOA059dzJ2AoQDf7rSAd6dx3eeAlYyTWEE6WxMEkR3zA5zEi8JRFVrLi+HLIM6LXT5WiS0UZi0WckCVUQuzml+Y6qzBQEYnGBAAzd0ydWzNPv1m6FH7gmXBxjgoGuLv9rk5o1aaStCiZRlSuVeaDEe1ZpPyArHOyy1dvVKdetpyDyTyZDrhGAAu8L3WdEIzcHiJc5j0KYN3Bx+1KZYfpSYSvnGKJdLDg4dJtgPqnWm2xny6CnoUmmvaoMX68GFfB2JGVz7snA93owttEMvxu1ho3MTE1uwq+1yHWr28zNoscxvf0PTfjjGrRtpG1QNKOLVlROJjU2DWJhBkT96mC8cBjH2xBwan8WoskDSm4oEovFw2esQIZeqYh5WRKg2UNb
 xmlH3WfS
 gYuGuGpb6uhmEqSXO1mxYYyzhDUBw8u/C8COEyjpUrvRh/3C8ifmOxiZBd+sytQfZZ+IADgDHcnEdaR4wFd26pe/X3GJPgLozm77MM6INl2w2O0Ir2M4xc0DiNZd8HuZK8Vf4Ih8O4cbcZczfzUX4agD1o3F0uCbXFp44FpiAzwfKubVaPShAlAnOWdt7+HxkijaT81mQFaa2kQoWd46z/NUPKlg4eV69O+bkKdkzNvtlrkyXmS+AJDNtOkPl3Pxu7BuxOU5lyZpQIu0wnaWwzecf9AmliJKp7uDPQooHwntev0FS1kddAHP4sFgK6kPzKHuYvNTW2FmIOwO/rSfh29FUG75st3ntEVskWhsLC0tAgTnRcrgCju7wIE0Yo2PW1UFDH4UW/dS0FTFSLGclARmt7qBw+QSsCNqOuW1bvLQ90UtxTEV918ao28kMhG9AGZZOIknWqPO3dk0PR7c23YEhE0n7yh1jGyAKfY2YS4SueFssb7vBcrofV8TW9QvYLXZuZgnEif6IgCl0W7NDLMKDaDOHyFN8aa8XB3qc4ovwg3Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shivank,

> Add copy_mc_can_batch(), which tells whether a page range can be copied
> with a single copy_mc_to_kernel() call, and __copy_mc_pages(), which
> does that copy.

There is a pending interaction with the arm64 copy_mc work. I am
preparing a respin of Ruidong's v15 series:

  https://lore.kernel.org/all/20260618092124.3901230-1-tianruidong@linux.alibaba.com/

The respin selects ARCH_HAS_COPY_MC when ACPI_APEI_SEA is enabled and
provides architecture-specific copy_mc_highpage() and
copy_mc_user_highpage() helpers. Consequently, ARCH_HAS_COPY_MC would
also enable this raw-range fast path on preemptible arm64 kernels.

Your range wrappers handle KMSAN metadata, but the arm64 helpers have
additional semantics. When enabled, they reset the destination KASAN
hardware tag and copy MTE tags and their page/folio state. The user
variant also maintains the dcache-clean state needed for later
icache/dcache synchronization. They queue the actual source page when
either the data or MTE-tag copy fails; the latter failure has no
copy_mc_to_kernel() residual from which to derive a PFN. The raw fast
path would bypass these operations.

Could we separate raw-range batching from ARCH_HAS_COPY_MC with an
explicit opt-in, for example ARCH_HAS_COPY_MC_BATCH? The Kconfig help
should state that selecting it requires the architecture's per-page
helpers to have no additional semantics beyond the raw copy, KMSAN
metadata and residual-based source-page queueing. That description is
only about raw-range equivalence; the ordinary copy_mc_to_kernel()
contract remains unchanged.

copy_mc_can_batch() would then check ARCH_HAS_COPY_MC_BATCH instead of
ARCH_HAS_COPY_MC. x86-64 and ppc64 can select the new symbol alongside
ARCH_HAS_COPY_MC, preserving the fast path covered by this series.
Other architectures retain your range helpers and caller conversions,
but take their existing per-page fallback. No arm64 exclusion is needed
for raw batching. The range-order change and its failure-order effects
remain a separate review item; this opt-in only prevents bypassing the
architecture helpers.

This seems preferable to making arm64 disable PREEMPTION or dropping
the generic range work, and leaves room for a future arm64 range helper
that handles its tag/cache/failure semantics explicitly. x86-64 and
ppc64 would retain responsibility for validating their respective raw
fast paths; arm64 would validate the per-page fallback.

Would that split work for v5? I think the selector and the x86/ppc
selections belong in this series, so that adding a new ARCH_HAS_COPY_MC
architecture cannot silently opt into raw batching. If you prefer a
different ownership or ordering for the prerequisite, please let me
know so we do not post competing versions.

Thanks,
Jiangtian

