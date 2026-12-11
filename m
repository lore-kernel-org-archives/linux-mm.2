Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A2B27606A684
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GqaN06Nk
Received: by kanga.kvack.org (Postfix)
	id 9EC786B05EF; Fri, 11 Dec 2026 14:38:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9C4306B05F0; Fri, 11 Dec 2026 14:38:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8D9F06B05F1; Fri, 11 Dec 2026 14:38:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6CD046B05EF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:38:46 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id EF2E280B6D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:38:45 +0000 (UTC)
X-FDA: 85532714610.29.A92D6A2
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	by imf06.hostedemail.com (Postfix) with ESMTP id 27722180009
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:38:44 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=GqaN06Nk;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf06.hostedemail.com: domain of 3QlEcawUKCLUkojndbjjbgZ.Xjhgdips-hhfqVXf.jmb@flex--ptosi.bounces.google.com designates 209.85.218.69 as permitted sender) smtp.mailfrom=3QlEcawUKCLUkojndbjjbgZ.Xjhgdips-hhfqVXf.jmb@flex--ptosi.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797017924;
	b=zkbWUGoLgeqCKz0JTdtDcb5rRbYy/qaK/V7qGlvS5tfdjErzSqPH/ec+2m1GnoRHd3o4fs
	/lxqwdITaVtWW6om14yfmR+BFAuNYqrt0cDmVUkRvnhjrFlZd61jzA9CR8ovyPSmMfvanB
	cl8u0I+T0TR4RPKyv7M7D27h+GC/Ljc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797017924;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0/ZAM7+/sWreDQK5ZSs7bK/yz0g1WGxJvYavRUF2o54=;
	b=juys6reOBcSNlolNR3HB1gqGxzm8Rz8VyzNS9O6Qk2SdmMwWrcBrgcKm8+0sYY3JQh3t1q
	4z+sdT2hvIZDypcnzp+N3gn5R/GWdDqykScg5J9V6dIr4lvpVfQsmNZ89e17qpiAL432Fe
	oYhh+AZVtLhs6GzxuXp9Hf63pjxumA4=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=GqaN06Nk;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf06.hostedemail.com: domain of 3QlEcawUKCLUkojndbjjbgZ.Xjhgdips-hhfqVXf.jmb@flex--ptosi.bounces.google.com designates 209.85.218.69 as permitted sender) smtp.mailfrom=3QlEcawUKCLUkojndbjjbgZ.Xjhgdips-hhfqVXf.jmb@flex--ptosi.bounces.google.com
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c542cf1dd12so121196966b.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:38:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797017923; x=1797622723; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0/ZAM7+/sWreDQK5ZSs7bK/yz0g1WGxJvYavRUF2o54=;
        b=GqaN06NkA68/9AshBrivgUAEvrejwoMYNwrjhyv+7ynS6yS+nogiO7PIpHcwHiatvR
         HMUC938J2NN9ayPPGl2nG8K9jl9oxTaEMsEciDBHvwsOf/ipiqKyZnGGeQR8faOSSBSH
         CjPyykkAbZtFk/iZuF1lWmOCHQYqSMBs8gGWRV5ybydIMKyRq6TdaHBKuX3lhQbSiFdo
         3oPInbDIHE2qE0JbcWpZv55YJJhNY0p/t76E0ix6/7hztdRhhWaajsLQDxEO1//GDvID
         q2IeWCRRjR5c5xrHUbnb/xv3c3/LyXs+AGXW1Uy/I1DvuXFw6BpEBJE8VaZsQN0oxgV7
         NGfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017923; x=1797622723;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0/ZAM7+/sWreDQK5ZSs7bK/yz0g1WGxJvYavRUF2o54=;
        b=UAsChG1P/dsGwzvH9h3aRx0HPThDXp4XDVH03aMSmHIR1REuCKhdGRKrYE3nYoBXGz
         b/1P3ZIflQvmL5+fXEptk+oTlkd4ZFaR8j0g1UqDiMuP0orMPRKWBFnOlEkS4TsnBjWu
         dJqvAlKjvDH3z0odDKzjPCW+6z7T/WJTeEJQa3XuBLMO8T4uUUbUr1H7Nc1MM21A+1tN
         24l1empkGFnVRPzgwOku4HiRSMpbXkLJ5YLM6onvuiHbcuKVPsRowtNbvAPC7uSLEkA8
         i+YRPGoWkLjTLJa7KIXF1Js19YxAoDa77JCiQfMadXQtZcBIv9Thyt+CnWNWfiTAA4i+
         rA3g==
