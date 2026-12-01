Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2D008606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=TY4i/6uq
Received: by kanga.kvack.org (Postfix)
	id D9B8B6B05BE; Tue,  1 Dec 2026 04:59:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D4CE26B05BF; Tue,  1 Dec 2026 04:59:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C62226B05C0; Tue,  1 Dec 2026 04:59:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 92E626B05BE
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:59:08 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2D575C0E0E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:59:08 +0000 (UTC)
X-FDA: 85494965976.01.111F3A8
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	by imf10.hostedemail.com (Postfix) with ESMTP id 44191C0007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:59:06 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="TY4i/6uq";
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf10.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.180 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796119146;
	b=O42tOYAkdyqnNgHX2uX/jxk59YyqseHh1K2FpPPKMVBElcZDvUTuFAt7MYOAQySasS4s51
	GxbcQGnOXiEo5unjH9C389dk/Zw/0s8qFF+Mh7QJAbK9ujmS2+wqIpq6Q8DHUZJNHZUHjI
	7VI+tPMoRyNoEMnBP0e6kN+czlObKYg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796119146;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Oqz6irlJsEppQCZSnyE5UXI+K8X0eCEJlgDYr/Cwuyo=;
	b=HBoGarmZzrbbaQWnfI2ZdjQ85Hy+A5UpqyoiRg/E95V+sgSgYi/ECk4HO/wwDwkker4oU5
	/oKnCX0FNWrXQioajmdvsZieF1LQOYdHAIRDQaoo53/gzaAFJUwfCJBV2zBS3QvXBCQUvy
	DobE3E79RV3b4yQKi/c00AAeTqhOKTo=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="TY4i/6uq";
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf10.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.180 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f066274caeso57736375ad.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 01:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796119145; x=1796723945; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oqz6irlJsEppQCZSnyE5UXI+K8X0eCEJlgDYr/Cwuyo=;
        b=TY4i/6uqYwSHGulCZJNphQiA6EzUMPr1idWZ7rdwwDZqQyuEtpjWLstGpN2/e7yeC8
         8vayK7MDxQWm0PYQi9jqdvkct/mjPYOWhPvecYU7qlO6Oy2xA7S081YmmrqrJ4EJZPEn
         i2uFs87Nk+kUjlvASBAaLbAwN6Q6RLQsT/hxYXfw4n5ozjLbUnRQtNnxxEpHLhxf+myy
         JkTs+jxyZB5iUU2eYSK+TnIYF0ktoylvMK7MBUGIkVSNuIvnIqF4jMJ0gGmbbWNlnYjD
         uxZ1uvbTht7KV7c4UPfmr4QaNTXE2/YpB50b6Aei5wYML58+ohlvH3klYblJQrCsn6aw
         ef/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119145; x=1796723945;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oqz6irlJsEppQCZSnyE5UXI+K8X0eCEJlgDYr/Cwuyo=;
        b=gG+433srblFcMPE9qDiiIHcuaq4SLColnlws6tW/2tOmfaWHLXrwYmW/nOJ6USI4c+
         tZE2GUrLtm+oX3zgZNZqC8L8T93WhOhhOdotzGrvcw4LoCZf5l4zL/v0aOOP2Gz/xInD
         y85ibQ/YWLtXLrXGUSCQmfQaEJkvdsb1egHYghXHMRaljyX4GeTxBj5jqUIt7sEFaeAj
         xxRF5NE+K0DpS6IYMroH8KnmfpReYgPAwmipyeW/5S7S2KJ1RmlB4Ll4PkzxrKbRKerR
         srOXE8AKsfhVcUCQZoHSI1F4HfZZbwy8Cc3ELVRYGX2dwXWzQ1GymWYZIHDlraaoyCwz
         4wSw==
X-Forwarded-Encrypted: i=1; AL+hErHrLkW9GgEP2/6qKXM8g0cFiQUS1Y6PQv9NiS4DYW6MkEcf3iddXybc62GCUVknJIvtliCwhY2v/w==@kvack.org
X-Gm-Message-State: APuU4Z/GF6mF6tQDxo8+oyrsAYey89voiHVCEvCZGabwvSpX13zyjrwQ
	cz85ih2BIuhiNHg/aeg/ifRoL2e7n5+8xiVptO+c53ldx29d/cKU4fgSz5QLAKpqE5U=
