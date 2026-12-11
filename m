Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 537E5606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=CqZ5zYPx
Received: by kanga.kvack.org (Postfix)
	id 469B36B0629; Fri, 11 Dec 2026 11:42:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 41A786B062B; Fri, 11 Dec 2026 11:42:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 30A066B062C; Fri, 11 Dec 2026 11:42:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 059106B0629
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:42:12 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 32F27C0A92
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:42:12 +0000 (UTC)
X-FDA: 85532269704.08.0F45037
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	by imf07.hostedemail.com (Postfix) with ESMTP id F133340014
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:42:09 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=desiato.20200630 header.b=CqZ5zYPx;
	spf=pass (imf07.hostedemail.com: domain of peterz@infradead.org designates 90.155.92.199 as permitted sender) smtp.mailfrom=peterz@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797007330;
	b=kbNj79qNSWIWoiS0fha9PI7mQdjxNDAQ1hedoKBT2Dk/UZZGQco9qgU2wBrqSkgOEjbIuT
	V6kjWnVU5/duC/KnxPgIiSZr4pGL8hd8ha1tWHLqOjHvZ9K0QzAfWlLgr4P5HaAglTKP6S
	XwgmmJ3YNXSAyAFV/uIKfCso0WeBOok=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797007330;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kI+PPrfxC4iC2ghQ4FNGBEx3Cj8IY2o8qh2hp61xjBM=;
	b=ICIWdKn3Raek4EJFSJEceKdrvE3SiopInFXmpzfOGP+wElHKpmOKe1i210PVEWwHEeXR2O
	w5OVqsO0u3P4jzqMaNySexTBewmrQuNMcEqgT1beGunkudfzQlNKq4+FgrdY/xCkVnfpuw
	RlGCkM15AvrDJCGTgwNru43/IREVe5c=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=desiato.20200630 header.b=CqZ5zYPx;
	spf=pass (imf07.hostedemail.com: domain of peterz@infradead.org designates 90.155.92.199 as permitted sender) smtp.mailfrom=peterz@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=kI+PPrfxC4iC2ghQ4FNGBEx3Cj8IY2o8qh2hp61xjBM=; b=CqZ5zYPxUrv1li22+GUUsmHxFj
	t5xPb3cxQAD7PLo28a11XNHXcweAP6OFAGZ0i1rNQyA5HP77jDHWBnsUFHScytFbKkhoEtbbH/xQH
	jaMWmJwSzGMKNb+HOzxJSFwVw6kZTY3FvbPuup0kcOWJYrbR/hB03V7X0LkmFC7kiJbNo5y7xFe4Y
	u4o6KCVcgrX2T7ydOKObf7ZNdvmkSxcIB/5lBXir0aVV5/8QLdXg2k3ZBlTT0paO2AU1rQ0zuSMnS
	O7KorTtlxoZTrd9J8tXqHrssNVLD/wfqj8KaKSkD+l7P5SbwFwMlGUkzSsdQz+bioNSR9r9VAf/iP
	9OoUCUew==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3h8-00000002qr6-1bd1;
	Fri, 11 Dec 2026 16:42:06 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 231DC300756; Fri, 11 Dec 2026 17:42:05 +0100 (CET)
Date: Fri, 11 Dec 2026 17:42:05 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	intel-gfx@lists.freedesktop.org, Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	xen-devel@lists.xenproject.org, Christoph Hellwig <hch@lst.de>,
	kernel-team@meta.com
Subject: Re: [PATCH] mm/memory: don't let apply_to_page_range() get any more
 users
