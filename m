Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4ADCA606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 06:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ct8MUROV
Received: by kanga.kvack.org (Postfix)
	id 44AA26B05B1; Wed,  9 Dec 2026 01:22:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3FC6A6B05B2; Wed,  9 Dec 2026 01:22:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 311576B05B7; Wed,  9 Dec 2026 01:22:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EC39C6B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:22:01 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AE52E8017B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:21:59 +0000 (UTC)
X-FDA: 85523449158.24.1124C96
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id EE3D8140003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:21:57 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ct8MUROV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796797318;
	b=dyWsDPgxnSGkjLbBJsFo+CGJuIcVZCg89zkbXZssYCeZ1kJASvwdPoYRZlWVmY5SOqElib
	nxKhQ7W8SxEE7anB5jf4qzNGbeyejlAldwJjl382hf95mAjgppUvmZ+ZUpl+zLRBppMgf0
	5S7LQq06x8Wno6NjbqxsNSJGNvSjxBk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796797318;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hfTmxuQCksdCidrlnjHtrNpUT5g5aI/4ZgCQIuEG9z0=;
	b=tfLH8uU5f9OFYZty0MN4nNEqTGq8dIyOb/z9KGcX//z6l018CAn+AVXlb3TFKyGlyVEl0q
	6nkfYe2w0DB8Ul96C3EfDgEMdyrNA4RTQwHu9Czr7toMZVZNNztZqIRX5r+JQ0efPX39qn
	zW6IwDb5geCNUO4OB0q6XfuhkcmeZLI=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ct8MUROV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D7D1D44714;
	Wed,  9 Dec 2026 06:21:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64A091F0092B;
	Wed,  9 Dec 2026 06:21:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796797316;
	bh=hfTmxuQCksdCidrlnjHtrNpUT5g5aI/4ZgCQIuEG9z0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ct8MUROVQsm4x1f+oqY2a3/Ta+EqvhMh/XjEye1xFOXr5tAUTqzIu3+8RiwyC+e4J
	 a3ZFP27tY3jQMusp9quUT2qyeE5gQyOo2c+aI7awtLzXLEeqUee/fe08TZPdIJwEU7
	 JR4jLG/cgMuMHUR19AfZTNdjgWi0U/z//9/nU3IpFDP9WDMx6Y7hLKftGBsXWiFU6A
	 PGAO0mPuTrP6aCc2s8s3IcNNRAuCXdpy2xILChwFMmWPpWSoRD7DOfypyXeV/IJy3G
	 JxJgA4oFcg/9HdbYOovJ9yguJ5t7UjKAD1jgBgcNPnUrY4YaGBDSaVprmXpblKwPLg
	 Kt6y+VYpfErQw==
Message-ID: <sashiko-outbox-258110@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] selftests/mm: include linux/mman.h in
 map_fixed_noreplace and mremap_test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrei Vagin" <avagin@google.com>, "Shuah Khan" <shuah@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, linux-mm@kvack.org
