Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 281B2606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 23:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xk4D2tLr
Received: by kanga.kvack.org (Postfix)
	id F0E4A6B00EF; Mon, 28 Dec 2026 18:16:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EC0856B05B0; Mon, 28 Dec 2026 18:16:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DAE4A6B05B2; Mon, 28 Dec 2026 18:16:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B06406B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 18:16:47 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2CAB6A0773
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 23:16:47 +0000 (UTC)
X-FDA: 85594953654.24.7E513AF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 3220A4000B
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 23:16:45 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Xk4D2tLr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of kas@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kas@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798499805;
	b=6utJVNCIwIDiJXu2q458V3sgXgOZsuWKkWvRct0wg2ZpIof8HVCUOL3r6u60i/SqB3SEf3
	1hdsO14j3He2CqDmMRi/4dEGAUfb39K3FEZd2JvUjNpJPbtGBlZzX5zcZyKGOsX2pYYPyy
	7xLv/skLwGQbbmEOQEHpiCKL1DkUngc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798499805;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xqbT81ze5sOQk8NURKONrZWN0gH5hnFnRc+Pnz6/5To=;
	b=kza0ASpxBxQa3ob1qPz7yGrgqJKqNPy8buvaXPtLfFFbIrzu8vr8vpbA944S+PpB0lqVs2
	KV7qy7Cnd9ZXEA5rnilnFL0F89uw/vxZCyAA1+hlz4qYTDLSBT+BqdCyzKQ/CyRRXcKIv9
	W7Uf5oh4UTcL9gcSPYYNLlRnySnXzwQ=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Xk4D2tLr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of kas@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kas@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 56EE0605DC
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 23:16:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C07321F000D9
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 23:16:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499804;
	bh=xqbT81ze5sOQk8NURKONrZWN0gH5hnFnRc+Pnz6/5To=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Xk4D2tLrFjMFsWxcVT7tSW5crNIU2+LqE3Si6SFy1bwwymbSfFq8SJKCevM0CT30C
	 Qobj+D2gX1jkzTVAozKlzaANSldS22VaFvHZEOnbXCK3P5Yyc617mqQmcJPQcHWCfh
	 8dRRCbaxDosyYbNr/AkdiNQSHPjFrfibNFQcuxdNLDpmQpS/oJoya1nC/Q5oetSznQ
	 hptJ+/sGxKDGkJ1l79GscH95UZPc4PXA9RN69F9qoN6JXowC9TbAL6LT+4CRl2Mk70
	 K/ZSesRXwGPKnGACdBAz7l7HJ5MNU2eKa5Jt6MW3rP9Jz87oqDv50iPoHQlMvl+qxg
	 nbzAbmPplV5KQ==
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfauth.ams.internal (Postfix) with ESMTP id 0E5E3198003A;
	Mon, 28 Dec 2026 18:16:40 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Mon, 28 Dec 2026 18:16:42 -0500
X-ME-Sender: <xms:2O0ya_mxaUuxJqJoEsF8L7LD3c-Lvu_YpdJwyMbbGbVTEtExuzolyw>
    <xme:2O0ya_P8UlJGOnYaJFaHIEiKv31-T_Qrid95bwJCdbFqQJU3Lx3BpyZ6u0PfaL_y1
    CQQq7839YeoPKu5diPNQFWjMt7cbIik3uTk9sXOpCoeCgcUf0CNhug>
