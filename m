Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47437606A68A
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDYj+v/X
Received: by kanga.kvack.org (Postfix)
	id 42CDA6B05BA; Fri,  4 Dec 2026 23:19:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 404BB6B05C2; Fri,  4 Dec 2026 23:19:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 340C46B05C3; Fri,  4 Dec 2026 23:19:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EA8D86B05BA
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:19:33 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 3158A1A04A8
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:19:33 +0000 (UTC)
X-FDA: 85508625426.12.9CF19FC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 9FA81C0002
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:19:31 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="CDYj+v/X";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796444371;
	b=R5A8HRpnal1lhgwzk4ZeSRtBDfsu4BN+JmHnqBmddTKs5sRvrEKxZ2lIqUYLFplxi4l7DZ
	fd29sn9v81BsUBAMusgszvl0pO50UJK5JSBjEvioEpjgiDVa3xQImvELQ76hhLSmy2jlL+
	W8cQ1VjxnTBSwpov1ol7NeCKW2Bbxec=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796444371;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=W7GV406c7RRG1QSKtfALMCJgQ/zBclQW6jFpa3g+IzI=;
	b=xSyYgE0mEXvLmGW89LhkmkDlaA3vRlOx7Siaett6k09kVBeYLlVDjAnA++smQraPkXYZdW
	pVcUeW/+6TVQNsQV1Pr686zxAlkuH6a3wXC2LYFbckTK1xshKLZRepCZwvZzQsbGGZ964g
	SbGiEp1jiX5Db1rzF5JEvlNnQdYIUV8=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="CDYj+v/X";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 37BE061B27;
	Sat,  5 Dec 2026 04:19:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D7401F0092B;
	Sat,  5 Dec 2026 04:19:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796444370;
	bh=W7GV406c7RRG1QSKtfALMCJgQ/zBclQW6jFpa3g+IzI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CDYj+v/XPXa/ep1GVZUutmMCgDIEcNLlY6qxN9Kjce4zQ1nG3mSMKT2ffyCz/P0Pz
	 JSbBdTgF1GPSZdyFgvvoYy1pm4UdEKnn280lpp3fUBZ+KLcdHZKlM8fvbciULVM3x+
	 utT0Lkow8dN76+vVwEGn7EXODqr1xwy8fVVFHJW/NJwJ4EgaLFFKVKOmD02JYlLGhS
	 oHlqLfuVjlPou1EvpE5mqTAS8qSP2Rw3i+9Lgf2/N/swbdc/DFZRZo0i2W8ZNjaAfp
	 tJ7rnt+IINj+rg/jPtp3OotCf8poDemz6jDb1B19qMJzo81sqLHOpD0jdR46mqmtgo
	 FsUXoMkpAfYwA==
Message-ID: <sashiko-outbox-251072@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/9] LoongArch: mm: don't let GUP-fast follow
 invalidated THP PMDs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zi Yan" <ziy@nvidia.com>, "David Hildenbrand" <david@kernel.org>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, "Nico
 Pache" <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Rik van Riel" <riel@surriel.com>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Jann Horn" <jannh@google.com>, "Kyle
 Zeng" <kylebot@openai.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Huacai Chen" <chenhuacai@kernel.org>, "WANG Xuerui" <kernel@xen0n.name>, "John
 Hubbard" <jhubbard@nvidia.com>, "Peter Xu" <peterx@redhat.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-4-3d4c746e8839@nvidia.com>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
 <20261203-anon_vma_uaf_fix-v2-4-3d4c746e8839@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 04:19:29 +0000
