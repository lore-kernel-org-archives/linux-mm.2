Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5FAFE606A68C
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9kPSTcX
Received: by kanga.kvack.org (Postfix)
	id 82B336B05E5; Wed, 30 Dec 2026 14:47:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7FBDC6B05E6; Wed, 30 Dec 2026 14:47:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6EAB56B05E7; Wed, 30 Dec 2026 14:47:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 380156B05E5
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:47:48 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7F902160BCA
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:47:47 +0000 (UTC)
X-FDA: 85601684574.06.CEFAFC2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id DA94B1C000B
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:47:45 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=h9kPSTcX;
	spf=pass (imf18.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798660066;
	b=CUW/adCYVEI+S9JtiKwB9Js6P+oNpkm0d9ps2Bahk5i1E+ktSeKTEuFfRbyj3AxbVeI/at
	LJjdBfCB92foH1411wy98BTa47pighIpIeM0AygQOkWJ5tKfQRC+BQFnehZG+OK/6U5nAN
	UxKuosEvg9PTiux/J3GSjguF0bU2ac0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798660066;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PT/wbfVWhlbQbl5mIflAneArbSLF3EWdNFTa51Wvxio=;
	b=itGQ9yG+yjWiWJYf7Bqm+mP/tnp7Sgw9+Kz4sJZkt+KTvNhj+V8q9xpHCyIr0FBo7gDnU/
	8nZ8aOnkZGg3xJg5BIPrgYuWi1ylkbKNMpNr9rtHwPn8O39if1POZapfcYhMmDEdqpeFWg
	AUuwSSLQ7YC2ZJcnmVmCbWFbRMPteeQ=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=h9kPSTcX;
	spf=pass (imf18.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 73E8860D18;
	Wed, 30 Dec 2026 19:47:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AC701F000DC;
	Wed, 30 Dec 2026 19:47:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660065;
	bh=PT/wbfVWhlbQbl5mIflAneArbSLF3EWdNFTa51Wvxio=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=h9kPSTcXmkR+y+b0uhCx2scdMbhjt/mvwQZB3W4D6mlNHvOmtg0OYdlx1gyeOX9ts
	 fCh/TLX0jo5DUYH5mw35y10lNmDDqJyXqYlUdsPq8q/mb7P3OShBTcYgrWhXx9oolw
	 pZ+GHfI608sEweuaba86ldUKbpVGMLJmoy+cDOquW0n3i8HKj9xdYnUh/mCEHvSceI
	 c4Sa1Eyidfq/nJo3DeyzG/k087KnprbL6Ekd5gHUXpWbBX/YB5QFufVo6y6rvA8O6F
	 vP4nAVh/Y/SggLJ4wjglwiOs03hxNVaNXO6yP9LhfBgOHvQkrEq65WZq4oQRn3WIHd
	 lsrwHo8ztVIWg==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:45 +0200
Subject: [PATCH 31/39] mm/migrate: don't export folio_mc_copy() to modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-31-2b0dde337b57@kernel.org>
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
X-Stat-Signature: ea6t9qk4sjabpiza1gjqrd7h8jgizbra
X-Rspam-User:
X-Rspamd-Queue-Id: DA94B1C000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798660065-559344
X-HE-Meta: U2FsdGVkX1/FPUKKPfR9nbVTPixnIvF6T93VD+nbGbRwdHKz/s8GUOVUNc+IBbXcTyfF2WzrXacTCYnFkGfOFkflmBEe06qwsuWsDvHZ+iaYfQjNM1Z1TR17eKAcHwKWfFLJX1/3yJq2vgIWkkudzG95PHalbXAhHlZWLBEJGHvhoqrXlAZiM0OnkQkpzfSO57gUPujPSrlu7oTJ5B4VKYlwvnKOHG/HCGjAkurWhF23zM2tEXWFmtdIbLzLXNFpG39TdqcxsC5O3RiLJVdpfZSoQb9+f7pfvQrx7WvgJCgGjF6D+SN4Z11+sMEVxHYx0mMkCZbTo9sNFKsn1JY8HolpCPmJ6y+VjarSsUbrLSxMwCpjJqvfr825WNfdlRuwmY4dqrUZiZ033E94u1YjbJFnfukquwcFIHoInv/g+14M90kJo865XVTx0kcrJifL9FFP4Sdc7ErD3zBhJIYWeH6MWKaCeO+iHHIZXSuwo7of43ZYd3Vhw/7FQHKeB5DdsTLchCyyiMKyuCJhC9hJKt5/sykQlmcfcfbW9G/F3jhW0rerkilPjcMVjwwilkBCmrw7XeA2LPbnSlenmDveBoeF9ATzQ9nm4sUYxB1n+WtZGOVGE5GUWuuzuxpiLVGCcYlQtIKS79RYX6DuHsPZfpKVoQex0IoNU9Kyu6pULTwgvqif+asUOGVYOdpNmzKCKy7AoJGVU+1fcURRRg5L/lLpm7tAFpnMVutChM9vaAHTUyij7qOxxG+EBkZGGeJu+vYjMpSrNX1A2feLhdGrXDmqzzMGHPZMb4mjWyGIvgunSh2TVwlX1lkG6vsKqBk1utg2JUH4p7x/a5FwMmHUb6oE4hLKuuFCO0g3NmjPJIhB+zlQ45431SV9856Ce8wj969AggeQaGX3fzsZFRErvzFv4WdBTtRSoae5o2YAQzWiTy7mJVcQ514sXjSAQOG7YRE9CDVx4tR0ib4Hs/J
 +qLvNa7q
 iX6dI9bHvyNor/ev/55YhdgcW+wKKSJf8O0jzOFp9e2S4OmqWX/GQ9RxGT6E6xymLxPwfCfh58bnY2BegW9ZtYz+NCctbKLk0x13GUermKe1bhZGeaPyYy8kQKJmapaDaLX0Dy4++ADvvPQIyH0ktj4NYlqLpitAAmBQBADleECeucu2Y/V3ZhIX9FMNDBw8kMIXJe8aQnf1NMZQd6JNUn+htRYtdSkw6rIzLOmIsMku8er1bmVATbIM873oGLrMs68gCberqawQmRqBwHQ/VyjgDylz/j2/M9AzxVgvYl42AKQA20fYeIHbYUt5BuHunUSc5fYc0saNIiycybm9vMJpC4zG/RA6MoYeyKPdl5f0Rvi4bhtEAIK4HjjXjme6v/vckByj/VNfMhIlFSAs5XHbaCylKICuas3Q7FN1lfRPSl2N68DrlUVSQ9NrEb5uOrG8lkxePo223CQgF+Gab1qfTVxHpNHS84esGXVD4PHyVWalrwn9PpySLDqArUmTauk3zRMOfIrG6b4r1kNr+yKyP2rxSDupQtLrMDkj75UtZccg9PlFQ5n7pTOTqvp53qwQTWlQx9AW7Gt4dWytS2kdHYQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No in-tree module has ever used folio_mc_copy().

Remove EXPORT_SYMBOL(folio_mc_copy).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/util.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/util.c b/mm/util.c
index 8073af6708fbc..5e40f83966c69 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -789,7 +789,6 @@ int folio_mc_copy(struct folio *dst, struct folio *src)
 
 	return 0;
 }
-EXPORT_SYMBOL(folio_mc_copy);
 
 int sysctl_overcommit_memory __read_mostly = OVERCOMMIT_GUESS;
 static int sysctl_overcommit_ratio __read_mostly = 50;

-- 
2.53.0