X-ME-Received: <xmr:2O0ya6GWV8mMPMXq3RlWvW61NDMkSPmiG7CW_DatQT3ZWsdqYdqu47cH1Q>
X-ME-Proxy-Cause: dmFkZTGxNQdyCkEJQM/EFYyFZTwPVt6EJE67drwqIKStue9DexxqRZ/pIk1e8pAYMpmg4f
    nyquYXai8+E2PB4gDdOn33yLAUInN8FK7l1qOwkdOKfkbem0gjgRbTp6kWSsG140UPHz9I
    2xCijpFUpoOg5YE+3rwNAHBd1fAqf2hl7JUhKxJuvA+xTrpzGaAmkl6Y1fVmGliDNEAB5m
    8vvSZU4pA0/QS7Zualo2vlZgANnlAqM7W5KuyS+8+NP/PVWRT3LLNto9l+tqBm0ClYpAiH
    KPvE/T1hr1UXa3eNcg1u7G7/uLCWvFHWmIhNZ2exUwcHw5vP3+AYQO90IxmjEWIW0+gQAs
    TEj4lR9m5eXIWpVdeaFKZb63++RbWxwWdiaC4lPeUUyDc6e3OHHBfiMi3DNNk0pSmupPJP
    D8Pz7qVKkO/i9004PaqXzM782Rj+lC1qY0Cc+Bbb5+VnYgxKtDgCX8SAF2m0joirrXNORU
    IP174GJrutcWyulCh0N0VkHsMhAxnkgfpgykkXHHi81SWzFENFUpN3yKAkNmzKYcRrWTEb
    jmjKngPzXsGsICfgyZv2j83c6YV6sYmxVt2d9F0HZM7s7ZWyA8hsFx8bEOvvGlY/QGE1LE
    UwvB6JoeAt5Cx++1i0Noaru8+NpJTuRWOAbASu8YLWWgSjhut3/zkM+l82iw
X-ME-Proxy: <xmx:2O0ya1vdQG0THZei-EK-vT5xSK60YHg6ncPu4RzZK2mSKj3kO7OU6Q>
    <xmx:2O0ya6ShKHIC94McKWGkfFVY_Ra8j46_fV9jsfhpkV9YwE5Fg5ZJdg>
    <xmx:2O0ya_NOHXM7MxwynfSRXEh44nV7qYpMpsReZz4N0aKVCeTM1nAmQA>
    <xmx:2O0ya470l26Uw6wfgArUWCXlc4Qz1d6t3Bo2tQxsl5zUYBKkEUsu6g>
    <xmx:2O0ya6Un_WY6Bs_6G2NrKk47WxsdCGlMv_S2WSzeGR7di4iKzwYGFKyS>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 18:16:40 -0500 (EST)
Date: Mon, 28 Dec 2026 15:16:39 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Jiaming Zhang <r772577952@gmail.com>
Cc: David Hildenbrand <david@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] mm: annotate data race on compound_info in folio_flags
 helpers