X-Forwarded-Encrypted: i=1; AL+hErHwyPuhBKKFdNJjbg+E3+g2UJi0ThyhEYfZvi9Vbt3HFAT/4/6I0cfM2rK7TiNCRpKfBl1jzDYiyw==@kvack.org
X-Gm-Message-State: AB4q+uFWyQfFgQtP9Mypkdn8QUhoDAGtF0AITWMNZXCnuW4GVDs75RwA
	jDnJ6FFtWFtzex2zTc80s6mUCc68P/pymk0dK7hFfzuUCuXD/hvV7h6sIWghlQurHZO8JQ4bdZP
	W5w==
X-Received: from edgd12-n2.prod.google.com ([2002:a05:6402:a50c:20b0:6ba:903e:952a])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:a6ce:10b0:6ba:5993:cec5
 with SMTP id 4fb4d7f45d1cf-6c16ce85262mr1875484a12.35.1797017922675; Fri, 11
 Dec 2026 11:38:42 -0800 (PST)
Date: Fri, 11 Dec 2026 20:38:29 +0100
In-Reply-To: <20261211-mm-dedupe-init-on-free-v1-0-5cbb12ae5325@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-mm-dedupe-init-on-free-v1-0-5cbb12ae5325@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-mm-dedupe-init-on-free-v1-2-5cbb12ae5325@google.com>
Subject: [PATCH 2/2] mm: Skip zeroing user folios under init_on_free=1
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Alexander Potapenko <glider@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Barry Song <baohua@kernel.org>, Geert Uytterhoeven <geert+renesas@glider.be>, 
	Hugh Dickins <hughd@google.com>, Kees Cook <kees@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, "Liam R. Howlett" <liam@infradead.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Matthew Wilcox <willy@infradead.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, 
	Samridh <samridh@modal.com>, Usama Arif <usama.arif@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 27722180009
