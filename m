Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17A97606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J52s5AtH
Received: by kanga.kvack.org (Postfix)
	id 263AB6B05B1; Mon,  7 Dec 2026 14:26:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 23B4E6B05B3; Mon,  7 Dec 2026 14:26:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1514D6B05B8; Mon,  7 Dec 2026 14:26:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A6F556B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:26:02 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A1C064044D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:26:00 +0000 (UTC)
X-FDA: 85518167280.12.0F5D4ED
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id EDAE71C0004
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:25:58 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J52s5AtH;
	spf=pass (imf18.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796671559;
	b=2nB3ol8Ij1cR5IjcGD7atLBeWMque8UmkIrYdwCr6ul53tJzwyM4N4EwRcZ0DRGcy8LBTX
	fmBfqKjTpuVLncv5dSPErbXljw04PMzqslPFLoHeUSBvVGPoQdGlxs/VQ//H7NUvyUZG3b
	rgRCBuK6FMUtmnG8tBrwxY9nMy2B6kg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796671559;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aLbPyn6bMPhpx9eP/g08rO90DA3P4GOX0qMbFMJq9v4=;
	b=M8XLlSKpDabbMoZ5+T9qUaZl8+yk8tgUhrs435h9gMN6N4TFn0AOGP4HL8DW29DTUNbscP
	1CZtdVcop0x0fl2RNEdFqndyrVJ7npS7HjX1jpaexy+6vqRBOSzFqlbehSJ7r6N68TU2Nf
	joUNKt2L8aezzrsg5aIyjow6Qt3hMEs=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J52s5AtH;
	spf=pass (imf18.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 684C061B7C;
	Mon,  7 Dec 2026 19:25:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AC961F0093B;
	Mon,  7 Dec 2026 19:25:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671558;
	bh=aLbPyn6bMPhpx9eP/g08rO90DA3P4GOX0qMbFMJq9v4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=J52s5AtHuJShq6wIYC66N5PKAsk3pBt7fGUrF089bt1NBI/56IubYdqtgf+IeDYQU
	 73Z53y8jZRs3xim1BeIJX3pCReQm17pfqsyCVMq8PuPVmGMUQW5x+K+VTVTANFwh9h
	 PlqhgeNmWikMuSjesxduWfIIPT7q1PnKP4AAt5EJ9CfSytfwizmYyhbIHrHRFbtURt
	 xQcYRFXJ8xdHtCcuw5iWfjc2LyEEck0OyYgEg+0HudE2z5O/5p1sMADPmc0KIPWfOb
	 tgenVyem1odzveYPvGf79oOtYWkN3fpXhVXv9UkUqdUvO1pIjaVffPwlK86ODeswPv
	 lWYMKtpWnAKSQ==
Date: Mon, 7 Dec 2026 19:25:56 +0000
From: Yosry Ahmed <yosry@kernel.org>
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
Subject: Re: [PATCH v5 9/9] mm: zswap: Batched zswap_compress() for storing
 large folios in batches.
Message-ID: <axcHf9CgdfA2oxu1@google.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-10-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201053711.8090-10-kanchanapsridhar2026@gmail.com>
X-Stat-Signature: 3sf9p6dmuphz543c6xpx7asgc6t3y4wk
X-Rspam-User:
X-Rspamd-Queue-Id: EDAE71C0004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796671558-795051
X-HE-Meta: U2FsdGVkX1+X4ZWn3m1hBgRadNROKDFAGn9Ltpsx9ngotiBySkJMlyNl4TOLhBs9lt+4G0jPQ03ZKg6hbq5y8tI1am8o+QVumD4qR9B+E/dyZ+96yb8wZxcQreW6HTNpzsDYHDEPd+uyjrsECRxRQGlA0Dz6rxsWC2JfIPXleMmD1lEi93DFbvUcj1eS470BG8lyH1CkAUqXHHJI7vvtKj9zW0rV2d9mVI4WBo6L6i4StZDFFlgUQQYkXl/ZaLg81U7kxfoV0Yej8ne/DeuLUVvqcOK8gEKmYa82qoueQiKsaIMiIDcYKRIKzyy+tCW+Lh8n1MYLyxYl8LQ33CHMLdCleK/BmHubxuUiXtIiN3K3gY3DiU78rBrLKeFH/4NlzcPkimMjcrkqS8Doeeo0TE+wGu7NDNZydaDbFEl2Css/YnaInqS0PJUo/pwDU1WmpXkDH4gMqq9UpoxHFK508WI9zYdT0Wh3QuCHzGkJIN7Ti9yanVAzMedV17LxGpZ5qOAi67h84OQ8xzf0Djw/55CaOQNXrygnZ6nMbW75RkfKKKXhSed3Pe0bAtcD/VWCblJAyS/wXrXCSJqQhzgVQn4vZW/siXAdxOfUfcDyiJxejQSYmG27IBl587pPnmC5OxRIN2H8AMLDgU2x5UW6mTwWPfHtzJWJHW3aUCLMVne3wHsqVQSVdIXpMTRf6N2ql6FTx0amqWFeL7WuIIuqkhFPa7ueael2tqX9u8HS2HBI+1scIvcbJ0Tovl3l/hR0SyzcCs2VrDoFip8plMg+CJvtdIYVdiyedsivvqaLWM3zlYWQaWJ7SPpFSM+uNPoYpWCoDqx3qQWaHKo1pWtLsGiuINZyebd0MKExfcAEoaqIzvfu+P/U6tMUzZA/4NfIrU5z/CMZJs3vySbpjbbpZWkhapkaGWVSKiIuQux9tdDMLlKiK/UzoOuYc5kZdGeoQj2VMC+JGRlpJh7ZgKi
 9L8fqmtj
 NYa8RE97AoUOuhkeFmclnl+PUHyo76NPDABnwCSAIdzOmfY9DI0pYjwG825dR+VYuEkXv0rJU+fy5SMxxFVr0VgkZpQJ9BtxsrzYeSc2v6iglU2mYrIkwjPcsMx8Lp3fhSL6/x68Ju++2vhSMczQYiBTganc82kHjDqCNE5F0ORCjd2walZ4xrZeXqBbNH3UznhGr7xTUEbb2Zg9c4bN4HA51TN7Tz9k1u+zc+76R2UKpkbzcR6e2T3340WazWaFkHR+MXbSllE6Er00Bx7ODVSLiaVlJhSqgxl1VSHJVnBFVQw3mo1vgqQ4QoRRMVuRnMFleqJcOOzkB2UMQovKQeFsTaCtu1PgjN9FUkkCB1DTAoD4dmNdeR0kVdLeG6G6y7gQQOj3+1yb40Hv45VbFLiWSB24ZfsffMCHGZnfA88FIEAkK6TN+CzNRG6qwUzEj7d/4/NVeRRJAGQ5kKeNEuQnSnjUqLQr0ads6bXTWsfhIAIewu6IDJDAPEld7TnQKcaX/Hg1Vv466HAcZseICtxa4ZdVFfV31DgH5eDSf0628Ps/DuUud4wzIXg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 09:37:11PM -0800, Kanchana P. Sridhar wrote:
> A new batching implementation of zswap_compress() is provided for
> compressors that do and do not support batching. This eliminates code
> duplication and facilitates code maintainability with the introduction
> of compress batching.
> 
> The vectorized implementation of calling the earlier zswap_compress()
> sequentially, one page at a time in zswap_store_pages(), is replaced
> with this new version of zswap_compress() that accepts multiple pages to
> compress as a batch.
> 
> When the crypto_acomp is used to set up the per-CPU acomp_ctx
> during CPU onlining, the compressor's batch_size is obtained by calling:
> 
>   crypto_acomp_batch_size(acomp_ctx->acomp)
> 
> This is bounded by ZSWAP_MAX_BATCH_SIZE to limit the memory
> overhead and to reflect the store batch constraint of max # of pages in
> a batch. The clamped batch_size is stored in the per-CPU
> acomp_ctx->comp.compr_batch_size.
> 
> As noted in previous commits in this series, ZSWAP_MAX_BATCH_SIZE
> per-CPU compression buffers are available for sequential and batching
> compression algorithms.
> 
> Regardless of compression batching, we always process large folios in
> batches of ZSWAP_MAX_BATCH_SIZE.
> 
> If the compressor does not support batching, each page in the batch is
> compressed sequentially. For batching compressors, up to
> acomp_ctx->comp.compr_batch_size pages in the batch are compressed per
> call to crypto_acomp_compress(). The first phase of zswap_compress()
> thus only calls crypto_acomp_compress() until all pages in the batch
> have been compressed. When this finishes, the compressed buffers and
> compressed lengths for the batch are available in the
> acomp_ctx->comp.sg_table->sgl scatterlists.
> 
> A new zswap_update_entries() then iterates through the (up to)
> ZSWAP_MAX_BATCH_SIZE SG lists in acomp_ctx->comp.sg_table->sgl,
> allocates zsmalloc memory and copies all compressed buffers to
> the compressed pool. All existing functionality on zswap
> writeback_enabled (or not) fallbacks under various error conditions
> denoted by the crypto_acomp_compress() return value [compression error
> is also stored in the individual acomp_ctx->comp.sg_table->sgl
> sg->lengths in the crypto_acomp_compress() fast path], is essentially
> preserved.
> 
> A significant zswap architectural change is that the batched
> zswap_compress() incorporates Herbert's suggestion for SG lists to
> represent the batch's inputs/outputs to interface with the crypto API
> [1].
> 
> The introduction of zswap_update_entries() presents an opportunity to
> optimize the task of storing a batch of compressed buffers. Subsequent
> RFC patch series will be submitted to optimize this phase by replacing
> zsmalloc with the SLUB allocator to improve zswap_store()/zswap_load()
> latencies.
> 
> The batching framework introduced in this series improves zswap_store()
> latency by a lot.
> 
> Validation was done with mm-unstable as of 11-17-2026 and with this
> patch series.

I said it before, and will say it again. Please drop this patch. I don't
think the complexity for this is justifiable. The improvement it adds on
top of the store batching is not worth it in my opinion.

You're holding the rest of the series hostage by insisting on combining
them.

