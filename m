Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6BEA606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 20:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CfaSfdPB
Received: by kanga.kvack.org (Postfix)
	id 527AF6B05BA; Fri, 11 Dec 2026 15:24:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4FBD96B05BB; Fri, 11 Dec 2026 15:24:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 411F36B05BC; Fri, 11 Dec 2026 15:24:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id F28256B05BA
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:24:15 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 3F98AC0B63
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:24:15 +0000 (UTC)
X-FDA: 85532829270.14.8EF273F
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	by imf04.hostedemail.com (Postfix) with ESMTP id 7B7F640004
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:24:13 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=CfaSfdPB;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of 361scawUKCHQhlgkaYggYdW.Ugedafmp-eecnSUc.gjY@flex--ptosi.bounces.google.com designates 209.85.218.70 as permitted sender) smtp.mailfrom=361scawUKCHQhlgkaYggYdW.Ugedafmp-eecnSUc.gjY@flex--ptosi.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797020653;
	b=7jMTNiJRIytFUZLK00ey8LFgAslM0L6KfmnOP/DyTwrs6vxEp4xnfqWH5EPgoadpyReqju
	3usZRJluQjNzJGNFb7K0Mw9k0s/84RB1Ez9zY3tgF/y0jTlHlevlLHNbXEChL+pmxkn1kt
	8KSGOso1Cm8r0oV8l8USZjUmEBdH5mI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797020653;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nopRXL1cZnG/r9sIWSnajXn1Ak78Ur07u8k3CaK0bCI=;
	b=GmZqQaUQMHwf9KuBFV/7l+PFQW8GFMi3vyFEHj2wVd5HT4eSAqIaeYTRlpi0stj74S5Q/X
	9t+xkYqV/GTz6kAiqCGtY4psf1eZrPry5mcKHADJ3vwlxyCK7RA57CwlRkxDJoqCsKSPOK
	JoDDoBgZeBmHCFl13u6OOILBywxCz5g=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=CfaSfdPB;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of 361scawUKCHQhlgkaYggYdW.Ugedafmp-eecnSUc.gjY@flex--ptosi.bounces.google.com designates 209.85.218.70 as permitted sender) smtp.mailfrom=361scawUKCHQhlgkaYggYdW.Ugedafmp-eecnSUc.gjY@flex--ptosi.bounces.google.com
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c4d288b67ccso107600166b.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:24:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797020652; x=1797625452; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nopRXL1cZnG/r9sIWSnajXn1Ak78Ur07u8k3CaK0bCI=;
        b=CfaSfdPB9TLv/PzQHCPzcN9gu4xJZK1RFH+s9Am/2oML9BSke5/zgE9NB2lrbNslNs
         exlBKwL6kZXcybphbeKMPZ4AMiQrDLOYXP6TY7EoD0dhrSeXq+RlAnOXnnVtC72TuONZ
         vAb0dhjU3+3Ir693D4IMLvWOLh3JbHyAUjAZXEOVKRhttDSG7vNLu53V3jn4PLgfy6Tn
         7nC/z94C24tZFjH1QTiAVAXD5y0UDTa+GRYwGWaOGD1mvb+ma2UDbcCqXk8AuVT8gtny
         KkySjq2+Do4xsSrPJe3NpV6dapKmTPwWfINYEF13kCB5GRGeWQoJSZG8q1eU+7HeZgi0
         NtmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020652; x=1797625452;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nopRXL1cZnG/r9sIWSnajXn1Ak78Ur07u8k3CaK0bCI=;
        b=wBpEd9nZdDSK7GcFflqZI5K2hJBOVhEFaaJQ834I1nBPNlwCKcXS4OYEIGoJ/PK4K6
         6KlefdSQSFqNo0GeCY+Y3+hcYhnd3pd5g/QkEdh2YQ8IYed8mHigauOfQdBfqX20C1aj
         ZM5ALHgl6t2HMYdNUVJwLZZDSJyuVlP62fPCrSJBsoTup0uFTmFsYE8I2qQu6oANeRAG
         kX9Rc0iyaptaAVS56IdwpvGGt+J0JgGzDRt08cKi6BdsYq8JnBYGtMgnFEAkl3LkmtFX
         Z+zAqR7O8w2q5QDbThR6gBNAcSufYYsvMcKu+wXvPtTs2D7OywqI//xoXsF1QH5OMFix
         uNog==
