Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 077EC606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 21:42:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MwgHRhJZ
Received: by kanga.kvack.org (Postfix)
	id 151276B05BE; Mon, 21 Dec 2026 16:42:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 128956B05BF; Mon, 21 Dec 2026 16:42:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 03E086B05C0; Mon, 21 Dec 2026 16:42:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C3F646B05BE
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 16:42:19 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 38E001C3C83
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:42:19 +0000 (UTC)
X-FDA: 85569313998.08.C165161
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 8BD6C1C0014
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:42:17 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MwgHRhJZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797889337;
	b=jUaoqvmlXqFXtflyOdzsVJ4C2uWP/en05GyTwarXPuev0WnEjzWtU/FdMIqY3klocazT4P
	ZgEbp5ir9zemu1iuD3xn2Im4insP+vyqcsOPHblnOE/7FglnScAL+R7B4iMKpZB9ohK8Xz
	hOl18f1+dbPESG9kC9OIzQFXQDxOp5U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797889337;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=l4H+bdKou/UqS8rX5W/IHTZ4DRD6i09KN2ugnFYTddw=;
	b=1fa91D2HfZmYSgKuvSobD8PfO6o3ObuGS2pH35ofqYGrFx/umJYI1RB692hMYdq9Qtfdzp
	HXSLtPhq+Uw1it7vo6LMIMWjBFrl3o6Qjkmq0PAMgcpMGjSQKjxAKFjOsG0iphlL2RNMHn
	EHMD1D+YctxG4VXAC5ArLwD0Mz6g5Bc=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MwgHRhJZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2D8E160DC9;
	Mon, 21 Dec 2026 21:42:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FFC21F000D9;
	Mon, 21 Dec 2026 21:42:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797889336;
	bh=l4H+bdKou/UqS8rX5W/IHTZ4DRD6i09KN2ugnFYTddw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MwgHRhJZ/YvMR8ekz2zQ8a63CPm9gIf4PU4FjFRMuYFG3AeWOGmZk1KZx2Q7kHPcM
	 GscsLBrbBEcs3lO+e4tMwUIN1jh7Wuv822c1BQIYZivCNOjpWAMR2QKwgUeouOo8T2
	 ZGkdRK+33A0lV66oYgIxbvmWdTkFWBQ0sszQUna8pzEJmenlHo9hfgB2wwYmszRHeB
	 SVf1fg/AWdzwL5IvOmN/2Xr2C9aGsnZRK1i5BFrPo+Yvpx+DpgOKSpA/ecKtFUyFmU
	 LdjjtGzGXD8VMxPwpSd+LCDHv2tHdTVNgFq7F1nCxCis23jO3Q6Rz9osIvEFuxDgJh
	 jsHc0M3xsSKKQ==
Message-ID: <sashiko-outbox-283359@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/8] kho: report how much handover memory is
 preserved and restored
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Pasha Tatashin" <tatashin@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>
Cc: "Alexander Graf" <graf@amazon.com>, "Baoquan He" <baoquan.he@linux.dev>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, linux-mm@kvack.org, kernel-team@meta.com, "Breno
 Leitao" <leitao@debian.org>
