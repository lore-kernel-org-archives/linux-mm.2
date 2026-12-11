Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 20B4E606A329
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZiC/ofPc
Received: by kanga.kvack.org (Postfix)
	id 793BF6B05CB; Fri, 11 Dec 2026 14:14:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 745D46B05CF; Fri, 11 Dec 2026 14:14:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 681196B05D1; Fri, 11 Dec 2026 14:14:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2FB626B05CB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:14:49 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 8C1121C43F1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:14:48 +0000 (UTC)
X-FDA: 85532654256.11.8D2D875
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	by imf14.hostedemail.com (Postfix) with ESMTP id B9B7710001A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:14:46 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="ZiC/ofPc";
	spf=pass (imf14.hostedemail.com: domain of 3pUscawUKCA43726wu22uzs.q20zw18B-00y9oqy.25u@flex--ptosi.bounces.google.com designates 209.85.221.70 as permitted sender) smtp.mailfrom=3pUscawUKCA43726wu22uzs.q20zw18B-00y9oqy.25u@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797016486;
	b=qA9UE2jDXfqT7Kc4qUDzh+uqcFuZZRaTHlkwwHWaG75HwwxxrIjYM3VZjd9SXaxPqgNtZD
	8Q1MdlUfLfwl6jxs+tgr9IG3jMDC/YxxdcHYlc39FnlQT99vMMjzI6EdBS4SMePynJqof4
	Y5vrGmrg7VLg5ctyCNZOjbsF9QSLcCc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797016486;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aCCYRvYkzPDq0FBKnF5nQ+FmbeWL7EqA0WRzQWdJPwM=;
	b=lOhUjv56+dFavKDDXWlYm9Vf6sb7udezL+lO7nQ3HncuNV0kLzMjFtljb5IWf2MgcfeUAg
	UJw+i1E3MT9hGbEElPV+Fsvu2KozaO/PHKA6EL3K4yQ49EQzcDSrA/sKitkK6tCoC8HsD1
	yDhgvmtxFcCsJOq3tXFxuE9p0DX6de8=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="ZiC/ofPc";
	spf=pass (imf14.hostedemail.com: domain of 3pUscawUKCA43726wu22uzs.q20zw18B-00y9oqy.25u@flex--ptosi.bounces.google.com designates 209.85.221.70 as permitted sender) smtp.mailfrom=3pUscawUKCA43726wu22uzs.q20zw18B-00y9oqy.25u@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4b9f361d9b8so832408f8f.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:14:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016485; x=1797621285; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aCCYRvYkzPDq0FBKnF5nQ+FmbeWL7EqA0WRzQWdJPwM=;
        b=ZiC/ofPcQZ7d+hFDnacktl9HW9emt26Z5EAFEg3d236cc4d/dftcob7uq1AX9Dtinc
         2c8yhLEFXeoPx25ATRXzMZeoenVQ8YAX8g6DXhuF5jgprAZ0bmBSVQv6kfdD1o6QbWCJ
         fwGEPtlr9/NwAn5AIS0Q2ApYPddj/jaFtfqhyT6vIPTvzkVOBewNdXb++P6YOmprc8vR
         xhYQG1UYKIl3hLmIxzj5f+9ff+XB5d5uYNwjCf/mR4xHOfD/TdxC1hhthu/SJ6KcseTR
         /uJ2wr3aX9CMiOCLvIlOO+VuWCzUAp6qm4DM9TWBL37pEijT4VAvzoTiqWBV7etkk+md
         tBoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016485; x=1797621285;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aCCYRvYkzPDq0FBKnF5nQ+FmbeWL7EqA0WRzQWdJPwM=;
        b=Vy6iKlPqTU8fb18SrTvDgEt6K3tvP7sSUbjeGuJOtV1zjHpabPXWbDr+zwFAL11WUp
         mGO+s3YOxyAdDJGKZrailZpw4BbJGlb8CmfIwZIuyrcxngCkhoc8JOumZZ3jLKE9S2pR
         HpaRcgN49JD6ypaq7nmoKHf8zo60i0ILXmQhP2Ab8GSjm3+KNG3MRNq3ixGoF8DGiNRT
         GwlCEowilpsWiOZhAEGA0ebdukDR0Zq8pxZx4B2ULsJi5Qc42edIT//eDXGFUpQJ+8x8
         ApR5zEDOIE8s8ERDaLChDQig3TVGCyElQ2L/JJB1K8VpJISVpvF15CCJA5zVRoBgzhlT
         6TyQ==
X-Forwarded-Encrypted: i=1; AL+hErHIEY8rYzVLwFV++QQC5Qrxu6MEcuKyyENeKg5Olm5+a+pRlWHKfmU5TvTHWAme5z4uvA9pZdckaw==@kvack.org
X-Gm-Message-State: AB4q+uHaJjs5aAxpllNUP16SDqGoqTlzUTWoRO+DvAdVsQAZ4dWQUwYT
	hNUnRFq5vOEOs4HSA35kB6ljC9E69paPdfYAAIjAkXCQeMRuw0cMuA9QnkhAvMbV2/cRsrlOTZA
	RJA==
