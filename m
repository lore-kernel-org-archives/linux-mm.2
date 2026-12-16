Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2F67606A320
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 17:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqIsPOOG
Received: by kanga.kvack.org (Postfix)
	id 78F786B05C1; Wed, 16 Dec 2026 12:52:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 73FE76B05C3; Wed, 16 Dec 2026 12:52:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6565A6B05C4; Wed, 16 Dec 2026 12:52:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E37BE6B05C1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:52:33 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E5D2A1C3DA2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:52:31 +0000 (UTC)
X-FDA: 85550590902.03.10573A5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 158FF10000A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:52:29 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UqIsPOOG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797443550;
	b=2JoneYVmPTUpnCTgDdJxSsapVQ4LNA8r4D4BAnc14fNnPxg4uwDzkngqskY58vn/xm/B1Z
	0dmLhP0k53JY6Qn4bp5eB0BRJVquBRxDezlqskWaJCZMwTtJ/pb9KLxxU4QYd0K/okzWZk
	fgbvrppwVuEh8XRvI85JMQ5hCwP7gic=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797443550;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jcww8lAsZ31ZAGwt1F8S7/fTQYzavawmdnU9AQE6zPY=;
	b=LtRJ+L/ZbEE4FEyeSwQO8HLcir50OwbMe8Nx1hVZdzq/weSQOReC/K55hNLeFkb6GsndLF
	ZeONzs4Lw5egpY6emRWYccMi+tlGp16TnZf605qqc5gUcco19/7quY5X6fczIW6kxCAJ83
	gG1t776KMh56//e9j7Kw34DNsecxyN8=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UqIsPOOG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 779A345725;
	Wed, 16 Dec 2026 17:52:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4DAF1F01565;
	Wed, 16 Dec 2026 17:52:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443548;
	bh=jcww8lAsZ31ZAGwt1F8S7/fTQYzavawmdnU9AQE6zPY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UqIsPOOGVIuJk41ScB4Czdy6nCgZ6W1EYs/UuE9hXSkonEyVDfb74bLbO01piR7va
	 2vKbegeWDQK6VAwQZnLqaRSH+3QPes33NpiOMTCyWaJghc42weEphwKshLwfJ0e6Xe
	 igBRmnguZhNiFFsP9jaDgPe/ZoFf1pIEbHDFM42hwMugHBR0jUSihyFRPbfMyJ1VkY
	 g/gi247Qzlcjw8M/EYKYrD/fibBhNyxVEmBMHJDzdszZILVb/BeUMhYRHdw5kg0Bxz
	 zypiWdLGNDenVbBKz9Sc/UwRvWiTDemHqjCf1qONiw/sT8xfKhUTm9ildakh1Mxcnf
	 n4X0wBPPOuZnw==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Wed, 16 Dec 2026 17:52:04 +0000
