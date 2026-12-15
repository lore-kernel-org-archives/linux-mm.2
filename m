Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D015F606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 02:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+cq9EGn
Received: by kanga.kvack.org (Postfix)
	id 1D7C46B05BE; Mon, 14 Dec 2026 21:59:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 18A396B05BF; Mon, 14 Dec 2026 21:59:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 09E4C6B05C0; Mon, 14 Dec 2026 21:59:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D636F6B05BE
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:59:01 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 51082A059F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:59:01 +0000 (UTC)
X-FDA: 85544710482.18.6EE56DA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id A487D2000A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:58:59 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=n+cq9EGn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797303539;
	b=lBb5ewjRtuHk3mHwMzB9Ue8Hb2Ka2fJ5YCHMmwdYhev/u1EI+eDNqAzmmuP1ho7gst9ubc
	DGiXzc5JLFxdxXTiznN/j8rzrgJmdcw0n/OMrXaRoTdvOAbBDsJ0A0lMxVjs9Xz6077t6X
	pN5LDyUlklxut/sS4T+cGB+T06bmSaY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797303539;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=343Cb//x3VZXQsNt8X39KrYO7gc2RpmaxUpJxUoWg7s=;
	b=1cyvng452uTky0HcCOZYoz50HEdXYfRCM6ciG0F8bEQl9u2AJvXwRCqWlhlNZf5xWRch6N
	gvC9hRMt2Vhv7cYhkTJnJi8SlReOwWL6ia5g7ZFWxUw6+W5J1hDD00l4zwPf2dMDg5RT9E
	cvl3DtqWApHuQam8qz/pljJKS1rWJso=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=n+cq9EGn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4BAB0613F7;
	Tue, 15 Dec 2026 02:58:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 370C01F00936;
	Tue, 15 Dec 2026 02:58:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303539;
	bh=343Cb//x3VZXQsNt8X39KrYO7gc2RpmaxUpJxUoWg7s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n+cq9EGntVEfA7qXSBhor8pHS/gLVOVQjHDx5GIHyZKEKdiQQKUJu8k8TVupzM0/U
	 UP+wJK59ge58bqQskMX1h5gLHmRiUjjcVGinoo/CGKY1CcLJlJWinejUC9bHRVYRs/
	 h7zCuZy+cWaUhQ5HwzdQabnW10g9+qPHIZE7iD/yCifJYvlG6LGmFQWWwkssT8BS6z
	 aNpiiAWrY5rFw+6sjD0tdembdub9IeQns+JCef6nzsyart1bbTHZ7vYnLwCUghBOzK
	 m1sSLpXKqtaAWdWgtHOThOkbgXBOFFF+YbZnAYVZ4GWpCns4/w6StvxYmVEIz0z5Io
	 hpfLHVr2cPoTw==