X-Stat-Signature: xzqjartcg5eetqzyeobnkaxwscayq9ib
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 9FA81C0002
X-HE-Tag: 1796444371-313572
X-HE-Meta: U2FsdGVkX1/OGg9dqS7Ax7rj+ypTLTxUVJilHzkq5VDDAN+8zl5MDbWE3p2EVkg5xxazDBODmN+W/KnhiM2Eh7hztweoTGKzfaJynk9W+rodXkJeoGvzK33R+y5MwZRWszFHAn0TWkn0DnT4DR8kFyIjBciX8J8XFZ+riurL2G1j1vF2niAdz/Ym6oP4pNAfcORHxnds3qoueel5LulRD1+zsUpCM/NyCBqivRU+bmf6KZfVYrZlfpkSvTIPW4FstyXpBWcNzD7a+TRruM9xQsy4a8n1yr4T/ZqmS5RGbJ5BolwDAbzc1uOQuZO6zR/2Ie27Aqh0uYOL6O5b7DwP+V3UM/1bzUYriM/eyFhb0tYryEpjdBJO5Tg+yuUkSU+B0solAzE4PLk7Q3lANYUdLkZKCML5msBINSUkLF4/AndTbzX/bcLCWLU9Zle421mQz70PZ8DwWbPbOAZcqdMCUzrw6ygeC9OSoJKyVJPv6nbUh47qWMODaSw5DAAYSEKp2GrjE46txbGlPw12J1EHwDqCN1BhXDYnqUaY4umHsjtblUtwDptjdFZcWv2dEqmSgtrYdApUkEtgGeDwkNimHJKnUwvsubRK/An5Up6viJqTdgOlB81cN7oyrALW4S5cMIGXufH//DQWjC9ooW6WZBobKuveWT0BaumyJmdVGFQ/2ypCJVNhLjE/+RuuwqIlr+cCCVw0GTkmOTn6MUB2yscqZctYtNZi25hdXgrwXe8SGozmQgeHGyCZ6KBXNPxB05QEUW/ac/bJ9WZx/7EGQt0g0vEUPf+jzSJxYCh56u7+odIXBN+EAta/oAJaZuhCZjuaQS2WFVlAZv1O59uqDwLrLT7WGAfcyZBq7p6RcF6QIRGcz15BqG25bMrik1Y6TGKDAWXLkDp5Qql5cyy8iUKWpVvZllWYoy9M0r9TQNyzY0nBiQ+fpx/bAvnJ5riy3HF3UI6WuFOK4fX1Wjt
 sVqP6wXm
 zkt+r4c06qrIsMEiuLv5/3EslTqUCUc0vZseFHgZyoIf2HipisylfO4iDReOfWPNjeIIOslDgdAJiQjI+wKxaUyGFk4QljQIgmLTufsg2oSJh+dryWhCYQAO9kpQ0fP5vPVswV/aXngwRFJakW/6oj1RtbiPnKMVLaCReVL4CDJGaaSCURdOxv5IZw+k4Goyh5befgqJdqcKVlxnCnze0dix9CoN2r+JIDsHOeKxkIjSS+OKqbVsDc3vOL8wi0iC2h1PW2X0kgGVazUuZpzCBX8fYvKotOHLUOWa92hZCEcb2SeU6dBA+ZhEALnu3/eRvKosC6Pxynw1Cr49vRoUFysT4MBICrPJbS2hzIPYs/NGIrp88xt6T4vtmGb3mmLEsOA/wJ67Xob+GVYZ8PgcgjhMspdLYv9fVs6iJHYhwC0PgIY3/NtdzeZzT0gNQYT0ThtsbC6sra/IL/8bJY2sOwWnwjLOIKo0Lpb2dF0vG1cDCRrXe+Tl8uvWXxGnBhN7lCx+aWQnK4+a0JIfkPiLgLKywIVOPDaxX96jhI4JSmHGJQpZZyYgICxBDEZU+dOtLgDvydcGKjLBLwp4MNgtQU5M1BMHuOG9Eu9OD0EC27NcF1Q9IKNDgeiGwD2Sl/iCGeBsjhLbx1CIbxR9SWf1Jf9JTycRo4eXRoJyIbpqCr4HWnI95HA9JvBIs1Kd9HqW+4qo99m02ZOXXNSDqtUPauURi6wFL3tiQIUj8bwwngSQNXoXZNDYMEild/IIrvl/YvszMkllu8h7wex9dHIStDGw5xACU37KVhwlBv6KJ8ni/UcEAU+sdotHy/kyQOGTFf/YCD1jatSa/DX2bEjMZsFSihD+h+M6QJMMnE+FMPwQpCWE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] LoongArch: mm: missing Fixes trailer for commit ddc1729b07cc
--

commit 58bf1239853f23352ee5f954933f2c215b85b155
Author: Zi Yan <ziy@nvidia.com>

> LoongArch: mm: don't let GUP-fast follow invalidated THP PMDs
>
> pmdp_invalidate() does not change a PMD to make pmd_present() returns
> false. So the generic pmd_access_permitted() returns true for an
> invalidated PMD. This allows GUP-fast to grab a reference on the folio.
>
> Code that invalidates a PMD and then decides whether it may drop the
> mapping relies on GUP-fast backing off from an invalidated PMD. x86, arm64
> and powerpc already reject invalidated PMDs in pmd_access_permitted().
>
> Provide a LoongArch pmd_access_permitted() that requires _PAGE_PRESENT,
> so invalidated (and PROT_NONE) PMDs are not followed by GUP-fast.
>
> Signed-off-by: Zi Yan <ziy@nvidia.com>
> To: Huacai Chen <chenhuacai@kernel.org>
> Cc: WANG Xuerui <kernel@xen0n.name>
> Cc: Jason Gunthorpe <jgg@nvidia.com>
> Cc: John Hubbard <jhubbard@nvidia.com>
> Cc: Peter Xu <peterx@redhat.com>
> Cc: loongarch@lists.linux.dev
> Cc: linux-kernel@vger.kernel.org

[Severity: Low]
This fixes a bug introduced when pmd_mkinvalid() and pmd_present() started
using _PAGE_PRESENT_INVALID without an arch-specific pmd_access_permitted().
Should this include:

  Fixes: ddc1729b07cc ("LoongArch: Let pmd_present() return true when split=
ting pmd")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-anon_vma_u=
af_fix-v2-0-3d4c746e8839@nvidia.com?part=3D4