X-Gm-Gg: AZFdTZfrYa4cQ5AITIwBtPkFthMLhvcSYt4E/LkqF0FHGWvWEeientrFap9dlb6SPbR
	djVZaGnAN7/hQZgGkn9YUsylnDxHl4Ymr9OH1nDbqd6pmHZPuKIu84WbuDz3A8wdAY7qLfOlHEi
	DvclczrDoPcjxJyew0o1jg05cAUwM+IPe/cPhn2w9c6tPTcMYAc/G/dx4GzvXAbMOZnqvPrR2nN
	FRrjxn1kpk6OHyvFJoH+US2UGOfBVjKs9pOyRLDFz1Kir1/YEyRIbNj0aaBW1z+btSA+zt1eTSp
	dY8lg3eR76goYLH7D6ufv/tvP+buOPNV5xImyzmIxB9M79hnARLxHBVPGh/OmTCeTxbA/EMmr2e
	6F2aE1602gOEOnZ/FG0efzJHIxzDnIX8R5NCWNeF+8+6viPOS/dQGslBXZ3lWmeiKqf1QZw9AU9
	h6gADdYvMTRbmISFjW0HHMP8hR73AfCPAAm04PjWWy12mgFv4ryu2Ms7Fa1RE4BT+6o5VHJgJ0r
	QyJX0ApN/3bNGAiVuE/ZXbGCDm2fHcxlIYsZBWFpQhb96BUSGHCPl7S838JNT3e+nu3F13LnLXk
	tVKfOPd5+jmQSUCvJvMKudWQ0c15M2p/mFO7biGxf5xUCTy/rw==
X-Received: by 2002:a17:902:d506:b0:2f0:41c7:9a2a with SMTP id d9443c01a7336-2f041c7b181mr366856395ad.33.1796119144941;
        Tue, 01 Dec 2026 01:59:04 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.97])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120016sm181481135ad.58.2026.12.01.01.59.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:59:04 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Oscar Salvador <osalvador@suse.de>,
	Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v2 5/6] mm/hugetlb_vmemmap: drop obsolete restore refcount warning
