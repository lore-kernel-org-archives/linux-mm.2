Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2770E606A68F
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XebX481t
Received: by kanga.kvack.org (Postfix)
	id 37A2C6B05E9; Fri, 11 Dec 2026 14:34:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 351EE6B05EB; Fri, 11 Dec 2026 14:34:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 28E4E6B05EC; Fri, 11 Dec 2026 14:34:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A40ED6B05E9
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:34:15 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 417AB80B4E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:34:15 +0000 (UTC)
X-FDA: 85532703270.11.B847DF3
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com [209.85.208.70])
	by imf22.hostedemail.com (Postfix) with ESMTP id 7158BC0007
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:34:13 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=XebX481t;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf22.hostedemail.com: domain of 3M1AcawUKCKQTXSWMKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--ptosi.bounces.google.com designates 209.85.208.70 as permitted sender) smtp.mailfrom=3M1AcawUKCKQTXSWMKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--ptosi.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797017653;
	b=8Yu5oeHB3XZZPoYRKqTnP6+uEnJ8Q/BdjYHp6MeIwXsIVGNwzdmjbaQeFnRn+PT5s0Xf0z
	8Y3OWwbRtsbqF3ZMnNdwkJ7qY0HQ+nY/SfvF8Dqv00JamOW04tJclT+JqjGQS60OX84o5n
	4SdRsjHK3x/A8nZWs2fZ9vCd+CJn67U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797017653;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=fbBH24Mi3oBOQde3ueanuouRpDDIfFAJUw3XQQUPbA0=;
	b=rOwFGVJnS9MES2M6BjH4Dh5Icnr3wUQUR51LD9hxM1luuqccBvJw/sd8yGOQPf2akrJqx9
	oT2uL7fV2g1AuKc9nutq0aHR3mLYRRkkQ0jvXLK0r9H0/rG0FXhGkrBRfWO72CwzAZHEQc
	eP/2yDOHV+0AOqHWJAzghPauvgLkUZ0=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=XebX481t;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf22.hostedemail.com: domain of 3M1AcawUKCKQTXSWMKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--ptosi.bounces.google.com designates 209.85.208.70 as permitted sender) smtp.mailfrom=3M1AcawUKCKQTXSWMKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--ptosi.bounces.google.com
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6b5654ad27fso868208a12.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:34:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797017652; x=1797622452; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fbBH24Mi3oBOQde3ueanuouRpDDIfFAJUw3XQQUPbA0=;
        b=XebX481t7VI2l7qmVizaXDuOpUIFICCyLBxwXvJUL9kwvFu8/5v9DKvX0sxZqLp0ey
         AqGjY+pdhre/3O4ogqMyn3ZJB1kLhJEzUlkukD9mMvu/gIYguKA1S63lpHhYaKAdfjM4
         qMKM98iy4lTNNWS8QO2FEI+v+BUr8plrk382TbGDTiCEDLdKY2fyfUbr6mBgDFwKs9GB
         3A6vgBcferJgJOM0xxuEGJ/8bIB/Kt6PTeXAO9+ZOxPLX49s2mfLi7RjcLQ0OaH/vtN/
         CeurPAurVqq9TUwjhiq14XrwgQ4r2xKgtl8K7qLLMeAsxz5euAGSP4XYiFcPRWEHJ7r/
         xg9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017652; x=1797622452;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fbBH24Mi3oBOQde3ueanuouRpDDIfFAJUw3XQQUPbA0=;
        b=BRHhqG3LhPZeTmrB1y60EuseanARx6byYC8a1tbhRm8nyl/otlQYlirk1PuxE2Uhrw
         7wcwYr47IzcwZlqsRQhBCzvuULRyEZh8AvulT0vW2rSD8pncATh2WT3jZ8p/um0u19wv
         7CDcE8uOZ3BbHnWf0WWfmHgPao8g6NFcnuGiq2fLTCtdgiPhECRZaEE18/Y/FyA7ruT1
         UAp3jVHdvIWUa2JFz6ik7o/YbBusdk4Eyqnw+Qy1bAxl/2X4HmCIeWj9R9jMWCAjhOQ0
         pSG+gfSrEQ4SuoOl+Nupx+AWf1VIQrQhqduz68wm9/Xa8r6qOBhAIEk7vwvpKb/+nBOd
         FBUA==
