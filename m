Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D109606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 04:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V5gszHtT
Received: by kanga.kvack.org (Postfix)
	id 76CDE6B05B2; Tue, 22 Dec 2026 23:56:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 71DB06B05B3; Tue, 22 Dec 2026 23:56:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 632256B05B4; Tue, 22 Dec 2026 23:56:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 416C56B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 23:56:39 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A310FA8772
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 04:56:38 +0000 (UTC)
X-FDA: 85574037276.26.09A7B79
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id E6DD0160013
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 04:56:36 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=V5gszHtT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798001797;
	b=tmxd/08TH76ZN3KDSW5CdN38pzbbNi9yWkUVL5oUxAy8dpSmYVW1rhLezZoMEkRQaQfbAm
	tOAQzVw33EXPCjydoh8njSZgAKD07CJdVIYNn01Q1KK1hts9MAx4GSKV4DvLu4igbg4pX3
	v+z5HRx3PpZh1UzvPJuq9I4omJKcO0I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798001797;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Rfn2RAUvHp9TsiPrzXH6YWxhgwILyVKYKPRVVvY5yPY=;
	b=FieKzEr2rF6Ds7IbaPsI+1xzfGx3okpyw9JK6Ou5K5BD5pY9RkwkwMBxzcYI9uinPTqxuV
	lr95kc42pZNv04AkUdFWsrTmwgRyOMQwVVvPYYs/RqrcCxh2uypLNL4f5V9rbjp0/QzwIV
	d23T5yiRKyoVXyLBCuEP/xuAvfQ5K3c=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=V5gszHtT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7743B600E7;
	Wed, 23 Dec 2026 04:56:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F14F21F000D9;
	Wed, 23 Dec 2026 04:56:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001796;
	bh=Rfn2RAUvHp9TsiPrzXH6YWxhgwILyVKYKPRVVvY5yPY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V5gszHtTHbdZmFz6p71acLBu8et0BePigX5bp2bhTKcIy1sFNYIA92ODVHJ67p0aW
	 gaLch09WJAeUrz+1i6iXLNI2+ZZJhsYaxEahCWA/IXJaUj1WSYvmQ1Lqsw7pKiNPzE
	 a45Il29lVjMpimvmdt5+BbYKkrE0j2m51FPHVKLHu4zM7TLnoQNgGANslm8V9gFT5C
	 ZitfuRIj1hS9i/T7f5WtqF+m7qd/Znm1QJPe4+briWISwUypwDrsuwn7vWbd73y5Qt
	 tZ8fFlVMlpCCqEk5JaQQqkgD6tP8ZlzHFMZUvvE1vVevhvNxprbv+BaqBVIVKSCkqY
	 OwF4OeWwmqAlA==
