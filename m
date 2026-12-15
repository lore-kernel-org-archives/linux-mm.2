Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B0A5606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 02:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mbmJiYJa
Received: by kanga.kvack.org (Postfix)
	id C39666B05C2; Mon, 14 Dec 2026 21:59:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C0FBC6B05C3; Mon, 14 Dec 2026 21:59:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AD7B46B05C4; Mon, 14 Dec 2026 21:59:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5E16C6B05C2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:59:06 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B0DFA1A059F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:59:04 +0000 (UTC)
X-FDA: 85544710608.25.C8E4F6D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 166B31C0010
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:59:02 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mbmJiYJa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797303543;
	b=rAnZ1hW+0jxQHnkpv+4oNR43ceJ8D3Y4btkW2/rKMov8BKiCF152zsBS5E8v5JlVys4OR9
	iZyT1IiQRaQu66qrFMrl+jfqbRtyC6CCShbyVQUc1K4SaU+Df7p7LUN1LHSXNCfwYga00V
	jd+cPLenA/2Y3+J+QaQCtif2iFIPhYs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797303543;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Rr7hNqd4N6K5DORJlv40LCDGCQ0FHcedeYb0pAEe84w=;
	b=i8o1p5PB7RcGzujhHUyTB3DAzQNVqOuPL+kOZUiTpMUedb0002UZN6QbmiNf0MWnQPh4q4
	bx3Pyy2lTTWvyTFHvREhmerCMIAPE/QwkCfOVV3BzmHfKtd1IdJafUDaGagjtHUV3vSDv4
	RB0Mq8Eq533Ql8hIUfA1pLziD2ouXRI=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mbmJiYJa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A42F4618C1;
	Tue, 15 Dec 2026 02:59:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17BC51F00936;
	Tue, 15 Dec 2026 02:59:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303542;
	bh=Rr7hNqd4N6K5DORJlv40LCDGCQ0FHcedeYb0pAEe84w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mbmJiYJaKElRD+xGDYuW/JbZQiaxptwjAGZYaHopP7y5sMFRRkwoxOTyyE0m+qr/n
	 DiuIfpzcQGU2oeKF02P6gJFSlR+RgMg1yrfeT1TWEcqII4scKazrIgyCCswdBLDW3+
	 TnN5SOFa8kkRFGy6pdsNLUfzqE6NimEYrMtsL3eXfwJIRTIQOg5sh+lONN4HfUunIE
	 vfglWJm54CXN8DN1JCxUc59AAJhk2UboytkbPqcWVYjSqdzI2F+4F5barpFNVVP1Ad
	 +qGemfiur/Hg1IgfEnUsiKS10IWcDO7XCfB6NWwjro+waGVAYspAMr+zrOThD9DGwD
	 Kes7MjRvanImA==
Message-ID: <sashiko-outbox-269868@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 18/21] selftests/mm: add unallocate-to-reserve
 HugeTLB test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ackerley Tng" <ackerleytng@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Shuah Khan" <shuah@kernel.org>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>
Cc: linux-mm@kvack.org, "Aveline Noir" <jm5905938@gmail.com>, "Chris Mason" <mason@kernel.org>, "David
 Carlier" <devnexen@gmail.com>, "Gregory Price" <gourry@gourry.net>, "Hanxiang
 Xu" <xuhx@hust.edu.cn>, "Hongfu Li" <lihongfu@kylinos.cn>, "Jianyue Wu" <wujianyue000@gmail.com>, "Jinmeng
 Zhou" <zhoujinmeng@bytedance.com>, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, "Josef
 Bacik" <josef@toxicpanda.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Kaitao
 Cheng" <kaitao.cheng@linux.dev>, "Karl Mehltretter" <kmehltretter@gmail.com>, "Lance
 Yang" <lance.yang@linux.dev>, "Lisa Wang" <wyihan@google.com>, "Usama Arif" <usama.arif@linux.dev>, "Wupeng
 Ma" <mawupeng1@huawei.com>, "Zhao Li" <enderaoelyther@gmail.com>
