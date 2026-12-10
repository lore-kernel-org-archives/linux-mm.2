Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13D88606A329
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 17:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MUfjJ5Rv
Received: by kanga.kvack.org (Postfix)
	id 2F84B6B0835; Thu, 10 Dec 2026 12:44:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A91F6B083E; Thu, 10 Dec 2026 12:44:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1E6AC6B0844; Thu, 10 Dec 2026 12:44:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 009556B0835
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:44:17 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7B01E120747
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:44:17 +0000 (UTC)
X-FDA: 85528797354.02.D14E32C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id C837EC0017
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:44:15 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MUfjJ5Rv;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796924655;
	b=zquSKBWd+0dd5/UpJiESzBPASSc8JQBqPaTBYaT6xjiDlVsNnUiNtULxPBoHX7XZcZz7YP
	9CVsn6191HvtwAUc3MGaMBLjy52uVOBFFzL+aSOZrjlnpk9lfRfkYFxgNR5JU7OhXiLV+n
	nuxeB1xP/e/tZDAg5E+qRc+nI2e6nkY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796924655;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+hIfXkadqCovVAGOQJTU4rYnDURtXmBANk9H4PhzrE0=;
	b=lJ/rwvQIUg7P+dkKmJhPw9X8mhN5FFp+9TEj9hK3lEfwKRZpPQRXZf7e2pN7BbMSIcqZlv
	xDmd4czZg7dlODYZcbr5XI95FuH5g3xpFQb0B80mdrVQ9/uZarljoeSpGoY/snAabK59uN
	M6z+YH1HO1oHDU1o2mCSGGy0+4PIPwo=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MUfjJ5Rv;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 50A4260E2A;
	Thu, 10 Dec 2026 17:44:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE44D1F0092B;
	Thu, 10 Dec 2026 17:44:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924655;
	bh=+hIfXkadqCovVAGOQJTU4rYnDURtXmBANk9H4PhzrE0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MUfjJ5RvmuBXSqyNwGwfVaX29+Ankcp311C3rtNO6dhj5S0YKze/tU+2OvyNmIjWe
	 ZNaPBlEGWvpcw2CC32/kBketHfI7/3CEGG7tsmMTCf+82HufiXtkNJKYe0o/dr2jqF
	 0GSqHKo5uXzK/1CLy5cIRLKyaxC50YbPBExe1kHrtD2a+ww2EyPdPA3uqv5AVS39Rr
	 fkOQnlIMWY52js33yFZ9I2ZUBv+ZMfZ3b+VFbpYH41NeOcbJGDlVJqFskw4d2PpfVU
	 SnKydYKD6hrsc9e+6U/FulB1C0AUDCEiDrKdU1ZpnOXBXobMEbk2jX23MS28wj5SfI
	 vV/k7I3M2ycsA==
Message-ID: <sashiko-outbox-261769@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH slab/for-next 2/2] mm/slab: simplify conditional logic
 in new_kmalloc_cache
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hao Li" <hao.li@linux.dev>, vbabka@kernel.org, harry@kernel.org, akpm@linux-foundation.org
Cc: cl@gentwo.org, rientjes@google.com, roman.gushchin@linux.dev, linux-mm@kvack.org
In-Reply-To: <20261210124722.154275-3-hao.li@linux.dev>
References: <20261210124722.154275-1-hao.li@linux.dev>
 <20261210124722.154275-3-hao.li@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 17:44:14 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: C837EC0017
