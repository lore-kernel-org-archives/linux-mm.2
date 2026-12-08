Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4B89C606A335
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 13:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kK6kDbEl
Received: by kanga.kvack.org (Postfix)
	id 614DD6B05B5; Tue,  8 Dec 2026 08:45:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 59E736B05B7; Tue,  8 Dec 2026 08:45:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 466226B05B8; Tue,  8 Dec 2026 08:45:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 251586B05B5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:45:56 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 8AA151A0B83
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:45:55 +0000 (UTC)
X-FDA: 85520939070.19.1FEC50C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id D5BE61C0002
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:45:53 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kK6kDbEl;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796737554;
	b=phzEb+3KTC6iL1DrD7oeE//QbXYFg9+SU5AMs1tMJzb3JuYWzMAussIdZgIX8mO0cjq95w
	CZAPrsABnyICraYAPvtckFNdhHq1GzcD2R2emeDDCwOSn0XXI2IlUw1vXfI9cKKQLZ5jU9
	XYkhU3jbQ/dxHbztrvQgUY/0wNu5f28=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796737554;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HwKlNWVXp1hvNkidn5gI3pWxZyXnUx4dgFCNH1siElY=;
	b=USy9a4/0LgDhtjS9NWOlU/0Ycj2nX7/iFA5+iM5ivBb4LsnGIe8gw8meatyMmECDdFcLHi
	RAg950lvz04HDIporH9Djm5FZ6yMP6JOdlICVjMBGq/gpPdvgdHNh4r/hp8b3ds6w/oYK+
	MH5d1m4G/BLmG0H7oSuWgWIJBbQk18g=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kK6kDbEl;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3B25C61FC0;
	Tue,  8 Dec 2026 13:45:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD6EC1F0092B;
	Tue,  8 Dec 2026 13:45:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796737552;
	bh=HwKlNWVXp1hvNkidn5gI3pWxZyXnUx4dgFCNH1siElY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kK6kDbElP0tqnloS+bseMxvECRPWG94gvrLY4v+oifcrWRISKfzZYubqHRKG9iRzZ
	 jbH6wTF9NEVDmBG/Whl9eVUaN+L26KW2nYtR5FR92pZw4mUl3WfZv1L1+R2Sh1rAqb
	 /d39UGS1bBmx48FX/f/13jmvouNocgKy/HwwisHqAzt5H1/8jpV9fG4cQz6NXHnZG6
	 X4IzWYsBtH7c1ppoFKCIPL92nLDk2fpPQ2bnGWVgPLU6AjLwAte+M3VGLkRD5q73ov
	 3/Df3CQN/cpiSaLhrkFdU+NVS38YyITGo6ukTyZyquJvqqHIPFcImwvn4RJHyPFeWl
	 G93NrdXks7+lg==
Message-ID: <sashiko-outbox-256656@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 02/10] stackdepot: add caller-owned stack trace
 fetching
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
In-Reply-To: <20261207133807.3175503-3-matt@readmodwrite.com>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
 <20261207133807.3175503-3-matt@readmodwrite.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 13:45:51 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: D5BE61C0002