In-Reply-To: <20261213-hugetlb-accounting-v1-18-643564f4f9c6@google.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
 <20261213-hugetlb-accounting-v1-18-643564f4f9c6@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 02:59:00 +0000
X-Stat-Signature: eyt6grxuba4dswqs36xd3ejdukqaetg3
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 166B31C0010
X-HE-Tag: 1797303542-851874
X-HE-Meta: U2FsdGVkX19e5evh6Yx5vP1SUdFS2LRHuxNf9k3tgmi08r1qPpkbecT/DTgQgurLNHBIt6Qq/4HQosg8s4jWTn+z3GSe/Zptb1xpNoxGTjQDhIml/v33m5nPtal4wI47Mva1UNqocl3J3YEeuIsnHrm8Lj12JVnq5SxC7lmhmTNRNHaXB/gI5+WIsoafAvkHtF7wWUxtydAF5OuEgqtSZn/pg3ilLBP/clRqNKC1MTtLB2qwcZ8f+HgYD7Owafh/eelMmolOIA1zFzL+B7yQX/vPVUorC78iu5VbuG3uAhCKvtd24ex2R720jICW1Avy606GfN27k0NhoyX9RLq98ketUwqh1ciOSVGcsgPj5noJSG9S7IT2YL2NT7nE/VvxcV48cPa888GZygUldbKx1gYKMHTWzJ+de7ZZ2kjLhKSVVNAuFOdI3l2KoSTB8ewMcRF7puq6C4gA8PQbzjDFYWktnk+I/jpDwvmxVL4bjhTFjtIqI36QBXrjcknnm/qPwmecniqNU7Bpi5UgfpwO/MJnoMOgbVsDkcFYRcGAsXkeM60FY9X6JHGfgeevH3zUX1nTRy42JJv1561ecMoyJbv381/nsbEWIl1U/iFtiIcEAlMwrbYXR1hUh+qYbc2yDMc7OCX5dzmmzxzC1vHfZjuv9bJ57I1u7gk6xWsPwxMJrQSvFLqPQE1XdQGqaT0BzK38Eyo/nolmCrAeN5ZXimiFW7PGLvI7av+raSvmg41vBwN8Gr0gS7UB7nI7XQLmH6AfT+MQEhNpqI1afvPtWlFYMA7zU3b6EFm9RAhG1ogo5b3CXiQyp5kQiO8iYxLDNSQ6aW7iAn/xbpzVRbHYSv00ZCvAdBxlRhq0m2TaFKjfm+ELl7+4yv+mEjsMlmlv4rzx7Mot5X8+/ugoXt6hRYAX+LFFrLMNIUedKXhrmTvMbCmNunk+lsHpdXeOrhp26yjLtUdBmA6YR4/bWed
 pHRgSNqv
 S7lHAghUoIhOV00BbFyYf9NcFsscFsJyG55/EDn5jxbSfXUnKMxqtolTRUFqAl6ub0gknn4bkEYo0XpbZMKFT+9Bjt/2ESrBh33SyoYF0GNOzDFHMbKbfYIJyNLDywkothyG+w3QapIpa4/OzzeMSYuZ8JY+hG5C7KzvZlE+2VQ2cmEt94OeRfAxpqLbOVZpLCRrFxE/4E9SJf0gDp1prKMnyHm2TY2inoYiLuh8zRm8u6LH8+K0Ei5nG138Tc6OBS39UqVZZji10ScTbqauEYQ1fdDM0QhJofstimUh31ouFB+kYTibr19HS0fHM0OMfNaEc6PK83v5+wJVUoCw3EgDNCYXXrVjlBuo410tRdVDjunrmJBf703qZOZ9qWclix8j9QbyZ/DDjNWfLKdhvHPRGzwUrwEccQSlr0PHN5mfAlNFft0G73O8O6ZGy1FCmjUAwPpgtwuzh3JCwgh40tyUjeSQ0JqZUXN+SL4KTAdJZlKE272ykXQVjT0pBH4roqEHDMHYSgMz34M14ht/ZkGhhouYP/XgOqA2lXjhlq82zu4TeWeL+6f+X3ronQ7BaXOIUQpWTAzHI8t2YGDOO7NANAWMmZZmg2ucDXGyAN2VxAGvA71xzD08bHgAaMUlQuD7516x/GtiCLUNK80okbM+jCdO3X0cPiFucx7Q92XqR9+mB9EQc14rjsJY4Mzdotxye5CK49Ohf3JNuJZ/OVxjuixP4PYcvSDGTuTPv+nQNfNNAnJbrfWJkObZ7qbPeREshqW9PISzVLgyFKxh5CEps0aCofyMF9O1v1MIYyWx0ZMu5MlJdsY5nMiSOjI7gU3T6prDcRCiRsZxjrc6i2/8wlQHcOP88RkitxMpGq1GKhaGndxbWuUOcBQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/mm: action_unallocate_to_reserve() fails to detach
  pinned folios