X-Stat-Signature: 651qmbrihhf5cs4853wt7rmrzsgq93ws
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796924655-292490
X-HE-Meta: U2FsdGVkX1+fvC1Bu81VH5VEzrZ8osV3Zs91H+sa+y0ByF8eM7oVhko1gBrQx4GqWZ3BKeKBNxJLD7GaVduK0gEMOf7TTN0VRy8WMAbzycbtMZui6lEMs0fkdv6ykgzftxZSvckIH6n1Jju379OMV8dSCcolxuBHsTY4nGwI41YLRfpz5G5UzU8TXYOIeSqQ0dMn5B5F/2JcEx8AbdY0F2UeA1jP9iW2+jFkdImjyO5fNHZAf/HQNpK8XH9WsrezdSG4SuVM58gg0INyj1tyE9eW3QJPjf3aXmRMTg6UTabgzY12UVxPb08Wrs5VTzf6BrlaNdn5p8GEKkueINRwx1xO3Y2TTuS5F4uihlfEJ9TwDwhtRf76SfrfEiR17WlCEEdmlQEcHNOa1tX9Phy1FSd9t10yBnI3IkAF02CsnKFzpbQSdebA0WzggX3HQFFZ1HhMI3ZPbE7YXPjNV6ZnUzc5dPHDSAzVJeDHNYyRWuNBtTaGbZavFJrtA1VCydXIbFQenFovRImMYuWXo1agimAouEW9bzQyZD0AvpGsCZP2+zFQRjwLAVewODASq7hRPmWS6Eb2vxUq0dbUhD7nT9r5aycxPsWnbZmb+F9vJMvoYeEdMm35NztmgNBu68Nk7VyHNV5dZDSgu3DX3ueZETIumpOJOxijj20zrDWH8Xflzq+6toxHhkmFcZgxqMFr0xh3CgmC1XJpxJoKMZULa6ve45A1q5FAUnGtvw6IBH76TeQHOBhQKpj2IYnhSvHaU8QHtR9yK/dq2mA+W7KUbq6rM5rZxw12O0wuxCrKiRm3DwnjQvaeRLS0wGslprCzhH+V1Rrv2Tl0lfKpql3g2/ID1IaVNnVuU6jbgTLIG2wE5rUPjZfIQ/DlTv6F2IwBXN02PQG0pyAfpsv9/HtAm19iRRjj+Egicexv4ltZGkdJ/hbQZRtbScI99wBzVXOsLblwe3iLNs+M7Ftgcgx
 KbbZyetR
 YuCYTI8sVt9bDWGMICVFBnUCYCXvXpCU02ShLBDahfN/DB8LbUkmg7DK3SEMZkTK5bQSf4y1+os0LTgwgl2u+eYJxXKzhGmnHKNcykelEeEMJNF68Lh+SwG6n8zSAlSrtfq0RdyrKXuDg8KOZopihs0WsML0lWG7ieeZdQmrJEXldLAbvF030JyEkqVO10tGj931qbio22sMC/uKsk20XOeCenp672iCnND4NZUMShZ6mNKTYa1S/TkjGE01UOwnDX04cAT7pzicDXBpFXHTBLhO/rFGfyiV1B492uVvKdQl5lL5foe9kvHdVnA6CyXsqzxpsdxg9LvvcH2xIyZUCxVnkBB3xv99+ZOrQupyCHN+Vb0lcoCHJHzH91JO6kexEUmqasScGXC4GHRe0YzM5lv5yxrgsvtMwA8bHuOEgNkvsnk2CzUdNiB4EJcxE2oP7zdYoYBtSlEyoBRjYHNvFkY6ldoA3jH1tS+0As6QjvlGAGGX+1R4dxo0JfzZfFzuFilqgDIO6+ABn4OG2oH4bGHaPEy218AOHA29NNq0bMRxpHX5D//CyRyVSRIu4f+4iKxtMsO0fYuas+6jWRDYDUUJ/HYdr818ctIhSx7n2TOMUiAcMtcVKqkM8JfqQG+MxMyyIVP+VJIOeGOdoMI4tlGRS238sP6DscoGhmGGnaoZqxYkRaSYZmPN/jAEOmDwKtY6+n3qD9P93UgzrI56PuV6Js35oPGocu1hQOC2MgZ7DLg+AoU1af7LMxKOCLfolNjEmrPWvzohLrRZE7O9P1kYjN4n6Ab/IImXm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm: sysfs unique ID collision in sysfs_slab_add() for
  KMALLOC_NORMAL
--

commit cba6402a0d073bf46de5de54db22de812a285856
Author: Hao Li <hao.li@linux.dev>

