Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 975D6606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:04:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdmIrSWl
Received: by kanga.kvack.org (Postfix)
	id 770CA6B0646; Thu, 17 Dec 2026 16:04:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 720F66B0648; Thu, 17 Dec 2026 16:04:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 65F356B0649; Thu, 17 Dec 2026 16:04:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 458D36B0646
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:04:13 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CCB5D804B9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:04:12 +0000 (UTC)
X-FDA: 85554702744.18.911330F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 19491140018
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:04:10 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WdmIrSWl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797541451;
	b=7ta5bBbuOOfVdq7TXWbgOVETETPWhudKE2W3DYZ5SHBag8zzKSpbioWBziSnnGn8GDr+zN
	h5fsE7+SztjO6lw6rQ0hbitEA+mMeic079P3GuyeVs8Zg4MeKdi9A+NDucx1puomzbV9xz
	ZTKZSu/V1AAtBEdJ32pgVRUe3DSt3wk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541451;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ncnMaMv7j0Ppf813APsx2OzNQTNuVc4wKUhSy1ZYmF0=;
	b=adjENHh+k6f6G02/viz2e1PtZ9kAIlJvihzXCAJIYaK7JkDrPfi8b8Jgvb/XcKqud+Mj7w
	98ZjbiYNzcrVP55j2SC9N8unU0UASdiLSSQcTeLaI4w/cfllczdEA0dXbSZWVcYbdYz6KU
	i9MTERQlq6+gqCrIiphIqv6JPawA41U=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WdmIrSWl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 919A060CBC;
	Thu, 17 Dec 2026 21:04:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B1A61F000D9;
	Thu, 17 Dec 2026 21:04:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797541450;
	bh=ncnMaMv7j0Ppf813APsx2OzNQTNuVc4wKUhSy1ZYmF0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WdmIrSWlZAO701sofuqioL9j1Tuyz1FNZmu5nC9fEjCD35w/a45vT2WNrgjlQZK3g
	 CjctiOp8iW19w4Yn7l/DdCeAvghp6LqoriWuxvIze1rzU4dZuZhHgWrAoRwheOarj7
	 jbmCC5RIf+bPITLhOJNhhCEl9BsV/Eo1kOEuuZONg6rnLl8KtLKG8RAs5klv7jgDzE
	 m4YESR/GYeAS/8rlibwBWub5Xk5HrDDj3p98s0OEzl+8eaLQvBMMJel6Mx79SwGXzK
	 DSQUSXO2o08cvHk1puzfrmeh86UQrt6QUqkpoY5SPT4aAOXTa9eoNsjBEJSliBhiMi
	 CqK5vBydy5kjw==
Message-ID: <sashiko-outbox-276216@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] mm/damon: reject empty and inverted report ranges
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ravi Jonnalagadda" <ravis.opensrc@gmail.com>, sj@kernel.org, akpm@linux-foundation.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261217205845.42772-3-ravis.opensrc@gmail.com>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com>
 <20261217205845.42772-3-ravis.opensrc@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:04:09 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: nb1x1apnkxct6b3jjpjc7rz7ry8fjpc4
