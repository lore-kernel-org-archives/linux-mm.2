Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 066F7606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 04:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PsMZ6cI7
Received: by kanga.kvack.org (Postfix)
	id 3CB076B00EF; Sat, 12 Dec 2026 23:36:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3A2ED6B05B1; Sat, 12 Dec 2026 23:36:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2DEB56B05B2; Sat, 12 Dec 2026 23:36:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 040286B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 23:36:37 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 5EF2E1404B2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 04:36:37 +0000 (UTC)
X-FDA: 85537698834.02.23766C1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id AFF1D40011
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 04:36:35 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PsMZ6cI7;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797136595;
	b=qQekdZOgjpBUeoF5Fdxd/SjBh+gn690rCcabQkeBJPw0S5L1XzYm6fjpEhTq6lYs/EN713
	PSp2g7gSUsZTqLQVZsd3kTzVUdxX54UT9FJvmnJyaEvWCRoU/Rpli95tOMEH4qtiV01+A0
	oZPb7n7ej4O3ntsleNOu2hdOk7hJRhs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797136595;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=S9EG7ULrEVrv39juHSCStw0cAG4yJ3B6IgisEy7D+3w=;
	b=4datDiKksD1Vx6+UJMIDwxZftd62enS1aAj2mjyOBOvhGQq1oh1nfqgOl1cEb8NYR72VF+
	P56hQq+C+oRadD57uFP4GOJ0iPSPaeHvR2Z8Wu/3yvFwWWIeV/6oXh3NRaiF60GtXzMKIy
	bO/CLqGV7wTW6o7itup0b7n34i0cpfQ=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PsMZ6cI7;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B9E9860171;
	Sun, 13 Dec 2026 04:36:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 175E91F00936;
	Sun, 13 Dec 2026 04:36:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797136594;
	bh=S9EG7ULrEVrv39juHSCStw0cAG4yJ3B6IgisEy7D+3w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PsMZ6cI7CCygkxr+cY7+M93j0Pq7hOGlvo/n+zBnWziAYi/Prw2yZKxZcvgwu+g48
	 wYSITCoIEwxNGCn3e/9aX2s3wck2eIzjtfgyneR/sWRrTuyj70qq5OAbi76BuZlsC9
	 kyVx3KI73QWwhjzCAgI2NZ5xgl2JmOsBZKIoZqxTixaHLlH7nLn8rsqmRpccGmZs3Y
	 bbABUfFcwSoOBqVh7DXXmR2IVCTBUpLKJfbd+LtM8jSDmnGoHi9W8gHEm9vL9yvmbr
	 wsl8QkRsF6Z8pz3cIunv3FwFhIs9/aHicf53cD+fpcS91KSOn/TianandX5Z45a+82
	 CeRayCkMmtusA==
Message-ID: <sashiko-outbox-266281@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] Documentation/arch/powerpc: drop the
 vmemmap_dedup.rst document
Reply-To: sashiko-reviews@lists.linux.dev
To: "Muchun Song" <songmuchun@bytedance.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Muchun
 Song" <muchun.song@linux.dev>, "Oscar Salvador" <osalvador@suse.de>
Cc: linux-mm@kvack.org, "Jonathan Corbet" <corbet@lwn.net>, "David
 Hildenbrand" <david@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Qi
 Zheng" <qi.zheng@linux.dev>
In-Reply-To: <20261213040601.93822-3-songmuchun@bytedance.com>
References: <20261213040601.93822-1-songmuchun@bytedance.com>
 <20261213040601.93822-3-songmuchun@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 04:36:33 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: AFF1D40011
