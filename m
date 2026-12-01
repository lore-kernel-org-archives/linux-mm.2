Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5A11606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=okk/H898
Received: by kanga.kvack.org (Postfix)
	id 55B516B0606; Tue,  1 Dec 2026 11:00:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 50B5A6B0609; Tue,  1 Dec 2026 11:00:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3ABD06B0608; Tue,  1 Dec 2026 11:00:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C0D586B0605
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:00:18 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4D798A0416
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:00:18 +0000 (UTC)
X-FDA: 85495876116.22.6F2D493
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com [209.85.208.69])
	by imf27.hostedemail.com (Postfix) with ESMTP id 4428E40025
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:00:16 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="okk/H898";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf27.hostedemail.com: domain of 3Du8OawUKCIc04z3trzzrwp.nzxwty58-xxv6lnv.z2r@flex--ptosi.bounces.google.com designates 209.85.208.69 as permitted sender) smtp.mailfrom=3Du8OawUKCIc04z3trzzrwp.nzxwty58-xxv6lnv.z2r@flex--ptosi.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796140816;
	b=lxRzpfHRHIC2MDKz1raDpfEb3aX+UWKddbWaPzgGAwQX4yT9G336UVWMeXN1x2hNi9YSV6
	poBWAmdAfWFi5gg6Zxv2cPCq3YZQBfI7o0JoBHop0fPY0fgZZ5rGoG50/v3jyyLM99nFPY
	bibV5XWX3CkeuRoA+Yus3UNqg1awEFY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796140816;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ej04zkSZy1lW2/YAyIrf1scjgL+gLpBkfo/OCULtzyQ=;
	b=TkR2sXL4uF/I5X8MLkVJaDxdVW0OTVoGQeVJFNNBmgq7YmcJeHSx/V7rIGMxyplQWHfU+y
	H9EwITSKHAvCNArBYtjg13v1Adc+Z9aM02fRp8u15v0ekUIrGG64YJpGRCAx4Pcaw1DcV6
	wq9QG5yhzYUiPq33A4iQay4MRTLKIsk=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="okk/H898";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf27.hostedemail.com: domain of 3Du8OawUKCIc04z3trzzrwp.nzxwty58-xxv6lnv.z2r@flex--ptosi.bounces.google.com designates 209.85.208.69 as permitted sender) smtp.mailfrom=3Du8OawUKCIc04z3trzzrwp.nzxwty58-xxv6lnv.z2r@flex--ptosi.bounces.google.com
Received: by mail-ed1-f69.google.com with SMTP id 4fb4d7f45d1cf-6b706aec674so2132161a12.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 08:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796140815; x=1796745615; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ej04zkSZy1lW2/YAyIrf1scjgL+gLpBkfo/OCULtzyQ=;
        b=okk/H898LKraFxOjR4C2KPrgyH+hwQHKdWPxAEu555PATYyIEI4UfS9B0J9mMyqTvl
         8+EABZwMHLubGqGlOWEEAC5s520oVTUv0K/gVxnYGt2IAlC5CAOM1VW1Spfp4CHtX4QU
         Ho+RRhMfS8atai39qxyIYfmlLqhrbqyNOrlIwnl/LxFDTGyiwDYRrxHByTyaHixuQQHJ
         zCQjvCgslZPEVQWwKoGgaJy37+mFE2dN6xQjJxDQY6vycahixd4wo5cdQfmzyf9HChO2
         9+L6Kzyv8RilSxt+WMKo7nYi+B1A6pS3lEdyUNyCrjIwajLkIemGqre7DwA9Lpyt+MyO
         umxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140815; x=1796745615;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ej04zkSZy1lW2/YAyIrf1scjgL+gLpBkfo/OCULtzyQ=;
        b=Tst3DBi3uB/0Bln48cu89zjW/L64auAUG2XVHHiaA9qd4YJ+QQunA3wP5O6tjI7gMx
         +zEYRKBv2hC8pOrUClLeJVrsl6oJbNiQlwse7ilv1sIDrF0CyRjnvdX8Y+Nb2HuoH6zk
         VZx0+44nf+Q7tcjgTBFeb3hHnjZK5lO/nSmOQk//vRipNqCFFnNBPgHrgnYWNMiekZre
         2Pbn+qs0gcNQwMXv2VL38DJBV5fnYs8EhY04wmER7Zyg3wDjo5YpTTmAj7QbVcN1/5q9
         +ahqggCpyycwzGPSfgkguQgjkW6XuSJLGkKih7wlBUAv/ttqHb9SiHDSSu9M9P/B10r7
         PhFg==