X-Forwarded-Encrypted: i=1; AL+hErG1VnFGpnYM2JbG+95l+gmYo/c4r4qnh/PJgH4SId17hbyAAu4SKCom7mkJCMwRpDGNgTnbPWUqdQ==@kvack.org
X-Gm-Message-State: AB4q+uHRXHYrouU7Nx49hQGwPlKxIBqIDVjLi7jYOhTfmNuRxmhtgbyq
	RmNdWtkXJy0DakL4CjT1Jgu6/NBDytihgcm1L1s3Qj4QCuqt3gMNTa3/VE9z/YAGcWhSHNdBQXf
	1FA==
X-Received: from edgi7-n2.prod.google.com ([2002:a05:6402:a587:20b0:6bc:d7bd:b545])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:2420:b0:6b8:a2d3:afe
 with SMTP id 4fb4d7f45d1cf-6c16db2d43amr2297805a12.40.1797017651935; Fri, 11
 Dec 2026 11:34:11 -0800 (PST)
Date: Fri, 11 Dec 2026 20:33:53 +0100
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIACBQHGsC/32MSwqDMBQAryJZN5AXNdpcpbjI52mziKZJKgXx7
 g1a6KLQ5QzMbCRhdJiIrDYScXXJLXMBuFTE3NU8IXW2MOGMCwB+pT4jDap4a+i0KiqM7bTpR+w
 BSKlCxNG9juNtODni41nG+ZTfr6x+ryo4OvK+VS00Iygr1+P6t1lCdp5qIUTdaaYb3n0qrRJSs 3jvsqwYcGy0YYB1TYZ9fwMHsbNf+wAAAA==