X-Rspam-User:
X-Stat-Signature: tugi3ogjxc8p3wfyandiig1semfmh6hh
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797136595-940427
X-HE-Meta: U2FsdGVkX1+SU+F1raM+sSVaG0mH1kc4dWw5T6MUrdkKBPorKFnEyyaXMXCjrXrG1030Qpbv6Jt6nwxKO/s54nABm0on0ju+ZdDWpN8c0Enps2FpH5laEmeQnorEUIhyoAC4gs0s5MXuTb7v4i45qHd9U1q7rkVHnPLGr0rMjwfbyUgNd1udAeQlrvoqLt5LgXt03TZ2ieBbs1qyaogiJRiiePffOS9o7Ufpg8tt7ehxKRr7XrhrQmaQZn0uIwxyIDJP0U+eSOYXvXApWrhgwiSsFtHzhZ567p0bwTM7n/p5LslZ6pqW0jXBJqcmnyTC8vuJba6mx4rEWrJ2bYbYj0vFXloAunGbyssXaVaSgq+HBWExO+cdMfVB98p40iidY9UspR/tJYUMzrm7/AJsENqlHaFHHLhREJcC8uhMuyPlj7LEBAvruH2aQ+GYGM0wBFbFN5SJzexgcUB8Nrl5f0kKhYnTJqnfCKxDKTMNPlGtARjlhkUzZgmHE0Ce0XWqf8x7PtBW+8lnVhHiC0MV7qFS91OJ6m2a+Gt4ez81h4/CUYeNOBEejOy0f5UYJjiPjqyARk6XL9gSXl7hj5/A7D1Btp0jzSusDykIoxDZEO5r72Fvv7aF5VjZ8RxyO+tyF1eZk1wzesI8wSDTN+p5S7TsNJwAnYNA3FZpRq3NCnVcZpYFn9qedzKxLRJDokRo+MPUwzKvGYZGWJZo96vIsWMUxpDip0PUIplfqtGiaqX3zCOAudu7icKqVZECO4hRTv0Ba5HMlic9ACAtPLHJpenUgaUnxD3U3fdGglvDhoHCTIv7OEWHKH2+GU8UqsVnpqR54cKF1H8Tev3SD62IjUOSta9/bKhP1FDfqifaYWZet9b+aqkuyd2H3xDuNV3O/d+TjI7+v1tnV0B4h05R+YJ8amF0kZX+UIU1qjKZylcxHiDJ/SwWl2XTnki3A+Jg684+NJ+Y2xHohrIxA7Q
 3ahC/xEe
 f5BhZSLinXK+XCLrohLGpvYCx3MbQF6KJu3+VQKsjxI/agZZYZrr8V4EdapF4ifx09rIE3p3sdWTU37XLwHB9ZdWa+Aeq+hSFNbXdwNd+smau44McmXPYERhuZ3Yk6nyXM7BYg4KT7oU4aOAUHg04Py18t0ZfmnYboIfg63OtbNSgmf6fWh7ctjP8lBTlieyWBpFE/VOZb3AkhmHa/4xYKDxM2zEZ9VRx64ZaCHv51pSEVbU7L+28prApAG0brdJc8kzZueL2pgSt1EQN4G3LCS3ITkb+IiNyzVGQ7nk/esYALcZTS/ggdt/E0lyM9+Qx8vE/wX1jtwZqb0S2zgMCpdO+/zPug4qtBZxc1STpxoAVMxPFAMTAeJ2wyTri9dYnYyh5M3v7WDnslCxbgxxlD6fgjsg0rYGoFwKo4Lnqu5g+4jWZcNxEr9x+p0vmqBLqdi2S7tbi433dQS8rw4/7kcFOy3k/7wBRj3dw04noBOhsVFj0kZnN5s585siUqUkMK3Omk7EU3rtdNncwT81v/D0iJexww+0/9huG5K21GY6DbVyigur2ryoxUXCe+qeaIEAW3TKbe0Fpbvpo+AlO8PTBa2gW5lVyKfl8Bg06ert1MC7LZ6TI+rkiOKj52GKY1EPrBvnCNA4J6jHT5qYM17z5fPlMEBYrlgwSaYvkUMuMNwi34n35H0JWNrVHdew32JeggSFWBAsP1fBlvFbvsAm5Rcj+ihIQ7J8nS7ZNpw3Sx08G09cTOrRZSu+NIYRjNDbqKF9jGBAnt8pvYRNQ7FOmYn1cU79U1C9Oi0qxlsK9nYX3Xa7V4Pc0M4H1WM4hxDz/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] docs: stale Documentation/.renames.txt entry for deleted powerpc
  doc
--

commit 24a4890122fe8f7dd496302e97584906de863c90
Author: Muchun Song <muchun.song@linux.dev>

Documentation/arch/powerpc: drop the vmemmap_dedup.rst document

This commit deletes Documentation/arch/powerpc/vmemmap_dedup.rst and removes
the references to it from Documentation/arch/powerpc/index.rst and
Documentation/mm/vmemmap_dedup.rst.

> diff --git a/Documentation/arch/powerpc/vmemmap_dedup.rst b/Documentation=
/arch/powerpc/vmemmap_dedup.rst
> deleted file mode 100644
> index 8286acbca9bc5..0000000000000
> --- a/Documentation/arch/powerpc/vmemmap_dedup.rst
> +++ /dev/null
> @@ -1,47 +0,0 @@
> -.. SPDX-License-Identifier: GPL-2.0
> -
> -=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> -Device DAX
> -=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

[Severity: Low]
Should Documentation/.renames.txt also be updated to drop the
"powerpc/vmemmap_dedup arch/powerpc/vmemmap_dedup" entry?

Now that Documentation/arch/powerpc/vmemmap_dedup.rst is gone, running
make htmldocs-redirects invokes tools/docs/gen-redirects.py against the
missing target arch/powerpc/vmemmap_dedup.html, emitting a warning and
skipping the redirect.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213040601.9382=
2-1-songmuchun@bytedance.com?part=3D2

