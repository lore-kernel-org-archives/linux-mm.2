Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E4057606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nuCQyD/4
Received: by kanga.kvack.org (Postfix)
	id 95CF06B05EA; Wed, 30 Dec 2026 14:47:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8E80D6B05E9; Wed, 30 Dec 2026 14:47:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 761986B05EA; Wed, 30 Dec 2026 14:47:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 39BDF6B05E8
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:47:56 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A7017160AA8
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:47:55 +0000 (UTC)
X-FDA: 85601684910.06.C62E6D8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 18A16A000B
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:47:53 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="nuCQyD/4";
	spf=pass (imf15.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798660074;
	b=b7PaZn5blOg4nx/1kkWldDb2VjuhyQbgbL+59n+16SY7Ev4uX7OkXFK/7nhDVwXX6HaAzT
	9Rk2BuEj2c+O4nomcXkOBXJFl/KD0HZH4TowuMR0i2hEGkdWaHLxCoiuBxTLw1ldjsN+7W
	pIQCgbtVh2imyY2GkZVXxSoF1kFp/F4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798660074;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RVpDjDOZEIxX9py5aVacP4ZNGamUMUXyOhA0ijJ+GUQ=;
	b=DFdm/8TR0A8Cw/NhIJ5Zv2AqdkgerLg+KqYpuYiqsJIgMHF3CVxkCp5nsf9LmwUbLFLXI5
	NUIsy9vuMM2UB9CkELFxjVfzw5i01hh8tIuggyHxO3U2bVBO0S/RTBu7BV6hh0vuUVyUf0
	wykMua9ymMHKr6V85VJMQwSXpfOljZA=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="nuCQyD/4";
	spf=pass (imf15.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AC04460CB6;
	Wed, 30 Dec 2026 19:47:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A397D1F000DA;
	Wed, 30 Dec 2026 19:47:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660073;
	bh=RVpDjDOZEIxX9py5aVacP4ZNGamUMUXyOhA0ijJ+GUQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nuCQyD/4xALMg/NuoE78Gmm+4VvyCP4p0vW4K/YdhNVzdrQwBAhbInF272iS/ZnwL
	 qR1PyHDaR6Ta+YIxj5Du8AW0N0rolQsaK2QlFOaNfS8G8ch2Dn/xABc6CEn0Mk3igs
	 rlFOna20qN3+5FhV9wJ1dUBHCHZEEMXpzq7ZwuSZDqr2CKivDuqx6chTIk+/G7xiNy
	 yfDwUHSzbGP1nz/1Vj4ikQnGKmPlqdbhgPB+vbbXcnUxhcsz0JzR6YGQ8dTFPQXG52
	 ipUUUEL9JqfoYd6vzx2r5diY0ZxDnEGbzQTzN3MVV6i4tTesC1llZ5xLHMw6RwmBtL
	 9w7S5cqLcinyg==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:46 +0200
Subject: [PATCH 32/39] mm/migrate: don't export folio_migrate_flags() to
 modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-32-2b0dde337b57@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
In-Reply-To: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
To: Alexander Potapenko <glider@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Harry Yoo <harry@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Michal Hocko <mhocko@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Vlastimil Babka <vbabka@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Dmitry Vyukov <dvyukov@google.com>, Hao Li <hao.li@linux.dev>, 
 John Hubbard <jhubbard@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Marco Elver <elver@google.com>, 
 Matthew Brost <matthew.brost@intel.com>, Mike Rapoport <rppt@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Rakie Kim <rakie.kim@sk.com>, Suren Baghdasaryan <surenb@google.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Christoph Hellwig <hch@lst.de>, cgroups@vger.kernel.org, 
 kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 18A16A000B
X-Rspam-User:
X-Stat-Signature: foy89xxp4xuo3atuzm7rygci645madm8
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798660073-703919
X-HE-Meta: U2FsdGVkX1/riWSfG35wP/NByI6v4/4C8hDjxFXUQGpAGu3gaMKYJe2qzR5PeAu6XGKvauRAOavgNBnLcrkfldpSHyxAdKqC2IE6QZynkIRLfs5R/QkDug8y3lnP2Re5LRmMYA51EXdNmKeKHubJYDZK35o3mhVGVzFhABiiBK7fmB6K1d6tKSAVCP2NtEgS7Iv0kjusQP+0IzEUnz3WbrVy/FKSrXvBJkgDCRB8F0v5r3NO2Qkxcy63022vJo2alPn41AA6fVfsOMwL2uVjJLObeqfiE8F1KtDWaj3DMyx00/GFN3TxRejSKjPJ3x2xMcqiyvQX7rVHsEBjD2Vm6fWUVFmI+BjctO/WW8HZXAw9SShpC/j7VIby87rVctAD+5+mMkpOPnNXq4HHIjAO0YWiJ5RLfaRSGu/Ta53j3c3Di/Ukyf8ifNCKzoU4gDtgchEdOMYmgIPn/fU6Un9yoY6tsuOTh4eAZUp37PhW9YSynic8PBvYrBZ4a2YYEIrQo4eiekATjr+HiJcJPiKfN/LxX/1NOq/JTI3k2sQqUhC7cHTLevK+bfWlIIXUyGxX31A4fmNF06igbhVahRgySRaPxSJogG/Tk0WLH6ck3ch1GNcZmBEeVv0kFVtlWwbqgu4nWWEcOi66iDBHvZ6bBfYzMPlFC4vpq0ioTUp+uY/qYlWnUSprc/lbAeR1iVroI/ewwPE+92/wVYw1aND9x0Z7Qxd+bEEQy1j4vcc2x+OK+FFyG7ExdtRV4Ta86N3S9Nv9RnqZxI76SWuXZQq00b4w3zGKyeU/xXZpk+cQHg9x3AKkYrMufTNBKjrPcULhOaebM+w+BD5M382C0y45HBZPmV5EoH0OMwY83/s5ru050ULSQmz4VXuJZvvR3iRAJd61MqJveHYQa+iMH4sfIRg3IkNw1NWOrr0bDKuYQqlMcze2qdMZSYzebNJaGWbYzkfHwJMxL9rCeCsjsBd
 WCf6cuc/
 Efe1rkC0+Qwt9HXskOmKw9rpJa139SwtctmDkN+rdXfL7mOeZvArGDIyIh7bBhbuhsIX/izTnOGRfG2hDC+J9YW2wgsnLWArBTCpJY0U4ua20eWDCBdC4Xnam3WF3gcYUZU4vkoA62PS3xCnnHcjByycR+/iZzBx5lfdwW6x62PfIv2aiQFQMKcV44n87JqkE9c24z4014WXrQT2xFn4vPNAMfhjTtsO8C3BiFmOUwKfH0HanY2FKWAbZHFwv0bvZfut4kzQES9x3bm7i6dnNiK9B1F0O9xNsXOIfDYSXYxxOm98NVrvw02m0qWYgl4fFIMrlNlzxJNj0rSGwpi/EbFvnTcEwmKWQuZzRMsYU/pErUoCjtj067E/pByDY+w70M7D1Y9ktku18Fzb+2YsztD3qUL9DGL0/Og/Z6pB/vyoUghgssvEADc3tRFQb4hdeDBtV6hrvejFuULhHA3ULwYz9I7h/ZlUChS2xRElkgStUsD5J5m345fs6BvC3sN4azCtRwSpNq0SPu10zAMNnrqo3OC9xVF9vAt0gO8VkvVkRZLFA2KZCwmHFHAZSrwhDdouSAE9m1j00i9rxmTV+gz021A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No in-tree module has ever used folio_migrate_flags().

Remove EXPORT_SYMBOL(folio_migrate_flags).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/migrate.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/migrate.c b/mm/migrate.c
index da41c092b19ae..f4d0742a721f3 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -915,7 +915,6 @@ void folio_migrate_flags(struct folio *newfolio, struct folio *folio)
 
 	mem_cgroup_migrate(folio, newfolio);
 }
-EXPORT_SYMBOL(folio_migrate_flags);
 
 /************************************************************
  *                    Migration functions

-- 
2.53.0


