Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6A6FF606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 08:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNTcDiTB
Received: by kanga.kvack.org (Postfix)
	id DA5AF6B05BE; Tue,  1 Dec 2026 03:36:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D2EC36B05BF; Tue,  1 Dec 2026 03:36:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C6C926B05C0; Tue,  1 Dec 2026 03:36:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 93FD16B05BE
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:36:23 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2999E40D9A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:36:23 +0000 (UTC)
X-FDA: 85494757446.12.EBC864C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 7D86010000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:36:21 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QNTcDiTB;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796114181;
	b=76EL2WAzTLe3MDh+8LgnrR6K1Nqn/zdZ+ZZkWixn7dVU8r1F6hxoAawh94cbvWCpO+pJxO
	ZKqXackT6xk0NkZxJxY40LuKRcM69i36V0Kis2c6hIQZ46eRmEr5rBY00uyO7iihtuDsmO
	3tVKpzSMsNGFmxwd0+9O02jm0eETb8c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796114181;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EgRtubuqNXrqEkcBi4ORcWrn69M4dF3P5OoVC/us/+g=;
	b=Idox22AukrHi7xt6EsWKU/DKidO/ofgFCg4y37j/z48lrhDY+a8JzhAdFzRi24hwxm0x6i
	OFd6ekEWbKoUUpYLRukSCNDbaPXxHQ6WW+ps3zz38xGO3LvpEy4acre6YV14auNKOqxZBT
	rZ6kzqiDljRJ1XohJmADkTG2l6DD9RM=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QNTcDiTB;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9D402429E8;
	Tue,  1 Dec 2026 08:36:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 441221F00923;
	Tue,  1 Dec 2026 08:36:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796114180;
	bh=EgRtubuqNXrqEkcBi4ORcWrn69M4dF3P5OoVC/us/+g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QNTcDiTB8AG4DL38nGBVcXSPp/nlBFCmD4DlgM2RdsUDecFnOfj1GZQX3XZJ/cn+4
	 1nttudP5+HceG+owrFmjJV6q/FWpPd2B5cHAXVwiD4J5XGpiZhQd5QZRirSBICo9Uf
	 8kLQe/QbKx+d2AZwFU2iun8UuvkXm3EC/ut5A7QQ36eGbdGNEi7/XfiU6i8Ljz6kb3
	 CdfH2m3eZ3CEPmYPirhU0NyscuwKj/hsaKOQM4iDZNxMxkeOGRHiigZtfPSNehzrBZ
	 lOj++tcwsZnmAHaer6qFZuD8VKDNsD0sOBeG92aAG0Z8HS7GHFvRfvlVJZgVZbkJ/n
	 idy/EgGIDfQpA==
Message-ID: <sashiko-outbox-242856@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 4/4] mm/volatile: add PGPURGE vmstat counter and
 purge tracepoint
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hirotaka Yamagata" <hiro@pisnp.net>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Liam R. Howlett" <liam@infradead.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "David
 Hildenbrand" <david@kernel.org>, "Chris Li" <chrisl@kernel.org>, "Kairui
 Song" <kasong@tencent.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org, "John
 Stultz" <jstultz@google.com>, "Minchan Kim" <minchan@kernel.org>, "Alexandre
 Marciano Gimenez" <raging@google.com>, "Tatsuyuki Ishi" <ishitatsuyuki@google.com>, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261130083407.2669584-5-hiro@pisnp.net>
