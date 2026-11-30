Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5DB8A606A33D
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 12:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bxL43adN
Received: by kanga.kvack.org (Postfix)
	id 7AC9B6B05B2; Mon, 30 Nov 2026 07:53:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 75D4F6B05B3; Mon, 30 Nov 2026 07:53:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 672BB6B05B4; Mon, 30 Nov 2026 07:53:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F06B86B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:53:06 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 814FE80A1A
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:53:06 +0000 (UTC)
X-FDA: 85491775572.05.6F7A30C
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by imf19.hostedemail.com (Postfix) with ESMTP id B93331A0010
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:53:04 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=bxL43adN;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of 3r3ENawwKCCgdLIRaIRPMERKKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--zhenwenliang.bounces.google.com designates 209.85.214.200 as permitted sender) smtp.mailfrom=3r3ENawwKCCgdLIRaIRPMERKKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--zhenwenliang.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796043184;
	b=PEX8v9HtjYybDoX6Czurd2qRdiWsT5KVy5+I/rIvhuJZHmcvhdkYwZaP7V7tr0HIcfGH0J
	YpsC9MZHX6TL9n0UL/I0pZ+IYTB39zUfvmEoZLszjPQ18/o4sa0T712eGQMkCEBYALnSFD
	Vy/H0KIsWXJlbB77Z6rUAPmDqeV36t4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796043184;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=HMx479HSSbI6l4ARBxPZttFq6GQd7+53V/NXI8N1q0I=;
	b=eHQ+5BOraXFYkktic3TNhOUu7cr7jYZMIY5ePSXXKqs5D3p4eWgTMGArIwEOZO6a9f7Vkx
	RTIXMOiFoV0sLOxSLLw/0oWsp8GTyfwFwej9PmZ54WxYRXaCU3AtL7fMc7pXHF63eZPngs
	r/H8a91t+P+MVCJhgx4HEPO7IlUxVBQ=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=bxL43adN;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of 3r3ENawwKCCgdLIRaIRPMERKKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--zhenwenliang.bounces.google.com designates 209.85.214.200 as permitted sender) smtp.mailfrom=3r3ENawwKCCgdLIRaIRPMERKKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--zhenwenliang.bounces.google.com
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso133969435ad.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 04:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796043183; x=1796647983; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HMx479HSSbI6l4ARBxPZttFq6GQd7+53V/NXI8N1q0I=;
        b=bxL43adNdkT2qcNLsLz1KJp/HksUShrksO6eNK6VHmfysRysFppitllXqMrQFH7Epx
         rxVGobAkY0HamYIqCJn1nSFfstkRUScZxXnAuEzD5pOc/dLPaC3hIytpiUFpwg2MrZWA
         STnf3IZIzKptfu5hIAhQqE0MNrscOKHRwJ4Z/pD14cm2ew15/Go5VAf0GLlX5BMTUoXt
         VXndBaaVpBHPQasJiqbBwIfh4EQiv3odxunZFMQS42l7kLAcERIWXkBQYM/+ydVFwf+I
         E2stwXV8c9X/NpmGsNi+FmaHBHWSHXLfDmwHdTQJGwSLfEjh5QsTkZzgWS9SmEygD7oJ
         KH1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043183; x=1796647983;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HMx479HSSbI6l4ARBxPZttFq6GQd7+53V/NXI8N1q0I=;
        b=jI8USw/i62bpVMY95NDp98DGiWcqSUh8l1fB/nd5ePgpAUXEURPgZLiFEx6EoObZZ/
         vNa8SSy7wLztApw2guWojgerus5whKh2eBXKeqeRBzet+avLtjOl2+0TZwBS/9Znhb1A
         4n2T65ocFibCNTyDOeuCd1rAgJzt40IjydzBLJvmuprp56Wr0bMRcOKSR5vSGUeF8IVY
         ZFWEy22j+n9v3OZi5OI3T1OQ4PQsJ/0tyTgONyHUiiOk+SxX2zw3dLwY0yBL/8CADSDz
         eEFkVNhYdiJ6egLRfuj7CSYXxZeYXCVfGGJtbvEsvPacOlvZCR2FwyPM2hXTbn42M80n
         3zow==
