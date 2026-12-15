Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2635606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 15:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fflZVD7d
Received: by kanga.kvack.org (Postfix)
	id C68296B05B9; Tue, 15 Dec 2026 10:48:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C3E046B05BA; Tue, 15 Dec 2026 10:48:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B541C6B05BB; Tue, 15 Dec 2026 10:48:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4F57C6B05B9
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:48:21 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 985B4A0934
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:48:20 +0000 (UTC)
X-FDA: 85546649160.11.2254100
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id CA6814000E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:48:18 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fflZVD7d;
	spf=pass (imf04.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797349698;
	b=Ccgz76IUK65phPNofF2TV9vqMarB56uW7YHzONHmPIW9dNAdtRL9WVBr1WGd2M/LXGbSJs
	2Zmu0Cp1bkQ8phPybW4XN+xZvsJsaCQ/MQkh6xD5sbBInEDpOYb4kywCisml+ndV9stMAm
	ulO85QZD015OSVDxO9Y17wu9qtAuv8g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797349698;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=22/HFWXIb05kRFyBvu+vfxd/jFSmwB5o3U90z4Q93Vc=;
	b=h02zweTISv6OXGhPDWCuogsqZJ9srrsT9tVF0QLHc3bP4/ZhAX+EUyEdT/9AsWHDIyFmor
	yM7sZlNlrdFN2mtg/8OvVNswqlA2VWkhe0TxRnw/ZCUIiGYBPROz6vkmTemKa/4X+2+pQj
	nfnCuBpHNstgBiegzm+fG1jw7AIr9jE=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fflZVD7d;
	spf=pass (imf04.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2718D43696;
	Tue, 15 Dec 2026 15:48:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 099B71F00936;
	Tue, 15 Dec 2026 15:48:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797349698;
	bh=22/HFWXIb05kRFyBvu+vfxd/jFSmwB5o3U90z4Q93Vc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fflZVD7dZSgG3OA+oNmSts4N1gJNZf8PMMYuhlmfzdjBcNSPjVDZJDW7eTd1ba9yt
	 9X4mvZbvS5u/xKY656Hw/jIOT9IzmSSRvllEcIGT32U5uB9FTz4goRsB0I1HuS7+xn
	 FGTec7oYGtJaA6FWsLIE0MJSzs/F9m22FjljfIL/eC4nRrKRmoDLzKukGHa3A6J/dV
	 8NG0QTeZIB7iGID+M0dL0w0B1WhkhWjR0hKe67OMkRMB7RcrF1cIofkA7k7QfnLT4J
	 BLVcsKjCqiYTyffMNRGiSLeVOO4vZKVvsD1u+QyTLT3HxCB837EvI+a+5ty5oMWVnf
	 lpkj2BwBM2KwQ==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 15 Dec 2026 15:47:38 +0000
Subject: [PATCH 4/4] mm/madvise: stop MADV_GUARD_INSTALL on a fatal signal
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-some-more-ai-fixes-v1-4-e6449ef993cc@kernel.org>
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
In-Reply-To: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, 
 =?utf-8?q?J=C3=A9r=C3=B4me_Glisse?= <jglisse@redhat.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1020; i=ljs@kernel.org;
 h=from:subject:message-id; bh=HxJwIcRSvTsgleGq4QmmZDnfKhHO5ZbS0FUB5E8jqLc=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLIVE2WPHRLySr47s7v47YfvsXaT0isK99lPmPDPoYNn9
 S65deFLOkpZGMS4GGTFFFmefxHfHyQSNq/zgr8bzBxWJpAhDFycAjARuYmMDPN9/vwV4HAyWLn9
 w5c962qDXJ/cedvNu6j0S8n8fTz3XzozMpyRuNRSqPIoaXv0DW4/ydViMvd2vw4VTTl+Xb9a9vC
 BNh4A
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspam-User:
X-Rspamd-Queue-Id: CA6814000E
X-Rspamd-Server: rspam03
X-Stat-Signature: qsabczzh5pg6i8t4mruj3ckymynwt3eg
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797349698-337920
X-HE-Meta: U2FsdGVkX1/gCugoPxSgcbdm20lzxIi+T0nOzusJRiwrkJzgTRtQ6pSySwms3zsyuJsjvetY92Yrt4/uFkA0QLkWpoKU7f2o2NV6n4aVBt1469WejXLpiJ7+74Yl5xZf52Q7i6y2zw+yBGlkVIc5TYNhaV0IslZegXeyLxocYrO+qzh8h+PdkmaYJm0uocpX3/aOC2RosoFtFkUslKXW5h78plB6///GejFrMa2PDWuOi94U4D+gulYph04YQNdyJ0cdP7ezb6g3z21nt3NwYwGcpGAZWmDft/LsokrGKKnnS1DIVSCo/ymNBDWpcTKQ/Le5GKsfc6B3x6zq86CInH8c+Rdif7ZwqrTpqxUlsGspTWDqFBddW9MuIu+mPvUpdIeb5CclAujZn7TORngoNinWBwuTMClR3x8wEcIQx4IX+hzKAW93vkX/kF5D0aaFm46YE19ncDr0Y/zWKVXlU+/Ne6rZjEkqGK0nOaXYIvWp5mk4tn4roET6yBfWvcK7XdI/UxTqCefyX4Htpa0A2+bfoyHiBHMYvKiyPZGW0l90PN8+kzNP0HHk6oz51illGD3izh9Qjb9jth/qywtNpR4cdSPbdRAAgiPAf4t2yU9Qh7lCGP4i7U02a/GwBjasmRudkauqTPHsndON6h+CWsbTSLSBPXSLiIuIMyH68H/2UHivH2/tKl+DrWFYzwjtA8FjCSYIB6DoTxQJSW14QuI47DGyb+9pXAB5zVmdP330hoxV+1/M48GxYfcyphoxoyMtUpEVpGNXfox8UwONC1OtUhYQJH4il2v4pywzUl8XEeA5izi9n0/9CCUjC5eAYXHNZD8Vo7SELNtSsnnX6xTDEJArh8AsuY+ii/h9iyGHI5o2Fpf9AZBCF1M9vAgBtV/wwhhuT3xVfqoi6cFgGIP3fsBWPh7ozs3Ng9vv6Wp0L3X+yQWBVU95bIrQthUpqmYt+Xv2P9QH4YSkMZb
 Ah5zMsTe
 kzXta1UmvLYoQ94/4lOWdR3m3UiVmrREmPZIXxaC9NDZLv/g49bvzLzeLz2/IssLieOv6pFp+kpPWxVk0WibFB3tMEwpLwZQOEKAV29xhc9uzkps2kuwUa/1Cj5ZX7ePmY9B1SX6dZG+1MiWbGErFeSTPPU8o7oRbpXGkxr7cXn1I53Oys8ak0csh/oEMV0Z+ds9NLwrI6y7/vEzvKH5TnJ2Ro1nSazGVs4A/PGx6CeEINQ3OWiGKPLvL8rZQIqdnfiGu5KvlvuIpbrposurfAhF4UdoVvMRgveMNWSl84PS8TRJDzGEPY4HHjk0RwDwYbm97Aa9iLOcuSMwP9b2BnbYXsFM5RQfUQcpT7lGQr59DsZKuL2drmpuUpTeqIk19qaLzRM9ZBqTGBUF7fCqLKP5gRVzzcuPkg7Ld3n0xxGwkx7HUIeKZdLuwo2tUmcxe5eSkGB7EOWHNcOXi4+bRAozb8hDxAimSfTji6Z8mTe/y0D3c0CRK5U5Ljbn2cup8+4SYUZXJtdTuYts=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

madvise_guard_install() walks its whole range in one go, allocating a
PTE table for every empty PMD entry, and nothing in the walk checks for
a signal. A killed task therefore populates page tables for the entire
range before it can exit.

Bail out of the walk at each PMD entry if a fatal signal is pending.

Fixes: 662df3e5c376 ("mm: madvise: implement lightweight guard page mechanism")
Signed-off-by: Chris Mason <mason@kernel.org>
[ ljs: trim commit message ]
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 mm/madvise.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/madvise.c b/mm/madvise.c
index d59d1ef7581c..1a204d907d6a 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -1113,6 +1113,9 @@ static int guard_install_pmd_entry(pmd_t *pmd, unsigned long addr,
 {
 	pmd_t pmdval = pmdp_get(pmd);
 
+	if (fatal_signal_pending(current))
+		return -EINTR;
+
 	/* If huge return >0 so we abort the operation + zap. */
 	return pmd_trans_huge(pmdval);
 }

-- 
2.56.1