X-Rspam-User:
X-Stat-Signature: qzjp9ki3919ft99bgcaxjnngihdmbmj8
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796737553-518831
X-HE-Meta: U2FsdGVkX19/Yxe/fGBWOh0Bpk/ZH1hdnHic+bSClUVlIFOTlfHZ2Voev4Y8vo5jtJZrdiw3DQ8sDubaafGwY9iJT2R0VFD+z3uHQaFCS2jAPjXcXMyuc/QMt3VKYF4FO2fM4l/37SQHBuHh9hpZxGTGfNA2kusg2OMO6lDp0xx4N4B7uEE0KS/yDphA3KiQLuCzfvYblkzz3EqwtGYwarxICidgZ+h5FT8RHWXSr82ZgoXiNeRNq0fZR6QwCWspHvde5lDKZT/YaO5mY/WqSr3gut6mowND2581HIG3pCBnhzSR6thO5qw/NrFKmbyZF6wpZ5ZPRQZ8Ozu3NvqmSxqpPEMRFRjKN7Dcp0AIlCDCOxq3DQEJwBhjHpJpebUaQRC7dyWUBP0b41rldLZRzQnQwEb4p5dFHK5ibe/V+WOY/g4RpHDcSwKiwqTtv1ECTonFepf5e5gstDznL5Avs83dQPocz/3QrwjpLBhj/xM/fhvmHYFOE2OBOJewXu2xcf1Fuks6lZ1zYtK3K+ounQJX92tHxI8AzURZWqRgRBGrLo0wnaLdMTAYd2p2gA4YoQ+qFNxHePHVsk1r4QKn0jPw7S0b0qsXttvfXpbKKoBhHZkn2yS/lryB9Lt5H0BvIKNQa8mc96hnnJ50w7ph6F4Bb3DXtUyRwjbQrSHsa+C0bBStrA03riYdrHCh1pEiFtxMehq4pvcXiAwTRFUwFvB+dPUi4r93xTZEQMt7UvKxLAqABcyaQ/NCvJn0uffFf2r2gJh7p+NZv38XS2QC2HEQqst/mGioQKV1A1kplCpNuO0skbI628p84u6p3aB94qupvya8reVXpixQHA9iQ8z9/aOzZPainwVWrs17M+G76EK/uCYVfzZ0/yvVFONP/ZfaGahPEgW42t4Mv7bYlNU6NAy1PdvlyhksNSeQPiQHc49WYpSyicYSb2E5iuHZU4qTtH4Rrfvdfd6dz+b
 AH0mVCaq
 9wUyUEpi+VJ+OVjT3CM9DiCAIryl/bwQSXP5IrM21YJUsiT6VYCatk7OrFWRKv2WWTLITB1z29/BFBNulm1E00PLnw8mczad5pHl45Aiy1F04V/gX3GGDYHspgglBsOfnuFZXK0YWzTE7GJkm2uccKb8BAdbR8cabAfxJc0Zfns7YrML0dAjzrLM9ArdPnwt0ZOgAqYimU/dl6K2Me9R8QXz132txwulfFnWUrXA7eJIKTVqrg5eatmLgdoXprZr5hrpDjfc/Tvf8Sn/9Yu8YUCtluNctECDKLL4Heb2vUmgKKPRIMbUbUgMujx72+2YDtxA++CeYKDe2Dsc9f8w8Y/FzODJKfAe06GJprQQ7dRRUxnRg1YIS/c1M4kazE+hl0Prtr9nTKkz9CXDhXEF0N3+/VYOd8HYvO1DxRVHSj8TqneltHrRI1+ywafNBJem6KtwQW25GgtrbHeNgWCCHDTPNSAyMHyXu8mqPBm/QlSZE5f5pQASXPx3YytO3lRl1s6/vsBT4M7NRy8XDmwTtUyoXsRz4EPI6wUzT9QyrCeCPSIMI0ShSjXyrC5KtUA/CLxNi48sP5gqSFDcazX/Lr79zfZu1vggBaczl+Ep3AZuNEkdw2FV4HEIl0ZGVFjv+d7S4WPwBWvZpAEz6jIowvKjvyGKxTvTQ3NSd5dfgyAWvZYxnWQh2JXvb3J2upRN8IkMlindSFDV37u8E3HJx8nGxrxvmYbLnF8sawSJ3OutVjWssLTxRrdMNDb13oTvV28P2L++MJOBe4krTzQ6qMx0PyswHkUqY6yp3+lNb2H6MhV8aMakQSVsjAvn6KbGJ37we2ToFzk0oVFE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] lib/tests: stackdepot_fetch_into_roundtrip() fails when depot is
  disabled
--

commit a8f7ca2bfcc6bf3164e4e4f3c0de22e3906ce07f
Author: Caleb Kan <ckan@cloudflare.com>

stackdepot: add caller-owned stack trace fetching

This commit adds stack_depot_fetch_into() to copy a stored stack trace
into a caller-owned buffer and introduces built-in KUnit tests for it.

> diff --git a/lib/tests/stackdepot_kunit.c b/lib/tests/stackdepot_kunit.c
> new file mode 100644
> index 0000000000000..c82fd5aef9a73
> --- /dev/null
> +++ b/lib/tests/stackdepot_kunit.c

[ ... ]

> +static void stackdepot_fetch_into_roundtrip(struct kunit *test)
> +{

[ ... ]

> +	KUNIT_ASSERT_EQ(test, stack_depot_init(), 0);
> +
> +	handle =3D stack_depot_save(entries, ARRAY_SIZE(entries), GFP_KERNEL);
> +	KUNIT_ASSERT_NE(test, handle, (depot_stack_handle_t)0);

[Severity: Low]
Does stackdepot_fetch_into_roundtrip() fail spuriously when stack depot is
disabled?

When booted with stack_depot_disable=3Don, stack_depot_init() still returns=
 0
because it exits early on stack_depot_disabled, while stack_depot_save()
returns 0 and trips KUNIT_ASSERT_NE().  Should this test skip via
kunit_skip() when stack depot is disabled?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207133807.3175=
503-1-matt@readmodwrite.com?part=3D2

