Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 884CE606A338
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 13:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0Bp12cg
Received: by kanga.kvack.org (Postfix)
	id 838806B05B8; Tue,  8 Dec 2026 08:46:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C2786B05B9; Tue,  8 Dec 2026 08:46:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 614566B05BA; Tue,  8 Dec 2026 08:46:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 39DD16B05B8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:46:01 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 187CB40C90
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:45:59 +0000 (UTC)
X-FDA: 85520939238.29.0954B88
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 3E8C120012
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:45:57 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B0Bp12cg;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796737557;
	b=73uIvJ9LpqGoldA6fSurjImDYX3oK8RAamM1EzoT8VRn4sFSRaZxd6WoRrx2sd+rwWkFTc
	M+4jcLyeY5GENJU1nPQlXjqLTNnZAhNIZ7E3EWmwPxoUAMb026nyUjB/l66Fs2jUPtXgLc
	hQZ5qBlA2G+bFOBCTfs94Oi/5AjH5js=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796737557;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o4qbXGZoOZ1YclVl2PM72sOYeyuSuJ9rLxFB0Jx3CsM=;
	b=jZYfvSXxD4ZCn/K3HbLRWyUpJA1wR4lCvSSTsfhrkcx3x1yf0/xI9plbmJheb7vN9KPx+x
	XHLFtKbss12lJeTAc0qgz7DYcXw0BuTkw9NDWFRoyLG6t9FBHU1ZIu6tY92mnU5+0J5vPu
	VxiaE4fZo39gGhMuRyzWZAk1ZmZfXo8=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B0Bp12cg;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8243B416B6;
	Tue,  8 Dec 2026 13:45:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C9AD1F00A06;
	Tue,  8 Dec 2026 13:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796737556;
	bh=o4qbXGZoOZ1YclVl2PM72sOYeyuSuJ9rLxFB0Jx3CsM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B0Bp12cgJySd2+KvXt16IT/W3NRl8yVGSKAuSmeyxCwhBaldlzUCHASGWL3GHCTSY
	 QpLeA9vn2bUL+bHAHjkrQ2bhTClwxaELMBxFsyfOSpL3Lg0Vd3ahUgo+BV1qmDNVT8
	 YfyqkgW7LA5h+Z3Kb0kKLa+qND41F7llT2MzGtUVxSTWgM1LSHflUsl+GF0Eb6WpsM
	 kOxAJJWx11BeyVQAQPioceWsdV7qCAefCcIS77sTtitp8dFrYSpVp5/RkovvQ9TSCd
	 ErcPLxCihp4reP/ZarYE36rHJiafD6ZBE7Lb2CA3w+SBxWQr6ZPxK5soyYef1g0Fp8
	 Ax24JHKjwb1Dw==
Message-ID: <sashiko-outbox-256663@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 09/10] stackdepot: Store compressed frames in stack
 records
Reply-To: sashiko-reviews@lists.linux.dev
To: "Matt Fleming" <matt@readmodwrite.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Marco
 Elver" <elver@google.com>
Cc: "Alexander Potapenko" <glider@google.com>, "Andrey Konovalov" <andreyknvl@gmail.com>, "Dmitry
 Vyukov" <dvyukov@google.com>, "Oscar Salvador" <osalvador@suse.de>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Hao Li" <hao.li@linux.dev>, "Christoph
 Lameter" <cl@gentwo.org>, "David Rientjes" <rientjes@google.com>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Catalin Marinas" <catalin.marinas@arm.com>, "Maarten
 Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>, "Thomas
 Zimmermann" <tzimmermann@suse.de>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Jani Nikula" <jani.nikula@intel.com>, "Jan
 Kiszka" <jan.kiszka@siemens.com>, "Kieran Bingham" <kbingham@kernel.org>, "Omar
 Sandoval" <osandov@osandov.com>, "Caleb Kan" <calebkan1106@gmail.com>, linux-mm@kvack.org, kasan-dev@googlegroups.com, dri-devel@lists.freedesktop.org, kernel-team@cloudflare.com
In-Reply-To: <20261207133807.3175503-10-matt@readmodwrite.com>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
 <20261207133807.3175503-10-matt@readmodwrite.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 13:45:54 +0000