X-Forwarded-Encrypted: i=1; AL+hErGhQvqO9jB2DeSmhNhWjXt/VHq/wSXw7LKvLun2MjHrbTYC5WEJWv9HkpTZrb5IAfh4oQXTXGTDWA==@kvack.org
X-Gm-Message-State: APuU4Z/wEHd/kTJZ5d80uOaD5wTpzpvG3V03NOKpj0zxfMzN8bXZkeQ3
	NCvotHVIimuZahnRVShngFbtV2o1AgPs34ku19NHIj1YNJCqc10mMFqk6Asva2dLy7jjLm9bnm7
	jVORvloyKO5tSHitDeHgkMlT2QFmLmA==
X-Received: from plfz8.prod.google.com ([2002:a17:902:d548:b0:2e8:44b9:5c18])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:f708:b0:2ee:1f51:32ea with SMTP id d9443c01a7336-2f03f1ec76fmr333146655ad.25.1796043183128;
 Mon, 30 Nov 2026 04:53:03 -0800 (PST)
Date: Mon, 30 Nov 2026 12:53:01 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130125301.211855-1-zhenwenliang@google.com>
Subject: [PATCH v3] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test before
 the huge_zero_folio load
From: Zhenwen Liang <zhenwenliang@google.com>
To: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, linux-mm@kvack.org, 
	Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: B93331A0010
X-Rspam-User:
X-Stat-Signature: 4nhynpddq3c53kssaguobghpzhiuy9t7
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796043184-290968
X-HE-Meta: U2FsdGVkX1/mgav2S8JxBmWusp22Gsc//pN0rPQLh32QB/XFX7/JSDTxJr73h3UlXAJ8GNiLW6oMLuCqXzV9qxKKrCxTDd/cWrtnAOl7UbIoxMxg0u2758QhWgiciSJbRcCQnUZh+vi8LgEDZWusQa3wKlibUEcJWYB9/EHPlzCHzYzxiHUoj4AJKfRfwrhs2zI8WOyhRZHvbNIKKyuLEB8uWOWsnuZlRsld2Vslx1WSECvzw1TcOQWxA1D7G1gXBqDVRbo0pbHQIHwlTlMXR5G+zfHcVmWej/DrtfvI4k52eRieMYK8um810JSJl77BsPOpzDSq3RRjDVfD6wbDnX6snopw4E86UvW+mHRzejS5CqemJtT3FxgHcn5RN73jHxVKHBpulAXixZ1sgB5uasCsNqLbYFQ09tt3JS7qn+rfHKKg7ewNIiEEbrXR1Z0UJSUg9OGbotULyxRNWWMsnmXIvQga9e3fZS+dC1pLpQXlvHE57xIPiEHNWOvI0TDedePw0EdnD2yVBXo4rSxvq+tcPLcxsQTC3TMbG92higOFLIy9BpUwYdqWlKjrEGUNtcB6QYurBKyvY2Ez8qbMu+hAe7c6bM485Y07T+baPUb0wuE48XWp0p/0zakKxkYH6iyc97rqAwORxUIJF1RucJOP4795rMzzWiimS5FRV4eeV8k4hzhj0C1rYepVkZhypXJnQt2Y/wzSMt555GA+xSUxrOIFDrR2TYFonCIHpMayyDPq7KTCV4kzJkFTGpNTOxNug0/0aa23NfQa9ghnpYCZB3Hyw+AqCKEJ48Tbk6sLE08WbhGpzjDXrP1uVxXOPbYuquvO1sAo8Zoj+QojoXCJpeYeLJPN4QyMvm1ilakFgWgEIY/wUYB+J/+A2u2AA/TK02s1RjaFmigkHK6V4NKhLwW1qWn8MDXACjPZghtJKREcfsxEjkx5phAUNUplsjW3oXZRwrc02H0dXUB
 LE4z94QT
 4EnlGj7jGKn37brOpLQBLS8PE7DHiaMqnymoC8XfVwPvqQ0Gpyh9n44dXWEuLWWe1ym5htOmE+wmdkY+qGk9NwDV3SiRhSyJvMCD8ACYNsZDVMurQu0AQKojKYE3Bz5bMNk2kDkTkMDOGPRah1gfaJm0GRi9BmIZrw/uHA/w1lU23WVguZztsl+XifWTqQ+RAukOTWYPPmSetuf+a3m2SMaFlyPItDshOH9WQHBdAffcGSTNnaIrhMUAd4RGhdHSNCWrRFay28ur64LCIwk9tGkbJ7GZjpHLELP6xSrFgOhqKjOLpmIt3xYYaYsnvYENesJgKFzLO+eQ/KJLJ0oPCp3QEHsNwGxtdqJJbSXncN7cficSltnblLDFB4xNr+X3Wv58HE+ziXlcIrSWe9X6cayrSu2tLyRb+IGjtfUYbHJqcCTyGzUG3rzf2UbQ4qn7kpLt8uK/lizTsevv0Sy1iDPezNU+4F6wATza/ihlIm2zvRvfH2jaqHKaHoA3nw9hMsyPX96tHiMIpi1NOScgWw26sNBSNnzwnPfnisYEPKtypZVt9/YmZOuQ+K66Hq/5XhHGXhunw4nC+xKuKRam1uVoqTtCbJxuvaZ46Tc9IRXf2fPlEvOzhqR2dM71QBg1YlKx5GaMTCWq5s1ssgQF3640BKdfTAFs5Wc8fwJGeJWmfL/bfGjpPH462eUWzuc8lkwlvX/n7oDQASEEG7M/3cSzhrDh/jNe/KTmSZJvB6ZE+Et8hH4sBcNLdc9xnWlIA0/PhfeibfSKsImFZJhI4xeS+hIQ4fkdr2i0xf5uAX/SteISUDE/kHgyDvYpF4ib/swbdN08TFLOogbz3NOdTYEpklBJLBsn5pkCINVdv/U96n1MQawLGanOtj7jvTYHiryC8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With CONFIG_PERSISTENT_HUGE_ZERO_FOLIO=n, mm_get_huge_zero_folio() tests
