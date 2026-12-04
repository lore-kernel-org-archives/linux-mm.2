Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25CED606A335
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 13:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9UouGut
Received: by kanga.kvack.org (Postfix)
	id 5250E6B00EF; Fri,  4 Dec 2026 08:56:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D5B56B05B1; Fri,  4 Dec 2026 08:56:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C4A96B05B2; Fri,  4 Dec 2026 08:56:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1DD426B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:56:39 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id ADF3F1A0408
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:56:38 +0000 (UTC)
X-FDA: 85506450876.06.5F202E3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 2B8C01C000C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:56:37 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U9UouGut;
	spf=pass (imf21.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796392597;
	b=yhRlOssO2sDyopOXpiP6Xnit4zLJF7dp7EGbClXm/KjGc95Z03nLFz6Z22iRFFJwzcCbjS
	swuGuVirWxU1VIvw3Bvtw4iUc10YDNoc7DCjqUui6d+M2htcUo0JfHD17VzQeEnEfr0lOj
	s22z3fvfuMzgRbf4uXc7kEB6L/V3Llk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796392597;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=imm+oDop46i1u/fWlqEC6oonz6R8n8Z/oiGuFwltl84=;
	b=n8cZdCTzuar7TOVvCt6/hVuIx1ZhbYtGqalnhV3BOHycpr89z4qvO4qNbCItenm2ublBJU
	8EZqiawUm2FSqi5vz0e4GqBMQfiLx29I0+XMgFbo9lLuXXJsQCNHtSYqNlYJih5C60I1zF
	ap17y2ElDT764IFh4NWn5MbNIhanQJk=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U9UouGut;
	spf=pass (imf21.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4C0E96183C;
	Fri,  4 Dec 2026 13:56:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD7821F00934;
	Fri,  4 Dec 2026 13:56:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796392596;
	bh=imm+oDop46i1u/fWlqEC6oonz6R8n8Z/oiGuFwltl84=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=U9UouGutF6JRYxXp8bBlpoZBHM50/+/QgWVof1Hm5bVORsGSPgu+JyuhhEqNa3wNf
	 7iWctLJ4L9Ickr8/lh+JHEDxW5UXf651qi2twd/d4PqxYz3O7nCmGmtajsrOcPFWOs
	 Y98IhL1HjiqU02Q19w4r7JPUxbuKtsEz401LB8EIsgS/w2NsNq40TsdkuyYO313Cx9
	 JeQrJy9AxMX8eKT/2oAk0p0fJfZhTMy6A5ZYHanpZOXSE6iWX453tpqfxFLcbGthI+
	 0IRbVkTLdzUQddTWkiBjSMV+FccBE7kszoXoK5TLXqIy960dbBXWm/WGi0un/FVb66
	 w5jX/5V/pI7ug==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Vitaly Wool <vitaly.wool@konsulko.se>, Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, Gary Guo
 <gary@garyguo.net>, =?utf-8?Q?Bj=C3=B6rn?= Roy Baron
 <bjorn3_gh@protonmail.com>, Benno
 Lossin <lossin@kernel.org>, Alice
 Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, Danilo
 Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, Onur =?utf-8?Q?=C3=96zkan?= <work@onurozkan.dev>,
 Lorenzo Stoakes
 <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 linux-block@vger.kernel.org, rust-for-linux@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, Vitaly Wool
 <vitaly.wool@konsulko.se>
Subject: Re: [PATCH v3 0/3] rust: block: add rbrd, a RAM backed block driver
In-Reply-To: <20261204114147.243508-1-vitaly.wool@konsulko.se>
References: <fa13ARdKL5OYuXv9S-eD3fhky6EHzhsjGd63rbKIKB2eU5maDu27y5fYXoKHreORr9Bb2c7I-xPT0OdY9bQKdA==@protonmail.internalid>
 <20261204114147.243508-1-vitaly.wool@konsulko.se>
Date: Fri, 04 Dec 2026 14:56:03 +0100
Message-ID: <87wlpp5evg.fsf@t14s.mail-host-address-is-not-set>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Stat-Signature: 1p7wa81udak3kdk3zrz7ndd3rh3nabp6
X-Rspam-User:
X-Rspamd-Queue-Id: 2B8C01C000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796392597-647419
X-HE-Meta: U2FsdGVkX18OoJgJoFtJAsGQQPUU8J5yDv2Q2xU5BjNtqCqITWconBjQ1MVurQ+7Km8fUuGrv1xokGwlOeViDHIFYUlIu1gbLS5HswNa1DOJrDzITXo2W+YLe4agSuUV0sPGwBuahYtu6hVdUB4atQq6gE9xA/OZUNBajdrXszak/vJDT+5j2pxY6fuyCLTwMi6sAo6I9Wd3Idc9ghhviZ0pi8RKO0YqskMt3p6LQP5Cg2QUHzpH/gM3YNZvlhvJW8XmZYl+1uRyLLRk21YZThj9PqQwDKkK2N0BlYgwe57mjv5oPDgBiRMQaLMciRSnj4L5uIMFWxTik3gq5IqDzMuIXJ9R5B5mEsdst7gypiTrFyK/OqemGSn83aLUWEzmIqZ+llGi1y7EUNXbRmlmcxGPLbEPr196ExzCLc/P7nF8EpyLgNgC10E9HsIVE+VuQOnCtSS7cKUZCvy3oNFnvQcZZe9oNov07F7B1xYGnZSdeN9OEbHbPgcQGpH5XWDaZf46bH00xuh7ZPKC8hHMn23OPs3Vwac44ezvvQLBEZnfFnRdQKnUtjjND2KgsddpUCNvu0GD83tRWEDW8tju9GBgupbPWewcUYoz8p1mvh7PH3RFdGXANcH9PLw8RQ+J9YFYW4CMpw1NS38u+vA1viF3se2Krc7lWVrs+1vlA7/CUqpRYyS2oeO1vn8Euh6Bw2xxUqbmCRKHNT6HfXRbESkqU113l51kmlLfgG6ht4LrbFBKoFww6CQ+kZmjhQ3g5kFXRuwp+jGa5Bujr31nI50s/z15tMWzub8ozJrchjP4/7jUIrTASOy49F05JKDi6YDnw6mMeV2NfaKFpreNLTjRh9mbwZXmeUOx5UvWS9haEwLMLWbPliQwPusYOYRduviSXr1mIRgQIrjrgH1WuR1tOoEnHHOKvETHSt+DfixNKgjzerInAo8yi3CD6YFOGKoOdqx8mAV3ReeGYCH
 ZJZ4gcC5
 sIrNeyyM97SGf+w0wcV9XUw2y6FWxZ9/248c42+11hpJppL0IfuRAr2rSRkx4uapPb4B51sUyOnkj+/to5POQrn8ZiWOrBvGiJ7LYnp0BqJLevurWK+06Tq0ZL9bAUTJEv7ufwK1TKoIQNYF32VXQ1AO/WJ0oQ/BbTKWkOkqtknsd/fNl0aSOs3ZQtxxg0rktFPxOsL1IFuzVcXX9hD0Vh4nY5Ir7Kpr+yWiW9DzTQYcbmx46O6jz4j0jHQLqNq4gS+aCjF+ZljDKuzft+QuDklCQhN1bRnbH2QHvOQDbUUVfQ1k3IQrcX1IZDT6UcB2dVO6tIRtuNJYBBXuAXqdXsGqa5udE+xo68fdvtrsajpsFIADLrnPP/JZUPz9Lxa39Mns291fUatMEzCQQGlzQQMSD/P137bSYoBI/XXgnODXG8tc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"Vitaly Wool" <vitaly.wool@konsulko.se> writes:

> This series adds rbrd, a RAM backed block driver written in Rust that
> works like brd, together with the Rust abstractions it needs:
>
> 1) a `Guarded` page kind: a reference counted page whose data is only
>    accessed under a bit spinlock in `page->private`. A guard gives
>    access to the page data as a byte slice while the lock is held, and
>    `try_get_raw()` takes a speculative reference for lock-free lookups;
> 2) a `discard_granularity` option for `GenDiskBuilder`;
> 3) the driver itself, configured through configfs like rnull. Its pages
>    are kept in a flat array of atomic page pointers, so finding, adding
>    or removing a page takes no lock.
>
> Unlike brd, rbrd never lets a read and a write copy the same page at
> the same time: each copy holds the page's bit spinlock. brd allows
> this race, so a read that overlaps a write can return a torn mix of
> old and new data. In Rust the race would also be undefined behaviour.
>
> This guarantee costs very little now. Under parallel load rbrd matches
> brd: with 16 or more threads, writes run at 98-100% of brd's rate, and
> 64k I/O runs at 99-103% (O_DIRECT, 1 GiB device, 24 vCPU KVM guest on
> a Xeon host pinned to one NUMA node, both drivers on the same kernel,
> median of 3 boots, kIOPS):
>
>   test                   brd    rbrd   rbrd/brd
>   write 4k, 16 threads  5572    5468     98%
>   write 4k, 48 threads  5444    5333     98%
>   randwrite 4k, 24 thr  5797    5789    100%
>   randwrite 4k, 48 thr  5727    5735    100%
>   read 64k, 24 threads   264     270    102%
>   read 64k, 48 threads   262     266    102%
>   write 64k, 24 threads  258     259    101%
>   randwrite 64k, 24 thr  263     270    103%
>
> rbrd was stress tested with data verification on 4k and 512-byte
> block devices while a third device was created, used and removed in a
> loop, on a normal kernel and on a KASAN, lockdep and kmemleak build:
> no errors, no leaks and a clean dmesg. The Rust doctests, including
> the new `alloc_guarded()` example, pass.
>

Similar to v2 I only got 0/3 and 1/3 for this one.


Best regards,
Andreas Hindborg




