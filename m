Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B903F606A31F
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 10:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LnujJwgB
Received: by kanga.kvack.org (Postfix)
	id A1FBA6B05B2; Sun, 27 Dec 2026 05:11:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9D06D6B05B3; Sun, 27 Dec 2026 05:11:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8BF586B05B4; Sun, 27 Dec 2026 05:11:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 618096B05B2
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 05:11:00 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C07591A044E
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 10:10:59 +0000 (UTC)
X-FDA: 85589344638.18.B5ED0D7
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	by imf03.hostedemail.com (Postfix) with ESMTP id 0E96920007
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 10:10:57 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LnujJwgB;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of r772577952@gmail.com designates 209.85.210.177 as permitted sender) smtp.mailfrom=r772577952@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798366258;
	b=jGP8SsfNAmfLjYCX/UKQ0vv2cNJ6D288UzrGs0o7USLgtiidAEfBlpltnoWpTRxbRPpYXJ
	BXviEzJ4q779UzewCQN71ZCvnzaCJCWgAZf8qsCVBPJwCN8YukPV70As7213z/6vJ8MWR/
	3AQR66EwttGcVAKZdXbK/bOTZOUxIao=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798366258;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=H3IMUVZsOK0j5QjLEw1e4d5N565hldGO6/8wG5QsEvk=;
	b=WGNZkuSPxQX6DRnfH1j367HVmlY9FlCiAz/ZZ/HRCoHmSQFURY9B6qS85fHD3RQJ/x2El+
	oKdIlBDvhSOLoSkhoQyl3ssKbbXK6GmkY5MMq1LdWyqi+abhuMTInj9wk4z10woLubcXJH
	Rx/Fz8WwmyIh15dAeTIVw8eq8f59AGs=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LnujJwgB;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of r772577952@gmail.com designates 209.85.210.177 as permitted sender) smtp.mailfrom=r772577952@gmail.com
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso2956994b3a.0
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 02:10:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798366257; x=1798971057; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H3IMUVZsOK0j5QjLEw1e4d5N565hldGO6/8wG5QsEvk=;
        b=LnujJwgBbxZ8dLTasRUFlXf3i8ceNEjxkBabXkGaZZAQpin8WhVJweBpcvUOYResx2
         7DHgMhEIdbgr0bzCv0w9Uj11Mohtoh/7RDoVKsZNvPUxZFQMUW73aqDtstgPyG9fgAku
         MfeRj9Mqr+OEIIKXKxCOcwZPoDx20xKdAiHcvQsl8CUZ3STmVawDRQPUhb+8E8Jpvts+
         5542Hwb31SAltkFtNasC9ZkmXTcAnz5JKV+vxxMOuwcj5puXbeHPvMk+MgOpGc86NUoQ
         Ib8v1eI3qToCUrqRVE6hDsDGU9vYT/muezC6M8MfspZTUroP907m4DG/iJ1a04dIjzrF
         kg5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798366257; x=1798971057;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H3IMUVZsOK0j5QjLEw1e4d5N565hldGO6/8wG5QsEvk=;
        b=tl6RzDMDIAEluQomHnL0HzXx0dS38+ROQ2qTyJJvmoLBiUywL8E/6y2qNQ7FZhzgSU
         HP1K3L3QkAKhq3nnKaKVS+HH+uK0QSfwvu5sK6WdJHuoCIjCv0Wc997/eOC3jZB+LtUu
         sh16gJIobxRKZFdTHxsNXY9lMQe2fET8+qcXOM14L4BuQ3eCdlEr2WLoYx/Yi8ejge7s
         4DNnFJLUDnMZMWtNnQmHIUEN1mdDCJiiqE7ER7tgcznblMIuOdxYZ9a0rkps/RXRRJJ8
         dA2hoYnu8sLMmBgQ71e+2M0NumTIOmh/agLn9DOjReM3OwFcNNxCVsQu9mPKIvJgJyoZ
         wGow==
X-Forwarded-Encrypted: i=1; AL+hErF6mpr+rOdLgeasj7rKlEfZUA3x2LW1kvU7D6jY/L9QFffvkXNY5jNkUakRR8TRtRp44YaLlcdMqg==@kvack.org
X-Gm-Message-State: AB4q+uEjNfn8LC0kpSnqclFtNuC4P207bliCqU3Z6FBldccRsaiAxcCD
	OSJIyyZ21oZYaSyF5VRyfqt3yw1PWMMwHHk1VaEoLV9/o5b/gOjxLR35
