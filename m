Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D29B6606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 04:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eNPtECZ+
Received: by kanga.kvack.org (Postfix)
	id D61556B00EF; Mon, 14 Dec 2026 23:36:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D12A86B05B1; Mon, 14 Dec 2026 23:36:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C01736B05B2; Mon, 14 Dec 2026 23:36:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8D10B6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:36:21 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C644040322
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 04:36:20 +0000 (UTC)
X-FDA: 85544955720.30.EDEA126
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	by imf21.hostedemail.com (Postfix) with ESMTP id ED2501C0010
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 04:36:18 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eNPtECZ+;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.214.174 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797309379;
	b=BEqjsmqNCbhpUHpe7OYp4CyiTZdiAj5/6LziBrTRq27SM+6vk2kvv70/mJwilY4G063/p9
	UAXVaXkPwyS4llm+vBfrpsDMTZkJyI2zradZqD8i4eNlP5KmzC2W9FmgZn1UhGPOrguvjv
	dpiQQi0Yd6MkqY4mZt1oP3ZEDgXTDtI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797309379;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IH6hYmYHxzAkBsJFuX+aaXtM5MDQKsR7UnMdUw7p/sQ=;
	b=a9iQ8xJlC5tVtPFNcA/TIJEtik4N9S6se5mmfy1thKd6A1wa8LWcjH9QjRPxTQo8ZRnN2x
	vXhlUFxAPhONLzITMRhU0Uw9VJTYhcJKMtUXkXKYAKcyIXRY26zfLX3Mv9DxJDIO93Ukm1
	HaTo0Ch3Ylwx0xby5nulRi419N4J8sc=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eNPtECZ+;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.214.174 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f03eeda984so2354385ad.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:36:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797309378; x=1797914178; darn=kvack.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IH6hYmYHxzAkBsJFuX+aaXtM5MDQKsR7UnMdUw7p/sQ=;
        b=eNPtECZ+T21uTdpvagFh/hcCDL59JmbJU1oLNDDpu+fMrRbBPDd3QKQS8dnldL+Oeh
         qWYf4yGRtURcpzJcdlX5FHbWQxRWQ0Y/RD8z7OywwUebQ90D3dE8LC5Qq9KKbGEPSiv7
         IKiCBUITJ3WLq/uYw/vga3vYuuYEL5G/9znFOkcAIMMx3SxW6GESAPF1qjDhIKbVJ5wO
         9eexlZsi31RxNRJiOpZKhXFWe6ZSNIXbxUS8OGXknXsD63yreUwF9INw8zFN/k45jri+
         FF5hQjnNx+UwsWqmmq7fCXbbUwfHhfw3Fg2wU1FWGSGgfR44lKHZe17D2DHBz7AF/YbX
         5mrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797309378; x=1797914178;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IH6hYmYHxzAkBsJFuX+aaXtM5MDQKsR7UnMdUw7p/sQ=;
        b=w0IK91pTYHs0y6fgPQvCLGSiFE55GHrASRv6zNHOST0WqpwO2Q5b+3Hpojm3anrCOH
         F8Nfl2/XXnhOgu3fn6rBZK4Se6tPvxdKO+EtA4TRaYhfEyMfP2VNv4+hKBPbvAYQeozR
         AjOqvvZMf7Bz6maOraWxRODRJYKEtF0LxjB3Wk81IywWNQaZmiN7bXVPrdTptfjtg5ng
         x3lkP85mhHMleOLxIW8NxLFcEhvpsuOmVn5Y8XfdryftRJ6Uo4lU5WAgm7WuQpBWKl5l
         L8n6STYGMOybq8NRxizjfrs39Y/9+JR4+NjFVFaTEB46WO2vPMtoHAFok7c9B7ep/0h7
         +VuQ==
X-Forwarded-Encrypted: i=1; AL+hErGNIlCeCp4QrgjtihaAn9VsQlnW9d04DjHj+ZrD5dkBJqSDAoKx9u4RaKgglwfZkgN3kk8Rk+4V9g==@kvack.org
X-Gm-Message-State: AB4q+uFr7jV5opILh1DyjTID2vhWdMGEHd/ZDU8SQoTAadTIxvuRWpiY
	UB1T2g+CPPzCVWWaiUIFban73S/MKc8FnQTkxJZCd8EVhbBfnf9CEhu5