Message-ID: <20261211164205.GH2668804@noisy.programming.kicks-ass.net>
References: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
X-Stat-Signature: smas3ohnhwqrfrg7zfn9zdaaqse9pyma
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: F133340014
X-Rspamd-Server: rspam01
X-HE-Tag: 1797007329-42567
X-HE-Meta: U2FsdGVkX19LasYJRAHq7Gv1zrrUcseUdN+2HMH60ZOQDQ2+FeXC1bFn5ngi/8CwP+OaYFqIzcxqrjiFUzQ6oYDaNGbYIY1waiC1MXwNst0e8t02pgNztyGnWgmxnSA5mStqW1qF3JdJXuXAMFIIVkOxaehXOvcGbdpRRepa6a14FoPYUi3PCEjwWp1e/4u+8JPv6aEpRm80zLDcYqr7F/K4qOJ5Ia3WldtVOs7j3+TszDpbY9+JjAAw3lhLY5xKrAWmft8O5MtWPwuGJgeGXxWIRlXj2EVSc/3U7rlHbAg9jGk+MLrEhf0/rMnIYQewV8unm9nKoeEx6BP9FxJ6yjm/JUzIsDIQSmZ0/TSydnRfDDG4/xLca0shbqf6H1mncQA1rYGC4+5kBweRlxfExraySYd1x7BwEMtOc+OEhn8FsazW4qmMjV0GlKWWFVYEWO6HzVLsxggUDBtJ+m0oislMzK7wReQ6z/BczcvTa4TZwXoldN/EyAnFj+BaRxmhUvEUcj2aWT9sFk0o27dodrl60rponeeErzIpAJYwos2OKeOHpmCndfjcfCKf9sChUfe5vGZpSqQ5Syz0b33sIW/6dPLTQzI52nCurGyBKcdQnGUsxiUjpeRi6kdvf2MJX0mq34IDmwoBJ1b1TwtLnVLTvOzwAPiQy9bFRLAsmXdXvwo55+HfLa3nOPIXn4Wx5KTGd0LalvRH9Hdhcss+D+5XoHdykRFySbmXLIJotaiM6CU//aUiMF0YG4+ItHHJvSaDgk/sWD5FIGjBjV1RKOVm05OujwrFc2g9qCyEzHGsQpwmq9sNbM2GogSWq6PUFqKv7bXBC6L82GvP5wfv104i/QWaXxQMmJUZf7o7vD4ipdVnP9g243tXQ0PZ/1H414V1Y7Z57zyHQk8lsYQ+bC+jyQQ7vrCFySdagFqv5Oih4pQYT3/bROap5UgL+36RChZYM8OIfMS3yMh8mE9
 fMrwlgOw
 5PLV6uN9hJDH7Qo9iPy+yD3Nnho7AzdTpqztbHSYENxL90u4t/muAvrD4gKL4xOzfCWkbPxdnU3pBfQcWgIA+0WCFpdL2jH+hL0PO+bKNmvP7hLJ5FhmW8gvFE2zEUSS5u+WjrIwAtBSHCTcs17TeTU68MMqZEX3NNVYdo81g3m32z8KXcIWtPSGsCfuuVqLqjC7Jrn6rKXIoyVnVq7w33Vd0oMkCzzT1xzKwjSCQdDbG8u5KLhEr04IuKHzj1qlwULEKc9CmCDmqsLd2QAx6+XSr+hcVBKKPdbgdD1PzcUCiC49pn9CNhTAQjAWssSuYKEq+fS8V1bDonO0VSBUeEn+LjvD/9Qg2PkU93++bC8TsOMNx4bDV/b+vzBUD0ieSmbjZo2tLRZcSyCujnW7oP4nDofgjopprN9HV8XdL2w/+ON7VvaapK3OiVIVd1jDOt3NdoJc5/R+XH2mqOi4/DoqdU11Y3BIokqlbVbl9aehtfdqOgZwVmcB5qUFVdu2pmWzqyXbbqDPNNf1fm90QWNJVq2cgwPpbWZuLN3ELXbJXhY0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 11:38:10PM -0500, Chris Down wrote:
> apply_to_page_range() lets a driver write user PTEs directly without any
> of the checks which vmf_insert_pfn() and friends do. Drivers should
> absolutely not be (ab)using it.
> 
> Unexporting it needs longer term discussion about what to do with i915,
> gntdev, and privcmd, but for now let's make sure the tumour cannot grow
> any further in the interim.

I once did this:

  https://patch.msgid.link/20210412080012.357146277%40infradead.org

it is also cleary something I had completely forgotten about until just
now.

> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  mm/memory.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/memory.c b/mm/memory.c
> index 7a0ed3a9ed2d..9abcc4e3a06a 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -3740,7 +3740,7 @@ int apply_to_page_range(struct mm_struct *mm, unsigned long addr,
>  {
>  	return __apply_to_page_range(mm, addr, size, fn, data, true);
>  }
> -EXPORT_SYMBOL_GPL(apply_to_page_range);
> +EXPORT_SYMBOL_FOR_MODULES(apply_to_page_range, "i915,xen-gntdev,xen-privcmd");

Acked-by: Peter Zijlstra (Intel) <peterz@infradead.org>