mm/slab: simplify conditional logic in new_kmalloc_cache

This commit simplifies the SLAB_MAY_ACCOUNT and SLAB_NO_MERGE flag
assignment in new_kmalloc_cache() and stops setting SLAB_NO_MERGE on
KMALLOC_NORMAL caches when memcg kmem accounting is enabled.

> diff --git a/mm/slab_common.c b/mm/slab_common.c
> index b369b1d9c28da..14871e2cd99a3 100644
> --- a/mm/slab_common.c
> +++ b/mm/slab_common.c
> @@ -1024,21 +1024,17 @@ new_kmalloc_cache(int idx, enum kmalloc_cache_typ=
e type)
>  		flags |=3D SLAB_NO_MERGE;
>  #endif
> =20
> -	/*
> -	 * If memcg_kmem is enabled and this is a KMALLOC_NORMAL or
> -	 * KMALLOC_PARTITION_CACHES cache and not aliased with any other type,
> -	 * make sure it's never merged with any other cache.
> -	 *
> -	 * In other cases the kmalloc cache may end up being used for a
> -	 * __GFP_ACCOUNT allocation so mark it as such. The exception is a
> -	 * KMALLOC_NO_OBJ_EXT cache.
> -	 */
>  	if (!mem_cgroup_kmem_disabled()) {
> -		if (type >=3D KMALLOC_PARTITION_START &&
> -		    type <=3D KMALLOC_PARTITION_END &&
> -		    (!slab_tiny_enabled || type !=3D KMALLOC_NORMAL))
> -			flags |=3D SLAB_NO_MERGE;
> -		else if (!(flags & SLAB_NO_OBJ_EXT))
> +		/*
> +		 * 1. Unconditionally set SLAB_MAY_ACCOUNT for
> +		 *    KMALLOC_RECLAIM, KMALLOC_DMA, and KMALLOC_CGROUP.
> +		 *
> +		 * 2. For KMALLOC_NORMAL, only set it when slab_tiny is
> +		 *    enabled.
> +		 */
> +		if (type > KMALLOC_PARTITION_END && type !=3D KMALLOC_NO_OBJ_EXT)
> +			flags |=3D SLAB_MAY_ACCOUNT;
> +		else if (type =3D=3D KMALLOC_NORMAL && slab_tiny_enabled)
>  			flags |=3D SLAB_MAY_ACCOUNT;
>  	}

[Severity: High]
Does removing SLAB_NO_MERGE here cause sysfs name collisions in
sysfs_slab_add() for KMALLOC_NORMAL caches?

With memcg kmem accounting enabled and default settings (slab_tiny_enabled
false, CONFIG_HARDENED_USERCOPY=3Dn, CONFIG_KMALLOC_PARTITION_CACHES=3Dn),
KMALLOC_NORMAL caches now have neither SLAB_NO_MERGE nor SLAB_MAY_ACCOUNT,
so slab_unmergeable() returns 0.

Meanwhile, __kmem_cache_create_args() sets SLAB_MAY_ACCOUNT on every named
cache.  Because SLAB_MAY_ACCOUNT is in SLAB_MERGE_SAME, find_mergeable()
does not merge named caches with KMALLOC_NORMAL, leaving both caches
separate and mergeable.

In mm/slub.c, sysfs_slab_add() calls create_unique_id() for every mergeable
cache, but create_unique_id() does not encode SLAB_MAY_ACCOUNT.  A
KMALLOC_NORMAL cache and a same-sized named cache therefore generate the
same sysfs ID (such as :0000064).

The second kobject_init_and_add() then fails with -EEXIST, triggering
boot-time sysfs_warn_dup() warnings (which panic with panic_on_warn=3D1) and
leaving /sys/kernel/slab/ entries missing.

Keeping SLAB_NO_MERGE on KMALLOC_NORMAL when it lacks SLAB_MAY_ACCOUNT
avoids the collision without changing existing /sys/kernel/slab/ names.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210124722.1542=
75-1-hao.li@linux.dev?part=3D2