X-Change-Id: 20261129-mte-page-dc-gva-6cd7bc8fe811
X-Mailer: b4 0.14.3
Message-ID: <20261211-mte-page-dc-gva-v1-1-bd3ae7e5274d@google.com>
Subject: [PATCH] arm64: Use DC GVA in mte_tag_pages()
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	David Hildenbrand <david@kernel.org>, Dev Jain <dev.jain@arm.com>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: px1odgg3nr9ts76yasy3uitigj1oi86r
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 7158BC0007
X-Rspamd-Server: rspam07
X-HE-Tag: 1797017653-700620
X-HE-Meta: U2FsdGVkX19NXzbOlMCnSy7sdVizfHpXnBDl6eILvwQWwIM8Vd1zu59YMWCo5o+0K++KIiRbr59wnTKNjktqkc2RgnIIn5YrEzzkpZzupvfSZkQbLlurqYhQ7rJw0TRIdfw5lz1snY+rR9Eu3VTcq8w/SS7MQRqtzOa5ojYIR/bMBes1vVbtzNNqPoFn2BdX4fByPnRXz5T7F40oTAyMv3T6FqZ81fxtB3KJuitdGZJJVbzEaRngo3oI9v7tUBsvnTtZA7t2Zv1wVQLNWDimiAdDN4TSN0MaDVANvtJKRYYlwigzm7TGYQxEJ1x4TaIxdIvaM+hj9LNa0Yg95XYX20Twt9L1iZM+sSeE8lLyE9iC5V5cT258lfrbldV+WdqBhU8RplUVYEE7aS+SjnEhaip5mP9vlzAiCh4WYjqGfqu2awg9GGw+p00zwB4HldOf2e5kS8K++0PHBHk2TfxirOW6FcRQuX8I8LS6/esIWvEN/DgV9lDzIUssKa0ikb5p0aONSucz2SISOtTN6AVWJvg6EJRmZOrx7xB5fmeigg72u8Li5pax4ANUIswtPRaCQZsvntr5jkdozzbq4lJPNmZN65ilb3zBUyQ5W+T3wA2f0OMwLfOuBeblkCase+K57jy59U9dxkywyBDOePDOSbcPnEfRyt0bVQDjgcr+br434anPTLzYv1GANi72/DtEqPxdPBTo0QzCceQf7kWuSIFKj4b7Mz3QFxcNzVnfQD7AYw6NNtyF3aNI0Z4K9yZq77ENEhX6Xu1H3nH5CWtcWK+zLME4AV+pbK7k3lkEbWrjfH87TrpwTj073oClzkAOhssNGeSP5QZXga/CAnBELoEYyQG9+NEjxqqFi8Ljx7R9OewX8P/PRd/Lw9WqoG66pnjLxNrzZlsAjnpx1P4wezSxa1XJIXseJHxd5ukzNz+dhyrJgXJk7y7eE2BxWGLCR2530sZTYZflN7mKEpS
 omVjbmfw
 FnUu3HBjVwF/8LQNBs1jkU1n3NBCTBhjk7BClVLIbtb3D+Wom9EnGs6uQZECkFrvrF5vITEv77ipVyZDXJbPiUPbiCd5OZB3fBuO7h4E9M423MfnUmL6zZVsoTLo4tRV/00sToJRM1o3T6nZNy0xK6r/ET99/gsMZtFVQCDc/3L9lZChPd2B1rJf5KMM2KslWMXCSUY/FFzFZvVl3OIhdOOtmgv523/VdLTMRV32jCZLtKPY38fEDr8IsE6GzYRG6pDtwqc1coN5/5rrKfvda2IJsLQXbIzMnK19XSJdifHCHzwaBf+2hY2n8FDZfnHiNJCo7zYURrO5vE1JNq9qdnc5Irwec7b+YHjpa6IYSagwE6gXRHghMSHoDsz70Df8AlpJol51aU8R//uiTFieh8Y684arBh1K6kDdQhHCd79qW+Cn9g8Fig6QMreWnxlO3lNmLR6EWM0pW+9tPiJK3LGBQ0HZNXPBwYPhnWISt6ex2V3eSFSELCgOz0e/kRMyasj9fSUfBRe/iooiQobljRW5UlTBGAElOUwElUEwU8jcjandYyQL20bh8m7KcZy9UFGKpc449fqVM9s1jKofLTELjPuk74N0icnyphcG0CAiyzzJaO9KCliBy18taHSNDHhQWtvi9BYMCqWljEpyBRL5vORhkksuDuUxhvhFli3g1xZHyOwJHBfvnVw7rGPD9FcQFIQx1ShUv6fmQPa5b1qcrGpt2goq3PTWsFo5knfhl5MyepRoN1ToSn/9x2fCFkBWjeVTRiO8dTpXeW2LVnv/s4hzQAOYio7RhA342b6aPWLVllErYkx2amBgh7yFfZ4XLiZ8V3KC2rFAzmbZK676njStfwlPqg/lM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On LITTLE CPUs, such as the Cortex-A510/A520, STGM doesn't seem to be as
capable of taking advantage of the DSU as DC GVA. Other cores found in
the Google Tensors G3 through G6, seem to treat STGM and DC GVA in very
similar ways so the throughput is roughly similar.

With a micro-benchmark of single-page tag clearing on Cortex-A5xx, I
measure a speedup (function return time, no DSB) in mte_tag_page() of
~2.5-2.8x when caches are warm and, when cold, 1.35x on A510 (G3), ~7.1x
on A520 (G4) and ~35x on A520 (G5). The massive gains come from the fact
that the G5:A520 makes STGM miss on L1 access while DC GVA skips to L2.

However, for related reasons, DC GVA on those cores is much more
impacted by barriers than STGM. As (m)THP relies heavily on smp_wmb(),
this change alone could have a negative impact on (m)THP faults. But
since other changes are simultaneously removing those barriers, moving
to DC GVA becomes a clear long-term win. And as the potential regression
would only be temporary and only localised to those LITTLE cores, it
should not be a big concern if we don't land them exactly at the same
time.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
Based on my MTE page-tagging API generalization [1] and optimization
series [2].