X-Gm-Gg: AZFdTZfIvlvw+Dv+7AGF3XDSVIqR64oXBvlqRxxxc5WIz3BlvZkK/Q1KC0ZUa0NxM4q
	ckqu0LYGdbWQJBubFwkhT5MziAGsHUpSbzWZPpNvkOtsc/VmQcJV6xDtmyflX9FunSeAUx60r1P
	x4eiLBZnLRoLjzwwYBOHS8Mqlhs3TSaIxo+MkWZffN2rHo+mX5CBwyScY4JVoloDCldXbbpeArD
	ZLx/izE5cion9fCzeSW7Yi23Z52o6+a/Az3K2MexX2P55QwOd+x+mhD5mmpsMxOzWvLLMVLAXZN
	T123lq/C55FUy/fLrsBieVkN+qbbvGItr0RXTl6K4lAnyfUA6hupfG29I6T7IF9GHbWIr7c1c5M
	+/d5RdfZ0HV11myrKylQNkEDc/vcomUizLfk4LwsfUEar/k0CccoSD17uaQSv9C+OoKbE6FhpBQ
	I5sfjoYshs376O6iANAvxVGxUPn138IRTjONp5dzTvtOXOj9EinFS6kKUQ9zEpPVSM43cG615ZR
	Udp19WrwmQ6zbr5YIRIkbwglGg92R4665paLL6lfYUqfMYFoZVvrd3nZmeGPnaf4I2GO3dsW7vV
	FrZ9OFzqxhGkw38hSqR90gTIV1AzD1H+C6udarHxKl8HgZP9W3FwaGiIuSRiDv3h
X-Received: by 2002:a17:90a:510:b0:3bb:ea0f:656e with SMTP id 98e67ed59e1d1-3bbea0f73a3mr7971050a91.39.1798366256569;
        Sun, 27 Dec 2026 02:10:56 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc659bf16fsm2773923a91.4.2026.12.27.02.10.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:10:56 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] mm: annotate data race on compound_info in folio_flags helpers
Date: Sun, 27 Dec 2026 18:10:45 +0800
Message-ID: <20261227101045.1829312-1-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 0E96920007
X-Stat-Signature: 6iffugukmkd85mx874xqoe8osmocrfsw
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798366257-81726
X-HE-Meta: U2FsdGVkX18Yh/xXrKQwJmlVrwsc9fWo0TVAiZUupO0GFkTus+ajxFvPt8jIdy1XBfLiPj4blpX7f5CCvGIkx02PJ1jASgP8gA/RY9gWrIUiJKu2ANB9tEOFsI6lcRVMlrEZ5Yxng7zK45Em/fGuVKNTHujaBGKJh+7iR7HcaYqqI4AnRlhKaHCAmcE2Z05XOdDqRyWwCO08rVF0GdjfX1PLpRReZJdK218tx+njCruG+7qe+6JOdzMojPQMCWWVOLZooIOudUCdG+0Sbmv6szS2phTIGuuT30zwgVBV1Hd/ha+y5i2iA4Z8r3p5cou4LeC92en0Fy3g2ONRRzsoVPPFqs8eGcsyJy9lYX8DHLQpCOKSHyfYxK2S96poXnppgP0wMgIYHA36klHABjbCDfJD8faUlgyAqUupEL2CmTQeK4yzPK0RLuR7dxlVJWMrFKEzBVs02Y50bCO2RROvUYYEO2foLePp2ECzX4dvWZuuv7ArwQT69Dl4oqi5Zrlo1PLsZohTDtDDL/T89AYkGmCj6/ZrhTLTpSaZiT5ZfVGEx9fCNYZpN9NjPDJ2FiORGkddV7tY+Eg0KcdI/d73smzUjOLXEtBe9LBPvB7l2AVKMTC4OS5GrhZ7C2RId90sQ8WoIgSNqsbFoA3nbxK4xsey6EqQzOgbnxIAgNPkOvAdM8JFFaseOtIifNz+Ltg9tSUjU0R6wGmDTHkFBwTaFzlvNNZ9734RSTiqcXuGB1V4fpzf4t05XkcGEBsVLIiIlVm4ko9KWQdDFrYKrUuIDIuK5oy7uNXzGxIh9fGT6TIM2A6L7IT0+fD/0eaFxnHdElMdPfpBs8srxDqXfDmB7+6JxcXTYcNuAN53+z0+XezkfYL2y1tErY5L/aCyGAtL3Av+a9OV4FXLsmDgh0rbnCeUAwgUy1pzplcczWHroadVqkVaLPe829lfU2LdetEL0SRsXC7RNAwlbds9e7C
 66JG+IvE
 TGNI8mf+akc50eMZcIYREL9GRWeN69cUtlmCZvlMES/+GARNUBXqiT97bWeaouCRKS3K4hbfR6ZRRGZoN4y1orYbpIQ4bd9gpSEHXsio0U/LuW1sJ8X/QnfiZr5XXfDKtjneP//OPP1RFgk+EeCOY2+Zwfhb3EulCzWl3vK43cguN/e+xoA20xSYSgButImEJjfge8Q8F9xcbKo3hyee572yjZuypVxz3vPumGMabJhXQljhmhIbqv3eUU2rkMI9ab9R6aqs2KUxui8jNrTSr5+OnB1gX4fdO0etd3dv1BQgLEILUJV6PWdbTTVHOSV2sK9CLKkbvCi3l4rMXwGZBOtrDGPcMw/eWoTKQRr4PYykt9HdauAcPhCrFH5ZSDYdHZUyZMPQzhoe24rZ29WgEGBSuJ8S56ZdOfCuoVZFldvHhskgoFRlui/siVVCgnD7KNY7r2UrEiDl77wIaJopwBF406YFdFRUpW4G25+z9DiVrirt1DoEy4Gepi9GuVx62Qr1QvuMY9+wSwtNnijogzRYPZUe2dkDjshl0Am1o71efsyMeDeE3m7sY87wqfjFYtCTh3dmgo7+a0UkblDb8F+85NrnKyBHoPTYXQDxSaH5Ncqc12No/aBlbH55qLFJEfRYPAq6qI57YpRxYxHyKdntgFG38UU6O4i+UgLZuEtHxgDtxIplg4lTkILEisdeH1QXwkfZ2HY8+wMl34Ih9Oc+TCUvh4HCP8XIH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When CONFIG_DEBUG_VM_PGFLAGS is enabled, const_folio_flags() and