Subject: [PATCH v2 2/4] mm/mlock: don't mlock ZONE_DEVICE folios
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-some-more-ai-fixes-v2-2-547e9a8dd805@kernel.org>
References: <20261216-some-more-ai-fixes-v2-0-547e9a8dd805@kernel.org>
In-Reply-To: <20261216-some-more-ai-fixes-v2-0-547e9a8dd805@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2040; i=ljs@kernel.org;
 h=from:subject:message-id; bh=AsMbZMkXpljEZLCrzBdpUC74ivLoFqZbdIajmmWdGCA=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLKVzp/8V+LDk7DZSvKGQMQci2iv+u6A/atk0tKiVx5m/
 ROnW/6oo5SFQYyLQVZMkeX5F/H9QSJh8zov+LvBzGFlAhnCwMUpABNZ+Izhf55UjgnfSnMPgdP5
 MYfV7p4Iu3ro0LfnZ55eNbBbev3MfzeG/2lWXK58YkGLbN0yYpkWtK3fsnFyj/T+P7P33jS6qzy
 vmQ8A
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Queue-Id: 158FF10000A
X-Stat-Signature: 644yoap8q8gaxgr9ijsmfz58j31m7dje
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797443549-618723
X-HE-Meta: U2FsdGVkX19gtZDFcZntnQ38ZjQQmz5iXO92ON+skbKW6c3lT6XTzwwoiLP+uHuJa937Sod+HLvxQfZg6PtP5lfvL4plg5n8x01iMM6E+sowfH0Bt9ot2gmMqZI2746fiqI/FM7D0jF76UhYxuYGV6VBuXKavHdkoXW+akoON53Vi4gLMGHURrbJn+XXT7zlrNpmk15EOEKcZDEkWJwLFiyzTsNgjm2SuIlyrHpAMxkoIoM2FgC+vB9DoBd8tq8qy+2T9LUesBWBgdJT2KviwHU5459YF5ZvnSc81TRul34lwulFuSVEdRwzRD9uH9mc4NGKBbjCM0GVOehfx+sFh2LK/0hbgsqCYYv6HqFoE41nA3AlLaoLXPWU/yfedQR2iHvGgnsxKcQTW/Vj+0Q1PJT0oqQNeMwA+ka4YA/ReRyak2OPoMhsMaZGIQqcJuFeylszaedxCHAVj6NYbRe2FmQ1rpkHCOntT9iNQTfOHkiYC0xQteQf9ckTW2orqxNuXBr/GzahvNOQ6ekrlQuL5U702G9su30wlvRjjkFoUPwdn7CuA3/LWETF3wnazGchY5rzBKFiT88Clp4K3jJ9Y1iNlD6oSbsXtypX/4bgg9dWxcJZXw1quswkfDCrcCUS0j8bkoAiGOLI7FXQbbYEElLDp2+EZTiq/9AiP6fWaaR3Q+5ZFibO0PtFqR4czg2h/5O6kuY6VIAwEkewonwOf7CHY4aLJPwk0p/AxTYm1iYXAxJFO8n8vXvRyYLz5EXGUbMkmIY4LOJNhppnDyaMW13pqtyRSVrVsk8btnnPNaEfldizSIORV+tL5gE8fHbY1Nq+Zv0QtHA82TR3kt5DnZCUnfEG5WOvEMYzpzb2fJ6pW7pvI+0Z9H2xVtV5N2FqFGUzirNi9zRlXQwRMzd+FbJ0U2i2CJc9TqkHMb2goKrs0jx6ol1O4yCFYtxqYPikHOaX2ZvprS+Beb7mW8t
 07bSt1rk
 2u2ZKo5C1pw+aMGHp47peU4s1FE4IIC4X9d8vtSSVBKz0IQIcYJcxGnUP9fbHIFpKV7ewq4vHcbk5NITTfSfJJXgfnT1LzEM1rf9YTQQlGt+/YuTwnI8fJuVWQlQzWGjxYKzLRwDz63fa//Fs11T5nR7Gd0tuKVR3X66Dkf3ZznLEtgLC+0iqW0ifrEsgVE5/worNbB+JWAlEp7ni+Q161nOPiFYjdOPlFY5XP+iUvFUCudrMpf6sy9Ip/pIGJVh0ZInhDA+KqkMElAVS0ReJudTzvqPcmLqOvWrMwyU247J1+h2FCrg48uPQ7sQGBz1GTkUIdRpg/6qJbSuSvNz9Cvn4BiaLu8UykAfcIqXaYqxbxJK05e2BYf3rHgtVvCtPOzhu3diqLcAxgoyg7DkIlSS/6NMVSD/GxlziPnZxY+49F+AHPgIUfASUq3KhYJ+c1T1W7mQlcisTeK274gLt4hQeRbAKZEGSatjQhNFTQ6ftJiDOVZpKH5JGtpSTdUHNZO3lguQpH7z1+DDxWJPbOFTzlUF/knq8Cd6i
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

Do the same in munlock_vma_folio(), which otherwise takes a reference on
a device folio to queue it on the per-CPU mlock batch, so it is not freed
until that batch is drained.

Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
Fixes: 3218f8712d6b ("mm: handling Non-LRU pages returned by vm_normal_pages")
Signed-off-by: Chris Mason <mason@kernel.org>
[ ljs: drop documentation change, trim commit message, skip munlock too ]
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Alistair Popple <apopple@nvidia.com>
---
 mm/internal.h | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/mm/internal.h b/mm/internal.h
index 7f360bb2b6ab..49eda779439a 100644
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
 
@@ -1030,7 +1031,8 @@ static inline void munlock_vma_folio(struct folio *folio,
 	 * mlock_vma_pages_range(). An unmap racing with the walk must still
 	 * munlock folios the walk has already counted.
 	 */
-	if (unlikely(vma_test_any_mask(vma, VMA_LOCKED_MASK)))
+	if (unlikely(vma_test_any_mask(vma, VMA_LOCKED_MASK)) &&
+	    !folio_is_zone_device(folio))
 		munlock_folio(folio);
 }
 

-- 
2.56.1


