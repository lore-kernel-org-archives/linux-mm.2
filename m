Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24F9C606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 12:46:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KG83GbbZ
Received: by kanga.kvack.org (Postfix)
	id ECBD06B00EF; Wed, 16 Dec 2026 07:46:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E7CAC6B05B1; Wed, 16 Dec 2026 07:46:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D92CB6B05B2; Wed, 16 Dec 2026 07:46:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7B11E6B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 07:46:26 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 08BF512014B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:46:26 +0000 (UTC)
X-FDA: 85549819572.30.0714728
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 40DD0140006
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:46:24 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KG83GbbZ;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797425184;
	b=CDoyakx7MWb11H2k//0p9v2M3CQrvM1QAKZlI/HdYQF8c3OUKtjXAtPwS4zFVhW62hQpdQ
	mpv7UAC+YvBak8u+VLgVyU3G+cuTXXe2KAm6Jxa4+bEgO5WxRVFk5QpCAAjqwvtr7oDOty
	gWx5GmknoORKkYiMWHitYqcik2LQOcg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797425184;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9DlqpkUs1pnxtGmWJHM4ZbWHPQLjtG4vjzGg+at0Fs4=;
	b=09Ec3JEvQN2Qp7krVLBDA+ulbYe6tiZATDQMMfCaK7fLCYu/Qfe7/UDpInSb4O3q9GLCWt
	PgBk45ccJ6fNx0WFvJhb6Fpb1HbDv5I6nyuBn7BXZ7Y1ymlLLpTxFjRB/gXI0Xa8bTQSHu
	nfEUw8z/8fg6kd4YGiZVxb/Bkkb26hY=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KG83GbbZ;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 132CB433D1;
	Wed, 16 Dec 2026 12:46:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD8EF1F00936;
	Wed, 16 Dec 2026 12:46:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425183;
	bh=9DlqpkUs1pnxtGmWJHM4ZbWHPQLjtG4vjzGg+at0Fs4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KG83GbbZ2KshAlKIpv4DGMyBYpTHamuwyLlw4OYUmoEbhidsN63kU7QyKg/hLVqXW
	 ST71v+CYHSuQJxC6MWpI9XwO7bOe7zxusVvMhsnTPMhN6/isMzbLWDErkok0mPmvuN
	 mRlWtmBZjK85F61dku5OhNlRdUmwso6hiXEAOgvMpXmeBMZ6MuZZwhFx4Fx8S6ukUE
	 DY/0RPXMw96NiHa576B/E7lIdF+3ktO6hGaL9B83nTZFLagxAk6pIkW4y53jraDwcr
	 2cgvdNHFLQ+qygtdOsoTl/f/a9fUexv5e2Oi6ZttnKC+IDBEOaSPJINKf5OFQ/n8gV
	 TQyYjb/qOO4JQ==
Message-ID: <sashiko-outbox-273035@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm: kmemleak: pluralize messages in dedup_flush()
 and kmemleak_scan()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Antipov" <dmantipov@yandex.ru>, "Catalin Marinas" <catalin.marinas@arm.com>