Message-ID: <sashiko-outbox-269866@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 16/21] selftests/mm: add HugeTLB page pin outliving
 file close test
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
In-Reply-To: <20261213-hugetlb-accounting-v1-16-643564f4f9c6@google.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
 <20261213-hugetlb-accounting-v1-16-643564f4f9c6@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 02:58:54 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: n4quto3zfkagdnftmnmn5p55pk5d3ke9
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A487D2000A
X-HE-Tag: 1797303539-893778
X-HE-Meta: U2FsdGVkX187thCj7jM0UuFql8bC0XgnqH1AxdHmXIjEtmsqeXiot7W6wPoo8tLUOG6BC7hzcHjGQdgwMVIS/R4InWYgy/EpMvVbtA5eX8cZiatMjmYujwY5QlN+/CJFuVus5Erj2VO1+u7g+FWI48YtFfK7k2uuRuNcLtoECZyr5gi5paKfF3/HhtMQaX+F/IIDqYo692xfkx0Qr0tNGgYgSH1LH6tx5FkGj3ISZ08NWAELpaNHXbfWdhhmflcvm9O9GavDLp+9W9aqKtwTJoFjfC/6h3f1OWCgcyoAq9Egi2IXy0BmQ8I/OIAIKslxBoZiLWdFF1fPmEIHGfSuQ+5plNguH/dokn/KGfyQ0mk/8l+GaSA7iRC9+MXHtpWLi8DyKCQG4t1tx/140BrqidDmiZoni9cn7rnJqbg6eNhxiIWDLbo2P7Rs7sDsU92O2oOTj+Fkzg72cj0kCKUNuRxh1SoTX7JguK/w2QetlXFfvWf8i+6ja7264bzReB3G+8G+Q058f4xbNRnGtfgjT9tMwl8J46j7FBddiAlwzLJQsAkbBewWEd7kgjA3IOAkS3IpqL5EMpBaA0pZZ07q579flS7/rxVb1fSSdO8Rc2IsLiCL7/2sO4uuymfADLAsOulH/Ti0wjxBH7V0ZR8XiQu1GvxuOmNmx6LakkHxvX9sRHi9W69wiESWCcHK0PQLATGw55ppReTxl8m29MInVeOfcCJ15F+Tka0NkE0fV4X6Gmrv4vwOODWswApt75tw0iAarcvSCGJvOanwFy0ekBs647m4z0ZYwPrylseNkdO16TgFl/jR5alXOYXx68R9Cv/N6TuU+t/7dthJ5PjVKsVJxKE2J6TrEwM5oIfT7HTfDoxM+xPoR4Q9RYOv3EQu8oIfDAWe3hLvJJmhcsbaYrbs/LEJfDkEslv0bS6z6IS21uoDzgPvPinm5wLW7YzXiyRu+5Z/8nZxk5EG9US
 CDhPsISJ
 kDZF+eoTQgcd95I9kqfwvX58L0XTdunHqgvfUSb7HhMkDfQ3zfwRehu8hlCWDpCh+/i8U9VsPcquANMI7Vao/zfbqK6rAY4KmV7DFdpkRZSvX0dTfBwtJHr7v+GpaLNfbKyUip7/fLnOOPf4J2jTUK7d68QlFQlm4Gg8c6wDLiXCK69fF7ZpXHrpK90KRvDmZX80mcnn/zv03CHeEdu7mPbQBNIMEFTD0G/lvd+yKAp6wGtKp+yjdbb+mrUm5OmbLiav0GjlsqIuu05rmMqoPRE01R05fqx0UE2N6EK4euYk7y+ZtHY6k53Rb3Bomvpy24NBR/XIuyEYcq+e4bNf913xurDxuj1zk4MzLdQJf9tFx/MDLacPQU6XmXAiD+HcvmYVax/zE2Hb1bAWQFgmjnsT0xF8c4dA0uuKicDqVLdMwGZth/cbBIhOh2GuSqzBmj6c+l7RtPC6pw3H823kgZo5e315pHbhYG99RtPPv/2gJYgrZ8X6c0Ym7cTK6ptNx1m03pqMe0Jjg/grcbR6Z6Tw6J1Bk6I6f+tWvxWdaA1fAvZIJAqQpm968eLSlGHoso7ujxX99hXbNFTfcaGDOESHRo3b377aJvnkU7P+l0q4Rnxnez+unSNswH5NoEl83qHks7r1PN2JjRg9Zouc6YBBUxyXsamFXcVShwRm9P7xhlEX2j2AXHg+OXfak0GJt44/nrrPJYcrERGqbaDcTyzByndPC+q1oZFj0SB94ZvMOTHndIIU86SojYF3v7khkeU5yHVPq2ZXJrly0m8lCbKplZGHdTV70ixSqxsLeiSxOXa9CnWrKZ8HVTCUd7Gr/heSsY23DDsTm9mTtWpYiQk2pUA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/mm: kernel_init_system_state() duplicates
  init_pin_pipes() using err
--

commit fb00d7cdd1c0747c0b1da03961843f7a5a495059
Author: Ackerley Tng <ackerleytng@google.com>

selftests/mm: add HugeTLB page pin outliving file close test

This commit adds tracking for detached pinned folios in the HugeTLB account=
ing
reference model and kernel helpers so pipe-based pins can outlive a closed =
and
unlinked file, along with a test across all subpool variants.

> diff --git a/tools/testing/selftests/mm/hugetlb_accounting_kernel.c b/too=
ls/testing/selftests/mm/hugetlb_accounting_kernel.c
> index 3c357ed3ef1b6..96fc8685925d8 100644
> --- a/tools/testing/selftests/mm/hugetlb_accounting_kernel.c
> +++ b/tools/testing/selftests/mm/hugetlb_accounting_kernel.c
> @@ -66,6 +66,10 @@ int kernel_init_system_state(struct kernel_system_stat=
e *ksys,
>  		return -ENOMEM;
> =20
>  	ksys->h->hpage_size =3D hpage_size;
> +	for (err =3D 0; err < MAX_PIN_PAGES; err++) {
> +		ksys->h->detached_pin_pipes[err][0] =3D -1;
> +		ksys->h->detached_pin_pipes[err][1] =3D -1;
> +	}
>  	return 0;
>  }

[Severity: Low]
Can this move init_pin_pipes() above kernel_init_system_state() and call
init_pin_pipes(ksys->h->detached_pin_pipes) instead?  This open-codes the
same loop while reusing err as an index, even though init_pin_pipes() sits
right below and is already used by kernel_mount_subpool().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-hugetlb-ac=
counting-v1-0-643564f4f9c6@google.com?part=3D16

