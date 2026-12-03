Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8E51E606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:45:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=Ud3Y+X7o
Received: by kanga.kvack.org (Postfix)
	id B7F016B05BA; Thu,  3 Dec 2026 10:45:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B2F426B05BC; Thu,  3 Dec 2026 10:45:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A6C8D6B05BE; Thu,  3 Dec 2026 10:45:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3B3AB6B05BA
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:45:47 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C918B1C40FC
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:45:46 +0000 (UTC)
X-FDA: 85503097092.10.5A6A504
Received: from mta-65-225.siemens.flowmailer.net (mta-65-225.siemens.flowmailer.net [185.136.65.225])
	by imf02.hostedemail.com (Postfix) with ESMTP id E8F2C80012
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:45:44 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=siemens.com header.s=fm1 header.b=Ud3Y+X7o;
	dmarc=pass (policy=reject) header.from=siemens.com;
	spf=pass (imf02.hostedemail.com: domain of fm-456497-202612031545429842f0d40b00020748-LgsJhP@rts-flowmailer.siemens.com designates 185.136.65.225 as permitted sender) smtp.mailfrom=fm-456497-202612031545429842f0d40b00020748-LgsJhP@rts-flowmailer.siemens.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796312745;
	b=wWzGtMVm2vh4bBBux/t8eJKYzGxN7vGXczzJPOxUy3597y4noy8v26MBbJKv7u2qgsgXYJ
	U6swWWP/QvPpaZsIQYRGgfWZLRi2Y/7kAoe03+0GuzPzl9Uxhs9Cuo6OQYN5Q61HNErleS
	lFNZGHDd1QeKbujwumuhIZqsP2Axjqs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796312745;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=MaaRjMmG9vu+sbiynizDf+hKGWT0mS3ogvpGqRzoDJU=;
	b=PpZAlu3eZS2osY1SvyBnFukLIEU+6i+9vrrE2Bt4+W9QEOupEkor1lpb4nUlWIBgYnuyCo
	XMxaeFu1UTD82m4fZc2O9K/WHSBXBETkcDufJuyw8IXU9xJ/jWrSyUVvXLyGmSzZoa3Utb
	rCdgQ2UjsMTndo3E45kaaCq6nIJerEQ=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=siemens.com header.s=fm1 header.b=Ud3Y+X7o;
	dmarc=pass (policy=reject) header.from=siemens.com;
	spf=pass (imf02.hostedemail.com: domain of fm-456497-202612031545429842f0d40b00020748-LgsJhP@rts-flowmailer.siemens.com designates 185.136.65.225 as permitted sender) smtp.mailfrom=fm-456497-202612031545429842f0d40b00020748-LgsJhP@rts-flowmailer.siemens.com
Received: by mta-65-225.siemens.flowmailer.net with ESMTPSA id 202612031545429842f0d40b00020748
        for <linux-mm@kvack.org>;
        Thu, 03 Dec 2026 16:45:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=MaaRjMmG9vu+sbiynizDf+hKGWT0mS3ogvpGqRzoDJU=;
 b=Ud3Y+X7oBl2b4QfmAXDvM1uor/pT8R7XgDy7R3XZxB92S9+YMSdF3TJseg8/H7FpkiDnNK
 vK9DEDc2EQLUVZYYxYI/a+L/Qrj4P2v8T5WZcTurFksVsRQqUeOAxNkQLKHbl9JgbkpLUfaC
 cgHOabDgIYShVVYtsBucd6xl4BKqxiYG1hTbIUacOecl3wiPNiB7D2RpqxJRM3rYBV49cw9l
 mMg97sHCzgUsWvdAMlSeLiZNCvifBEVrQngwxy9gS97WKXEzyz3N8A3JVHkpb/EKiX2eqNMK
 nMKXcYFZNTbhvIWyUV56AT103tvTnJieiiy1NE9OjF5ft2uMuaPg4hlA==;