X-Forwarded-Encrypted: i=1; AL+hErErZ9hwWdhbNEY540MPZfnPWDyDvBLLoShHV9WeuHipC27apxnR4zAhdXoFpApNOWuPAJmuahya9g==@kvack.org
X-Gm-Message-State: APuU4Z8NoqfNqMrM78dTBU1cqHgkyLmxvTJ73K29RChKDTKRi9yjDn8g
	rO5h+fHUxJTn7uxqyrmgTEibDWQB723WJ88rS2tqMZvuXZ1AdIQXuWZqLjHmTRyWwqxIJpVKvUe
	EYw==
X-Received: from ejrn22.prod.google.com ([2002:a17:906:6896:b0:c55:6451:a0bd])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:9f8b:b0:c52:5dca:6417
 with SMTP id a640c23a62f3a-c55d113e270mr274228866b.23.1797020651901; Fri, 11
 Dec 2026 12:24:11 -0800 (PST)
Date: Fri, 11 Dec 2026 21:20:47 +0100
In-Reply-To: <20261211-mte-batch-thp-alloc-v1-0-96b812f08912@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-mte-batch-thp-alloc-v1-0-96b812f08912@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-mte-batch-thp-alloc-v1-2-96b812f08912@google.com>
Subject: [PATCH 2/2] arm64: Batch tagging in tag_clear_highpages()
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
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Stat-Signature: 3zu4aocnwe699fwtej7cicgqtyy84ryj
X-Rspamd-Queue-Id: 7B7F640004
X-HE-Tag: 1797020653-331455
X-HE-Meta: U2FsdGVkX19AO8TeJe4Pd8ig8THs5SoF+OuYJOS116N3YBO7j617AaAp1gIzG87tW/zu7U2DT1OMsNSN7CKcg9GrY8sFul+pe10Y75sNRLpa3I8daR7Xr5arV0tNd5eo/7hBqlR+GzX5IyL8MT+qakpygqAiaZ2sPYOg02fvm7xUCLIAAC9EUVW6Qb0WzKtPg94neQCbP17JXn//rj6wjEnjBwptsL0E8UqmhKiiOSbJgIDZDYbwb8orr+dyjqRkan2OocOFXMw5gxX4v5gOByfVTM15CCMwzW0FO8IeVSPPU9O8TC+uiyuvA847VsJZSOGul+b+h7TGgBdSjFlY1z+hNMaIyVDkBAKdHvMUSsXhPg2FekEEn7jxnrYVE8pQHvvfXFm8buXhZlhFPtc8Giv3AltUxhueaW9OiF8b97bUjuf6NOL35kNN6lcTa0QX3wkiPg3UiPc9lrPlqtRRECs5dYoptTlFuUh9kkNA/aNXnALRWtk3x5qDRjWWjg4nj67QdkwgoNLUV9OxWOz+rHQuMHff4GOOFsT3Yoqdm11TZMu18h9CuvtqZL6E5M53MceEkkxXS3870nZhLKxEZXYdGX4CPJHE+c5D7/fK9jfBVGD8s8/Xufb/+e6AcLCHnjGdq0HgoHD32rEhf9s2WgJPUFugqEaR8Cmup39G8CNtv5Ng+GXU3LVRdZEYU5BjP8l3IlU5w4AG6ITT4skK0tbpbV2gvImIoV9/3p5MSvaFk0mHB+1E4+JrAOyvdfSoa5GaxnEW3hgyjWbNChRuoLP6jZ3O36wET9AnrFMtVORFN+borEOaVRVUIQgV8mY6bsORXfk9GyMVNDSWXJlUiGBtACnukf2arrcoJMnBk+XGFWEBgL2k1yBhMXdzQXUiZfaKLtLHhtEToAXGIxMB0w2SX8X8MHJlXKnANgpOM83T8Y//rXR2guffp/6FPguIOIsIorL2XjxrCliY3Lc
 qle3J9p2
 0qSEsoed5lhEKXqQCmS4iLDmpdM/gs2GqbXZpzFW4UwcTOnPxuYEdKX9ATOROmNqseobLnEHufXzAg/uKZlklHIMaeMyBQ7cEaPxxQ27drGOup+Sw0a1NoJWlxPVaG+NfsNQkJSYBDJFsbrMdrCQA/Vo47KATD0ir+bUn6dIiFSRJqDBVUHniwiQcInmM9gYFax06dMpVGBjwB/4wZmI2nDdruQEpAhz0w0zrWFfAatZ+XXBa8LJFKar4eGyjdHcSUIF/o24BmtKsPqMWJoLJEVIlnWfbMSotSmhMm1BMj+X+1BufhjL0sc0gTocaC5JLZPQ7y9u/+4AkntjolFoGwSM1BcuaU83NOZkpkeo6+RsiGa2qGvA3fsMR5Js61RP5Q+n2B7MTCezpH0jB0i2edU+SM/GXH20xfuDw5wFZg7bsKRIxXGAH5tR9w9SvmhZ5vxVczKDxr0guVbbgqwOZT3YP1uqSjCJN2leOljUE+3HNsFiSz3AMUJ5tcGK2Y02YHZaEcGT/BBll/85HGvELxTSFiVm+jBb4AMAjAKJjdKjHTT5lM7AbyyLuNBE0DNVdGWg7YHSwB8oIfZyJNxIkyaj5BJrkLStoYu2xSRhyn3kVH4z4ljXGvV+Yb71J/Mj5fJNBXT+DGecJnsQHUuWbYhYw3cfnSBmNXfg+0f1D/X/jSP0gtniicBrqmWgpD02L8RnVHACoHPBbZCRAPflhwmf/ONTrJQBFeJeUSKynZg5iCECXFQsMB/bA6jZKMvYFrVfnfnKcdvk141MxJDQ8rr/2mWcfbdjckPwRHbBhEHxBp4tCCIOeWQbUEi48+Pn6Qko6MIMzTK90ql8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tag_clear_highpages() currently iterates page-by-page, locking each
