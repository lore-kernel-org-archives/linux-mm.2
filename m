Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7F3AA606A333
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lG2PSOcs
Received: by kanga.kvack.org (Postfix)
	id AB84B6B05C1; Tue, 22 Dec 2026 22:22:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A68A16B05C3; Tue, 22 Dec 2026 22:22:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9318F6B05C2; Tue, 22 Dec 2026 22:22:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6C74E6B05C0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:22:08 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 784E51A0589
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:07 +0000 (UTC)
X-FDA: 85573799094.04.3D9300C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 6F73240009
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:05 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lG2PSOcs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996125;
	b=R70MXsaUWqSjj9oIYj4I7KwzAybezBTV6LpkTdAjTg/AqpdjEZYZZ2uUzn8rpj5FvxbaHn
	Vlj2tuqHHMuuVaypSPP4StaUTBq2xwRycJBhYd9glbRUkYWaA+/tZVgykwhyA6jwIjhr1e
	ruO9jfLMEwLhVN9rbn4JeJgNnCRPwGc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996125;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UX5FiaNOUVxsIjp+i7e1c4ZlNKYwgYXDaoJs3SYcXq0=;
	b=bth58pyxaalzZQ4axd4mqUEM1XCBz7nBxnYzl0XJ+N3XHz2rBCAoL5g0dYJHqs3pn0AAwH
	K0NIcQtnfzBPuwG05MdE0VZaOMYoPH9YScgamfpqNsf+EsII7Om0lNKYaz9qQCJ5ecPN5W
	l+K+Zowfhz/3iQTG6ldoC42NxWxy4zg=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lG2PSOcs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C47C3416D8;
	Wed, 23 Dec 2026 03:22:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C7E91F000D9;
	Wed, 23 Dec 2026 03:22:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996124;
	bh=UX5FiaNOUVxsIjp+i7e1c4ZlNKYwgYXDaoJs3SYcXq0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lG2PSOcsK2TY4O/ZkiqybcdpWvzi66v4mJ91xECDeWYxm1oCi9C/glCo8SsmUknaC
	 0H3ZOjhA8Etun/GA3fftsyHdgQpExIxRZW5ACPsd+dE2qDneGRp9myTH/CkeFXLe5S
	 gz9mavLpQamhSrfctkiUCLiShhKU2YvzVSwoQ4zNoURuiHoHpH1H52rvui5CQmUL2P
	 hBDfvlV0BTTDnxycgDruMD6q6/qi9zI+SLX5bitNaCXeZnTvvZ+emaCu6TowSqKH5G
	 XMww/MC73/PJjHna8OWagBc7/jn7jAF60duB9seD5Ou7vLshxxxGwAhHPexUJ4maMY
	 nYZnQBoCgEmUw==
Message-ID: <sashiko-outbox-285362@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 24/45] maple_tree: test mtree_lock_nested() in
 check_locky()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Alice Ryhl" <aliceryhl@google.com>, "Andrew
 Ballance" <andrewjballance@gmail.com>, "Matthew Wilcox" <willy@infradead.org>
