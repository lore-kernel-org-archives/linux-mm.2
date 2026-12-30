Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E314606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOmVqcVN
Received: by kanga.kvack.org (Postfix)
	id 8C27B6B05ED; Wed, 30 Dec 2026 14:48:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 874096B05EE; Wed, 30 Dec 2026 14:48:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 73A606B05EF; Wed, 30 Dec 2026 14:48:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D3BE16B05ED
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:48:14 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 580554019A
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:48:04 +0000 (UTC)
X-FDA: 85601685288.24.A33A46D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 8BC15A000B
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:48:02 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GOmVqcVN;
	spf=pass (imf25.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798660082;
	b=Ad6A2LGCXdB4CHCLVniOboCu4BOTOUpOXeBaa2Bb2nWyOHOWPvJuH2MDKZS+OVnNuJwRQi
	wG5Bea9iAKBdBfTbiAXeTTveCNZLFFvSMwQ7H6M2DZUTrODOIffNPAXBELGdD+a+gu/wg1
	9C/nv3vq/NkpKGu/XtB8tSCrnUeaUk0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798660082;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WPHGwiNlRCX85c3222J0eVAIwiuKATDF/wgLDUN0eNA=;
	b=L1AhqFFM/RKMk4isdbbJPr0FKodefAw9/wNyTpdu5O6zDhMz7eb9eWNeS8h1sY5x4wwCdB
	3PHDH70mLb+rGKAljXb2Ajw2yhakawHnHuw8lDenUQnt8AkYvxTgD6z66wAhNbbTTka8cM
	9HxXc1L3aROhSeHi4X22EutOYILrqms=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GOmVqcVN;
	spf=pass (imf25.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BFE704174D;
	Wed, 30 Dec 2026 19:48:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBC731F000DA;
	Wed, 30 Dec 2026 19:47:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660081;
	bh=WPHGwiNlRCX85c3222J0eVAIwiuKATDF/wgLDUN0eNA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GOmVqcVNaJ5ZuDSKDx4SUEkyxoQZ93i7Wv7JXJpohTx4i/6yxAZ2VWLtXuGfen/Yc
	 yLmSzgqJ1No1tKn+JwEIaRi1JNZESC/yIsF1FqGDBbjI8iRJR+1ZLZMDD/+yXqm5n3
	 0aGUDhB/cxnQhiCPnd53Or7TTmLy0nWSFn+w1mER7qA8dgEPWpOiIlr5xU0YBXjZhz
	 8gVRNAhn0efEtU44P5TlwxhZEOJpB225HRtpZYoFEyZpHiZh6J7x9R3QzFYc1U9uMj
	 y+atyOiorg/uqVX4YRvR/T3oAOQe4E2QXnZQ+8d39e6+x6KeTjJ4/hId7AduZNbON5
	 YnHfmKblyqc5g==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:47 +0200
Subject: [PATCH 33/39] mm/migrate: don't export folio_migrate_mapping() to
 modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-33-2b0dde337b57@kernel.org>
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
X-Stat-Signature: hnyuhz9d3ezd5dh9jp95fu3et8f9xmhf
X-Rspam-User:
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8BC15A000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1798660082-266243
X-HE-Meta: U2FsdGVkX1/TRqIweoO5jewIDdZ98+Tn8hjf8gAtJph80vMf8+35vVKuKi6wkdUCbnxpSgRn6WXl+DHpyPAsarS3zUfqPWKM+dcO5qA8Qll/k3hKX2McySIuLLD//U1HSApvuDAtV1PZ7eJL94JhbTsAPmq7N5dABkpZxl2GjpccFgfdbBvx6fJNjeRu+EzWtDUCp4eVURSm10eBY2CB1DdcjAW2zXK7J9S9KHgp/3B1BU+9YXDKF41oVbRBNoGqFAe+UcwjPf2y5RToBepUzImGHvLLEwvLrmaKcLMy6mjuxTcczXVO9xZhAjhf9FVnCpUgEgBDvkCwySbEo9XgrrsxROrU0VgS3nKk8pj1P0MozqNEfSFVt/NRCiLAzpBpER/IFXld59dAY5S5hAXIJpIfGkkP5hfv54fyOmP/FamY0Zzo2SHpLO54f+bBkAwJphYtGccK1PQHVMCM3e9inVkRZ8VQiF1ppbzgk4x/lJLRIxWFx2A3LWucM7Jj0GcznfmbU4m/1N+cQy5TYgM8f0In9hL2WzezjYjZ9+TZtRM3WmnspiyviunUNpSJGUpcVO1vNgxb0wQGHXXREovgHYqsxlR/LnIO9Rkm2pNyHEIIWpd4qKClNki6PR+SoB0yB99LMUjAH/T5bmiNV5vk6PfSb5FtMzrqY+ta4lbJNeOXU5n0Dv73u1KNphzWK+8GOf2ZZwLMWbtyDzwhvu8X0J82iJk0maXbKCG3gbmzkZoFCL5n+/Y5RL6PwLgQwfrl15sZ9mNMWl4kJvtL9pT7Tsv2N5Q6JseK2rIHYss0vrndQkZVDlfYzRzzLqo+VPBSn4t32IjX2QacTtMRYeVfC6OwwUgDicd89gRbvx/0aWp9XEM9h8btMgkkhFW4f//1zj7JQLjmxgrgtkAwwoHbcvAeeN6ilgEno7TO54TdpCxesWny+XvfPHnZvcq3224dy59UtjKMDG8175cpbMO
 cd6ffpdu
 b3tMVb7SBPezkziyWDh0UzBLUISFkGL4f84iMZf2SF/yEqUNPRGzPSAlI8eg3E/62jTMsPOW1xgACwak6UIcTCzQDKozC35L6FTWC4D5BO2k+qF3DgfMoX6Aos5EReYXXMvfXq2cTXAq3wObmHSadsXTBH/t4M50lVpi+0vLl3Z36HMyIXV17E2HJaFXryUo0t3m6JZklsXpIpNOzeV1UNwEeqmZVaw7hZtajhRwbaSg9GiHJ0Zb5aJ+zlGRT8151MOGXt7jHO49RmtVAuzwgOyPz4O8uXKsOEsXR2YfBfeFQZqakqg+Ru/IC+1nZfSDqH+9tw5nkR+eCKJdcFjzcG7wQ0Ks+dsi8ImuEVsYEOP42mpEDiDAPRiBkUBr/mcK3PQAAYKwU3PxkfWh1aIN7PtLS6HBq/hKDVzmedHNlCC4voKZY2WqAHVxZv/2K87Eayv5g3wR+RxVabU+pMc3RRWiiRPVepCh0pxKt4uuin48JeSstHMwJofGoNzwqp5y5w49X3r9d/lctlNLnKCtLkgxHK4pnjkXiIm4W40lPji1F+JJwdFrG3ShJW7clY589V1MU7ixRaV2f+bePV8q8l97avg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No in-tree module has ever used folio_migrate_mapping().

Remove EXPORT_SYMBOL(folio_migrate_mapping).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/migrate.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/migrate.c b/mm/migrate.c
index f4d0742a721f3..398ac52f4eef9 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -785,7 +785,6 @@ int folio_migrate_mapping(struct address_space *mapping,
 
 	return __folio_migrate_mapping(mapping, newfolio, folio, expected_count);
 }
-EXPORT_SYMBOL(folio_migrate_mapping);
 
 /*
  * The expected number of remaining references is the same as that

-- 
2.53.0


