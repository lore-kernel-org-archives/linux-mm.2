Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5D174606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 15:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TffQVxEm
Received: by kanga.kvack.org (Postfix)
	id 783FD6B05B5; Tue, 15 Dec 2026 10:48:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 734776B05B6; Tue, 15 Dec 2026 10:48:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 64AB46B05B7; Tue, 15 Dec 2026 10:48:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 3BC646B05B5
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:48:06 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8CED3A07CB
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:48:05 +0000 (UTC)
X-FDA: 85546648530.30.000BBF4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id B162B1A0012
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:48:03 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TffQVxEm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797349683;
	b=w7ZG+BmSNl8jgffYB9cNRD4ItorzMJe54iXo/wYFXSELpZyMQpPqudR+UxStdIPRqKLKAB
	vyUpNvxyGlfftPnIK02JKlfuriHT27Kmd1GHha9DKrLPrSOA5a2aEQ3sgh2c4aoOC7UD+T
	nQzKKFaobmnrttRb5Mi2+z4+0JlAVGM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797349683;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nxGpWquVMxvxlh6arzjwJpJMopzB6JyQ+UKSQCs9214=;
	b=hn4wjdt40ftOJ+akLIWL6tvQPITAsdhcnuAXXZUK5IWxWrYMt+oj/VZFtT8Fki+GiZQeQU
	sXlgL1p6NAjSOhBh9mr9gBkcrwAGLx82BwSXRgwi8VWCf7TgqABuaq7ff5b6OnSZWlUHEg
	PfTpJo8fXVzeHO6KPIMQgrRJL/hRZ4g=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TffQVxEm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 14EE140580;
	Tue, 15 Dec 2026 15:48:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E0DE1F00936;
	Tue, 15 Dec 2026 15:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797349683;
	bh=nxGpWquVMxvxlh6arzjwJpJMopzB6JyQ+UKSQCs9214=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TffQVxEmhRByO7ivHZQ/0dzbFzAlbh6eizmKtkvQKDOwcAixzdDNuU0m1m3xp6foK
	 oQXKGDJj4adwDFN/UZtoJmNCbfL2MR+SnuvNwuws3loTtqblPB7GgqImYa23lVl6Xd
	 Pjn44CdkwzPSJSgkVM1Ri6wuYI+9siQJXzVU5d0JfaPG+zSwUE8i707TJS+huFKnVv
	 Lo53hXdt4TUfz8kW4HPK16WRWrhS67Nm6x2V1dCXz1z5LBmrtYwuaSHYuD2WWUZ+EF
	 r9Xdor/QvGkBtvWmkwwXJsJV+xL9oXV0J01Eqf6QMfDeC4bWFuJ4g34gpu/UpvWOdz
	 ivFKwUCrCnVJg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 15 Dec 2026 15:47:36 +0000
Subject: [PATCH 2/4] mm/mlock: don't mlock ZONE_DEVICE folios
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-some-more-ai-fixes-v1-2-e6449ef993cc@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1330; i=ljs@kernel.org;
 h=from:subject:message-id; bh=cc9uImXyIsw2Kxall6GRBZLSlipoRBW7gg/aYi6qoCU=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLIVE2X2dS3RUrEIWccx2y+yQtLwXGa/SruBwdEo4fsfx
 JmcXRQ6SlkYxLgYZMUUWZ5/Ed8fJBI2r/OCvxvMHFYmkCEMXJwCMJEjGxkZ+p/f5zKYcqjxJpNE
 jOL5wI+Xz67Nfnum7aXv3B1G1xbN4mZkWGL8clG41vJvMS5bVugGxVe//deavMv5Rv/Mv5mPmE/
 f5QcA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: B162B1A0012
