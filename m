Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62D51606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 20:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVM3qrkY
Received: by kanga.kvack.org (Postfix)
	id 6F0236B05B5; Wed,  9 Dec 2026 15:20:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6C8296B05B7; Wed,  9 Dec 2026 15:20:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 601CA6B05B5; Wed,  9 Dec 2026 15:20:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3F25D6B05B5
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:20:58 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id CA3F5140521
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:20:57 +0000 (UTC)
X-FDA: 85525563354.05.892E1C4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 13EACC0007
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:20:55 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NVM3qrkY;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796847656;
	b=T9NEGROka2I873cPJ6EqFzMtbVgNzSbIbz2Z4E0OcygNZG9k0hqNtYzCrYiBtPkxyOY/fq
	T1C/IZe7JjzpA7qpN0eC7G/p+dG9tP66Xlqk9/2k0747Vo3J92MHBMDaTMdqxI0+k84Gjs
	eTUohlovoeSPngiCF596b4T6/lqlrWg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796847656;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Z2nY2ev4t/gnaIC6zbE9hT53ZeDv3V5UzgHmJCHA31k=;
	b=fpNQM+86M+TszdW2sQFzJJ3pMk/VYEt86avZIaaa4htXgOAYg/MtJXDLwX9bXMOM+mpGlm
	Y/AEu6zdltP2msLm7rdAE3NHmcYUOMdYbpAlSYQJHON4u4oFu7dTtlBLbnXOMB2Teo/jad
	2pouXt/WtpqgRqg0BFIBQ6czSyHMmBE=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NVM3qrkY;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 65AEE443B7;
	Wed,  9 Dec 2026 20:20:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC13A1F00936;
	Wed,  9 Dec 2026 20:20:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796847655;
	bh=Z2nY2ev4t/gnaIC6zbE9hT53ZeDv3V5UzgHmJCHA31k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=NVM3qrkYJ9emLpxnBXLHw5hZziChfrPnw31c91RkweGMotUFpskfW4DJXI+45Ty7X
	 +rXkyXFkBUI69m07cCSvkGJuAedT6gMpOudeOMYVSv5u0IYUOsMUQT6UY6nHonvZWH
	 mAsvdpGbd0/Na8FTx557YGD8dGaGwm4SjzRaKipDyYiU2i7Rs5h3WqmnDVzvb/gkRk
	 PHxdUM1F1VngJSozWfD/43qlYGuhY1p9XY+W0ElHVdue4K182hEvHnmfIyRe677HOT
	 e3YTCiHDiG+zxyj4N9vkztQo3IReY4CRgfNI01kzdU1JNWyj6v64Ja5gJwELvzlzKl
	 6s9JnQTYqUvIg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 09 Dec 2026 21:20:11 +0100
Subject: [PATCH 4/4] mm/memremap: call set_page_refcounted() after
 preparing the new page
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-set_page_refcounted-v1-4-9608eebc4f7d@kernel.org>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
In-Reply-To: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
To: Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Jan Kara <jack@suse.cz>, Kiryl Shutsemau <kas@kernel.org>, 
 John Hubbard <jhubbard@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=866; i=david@kernel.org;
 h=from:subject:message-id; bh=g2YlLF0hUl7iR3qm4uvB6W2q3WyenfOwEiGGLBnOKUY=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIld7DkMqZ/LFt+YXIh15znl9dN31nzOzooOU1b+fKKf
 tGTzOXXO0pZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZjIvakM/8zd2Hob5adtz1sq
 3LfGxuFF3Z7m8vrUXTW+6qd5V00PXcvI8OvsztrT11qF2PI/d3Lsjy52CTsr5V5xb6b1AUvN7mR
 RLgA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: ood7w3x7qrrcsfnkks7d5etgz999uynh
