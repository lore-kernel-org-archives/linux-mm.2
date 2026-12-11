Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 991F7606A336
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 20:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ty2Tsa08
Received: by kanga.kvack.org (Postfix)
	id 090996B05B3; Fri, 11 Dec 2026 15:24:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 019836B05BA; Fri, 11 Dec 2026 15:24:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E710C6B05BB; Fri, 11 Dec 2026 15:24:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B2CDB6B05B3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:24:14 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2E4771209B4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:24:14 +0000 (UTC)
X-FDA: 85532829228.26.5143BA2
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com [209.85.208.69])
	by imf25.hostedemail.com (Postfix) with ESMTP id 3DD6EA0012
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:24:12 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Ty2Tsa08;
	spf=pass (imf25.hostedemail.com: domain of 36lscawUKCHMgkfjZXffXcV.TfdcZelo-ddbmRTb.fiX@flex--ptosi.bounces.google.com designates 209.85.208.69 as permitted sender) smtp.mailfrom=36lscawUKCHMgkfjZXffXcV.TfdcZelo-ddbmRTb.fiX@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797020652;
	b=MH2DZBWiY98MZisBHZC6706Bl39J+dzK3rGnjLJLCml6ZxtshnqIfDXN/mF6mdNPJJY+27
	Euyo1vwCd6tdKgnUbmaBU2ggK9lYhJzyZq/tTKkD8PStPSZPi69TMlTpVca1fW5IHFzDgr
	7CTp3w9hWw0g7UYsaBb8NNz9+MUkrBI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797020652;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=77U5AxdIzeIRJhIdMqKTwWROHu180jhKLcf6UlUFvuM=;
	b=NlfgCpJ1mnrIkdkxgDv4QzGSuUNeXMfhHyuGRLjPCZLkNOqLU6a0QLVNk/xSA1iZFHTK57
	/WXCAYPPthV6GxSj8MGrneRF1lDYTLnuzzFFP0KRLqgnyI0beMiwR3NDUSRTq/5KdFoBaz
	RBQsI5utPOAOgWr2W64f0MmGJF9VDPY=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Ty2Tsa08;
	spf=pass (imf25.hostedemail.com: domain of 36lscawUKCHMgkfjZXffXcV.TfdcZelo-ddbmRTb.fiX@flex--ptosi.bounces.google.com designates 209.85.208.69 as permitted sender) smtp.mailfrom=36lscawUKCHMgkfjZXffXcV.TfdcZelo-ddbmRTb.fiX@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ed1-f69.google.com with SMTP id 4fb4d7f45d1cf-6bab3771146so1275771a12.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797020651; x=1797625451; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=77U5AxdIzeIRJhIdMqKTwWROHu180jhKLcf6UlUFvuM=;
        b=Ty2Tsa087PvIm1jAb04bdCHgMjXkLZIBYyGLS11GZrtGdTRdptjNPAUJlpWEsxotvP
         I9RCay/4vQEM2izengcSWQoDJ4kllqbQlW+c5wfum+QQCiZvIjTmB3IVT4PjPlsCvbTm
         SSLNZpLA0bBOZCvWCF85j8dDFhBIejpvMDyiW3nPj5rtUGmPGsRXYQs5Po3uI2OFYqq/
         eIH0AaQP3MrTlhhCVvgSq2V0PDrRupoOc+SkLXQ+nLvSoWZp59dBne9f76uESPEQDgvi
         /OhUBJS9QsYudMaxMimABZdZg4mqkgWgY71owGd2gr3fZzlM2DSDwuc2V28VkH2mvT5Q
         kEiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020651; x=1797625451;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=77U5AxdIzeIRJhIdMqKTwWROHu180jhKLcf6UlUFvuM=;
        b=m7YMwwAHFv7K7NRt+xLbpdkbYlI1GEMTvJ6q7UEGymdbhJeB/yTK+nr76Z9gturiX/
         Ayt14NVvSZXdaXfiZDthk7wSj6Z3wxPiHuc/du00JIWxV/GAY/Utpp72ki78JEmOHBUO
         ZHtH3BIkN94kgLg2ZCr+kxnPwHhZqX56gqKRWpklsNZ/NMO4tnY6dyIsVhABl2HqBoBh
         NqzmvqiGVyNaW8f89MDm9QgcQLGNtzh4EWW+koAgiPlKhhbd6KE1mxLhj+7JHfxbxz4M
         B4j0UJnguW3Mo011iIGdv8fAoPpR+Hb1af+eQg2M1VYTuf8jEeRqj9K15HwozI+XANW/
         Oq+A==