X-Forwarded-Encrypted: i=1; AL+hErFS114dFUBRZLvJiwRQxcXqwmV3KYOTLPW4Fz1sc+w9hcFSiIyrFYcwUgyNxxwBZWh6kIvkgrntuw==@kvack.org
X-Gm-Message-State: APuU4Z/PMXW69WGoGoV0pOK8FAvu/Bu6xZGAezq7xrGtULRiQH+biMf4
	goJOUrJtxy0uO1RiIVXZm4qGdCA7kdZPAy9z+f7giNZTC/+pFw8zip1rMT0+PYodj0Gu+cAf2pM
	1Uw==
X-Received: from edwy7.prod.google.com ([2002:a05:6402:1347:b0:6ba:bdfe:4b07])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:897:b0:6b8:8328:8e66
 with SMTP id 4fb4d7f45d1cf-6ba37d62a2dmr18461848a12.7.1796140814320; Tue, 01
 Dec 2026 08:00:14 -0800 (PST)
Date: Tue, 01 Dec 2026 16:59:38 +0100
In-Reply-To: <20261201-kasan-poison-pages-v1-0-6b262a1e4c2f@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201-kasan-poison-pages-v1-0-6b262a1e4c2f@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-kasan-poison-pages-v1-4-6b262a1e4c2f@google.com>
Subject: [PATCH 4/4] kasan: unpoison vmalloc with page-granularity
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 4428E40025
X-Stat-Signature: i9zjcehkgkwf3jhrwxbtb1o76a6t8y8u
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796140816-634942
X-HE-Meta: U2FsdGVkX1/RK3WaCM2RNVz4UMEI6hepscameTMR3APUlqRau9ydjWZbrbZSBcad7Qp21Mq5XdBP+2rc14XkdSKxs3cZK1Z9vGtNNP3pvcTNdRDv0OtMbsBfWVNGgm7V82UhPhGFX7gOpgEIhDoRW21R/tbZH2ZINu2UBA/QO35H/j81hPxpcI/y2UFazhacEaRq7wgW9rtzAc7mv3hP5a3HTY5qcjWVJTSrPCFWAOBY1omaGT+qRiRDsTd5wmhY5Xb7X1YKslvJ9ahge2GJzExdyoZ2LZwHMFPwsMwNoC+6k0l3aikSKP18s21/+vCuaoM1he9ZlW/hOtc5QY7Z/uJIkJqXcyJxBrCjmiT3oOoE1+44GU5xg97jqi8p1U6bIVW3663ZZrATNgMhZ7uw4hWTury875EfFJXp6XySZ5ici7dyiiyVJOoHCRfxS1JPBfDiBE/31BzPz1/FWbT66dDj72fcdteBaltN3asKdkbGFXp7RY6InxZqAqKGAcLbbUb9fXPFMdLFrydnTFfkNBtxAWb5e7n775TkApoFN1LH7tDFnh4Rs2VgwInWFSLPaRGKK9TFQWFyP1ZZe0g1AtS8b+ErBf5y5mfboSMv2BFkRo6TMPTN4IonWkPGTSXUp655fnIswi8gWCAVomSKuroW//Z/42oCPZizwC4bH1dZEd2+HoYUOCg8vCNnvEUCsiw9acMc31HFfGMNZhQsp8ASdR3E3B9mM8+7eVtaj7re1UcpOMe9UrJ7QN4FD5WyzlnNF8zQVnKDgzbyHhCk4lYc+EgLWJytQTkx+y9KQ0SfBmk23syCqfEtbpUWeGUQOvpQqOx98niSZoYpKag3D40kRTZN310pOFpeEhXJ2ifSKssx7rp/qff6TAXsYc8srDaLRVWfz5MaGKxnqoxwN0y0XKJsT8BcRtYj6WEPFjliYdc2+W4TTxzrcojK7GkxfTFqSxURM1+il6KwKvS
 6iUQQv+0
 JRWHR2f9aq7giBp0VqT60WcFLRBl8WL9vsMOeRNDI07DPnHV+rkgLwbs+dty78tHWGNVzfC80ORygY3E9vsuY9DOOI6+GAMrdI+VMYS0u0ofamHKVYE+nQwDpVi2VWMq5vwxs0z6YR88RvpL7fOATQoqj5ooI5lQHq9Fz09T8wSVvkdQcC05qWeOMLdWSjeDOdkDmaWQ75Jkck4KQ1p9vtKZ3U2bzIoNiOXoyzqrHM94uwexGsoswmVbwr7rM7JRSOOU8mazMcRw1kH6m9djy28gccdqQf548844BN6UkVR06JKXcAA5Dmu1YzCjxMYTs04ACqcY+9O1cBoMjxq9p4o2lZwtHkf+tsUpfA0J7KuURk7AsgWjGm1Su5si6JXPCYMuCk95JpcXbi+f59KzIETLe0rFpo1PBQcVLDSHRKRyfXnHkW8MSIWo0KgX2lJlZyTi2VP3bVjaR4KiNMPWhXUVIDDzKV+5ifdGocPhUqRvuXd89F1JAT8AT7wcPpq2kfVfASL7nWNWwZZytTFY6uT+hOFDXx1tn/rpFc3w1yGHXaSCYqh0BR/dlrBnR4XeqO5b+jQJwdf9t5gqoES2PxSc/yplSaQIwXpeaABy07RdlzxTDEsLaUM/7ZdPO9jCI815z3v5440CveKw9qIdR8T8ExqCbKxG9pTQbQwWh/sCJGToemmxdDnEuv3XKVsM5jMZEFDKGDC41eOdtx0v/epRhtc8y9IRhxzkgfNwKeJ9NVaofdKvpVxK+l5OW51xvTod8Zcq/WvSMJUgYJ6jcC13dxf762Vo7zbFnmk7mDxHv/TeM1iw6x7s7AqUatAQGfMr1mptgvr7kMF/s7vJXrMCkjJTJD3u+ztqggmGKf14nqnc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use kasan_unpoison_pages() on the leading whole page(s) of ranges that