From: "A. Sverdlin" <alexander.sverdlin@siemens.com>
To: linux-mm@kvack.org
Cc: Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>
Subject: [PATCH v2] mm/mmu_notifier: convert !CONFIG_MMU_NOTIFIER range_init stubs to inline
Date: Thu,  3 Dec 2026 16:45:16 +0100
Message-ID: <20261203154538.1660381-1-alexander.sverdlin@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-456497:519-21489:flowmailer
X-Rspamd-Queue-Id: E8F2C80012
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 4c56k1jrb1uue37y6g3hqdtbwrs8wzwg
X-Rspamd-Server: rspam07
X-Rspam-User:
X-HE-Tag: 1796312744-474984
X-HE-Meta: U2FsdGVkX1+cT+IiK/l3aNStMrU3CxiL7jywYTMLRWtwhomQcaueWICSQ8LTrRvZA08uQHM4ZbolRqye7dRdpycC6X5j8hMQpvpwKpp7t4bzvfp6P3DE0FKZZuennixiH5cTEeikdCJ3KeKFT2QahMWMg5hiXNVsA7GbwGCUmNzT309FyGX0owaEag+7CDgWtJFCyMKBEVyAFABaL4E71PI2Dvwehm1YOTnj1h+6cSsOUEMQe9wzxiZ6NV3tjTnEpJr6luQeXWNa00qpWJ0vKjJPuS4Y5gWTzmHtwOJVHO2KSuSRooHtrhHqCMsNIn/Nnx0Bep7RDtFhTvMi+s/yDADE3qU3qw4RdeLuheftaQMpOloUsXc4aDXHEjW7OhVB2hCO9OssXyXZzofpF0OTHu07Rp6jAffGT3eSRRUtTCI6vs+EGXxB9B0/fVZCIuvEqYeBJDOHEjfqDM4+ru91BTh7UKoho4p8M/KIzxHQblQJwMoueMli2nmE1W8T7bJ6TcILjEjehd33l8am+MuXr68+Zu4lg1d2Jv8lgutkntMimBrIDagtnmwSu2Z6bZalXs8bkanmhOkYJf4g9ALCqaydvlSVi/g0pK085o7RV6UsKJg8n4RjDEOgSqwOzKpBlnklotzBZas8K/onM2f9fFV3gabBTIu1t61cxRGV8wyWpvM3t/m8sh/urpd9iY15oZq7oE6hVVXzLR6EKq/3aK3cLg+8KrtkXpt/eqsHthar9go9lBQ4YLqq53BJa+dcbzs4ZDOK0vA2x4ieEJ1MPkMvvBhMLhjiAj0Fth9I+8BrLh2j+KxbNv0iew24k6Ud31yAyUGwI5Q19waBYaypBa51wUGFwt+k6MJK7bSb4h3iNjA7RWiyIx29Fdnk+vT8BPXiyEDD7P5Om8jv33oR+ecxqxNg0ObMaThvhWmOJsH26AFPP+p0KUAoJro/NJQ/gwiKg4i7Fj2V4aTmi3c
 sk2zKG73
 SpuKdlbExZ2AhdA1v1b9mmaJJKo2yLcoURCqtuMu6Gp4tERkflp7BLMfb/SgxF2D/v3/AO20pdeNR+0iamSafdeSZ/4/vH7mfkQL4Shad/NfQvB6/NemnSWkZe1t0saLYR/m0F4LhlGAIwbngEFmJjDPGjykI35WgIBga0LpUrE+vXkXj9LRWurTLKjh2FHMHykLIyyxrqy7w8WBwKlL6DiKeC1sSPj+ned8m5ts7RSf0pB3uj7MmJSAcqAnLMBsKGxJHJYL8qF0uKoCMtlV6xkW/6Tdvmlbju96LNsGb+1eduSjDiCEWQztiYpmc9AUkvU5uGSZO+mNt6ro5hQxhq4ty+YHDjIcWF28yFIMiQw29Av+RDSIC8ReDceBKanBmR+I5D5Z5wrBBTGWpIx2L0JmD6j3bBrQSUuZEt5xpnPM4fH57NHuS77mXECGXjglt+Zhndrox6o7RzioxKEdBIuFHmpCiDUv4+wl5KYbLUvDr+GhNv8q2Rnoug/rUnNO6Y8kXF6HHFyqQmgiKRJxcFS+SJnVV4sQre3JT891B+cguWtkJT/cyVzpqekJ6OPKrY7Qz0DUdnLbLnQ/qqHTJze6ZaXOtwYSt7QLfAUf/MfqyY9Q+5bjj8GyhoqKouYWTGxJOjqBRFAonQ/tkq6wKNuzrLbzt7kvJ80+MA4dlBdIR3cQbrddtTEk0uZG/gxIdshX5DpQhGMwNEJccVVIYfNQLlASETl3VYFsn61GDp5fB4bFpvZ9s997dOfcFXwuEKDgMQ9140aKbxbcohMCIa1ABtKNRUUjqBKPOUTIhveiycGqOLCUh5hw/Gn6pLDdzqaqRnhAqOdxJXGIUT0JgguhAcPASpvD1bPIn3NvtgppGSWmnM51amPqVIwWGf2Ev/gzok+XCUhokF0mXBolE2+xT+q5BMgnsxlfL60QbKzcDbMGCIabzeiFDMgbLMzu3UEDUX1SrEbD4/qpOAabOs2aaCti7
 MwNy7wT7
 Rj+msBgtW3IwRTPsMS49lBztV6A0G884gMj1q8nbMy+QwGDeLxDyxHsEdxMcTMhi
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexander Sverdlin <alexander.sverdlin@siemens.com>