X-Gm-Gg: AZFdTZcnrXhZIOJdkSIPhAm0de4+jJLZCVCVf8ogWj6685EkazS2eB33kJVsG/Nkkuu
	T7yKtJCMD7MstSuwhwCmqP0Z2/Lwr1XIcPAt0341p9m9ojcMxaSTShaYZ6o7p+hEK0/vdR8aSaB
	GiDyqGTaOMHCOGKN6OpPY7+epYc6YDbSGygDAs4Ct9GicYJLicoin1hAbDhVrcCrrEP83ZOxBjU
	CAqUkeLHWoAmz2oXa5KyE643VyNzF6M8uWR2vtbQ69GSVsP8IFX6AraSAgHKBwgpaPzSaHGnqAL
	ZKC1W5FBlNcjkXHt/pfHkDi/f1K6ZOhQbXNykkdNO9dzvpQ+/Zh6uV1sLgdUPUJzuZj8eMOVe+k
	Vn3Pki1je2ULOXzKTOOMt95H5NzVla/0cMyD8YvynbZxfHKfjdfT+mVWwgbvaijsyIXzrl7Mbal
	ysLO58y+ko5R/88mu2R8Bz53Y8OdFfVPpbIL2Vxp8A+6DDrh4+hITrYvDr/Mq7lp59MPP7WdLkV
	T9gdfB0DtLC0XLCK5Vo66fNcglx1j5jg2d8pu83HpCWfgBu3oanByNmb4RvEA8uwLYeNpbsc0OS
	okNfBDgNrQEnrRabKvP1LxS4alauMl1twBtm2m1Z1wYtSyus1Y79eV/HHvcddqQbU+FsnfCUr0I
	8o2E2vJfiODI4+ivuERDr7P7A4Xx377hQLYPlq/93fMWZv2aoqGWYMupdmxFUH50gBt2JSYolar
	94ZQ==
X-Received: by 2002:a17:902:db09:b0:2f0:a586:81d9 with SMTP id d9443c01a7336-2f4a93e1fdcmr73767365ad.50.1797309377369;
        Mon, 14 Dec 2026 20:36:17 -0800 (PST)
Received: from localhost ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc9effsm4768345ad.67.2026.12.14.20.36.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 20:36:17 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 04:36:16 +0000
Message-Id: <DNL100ZAB8EB.1W7WIL156OMDI@gmail.com>
Cc: <kasan-dev@googlegroups.com>, <linux-mm@kvack.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <bpf@vger.kernel.org>, <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH 0/4] kasan: share shadow pages for sparse vmalloc areas
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: <rx@enzoventuri.com>, "Andrey Ryabinin" <ryabinin.a.a@gmail.com>,
 "Alexander Potapenko" <glider@google.com>, "Andrey Konovalov"
 <andreyknvl@gmail.com>, "Dmitry Vyukov" <dvyukov@google.com>, "Vincenzo
 Frascino" <vincenzo.frascino@arm.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Jonathan Corbet" <corbet@lwn.net>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Uladzislau Rezki" <urezki@gmail.com>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Shuah Khan" <shuah@kernel.org>
