Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CD1DF606A68B
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lBu4MFX5
Received: by kanga.kvack.org (Postfix)
	id E0D686B05BC; Fri, 11 Dec 2026 14:05:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DBE026B05BD; Fri, 11 Dec 2026 14:05:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CD3816B05BE; Fri, 11 Dec 2026 14:05:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A7F6F6B05BC
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:05:02 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 39031A0BB4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:05:02 +0000 (UTC)
X-FDA: 85532629644.16.54FF8E1
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	by imf09.hostedemail.com (Postfix) with ESMTP id 69024140010
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:05:00 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=lBu4MFX5;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf09.hostedemail.com: domain of 3WkkcawUKCL0swrvljrrjoh.frpolqx0-ppnydfn.ruj@flex--ptosi.bounces.google.com designates 209.85.218.70 as permitted sender) smtp.mailfrom=3WkkcawUKCL0swrvljrrjoh.frpolqx0-ppnydfn.ruj@flex--ptosi.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797015900;
	b=seK3Pvjc5LyfR+k5JK8rHoDs/JXgqWY4CceX7mw0xJKIQsJnY/3aRQd/MFa9vS9jnFHKBO
	yVDVBAXt7ceFRCIrDxvsGavgKh3A2PmiTm1aOMRdm3/Xdc9QWnLdb7Jlq9XVVzpARrMsMA
	15ND267CZJpt+wo311KY92HhaNiXVSY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797015900;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=fp9nIBaijE4BTNWG2DKdPbONggvihsL468lVsUhBeUg=;
	b=P448FnfuzqxTkuRtyZaZKxsqhOileD4YZUyMEmyJoEtptpCvCXGVu8tIeZ/PbusFMRcbSZ
	gmDnT7rlJpv7W/5HnWryUKEIu59FcyawmICsNn2ko73Fj4EomixKDU6Akwt4QYKwxyf9xY
	UNHCby0Swy+e2q9esaWMMsF1lKdzaHg=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=lBu4MFX5;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf09.hostedemail.com: domain of 3WkkcawUKCL0swrvljrrjoh.frpolqx0-ppnydfn.ruj@flex--ptosi.bounces.google.com designates 209.85.218.70 as permitted sender) smtp.mailfrom=3WkkcawUKCL0swrvljrrjoh.frpolqx0-ppnydfn.ruj@flex--ptosi.bounces.google.com
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c52763ecaa5so110910366b.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:05:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015899; x=1797620699; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fp9nIBaijE4BTNWG2DKdPbONggvihsL468lVsUhBeUg=;
        b=lBu4MFX5RIcViIfABuaG0zTkj9GM7NXR5VD20knysbS8/JK7d8xoyX7N9C+d5Tk+ce
         PuTjm1ckFDZ+3plVQxB71Pgax/LnleF7iic0GtFWx++pJ7uJ0KZZphyHp6SlEDl0PaAM
         YxzKrEr1Ot8chxJ2CVOlvWqHQ4jWjkV0qYx/mJdr5YLKeCLLPkp5/fdvoI1UmWFB3Uim
         C2xtn7zO4n/7oJ5nMNQdH1crHRIYhGqN3e0bJCux48iIqaATPrVCMh+zNUaFLrLGdcI6
         LIqDUcsJTqVDAGs8WXE4WtMdCJm7gmagP3hG6R34jLdnqTmF/CQm7MChLE0gbK/qFoal
         iOFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015899; x=1797620699;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fp9nIBaijE4BTNWG2DKdPbONggvihsL468lVsUhBeUg=;
        b=XF7fOVmTkWMneghl5Cm58fYpOBi1jU5NlNYeEGXxGVkHiF6QLJI5der4Td3IckYRrS
         nAiwTqkGGFI/UgdQK+S8sf45UeyEoyDOBneBiDZak85wJXFiIN2JQ1Yk7GT73eqM7+JO
         MG+1Ur/JM0m3VhvJl4APLL6k1WHK4+OBVAHSnLAEyIY3aFSMXLYYW1XY6Ig+1105jsW6
         Xp4jYvbyDurIyujnPaVcg8/w3i+2e1WUZeeWjiyJ6UukPghocsJsoNOuxnAHPriq/x36
         aE16BkuEY98qJx6bFAMhbeU1rPJgJCzrAP2R/0C1LcNWaFxA8kkZkDwmJjGodBSaSeAa
         Ex7A==