Without CONFIG_MMU_NOTIFIER, mmu_notifier_range_init() and
mmu_notifier_range_init_owner() are macros which discard all arguments
except range, start and end. A local variable which is only passed to
them is therefore reported as unused, but only in !CONFIG_MMU_NOTIFIER
builds.

On 6.1.y, the backport of commit 92daa8652f88 ("mm/hugetlb: fix mremap
deadlock when PMD sharing is possible") left such a variable in
__unmap_hugepage_range(), breaking -Werror builds. Mainline and newer
stable trees are not affected.

Callers must not care whether these are macros. Turn them into static
inline functions with the same prototypes as in the CONFIG_MMU_NOTIFIER=y
case, so that all arguments are consumed and type-checked. No change in
generated code.

Build failure on v6.1.193 with CONFIG_MMU_NOTIFIER=n:

mm/hugetlb.c: In function '__unmap_hugepage_range':
mm/hugetlb.c:5509:27: error: unused variable 'mm' [-Werror=unused-variable]
       struct mm_struct *mm = vma->vm_mm;
                         ^~

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---

6.1.y still has the vma argument removed by commit 7d4a8be0c4b2
("mm/mmu_notifier: remove unused mmu_notifier_range_update_to_read_only
export"), so this will need an adapted backport.

Changelog:
v2:
- extended commit message, dropped Cc: stable
- re-formatted functions' headers
v1:
- https://lore.kernel.org/all/20261202121602.3159289-1-alexander.sverdlin@siemens.com/

 include/linux/mmu_notifier.h | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/include/linux/mmu_notifier.h b/include/linux/mmu_notifier.h
index 5db78e5761c5c..191cfa95375ce 100644
--- a/include/linux/mmu_notifier.h
+++ b/include/linux/mmu_notifier.h
@@ -570,11 +570,20 @@ static inline void _mmu_notifier_range_init(struct mmu_notifier_range *range,
 	range->end = end;
 }
 
-#define mmu_notifier_range_init(range,event,flags,mm,start,end)  \
-	_mmu_notifier_range_init(range, start, end)
-#define mmu_notifier_range_init_owner(range, event, flags, mm, start, \
-					end, owner) \
-	_mmu_notifier_range_init(range, start, end)
+static inline void mmu_notifier_range_init(struct mmu_notifier_range *range,
+		enum mmu_notifier_event event, unsigned int flags,
+		struct mm_struct *mm, unsigned long start, unsigned long end)
+{
+	_mmu_notifier_range_init(range, start, end);
+}
+
+static inline void mmu_notifier_range_init_owner(struct mmu_notifier_range *range,
+		enum mmu_notifier_event event, unsigned int flags,
+		struct mm_struct *mm, unsigned long start, unsigned long end,
+		void *owner)
+{
+	_mmu_notifier_range_init(range, start, end);
+}
 
 static inline bool
 mmu_notifier_range_blockable(const struct mmu_notifier_range *range)
-- 
2.56.1