In-Reply-To: <20261213-kasan-sparse-shadow-v1-0-9d0de5194925@enzoventuri.com>
References: <20261213-kasan-sparse-shadow-v1-0-9d0de5194925@enzoventuri.com>
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Stat-Signature: upjzgbbp3q3jpuhuwooqo3wu8y1pwkhg
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: ED2501C0010
X-HE-Tag: 1797309378-909168
X-HE-Meta: U2FsdGVkX19se9aqNdHNcJntIJViJh/jmwgATyi/H7iSA4kgmoACClJFjItJ/41YZfjhmzR2skxdHBt5CNljw5yAyWch+8QnJx14qXUNZUzecBe9aBhlMxdnM8I5GVRUqaGtt7keQBUIgycYU1qcwBVqAX61H1ypu9SU2OEk6YL6z4bprnGy4ZNjAk9+iE8N7KjJh18er61nM3HbnxWRQdDdRbNs+CSeDFfQOzd6KmMGAX1R9jYUCoff5nFfW3/7Rrl9U0F5HpUnTnL8bAliOkvvvrb8uOBiQxM9DBlRfNSITE2nbrngrPvXlH57hImrHDJ/TgnHlp2YT76j2aihFrXU7acD7740zrNS2UTzKsy3pR8wrCZKr5GpeR5uwEZlHQTWWK+f+rNpEWoI15p6RLJrLicnvdnZfr8asf0oro0wAQaTfVicZ01yt/TR0+frROeYjmRo+nT8S2bXMm9DgX/vEwL/gt9xy+MQlNFnGl/XWJtE8CvT7I5OmoVouZ/oQBkzXS0xGHNNrJYwZgdSGpcCRG8721aeTaMq/mQnh91PQT4oH4EfQ/IFtWE1PVre6noElWZKafKKe8Pf7RvtekvGcJ4iLRbbDEmAAIsMqN/nqG/FV3Bd68dlrkM2obSYtfgtnSGkHB6sFsU1jHZeVHwofSh9fOVI4EXrWJeOGPJ6IxJGiOObgodvjN3nmAWLXs04F6a+W00UOUtRElaNQ5P0j9mvXq5SqdgyKDgxREhfHWzU2vrI54rsN3Nu9gQp7HYivlCvzzGtcM+8hGY1NBCbleY2tL3X9fMdHK04D8T2XzXF01TsKKsuoYC62K9sSggpxi+kcUKkGMUs6V7qo/2D0VMPVhhD+oGUfckaEKKKvgOJDSju73AYolWaaop93erJjrOTOCv7BvQgYDh+Hzp2pByigklFoEfuV4+g0gXW+j7+MXOxzWV7iEz5Ymne7w2G4K1jpVUf1e7hjK6
 KoNF6oZD
 0D9zGV1lkiGtLjdisQJ4dMkl1Q2IW/T2BJM8D5q8WDvrhzXiuHNsGQiD/VJNkwhCUQZRmhj7+pivjmXl9MJgw07TLAWAeq8keL5pZQdwMp93rwuYAw47cYEIwvLBhZJIiOSkLui+Rou8Epz1RMXBlirDqlsYEW9P/Y2l4HuIoH5ReeTsp4xhr5gmS2Dta0Klncq5umE1Xm4TYUHEJbHrXuZg/kyi04dg4uzSKFRGJOBq643GjOsgcD0StrMacXMi9OwDrj4DPaphAZThHSUBJ0bou4kvHs0lpxqQeTMqgsrXSRd2Y4o86N3QjA8lExYgRuKphtTEq9l+m00aE3HlHfXcxD3mG3EZyYWcYAdZaMvNs6jmauS4HNoUZXCtgsNi59v0wODOwq5BbCZdf9oiFPtIZw0L49e1JfCNv3JWbUQVWGLqeA5OawA3WMa7MV94q6kxFlUE9iKx3V2LswDB94A2PNdeR+Phdg1gZsmBxvqqHzRvWQNVMwTNM2HjlB0BANO6g9lAoFcghzJQwePZSHxr7AYJcZNZ7U5VVqlSAhmK3h+NRj4wjNq2PZxPTlTcKXKGiUNP8KP3Uq6W5cVVh2VHdH2DqaKC6x3lwRnZ7kizNGzGMKeiob8Wj87YnKPUpMMuXzMBOoYFLZ1YisTqW0NJKwLBwJDrUtLuhUPDlxfD9bDNM0OCsXR9Uz6k3RPwn6OecN8sxqEQ8ogqptygOSVFe1Aql1QfEUWMjEUkTozGdww5Qd+QFFkdauhRp5EOTiyGV8/YlTHu/XWC7GKdlsLC1vlHBt+8dd5sySM/i7l+dUzw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 02:59 PM Enzo Venturi via B4 Relay <devnull+rx.enzoventuri.com@kernel.org> wrote:
> Share a single reservation-private shadow page across the interior of
> eligible sparse vmalloc areas, retaining ordinary writable shadow at
> the boundaries. Update the shared page in place during activation and
> removal, preserving poisoning without replacing PTEs or adding data
> TLB flushes.

The problem is real. It hurts bpf CI.
But 1019 lines is way too much for it.

Why does the page have to be private?
It differs from a page of zeroes in two windows only:

  window                           who can hit the poison
  -------------------------------  -----------------------------------
  inside get_vm_area()             nobody, the address is not out yet
  free_vm_area() until the purge   a late access, that's a kernel bug

KASAN has a read-only page of zeroes: kasan_early_shadow_page.
kasan_add_zero_shadow() maps it at run time already.
Without CONFIG_KASAN_VMALLOC it's the shadow of all of vmalloc space.
Lets map it as the shadow of a VM_SPARSE area.
Lets also align the area, like MODULE_ALIGN does for modules.
Then the area doesn't share a page of shadow with a neighbour.

  the series                                 with kasan_early_shadow_page
  -----------------------------------------  ----------------------------
  alloc_page() per area                      the page exists since boot
  try_get_page() per pte, owner reference    no refcount
  FOLIO_REF_COUNT_LIMIT fallback             gone
  write via direct map, dcache fallback      nobody writes the page
  VMAP_KASAN_SHARED, kasan_shared_shadow     the pfn in the pte says it
  head and tail with writable shadow         the area is aligned
  unmap, flush, free stale shadow pages      memset() them to zero

