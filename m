Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE2EA606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 04:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=od6xSR6y
Received: by kanga.kvack.org (Postfix)
	id 0E3F36B05CB; Mon, 30 Nov 2026 23:57:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 06D646B05CC; Mon, 30 Nov 2026 23:57:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EC63C6B05CD; Mon, 30 Nov 2026 23:57:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CD0636B05CB
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 23:57:34 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 730591A0C32
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:57:34 +0000 (UTC)
X-FDA: 85494206028.25.0A61791
Received: from mta1.migadu.com (out-7.mta1.migadu.com [95.215.58.7])
	by imf31.hostedemail.com (Postfix) with ESMTP id 4619020004
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:57:32 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=od6xSR6y;
	spf=pass (imf31.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.7 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796101052;
	b=wtoHRR8jPjZ7ZL/o+D4iNutH8w4KWFxxCCgqGPsfpXn+WrJUBsi1JfcSMDNhGx2Yvs1GuW
	oUqr+HUKjGLpHAJQFpJIk5zxW9X8MyMtzXiyk2wG3RtniIHAJ2P7q/3aC/t/67N2kxb0wY
	SeGtLmxOls+91dSlr6A9GxYqSOTdG8Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796101052;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TZOQ/s0BHev+9gfRucuskarMUadPcuBY53NvIhEuvsY=;
	b=DYPDG+6F40i3vFu95y0bj8bi53U5l82R6d0YiilRhfnpkNVMvPG6QyFpFzXFjcA0oSfKgp
	sx2two8icMfvo6KdSIyZGJiEnc3HVbVp8cqB8SJ/ZEIeW5rBauHvfGkkMp8DXecAwmZTLJ
	ARj6Rzd/31oypUuPVoZ+TL9KWHa7D+U=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=od6xSR6y;
	spf=pass (imf31.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.7 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=wTEOareQrSFUA163HN9fUf/RoPMyc+0lPh5+p7Ha3TM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796101050; v=1; x=1796705850;
 b=od6xSR6y04IE1XMhN7G70wVvb8U6p0kq8URFa6g6WIQVh6SFkQabvQE92d1TjgkmrX7FtqxM
 GRCwOQn7OEkGht2uAY+Cl4GLPWV3Xxz3+A+Zf9WTbd36R/HkEECeWu+nqOLAUKFtn6uuKphFgGQ
 RzW+hkbG/HPs60bQ1TUF/F3U=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 2dfbc8d610c46709;
	Tue, 01 Dec 2026 04:57:30 +0000
X-Mizu-Trace-ID: 2dfbc8d610c46709
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: songmuchun@bytedance.com
Cc: osalvador@suse.de,
	rppt@kernel.org,
	david@kernel.org,
	akpm@linux-foundation.org,
	muchun.song@linux.dev,
	lance.yang@linux.dev,
	qi.zheng@linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH 5/6] mm/hugetlb_vmemmap: drop obsolete restore refcount warning
Date: Tue,  1 Dec 2026 12:57:25 +0800
Message-ID: <20261201045725.32602-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261124110530.3004071-6-songmuchun@bytedance.com>
References: <20261124110530.3004071-6-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 4619020004
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: cbennxf3ienpuyamrrdpxc1mmoiprp3x
X-HE-Tag: 1796101052-584196
X-HE-Meta: U2FsdGVkX18n7HQkrnbHUP4UCoAORr0x1bLrU3kVuBVz3Al+uuxQx5m1ATJ4Iz7gXZBvaY2OyNcoUHWJ9RtNdeeoCxcKDRhJHQGd6OKa57ANaN8y1YQIwpaiz3KDuYY9/iqiPXaKKw9VXcZY5YN3HitqNu4ubDsX6vxI44VrlSHQIhNG3f4l5qLL0QuvCp8KFlKI+k1Nq9rztDp3OqjSHiT6NWtxwj/OlkgZvfG97L56SCCNSjd8YQmU0fP6ZoreJ4VvFUDoR4CTt6g1+fHPYekzOkBWU8U3FAnGm3heTlmUTuMlQKXHCmcdavw0vpMffddYGX9J/4AzaAwtZ0rw2nqDWxRd6r34Be7UXTrJrZ31Eg9wBtJ6dsYdoMgN5BT3+GxU+/tgyEAwzOk+EktP3Me5XjT4AJiO3ZtZRgE46ivWoiPfppkbbsgAQhoUrUyzpZyxUu1qp9MmfzzaGQ2guoY2B6Ad6yuE2/a6U7GwAy/IzE9CCF1xqugQI2fTcXnep6tVOF1C8q+p19FupZZp3qW/DWTen5yVj0ih6EIyubnR3Ejc/cGncXZX34RqjNhP56VbXdQK53L4DiDlN1sKPi1Xb6kHKh5Cexlr6zTWEswWBi0xjRLCLgXsNSBvQi3tPu0RqRdp97FN8gh4QAXJEC4X00X2RHq22Ex5LT5jIz3sQfX0mo6CYmXaxtvMpiLfrQbzF37YOv9ud+m7P8IeNXlFylOjVhj2GgHsxGD4h+1Mt8XwJf3YIOPpfdeNTS/5wx/eYGNmlPJGg67xi12yrywb1aN9+QzGlAb54cx8A48tZnyJSgYEZPzVow2i7uOUdn5vjyp9yRxK7dLG/m6iKGlcHsdFppKYE3zKyewSmfRJPRJw5HYrOwdvZK2H0OGV985+c/yBLOj9YOqEJEuqQqN66fwWaLphKYCujgixXtJ5Ccq0UhR9bpEhizJ3l1XYNuEUk1bHxhuhddcKh8t
 SbT239Nc
 W6Ylu5RFZ2ue1ZX6Emh6tM+vGh/YXMloAFlDsDtlkX3NUVrqbEEKSPKSLRlEbTkuqUrRvGNK5v11gOhZvsVdvyAux2yE1pgbli1N582kO511NSFE+aFMFcUF8kABQwa+rXaToDbI8Vdq1h7Pah9m5ZrocyUhOML5Krqk/L1JNeadWLwbPQzYb3MX2uctVc7qyhk2KnVbLoqcOuR9Aq1bkOJQpTnWu9nrUjGtWuVanfxS4H2j3w3tpZSlhSs/fVlbpq72dK0CLVE+F6PetujYrRBEGF77aBbl7+nFpEz5FGSoam8JN3N3syOyAm+YkG/WA3RvHYpLvI7QlHF2O+lCeaAR230pME0u8CA3Hf8Vo7ZJH6znfnegKktT34Gdhr5Gldl7WhSDIOHdhrWgf/NTE51WcYyoKDeq7KMu4iUJnQu1dhLW4rF5IS3Ym+SXNHOycauObe/oKXlr7Cl+PeD7I5j8rchI9MQuSGbHzF9Km/Jb61Dual922jKtuEmYshifGnvoQtpfehsudZ/c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, Nov 24, 2026 at 07:05:29PM +0800, Muchun Song wrote:
>Commit bd225530a4c7 ("mm/hugetlb_vmemmap: fix race with speculative
>PFN walkers") added this warning alongside RCU protection that
>serialized page_ref_add_unless() against HVO remapping. The zero head
>refcount was part of that protocol while the vmemmap was folded or
>unfolded.
>
>That RCU protection was later removed by commit 32c440d67e6c ("mm:
>drop fake head checks") and commit 01b1d0ffb6f7 ("hugetlb: remove
>VMEMMAP_SYNCHRONIZE_RCU"). Commit 0120a603afad
>("mm/hugetlb_vmemmap: map the shared tail page writable") now handles
>the original race by allowing a late cmpxchg to fail safely against
>the zero refcount on the shared tail page.
>
>The head folio refcount no longer participates in this protection.
>Drop the stale warning from the restore path.
>
>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>---
> mm/hugetlb_vmemmap.c | 1 -
> 1 file changed, 1 deletion(-)
>
>diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
>index 7ede6b6fb4eb..d52e9d16d102 100644
>--- a/mm/hugetlb_vmemmap.c
>+++ b/mm/hugetlb_vmemmap.c
>@@ -408,7 +408,6 @@ static int __hugetlb_vmemmap_restore_folio(struct folio *folio, unsigned long fl
> 	int ret;
> 
> 	VM_WARN_ON_ONCE_FOLIO(!folio_test_hugetlb(folio), folio);
>-	VM_WARN_ON_ONCE_FOLIO(folio_ref_count(folio), folio);

Might be worth noting why the matching warning in vmemmap_optimize_folio()
stays.

vmemmap_restore_folio() skips the first vmemmap page (containing the
headstruct page), while vmemmap_optimize_folio() still copies and remaps
it :D

Reviewed-by: Lance Yang <lance.yang@linux.dev>