X-Stat-Signature: hxscnqzihjted6hi4e4ib85tjznxteh6
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797349683-329060
X-HE-Meta: U2FsdGVkX18im7LhN1Tquq0q1ftZr8v+llQfYc+TioUx5MoPyrFYyY6Zn05SgeKwvP6JFWR2JeobA3Su1+cCIuptOWmCBlAw/IjDzezPwR94YTwTG/b59N+IC0dWqHAc/3htQsU1BQx423EhWTR7rfiCKZehh7IIKJCtlyMspLhe8WTk3EmdhHpnCwZHPF5vlAoHkp+o/362O53oLp5T1QQtrVtjig+wMBxfgXywIrC9WhRoWxklsILm+N72luikUKHu8k3HAA4UgFoxAEzDJBPL4Q//E4N4CHgACDQkaYS6vn0QV9xPWR0XA0yZFOGyMbnaGHJ6javpBnSrsOQ4OLnZ4MjbAqrgdpdFKMCxtEuGrbS1JS1D4/0f0rQ7P+nPBViKMxmDoNEV+Sj+8Xjoc5o9OOEF13aq+8w4cD2Jq0UuHPWt9Asu2nNok5PHIV0fh+Xtd+pruedO+7Xf2ffIaemHEiQmA15Wde/wqLIZm6VpxmkdiSQ3CdHkdwH9o3TQTnSGJarv3A6RyqiGiI4uiGZMflbO7a/tCbs9E6Zxvx0O9YcLb++7e1hYjvPxwykiayiChmiLLxxvixWYcJmlA7KK7PfVmv42fmQtjhps9wkxylBhMArr1KfvzxNz2eML2G75/IH33Dl54GbOMdU7qoswBjXP8K7hugPM5YjjuwAmcyhpWIpCgW0RyAoxUBiJbhF0SBHfG7pHTaFgHAX/7/0bYc1Z/i2nANPO1MflOIt3lUxohjZnL36rfXMIEhK8ryRb15+g4EALfufX5urP0Q1iaIUSk5kYPJEpQFU27iuBwI+0FJxYRPs9cULciAo9e0tRNwlnEZ/LJqwVcWf09ZpnQ9nxCmhXy52zKNa626ZH9w1jWrlEJiBB+6hXRUyXOEFM2cEMWgAzvftg6HRFjey0aNLUV3GBh7iSlqxmjh6ky0MXcPbnxaET9jacAxkVODWJ6k22joC1bSpwnuO
 GPrpB/j8
 Bau2Fut3m6hmG2fbIPhTjkQJrE73c3+lSLAyrhCBiA493gSV1ti3FY2g/ypEAaG2TZN4ANP7lavVpsR+legxjtbO4PKSZEhmn4c/fx4JiK/3FuvWmEWNrN7bpgCREECqs+cekk0HaYFr4GbD/qCIByf0Kp6HxbZC/P4zaupCDh581yyldhv+UpRoTTAG1/ID3LoP7yDQONLfw9BK0pZJ3dgssb2HRHuxQSSb56SV//keIZhLBw3yBV4QkZjIWGmge1ktopUXHg2C+lM+tOEoqf2WCy1y5PxyWb5IRVtqNLvE6RK+HK+Kftj3udufGS1ketz5HVIdM/2mhkafTbtd14/WD0tla3QgRZvQzNipB6zbVNk3+B8tL+glc1ec0YiuFHOTntN4Y8Lyap3RDvO/xqz5Ql8wUnCjUCiOGKxpT9tVBJqKXq7BsRYSLm9rBaBNLMTWigrfHhL7TsaJiF3Gq7EXwethiAabXbJhFTdYB/nTPSItzdv7xZhAgxD+Voqvumr+dx4g+z70WYSM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

mlock_pte_range() skips device-private entries and ZONE_DEVICE folios
for both mlock() and munlock(), but mlock_vma_folio() only checks
VMA_LOCKED_BIT.

So when a folio in an mlocked VMA is migrated to device memory,
remove_migration_pte() mlocks the device folio via rmap and nothing ever
munlocks it, leaving NR_MLOCK too high.

Fix this by skipping ZONE_DEVICE folios in mlock_vma_folio() too.

Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
Fixes: 3218f8712d6b ("mm: handling Non-LRU pages returned by vm_normal_pages")
Signed-off-by: Chris Mason <mason@kernel.org>
[ ljs: drop documentation change, trim commit message ]
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 mm/internal.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/internal.h b/mm/internal.h
index 7f360bb2b6ab..823b35ab638c 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -1008,7 +1008,8 @@ void mlock_folio(struct folio *folio);
 static inline void mlock_vma_folio(struct folio *folio,
 				struct vm_area_struct *vma)
 {
-	if (vma_test(vma, VMA_LOCKED_BIT))
+	/* As with mlock_pte_range(), ZONE_DEVICE folios are never mlocked. */
+	if (vma_test(vma, VMA_LOCKED_BIT) && !folio_is_zone_device(folio))
 		mlock_folio(folio);
 }
 

-- 
2.56.1