In-Reply-To: <20261222031645.121343-25-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-25-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:22:04 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: ye853h1j5dfmqswpshrw55x9roudsfsw
X-Rspamd-Queue-Id: 6F73240009
X-HE-Tag: 1797996125-640592
X-HE-Meta: U2FsdGVkX19nucyJJ18VNW8UPv321X4htpZ4On6AbIKty5w8GLOdJbI814U65d5qHHC2rZTr/G0liBhG7S3cXy9oRxHMyFc5WsZrZKLzewVFOsdW85UyLjU+yoL2JQNbccDXcK0nbRYjs9xxkmr4r+I0G5xE27Y3ajbp76hplNn67vb590INwyYzUzmf9cyCphtZ47+okYheRuYqEoWAUz4r1zrxOUxU801V09O1YF9UGUk3R8QmiEQZsX1QzwFRqG02SBs20eGmuy46ARMsei26W3aQbATk0DYakgaJczVb1F7ncJE8vNYpzZ2BvS+2zsOZgM7/hsWY09ql/G2EvqvOp6wV1bJ7egztF83PYFCBFR02ZlbQBmGbpnlfrzBEkrmAIMeL63b3HbDVYkVmxJB7y3JNncx+cyxGHLFhSUxRGdqVnkwc9fu6tfI7MNuykgiL8Jm1GLXP1kJBPxEj9kdFb+yXju9azhx/aRjHAlcEQjajswmgAywVgumRM2k6tlcXKdgRyPcBlxqgtvclTTGiGybObJeb4Qa0MmZztRElRJKTrS8dBjRGCTI4HKtAjW6+KBGHxQ7a4ACCZTz+vcaLDqiiBa+H8l7x/Lle9o7dJZZi+l7cwZQOsF96F+Mqiqel0PFEVd5Db/jqTP5rORl/zHcSQ1HxmbPOXdr4n0exp71xcHlUAFcYFdazgGIHdMriY82xKsGecQvhbHesoFYnICquEcaLXoWsz/lQ91OqG76T7e9dxpsvp0WgjD5I/6ZAJGEJ3OImcVVVn8dWwXPARkerr3Dr+81rIfi6JndbocZbQLCAf7tFbpu3MCBGhWUBdp/4DuhIvFJ/FB3LlnHckwLugft/DbnKGuPo2k07b8uiEOEgBkOFdK8nsP6URogvqlVHRy3KvKXp1OiGxG1N8re/VuvPrc3txoSrBE5ipEd0/PhWptYV9mOmwQ5zUJ+9kcXR3mmW6Qzfrve
 CFPInUsX
 Sl+Ffeg4fsX+Qcl10FMJGv5noC0nBtVgudYT3DRbz50ffbjO4RawAGN7FiBVZs6MGaOMqjCxGCZ7bUyTvEKXyWPI30hpB8KoUw87aPaLNdiS3n8eSxQlZNtwbwmCqNksqiF50p1SFyvBH2btrXjhloaB8eXJIyd6AwsME9gFCrlf/WuKenbyUV3iYinYwTm/D4OGOv6PEvDVYmUGH+0p1nwaYo8oKrtEICqgoaZdDmgFu0VTZhTeO71XUG9/gLUgXqMOwt4mfaIwk5nVwd+cuAsD6DswOTrLI4FrNckKDwPamlCbcLJcIyjUDOnlHxyRIX2Oc+vNX2TKCK68pDF+28LqH3XNfB7ZlkJIMjXPWD/I5+//VfqVlTUcufhzqcnUzeE66DwWhPvImib0k5lcRoonW9ruK4KpxQgoS7Y2AP16kvYvHs8Pku/66yU5y+lJfwPVifyzkLETnPRIxVrUiCN4peEnbDwfWxH7sC7BIkL/wEk1EnvCUfxLc3YCvam8R8bKpTsNfk2AWekZNxRhCP0NpqJxBLdTGAbOE7GwjrrGkuzNDDkq/87wXXCuBri8/Y2362C2Lwv82+bbBxwJ3I03K3DZveXhcKM8qX2Lj8IheDmySgufSUb4xxdnWrHSk4cb5NxhUiBzh11O0kyAAg3r/XfxOwdXt8yfQsUZiG1XXyENCyNigXfTkB2w9g2B1otPeyox9Zo5c6KKBVKBLCg99hxbrqvC+O5cVXMu+kSRVbofdyRAunER5h4f2/VkbOrXgRbxMUhTB7L3LAlu7uHlip/cSYq5QRBBN/dbD/LfAL/OMpeAe2/aeWi1eOObGTGeyfB0q4ZI/9QOh6kWiwIk/nUEFet7DD4F/f1xCfouRgJaDA3hbXkbnea8ZxU7XFb6XtJ3CuIhZERU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] maple_tree: check_locky() fails to compile-test
  mtree_lock_nested()
--

commit 93265f8031f526ae3e7067361b9be445bbdbc1a0
Author: Liam R. Howlett (Google) <liam@infradead.org>

maple_tree: test mtree_lock_nested() in check_locky()

This commit replaces mas_lock() and mas_unlock() in check_locky() with
mtree_lock_nested() and mtree_unlock() to compile-test mtree_lock_nested().

> diff --git a/tools/testing/radix-tree/maple.c b/tools/testing/radix-tree/=
maple.c
> index 220a57d6b6740..9183243480a24 100644
> --- a/tools/testing/radix-tree/maple.c
> +++ b/tools/testing/radix-tree/maple.c
> @@ -35859,11 +35859,11 @@ static noinline void __init check_locky(struct =
maple_tree *mt)
> =20
>  	mt_set_non_kernel(2);
>  	mt_set_in_rcu(mt);
> -	mas_lock(&ms);
> +	mtree_lock_nested(mt, 0);

[Severity: Medium]
Does calling mtree_lock_nested(mt, 0) in check_locky() actually test
compilation of mtree_lock_nested()?

Because check_locky() names its parameter mt, even the broken macro before
commit "maple_tree: fix mtree_lock_nested() macro parameter" expands to
spin_lock_nested((&(mt)->ma_lock), 0) and compiles without error.

In addition, tools/testing/radix-tree/maple.c is only built by the userspace
test harness, where tools/include/linux/spinlock.h defines
spin_lock_nested(x, subclass) as pthread_mutex_lock(x).  That drops the
subclass argument and never exercises the kernel spin_lock_nested() macro.

Adding a call in lib/test_maple_tree.c that passes a tree expression not
named mt would compile-test both parameters in kernel CONFIG_TEST_MAPLE_TREE
builds as well as the userspace suite.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D24