X-Stat-Signature: mmrq7bk3xdgubtrht75iwbbusk393g5m
X-Rspam-User:
X-Rspamd-Queue-Id: 3E8C120012
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796737557-495924
X-HE-Meta: U2FsdGVkX18TItPi9ZWHNSMnPU8gcpf41tIt4/iIFCHNOXadUaDTUjh+I7qwpi+W7GUweO81DqMo7Bv286md+C26dCNHw9gghsw2rxDQMLvh6KdF5Wv0Vdr2aS3pfIU6PKxSSYAZ1mysjujmbHSb65sMDQWX7iwvSvMZbDiIyiOm11WqhysUyXgBzU5Z0Jw+gKd9/J9HCcvO+mGNrbAl+qwwD9HwbMWuOgmiWrhvfv3zC/+FSbU73fQGDs3mkK1U5OMBIgXUd7RPs5p+0vslgEbDoJ555AeYXI08NYGI1D9ZwCt+nu9qF4zr+y/9sOUhDAccES70hY6nu8kBqoPsnCZxMdaH8Ga38C4dVCBij3R46nLQWCM99grw5b6AZOrUxS121ZO5PUsaah9Pgd9xkrAiQ32c9x5LzgZHtMYej2f/Vkt4FLHm90lmI+aDXkZnrSkbtuK3bqMXp6Ycun4IPXF1jWc/7V/Z/YaHwAHmMFqIiFZ37B077J1+mEIEW4QLe/6xN5Ek6OTACM8qb35115NKe1Zr97FN8bQPboyST6DKxLUpIMS9zl5lSRtTTilBanoqe2adoYBuISPH6gV8CoeUl0p/eC/yL55vymtr9dcJquf9d9AZ0wqog1946aE9KmvJzIaLWK80K8rB9uwU+WWq6x2Stuo8sS10ExO4F4CTqPK1ZzexZkhtgunaJP9TqB9aRIaEAcWhftjb4UOilKhsuRcZtYeHgIBTXPJ8O/2t3EsgmtbN1qflT/svo5ljKIejahInmzuqT91NWBSuKgViWdIID1Ob2Ps2N+pJTxfjPbAWdqlVes84cHe037E17AAm5VEwG/pA+gvtM0CrytbNzGBaIa8xS0v+Xo+E8vF+OveYY4j33dgy2QHyUYPWhubs4N5jxmHCAGTeFfHwUDBELnC0Gexw02R9UECEbU2QsUzYEtthdFzNpueMUTi5KI4qp6vd6EqJp5q4ga6
 trMJ91En
 m90X7cGBH4bx9geFP7zgxOtPSx+bI3tLHfvUunID2UQUgCdhg/0Mob3DxrS6+/7ufddvN4W6Ke//B9x3cr6oMAZtWcncjlfc7uHAwvzMNFTkKIBTELqOnHqFAuqIH982uHDhdun3hJwS9jSmfp9yUNMvshzRZMOlG3/3MQKMwYroR8863iT3WrSt0PK9pmz1qCtRCP0sQlsC8WupVSiqFsRdN/Lwb4C0quJJnAwKGimub0qNyqs1DDoW4jFkEh0/8gaMV6sGx23zrJEJlUVZV+zbj/EG3GnZ1zHTe20peOsOUzsMjVU0OzsmfPmvlPcTx+vOA6Wm3j10rww0VMXP4mOR9CG8o0X/Hz1Yn5LBkF0YgpAii6D7ZO2bMdncSDWFJbXDHxXk7eL9tR5vXMVbdJ9/GlEbjogGNCRsDEN3ScpSW3ojRDd7QT+4OCw5ALLKp9ixwucLEpSmjUhPOPKupx3Qdg9zliJhDXvPAs7HG22nyMISVV+ltq0mitU/ebynNgd+Fz+rWGDeb6+8D+QRhJZqcRjFyrpQgBf3yXJyViou/+Syo3UxK2zB63onWhuS3wnl7LONAhmnYIahZWspWnLiJsZnEZEewv48Qp6Gqu9iwBf0oKGRoGPbLKpGj9z/MUqNI2TKGxjSgVccCfuwHGchJIS90SdqJtgT7N9zY55MnwXNGd2cfXRR0MTOurLgTT8Ot21iJ2mOEuv4kHV1iV0q1KdnMAC3gDq2SabxENN9IJMTYfAeKN/ktQ826dZRGipRB0sGU7krbyO6rWX3w2iPFmSUcQLiM17a6JIxJ3hhxAWb/WeEEIoBicNgmki/RnTmog5zm2C0a0DA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] stackdepot: kunit synthetic frames can collide with IRQ entry
  text
--

commit fb2073d9f7b37dd218e7d4b27f4e4ed01aca59ef
Author: Matt Fleming <mfleming@cloudflare.com>

stackdepot: Store compressed frames in stack records

This commit compresses persistent stack depot records on 64-bit kernels by
storing frames within +/-2 GiB of _stext as signed 32-bit offsets, and adds
KUnit tests covering the compression logic.

> diff --git a/lib/tests/stackdepot_kunit.c b/lib/tests/stackdepot_kunit.c
> index 70e787e64b3c5..23f55cc42717b 100644
> --- a/lib/tests/stackdepot_kunit.c
> +++ b/lib/tests/stackdepot_kunit.c

[ ... ]

> @@ -59,6 +62,124 @@ static void stackdepot_fetch_into_rejects_missing_sta=
ck(struct kunit *test)
>  	KUNIT_EXPECT_EQ(test, nr_entries, 0U);
>  }
> =20
> +#ifdef CONFIG_64BIT
> +#define STACKDEPOT_TEST_COMPRESSED
> +
> +/* Return a distinct compressible frame for each @i. */
> +static unsigned long stackdepot_compressible_frame(unsigned int i)
> +{
> +	return (unsigned long)_stext + 0x1000UL * (i + 1);
> +}

[Severity: Low]
Can these synthetic frames past _stext collide with IRQ entry text?

stack_depot_save() unconditionally calls filter_irq_stacks(), which truncat=
es
traces at the first frame matching in_irqentry_text().  Because these posit=
ive
offsets (including 0x123456 in stackdepot_compression_range()) fall a few M=
iB
past _stext, a frame can land in __irqentry_text or __softirqentry_text.

When a non-final frame lands there, as is most likely across the 40-page sp=
an
in stackdepot_snprint_matches_stack_trace(), stack_depot_save() silently
truncates the trace.  That causes layout-dependent KUnit failures and leaves
trailing elements of fetched[] uninitialized before comparison.

Using negative offsets below _stext (still within the signed 32-bit
compressible range) would avoid colliding with kernel text sections.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207133807.3175=
503-1-matt@readmodwrite.com?part=3D9