Message-ID: <sashiko-outbox-285545@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tools/mm: page_owner_sort: keep timestamps for
 secondary sort keys
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?55m95pme?= <baixi010011@gmail.com>, vbabka@kernel.org, hannes@cmpxchg.org
Cc: linux-mm@kvack.org, akpm@linux-foundation.org
In-Reply-To: <20261222045459.1254-1-baixi010011@gmail.com>
References: <20261222045459.1254-1-baixi010011@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 04:56:35 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E6DD0160013
X-Stat-Signature: izb1i9yxtdeu8nk3qbg5j1zsqa38dg97
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798001796-770965
X-HE-Meta: U2FsdGVkX1/yoB8kCecjh5ecIWsIQ2BDNQDNqeLjI3Fvo8p7+IWu0NviJ+egz2giPEj/TcAeJJmlzAppM0gHcfegaYa5BbKEpoThkMNGYCI9bT4jqRUUYIJ6GpjK9GDC+k7MNWISEBzitTgF61mlfsN0Nc8Z2td6j9B0QlPZmpNy5unczAd5iZp2w1G+kHP8H4P3X77iLcQ2RH8FyCNSxOtgPEFrTU6gpIOHys5D2AmYIqRupTbWFnnq4UMvQLRorVpy31/1A5au3r+0cCouOyPJU2myuG9OMaqr42D9zoT6vFxLqYB+aWv6coSZuru2p7Z+IKjtqCxfFCa9lw067ikFj89b/XyE5ShHrwfD02DjSGK1hV0E84JrE998ek6gSv5bK9reMArvKkPlGkF2Yr3uVe7WZLoJ0G3kOTO5ceRGBETSxCIe5N8orPU8/vJF7jFs5+wPrBWLhCcFUIoQuavhZNXQQK7QKXVnZNpy17B5pgjkONYitCz39bMfFHHdXms7xRXAvZaZqujZTYTJY93/KsKisf/uIVd8vF/Y3oT1/vUyQhOCl8am/rwKQbPkSCspqer1YaAszhrNXx+87QbaMuRY5AKaZkMARqIO+bckqLazpd/foN9+M6udm2fm9FKRcdM2JMMbQy2copEs/wch8acloqOX19nzd2kf6IvqpslFUoe8gX8OI/9Se9IEA4WXBFXr4KrQmnc88T2L+RWNXUqMrpZ/cART2De8YL6TPugXMxqy4boPLiz4qG++0uAl2KFnQ4je+3CXoT8czl6oBgKT4ZLOpXJmLaei0A9J/aq525uHo2VA3b8tCaojeXrmA3rvniLADo2SluwPvpNba6faYmRvQZQ4le0u/spSEwzjmSNudI6vYm9cSDxiXfjBVaTrfA1jWDfMBHTDy8A5DjUvUwHJOSyxv41T07LfTqn63uMQIO7y+FsVvUd4DyBjKR75Oqg7ElHS16s
 7eMYXWZU
 lXIZplrQYq81kjnHhGdqa3jKYiP7cmC+J9xNWzeeivkWExefGvKWQrfexwsczttM1/28IaU3DxzqLQhAm8xPkxlPLOHdVHI5anWhv0mI0PdKL00IORO6me352gYmX8OmjH0X8TGX5j9ncjftc9XCRwDo4y5B1YTgohwCfhJtc7Dtyp2izP+D0D8TKU9UcohRKODt7wUQSds3fPm6gQlLPoNgu9OJm/4lFm5UBbd4YEVWlzSFD7fsbVsnzbQSdA0hizzNOIrzuPPKn6EjH9kvPEwm8KZohQhQ5jfJxAcZVH0H0HOZazwM9n0M0nVf4QEuHnFzUPgEWg67mPMS/fntUW3VxN/B29CQc5RFYQU95gOnJuBt5KtWoiH0H1Qd+YHLF+tpfHDcnUtefQzIJOjoSPhimpBhzKvNtNO9g+KQBhf4bLqp8KF8qBNtH15Q8T+LvjQIVkDiwpmRRA3XERtbAfxG1YvexA/nASAgMnh5TP5xkwViF4YMTq9m719JfPvA/ZX1Q0FQlGuojaSgc2TlpIKxOheJr7Fddy6Bof3XzLwQBnXalReLRs3lrzvpqkXXWKBDIxXeXaUx7wteJ4WAfjeU4J5X0R/xQ7/GI2clTdhe4HdN51rohEx6j7tlNcikuDcyW5MIRQ6h0kqvGQuQnk5G94Y0N3YFaJxKINbRdyWhkLMSZyi2bR7at0NHZNzvS7GhfGD6li0RfR+Sx1aD3TUtZGRpleajd2y5THkLKBopkbSq0DbumYTBzp8Il9WfODMh9R59B4cqQKFxzmZNUWvXMXp1tRZU7G1/CAUsZRV+vCIigOBRbgm1c+Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tools/mm: keep_ts breaks compare_txt() sorting before
  compare_ts()
--

commit b7e93b93f04d347eb6caccc028edcfeceefa0255
Author: =E7=99=BD=E6=99=9E <baixi010011@gmail.com>

tools/mm: page_owner_sort: keep timestamps for secondary sort keys

This commit checks whether compare_ts appears anywhere in sc.cmps and skips
stripping timestamps from list[i].txt in add_list() when it does, so default
culling preserves timestamps for secondary sort keys.

> diff --git a/tools/mm/page_owner_sort.c b/tools/mm/page_owner_sort.c
> index 6c2ac5d9dc4b6..1ac093eb632c7 100644
> --- a/tools/mm/page_owner_sort.c
> +++ b/tools/mm/page_owner_sort.c

[ ... ]

> @@ -589,9 +590,8 @@ static bool add_list(char *buf, int len, char *ext_bu=
f)
>  		return false;
>  	}
>  	memcpy(list[list_size].txt, buf, len);
> -	if (sc.cmps[0] !=3D compare_ts) {
> +	if (!sc.keep_ts)
>  		len =3D remove_pattern(&ts_nsec_pattern, list[list_size].txt, len);
> -	}
>  	list[list_size].txt[len] =3D 0;
>  	list[list_size].len =3D len;
>  	list[list_size].num =3D 1;
> @@ -925,6 +925,14 @@ int main(int argc, char **argv)
>  		exit(1);
>  	}
> =20
> +	/* Default culling must preserve timestamps used as tie-breakers. */
> +	for (i =3D 0; i < sc.size; i++) {
> +		if (sc.cmps[i] =3D=3D compare_ts) {
> +			sc.keep_ts =3D true;
> +			break;
> +		}
> +	}
> +
>  	fin =3D fopen(argv[optind], "r");
>  	if (!fin) {
>  		usage();

[Severity: Low]
Does setting sc.keep_ts unconditionally whenever compare_ts is in sc.cmps
break compare_txt() when txt precedes alloc_ts, such as with --sort=3Dtxt,a=
t?

With sc.keep_ts set, add_list() leaves the raw ASCII timestamp on line one
of list[i].txt ahead of the stacktrace.  Because compare_txt() compares
list[i].txt with strcmp(), records with identical headers diverge on the
timestamp digits before reaching the stacktrace or compare_ts().

As a result, --sort=3Dtxt,at sorts 1000 ns before 900 ns instead of in nume=
ric
order, and --sort=3Dtxt,-at ignores the descending sign.  This also regress=
es
explicit culling such as --cull=3Dst --sort=3Dtxt,at, where default culling=
 does
not run and list[i].txt is not printed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222045459.1254=
-1-baixi010011@gmail.com?part=3D1