MMF_HUGE_ZERO_FOLIO with a plain test_bit() and then loads
huge_zero_folio, ordered only by a control dependency. A reader can see
the flag set by another thread of the same mm and still load NULL; the
fault then falls back to a normal page. Add mm_flags_test_acquire() and
use it for this test; it pairs with the full barrier of
mm_flags_test_and_set().

Compile-tested only.

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Fixes: 6fcb52a56ff6 ("thp: reduce usage of huge zero page's atomic counter")
Cc: Lorenzo Stoakes <ljs@kernel.org>
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
v3: Use an acquire bit test instead of smp_rmb() (Baolin Wang, David
    Hildenbrand); document the pairing barrier (David Hildenbrand, Zi Yan).
    Dropped Zi Yan's Reviewed-by because the code changed.
v2: https://lore.kernel.org/r/20261129125223.1182465-1-zhenwenliang@google.com/

 include/linux/mm.h | 5 +++++
 mm/huge_memory.c   | 6 +++++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 040cff64381b..e26de2ec7b0d 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -929,6 +929,11 @@ static inline bool mm_flags_test(int flag, const struct mm_struct *mm)
 	return test_bit(flag, ACCESS_PRIVATE(&mm->flags, __mm_flags));
 }
 
+static inline bool mm_flags_test_acquire(int flag, const struct mm_struct *mm)
+{
+	return test_bit_acquire(flag, ACCESS_PRIVATE(&mm->flags, __mm_flags));
+}
+
 static inline bool mm_flags_test_and_set(int flag, struct mm_struct *mm)
 {
 	return test_and_set_bit(flag, ACCESS_PRIVATE(&mm->flags, __mm_flags));
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index d065b26a94df..139471a861ed 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -395,7 +395,11 @@ static void __init huge_zero_shrinker_exit(void)
 
 struct folio *mm_get_huge_zero_folio(struct mm_struct *mm)
 {
-	if (mm_flags_test(MMF_HUGE_ZERO_FOLIO, mm))
+	/*
+	 * Paired with the full barrier of mm_flags_test_and_set().
+	 * The flag implies huge_zero_folio is visible.
+	 */
+	if (mm_flags_test_acquire(MMF_HUGE_ZERO_FOLIO, mm))
 		return READ_ONCE(huge_zero_folio);
 
 	if (!get_huge_zero_folio())
-- 
2.56.1.839.g22a8290db9-goog