X-Forwarded-Encrypted: i=1; AL+hErFvYXAFVClhiAqeDOQ0PnnZCk+t5bi+ctDJSS5PV0kmDaHPBjTc5tPhkanXRhRoTrXQzATnvcySPg==@kvack.org
X-Gm-Message-State: AB4q+uGDpUVvQcgYHkZItWpD1QJqmtr9T1/XOzhCLvzO3lnXYloXhUHt
	ogMoHAbKyhPdZ67FEV6tHohvsEzQk6eHVsQVnJdnbyiczv6OdybTnaQXfCoYiunpL44Tv6Lm/7P
	hyA==
X-Received: from edvf4.prod.google.com ([2002:a05:6402:1604:b0:6bb:1f33:f068])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:c891:20b0:6bc:6c6b:350e
 with SMTP id 4fb4d7f45d1cf-6c16d26a54dmr1829675a12.19.1797020650467; Fri, 11
 Dec 2026 12:24:10 -0800 (PST)
Date: Fri, 11 Dec 2026 21:20:46 +0100
In-Reply-To: <20261211-mte-batch-thp-alloc-v1-0-96b812f08912@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-mte-batch-thp-alloc-v1-0-96b812f08912@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-mte-batch-thp-alloc-v1-1-96b812f08912@google.com>
Subject: [PATCH 1/2] arm64: Add helper for batch-unlocking of MTE pages
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>
Cc: Mark Rutland <mark.rutland@arm.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Steven Price <steven.price@arm.com>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Dev Jain <dev.jain@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: pabzxuebash1tjuwzeossidiuj9ecz31
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3DD6EA0012
X-Rspamd-Server: rspam01
X-HE-Tag: 1797020652-716009
X-HE-Meta: U2FsdGVkX1/Ujy+ortUkOB6TRydxl6bsp7I49Z/AsMJL8/Ost40M6NUgz33RPm7jX7lOWCFlA3ygkdsLhprCOHxgsYPZrNwgDPuqT0ROtMrbY8e6b9GM4UuDd78GFQHCRZSqN3lw/vnDDVHSYsoj6uUw5bkW3PHjjsowMURkEamK7vS4zOQioyjwU9SMaA1dbS7SoTtziNvsvkQaeWUvTnknxjk+bQxksMLlIEI0xyD64RYQUevurdR3Y/jZVoF3cR0JbfOdeOHUcYLtLkIuD2y9hzIkZyPO7dxfAaUMDCFcQ83yq/pKwvxJZlyHqOPeiQC1Ewq8M3qlK0r6MCmHfsSViGb6wM+rsKhq8BjHta4olu5wkzpDkt9Pr4JeF/ZfaCD10z9//jh5N8JINPlWutzSUfRZ5C6tOuPPrbmazqETKP31qjP3DYXw1/xzNctKBJUVuXSlo19FuTOrEwWMpVIYKbbXkzzcmXlEAk9ATHVhUZNS0YxvDVWEHVKsGbm4IjVox/rzSZXsI77b+FVLpRkTlJVqKFIovCUNdShrKtV3X4P+OBNUCyYxHBxpER2+9QNEtqgViwGy0mWI7jV/eNO5xfU7mjHRYOXbj6GWYDBNZiUaGbudSNMqpF4yNcNLFvX5peZVc+a6dBB/e0M91U/BxwllkLeYomWhgErzi1KFxLvQutL24seCNQgx8OXwpWnB2Qwefse+ylBoo9BMcF7Og0goR94UvfAlUUW4powQuSghsNPXE1KWKI6FUm4Vsrprv4aE8bnSCWbNL60AtRwgXsbhUOKNmCFLIN6mSaX7nbhycdRddRnO2aMy1Ot8KwDcPrm/cT8bW5doTQZQL56plynw2G9brPy43Erw72KwGqgz1ry4ReoOps5hA1NySw3fPXyr/2bd7/9dKjwFPsBt3SlryicTFagqzlrMO0HOY5fckBNS2iebyVXa+0Sz/g+nmoVj7cUDkTJJ4xd
 7QxPRHnM
 r+n3LT86uezM7rNXLtDIV6HDFguzVrfi7IDEt63+C98wiWK2XRWliwEWGw7p24FlmjnC90F/lQ1yUluKGRjztjBH17qBEW0+jqJVA2QUAkT+e3emY6zEHRVSvF200b8KZFsjIKQBA/O7xdRxXmo3xFdHzKF9qtB8It8nQSmHwIX3g0RoIa7xmmQ7q6Wk7DQF0yg7fhHrxWrETg8oGveLnp0DGj66kxmHjY3K5mk5aqJgG3poEOrNLUjykGRbltSo0RtB5Ojep6GzYX7NYNZQHOg04jxDxct9uRACi+p9kmZL/20Jt2+rNAArGz+aUSPsln9TlcuwR4XTSxjRyJFAOdXk95dkTjtQgWBiuojmS102x5mnMgX9vZ+qshHqsT4cQJqRBN0hd/d8/Rzs1zHKl3p4DzM25UHp27YnRprUOIFmiuSeliPBayCBxM3aIo+iXr7KyJQ8EQGv4HGfOs897QWI/RfhPjoxU1zxwUJTzKT/rnz3mYKi/6x2eQ/L/NWJHBMMv7wY98A7CH6ij/qa1EhCjTqR9Ze9fwGyt5u/x8X5cJ9AoxjqiwKetzh41Wfrl89u/iMJHiBFaG3LBxRZ26WvVuGD5ltRuSy0fZlyYdwRnZ8m5BGVue5DOc2rAo848RfHSpaQlypvNkCszEv9Swe4204cke5c+uQ7FpV8PyTVyCGxQIK821unbz1+QyAChGHHTHWT/dhIvCn0/u7f1wpWRqnJK6NdZdPATdwnBNlc3/H2RRhv3NHql3EAwsZkZYykRGEGBQlnwdYZA7O6KdMKE4pZkr6gup+qo
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Prepare for a change which will batch tag initialization, moving from
per-page lock-tag-unlock to full-range (or subrange batched) lock-all,
tag-all, unlock-all. The last step will be handled by the helper this
change introduces, mte_finalize_pages().

