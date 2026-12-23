Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E37F8606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XP9hrpJ4
Received: by kanga.kvack.org (Postfix)
	id BCAD26B05C9; Tue, 22 Dec 2026 22:22:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B2D5A6B05CE; Tue, 22 Dec 2026 22:22:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A1C7B6B05CF; Tue, 22 Dec 2026 22:22:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DAB6A6B05C9
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:22:14 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id DB2988056A
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:12 +0000 (UTC)
X-FDA: 85573799304.16.E2F5C35
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id D766A140014
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:09 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XP9hrpJ4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996130;
	b=MQmpQC/MkkCThIGq4bOYi6Z9Cf9/kSjg+MBoKRymeP+e8UGpjrKBRZPkoomYEYgN32bmBh
	3hg3RhSHDLY/B02EFWuLUFA+YWzAjumtOWA5e7PLW7HtTFlXvKrN048RoxY+gZXANmSDfG
	trQzMXKBsRiqXA+r3zyKiR0QjwrFXTE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996130;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ypsO6Er17REH2FoECIDNOgEcT8kaAzu9TUB3JqU8If4=;
	b=k49Fu6tljUIie7eyrJNSURvqkN3gK6dYUZw3pXeO+cp8rCgi+X0dLScfPr0agF2tYM5gi+
	4BNEP0ENUQaySxBoAS8n7lRSr3ZgNceSvPdH5NyGoGfQ27opMkmXR+t4pcRRjyMI5zhoIv
	vcJrlkwNx631qkPHILDMM5dEyxxJvRk=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XP9hrpJ4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A3AAD40976;
	Wed, 23 Dec 2026 03:22:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5834F1F000D9;
	Wed, 23 Dec 2026 03:22:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996129;
	bh=ypsO6Er17REH2FoECIDNOgEcT8kaAzu9TUB3JqU8If4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XP9hrpJ4eJj8wlZYXNMmBVDmZEgM6K5kwqKVMN84/LtpsdLAzOQjcbRwphmfhwvtz
	 ZkNKiC8Ib70+YiEqrh9Z4vhPoV6aL0cGPuJN5Kr9LkUkFLKUuhUT2LOKNzJjpGOT9W
	 KL/UMB+ELN3ckteBuuING9onRtYeCzs9sbixQaGtePnz6FY1nOBKrtdwgQs3iSg23h
	 q4v1UaXbb9HyEClVSYg/uXeTlc7zSsjQUrt/IwWbLWdd8/un78suomunYZzXQKlodV
	 9VXu346oJmxHvhpey7WZKqYGb7xEP3a08P3QhuWopC7D3qYjpP6QfhLKij408X9mVc
	 /RhsboJHPhC2g==
Message-ID: <sashiko-outbox-285377@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 39/45] maple_tree: add VM_DONTCOPY forking tests
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Alice Ryhl" <aliceryhl@google.com>, "Andrew
 Ballance" <andrewjballance@gmail.com>
In-Reply-To: <20261222031645.121343-40-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-40-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:22:09 +0000
X-Stat-Signature: rwhh46wzpshkp7scnysa7bhbrca1agfn
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D766A140014
X-HE-Tag: 1797996129-79436
X-HE-Meta: U2FsdGVkX188bJZCNY0OykzuueIzKgE2usrQ3cxwdjAqVffSlEkrUKIaNF5ZSMSJyRy2wBfeo/4Mlkhvsh6ploC6KyBcKjPDpYeuUjTDAqacFJGCXeGsob40GS6qSxaOFTBOJTYWc/omGSou0AcmQI0gwlqCk1qOOPvztnLgrFhZskus2E+aRJwyyBWyjlfv3nB+Xu2NbVzeLsEf6rlCNUpaVgAdRdly9gYAaro/vi+tqkwbJ9obSS5FoZEH4ktua+n/Zieq96dOrM8U+7h+dpTXofcol//qatJbbXcQqMNtOVt9mxTr0+FlH3swW/YUje7Xf+NfrQkXSRdM+1VmZ/rgYIQ5oMD3YMiJ4Z6VecThjcaP/5dEkj18qOPJsEk55pnFLGWNI1orcu4nmsANS25Bd331f1R0p7UvKZmTVRlSZCwMvUfFnuJRjrhR+bTTxxopJoT5C/ifg3h+usbT5dYpNAPACU5buCTVcTnAg8Numokx+yR5dTJ2xwMKv/aWJsvAB7Wz3uujTLYIE+9x5QilO+e641zCkbS3/IfVka5pKV5SPENUzM3ZZ3qZE08u2SOmjRflDB04WECIvVHYH847WLxETrVKu4Z0RmPL8LY9rk8Ucwr6sewqxTXTG5t954y1LfOYceLjJ2219D/YkIMzl2L+BmKVj0wrLwJPYCyqozcHHy1XJ86/fiTTeBipTT9736Sht0UZfcrPagUIRTWrfq3VZ4gt0mcSRcbLUscHr4K/4NDx8Tgg6R0Gl5H71dfY1MBoqm6SpJN9sBjzWtHjkdOy85iZwFqk2mANwSMxu+WjT+cXGkV32xEUULbDQmb78+aOVFT8vfN+Qu6DoiCaUwx+51/HdXLqPcw+HXmulHFXn7Rhfo7X41KVo+ssIx9GI+xt94jOjHT0JmPYS3ZhnixMY0KSSq7HaBV8hPL0qn1iVvhLtjkvNChiit86c1tJ3yJBCVx68GR4pFX
 nzk8cDoy
 MzkXC6H2e5F7ny89ZDnZGuRQsJEcp7eWuDTdWFv8K92vXkmJ55D4/G+Jmm0CpYBlqNUHhNp0l5iaSFpiMoc/h+MA5cHvuHaoguwdb2hODWGYvMAeYklPNV4APi/jp6NGdl2gphzHp4zR0oyQBsfS4WSkidJWiBB4JuhT4Xd5sDmOTIjnFD7cqFVxLeVpEm21MrSmnjE0Mmn/H/sed09wM4f9LglXelRgjk8gwEp316wC6sMdtXsTpRNQNCpI1HufduD06Pw0waZnwkuNUh9stdKGbO3V+skcmukLGMh0gJnYIQOK3vrQUU0VUqN2UDdnIRriSfwQoUYD8O3H9KVTBgoi9Csw+Do/4njXDV/3fdoKGDe3dNV5dshG5LHgbmXxzbX7kkOuaGhz8vg1XX2kCb5wmPQt3WuC9Gb6iEdNNLNWdYdM0o1/I+HTf8qRoTZSbe8o7LbQzM2M/h8mKlAH12vARp4ogBqHu5qUgZTLjtunVy09xwu6g4i1ALS7bFE/6TxT4myD3x7U0z1HwcIbbtWYBHBWSCvMeSrQxINJFejAXNMlH2pIUqn5+p1SP2A9Ej0vxPFWogHrHlUFxN7yij9xnXZI7Azt/5b4KC76dz4E3KunKQGGrAce0P4V6OxVJEs75GjYfnvQKgJhBvJzDqPFHJhDkleG6rYk02R6mXCNVZmD8sZbm9GcBvZGJBXrIDIr2Joa+7VgnN/ZkKxcQY9PjwBaoTfBXgdRIb+0HmmgnjN3fXi9+mJHWm3cfoqqNlRYWqvLPLyc5qCNYMwk/w1CkFlHKLlunvjpmz0YSDktp35EWYRg3sYJ/yxieBk7OxuG5B20Xess8gr3a/ZnPk1wHjBnrZreDTlbQymuVxuu+Qj207CcDzg9/F5tW55ZvPm+jZDBFL3AkeYM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] maple_tree: commit message cites mas_replace_entry() instead of
  mas_store()