References: <20261130083407.2669584-1-hiro@pisnp.net>
 <20261130083407.2669584-5-hiro@pisnp.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 08:36:16 +0000
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 7D86010000F
X-Stat-Signature: tak77hs3ccbicdcbmqy6w5x6k77485ob
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796114181-746900
X-HE-Meta: U2FsdGVkX18EEJ1pEQaererofsk1nyk3PNIFzPevzV7UTmX8IVsurY7u/YhSM3MW6QIUFbuGR0iCcqYPnYua43fX/AVLkLVtJ8zy54n64j8mNBWJXLtppr5gsaEd4a8K2E9hJEtUhPhyJJd8yTZGe7E/GsChWRYOkF6SZ9l2y6eWhhH4IHQPv8EESxBUtPEmTem2dMkwLpAH1iIYJ5lzQGzUpjzcbMuCmGUKBxy/uXb4ZVCihn4Xg8oWxMqTLBl3UIxkH4Gz3SBYTYFHyjuFLnfOfx130yKEKkzePqw5XhWkOYKd9zzXgTHRxQwZvuKxn5Dhw6eNK2FWebWGPf7Wm0XeqSXvPN8ydeGVNVGe+rHIETmZkf69BkE+xiw/+Z9JRz9oyY/+/mwdxBSmWUsbTQ1+20N8wkVJXh7fJ49VKf62hoFnjx9WauGXADCjife0jaJYnPYiP021WpH22G5Rvial+X2Ims+9+BIdNwh98ZnAVaDyQvcQkQ97JXYY9k2qthpKBclC9O0VUv9Z0y6tAnvLmiLD5P2DaK9kK24PfYtN+vb9t56kCqBeJ74aeUEJUtcuuQ6KLM7VJN/VklDZ8jNnNLY5DjJ1NoKvADucfpCXQd1SVKcWAaoBstIKn5cirXlRkdIYmo02Mq3XQMsd3d7udPvcdT92d9oapRwCdkMeau+hgUlCFXRpPCmrNNsrHNZAqc+kd7+3oL7jBPKwuwsge9jg1wxK0nQ5/XTMaAJnDDWaUhT+8jXLZhe2vvD/37306VkBnFt2p4H9VEnqkAqBOiI4jAImA2dOIGF13T33Bet1RhG1gl0Y5EJZcc65kjSPD9VOX5+J0qLi+BY9W/NBQXDXOu2maF7rRE25dTOUo+1PenbJxVdFx1uPWOsRzbXNgw9+KGzW/GXTOylloNLmo0sQ1FZl3hAzhK65UEP/Mna2l2t3DvQDHhb1ndJqUnemwthGM72uOWZN25f
 FvL0awof
 1+ecrGfc0QeQZ/DfUM2nLATdOXx+XA/nqbtijDNMEmptB36IiPDJeh1v8+4/NtqtVVSNC3qlcFPaYwOoGQak9sZfvxEe4UnT4yQiI+TB3DkgekwV23KDKX++4gV1bwSspTRjhirrk8x9chHkCTvtibsa4YdlpZfL6urb13GF9dmGjJ4qlTb47C4VKfntZOVNB6hIL0Fq9qPf4LZx7uRmFLe3VgzgYIQkdUb7jfuYM6zPk/7vUEJPKFVAaov4VBBdzzmwM9ReocPq02yIzMtFoNbBktWphLv4is6eR9hi2q4VDPLU1ZtAibSf6WbdXhNGmJJzFWlmN3FSB1hf9YM6N6hgvZkB1Bav+UoTd0XxSBDbVmOT1LbNVO+0XAjQUhJCr+XWVG1ybwYwZWHTa2sT3QcYFwUrZFui2bu3xXxk5Jvl/aQFMcv5YkFcsEzIdIulmHZBVRe9OTyth2F6zGogQmGcR5Vs1Jnm5Pa490ybjenZCzbZajUZEWa7ZckTz+3PQxgJUipdaGPj5MhKukCyHmK7TYgnMhvEHdWsYPoJ/paLVs/zoaEzTTONtwNBB1jn9/+K4pRIG5Y0P5pzyi9OCSxtPOlGCDjt46ObQrjzqLGPEqAISTssmaDEHX8PFb3TgSUjBTapY8K5KFkcWHuXGdnUn/rlBpfyIL6YopD7QeyK9xnSRe1h9sAYaDyIQQySKtyebehnKJGvkYAynBPA4Rpw8J9qBLyCUkLm5EH80wuZJfVz7S5OGBta1OVEqHdmSxmUMhot0p833LORUHwpF4oTpgY8hVAHfw1DmVi1W1Di9Hygq1XZRsjFiRYQgK3R9gQh0djdxojsZjaBvjwuFda6yFEfp8DvfEN9V
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/volatile: __purge_volatile_folio() locks anon_vma for
  large folios
--

commit 989662cf3ea960d3c700d99d524e531e7df74975
Author: Hirotaka Yamagata <hiro@pisnp.net>

mm/volatile: add PGPURGE vmstat counter and purge tracepoint

This commit adds the PGPURGE vmstat and memcg event counter and the
mm_purge_volatile_folio tracepoint for volatile folio purging.

> diff --git a/mm/mvolatile.c b/mm/mvolatile.c
> index c111bc4f111d4..aa532d72d81cf 100644
> --- a/mm/mvolatile.c
> +++ b/mm/mvolatile.c
[ ... ]
> @@ -261,9 +264,13 @@ enum purge_result __purge_volatile_folio(struct foli=
o *folio)
>  	if (!mapped)
>  		return PURGE_NONE;
> =20
> -	/* Only order-0 folios are supported for now. */
> +	/*
> +	 * Only order-0 folios are supported for now. Checked after the
> +	 * volatile test so that the tracepoint shows large volatile folios
> +	 * falling back to swap.
> +	 */
>  	if (folio_test_large(folio))
> -		return PURGE_NONE;
> +		goto fail;

[Severity: Medium]
Does checking folio_test_large() after folio_lock_anon_vma_read() and the
anon_rmap_tree_foreach() walk cause unnecessary anon_vma lock contention on
every mapped large anonymous folio during page reclaim when the tracepoint
is disabled?

Once volatile_ranges_key is enabled, shrink_folio_list() calls
__purge_volatile_folio() on every folio it scans.  When
mm_purge_volatile_folio is disabled, the fail label just returns
PURGE_NONE, so checking folio_test_large(folio) &&
!trace_mm_purge_volatile_folio_enabled() before folio_lock_anon_vma_read()
would avoid locking anon_vma and walking the rmap tree for large folios.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130083407.2669=
584-1-hiro@pisnp.net?part=3D4