For now, use it to implement the existing set_page_mte_tagged().

Note that the new name favors a terminology based on the action/process
(initialization =3D lock+tag+finalize) instead of using the overloaded
term "tagged", which can be confusing since all pages are already
"tagged" (i.e. mapped as Normal Tagged Memory) but also haven't yet been
"tagged" (i.e. poisoned by KASAN or colored by userspace).

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte.h | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/include/asm/mte.h b/arch/arm64/include/asm/mte.h
index c63a077f50ca..e970e1e77699 100644
--- a/arch/arm64/include/asm/mte.h
+++ b/arch/arm64/include/asm/mte.h
@@ -36,16 +36,22 @@ void mte_free_tag_storage(char *storage);
 /* simple lock to avoid multiple threads tagging the same page */
 #define PG_mte_lock	PG_arch_3
=20
-static inline void set_page_mte_tagged(struct page *page)
+static inline void mte_finalize_page_nosync(struct page *page)
 {
 	VM_WARN_ON_ONCE(folio_test_hugetlb(page_folio(page)));
+	set_bit(PG_mte_tagged, &page->flags.f);
+}
=20
+static inline void mte_finalize_pages(struct page *page, unsigned long npa=
ges)
+{
 	/*
 	 * Ensure that the tags written prior to this function are visible
 	 * before the page flags update.
 	 */
 	smp_wmb();
-	set_bit(PG_mte_tagged, &page->flags.f);
+
+	for (unsigned long i =3D 0; i < npages; i++)
+		mte_finalize_page_nosync(page + i);
 }
=20
 static inline bool page_mte_tagged(struct page *page)
@@ -110,7 +116,7 @@ size_t mte_probe_user_range(const char __user *uaddr, s=
ize_t size);
 /* unused if !CONFIG_ARM64_MTE, silence the compiler */
 #define PG_mte_tagged	0
=20
-static inline void set_page_mte_tagged(struct page *page)
+static inline void mte_finalize_pages(struct page *page, unsigned long npa=
ges)
 {
 }
 static inline bool page_mte_tagged(struct page *page)
@@ -156,6 +162,11 @@ static inline int mte_ptrace_copy_tags(struct task_str=
uct *child,
=20
 #endif /* CONFIG_ARM64_MTE */
=20
+static inline void set_page_mte_tagged(struct page *page)
+{
+	mte_finalize_pages(page, 1);
+}
+
 #if defined(CONFIG_HUGETLB_PAGE) && defined(CONFIG_ARM64_MTE)
 static inline void folio_set_hugetlb_mte_tagged(struct folio *folio)
 {

--=20
2.56.1.987.g2ec0ab4260-goog