are page-aligned, which is very common with vmalloc() allocations.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/kasan/hw_tags.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
index 8efe6b1f88a7..c25268b76569 100644
--- a/mm/kasan/hw_tags.c
+++ b/mm/kasan/hw_tags.c
@@ -331,6 +331,7 @@ void *__kasan_unpoison_vmalloc(const void *start, unsig=
ned long size,
 				kasan_vmalloc_flags_t flags)
 {
 	bool init =3D flags & KASAN_VMALLOC_INIT;
+	const void *pos;
 	u8 tag;
=20
 	if (!kasan_vmalloc_enabled()) {
@@ -374,16 +375,26 @@ void *__kasan_unpoison_vmalloc(const void *start, uns=
igned long size,
=20
 	tag =3D (flags & KASAN_VMALLOC_KEEP_TAG) ? get_tag(start) : kasan_random_=
tag();
 	start =3D set_tag(start, tag);
+	pos =3D start;
=20
 	/* Unpoison and initialize memory up to size. */
-	kasan_unpoison(start, size, init);
+	if (PAGE_ALIGNED(pos)) {
+		unsigned long nr_pages;
+
+		size =3D round_up(size, KASAN_GRANULE_SIZE);
+		nr_pages =3D size >> PAGE_SHIFT;
+		kasan_unpoison_pages(pos, nr_pages, init);
+		pos +=3D nr_pages << PAGE_SHIFT;
+		size &=3D ~PAGE_MASK;
+	}
+	kasan_unpoison(pos, size, init);
=20
 	/*
 	 * Explicitly poison and initialize the in-page vmalloc() redzone.
 	 * Unlike software KASAN modes, hardware tag-based KASAN doesn't
 	 * unpoison memory when populating shadow for vmalloc() space.
 	 */
-	poison_redzone(start + size, init);
+	poison_redzone(pos + size, init);
=20
 	/*
 	 * Set per-page tag flags to allow accessing physical memory for the

--=20
2.56.1.839.g22a8290db9-goog


