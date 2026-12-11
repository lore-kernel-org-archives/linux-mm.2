Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9023606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XdO2z+LZ
Received: by kanga.kvack.org (Postfix)
	id 9A36E6B05B4; Thu, 10 Dec 2026 22:15:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 953766B05B5; Thu, 10 Dec 2026 22:15:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 869246B05B7; Thu, 10 Dec 2026 22:15:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 62FD66B05B4
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:15:21 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D14A240910
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:15:20 +0000 (UTC)
X-FDA: 85530236400.24.80DC06D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 385494000A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:15:19 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XdO2z+LZ;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796958919;
	b=EoGNHH1YJB01Fct7aQK03WXALmizhgxYcWDJkZZ955LosY21GcOXWZD/evFY7NZeDgXYUd
	Jl+pmsGtLLCaPwYhniLwYxHcrbKtYn9NHhnmRlfNFiqfwwwFBWcN7b30d1Y+95S6oG7Ptd
	9K7e6B1fx7lQFn9rdz6Sa9M4rfOJkVk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796958919;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FjO4+yRnPHaTfbbEkXLUKmMsfl1NwdYIDsQEFG0Qj1k=;
	b=szYFlM3cgRUfbo3FPBdqBDfjmpbfCZeoVx3z0yQtd8g9JLt44W8SDbHbZ8FyXMUIlD+mNj
	5cpaxyrgIXJJ0+eb3lXA5LueQYS1OxEoLCb3Zp3/GRka5nUFe+Yakksxj/HgkfuGz/wz2X
	eiMf4frBeH5QX1NoOakdBcjWfQwd1vc=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XdO2z+LZ;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9ECA56132E;
	Fri, 11 Dec 2026 03:15:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D51E91F0092B;
	Fri, 11 Dec 2026 03:15:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796958918;
	bh=FjO4+yRnPHaTfbbEkXLUKmMsfl1NwdYIDsQEFG0Qj1k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XdO2z+LZsX/8Xv22rNG0D+r2Nz4+b2dZEgKQS3TcDddW5QoMxPCLxwo2FuQWkzp6z
	 EWpyLfUnnH+wRH8xTw7l3ud0cYClzaPEbZyhHkLZPWCeeVGznB2LrQJIHvwx0oj9DV
	 a/Wx3uPMkseEzYgiyj29FzK84BJeFNz+WjYd1BXye495WdtmP8ds4X1vqkmUgIZDOl
	 5mZ12F1CSpVRVcfbfnpluQmFog+N/Vid0KlDjhzx9VApTOrdm/SjMI8HIekaepyQWt
	 j0B03tJHoEQtmibUccJrb9mmmsEa23GGzw7sYjp84EG3Q0tT64RjfCxY6dl1xp4FYl
	 kSGMUWhXcHF9w==
Message-ID: <sashiko-outbox-262441@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 02/10] mm/madvise: factor shared LRU folio handling
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?R3JlZ29yeSBQcmljZSAoTWV0YSk=?= <gourry@gourry.net>, linux-mm@kvack.org
Cc: kernel-team@meta.com, ljs@kernel.org, liam@infradead.org, surenb@google.com, vbabka@kernel.org, shakeel.butt@linux.dev, pfalcato@suse.de, david@kernel.org, jannh@google.com, akpm@linux-foundation.org
In-Reply-To: <20261210031403.3567263-3-gourry@gourry.net>
References: <20261210031403.3567263-1-gourry@gourry.net>
 <20261210031403.3567263-3-gourry@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 03:15:17 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 385494000A
