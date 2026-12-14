Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75961606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 19:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuUthg0b
Received: by kanga.kvack.org (Postfix)
	id 378586B00EF; Mon, 14 Dec 2026 14:36:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 34F756B05B1; Mon, 14 Dec 2026 14:36:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2664E6B05B2; Mon, 14 Dec 2026 14:36:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E75B26B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:36:28 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 47EBD1C35C1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:36:28 +0000 (UTC)
X-FDA: 85543595256.03.D9DF072
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	by imf11.hostedemail.com (Postfix) with ESMTP id 3EEC54000D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:36:26 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=QuUthg0b;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of ryabinin.a.a@gmail.com designates 209.85.210.45 as permitted sender) smtp.mailfrom=ryabinin.a.a@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797276986;
	b=F5NpZwjJE5j1p9O2ak1r2mmNNR7zqbDRMdedcQ4Mf2CUjb5zc7kb/CmMUYCqLpNwYVP2ri
	wwc6eAZhgcu3WuzlBBIQGg1VssXFo5rHW7aDLnTbcxK5OcHtvpFgvzHguPdNztW4HY2wK4
	PBECWFvkQckaYocp1v8GpikdOdzwLXM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797276986;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=R+kPIQQFkwRB7f8VEXj9CFPgNdkfPkABH+illACYKik=;
	b=8j+R/DoBCbRpmonze/afQit4ANaYfHHfK+P4pjEnLxAqsHt53tqwPagRorahhefvFs32BO
	FWDpkunW/TijPOQcW/ohK7X6IXGZzOavi8WSLZ2C3H18D8ZrRbzyRlK1UXS22yqb2dxx58
	fdOSg7RSkwjTsrfKUDQY+WeQZMfD8mk=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=QuUthg0b;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of ryabinin.a.a@gmail.com designates 209.85.210.45 as permitted sender) smtp.mailfrom=ryabinin.a.a@gmail.com
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8643ef9bbc5so561144a34.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:36:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797276985; cv=none;
        d=google.com; s=arc-20260327;
        b=bzafMF/evKCB7bi3k/DdvKjJqDXGLg0L+uLjLQHTr5GP4LRq5bPOeGjy/wyMw7x1h3
         TG1LNd0zOKKvmRGAA6t3Oskgxr7vPeqprHXZFI6JZrwB0I8yy6QfskwvoTb71LZDW118
         WdxyQ6vF2bpteVQsrkeyjDzmrul91OIC2GoQiSJE6QWI+MTKspPTiZJS6sAw3O4xZsL6
         T3Fhz/np8CFkCT+MQ/pkET4kZlQ/jRNJZZhFPexePz5SrCYa6DIShmMDHa4dlhUh/1am
         uPVUnMNttWfimoXZXcP+AYGCPh7AXIfi1Ul8qf9o/fvJQmfmB0B+rb6Wk9l7Ort8zU9d
         OL1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=R+kPIQQFkwRB7f8VEXj9CFPgNdkfPkABH+illACYKik=;
        fh=ROIhsU2efAZwGCvkm1A87ZitngjG3ud73cyJbKs3ae8=;
        b=dQhgVIDNom773f4s0u14rbm4BJkIwkqfXpDP8eJRRpac9QUoQD62gT+TO3c3HJ5F7S
         AlbmN2sJFRX5wgZNBDpW+W1towYf1QLSDFZBsE1NHrbRzJ22FBbab0cDPxVLnwX3CpIB
         We7RTW7nqCoItlM7dWnVAshY+E19P8piwOx2lKiYYTbA9GfhzEMTu2rGN3hqsPZkwo4L
         g5BY2ioDfiA1S25P6J/2vd8424tIyAFRpbBIgqyR6wlx2b2FIBprsm0hgoevih1RJ8r8
         Q+qIqUU4YJu2h7W20EFkMo9mAgQzVIOB84lDnHiypSa56H26Npbfe66aIUY+LAVhGHsw
         hayg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276985; x=1797881785; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R+kPIQQFkwRB7f8VEXj9CFPgNdkfPkABH+illACYKik=;
        b=QuUthg0byX9mpP6UNMQL3CKE1j+Earq7Cot3QU1laV+3ATg6c+9mYOWbs0tWPAd2F0
         8CV++ExXhfSxf2EnH7P0fM+5Nd63+6zWjfSus8tcs2YVEB6wRWoLArBIS3yLeNiehaFx
         xPjitb6j/M2njPQrGuXa371X1SvSQz1JObGPrIeX3m3C6hZXE5EipeZLukWc0IQt2LoV
         w9h9fadBPHlDkvZID0FGolU7OjW3jip+bo1RJeNhkPvbjDxaanMPedFTWi0cpAv4gpW7
         kKP3SPDfdaoyp01GDB3TVG9ZIjv+Zb+A8EWaQnQZzKAZOTWCTMzPC3xEdugS7wG2n90T
         9yow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276985; x=1797881785;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R+kPIQQFkwRB7f8VEXj9CFPgNdkfPkABH+illACYKik=;
        b=urF05glMezVVysw+3v0U5UaqeTeuk+1xOsbIkjUUBbwHT7ErNBsCe+llfrY6URaC5x
         jx5pnvg2POTAiyeHQSOjMmV5GIIh3K2e9JECGFpg5+pX2pBe62nrcx5kGyMY4SrQOjoo
         6PrEkyc/iwWIl/KnxGPYkfu/LXS12M/kc6M8omYuVhYPyfA271qc0Pds4Y9CHjVVmpbS
         9xEaE6PDM9muYCqAcZn/4ly2ppMydJ1LfIeGE9+CBEqzJzvhXNWeiv/EJlUCLDtXyOIx
         3DGSz6thRe7pfBohllpM4CjF+MQJpf24+jO5WtAXeR3HSq5huoEJy0eY2MaRg9pEhnWC
         Ed+A==