folio_flags() verify that callers did not pass a tail page by reading
the low bit of page->compound_info:

	VM_BUG_ON_PGFLAGS(page->compound_info & 1, page);

In struct page, compound_info shares the same union word with
folio->lru.next.  Memory reclaim and LRU helpers such as
lru_gen_del_folio(), shrink_folio_list(), and move_folios_to_lru()
update folio->lru.next via list_del() and list_add().

Other threads holding a folio reference or lock may access folio flags
without holding lruvec->lru_lock.  They call const_folio_flags() or
folio_flags() and read page->compound_info without synchronization
against concurrent LRU list updates.

For every valid non-tail folio, bit 0 of that word stays clear.  This
race cannot trigger a false assertion or corrupt memory, but the
unmarked read causes many KCSAN data-race reports.

Annotate the page->compound_info reads in const_folio_flags() and
folio_flags() with data_race() to silence KCSAN reports caused by
list_del() or list_add().

Fixes: 4de22b2a6a74 ("mm: open-code PageTail in folio_flags() and const_folio_flags()")
Cc: stable@vger.kernel.org
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
This patch fixes the issue
"KCSAN: data-race in lru_gen_del_folio / mapping_seek_hole_data",
which was found by our modified syzkaller.  The reproducer and kernel
console output are available at:
https://drive.google.com/drive/folders/15BJVHinsNifRrgti88DQRbzxOBBRlaXW?usp=sharing

 include/linux/page-flags.h | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
index 0da1f1ec2e23..5a3e2bf256f2 100644
--- a/include/linux/page-flags.h
+++ b/include/linux/page-flags.h
@@ -342,7 +342,11 @@ static const unsigned long *const_folio_flags(const struct folio *folio,
 {
 	const struct page *page = &folio->page;
 
-	VM_BUG_ON_PGFLAGS(page->compound_info & 1, page);
+	/*
+	 * compound_info shares storage with folio->lru.next, which LRU paths
+	 * update concurrently. Bit 0 stays clear for all non-tail pages.
+	 */
+	VM_BUG_ON_PGFLAGS(data_race(page->compound_info) & 1, page);
 	VM_BUG_ON_PGFLAGS(n > 0 && !test_bit(PG_head, &page->flags.f), page);
 	return &page[n].flags.f;
 }
@@ -351,7 +355,8 @@ static unsigned long *folio_flags(struct folio *folio, unsigned n)
 {
 	struct page *page = &folio->page;
 
-	VM_BUG_ON_PGFLAGS(page->compound_info & 1, page);
+	/* See const_folio_flags() for why data_race() is safe here. */
+	VM_BUG_ON_PGFLAGS(data_race(page->compound_info) & 1, page);
 	VM_BUG_ON_PGFLAGS(n > 0 && !test_bit(PG_head, &page->flags.f), page);
 	return &page[n].flags.f;
 }

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.43.0