Message-ID: <azLtoUDlhRWUNc5V@shutemov.name>
References: <20261227101045.1829312-1-r772577952@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261227101045.1829312-1-r772577952@gmail.com>
X-Stat-Signature: qt5spadzn5qh33dw9dybubfjcuxankab
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 3220A4000B
X-HE-Tag: 1798499805-524745
X-HE-Meta: U2FsdGVkX19XIGlp+xzhgaW3wAIARZqOt3z/nXe6CxqmKsBJbuHAtnomOdge2p1TCWXZgG41e2zHlCsNRFkTMKBK+6WqnTpKRy3+LkLl8XEnPsnkrkfS7hJZqir7EM5XYDNoVVRXho919WdIJd9XT9hhCIYt7SnXhqiGRXnZ4kw0ZLmlYCzn2dJ/zCZkYSB6Mqf/pZtaOEUzihu9bAEqRUFr4WAJ7J8Fbj+9HNu9UK+RRVEjUNVO0SZlpYmkM9hakSGYDBPoK/2BuI/yWNvVTEXQ8a1u9yGGDUGIGwtZ/3BVMp9Z4xGKWZgF5W3AYeHPgOvaX8rHA6IKMWR5uefUW1kAH3ifC5/6COB9G5Ey+jR5FOU+EstAgDiIf44bmPKnUiVNd9VcHjyLiqwGiUHxFoONb193pd3kZFJB/QIrmCXQdr9fgk1RNioNoo3SqX5KHWfu4M1DAYvtxkycpqGBRAbXDyejSGH0kgCMXnvVCKLh2A7MfW1CgZeUXg5sd8x9Hms82hRBbMmMyO1R3PFwsxeEnyWKy9Eu3xxUFaHcMOSsJ1VfJ0o2qODY8SDjJ0vstAvHo+pLhjItmapEvaDsdeTcgCjBFkQg0Ke9mN5u4EZhm4ch5k09ixsd882/1iGxCZCDMCkZ0FMAw0TzAgXzYBQdiWOc5UoA2n2yHIYnFv5x+QkM6YlcbdHg7PBmWrrEWaTvW8fM9uSPTtrCNpNj2ZywO7KyaR5+JdWZ+ryWh7CYml/51HqWYazCh1hIo1WErK5wpUT1oOQNFVbqPp63Qti7G361z5untVEQ125P3/lsKVw/69Q6OSN7fWZNTYsINOp3q6f9pos2zH55VnocRlLKQBbvHeb63S8ta+np7F0nCunDReJA7ypBodZBWncas8/nbuaxU7eNUqNK8XOUpFk46rvjAtxUamJ8DZWMp4da2EQ6GDzGbWTdS8QHJzsFFFtzYFZl5jsLOR4Ijx9
 FKZlR+Tf
 LWogk/HqBsZNcbze8k8rFARAI3uTfU0eXajYTq/QtOsRhlrWkn5PQbMOrEUhDtTWrQdPJe/8JrtUPo0jhZ2jVRrwYz4k+YPUpEOZfE234/baIXX0PSd18AR4EP41iEnPJahY4oztFbq6HZS3o7hpjOZh5vAKv4bAbgdhpcklD7dfICIxuThq8YmL2mS5WM5QsUvbiTUmfG41d0sifrytti8D4icZXhj1LOzVxjwOLdlI/Q82Drrj6wY2viM9y6+Vjct4as8JFIoSEFuhmKoFRwjhXyEgQqtDwggLRH4pnehqbrvdhEFZSaqp0+hA/rim23ImQVi6Jrs1pNJWDAEXDVHU9BcL9tHKZEHWRzZpTkvMJN4wtCjZ0YaUiTxpVLr7F2B4QAD1x8y8yROHChD9t+d841KtgpMk3vzM17X8ojF0T7Tgaxtp6U9eqK7V8m+dapct5h4oRvl9HAXjAn86zGZ8EqZDSfxJx/17IizxAgHMf1/Exy2Q7eQuSf+IgJ5b1L7k9pDe0QZmSRzri3n5cR8mmkdtyypw4yN/X+bxw574/VX4Akq7hINoHvr5CcvSgj0nxufRqyAeEEmSaSK7ZI/GkRXyEZVyWGVIB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 06:10:45PM +0800, Jiaming Zhang wrote:
> diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
> index 0da1f1ec2e23..5a3e2bf256f2 100644
> --- a/include/linux/page-flags.h
> +++ b/include/linux/page-flags.h
> @@ -342,7 +342,11 @@ static const unsigned long *const_folio_flags(const struct folio *folio,
>  {
>  	const struct page *page = &folio->page;
>  
> -	VM_BUG_ON_PGFLAGS(page->compound_info & 1, page);
> +	/*
> +	 * compound_info shares storage with folio->lru.next, which LRU paths
> +	 * update concurrently. Bit 0 stays clear for all non-tail pages.
> +	 */
> +	VM_BUG_ON_PGFLAGS(data_race(page->compound_info) & 1, page);
>  	VM_BUG_ON_PGFLAGS(n > 0 && !test_bit(PG_head, &page->flags.f), page);
>  	return &page[n].flags.f;
>  }

Wouldn't READ_ONCE() be a better fit? That's what the other lockless
readers of compound_info use.

Actually, I think we can go back to PageTail() here. It was open-coded in
4de22b2a6a74 because of page_is_fake_head(), which is gone since
32c440d67e6c ("mm: drop fake head checks"). PageTail() is now just
READ_ONCE(page->compound_info) & 1.

-- 
  Kiryl Shutsemau / Kirill A. Shutemov