X-Forwarded-Encrypted: i=1; AL+hErHBris/mv5uQmiBlZpcszuhPqiie82u/H0J6ia1ncNuASSBOjdsZ44kUhUzmN1fBsQ/8C0iSIxC8g==@kvack.org
X-Gm-Message-State: APuU4Z8wH70T39kXZDbnHB8t7q6Lq0Qh5eN4R60MmQ2/zPJ/IcKL0KzT
	nUN2w2ReojUqnbiQ2QniajAAno/2fMH/hvKv30f8JancTXGI4GxNAYgtoRJvv2af77NMJciPR5O
	RYnpR6IgyY1Cnh6Zp+COluKeVHyaso5Y=
X-Gm-Gg: AZFdTZdqZf+TBLGpNamRR8WTc/HR+wLvFKKfUBD/u2BZXYeRST7N4sAQLXkKKZDhCyI
	nYsKxVmpivaxLoamJZsYaLJ237cy/2fuQGSECGaAPMPBGaNIxAjT8no4dFi1U603QbbzFScli+z
	446flHMtAnOl83ILBFfKm+S9LSucUkwez9r7NLhp1qZGcd26h/HlCrRQjOoKNazxgIFaUbPLxyF
	l3tLWlKYQzm5es0t5BYwGuIC6BaBpeKM91pLE7SVgygyknhqcDbwKkEA0rBWphixMx/5ReZqdXl
	KS4FeGFH+o3Ukrxy7GPvPmN9CvlBjgtsRjgICwG0wBaVwnjV0sTDlGBm6yDvM2ipcq0JhPYSXbf
	UesnAXJkbQs8pbDGq4qzk0VHuNfYLtdgikTaAGO4rauLOuo4hktJvgsqm
X-Received: by 2002:a4a:d667:0:b0:71a:ef18:ef3 with SMTP id
 006d021491bc7-71c5b1142ecmr10269566eaf.0.1797276985058; Mon, 14 Dec 2026
 11:36:25 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 11:36:23 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261211-kasan-poison-pages-v2-2-8f41913b6705@google.com>
References: <20261211-kasan-poison-pages-v2-0-8f41913b6705@google.com> <20261211-kasan-poison-pages-v2-2-8f41913b6705@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 11:36:23 -0800
X-Gm-Features: Aa3M54o8v_CzWAGnZz1AJxmj79QpxLGzk0WoYEA4vJ882s7Vbs75xQ8PLLPF8SE
Message-ID: <CAPAsAGyvbT0H2FuKG1atfNxiW2nHAET+YRcnSP_rv+sDrCGBGw@mail.gmail.com>
Subject: Re: [PATCH v2 2/4] kasan: add page-granularity (un)poison helpers
To: =?UTF-8?Q?Pierre=2DCl=C3=A9ment_Tosi?= <ptosi@google.com>, 
	Alexander Potapenko <glider@google.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, 
	Harry Yoo <harry@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, Ryan Roberts <ryan.roberts@arm.com>, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 3EEC54000D