In-Reply-To: <20261208234322.886919-3-avagin@google.com>
References: <20261208234322.886919-1-avagin@google.com>
 <20261208234322.886919-3-avagin@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 06:21:56 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 8fnq8w1z58r8ij1zehpcyrimkzx5hcj7
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: EE3D8140003
X-HE-Tag: 1796797317-710513
X-HE-Meta: U2FsdGVkX18nIZ8k0pR0HMSBYxIz14MF3IYxBlTqtJlkG2ONLQDDWHS3K30QugRxMp2CTmo2GfySgE4cIcx8lc0SfDVwe4bFEeyfR67i3VsmCgIehByMcKUYuwjTIACXdsn6J2oQPPOSWLUQ5Vx7EcmGeMUZeXd7kbnmA0JUm82PsoKot7XxttC+hwji4A9tXJ5ddskDU+icKqhFsFoSuUUXDlJJDbJuHojXDgXmvQteVW/PLyjvwHEOrV2sy7JPSaOVP9eU4RFOXC6WhPIvG147i1yAeglV8ilJpFBnlNt6wlbbFeKsWw3HLKhYxawWg23gI7ihxIVO+IYXC7NxHUwqx+OG6sKZxZpNo/CfJoPEPgCKt3fM+0vO6FMRtgKu4FyBQbjArv5lIMjNY3D5MWHVrRWtdy/X+PgxaIlcVp3w88tBWB3pAP4Sq07gSQgdJf0dCzD2mi022SJWV79NN7CNBZbpRRwS1Syqcx1tko+43eAGJYPz6H+t5qvh2cJzAG9xkqZjSlsliAGVmtIIJ2BLSvRZELiwHZdlA7hlilXGp8l65dYPkguasNf0FyitQthETRhb8Yohy08C1A04NTSqEIvie8zXJFzlu+ML/XjuqpjU7Q1xnAoYH8NLgKu8tcIL8k1FdH0TH2v3uxen0MM+N+XHgwt4fWTFqrKE91HeCNSR4SqFcccuvn8plBwPUgamHTIFWiLlArG/Tdvz9Lu7enrjjyCEDkjTuEblQpxRS/qxynN84eXY4QY5G+GuwjPQGFJTtDnoV8k20C7nEcs1FCh79nHOQM3pKKFE/MEv1Yx5UYVsZ+FCjMd5GEGouC3/I73GUbHWNz266PZ8Lqjmc5JVkHWLTXeYWQNCVDu6ilZWVqnuLo6FNI9X4WO6W89FhwcXoAwGRS4fuv+U9JIJyv5SvNizzVsNg3OWPgzvk1bMcmZNp38vXi069C0BdJ80c0BdCDjoK3Nt/Cj
 h7Cy7pMv
 4c5irXcnVb4GLNQ7ZV5ETdvBUq8JWHrivN1NUeHOVS1xcLDtI322gOU+BU393DuAYqBZfmP5kjdlVpyv26y8sw081gNiU1HJGPH6dqaiJOjpw23oroz528kChIHhURrD46UASDY9LyQUmAk3+1JedKl6KGdr2hiu167f/okZEmfWWaVmw21vWwJ3uUTk4HqLIUTWZ6PBprr93/185AH7Nyte7n69zRZvHUOvVRPcxQ7GXEePefklL2dcQjCP9TvW0B5UUhm0kheMN4jNvyWls1xZZoTtMML2A0l7FvFS/UJY+bDrp9pqjgYaiLytR+49q1RHeic/17hmCp9y/u/mWfHiJtDwi9f9La9kvd6Pol77ROSE4+TsjOMPkppkdG8YV2noEmWiB+ZmyqGMkZ5o2//5uZtB6sXAKxGhcE219pSUOYwOWxdF3iUAI33EkgvTflH9WdKQeY2rgIj309KZoYjId0+aXaaumfnbXSnohSxujBPZ7FZqsA7Ju9RAmqHqWsR11KNa7ZqbSqAQNvwf/GLbvSkFFK8VzIoNrHzUGJSn8joI2efAothWtdeFgRvf2/3dWkJXBpUGJM187GjIFVhTeW1kqz5fg0H8C5YZiVW3JzP0ch2iehlDaT1bNgxNvckfvRYFXedaHmvatIusXaPvV6bNGNxPTRtTDpxKstxRRfmpWg3sZJhi//qi4IgT+itXIJHM8CK5/HLLU//8ufMG5frVnGkq0qCES9aApt7HOdLiActsXLnyv65bLEDNOfUIxnegR8nvgn2IXElMj6gdwmXRdnuE2c7EURVIkZoq4twzcaIsruRzPtBIASQsyuMIo
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/mm: missing Fixes trailers for glibc build-fix commit
--

commit 7a506c5b667375056dbd14abcad6fc1191593f9d
Author: Andrei Vagin <avagin@google.com>

> selftests/mm: include linux/mman.h in map_fixed_noreplace and mremap_test
>
> map_fixed_noreplace.c and mremap_test.c use MAP_FIXED_NOREPLACE and
> MREMAP_DONTUNMAP, which aren't defined by glibc's <sys/mman.h> before
> versions 2.28 and 2.32, respectively. The tests fail to build with older
> glibc.
>
> Include <linux/mman.h>, as other mm selftests already do.
>
> Signed-off-by: Andrei Vagin <avagin@google.com>

[Severity: Low]
This fixes build failures on older glibc.  Should this include Fixes
trailers for the commits that removed the fallback define in
map_fixed_noreplace.c and introduced the uses in mremap_test.c?

  Fixes: 0183d777c29a ("selftests: mm: remove duplicate unneeded defines")
  Fixes: a9cc9c345655 ("selftest/mremap_test: avoid crash with static build=
")
  Fixes: 7062387ed690 ("tools/testing/selftests: test MREMAP_DONTUNMAP on m=
ultiple VMA move")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208234322.8869=
19-1-avagin@google.com?part=3D2