X-Forwarded-Encrypted: i=1; AL+hErFbWC+oVJA++jDbUqsUeB5U5XmS9b60ISwo8IddCFCyTdt1B2wYlTdPsAmaVtnfl2o/lyQepHZ5zQ==@kvack.org
X-Gm-Message-State: AB4q+uHlV8VFby3lIAO9vLtyWp2i23itd7PRwwk2PH5j4wm6kZXSBhy6
	eGotQTnl1zMRiPV6+4OuZusUIC6rS/gGJStPmXtfSvW1KYvakR23knrFydMxFNgCKkZQ9o5SAea
	f2Q==
X-Received: from ejgu3.prod.google.com ([2002:a17:906:b03:b0:c55:4c48:680e])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:3cc3:b0:c51:b3bf:14da
 with SMTP id a640c23a62f3a-c55d11b088amr265329966b.39.1797015898965; Fri, 11
 Dec 2026 11:04:58 -0800 (PST)
Date: Fri, 11 Dec 2026 20:04:52 +0100
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAFRJHGsC/02OzQ7CIBAGX6XhLAlLAUtfxfTAz1aJFipoY9L03
 SXtQY/zZTOzKymYAxbSNyvJuIQSUqwAp4a4m4lXpMFXJpxxBRwYvZtiIh3Dh77jnEJJkS6TeTy
 So0K0avRnq40EUgVzxnq3yy/DwRmf79p4HeMv0TdHgHV/gSXjIQZv0THOPQPZL7vbmoLUpWkKr 75RyLoOWlAgdcu9Fq3w9Rmrz+i4Zp2wErVykgzb9gWbzv+c8gAAAA==
X-Change-Id: 20261210-kasan-fix-unpoison-vmalloc-4436fd7b9a51
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-fix-unpoison-vmalloc-v1-0-ed7a0adbd1cd@google.com>
Subject: [PATCH 0/5] mm/vmalloc: fix reliance on KASAN when kasan.vmalloc=off
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Uladzislau Rezki <urezki@gmail.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, Ryan Roberts <ryan.roberts@arm.com>, kasan-dev@googlegroups.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 69024140010
X-Stat-Signature: 9g4cydx69wgcn6k9bnxy39rromydxfox
X-Rspam-User:
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797015900-679464
X-HE-Meta: U2FsdGVkX1+wFguwDPhQydSNwYADLLbE8eVgTEabpjXb23g7+Gv6DwQURI584xciPSBpqMMvCuTaw0ty4Ji3MTRSN0xiDQ/mbX+bhFAlxDCKYurU3p/xA/Hdm/ZOg1ILZ77QmiwNqadJ7tpkEJqC27uuF5WJkVkaDh7FGH8Ad98kfrwtixg+HxHwEVx9g8WO13FLefiLw8HqWfUGXciYChcY8fycUVFNzZsDkEl1/HrwawWqq8Jn+XOoWSuQX72999lFPvwuO29opmavAxLii7jrPkTla8gk8H7OEJIwyCOmPv2/CcjgbB9c1n0DnPaSoDI7p11hiQWw8n1+/kxtBDoQwahJb6dsHpqSt82QkHjZhpEbHr3AacHDMKSgOlXSTpMaIAjdzxqpDGM9OIYH2yzxHdvFyGg1clxzV3QZDfIrzdkcF4o0VTD9Ly7lXNMctfn7s+qNcJ54cAKJEWwQ+X52mSU+pbMHjHZHomihKc5JiZgpYg7ArQNiW1rB40wvqtGZ15ZsU9mk2i9E/q4ZA+gRYpeLxROQ2+hotvi1aHOdzv/I8eDw6aB2Q5N4ypoaEMeoFPt/aLG2WM5qGHYIEikmICobyKmoGqGJK8UHaGCM05POIhdfGh0EkKH3dtEnefrIqhdRByHhMZMnILoqFiMAI6rc4BKxQmeNt+f9jeJyy7Y9a9DDUFLtYPUDvscUQAySWyuuGQr1n1zbRxxicJhVKNAy6PLZX8/Gu4HhKBDu7m1VMKFfyK9DdfeK/hmJm7sGEHdLocSbaeT0pILYO6oIQA8q6o9/Ml47B18Dkyp8v0AHbcZZZ4SN/q6lwfS/Xxbgajf6STFI9XkmqBCimbz+Gf3hCyH+pmmXzSXIqdgKxx1FkGEhNAgTnobzPN04alUn9J/BCdM2CBS7QGQ64cjeAylSgk9A0lEaHFFejwILdtv8DHX0Utik36POXGBITBJ4zj8qSSsDgJyYJCU
 c7ilwF0a
 eeGEMIHhMGjidr7ass3hKz6TwT00VufTwo52g5WDz2AmwpAtrGJIjM7BrUMhOyTUQ1MRZdo5MjE3ByQFMWWL/ReoQ4xwU7B3/xI/+vSFkhqVgMLbroB1MD1Ga3nwiEIQQERJTZ6KIJNx7KYlDDIum0tC7oYEYYS8AlaXys5OjaY4gsfAKtkmTdJ1M1dEpC5i2dPxo74+z3D2duRpPAwmivj4SNx80sLTotfghZohb+2a1FArGMp16GU88C/aIO36OOM3ibzggZE45IR8qO5sadU4c5onso9EYJG2S5lySJj6Pq6BMnazpOuMZ8VuAFize2+bWKnprNta3D5phzGxV0L38R26UHarED6hzOv8aYIG6PYMluIHaIGx88E8z+IfGTuALqyP3/Gs5b2hprJgBhDFqkwgo8nJ9ATPk+BjPG5Flhmw8BdZiAYEGsSDHVjZ+Vd9KXs8/pU4NCplsJzbo2vpLarL9+NDmCWBqtNe22CAH772x6KTB4wmRbjgiwtVBqlk8Wdap3wgJ5HxzOLetIMwhw1kQMnJ0tCdsKUCuD/JlyqFIz9iFo1kGhIS4Wv4WoaOAvCHg6nGsYVmBPj8ALXYzgw2SVwNbuXNrrIvtcbTx2rRXetQ+tfVAwPNaULaFU5MDqLeWJNXEcD7QvclWYj3F4NkifHTrlOq6/s+O2VSwV3KF9BNGzZY0s4VWF0lBjp8stg/BihRdoxnS1Zib6+QvnPzdci7I42pYmWSaC+iJRjpSLZkcdEj/IpA6rAbIWJBsggP2v0Yjk3XhpVE63Nro9hK7v8ka3t3IuqRfG5B4yy7geZjgdOfRrAtdP/zdsj/8+ZZiNmVR2Rqq8qghOSG3tCYEjAT8uPS8YADIUK4C3VrZb0PZhMKnTDZkKhJZGnaw
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(Based on my previous kasan_vrealloc() fix [1] to avoid conflicts)