X-Rspam-User:
X-Rspamd-Queue-Id: 13EACC0007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796847655-775778
X-HE-Meta: U2FsdGVkX19rSj8J2bQsjOF8DT7Gj+7GN+IcrxgnQB72O7/W0pB98ukDYBtEvAN4yNleI9loxfgv0atJ21hmggcHvl0rytQO1o5pjkzXb3NvnOgFiSV4diYAQViNVpWeby2mUEJBlTB5QlBBGzTjR0ru/p2XGlkQAMdAq1CcYZSF3HrsMwVBLXwS0v7aYJhmxX16bh8VS92Fzx6XhUEFCg9GyE2vBdGtRhtqNrJyrvP5JTTp6vLgbQ/LOro5uz/8JhtRzQCbwav1T0oD2Fumx14l6xJjuyn/vCyJucd//Zf1uphKghd9wtMuG5SeYZ8Kbv3EIBM13SatQgvja+/mguVo0peihrSR3V4R1pD/amqipIOv4/w7TPhyZ/dSahnszNnll+FPZAJD37v3fjE3YW52UVH/M4iF5sMr4wLNO5BUfT6PrKHvFoxLCBx5HG5bd3lf8G3X0ybM7j/79YXro4rxJOTzo7HvpaEl3IIMTmP3ehSftGbKC+61JPtmYXOFW5gt0cAVIuqfDhSykzp4pcuCfwa0RO157rshELr9QqyivF/fbWvmpMJA3HGwE40nycYLC+NB7ScWvczFdlO09smVM4B5gFET1YiykeGAhRWyce/7HLEn5gumz7qtT3ROZ4J/hMKd+79OVqy1MnbzPDDJ45yNwvxB+PntreI2594i7W3gryb+Xsah76Xyw1XmHcxAE/z2XvWPlG06BHAEWy4vnT240ZMV18kWSL0WF+9G0tH0Wjr0JmoyCvyEWLNocXoLULeAuhUojR5iUtGNm7NLPl3olkpssJwsbntxnApv1nJpFtn8QHjSQqUhVq9PLg4MfiwF9gs+XpPAZ4iuImOBqVpM2wct2I+sXFoKyvXO3ARvkR2aOFz0GsffCXd7XSs/p2YP10wflorQ9s3R0dC5wTiyk6knmsFB9HhRO+WRjkEnOMCHsiXQ8h1nPVc9HsohhJlYtI/5FXoXjZG
 ur86t+h6
 ezJoRZTGYamJZPJQxCC7nVYbkGinTDOKkg4wXoCbnUEqZmqGRo0MxwoJccnsOCTwHR3F6q5JO8SVhY4jJp3TMtkmZGUH48OP04RS4c5C4ORdDwoyZobzLW1eSkNaDp2YY7z3CfA+i39DSR8i+Ai2xTomALj+GCTJHFG41H/bDWFu/POxhcuA1JEhYCeCBuYbX7iyULyB/VNVhH9HTZYkVheaGOAfRKiQliKIO/O0JEsJkeLUkBttpMSlLS9SZ5c7zRVAxLj833s+56W3iy8r4DjQipY32EEMvGDus1cB0FySQ23OOHURfj1YEqax2xfu0oH3jXXkzOw4Dd3LR121QN8dm/6vicNPDkqUAh2rAh4l41dxlC/64z+sQuuStbn5y3htcdFcUf4kKFfxSMXCgjINVY0M70BImyv6clw8ixiH1PGVRxZ46xIN6jMOMHrYeQnjcnvC0XGuk6k9tJ95N80NmQICvgCW+X4VkvzIwiWKmx7YQyuCvMZGAGeYgQpZ98rxipvHqIiTB2n8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Let's just be consistent and prepare the pages before exposing them
to speculative refcount users like GUP-fast. Nothing should be
broken right now, so this is not a fix.

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/memremap.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/memremap.c b/mm/memremap.c
index accba23aef28c..7a256323fd73b 100644
--- a/mm/memremap.c
+++ b/mm/memremap.c
@@ -520,10 +520,10 @@ void zone_device_page_init(struct page *page, struct dev_pagemap *pgmap,
 	 * memunmap_pages().
 	 */
 	WARN_ON_ONCE(!percpu_ref_tryget_many(&page_pgmap(page)->ref, 1 << order));
-	set_page_count(page, 1);
-	lock_page(page);
 
 	if (order)
 		prep_compound_page(page, order);
+	set_page_refcounted(page);
+	lock_page(page);
 }
 EXPORT_SYMBOL_GPL(zone_device_page_init);

-- 
2.56.1