- [Low] maple_tree: commit message and comments falsely claim dense leaf
  collapse test
- [Low] maple_tree: check_forking_dontcopy() omits load checks for
  entries 40 to 200
--

commit 86c645310c2f77b94de4af4f002aea737ca729f2
Author: Liam R. Howlett (Google) <liam@infradead.org>

maple_tree: add VM_DONTCOPY forking tests

This commit adds check_forking_dontcopy() to lib/test_maple_tree.c and calls
it from check_forking() to exercise erasing entries mid-walk in a duplicated
tree while overwriting surviving entries in place.

> Extend check_forking() to exercise erasing entries mid-walk across leaves,
> root collapse, dense leaf collapse, and single-entry root pointers while
> replacing remaining entries with mas_replace_entry().

[Severity: Low]
Should this commit message say mas_store() instead of mas_replace_entry()?

mas_replace_entry() does not exist yet, and check_forking_dontcopy() uses
mas_store() in all four sub-tests.  Later commit "maple_tree: add
mas_replace_entry() for in-place replacement" adds it and updates the test,
leaving this commit's message contradicting its own diff.

> diff --git a/lib/test_maple_tree.c b/lib/test_maple_tree.c
> index 2cb24bd8c30f6..0b157b3f30db1 100644
> --- a/lib/test_maple_tree.c
> +++ b/lib/test_maple_tree.c
> @@ -1987,6 +1987,177 @@ static noinline void __init bench_mas_prev(struct=
 maple_tree *mt)

[ ... ]

> +	/* Collapse duplicated range leaf into a dense leaf mid-fork. */

[Severity: Low]
Does this sub-test actually collapse a range leaf into a maple_dense leaf?

In lib/maple_tree.c, maple_dense nodes are never created or converted into:
mas_root_expand() and mas_new_root() always use maple_leaf_64, and
dst_setup() preserves the existing node type during rebalances.

This sub-test only erases single-index entries and rebalances maple_leaf_64
leaves, so this comment, the check_forking_dontcopy() header comment, and
the commit message are inaccurate.

[ ... ]

> +	for (i =3D 40; i <=3D 200; i +=3D 10) {
> +		mas_set_range(&mas, i, i + 5);
> +		mas_store_gfp(&mas, xa_mk_value(i), GFP_KERNEL);
> +	}

[ ... ]

> +	MT_BUG_ON(&newmt, mtree_load(&newmt, 0) !=3D xa_mk_value(500));
> +	for (i =3D 1; i <=3D 8; i++)
> +		MT_BUG_ON(&newmt, mtree_load(&newmt, i) !=3D NULL);
> +	for (i =3D 9; i <=3D 30; i++)
> +		MT_BUG_ON(&newmt, mtree_load(&newmt, i) !=3D xa_mk_value(i + 500));
> +	MT_BUG_ON(&newmt, mtree_load(&newmt, 31) !=3D xa_mk_value(531));

[Severity: Low]
Should this verification loop also check entries 40 through 200?

This sub-test populates 17 trailing ranges [40, 45] through [200, 205] that
the mas_for_each() walk should overwrite with xa_mk_value(i + 500), but the
mtree_load() checks stop at index 31.  If a mid-walk rebalance caused
mas_for_each() to skip later leaves, stale values would go undetected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D39