X-Stat-Signature: hpfj4adwikbqew1ee5wm5m78ft56bmnb
X-Rspam-User:
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797276986-515866
X-HE-Meta: U2FsdGVkX19UUxfja7HzPxrPT8YefRVJjZPDbV7by2WXG9r3M6sbfko8ke2hGNb8h9LLMDh7cPBUO462J9kfcXMcOLaUGpEDuIDqbEknQxg7hPBr3mMGAM6S+wr0WLy3iWw7SDFyRRu8ZoO/X7PsVXdrqsPD7kLRncfEOMjcM6jPYq5ckwNL/8Q4vgH4EfhtUXqwev2XgMYuUtC7/AjlL9WtWq3bcpmUf81a6KFxr4xPFwpFYFH2sJnzMmEPkcYUS1S3e7SF35BK1t7VeMrlG8mLGvukKIxTqlRIYya2aqPNdSUB/ZfvVYjTgYAC1cS0Qa8lrCY21E68XFnLUxSqC/UZ+EpLbPcgLaT8mH+/Iv2F742IjsvfRsXH1shUW7+zRGENhqNxd5N3us/BmDtRVlXoqZLLoPvP+9BQ+qUUCi4lxfqTQvVfm1xK4T6n1FpTN4KWi7IXkxc8nW+syPUIxSNnrhW0A3LoI8jSWruh2Tnb/7/Rh5s1KmfwaNrApuDc8Cg2Cv65Le2Gi5qZ5oU/rNL39P+M8Lu+iqDmxy0hEc+EB7PlLp5fDjsQqbdQBkQYW6nJ2IKPbtmrESle9HMJttIHPlQrv3zqvb6HDPqlajAcCWpWIrPHend9h8nJ9WUBf8rLJdf8Nhh6bzpPATvXtqhjjO/eUkI70Rn0KTR1JOfVRMHraTlDVcYMGIwRir/Gt8HDb/PbDDBHL3wAzYDaJZB9X7Rw84GTZoF11fBhPdTibUt5hOr3sFssHZW+Gj3HbJSDt+wgT60XK2zJHjYRB5EjOuAqc1W42jUIYBHC3zPQxJK//iX0tU8ke66ywjqopH8t2MZTPnXsc5haLqNFzOsDNUEvT94EO0TzR9peQr0PwHCsjl6R9a0rvCUidpSxl/L+L6S1RIWcQNm3Bllkt/PTjzCgnAk2mle/dXaxxSEXUyTbRquPqajm8O1BVHBbfH1A7FUPdSErz3h/Hzo
 FaCMC1Bb
 lWV6rqmsppKnW8yvoXaVdU2w/JoWazq/yts0PAJYfrIevpG52AMPkWZTaIOUBKyLwh/wiy88QvBmwHzCXjgoFPJsyPDKub45nvJPlJrpr3h38PRNre87PTRZKct3BtzLtHGoI+VFWMC2BECHMJJZxgDS5zehBkDNyhEvJFT0rDePQ2fyQtpIgcXKYbaatgAgnvU2SRZZ79EGiI2Ugv8qrxRKWoRKwW/+ntcDB2+dy5k7wGIekFf61dqQ51UhscVRQ3gm1feL1P2YvTS8RKZSrU7RK0t/TodscDYcZledfOSC5WDnoLC40E2ZHmvQYRD/I8oAlM+oywpRawusxGQ8aFd/slKGV9LAB2FOFrgEYX5HhnTtjnRPIBFiVqwfxDoh5lC+2OiVQx4BfV7o2Xqmh483yiqEysTZpJa7tudZLpMcFnhE0xBYfPVqkJHqr5l5qhSqfLXo8pGMKvbweA08mduhHpOCihAmGCplYLSzDG0bZppuYxLmfdBi2qU4d+mvUMx1/ZZqCMDQKN6/sl5V95nbVi1YdgDDKt8P0/MKThQYkZR5Cm6JsnzBSXYxjqTLyz0RmPMgS7KMto3z3lpN0NUsjn9lXBiKJvXa/Q57HuPmPfoESSoqlmDNUIgN3PKB4qxq4SEh6vulbI3UPaFXGvpJ4UyOwjUWVllR+L62OMo6s4g0bbbI5sc4NmMfNOQh0qfvVwF6/thaGC66VUNjEdqqIi1XQ0/7ocHIitqcMNTZCwC4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"Pierre-Cl=C3=A9ment Tosi" <ptosi@google.com> writes:

> Multiple KASAN callers deal with whole-page ranges, which they pass
> directly into the byte-granularity kasan_[un]poison() API. However,
> certain KASAN implementations such as MTE (HW_TAGS on arm64) already
> provide optimized page-granularity routines, for tagged user memory.
>
> Therefore, introduce a KASAN abstraction for such arch APIs, which are
> expected to perform better (purpose-built & I-cache resident if user MTE
> is active) and lead to more compact KASAN code by replacing the inlined
> arch_set_mem_tag_range() and its unnecessary head/tail handling code.
>
> Fall back to the byte-granularity API if this API isn't supported. For
> now, that includes arm64 but a future change will switch it over.
>
> Convert whole-page users to the new API, slightly improving readability.
>
> Note that npages=3D=3D0 is short-circuited since there's nothing to do,
> permitting arch_set_mem_tag_pages() to directly wrap arch routines that
> assume a non-zero page count.
>

Instead of adding a second set of helpers and converting the callers one
by one, couldn't the HW_TAGS kasan_poison()/kasan_unpoison() do this on
their own? For a range of a page or more:

  1. tag the part up to the first page boundary the way we do now,
  2. pass the whole pages to arch_set_mem_tag_pages(),
  3. tag what is left.

Something like this:

---
diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
index a848eb2f9910..9700feb2147f 100644
--- a/mm/kasan/hw_tags.c
+++ b/mm/kasan/hw_tags.c
@@ -282,6 +282,28 @@ void __init kasan_init_hw_tags(void)
 		str_on_off(kasan_flag_write_only));
 }

+/*
+ * Tag the part up to the first page boundary, then the whole pages, then
+ * what is left. A step that has nothing to do tags nothing.
+ */
+void kasan_set_mem_tag(void *addr, size_t size, u8 tag, bool init)
+{
+	size_t head =3D min(size, offset_in_page(-(unsigned long)addr));
+	unsigned long nr_pages;
+
+	hw_set_mem_tag_range(addr, head, tag, init);
+	addr +=3D head;
+	size -=3D head;
+
+	nr_pages =3D size >> PAGE_SHIFT;
+	if (nr_pages) {
+		hw_set_mem_tag_pages(addr, nr_pages, tag, init);
+		addr +=3D nr_pages << PAGE_SHIFT;
+	}
+
+	hw_set_mem_tag_range(addr, offset_in_page(size), tag, init);
+}
+
 #ifdef CONFIG_KASAN_VMALLOC

 static void unpoison_vmalloc_pages(const void *addr, u8 tag)
diff --git a/mm/kasan/kasan.h b/mm/kasan/kasan.h
index 43d608899544..f1fbc8b346e1 100644
--- a/mm/kasan/kasan.h
+++ b/mm/kasan/kasan.h
@@ -470,6 +470,17 @@ static inline const void
*arch_kasan_set_tag(const void *addr, u8 tag)
 #define hw_set_mem_tag_range(addr, size, tag, init) \
 			arch_set_mem_tag_range((addr), (size), (tag), (init))

+/*
+ * An architecture may provide a faster routine for tagging whole pages:
+ * @addr is page-aligned and @npages is not zero.
+ */
+#ifndef arch_set_mem_tag_pages
+#define arch_set_mem_tag_pages(addr, npages, tag, init) \
+	arch_set_mem_tag_range((addr), (size_t)(npages) << PAGE_SHIFT, (tag), (in=
it))
+#endif
+#define hw_set_mem_tag_pages(addr, npages, tag, init) \
+			arch_set_mem_tag_pages((addr), (npages), (tag), (init))
+
 void kasan_enable_hw_tags(void);

 #else /* CONFIG_KASAN_HW_TAGS */
@@ -508,6 +519,8 @@ static inline u8 kasan_random_tag(void) { return 0; }

 #ifdef CONFIG_KASAN_HW_TAGS

+void kasan_set_mem_tag(void *addr, size_t size, u8 tag, bool init);
+
 static inline void kasan_poison(const void *addr, size_t size, u8
value, bool init)
 {
 	if (WARN_ON((unsigned long)addr & KASAN_GRANULE_MASK))
@@ -515,7 +528,7 @@ static inline void kasan_poison(const void *addr,
size_t size, u8 value, bool in
 	if (WARN_ON(size & KASAN_GRANULE_MASK))
 		return;

-	hw_set_mem_tag_range(kasan_reset_tag(addr), size, value, init);
+	kasan_set_mem_tag(kasan_reset_tag(addr), size, value, init);
 }

 static inline void kasan_unpoison(const void *addr, size_t size, bool init=
)
@@ -526,7 +539,7 @@ static inline void kasan_unpoison(const void
*addr, size_t size, bool init)
 		return;
 	size =3D round_up(size, KASAN_GRANULE_SIZE);

-	hw_set_mem_tag_range(kasan_reset_tag(addr), size, tag, init);
+	kasan_set_mem_tag(kasan_reset_tag(addr), size, tag, init);
 }

 static inline bool kasan_byte_accessible(const void *addr)

