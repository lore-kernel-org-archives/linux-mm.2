Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D51C606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 18:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ubISDceS
Received: by kanga.kvack.org (Postfix)
	id AC7C46B05C4; Thu,  3 Dec 2026 13:14:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A29FD6B05C5; Thu,  3 Dec 2026 13:14:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F1EB6B05C6; Thu,  3 Dec 2026 13:14:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6D3F86B05C4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:14:26 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0C0301C3C32
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:14:26 +0000 (UTC)
X-FDA: 85503471732.14.6772090
Received: from mta0.migadu.com (out-25.mta0.migadu.com [91.218.175.25])
	by imf08.hostedemail.com (Postfix) with ESMTP id 1E72016000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:14:23 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ubISDceS;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf08.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.25 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796321664;
	b=BYhC3/2pGEE1lTbO25x0SXYTZny3O9b8J1QrJnofHHK4cBeJ5/78miVa25i50A8S1yAr13
	M7uaHxsxqkGxS6iHE6SZK6wIQCJGFXHJTnuGiNYgYITgpgrBat9p51Gp+yNusdf8y0BCKm
	gkTmpX8IJDZe1vcmSVcZdOixDRyMRJA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796321664;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=y/wvrWk7fPiI5l5ufwCK1jDFRrVZOv7Z/86No7ZQdRk=;
	b=Hhv40I8LKfUqP/BTUG0Dajt9/Xaln/+1MrvcLZsp+6JgeICBGGFWGkfBcT/AXWSQbvzsia
	RWLgSXXquQlhZUSEtaSKsdndUnKEaqA91xXfUeWSF/+Qfh9N7NALDZqYE5RrTyUUf0IHkk
	JcMQm1upCKTJTnxU3AzIJqBdvYCIB8Y=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ubISDceS;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf08.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.25 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=kVSk5qRyQXL9vbLvWiFjNCnbqopHx0W3JYcBbQQ6VKY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796321662; v=1; x=1796926462;
 b=ubISDceSD+sCKT6HVIrAJD3cHuQPP4OU1S+VxCqcTDpdS7SOtlRurXO63Rp53PZpFYUyfg4D
 8M8RUBLLiSjjzovyl40DIPyq43/7oMc0t/08SP2Wg57u9NdFQNNyh6XHrBP48F8u7dN95+/MLvx
 hVovp2E04pEYwSyip4N7hBWY=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id b482a9a384a82bb9;
	Thu, 03 Dec 2026 18:14:22 +0000
X-Mizu-Trace-ID: b482a9a384a82bb9
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	hannes@cmpxchg.org,
	corbet@lwn.net,
	yosry@kernel.org,
	nphamcs@gmail.com,
	muchun.song@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	hughd@google.com,
	baolin.wang@linux.alibaba.com,
	baoquan.he@linux.dev,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [PATCH v2 09/32] mm, swap: drop swap_folio_sector()