page, tagging, and immediately marking it tagged with an smp_wmb().
These per-page barriers and repeated sweep interruptions affect
performance noticeably.

Since tag_clear_highpages() operates on newly allocated pages that are
not yet shared, batch the operations by locking all pages first,
tagging them in one single pass (better use of write-streaming mode),
and marking them all tagged with one single barrier.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/mm/fault.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
index 73320c11de64..ae17b9e52d46 100644
--- a/arch/arm64/mm/fault.c
+++ b/arch/arm64/mm/fault.c
@@ -1069,13 +1069,15 @@ bool tag_clear_highpages(struct page *page, int num=
pages, bool clear_pages)
 		return clear_pages;
=20
 	/* Newly allocated pages, shouldn't have been tagged yet */
-	for (int i =3D 0; i < numpages; i++, page++) {
-		WARN_ON_ONCE(!try_page_mte_tagging(page));
-		if (clear_pages)
-			mte_clear_highpage(page);
-		else
-			mte_tag_highpage(page, 0);
-		set_page_mte_tagged(page);
-	}
+	for (int i =3D 0; i < numpages; i++)
+		WARN_ON_ONCE(!try_page_mte_tagging(page + i));
+
+	if (clear_pages)
+		mte_clear_highpages(page, numpages);
+	else
+		mte_tag_highpages(page, numpages, 0);
+
+	mte_finalize_pages(page, numpages);
+
 	return false;
 }

--=20
2.56.1.987.g2ec0ab4260-goog