Cc: linux-mm@kvack.org
In-Reply-To: <20261215124553.166290-1-dmantipov@yandex.ru>
References: <20261215124553.166290-1-dmantipov@yandex.ru>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 12:46:22 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 40DD0140006
X-Rspamd-Server: rspam03
X-Stat-Signature: d1nobjbbft1nwxufrd98z3pwnth9iaum
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797425184-854705
X-HE-Meta: U2FsdGVkX1/S+wgTH92lFnxzftalYfHgHh6sG4ECeiE2E6XwvjJV04kzXa0BzE3I7Nx0Sf3UfmlbQr9nx/OLfGZtRJKAsmV7WOr1Vp4HACS/o6Y5UKvdyBB7/y4dFzA/oqxd4REdfIHC2htqsBOJcIJV8aQfzUyKLj5GgvXZIEtfVjzxqeDZAXtoI1PavptcgbUAP8mg60VGn7P4oIz7Ko4KwnM1t4Ab9dPy08cEFfijUTzDbzjDBciYwnuvoR5pkwgh7pqV7oTYWeEW//+fLN89POdxYMCcjuoRLTmQQBREZp3Gitpxqhp3okt7iNATj4CBk5Piuw4+FEvl2Ybq9T3cKmUSG+3jSY8ZIu6TKwEVddpzeMfDBwfzRIjO3lhy609D5ifwW8M0/Kahy887ODtQ9ZEH6W4jGoCQoJAdshYEA5AJRyNTWa5URf3v+fOamUVrQZxAa4yD3wKvA6/AvlrfIYv9DO5RpG4YOs6Md70J0yvFac+XDlBh3cVDZyUqFKQH23EJXIJGv58p6G+rhI2MEt57/NBel9Joguqfkf+oO5RElNSj8vuNOwZ3VU75qc7L2HHLmJlAPPXduCzP5OaRfAb5nBQp7z4z0bgE4Aom8hFONp5OxOxNfaaTMExOsdQUWBs+3uX5iW6t0ypIsobJgDgNSmVDkWsbs0Oy6Q12Zu3ZBzrDXZpAke0Ak4ExdjNqG4QOJ4q3yr1XZT7MZH+vI+mEA4cEk7QQywtisAdyAe7pKeyf9jdPvxZ7UmsTYoeP+GceOnc2nR8A++U8Pt50RKd88iLD1pD2e84eEgyQ5Qky9yt1SR/4bYcDrgctscW7KHMFUS3wi9J7p3iuWUUCQ4W1JAwfoUXg1OD/2eblS/3SqscsT8wtGKDttZ2Zvjki//95ATrEZaLc7wkOw7cMpqo50BWXmxW2la+E/DIDXZQcE2DE3/OM8V2eXf2+VSBIq9xN9liP1FAVC4I
 vk8mVw9C
 bCL2NeShFEyrCSIEJp/J+qHUz1HH+tyJ5DVRJy3IQaM3jkTNOFhPIG3nncUjEqK1kgFFzfxVEctNy+HmSk/ioSM5uCc8CVy+9qhLbRNyG8OCWxtRJgdQ2u4a0yL6QWCfYEhK1Xjdmn8EEEb+UN3enxNmljF/sbIjpl4jBwg1GhDDiSs/9NRxi/afcxA0USDWsTQz7ZGQ+yEoIaIeutKQRm2BLojmwoIK8wIByqUFlKCh+e68WGueEGnLrmlljNvGU/CKdENHYtByHIsUfe+LyQwsKQL3OwkxUeNJAtGe76bl7BhyxlMH15paKScCmz//uIGpYixiwj+xUy4sq56Y5jdFUTYFyzYqUCALAl126/Z3hvuT9eKl5ku5xGZW0EmqOyyqv9dh/tTBPVAd22oiTULcBigPmplMGqq0UyzZKPf3FyoKm59P6IgC0iiU+hcVXDR3/r+uI7OrO4itgaFBjh31oAZxB+YB00zo6PY3+8PfHmiU9IGHaS6dgrY5YF4evxdyzN71PLB+xqxq8glLA395WMlVc1pyqfgmwBv/OKT25PXFxmuD9WyZVsUXX+q8fEO8cafqHrNJAd2zHGI72hvtEiR2+4BmBP+Q4FVCdvp/Clx2UaaKALAOBwVHZf2FzAxaWNhn2/AmJGQ0pEJvKUKHtLtzor7jm6zm3e2T0WxYA2mn7i7GZSarWhPtH+aflsl2IPP12QKxIMUC30bHuDt8kIs1Ge46RhVUfzFIxh3rqDUlLEWoZIkU7ouU5cxZ2+mzPlpRnyQi+FO8lruYDRp5zsz7ffmOdJspMsKEOgFQjEYqmfn6eq6/wPi49nPCYLMAM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: kmemleak_scan() pluralization breaks
  ksft_kmemleak_dedup.sh scan boundary
- [Low] mm: dedup_flush() pluralization breaks ksft_kmemleak_dedup.sh
  dedup counter
--

commit 99463f30179524015b057db8b5c3a4525408b9a1
Author: Dmitry Antipov <dmantipov@yandex.ru>

mm: kmemleak: pluralize messages in dedup_flush() and kmemleak_scan()

This commit uses str_plural() to pluralize the duplicate summary message
in dedup_flush() and the per-scan leak count message in kmemleak_scan().

> diff --git a/mm/kmemleak.c b/mm/kmemleak.c
> index 09de0eb84e7fd..94ec95ccdbfdf 100644
> --- a/mm/kmemleak.c
> +++ b/mm/kmemleak.c

[ ... ]

> @@ -1900,8 +1901,8 @@ static void dedup_flush(struct xarray *dedup)
> =20
>  		print_leak_locked(object, !coalesced);
>  		if (coalesced)
> -			pr_warn("  ... and %u more object(s) with the same backtrace\n",
> -				dup - 1);
> +			pr_warn("  ... and %u more object%s with the same backtrace\n",
> +				dup - 1, str_plural(dup - 1));
>  		put_object(object);
>  		xa_erase(dedup, idx);
>  	}

[Severity: Low]
Does this break the dedup counter in
tools/testing/selftests/mm/ksft_kmemleak_dedup.sh?

The script counts coalesced summaries with grep -c
'more object(s) with the same backtrace'.  Since dedup_flush() now emits
"more object" or "more objects", dedup_lines is always 0 and the selftest
always reports that dedup had nothing to collapse.

Updating the pattern to grep -Ec 'more objects? with the same backtrace'
would match both forms.

> @@ -2199,8 +2200,8 @@ static void kmemleak_scan(void)
>  	if (new_leaks) {
>  		kmemleak_found_leaks =3D true;
> =20
> -		pr_info("%d new suspected memory leaks (see /sys/kernel/debug/kmemleak=
)\n",
> -			new_leaks);
> +		pr_info("%d new suspected memory leak%s (see /sys/kernel/debug/kmemlea=
k)\n",
> +			new_leaks, str_plural(new_leaks));
>  	}
> =20
>  }

[Severity: Medium]
Can emitting the singular "memory leak" break scan boundary detection in
tools/testing/selftests/mm/ksft_kmemleak_dedup.sh?

Its awk parser matches /kmemleak: [0-9]+ new suspected memory leaks/ to
call check_and_reset() and clear seen[].  When a scan reports one leak,
the boundary rule does not fire, so a second scan reporting the same
backtrace fails the test with a false-positive dedup regression.

Matching /kmemleak: [0-9]+ new suspected memory leaks?/ in the selftest
would handle both forms.  Documentation/dev-tools/kmemleak.rst also
documents the plural wording for this message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215124553.1662=
90-1-dmantipov@yandex.ru?part=3D1