Date: Fri,  4 Dec 2026 02:12:56 +0800
Message-ID: <20261203181319.901844-10-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261203181319.901844-1-baoquan.he@linux.dev>
References: <20261203181319.901844-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-Stat-Signature: owcc4icjr9qgf1c9p3cpjuzsg5odjmh9
X-Rspam-User:
X-Rspamd-Queue-Id: 1E72016000E
X-HE-Tag: 1796321663-39523
X-HE-Meta: U2FsdGVkX18X+hBczAQfQ3w45ixtbYFTwXVZwAtxCV5HyG6cPBD4cTKXKMgkZhhlCv0Grl7GCSCkdVXsW4CJYfmJKB5Lg/XrD/kxXCzX8bHZQw25jFYKNEg4BgUOz/tdFKA+SXWmsddGepMhnxRfzpm92I1e0jv4SK9oq8RWrdP+JXtfOxIjpEZ5Lo51/ZJzklRZRjLFE2nwneGInCWtLyxcJrg6X6MZBoHIr4VAcc4rX+4DsxJDwsX4r5bimwYizvYzyw+x2PWYaU4lUFOF6itkdzKQa0kJwDqrsF0XyvwAkKEu/yhfSWd9wJzuc7kDWECsxHzgOXpqqc1TmJGrCw/pPi7hYAMvgpyGBYAdjcz/heMT/sRg0PaISm4P7ZAJ9VS6efAmjCJRXZa8k4YZYL02OH/vfCoH5VYoDLBEu/faJ6WgHkj4GrTlx9NWjjvDSRFjaEuHcnP7CgBMKeKEitWTj+tNoctDB351M9SYUdzO3b0lW7HYdy2Z7riWtzZIs9OYu/GY/HsKEcHsqB7JH0Siq0n38pWpnb6D6JW5zaeKDV7KNc3pErNM3Z+NevWwt/t+psavim3Nz3CLSHNolCSg5utY0GyVgFwzxVeEA8df5Vzq0oQlHTHWb3i5C11DzIc/nw5qAEKyJrwP3zglBYSR5nXZ6vhVVNpcUGB3KUNLFU3uW0Etzp0PzMApes7HS3NOSuGk2ndUX6YCAyXBrocwmet8SK7OUFgdrqAqJcdmlAwgE9UmcTfu6nq4clCVhlt9Iyaa4Hnl0B38Ss3XxhR0ZHIpGmIVm1ICvhcfU3JB+6oO2qXae5/ND5Yo48np5BJz3WyWRtBnEYvRe7MUciw+Tei4v0ryxUUrUoVTY4/FsMv9QPNK1HDQnmSKq6IlTPhz9rRSjptsCJSJvqflr2ss/xTSgM5lomCtn2f0ctOmk/xb9crKyNup9KhXTl1eYXlCEOHS8ZoDmNhtT1B
 kH5Ka56t
 PmyKcAXt/LhUdaqMS7828G0lmkLJCYbkc5rwm/UKlTR9Cc8IzKSXxROv5d1vRmklXaFKLbPGkVdxj1fVaaJ2RWSPmsDt3ZKtvmf/cyb/uyVCQg0Ff5nPvfQEprarm3uin03uBtkxbNYpMWqKc9sRx5vLkwu9YkO27UgUpvIdesriBcntf8pX3Yojt1TQGOLGk63R5hdCHHqgYYo/2W2GI8Cd6PJyASreIEnaWFLeQfY9tiB2Kka+jDb1AwSPAcTKs6UcpSQpY/UgPip8Elvutl8jGbd9WnFM26Hkgnh3n3PKQWJ2jPARZlxrtjW2ZkLExGtoTYfisTXKywS0JyJP/sHXmRj+jXEVfqxnqCmgij7xUE+NUbKRfLHvhu8NhlmQmTANAeDPrhFYrnHWzsQZLmiU43emtWyYZJFWUR1KWRnukXTlzRF7dt469InSl+UwlVYc6OHfpVXmv60FOVZLDA0bCVPrg5Sv86VJgNFSx1j/D3ek=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Baoquan He <hebaoquan@kylinos.cn>

No one uses it now.

Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
---
 include/linux/swap.h |  1 -
 mm/swapfile.c        | 13 -------------
 2 files changed, 14 deletions(-)

diff --git a/include/linux/swap.h b/include/linux/swap.h
index 0c13f2c620e7..815aee556991 100644
--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -414,7 +414,6 @@ extern int __swap_count(swp_entry_t entry);
 extern bool swap_entry_swapped(struct swap_info_struct *si, swp_entry_t entry);
 extern int swp_swapcount(swp_entry_t entry);
 extern struct swap_info_struct *get_swap_device(swp_entry_t entry);
-sector_t swap_folio_sector(struct folio *folio);
 sector_t swap_entry_sector(swp_entry_t entry);
 
 /*
diff --git a/mm/swapfile.c b/mm/swapfile.c
index aeaf36776ef7..f90bddce62a0 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -507,19 +507,6 @@ offset_to_swap_extent(struct swap_info_struct *sis, unsigned long offset)
 	BUG();
 }
 
-sector_t swap_folio_sector(struct folio *folio)
-{
-	struct swap_info_struct *sis = __swap_entry_to_info(folio->swap);
-	struct swap_extent *se;
-	sector_t sector;
-	pgoff_t offset;
-
-	offset = swp_offset(folio->swap);
-	se = offset_to_swap_extent(sis, offset);
-	sector = se->start_block + (offset - se->start_page);
-	return sector << (PAGE_SHIFT - 9);
-}
-
 sector_t swap_entry_sector(swp_entry_t entry)
 {
 	struct swap_info_struct *sis = __swap_entry_to_info(entry);
-- 
2.54.0