X-Received: from wrrn10.prod.google.com ([2002:adf:fe0a:0:b0:4ac:76d6:ff4f])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6000:1841:b0:4b3:e605:15d6
 with SMTP id ffacd0b85a97d-4e340949765mr6942194f8f.55.1797016485088; Fri, 11
 Dec 2026 11:14:45 -0800 (PST)
Date: Fri, 11 Dec 2026 20:14:21 +0100
In-Reply-To: <20261211-kasan-poison-pages-v2-0-8f41913b6705@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-kasan-poison-pages-v2-0-8f41913b6705@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-poison-pages-v2-3-8f41913b6705@google.com>
Subject: [PATCH v2 3/4] kasan: factor out __kasan_unpoison_vmalloc redzone
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, 
	Harry Yoo <harry@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, Ryan Roberts <ryan.roberts@arm.com>, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: wyfwbqetapmzco6nbwfh8b3kx8b8kbbc
X-Rspam-User:
X-Rspamd-Queue-Id: B9B7710001A
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797016486-367964
X-HE-Meta: U2FsdGVkX18znwaAtNBvbdr0Ysn4kPiYzL+SLBU3lNZN6zT+2FvZZyzddu7QRgHCfulF8qOVE2OUAaBDzlxz8LOs0m+VBd7RvC4OTi0K2yL54NDcWoIOMNH5RjuVJQFkR5CeCnzqKMi2597oXc3h670KW2gcSudaM2gUgTIXRWPmSIoDBQeND918s/coo+xSMrvq7jOlJ4TBLAyQuw6ZkGnlpWci8CYbPD74Y+efqbiFoUQH+8aw0UHm2fznOSN8LNVIjyfMK9ryMtNdRAh3Ys8nXQVfY4PdQKZTATKjpdMDh0OZA9cpjVN7m9wSu++AbVX+sH+kSzKmapVntrPPCDldzMEI4kTmDiAyxfmJ99OAHXeEMfdQ2gG9yxhDolBxIK2hyS/sZ9gl9sFgtklatnJxEQVocjUiKIMrvOtLPLwj7iQUpm2f3MFxxDL/+onLYJMB4OqO1uYT0K3X7YgFMC1MUmZxObGSDyrjCnK5ItMideWDnc/TVxuEaE11Kyqs7K53gAzpVNBB7+4zrL+lzbrfohn/vV+gwyXTy0oPxvW85rTpN8tdgkUI3XTkU08nfqjv+0Su9huIFObt7IWEtdeWxoVF9Z0naGwoEPpwN82d4WYMPGhQD+jFQQ5ir+4njrgN5iVDHid3wcRNxFvdfIh2LUlyC14tHG+apBp7C0qSCDehENjxiOLyW57m+yQCYXceRbjTtKInsgq4Jmg1i+M9tr2Bhyy8Te/0vojWwUAYrWcCa54cJn88pUxMfHHv6Yy2XOm/7UQhZUvEHb3IciuwI0Ihrtq+Q5+o+8TsKfgxWtMeFCf93A7xFLtm2EBoo+kweB2kPNRtCgFTlTsFpyGOridvdFEYuR+RVfrnyEk+D0NF1DQ2kRjF2FBYZdFUjnumBN3Ko2sXbtOSGq8YKTqzTZXb69e52cBY3mrmFQQcJ+TrZYI45WjEWvqY6t2609vIvHViE8Cm5pnPXIO
 Y+nnWnUK
 oqLfwk45GzB3y29Eft0VLqQ0vL8KvlP3a3/3uVa3/CvEnLZVK04zYmpzHKXfbemZPTB93+UG52T+WBKWWx2dzjJvWJP+iBz7Iq9+IJX1cEgba4+sG0QtVkbLmGDEHhgPw2pGQNFyIMGxeag4X4SqpZFT8IINfWfShE/dYFcHHYFJcVXKjAo/j9wS2qvXFq7u4gJ+/Vc9nQowTU4dfFVolmkDbkDjbs15M3upUvdJ43c0HO1Ta2BoaKtb28OF8vtd9siJq0abdhWzF3s+2oXh8/xvbnRvm05GX0XkhL20tnpDnM/cyyVxzgaxQOTVkuaExeXxJt0/9raQsgRv+WA1jKB3lGh/7Jd3HBQra3C4+CxvXNXLkraPPoLZ/5Vq81jTPglaXmqxt82beuQDZmy7CbR5Ofe5dPxK2hlG6fH0fvc0JmJTUbQO/Sr/ael3C3OvTaCN9Zw4r6UJG3higIqnthXM3ugWmdAMXToJWmovQLBrOj5hvtnEYi/ESGsCeojfFKF4Kpylgpg+v9SrH8fTr33jjh+fkjPKctwVcpJnOzOvTc329JUkjQ2M1YdU7EnWNbG8253rurkvSzM8U3tsmK/fm/G6qKFGYwT+fbbQTnSaXroerSG0xOXvGDh8TDNyxouKAgtzbPksh0F5PIXcn7GylUd59AzeDp2DRRuq3ZW+cPmg5dIrkkkGnWjxIbfAezC/oAkANUeXCO4Lh4Ayegs9nZQpVekBU3veR4zlGIPwAFVpYiZ43AMaFhV8nW4+VGqdMm+PT5WCNYNWKrOQ73oL0Q2kL8TV74Hcv2M5CbmSEOGEMlWRzF76uD4P3WF6olWEi1LFN7V4b3MpBCTszB4+ILJUiKi/j9GIEtVd+GCV6Zdh277HcT8LMiyRBjej42lgW1qaD4u3E6QHGAZ3leZlgQ5h0QrUDIU7oC3g/4wk1mrMNvfKrH3PmbQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a dedicated function for tagging up to the next page boundary.

