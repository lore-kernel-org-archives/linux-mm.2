Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66707606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZVwOWXq
Received: by kanga.kvack.org (Postfix)
	id 8B4DF6B05BA; Wed,  9 Dec 2026 09:42:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8659F6B05BB; Wed,  9 Dec 2026 09:42:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A26A6B05BC; Wed,  9 Dec 2026 09:42:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5B1526B05BA
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:42:52 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id DD6471603F0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:42:51 +0000 (UTC)
X-FDA: 85524711342.14.6413811
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 28DD540017
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:42:49 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hZVwOWXq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796827370;
	b=8ocC5IPIeNkTj/Xv8tGjgxjs42JHuqgQ9SI2OG12Anqa4iJQgH/f3tVOl9mRmJl5AA+qO4
	T03vMdzSZAJAw/pEzvaubhryU/yWgvc3iuZufbOTN9n2KHMJddx1GiEDxqGd/LMEvRbiO4
	1L6Y20yMT8qyrR0cWtvCH3yVXc9EgiU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796827370;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=En7t/oKkwryrL1MtRqSR5CYmggPnHKbW29wuIYEux1M=;
	b=b8jXgd7WfAGN38ZSkgaMlNFzWJ3O4eMGg2n9hxXzHFdn6IBDrCQsgbV5PWTaGaZDSp9axi
	zo4ffzBa1JE/zKNYWI7vqLCBSR64v8bzBpXdBPM3Oof9HnArvThCN0ZTt2wznAd5u7JINz
	Kc6JZZA/cqVNIE1Gp4ZCImFYufKOAOc=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hZVwOWXq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B026F611B9;
	Wed,  9 Dec 2026 14:42:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C5A21F0092B;
	Wed,  9 Dec 2026 14:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827369;
	bh=En7t/oKkwryrL1MtRqSR5CYmggPnHKbW29wuIYEux1M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hZVwOWXq93T0zn8AaVvrSjK0zpv/TXNLutMWq5aTo/HV35TGZ9yS6pt/FC8+O5Maq
	 2/Jg1bV1iCGN0n5UFBUYLLgUr7DXSe3buzk0RtMzt6T816dLr3Acn+uuXEuQ7HPxp8
	 5Og8+SMFyYOU8ts2IDXwHNtFMPGNxNUfDtkXZ4NsyQ0odlrKStNfyN9tBwJw/HR7Ux
	 tm/oXAHIvh7HQ1S/c8tgobHJJo0OnoQNXw7J4tlumrtseI21bxGGTMG6HZUuN9EptL
	 dyAEAV+daSe8c/JLDJ+2l3Plo03ibGLoJok8Xfjyqb1wAyXJFNlisvnhsFoaH6myvU
	 +SGVLMDIHfuSQ==
From: SJ Park <sj@kernel.org>
To: sashiko-bot@kernel.org
Cc: SJ Park <sj@kernel.org>,
	"Andrew Morton" <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH mm-hotfixes-unstable 2/2] mm/damon/paddr: return pfns covered address from damon_pa_phys_addr()