X-Stat-Signature: g5ed4ennsptj8wrabwie49co7xyjb446
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797017923-494340
X-HE-Meta: U2FsdGVkX19TpPYIAZ0Rt5dqKBtEwtstSdC6kpUNDkbL7NzlXFzy67Z53jjCj6wPpLPPs56D1tuQ5gvMRtnKwuCBrbUH016V//rfbLAsAIdixAjn4igKcr8RGYVkb9qx3mCuoiD3Z/1kV1MepTgEgoDm7qAUPMn6xVo1zlbPUMBsexF2F+bTpYMugYKyKRJb4jegDUOB08VJEe80mRfgW5MR/ByYHk9UvUAViE3A7dRz6AJdqMkGlPn9+6kr0X/5fO7IN7ojG/bVD7+3gq7goJoDmu2FVjgddyyAmCCK8P6/9Q6OHSzf5GLdfxnXFUfC49r4stP4PsV1eiGGsybgQ5TVWFgJefJfUJGxkm22/JiDf1t38zaLhzUaHcMvNPtZ5vAtyLZgL/a8Bw6Hh0aFhS40vqBzWPcT00vjO80mveQs2X+ElFgFv7FQSOLZdD+/XYWtFlvwmx4H7TVlWAoG/KNBpDCtLbNMe3FG8Qb9C8KbwTEUX+dONKoJGNcojOrnmRbxsu/hmXFFRZfMdEZaIMyr1brjXXmkI8X/KaqbMVeKpNfzdeQeydMmFBlgeTogkCTA7EXVD2o7iuwt61lgyFj1kfv9xG/7f5tZucCXFcW1JlKRpMnXKkmwhVvuWn4yCeZ9jE5GBqQvd2mKF1aoJW/dJWy0AJItjOTZZo595pKaCoTx8KiY67YGxEWwELZqz50FLQmzGugSV9ppdeqyLNrjkliH6tFuWQ/SCcY+c0A1KOj5pxhIcTm0/1HowyYAeNq1oRaaAal/2rpDL8gZrWk4JHohSIlw8I4+UsA/31v0EsvSykbxoW9tktooqcWCt6AUy9PNXg3aIQYI7revefxA9ZQLAOxSxpEE8DOzlQKJK7oTvLUWfvbHJGUyF2LQzZ4ecV8ApPEOYH6Wwxv/tpxf4hAFC2j0y7ktJAMq+jUUlsAX7usxnj5uRYqew/kmRwcHee+9aGUsKOWvZCF
 /4JgZ0F7
 uAQQMAASdyFS8fad4MSlMuJZCwxJxBIuFo7lGwYN+cPSxKBvA6NPlNriUXxXdjPynWNwXr94R3X5tCwIEDjeYR0sTefpASUCXsNDTBt6eLeiGiv3LajQrFrhQcgHnwBlMwO50e8hRUlXlnmEr0pnNh+DzZpr8qOPmm/DCd6BektxQGF4K5luQzUbhNY/Z7KVMMCs0vNuTxpDGWOOWNfbYx87qMQQtnRekn5YqeAt1RzwhBuvbAmPb8Uqw6NWtCwtuGtbFd+VpgZ1oD65TCyzl3/J15VnwRCG0XoylSN/UcAVk2LmDqU3BtV5npEPKGfgHQL2lXZLM2OLqljLBaeBp5AGqjFUYKPdG8BMK1sQRe+2ZhJ+mNdxcn/VZtWkoiCnsXJCdRJwq535amDHPcNFmiZWpP03vJN3hMeFUoEfZZwSS+tsS2Vi9wxmhUEBhsxBn9AJI3cJE2wcEFtGqclSqt2EhIsr+7EZGkg+olEWkZ0jiV3kHbqi9hXYJUxsKmUVboFNyi/lT4wmHd/A35RbdbDxvUJkschw7qFbeJI/4MKrpInwnZfSQDJYJffu6IzLiFsJhZhC8LpUVkpjHo1rp7Ft+ydb9mIOkJxeh1hRzlmop0VAdUpBFyX6M4RnwJRva9XSWIFYLzQjV81rS9DWYq4Uc43W7LqlWhlDwJdh/YGpO5MGTFwNPD/S/sm/RfWqRzcgqD97XEaGpgsT6HXZ6EA8JYOlUBf+NQb5sRMO+apivmnZFz30GFCtMJiVuVlOqZHzs3+w0Snj3sUo1nF4dcDNfDx19mmpxXhR2IIQIKtsG3jklsXKtUgGaxlg5qPe3VvhSXiB1n6m64EPE5hDcN9lpznnekwPDh7Fe1ssfsk2hIGdqD8Z8v4qPVPxdpE8Bt1fJZq3JuyTLGlCChkgMf1EXYpOy93zOsEssOzJI4fNx2pSGMKjR5bBrAwD8ZJcAULli
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When init_on_free=3D1 is enabled, every page entering the buddy allocator
is expected to have been zeroed in __free_pages_prepare(), an invariant
which post_alloc_hook() already relies on when skipping zeroing (even
ignoring __GFP_ZERO) if want_init_on_free().

However, user_alloc_needs_zeroing() does not check it. As a result, its
callers unnecessarily re-zero already-zeroed user folios on fault when
init_on_free=3D1 is set. So extend it to check want_init_on_free(). This
change does not affect architectures with aliasing caches.

Note that order-0 folios were not affected by this bug on major
architectures providing their own vma_alloc_zeroed_movable_folio(), as
they feed __GFP_ZERO into post_alloc_hook() which already detected and
adapted to want_init_on_free(), as previously mentioned.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 include/linux/mm.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index f098b81f1d55..5ed148df78c5 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -5677,7 +5677,7 @@ static inline bool user_alloc_needs_zeroing(void)
 	if (cpu_dcache_is_aliasing() || cpu_icache_is_aliasing())
 		return true;
=20
-	return !want_init_on_alloc(0);
+	return !want_init_on_alloc(0) && !want_init_on_free();
 }
=20
 int arch_get_shadow_stack_status(struct task_struct *t, unsigned long __us=
er *status);

--=20
2.56.1.987.g2ec0ab4260-goog