X-Rspamd-Server: rspam03
X-Stat-Signature: yqmxngdbzk6mtquyrcipdf1nxe9wwjqk
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796958919-347043
X-HE-Meta: U2FsdGVkX1+QrmZ2FKLovj2aoe5oJE+6tJQbcqSvb4w1CEfesptpYrO6ZovdqUaAfKBmTttDLzcPe/7ZnGb6NqbVtp4Lt+XFgL61ffUOOcQjLogxs0FY4Es5FtA6wSpiJopF5d5FVPJLntcB4LSyAp3ZTxceaLN0gvJdbpzv6uuHuDs62nF2K1A4F7MsXpL/KKIxBLFB8wg8dnSFrAcAseofhce9J8YuvR5x2T0ZCYK4d/n0p+VRqO7/xlYtmvfjYROUk/6tlq2Aq71HT4eriwGyLj1FLPucexdyaqtVhKzQcwUCIQIWcaG3L65iTpaHUexx6Ve+n2gWlqCeY3CGx64jLz7xRUcMBT8KRG7CIDqaobj9Ro/q+ZFQlsm5THIAFvVhdWA/7TpIvg4cONxOcUqwuVrll3Qf5Z+aXGDyVLSIYcNdq5A0Ik+hQ+KBPLFqSaWX70E93hz7ij0EC7+iSNwovls5afnr0w6zamPCznHVCODAMIgpGm0RXHotVIVUn7GlOBh1DMMiR8za7THBwQVLkRSDvagaohDoh+sw8NvF7/V90LePEl9EaPi1vGKmaX0vA7WsSlXY68dxiAkHy85oXhe/AqgFGQ6QsWVCllgOZDDPoEYm2i7Y1Q3CI1Nh2P66AG4bNC/c+v+1rU1D+XIgjbLu25lKKwxZ3LeFX2S0CsEowHRv08kat0WBcubdteTQ9cxmBpY9AVz9HZUwcQjNgEUrFMLdwynGuWK8jxHP3xIzSvojlQZu13gFVSUPYxqrs5uMqRY4erdglLALLYBMSdLz3cmcjzpbBAeN2xMIEkv3Ob06ZS3g/hIHsfTXNa1AM2Y/Yc4XYULDt8pOcbPuwg9slgnNovIw8I/Aa3t2aa1AZBSI8Dp89ZNUTtjQLlNq0kOCnkNfTMoo4z/y3BzJNoj724uEfvtnoisD5Cf3h1ASXgFbh72SmOLDBODR96DG0HGHBjMp2cKlnHY
 oKh/toRK
 SPWjJftsUh9iWB1AdDtqHkxJRKgSQ/3UQzivvlqTVLzg03EGssjIKCXNaggJJnBjAlEDJ/mWnrxeFStv9w5fRWdlwfAjKvUe241aAq5G3s8PWO1KeRkOWMS+zikKTSgk7SydUC4soDLvcg3yHejxrVmPjvFfyKJzXfFGPfZgeeARfpTLPbwWoWiRYjuNkypnkJ1zeJT/HqSKX5dCbFO/iKTLN70wZG1GPYgIYslem5KlQPvopngb3tJwE85/yPi+2OBt+FgUoESPxz4TcrBKAZD0zpievHHRTGfLfTw6asxnRuWsSgQSmGaARaDlj/hoYqv2kYT18ck1eGH83FHMbDu1jEmasw/32BlmRzgLCp8BemQ5P4TJhZycv6syhzAPpi2yaVFLn1pmW+9GJ0TGFzXAFUmspXXbsHBMUHE6FEfd9DQjVlyCgqcLZ3neCAxJts+NRcb5bALLmVvJ4Gs9S4yarTtX8rCANE5LQp/DktVZDD+yHFobKOxFUK3Fj55PRq8mK7b6EaaOeyiO1GN70F+R7Vb95VtlO6VQxuqHXzNGFratkxRz9e0AKTTkC7LZZgqIYc0apbaiEzcHRV3x9Ul2woOqv0JMyx92UT8LPq9rx2q/bl5I5dftA6124lML1DyQUTuWx7FKnxGLmWomstNcKr28xQuo0yA207IbLZgiS3tHR2LENHs+EaoWpYNvA/5tnKK0tAFLGwX95XvhSJgCAZRwm0LqdAuPVwpaLgUIJ3HrBYuNKoyLde/gM+D0YGRcmpxXyFLU5j5eDl2cX1pEYOGIUwJoGOMlQe4hRwpSvFx+ZPUuAtWR1ERrZ54yf8GN2Lo8NNWMJDbKksLA9eg0ZNw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: commit message falsely claims change to madvise_pageout()
--

commit 137d9e2f2b4406a402b6513ef5f43a82e5724f93
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/madvise: factor shared LRU folio handling

This commit factors the shared folio filtering and LRU handling from the
huge-PMD and PTE paths in madvise_lru_pmd_entry() into helpers and renames
pageout_anon_only_filter to pageout_anon_only.

> Also rename pageout_anon_only_filter to pageout_anon_only to match the
> helper's parameter, and drop redundant parentheses from the file pageout
> check in madvise_pageout().

[Severity: Low]
Should the reference to madvise_pageout() be dropped from the commit
message?  This diff does not touch madvise_pageout(), as commit
53ccaa2cfbf6 ("mm/madvise: convert madvise_vma_behavior() to use
vma_flags_t") already removed those parentheses.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210031403.3567=
263-1-gourry@gourry.net?part=3D2