Dedupe flag accesses with a more concise local 'init' variable.

This prepares for a change to __kasan_unpoison_vmalloc, to improve
both reviewability of that patch and readability of the final code.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/kasan/hw_tags.c | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
index 93d1959b0f19..4dfbcf7c6937 100644
--- a/mm/kasan/hw_tags.c
+++ b/mm/kasan/hw_tags.c
@@ -9,6 +9,7 @@
 #define pr_fmt(fmt) "kasan: " fmt
=20
 #include <kunit/visibility.h>
+#include <linux/align.h>
 #include <linux/init.h>
 #include <linux/kasan.h>
 #include <linux/kernel.h>
@@ -299,11 +300,21 @@ static void unpoison_vmalloc_pages(const void *addr, =
u8 tag)
 	}
 }
=20
+static void poison_page_redzone(const void *start, bool init)
+{
+	size_t size;
+
+	start =3D PTR_ALIGN(start, KASAN_GRANULE_SIZE);
+	size =3D (size_t)(PTR_ALIGN(start, PAGE_SIZE) - start);
+
+	kasan_poison(start, size, KASAN_TAG_INVALID, init);
+}
+
 void *__kasan_unpoison_vmalloc(const void *start, unsigned long size,
 				kasan_vmalloc_flags_t flags)
 {
+	bool init =3D flags & KASAN_VMALLOC_INIT;
 	u8 tag;
-	unsigned long redzone_start, redzone_size;
=20
 	/*
 	 * Don't tag non-VM_ALLOC mappings, as:
@@ -325,7 +336,7 @@ void *__kasan_unpoison_vmalloc(const void *start, unsig=
ned long size,
 	 * For non-VM_ALLOC allocations, page_alloc memory is tagged as usual.
 	 */
 	if (!(flags & KASAN_VMALLOC_VM_ALLOC)) {
-		WARN_ON(flags & KASAN_VMALLOC_INIT);
+		WARN_ON(init);
 		return (void *)start;
 	}
=20
@@ -334,7 +345,7 @@ void *__kasan_unpoison_vmalloc(const void *start, unsig=
ned long size,
 	 * The kernel doesn't tolerate having the PC register tagged.
 	 */
 	if (!(flags & KASAN_VMALLOC_PROT_NORMAL)) {
-		WARN_ON(flags & KASAN_VMALLOC_INIT);
+		WARN_ON(init);
 		return (void *)start;
 	}
=20
@@ -342,18 +353,14 @@ void *__kasan_unpoison_vmalloc(const void *start, uns=
igned long size,
 	start =3D set_tag(start, tag);
=20
 	/* Unpoison and initialize memory up to size. */
-	kasan_unpoison(start, size, flags & KASAN_VMALLOC_INIT);
+	kasan_unpoison(start, size, init);
=20
 	/*
 	 * Explicitly poison and initialize the in-page vmalloc() redzone.
 	 * Unlike software KASAN modes, hardware tag-based KASAN doesn't
 	 * unpoison memory when populating shadow for vmalloc() space.
 	 */
-	redzone_start =3D round_up((unsigned long)start + size,
-				 KASAN_GRANULE_SIZE);
-	redzone_size =3D round_up(redzone_start, PAGE_SIZE) - redzone_start;
-	kasan_poison((void *)redzone_start, redzone_size, KASAN_TAG_INVALID,
-		     flags & KASAN_VMALLOC_INIT);
+	poison_page_redzone(start + size, init);
=20
 	/*
 	 * Set per-page tag flags to allow accessing physical memory for the

--=20
2.56.1.987.g2ec0ab4260-goog