The diff loses the KASAN report in the second window.
The ptes of the area are cleared there. A late access is a page fault,
unless TLB still has the entry.
An access to the guard page is a page fault too.
imo that's fine for VM_SPARSE, but it's a call for KASAN maintainers.

Here is the diff

diff --git a/include/linux/kasan.h b/include/linux/kasan.h
index c1ac797..e9bffb4 100644
--- a/include/linux/kasan.h
+++ b/include/linux/kasan.h
@@ -693,6 +693,34 @@ static inline void kasan_vrealloc(const void *start, unsigned long old_size,

 #endif /* CONFIG_KASAN_VMALLOC */

+#if defined(CONFIG_KASAN_VMALLOC) && defined(CONFIG_KASAN_GENERIC) && \
+		!defined(CONFIG_UML)
+
+/* One page of shadow covers that much of vmalloc space. */
+#define KASAN_VMALLOC_ZERO_ALIGN	(PAGE_SIZE << KASAN_SHADOW_SCALE_SHIFT)
+
+int __kasan_populate_vmalloc_zero(unsigned long addr, unsigned long size,
+				  gfp_t gfp_mask);
+static inline int kasan_populate_vmalloc_zero(unsigned long addr,
+					      unsigned long size, gfp_t gfp_mask)
+{
+	if (kasan_enabled())
+		return __kasan_populate_vmalloc_zero(addr, size, gfp_mask);
+	return 0;
+}
+
+#else /* CONFIG_KASAN_VMALLOC && CONFIG_KASAN_GENERIC && !CONFIG_UML */
+
+#define KASAN_VMALLOC_ZERO_ALIGN	0UL
+
+static inline int kasan_populate_vmalloc_zero(unsigned long addr,
+					      unsigned long size, gfp_t gfp_mask)
+{
+	return 0;
+}
+
+#endif /* CONFIG_KASAN_VMALLOC && CONFIG_KASAN_GENERIC && !CONFIG_UML */
+
 #if (defined(CONFIG_KASAN_GENERIC) || defined(CONFIG_KASAN_SW_TAGS)) && \
 		!defined(CONFIG_KASAN_VMALLOC)

diff --git a/mm/kasan/shadow.c b/mm/kasan/shadow.c
index d286e0a..05313eb 100644
--- a/mm/kasan/shadow.c
+++ b/mm/kasan/shadow.c
@@ -465,6 +465,64 @@ int __kasan_populate_vmalloc(unsigned long addr, unsigned long size, gfp_t gfp_m
 	return 0;
 }

+#define KASAN_ZERO_PFN	PFN_DOWN(__pa_symbol(kasan_early_shadow_page))
+
+#if defined(CONFIG_KASAN_GENERIC) && !defined(CONFIG_UML)
+static int kasan_populate_vmalloc_zero_pte(pte_t *ptep, unsigned long addr,
+					   void *unused)
+{
+	lazy_mmu_mode_pause();
+
+	/*
+	 * No neighbour shares this page of shadow, hence no lock. An earlier
+	 * area that ended in the middle of it left it mapped and poisoned.
+	 */
+	if (pte_none(ptep_get(ptep)))
+		set_pte_at(&init_mm, addr, ptep,
+			   pte_wrprotect(pfn_pte(KASAN_ZERO_PFN, PAGE_KERNEL)));
+	else
+		__memset((void *)addr, 0, PAGE_SIZE);
+
+	lazy_mmu_mode_resume();
+
+	return 0;
+}
+
+/*
+ * Map kasan_early_shadow_page as the shadow of [addr, addr + size): all of it
+ * is accessible and nothing can poison it. Both addr and size are multiples of
+ * KASAN_VMALLOC_ZERO_ALIGN. kasan_release_vmalloc() undoes it.
+ */
+int __kasan_populate_vmalloc_zero(unsigned long addr, unsigned long size,
+				  gfp_t gfp_mask)
+{
+	unsigned long shadow_start, shadow_size;
+	unsigned int flags;
+	int ret;
+
+	if (!is_vmalloc_or_module_addr((void *)addr))
+		return 0;
+
+	shadow_start = (unsigned long)kasan_mem_to_shadow((void *)addr);
+	shadow_size = size >> KASAN_SHADOW_SCALE_SHIFT;
+
+	flags = memalloc_apply_gfp_scope(gfp_mask);
+	ret = apply_to_page_range(&init_mm, shadow_start, shadow_size,
+				  kasan_populate_vmalloc_zero_pte, NULL);
+	memalloc_restore_scope(flags);
+
+	/* The next area at this address writes to the shadow that it finds. */
+	if (ret)
+		__kasan_release_vmalloc(addr, addr + size, addr, addr + size,
+					KASAN_VMALLOC_PAGE_RANGE |
+					KASAN_VMALLOC_TLB_FLUSH);
+	else
+		flush_cache_vmap(shadow_start, shadow_start + shadow_size);
+
+	return ret;
+}
+#endif
+
 static int kasan_depopulate_vmalloc_pte(pte_t *ptep, unsigned long addr,
 					void *unused)
 {
@@ -480,7 +538,7 @@ static int kasan_depopulate_vmalloc_pte(pte_t *ptep, unsigned long addr,
 		pte_clear(&init_mm, addr, ptep);
 	spin_unlock(&init_mm.page_table_lock);

-	if (likely(!none))
+	if (likely(!none) && pte_pfn(pte) != KASAN_ZERO_PFN)
 		__free_page(pfn_to_page(pte_pfn(pte)));

 	lazy_mmu_mode_resume();
diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index a4c22c5..86eb4e8 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -2044,6 +2044,15 @@ static inline void setup_vmalloc_vm(struct vm_struct *vm,
 	va->vm = vm;
 }

+/*
+ * Nothing poisons a part of a VM_SPARSE area. Its KASAN shadow is all zeroes
+ * from get_vm_area() to free_vm_area(), and kasan_early_shadow_page backs it.
+ */
+static bool vm_zero_shadow(const struct vm_struct *vm)
+{
+	return KASAN_VMALLOC_ZERO_ALIGN && vm && (vm->flags & VM_SPARSE);
+}
+
 /*
  * Allocate a region of KVA of the specified size and alignment, within the
  * vstart and vend. If vm is passed in, the two will also be bound.
@@ -2148,7 +2157,10 @@ retry:
 	BUG_ON(va->va_start < vstart);
 	BUG_ON(va->va_end > vend);

-	ret = kasan_populate_vmalloc(addr, size, gfp_mask);
+	if (vm_zero_shadow(vm))
+		ret = kasan_populate_vmalloc_zero(addr, size, gfp_mask);
+	else
+		ret = kasan_populate_vmalloc(addr, size, gfp_mask);
 	if (ret) {
 		free_vmap_area(va);
 		return ERR_PTR(ret);
@@ -3278,6 +3290,12 @@ struct vm_struct *__get_vm_area_node(unsigned long size,
 	area->caller = caller;
 	area->requested_size = requested_size;

+	/* Like MODULE_ALIGN: don't share a page of shadow with a neighbour. */
+	if (vm_zero_shadow(area)) {
+		align = max(align, KASAN_VMALLOC_ZERO_ALIGN);
+		size = ALIGN(size, KASAN_VMALLOC_ZERO_ALIGN);
+	}
+
 	va = alloc_vmap_area(size, align, start, end, node, gfp_mask, 0, area);
 	if (IS_ERR(va)) {
 		kfree(area);
@@ -3292,7 +3310,7 @@ struct vm_struct *__get_vm_area_node(unsigned long size,
 	 * With hardware tag-based KASAN, marking is skipped for
 	 * non-VM_ALLOC mappings, see __kasan_unpoison_vmalloc().
 	 */
-	if (!(flags & VM_ALLOC))
+	if (!(flags & VM_ALLOC) && !vm_zero_shadow(area))
 		area->addr = kasan_unpoison_vmalloc(area->addr, requested_size,
 						    KASAN_VMALLOC_PROT_NORMAL);

@@ -3384,7 +3402,8 @@ struct vm_struct *remove_vm_area(const void *addr)
 	debug_check_no_locks_freed(vm->addr, get_vm_area_size(vm));
 	debug_check_no_obj_freed(vm->addr, get_vm_area_size(vm));
 	kasan_free_module_shadow(vm);
-	kasan_poison_vmalloc(vm->addr, get_vm_area_size(vm));
+	if (!vm_zero_shadow(vm))
+		kasan_poison_vmalloc(vm->addr, get_vm_area_size(vm));

 	free_unmap_vmap_area(va);
 	return vm;

pw-bot: cr