X-Rspamd-Queue-Id: 19491140018
X-HE-Tag: 1797541450-233591
X-HE-Meta: U2FsdGVkX18CK0dHfdrg7XhId1qJjARIDYg2+q/8Ao7l1TtUZoOx/iTGdTs8eo4Bar29x28eQhc3UCqTHV4UwwEkuHg3gj4oRDJiN5d4Pk4kw/4EPzavSXmcQqTwMJJVP4ApOOaP+xdKXmIbxGaHFV8mc8Dx1JWLgZmfKcnnoEdr5CscQcpkbBdkCGj2/yJgDPRuTZSmz7LC3Up8ENt1cUzOZtjQxPLSFx6wOmSTNAEDcxDfwJieiK14hdMaF9hu/FKZh4QoHyOWX132JvFUaNDhHUiySSZ7ikWHvokTdlKS4ohSFAB8zRFw82eKxKeVdkWDaA/cQ955EkThJjDgLCfCphhVy0p+JYnH9En09wtajinKOaQ2fjNyCEV69EnSgCjRy1KJEVAlBRl4PxfVtLlyNgmz1NEumlubyrA9czVQRCyIS12cspwAezSWXcGSfi1+13y7ZhgXxB9gkffp1SXIdQ+L25J+JK6c30EiPgzdSoGaG1aZ0FUv0A11E6BSf7v5sqykzQJYqZGBFsnOeSZn6b6ec3n42nDpu9VWsIEuL4Bu9AMZd8jryi6RBsJdI0NiFmXvMoSA8jIH0D9dL31amWZGMR+la9rouvrf6LqyyuYZeY2fp+EL7oGOgOKmiI/HOEh78/vtIpy0j9csaoRAlXd3qHAZqkMyylgTNSCvcXIHd65f0xdzopTXJADfuviFTaXN+5z+Cid4kDhEV2DYBe9iRprZzvbT98VyWpegm3DzBfo4/hepXfpR6/+LDv1/uMurdWNcEhKZ88fy9erDtrJre6adap1ySBgWG3Se0cpuc7aRa3xElDTjt1sZmNZq9HoDjcz6r6+LM6xSnSGc9aE0vlOLAjIY/J7k5YniQ6uslT7f0HwjiYZYxM2ojQXh6AmCM1j+7rq7uQSEpT+m59vxtjqfZaQDYzTRSro4DBpIFFeVFTmImO1hWH1RvOZkTu8UkaI+AU4hjD1
 nhplk08o
 YBT66JM3Aywd5yaQ338ZUiLE4Mxtx0aRTXdaLMKAylMcCQfpo1wZSaZ3uDBTmjgFk8g+uXdMfEe0T/oGDCMsjFXOYlOYlbRV+I7u7bujn7GpZUBIl/cKggW31k87uzSSrCu5Nfu6LpJgSe8LMtoXVqrPCHXpSKtyVWmwJNQvSgr6L2EEavkGyujyj4GePk1KouDK7hqsr4Dnon/ciCaNxax5N64bT3+UzYxP4A5dYr6hTurbGuMJOZZn/RHgBESRrEFUiCWZR+lsDPDTPJEkrh/8ct2hLFEYxGj0/JYU4QanSRsJE0WeRiFcqe7F7e+uGOolxgUADLR9oEySSgMdNDnWu+lkHQstT/fy04n0m8GGOa5NyeYqkdtr8up3ckYDnqxw9ToRYF04fgxMsZQy+8u91xFDqb0Y5R+8NYlyV3saPuNPEhE3qhpIw7AVPkI2+maMl9N8Xj0jsdtU7vQbRiv1NxGN0BZxlFJzng1SVlVOHhGSwaxt2pKyMifkQ1BwLqD6qDKu7Q/ykRQyhxwC/Mu/U8GUycQ8KCqU9swChlaflRCRYSN/EuoFKKALpWyxs11by4OCu6RwKgeCVhHYJARVz2eIZK5k9W2WDgA3dXFU6NCQqMJ+y7Yrwpil0HWWHIfxlsGsppQfbd6rBvlotXHH2ngnXXv0ee2ST94OSAx5GZcBo3GJOs+L+VSBy1mHGx6SEzVyZe3x1gHuILMvitwD/blbzVQAI+DK3OghGV1BThsaXPkDirnYTG9VcCitXFQPEHa/guTwx/TgKRiltX6Xn2hr+hzZ4GFpJu/Rq/ZjIZr09pjnEtErmeqJING7FMVNkfpvcUoEAzVw63BA8ENVLFQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/damon: missing Fixes trailer for damon_submit_report() bug
  fix
--

commit a455e0e760b45d1fa9ed5b94c8d994ceb4bbe579
Author: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

> mm/damon: reject empty and inverted report ranges
>
> Report submission accepts ranges whose end is not greater than their
> start.  These do not describe a nonempty interval, yet consume queue
> entries.  The manual sysfs producer does not validate their ordering.
>
> Reject such reports with -EINVAL before stamping their time or taking
> the queue lock.  A range starting at zero with a greater end remains
> valid; this check does not validate physical address resolution.
>
> Update the DAMON sysfs selftest so submitting from an untouched [0, 0)
> producer, an equal [start, start) range, or an inverted range is
> expected to fail, and verify submission succeeds once addr_start <
> addr_end is set.
>
> Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

[Severity: Low]
This looks like a bug fix for damon_submit_report() accepting empty and
inverted address ranges.  Should this include:

  Fixes: 00ddb525d45b ("mm/damon/core: introduce damon_submit_report()")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217205845.4277=
2-1-ravis.opensrc@gmail.com?part=3D2