This series stops __vmalloc_node_range_noprof() from relying on an
incomplete page-clearing KASAN logic when kasan.vmalloc=3Doff, instead
falling back to the regular page allocator.

Patches 1-2 introduce helpers the fix needs, patch 3 is the fix (see its
commit message for the details on the issue) and patches 4-5 are
non-functional follow-up code improvements.

[1]: https://lore.kernel.org/all/20261211-kasan-fix-vrealloc-v1-0-609635090=
743@google.com

---
Pierre-Cl=C3=A9ment Tosi (5):
      kasan: make kasan_vmalloc_enabled() public
      mm/vmalloc: introduce should_skip_vmalloc_kasan()
      mm/vmalloc: fix reliance on KASAN when kasan.vmalloc=3Doff
      kasan: reflect KASAN in kasan_vmalloc_enabled()
      kasan: check kasan_vmalloc_enabled() in hooks

 include/linux/kasan-enabled.h | 18 ++++++++++++++++++
 include/linux/kasan.h         |  8 ++++----
 mm/kasan/common.c             |  2 --
 mm/kasan/hw_tags.c            | 41 +++++++++------------------------------=
--
 mm/kasan/kasan.h              | 13 -------------
 mm/vmalloc.c                  | 12 ++++++++++--
 6 files changed, 41 insertions(+), 53 deletions(-)
---
base-commit: 6e088131615932d9434d443b97ec29084b5e96c5
change-id: 20261210-kasan-fix-unpoison-vmalloc-4436fd7b9a51
prerequisite-change-id: 20261208-kasan-fix-vrealloc-1dbec022d015:v1
prerequisite-patch-id: 82fec4ea623d82ebcf877c56270a2d5107b65508
prerequisite-patch-id: 06285ba09968d5a396a8fdbdd011b07c4b9e7d2d

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>


