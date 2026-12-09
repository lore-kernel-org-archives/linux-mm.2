Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 61DB8606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 01:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEAxukbo
Received: by kanga.kvack.org (Postfix)
	id 875276B05C7; Tue,  8 Dec 2026 20:14:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 824506B05C8; Tue,  8 Dec 2026 20:14:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 714236B05C9; Tue,  8 Dec 2026 20:14:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 4F0916B05C7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:14:18 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id DFC71C029A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:14:17 +0000 (UTC)
X-FDA: 85522673754.30.FDA9422
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 14394C000D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:14:15 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DEAxukbo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796778856;
	b=gULpV5KUca4x7pUiWnWfFLg0m/3h0xxcm3KSSOIBABpRv/eBg5GBemVdommBO0xaXeC1R/
	lgwR5KdfJeF+Am6ltQi/aPEAYRwZn6ouXWmKctFRC//xpxKp334oml/IkPbLH2Ys8iJ+c8
	crU19SgXmAyttENNUyPzfT4pV+NWB3M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796778856;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OoXxi81IYfd+voOBU9bB4rDWKvB1FKZkBV9OJ2rbjWY=;
	b=DoUN7tIGDfMDZQhQKEYJglkMqIfDhcyG89g0n1VWKYtieaRI/dV1OziMcfYLWontLFGbpj
	5Ol38uEXpiqBtXnJB7aTqD/n3yHodJyF9ZCOkMo8j4xf64s+dXGLboukZv4jqUcn4/3gO/
	1wIihhAIXDn2hrBV1jLkehI/5GhAbcM=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DEAxukbo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 481F944F21
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:14:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FD5E1F00A1A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:14:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778855;
	bh=OoXxi81IYfd+voOBU9bB4rDWKvB1FKZkBV9OJ2rbjWY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DEAxukboIPI6UNyQZdoy19Dm7oBkFf4FMsCaCJNdn9clrPwWCWkN+27ZGz7bNJj38
	 aU6SB1ZlUISKvJXFwYnoj1SipN5cinY3MXOl+jAYT6u7nNF3jnAH/6iRjGhW7mBcE9
	 s6RazAHPmOMIscNuUAHU4QNC1bJ6Z/70/A/1p6/GdA920aolg+3kZ/t5Fs+r9MyvyB
	 ywtM/zOPjDJiRUjBeBluVsYWgDsaclXxnxZsAkltQSzLU6b+pV83DYyQeVNqw8qXVU
	 +WvjtpOX4wdvk5b0OiwsvtJqUsMdbmyhwNt3nWPq/kUxzAWIxzApBqh8lyNq4MADHU
	 e7xs9lNXiOK+Q==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c50aaad19fbso36637766b.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 17:14:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE8jgM7JwSHd4YZ+2xfjS2nVeDugWdkAVmglWSgxE2otH8hdLPpid+L+Lg8Z1coRCRM54xKPc/Kew==@kvack.org
X-Gm-Message-State: APuU4Z/vIvGx1DbAMtbLm5Fr3LiWNojZhT5XaMqZK2n6HdZ9zWGA4GsG
	jRgH9q0z+lZAzQxMQqmq0jagMK4H+7dkArHjeOWRt9hNZ0NWVYSw6y6QzIoN1oGQxp1Sl4fEq/C
	23UuyMIOKGYZa7pvByV9bP06F6ZOx8lQ=
X-Received: by 2002:a17:907:8521:b0:c51:8c15:7eba with SMTP id
 a640c23a62f3a-c5596236b1bmr85966966b.16.1796778854054; Tue, 08 Dec 2026
 17:14:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208222554.1468689-2-yosry@kernel.org> <20261209011312.101191-1-sj@kernel.org>