In-Reply-To: <5503b3e719928702d49b24044d19b899fecd7666.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <5503b3e719928702d49b24044d19b899fecd7666.1797802756.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 21:42:16 +0000
X-Stat-Signature: ywgdnckkacenhj1kcfdua1sh7759xqws
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8BD6C1C0014
X-HE-Tag: 1797889337-213815
X-HE-Meta: U2FsdGVkX1+YKYRoQI28kJDs7TRur6fHKTYueBORY7evxsyryTincNQd805Lwrvd/PPCURKkr4b0fHDdH4oZ6rWlJuN9+Dr2qLM99HyTEMSYSh9BykV3MD5RehnnAq4/LF01QffbO2KGiym5CkYKjJKhXJ4XNEHMa15n0x+mg3Pi9XZ7kdU3SS7SI+HQYb8BMOB2fn/32HKx8tJPAi588B3N73XwFNPm+oQsy/Y/MckC64CcJftvsxIlzH+kCVrvPfovuuLAcuFfRmWoaP9JQxoMWUJErrkws7Eg4NQH07CAkmlZPTnG+ph+JVnB3dib5ObyBUPApmMXE1xpOtnaVz4cdnHPhfWn70y/CAYF6pk0PCcFxT9MR7wJxei8NooI/X9D2B4VahK7lgsVlqgrCTsZfU8sJ9theP8LRhuvLhjoSWOJJyqSzb7Qyr7kAu/POpncrhjI7oEaa2jCk0M1xBEMdKcYEksC+arTVXhdx4iXhPbLwquQaTii3Rv4fexI3k+C2EVdYYgKxXMv/iAFuRrp78U9GnZVIbjl0HtUTxxf1yQSpENdUQWUQiIad04S34o+V8YS3/tMSktvYztgv5DpxqvTr5KBTtnTV5PyWvbs2WDzpvuDT2TX0mzxbAJSjOX3k5fSKOVU3d3G4fYh466Esa9d7V2g+QSKTFjDJUFuY9o8d75lY9nowEBc1nt7A3wGw5O86kHPYxVk9Wb9HwHfL6jAYIYwAPp4F//bJNyRH+XACLC0oPv8H+YtZrm09UoMP+ECz+FTaM5xv0dyeHzVttun1LboYKJ0M2M75ttClDev2bUjzl/FenNqIoDNkUoWP8LbD012jeAMT9tgXiv7Ujt9KyIAPdq/kNJvlk3uJgQGZ3t9YTw1JT7I5BPhm/YRZSmnt6uQOSXitGmrytV/CayvYvSNVMLXxR1W21TCwWUYfOgxqf0sUcv6h2XG4qAvzkqnqPJw5pU9BIi
 +N5K1518
 S/5jV//L4i4VCR3fu4RSxqbF+rJF0+DUx3turXqnfD+KL10+Mw2sSwJiH0cnKKeptHcm+eDqVQSjTTPfprS7zoxnjFEjbGYf1rPXXTumkAmDkAHrBdWExKorIObXBdi4O6Sztzx2EE1a/ZYwN4hs7CfvX2fv+NbU9RnVmEWRWlCyMCVdfmZq6dkVg51NFjSShjFrmyHm4OA4mm7Np+++YANJHYAv9QOHAHHjUL4ZzCx/LNQUe1atmC9c1Vlr1NxzBHMWnqz5a/lqQdaeLtVokSQadkdp55TRSnlPWqXeLEuFEbV2SC7ZwzFxUgpJLKKf4k8A5BXy2w9569BDrurdSwdA7qn8dM276fzhsehNE2820x5jJGjL1KBryUofX273Tj3D+aZrqlct+WFg+fhEGq71R1+ZVXkQxD+v2FNdQDeATOocFbVMBsCejbIXUeFP4J4qPGe6hn5ZGr8zwtE/g8qRpuLOxXIjxCvVVzkRvodCbty5rbBAVyU8x+66JiHzKhEr7uWnTLrqvRMyVQb421oQjzEjZzmA34INwiRMLuzr1WISwZxE3ws1AAlqZMLbDX/d/hpp3eZ0fuZcbRf+toaG3d6GXrOPvFxg0JtnCOLACiIOlUl97Hb6Ist83IAHCESd00XN0TgRpcqEC1uws8X6dZyWHTTlQFL+7dikZ1OEMfuoJGQYFU2kzO+MdifEUKIR6fMklB6Zs/qAP4YLxf+e5AFqOgXKmTgF0FsT1D3Gbi35/sqRZqXDeQg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kho: preserved_pages omits range when
  memblock_reserved_mark_noinit() fails
--

commit 71ac9984c14a5af53b5655a26aef3eeaad24b98b
Author: Chris Down <chris@chrisdown.name>

kho: report how much handover memory is preserved and restored

This commit adds preserved_size and restored_size attributes under
/sys/kernel/kho/incoming/ to report how many bytes were preserved by the
previous kernel and how many have been restored through KHO.

> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 064ad54c8e919..edcaa108e7d3d 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c

[ ... ]

> @@ -644,6 +647,7 @@ static int __init kho_preserved_memory_reserve(unsign=
ed long key, void *data)
>  	info.magic =3D KHO_PAGE_MAGIC;
>  	info.order =3D order;
>  	page->private =3D info.page_private;
> +	kho_in.preserved_pages +=3D 1UL << order;
> =20
>  	return 0;
>  }

[Severity: Low]
Does kho_in.preserved_pages miss a reserved range if
memblock_reserved_mark_noinit() fails?

Earlier in kho_preserved_memory_reserve(), memblock_reserve() already
reserved the range before memblock_reserved_mark_noinit() runs.  The
latter calls memblock_isolate_range(), which needs two spare slots in
memblock.reserved and can fail with -ENOMEM in memblock_double_array().

On that early return the range stays reserved in memblock while
preserved_size omits it, contradicting the ABI in
Documentation/ABI/testing/sysfs-kernel-kho.  Incrementing
kho_in.preserved_pages right after memblock_reserve() avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797802756.gi=
t.chris@chrisdown.name?part=3D6