Date: Wed,  9 Dec 2026 06:42:35 -0800
Message-ID: <20261209144237.87863-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-258947@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 28DD540017
X-Stat-Signature: uhh1mha3ney98s998u74fz3edheexxm3
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796827369-814303
X-HE-Meta: U2FsdGVkX18lid9DGda/eQkH3rcqCfIWygBTsLuH2019Nvk4BAXkdB7ghgwVdrpz3Qq0VI+6ObwkKEw2ojOIjknpIVNlBCqiNKSLBZy39quSIYnt4gLC93epABOxf/EO2eRS7ExfSXiZ48oNG8fN1Wu4OgnDzZOzoAkB4tOanFuifL0z8apoBY5+BrSPpfb/JmZTUHlDaHBIhkawM1++NRLjFE5RwLHzF40no6RNAtfQ/8y/314J84SbbTuLSF0YJB7Ux2fprnumbnedleIAHYqTKVSudioFzdSusx6PT+MaX1yK+dNAsaxcH/eXOZhlbx+tvC24hh9YR2UIB/wwQlQZbzUSABZ71SrPF8vjebG2iT9/flKm0FkyeomUqwrBIF8QOqx7v+W6H8T9TznGg/mqyeWZZGo2x/9D5jYMk43yVxNK5yBanN0xu6ugP/hnpVQK/cj4KL3X1MFhujZmm10SslOCQcWds5C5YlgTPzp0G2c8P+uW06Bt4XGJHf6QCLEs6hMPnI9uuD+A3jEeDVxEb4IernywkJSQKy+826th+8r6OBea1lqS/2G5fFfjFTlBxz8eRIz8LJkV/51H1PYPW1g3nfkvqlP5xq7vI8uah9bq7q4DbO/EdlTMkZdTS5x8O3Muux6/bV58To/RW6c6KxjTZG2d3QoQiP37SNuo0mlh+rTXGV+ppo8u7ZBEKn6XfIXgSVu9lr1cJREBxh6xKgRV7cA/7ibigYe0zCdhNpXXb5aPqELFt6CM2WaSWwYyffx0rKlO32Hf+uUdWDW+SdRHOAmkiOhI1OpLUyjEvEHsUILlcqPzh1TbFcnPO2s3ou6bbvsLG06aqXo7DiF79sh89WyWhvYFwSn5A/XFVfE30tcBj5hQiIn5WFn6o/Zn11PPOV4vQGBSuylR/HSBJl32XZiQu74g637QmZbZ2Vq20/YzQE+zOgi4vYT1lrSurxLsp0uzubakLuO
 9F71erTJ
 C2o9ww9jKN3LBRR/slz1temJH3QEhp5araRHN1tG5z3donW7qojvHiCACep6UKs99vsmKQqhgcUJTTnkeOOC9f4yE7jHuky0/arxfXA9LE/CwXLjdf+kfnjvqu2mLwnatwyqfELSofLs7ark/ME46ylzDtNZmCjqytQ2oRPIqIUKtlHPvU+hCtIZiBxVLyja5UuvPtFK7G7fZGbXqPPiiXvwrO9OH+6i6tWa7f8Tdy0AXDuQz+I7y88rcD5k5ZtHMKPsbyYhKgr4PMg4KQcVxo/R/0UxsQbsCsR9szEEZ107cwthdE2h1DXxCyr0S5QKZMr08bhwjhybHFYEspgFmlxD9GFpr4JlrKs3o6VP78kjClBA6gsjS3t5Jp650+UhPhs7EbZhLD7fiiZYA/WKHjsWlOdBLGlAeodV7RLgbWJfJdRJEW8yurzT13YToVkoa46eFukgI+t0QfCUBBp3fCki+RjFyH6aMK+kglEjRdVA1Anu493v9aoMyKCU+NKywuq/xzCdz+EuX+gyBWeAkKfZgacdrJJYqnNHae9NpBiZtFuOQyFwajM14/STtQWEnANkJmXq+C1d5HBaHIsYnAlpv9w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 09 Dec 2026 14:40:23 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/damon: Cc: stable # 7.4.x tag omits affected 6.18.x through
>   7.3.x trees
> --
> 
> commit 26b67469af11897a28702fe3171898c339b4eb01
> Author: SJ Park <sj@kernel.org>
> 
> > mm/damon/paddr: return pfns covered address from damon_pa_phys_addr()
> >
> > DAMOS action handling functions for the physical address space, such as
> > damon_pa_pageout(), walks folios of the given region.  The walk start
> > and end addresses are calculated entirely in the phys_addr_t.  To
> > retrieve the folio in the loop, it converts the current walking address
> > to pfn.  To advance to the next folio, the pfn is again converted to the
> > physical address.
> >
> > In some systems, phys_addr_t and pfn may have different types.  For
> > example, in 32bit systems having Physical Address Extension, phys_addr_t
> > is 64 bits while pfns use 32bits (unsigned long).  In such systems,
> > converting a high physical address to pfn may lose some information. The
> > physical address that is converted back from the information-loss pfn
> > could be lower than the original address.
> >
> > As a result, the walk loop can continue infinitely.  The user impact is
> > bad.  From the user's perspective, DAMON stops doing the expected work.
> > The kdamond fully consumes the assigned CPU.  The kdamond does not
> > respond to any user request.  Users cannot stop the infinite loop, until
> > the system is rebooted.  The issue is not likely to happen on real
> > usages. The real users would not set such extremely high address
> > regions, and test their setup before deploying to the production.
> >
> > Fix the issue by setting an upper limit of the physical addresses.  The
> > limit is set to the highest address that pfn-based conversion can be
> > done without the information loss.
> >
> > Closes: https://sashiko.dev/#/bug/linux-05c97aa2-c84c-453e-936d-ddab87da4f5b
> > Fixes: ac733f921d4f ("mm/damon/paddr: respect folio end for DAMOS_STAT")
> > Fixes: 1613ac9edf38 ("mm/damon/paddr: respect folio end for DAMOS actions except STAT")
> > Cc: <stable@vger.kernel.org> # 7.4.x
> > Signed-off-by: SJ Park <sj@kernel.org>
> 
> [Severity: Low]
> Should the stable tag specify # 6.18.x instead of # 7.4.x?
> 
> The cited fixes ac733f921d4f ("mm/damon/paddr: respect folio end for
> DAMOS_STAT") and 1613ac9edf38 ("mm/damon/paddr: respect folio end for DAMOS
> actions except STAT") are tagged for stable backporting to 6.14.x and
> 6.15.x.
> 
> damon_pa_phys_addr() and 64-bit phys_addr_t walks entered v6.18 in commit
> d8096848e73e ("mm/damon/paddr: support addr_unit for access monitoring").
> Tagging # 7.4.x restricts automatic backports to 7.4.x and later, leaving
> 6.18.x through 7.3.x stable trees exposed to the kdamond infinite loop.

That's what stable kernel maintainers will anyway check again.  So, no blocker.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261209142639.87202-1-sj@kernel.org?part=2
> 


Thanks,
SJ