[1]: https://lore.kernel.org/r/20261201-mte-page-api-v1-0-5e38d19462ea@goog=
le.com
[2]: https://lore.kernel.org/r/20261201-mte-page-optim-v1-0-322b9e4096c7@go=
ogle.com
---
 arch/arm64/include/asm/mte-tagging.h |  9 +++++++--
 arch/arm64/lib/mte.S                 | 11 +++++++++++
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/include/asm/mte-tagging.h b/arch/arm64/include/asm/=
mte-tagging.h
index eb93e4c44db6..ab4966c5c130 100644
--- a/arch/arm64/include/asm/mte-tagging.h
+++ b/arch/arm64/include/asm/mte-tagging.h
@@ -14,12 +14,17 @@
 #ifdef CONFIG_ARM64_MTE
=20
 void __mte_tag_pages(void *p, unsigned long n, u64 t);
+void __mte_tag_pages_dc(void *p, unsigned long n);
 static __always_inline void mte_tag_pages(void *addr, unsigned long npages=
,
 					  u8 tag)
 {
-	u64 tags =3D 0x1111111111111111ULL * tag;
+	if (alternative_has_cap_likely(ARM64_HAS_DC_ZVA)) {
+		__mte_tag_pages_dc(mte_tagged(addr, tag), npages);
+	} else {
+		u64 tags =3D 0x1111111111111111ULL * tag;
=20
-	__mte_tag_pages(addr, npages, tags);
+		__mte_tag_pages(addr, npages, tags);
+	}
 }
=20
 void __mte_tag_clear_pages(void *p, unsigned long n, u64 t);
diff --git a/arch/arm64/lib/mte.S b/arch/arm64/lib/mte.S
index 962a8f4eb63c..87cb0a584d32 100644
--- a/arch/arm64/lib/mte.S
+++ b/arch/arm64/lib/mte.S
@@ -82,6 +82,17 @@ SYM_FUNC_START(__mte_tag_clear_pages)
 	blk_ops	stzgm, x2, x0, x1, x5, x6
 SYM_FUNC_END(__mte_tag_clear_pages)
=20
+/*
+ * Tag a page-aligned region (requires DCZID_EL0.DZP=3D0).
+ *	x0 - region start (pre-tagged)
+ *	x1 - number of pages
+ */
+	.p2align L1_CACHE_SHIFT
+SYM_FUNC_START(__mte_tag_pages_dc)
+	dczid_bs x5, x6
+	blk_ops	dc, gva, x0, x1, x5, x6
+SYM_FUNC_END(__mte_tag_pages_dc)
+
 /*
  * Tag a page-aligned region and clear its data (requires DCZID_EL0.DZP=3D=
0).
  *	x0 - region start (pre-tagged)

---
base-commit: 012e4bc01e339a65dc7c59181b5efb33b171d12c
change-id: 20261129-mte-page-dc-gva-6cd7bc8fe811
prerequisite-change-id: 20261129-mte-page-api-f285a514f1ad:v1
prerequisite-patch-id: fc2943d14606f01e9594700b3b8e616a4e66d1d7
prerequisite-patch-id: 87fc04e73de4eaf7d0d5ab4be5718e362dc47409
prerequisite-patch-id: 0925d5cf3e744a9d6a71462a7198cfea73bb737c
prerequisite-patch-id: 1ef6c57e30b209f30577f98d8e289e77977964ed
prerequisite-change-id: 20261129-mte-page-optim-b66637b0b427:v1
prerequisite-patch-id: fc2943d14606f01e9594700b3b8e616a4e66d1d7
prerequisite-patch-id: 87fc04e73de4eaf7d0d5ab4be5718e362dc47409
prerequisite-patch-id: 0925d5cf3e744a9d6a71462a7198cfea73bb737c
prerequisite-patch-id: 1ef6c57e30b209f30577f98d8e289e77977964ed
prerequisite-patch-id: 429ddcdee40c7bbd954664faf66c72fb6a7071bb
prerequisite-patch-id: d0607f6db21f1a290461d2440f515f7c28df9a9e
prerequisite-patch-id: 58470186d0c9609700a5ff0ef8ef397be802551b
prerequisite-patch-id: 9d25231eff140870244e266e5bf1e88e05f297d5
prerequisite-patch-id: 3f8f449fe1a08fba695871ac6e501a24e3dc3a32

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>