--

commit 7c0a35c07dfb9f6c061af4de0f400bfa3540b7bb
Author: Ackerley Tng <ackerleytng@google.com>

selftests/mm: add unallocate-to-reserve HugeTLB test

This patch distinguishes shared and private mappings in the HugeTLB
accounting model and kernel helpers, adds unallocate-to-reserve support
for private mappings, and adds a selftest covering unpinned private
folios across all five subpool variants.

Link: https://lore.kernel.org/all/20261116-fixes_hugetlb-v2-14-4dd9e94ea9ac=
@kernel.org/

> diff --git a/tools/testing/selftests/mm/hugetlb_accounting_model.h b/tool=
s/testing/selftests/mm/hugetlb_accounting_model.h
> index 58bbdea76d014..f0ee9e00038da 100644
> --- a/tools/testing/selftests/mm/hugetlb_accounting_model.h
> +++ b/tools/testing/selftests/mm/hugetlb_accounting_model.h

[ ... ]

> @@ -546,4 +560,34 @@ static inline int action_unpin_detached_pages(struct=
 model_system_state *sys,
>  	return 0;
>  }
> =20
> +/*
> + * Unallocates folios from a MAP_PRIVATE mapping back into @sys->rm (mir=
roring
> + * MADV_DONTNEED): unpinned folios are freed and restore their reservati=
on back
> + * into @sys->rm; pinned folios are detached without restoring reservati=
ons.
> + */
> +static inline int action_unallocate_to_reserve(struct model_system_state=
 *sys,
> +					       long nr_pages)
> +{
> +	struct model_resv_map *rm =3D sys->rm;
> +	long unpinned;
> +	long release;
> +
> +	if (!rm || rm->shared || nr_pages < 0 || nr_pages > rm->allocated)
> +		return -EINVAL;
> +	if (nr_pages =3D=3D 0)
> +		return 0;
> +
> +	unpinned =3D rm->allocated - rm->pinned;
> +	release =3D min(nr_pages, unpinned);
> +	if (release > 0) {
> +		rm->allocated -=3D release;
> +		sys->h->allocated -=3D release;
> +		if (sys->spool)
> +			sys->spool->allocated -=3D release;
> +		rm->available +=3D release;
> +	}
> +
> +	return 0;
> +}
> +
>  #endif /* _HUGETLB_ACCOUNTING_MODEL_H */

[Severity: Low]
Should action_unallocate_to_reserve() and kernel_unallocate_to_reserve()
detach overlapped pinned folios when nr_pages exceeds unpinned?

The comment says pinned folios are detached without restoring
reservations, and both helpers accept nr_pages up to rm->allocated.
kernel_unallocate_to_reserve() unmaps those slots via MADV_DONTNEED, but
neither helper moves them into detached_pinned / detached_pin_pipes.

If a test then calls kernel_unpin_pages() and action_unpin_pages() while
the mapping is still open, closing the pipe frees the already-unmapped
folio in the kernel while action_unpin_pages() leaves rm->allocated and
sys->h->allocated unchanged, failing ASSERT_KERNEL_MATCHES_MODEL().

Both helpers should either detach the overlapped pinned folios or reject
nr_pages > unpinned and update the comment to match.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-hugetlb-ac=
counting-v1-0-643564f4f9c6@google.com?part=3D18