In-Reply-To: <20261209011312.101191-1-sj@kernel.org>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 8 Dec 2026 17:14:00 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMrJtYBUqETHexegfWPub+QWGFdCCvDxA4K5Ro4JpHO4A@mail.gmail.com>
X-Gm-Features: Aa3M54ouMSgz_68yrY3bNYq8XCxRErKcdZZBk2d_gdjSgIUsd4v5N_up28xoj3M
Message-ID: <CAO9r8zMrJtYBUqETHexegfWPub+QWGFdCCvDxA4K5Ro4JpHO4A@mail.gmail.com>
Subject: Re: [PATCH 2/2] mm: zswap: Add folio_memcg_zswap_writeback_enabled()
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Harry Yoo <harry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 14394C000D
X-Stat-Signature: 4qokdk8qqr9kj9ur1sbyh8ribaz7hj8e
X-Rspam-User:
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796778855-618966
X-HE-Meta: U2FsdGVkX18RS0ywfllXQK0CP83ljWahYNP3DENfThZ8OpBCKy9YWIzQEvR/rdHueUJ16X4ND4M2CZBdVVQcrxRdiaS0+7ZPAg1NwAYuURIhLPOrK1gTkglPiJEgoqboMiIBjDRJWtvrdLDAhIfhiqWg86enrVfpNK2mhA7ARsfLYNA/0WyMp+IJcu/tvO+y+OilFndELytrT2Kl3fQX594izmfME1GjQkzayciGXi18996IelmDBhc/5U7Y9DKkSJtpvGifz4SYbX1Dmi4H0zQk8dqMTmdBHDbSWEAH6Hy7MDX3X8rmI2sxM+7Jt4mBm3P90uXtv3Fph2XBCM0mUidwkUp7SfKNNXRN8HSNt70uBQp0yepem/iBI8eXy/RlG/jUIsuBl3rIsnCu7FfFBu9R6uReI/6inDRQthmoWCFm93B20qJ4JEqsQEXZYsCMCjcr1oHSdQrNy/DFOBUf12jeYzzVmRUt6oaqgE1zYvrrSKlRTqLCAWcxDDGtZFmF0tgoG7Gfbd9cfr/ge87BX6PwUi8HssWS0PsRqiaEGPAVXsZjwExgr2HXHJQg1X7CPS2f83S+hhz9lJZmvRCzoQxTQdYe5J4M/I5JlCd53M5Z2C0Varrrm0/iZ1gin5SBYwZqk5oOHVFa0T9Hv7yl5LhVrWDmV5mbezSPVXpkD7kg7uISHXbqqr85Ct3llONsQ0dVMAbB89zveD2r0YwZTMlQXfzPvEj99TojSAUmJ/PdTgF4cvkZ6Y9bwkKVr+dx+ZnBk+/H0iUe+qDeEnnShrjKTvCyK1ApI9uo8KhhIi/1oto6mFRpMoAOq7w+x3Ityxs07PpBwQ7WnVwSGSCCJbO3m8VHmO88AXJqP6WQY8zq4P4H7NycPuAznjvPKyvGJDwMkTKv3nz/fYx299L8yk2NbtC5a6JFxLF36j7otbWCZwuGzY4dcSlYzy9dhSCTTSOLOpoGgZ1GN1OyT/U
 7qLprO+R
 bDN6Fe2qW+paSZVfwI8B3agOQOQlhqIeEBd1Oe2ACCwKM/8Rsn7dYfJCP2jbZGUe1ZOVLf4SSuchdRtF9oVKfZgDDhBnw8dDKjgUxAiD2Hf3Ktv7E5HNCeGhq+DWt8LVwk95t4Ivn8WEmS2+SN18JWZM/T5UdKSkL8vlsDc6gZ2Z1JM55d1KG7G/Hf2dH8sc//Xelemoa4+z+IrI20UZkQUfWdg7CpUYx/+B/9QtPQQrTsg+3hdixXPb5h0qN8majQPmXcDXC2RyZfOiWziUuxlULiISx6g109XhdAUuLBIymtCsmF81eSBT6OhlGF1tVuY27X3ggrk60LUrQI0fYeiECCwxRySHAZlhnKuOG8tnSQsfQ7bkusrY1YgW1w1HNnxg995E2OTsaYR998EkW21NhahylOLqwFaWOxBPZ8Fw8XhHB5Ib82fJXOhIo/Lc86PPd5V1JHhoGzAico21LRJf/t9hm++lTaS0UkyQzIxZnUd9yy2IswPs9/bEq8HKHpXncowXRIjElWB6CZ/WHtE2y2iqMGi9rOyyavShgwQdlNovxG889HL/ZPgAzaIsJ3fRgpUVgO15gQAjJtXIZUNvWfRqo9g3UBPoL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 5:13=E2=80=AFPM SJ Park <sj@kernel.org> wrote:
>
> On Tue,  8 Dec 2026 22:25:54 +0000 Yosry Ahmed <yosry@kernel.org> wrote:
>
> > A couple of callers of memcg_zswap_writeback_enabled() hold the RCU rea=
d
> > lock only across the call just to pass in folio_memcg() safely, which
> > leads to annoying to read error paths.
> >
> > Add a folio_*() helper that takes in a folio and takes care of holding
> > the RCU read lock.
> >
> > No functional change intended.
>
> I'm not yet a big fan of guard()

I am curious why that is?

(Thanks for taking a look!)