Date: Tue,  1 Dec 2026 17:58:39 +0800
Message-ID: <20261201095840.3034368-6-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201095840.3034368-1-songmuchun@bytedance.com>
References: <20261201095840.3034368-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 44191C0007
X-Stat-Signature: e7toc1dzu91zmeq1th3aombogtoxzun5
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796119146-276969
X-HE-Meta: U2FsdGVkX1+sGjnF+UbULFfPPoxggIqCctt9CajTpkHyE4e80pnCM/s8Ow0vEoM6dSji43OKDFRdtoM0fcrlu98j2YziWRHOYeFfJSt0XcUuRDmqpToDPoGjKQhFqqK94FeNVxQm4/BH1Hfvn7vgIyo6Lr+W9EucpQfODJXpcY7kOGBpDGZcFGNXRvY3GbTu8o5mb2GvAdrdw7IoFuG9iwuoqYg7QDK2jaWdr/q25Yqfj/rHwfuC0wCrEKNY+9wWvVH2OPWOKbjR5cNYk2VZZlr9TlXKSIilAnACNipEdOlkPLtnhDDQtBi7IZLIkJ4sEx84PNs6s8Zez28HKnLXb06xIx+fjgoZDmW8lGZcj56qaNnUpAY9AnbYyQtaB4c5fkKHYwbV0Y0Kz3BjaUwHO7UjXUWcGApUmTeXCQ5mLVqUiJ13lz7UghwvlG1bF1e34Kz84VV423BlJgaXgQ8IEljo96m42hrHqrxqKDEEz4JMoKSJM3xl3onZYewTV8eSbW0qZAGbXPN3mylaHqVzyPRHPidacXSRQ8/LwqPu/Ttg7NvDjioSlEsPFAtQUvHJJGjOGv3PbSkjGsK2ATnqVECiAoZ5+4FkMZKBbnaEqr4pjjsf97m7OZmTOlQhHqJgnIuRMxEBPqmiJjqeYIwHcdEjU5t42oxWeteygOL6kDBvht97LpEbrIzgQpg1ZFBsSguRrQKokh036eAgZGLLEj71muudZppI3L3/79JE3/4YcnyXBRL5XpGrsC+kvGaWE2dPQe2neYBykdzOeo1DcqvUP+oL5uM2IPcAnflvVVzAaymdyZRjFsURzZUOwjpUHHCk5aNiaqrI5t+93TKSo6rh0qeoGAJSuNV1k9eCNGj7D0SS1kXCKDC80rubrRqVaOUJLdS3MDHT9QuNf5rZc3w4kyws5l39v8MF7F1GHu63fKGtunVa+M5pp42ZCfe/flo1azzpNBMzkmbF0E9
 c+Pllp+9
 6KucUZ1sVin+rYQRmDKKQXFg0noh7fvhWDRM9zAje92PUc4LBgCzEbAGlQEdB2FJIq9RxnNTe8i2xl+6cdRHXQAZBHMeIY3XcmlqxAacZkXuT6YCan5Y242IgLxZmHYGUChmt7j1n3RoqhXyl0U2mlw7krKB/6qQEOhrPd23QB4tzv+Zrqd93eIUg9iMRwsKyh3v05oulgyqysTaNpSeKeYohBcMz+EJhp20aosW5p0rJtwJOxs/1uPQ3mWEfRcYSaGY3zwzMZTX+rtVLJkdz2Q8HLaa4NQldZMcChtI9zVfzR/bVlC91a/izjRnrUmmhJFXUa+HEOVYQHo72oRSSNn7SmBJlGF+ywXouJ7JqjZcjqqhvuALuTspZsJnqJQ0tXA+f36SrX9qJEi1CtreikHHdAbxkRA+EdhhwUlMRw4TYDgXoeoQT36zBfrrFGsbR0q5jGd2Ty7wUKitGuOlyFuHtt8Oxzs2cuIzEWM/muNQhsGtdiBiCl93w8vs/rs49lDqBK/l7LDdviEpU4GulU39AcexAuQk9kvLRiFA8ahh96JQ6TjFF+xhIzaObrJfezZupJehSeJpqPx8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit bd225530a4c7 ("mm/hugetlb_vmemmap: fix race with speculative
PFN walkers") added this warning alongside RCU protection that
serialized page_ref_add_unless() against HVO remapping. The zero head
refcount was part of that protocol while the vmemmap was folded or
unfolded.

That RCU protection was later removed by commit 32c440d67e6c ("mm:
drop fake head checks") and commit 01b1d0ffb6f7 ("hugetlb: remove
VMEMMAP_SYNCHRONIZE_RCU"). Commit 0120a603afad
("mm/hugetlb_vmemmap: map the shared tail page writable") now handles
the original race by allowing a late cmpxchg to fail safely against
the zero refcount on the shared tail page.

The head folio refcount no longer participates in this protection.
Drop the stale warning from the restore path.

The matching warning in the optimize path remains necessary because
that path copies the head struct page. A zero refcount prevents
concurrent users from acquiring a reference and writing to it during
the copy. Document this requirement at the warning.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
---
v2:
- Document why the optimize path still requires a zero refcount in code
  and the commit message (suggested by Lance Yang)
- Collect Reviewed-by from Lance Yang
---
 mm/hugetlb_vmemmap.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 7ede6b6fb4eb..336b1405cd6a 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -348,6 +348,11 @@ static int vmemmap_optimize_folio(const struct folio *folio,
 
 	rwsem_assert_held(&vmemmap_remap_rwsem);
 
+	/*
+	 * The refcount must remain zero to prevent concurrent users from
+	 * acquiring a reference and writing to the head struct page while it
+	 * is copied during remapping.
+	 */
 	VM_WARN_ON_ONCE_FOLIO(folio_ref_count(folio), folio);
 
 	if (!vmemmap_optimizable_order(folio_order(folio)))
@@ -408,7 +413,6 @@ static int __hugetlb_vmemmap_restore_folio(struct folio *folio, unsigned long fl
 	int ret;
 
 	VM_WARN_ON_ONCE_FOLIO(!folio_test_hugetlb(folio), folio);
-	VM_WARN_ON_ONCE_FOLIO(folio_ref_count(folio), folio);
 
 	if (!folio_test_hugetlb_vmemmap_optimized(folio))
 		return 0;
-- 
2.54.0


