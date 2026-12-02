Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 735FE606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 19:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ednCCtS+
Received: by kanga.kvack.org (Postfix)
	id 73BEC6B0635; Wed,  2 Dec 2026 14:18:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 69CB06B0636; Wed,  2 Dec 2026 14:18:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 58BCF6B0639; Wed,  2 Dec 2026 14:18:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 078576B0635
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:18:53 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 983C4A049E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:18:52 +0000 (UTC)
X-FDA: 85500005304.24.87531B7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id F0F744000A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:18:50 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ednCCtS+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796239131;
	b=lqj9oBJUzzlyii9RE97AVRXlTTlyTqDLLBQz6IeIyvi2ShlhvAwOZ9PtO4PDNfGPRjrL/W
	Y7JuowH02JAG80d+rs/e6qFfUXHxGAShHT+ZK88fnekBg1LBFCNwApityYCifjtbPyZjIx
	6arFf7jJRkYzghKooRWJOBCUbwLZrRs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796239131;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LUneWZOkVvs566l9d6EU8RnEkbyicG++tNbyd/aMtjs=;
	b=BKMUuG4yg7TtJtMT4Ij+ekhYVmWW0pcX5XNZevgRInNTb5cQuchp25/55F1Wh8xTYx6zn8
	9np7GTt61hA6xfMdP4Z2i0wU8NYuHvb+4kYeJBmwkXXMJ/7wg8MFf4Tqf6+/S8WvOkPRDm
	XagzJgH8BX36JxkCbAX/O7TJKHA1ID0=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ednCCtS+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8918861F01;
	Wed,  2 Dec 2026 19:18:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 085DD1F000C1;
	Wed,  2 Dec 2026 19:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796239130;
	bh=LUneWZOkVvs566l9d6EU8RnEkbyicG++tNbyd/aMtjs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ednCCtS+Advo5Tb5PmXf7k1W/LBJRyHfVZigfJRhrsWn0SoOaJC/Z0g5H0dN01Ayo
	 wzyRzDjlzOK0lLww1ZZQjCEIiKQb/zmrzSO2d+rcCEdRy/9iuZ2BKdH2EMWvC2dzWT
	 oOMaWmF7o1vmOVzjbQM9pfKpti0/W8ZB2tC8u1lfTOPEWU3M26ZMbczzFK4A5tf1dE
	 xmAHzmUfhKBJD5SDLun1zXdehjWM4POeQZaRF8Hjxft3AoZgkEhaBYQYnbiJcCurxQ
	 J9ECOWT4XSYVGRgRHzPgdN6ODo5purha0cvo78hnyAXv3mJpt/9htk/LT7jEv3yC7p
	 uy+70hS62QBuw==
Message-ID: <sashiko-outbox-246545@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] selftests/mm: free the test context when
 uffd_test_ctx_init() fails
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWlrZSBSYXBvcG9ydCAoTWljcm9zb2Z0KQ==?= <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>
Cc: "Peter Xu" <peterx@redhat.com>, "Suren Baghdasaryan" <surenb@google.com>, linux-mm@kvack.org
In-Reply-To: <20261202-fixes-uffd-sashiko-v1-4-a6f5a874334a@kernel.org>
References: <20261202-fixes-uffd-sashiko-v1-0-a6f5a874334a@kernel.org>
 <20261202-fixes-uffd-sashiko-v1-4-a6f5a874334a@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 19:18:49 +0000
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: F0F744000A
X-Rspam-User:
X-Stat-Signature: 89okexa9s5r458d5mx8h8qhdhdurt86e
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796239130-964937
X-HE-Meta: U2FsdGVkX19Bv6gYRKhjpehsf+WwKm4AXHI+G+l+Goi4iUUCsL8vfq6RMN0voKkAtoYtxyHhol2WWD2lueWp9LUJoXKP3HePNnp6hNnhRJezbEqi60Cq5MrwV5ehafg9ecHmvAktVwoS2aWLLpE+DjdD2iPhlWc8/w4kMeccHYdIBUJCf78R16zGvwxxuHrr5fotFOXQAobmNF3NnewJOyyqdTJnSAKrhKKtV2JDqQotq17jRFr+chHFbdNte6ER6rGcyLl4BLxofRv5lBd8mq7HLUX2yn3rmxNKsFGOQBlsBrJSxly4xgkiUBZaMP+FFC2A25dqt8cuZames4KUm3k5GaZDofrCIA3S/qPKE2JZA/fu+TfELjmnmUl2oA1qhHHOWE1oxcsbTMMcMZorrclu8j5M0PuuMA7bRdulZKTf6TsFK1WOAC8/yu3/B4VGwOpbGMPO1M08nSi/A8Sj4xscFMJPBt2DNpJ0GGOjOQzX8MN3/uHXvP9o220zEwJDjVZ4wtK+Hxlf0aVu8JjRkmgf2DqYfyGvzNe6/qeoRdHZcf/ju5pnQPR1rGr1kCU5xXr1pRixVWhmkhpiY32gueOooVytpoiKvGfW3DdRIGrGy1XjHKMhrPhfctcAj6xPC83Hn/+lbbwJ2HmewPwAELkSGfchT4Pn+lUwiSQLXPIBtGF111qXx7k/Gx4RIwH/+z/2r8jcN75WrF5DYwAxjCU7ZbD5foxlEy2u5Y0dsccrggcUuMAU1uXvHVZ4IgMOJGGrH2yVqr1NuU7r/QU25dcKOJ0pFjTO7KUQWp7SELLspeLDuklsyQop9r8rirQWPECWsrw3ER5seK2ZPiLwz6asYr/EmDgLig18aLq4K5+zauZKOAjrUb8HuzxXywxDB/M2gIlVx89NwcUrC2BIpi66OrSyv0SDTnb5vVHXLztkQM5OjsxStpwUb4jyILJ2LpXHbAYGvvdBIMH+sXw
 o5r6UPH+
 YGKCtInQu6nnaFqu7OaAkrMe/w51m8g00yCxRUI6zO3luxOANR4AJSOb30Mtt4mfm7casMp0Q/5+KXduf3whXJjp5s4NM4Fry5MDLA48bgK+yGEo/zkjCJ+EDC7hfgFkk79k+XdNW6h0KKLDbEUjOpEf9MlJKeP5HPga95Ge/mGOS+On+QS1tafzaML6iXR+TR6GWYw1uYbMw/TnqM0Oo8ABSCFDf4sDwXOrvmGQrLhlywdKMgPfiXzPqMcKMP3SDyCToWIPfmAW1CVF7E3UYFc4xRtduIYYhEAahk2PslIsJAcKxbUnb+b6hYq+ao0UNf1U+qyhsz3Rp3zvOp6FMJJMYfK84XJl4lXy//qBMekoqWWWsz5MgHpagAFRHxsTCeFePatT3f6E8J2WZKHu4E/4K2v+HvjcJLzocvQRjyOsY6F/OkoyepK/arbawoo61ie3rDX1YJqG8s2Wa3KqgW9Buq5aM4Szddc3FAYmY3KwnpMFyNlKXRVuNFV0TCcSxeHTbs+bu7dceocpOD3c1zAZj0lhVxip/bk7JFsKndFfpY8kK/B/usuVZ23M3lSBSfE0meV0yuljNV+jhLwob6LWByROtIAit6Zo2VpzGWuXIP/E/jawHGHSp4QKx3OimmvL6fKtvMtOGPserlHkCnSyRXg+niHATx32/O4qdraodMkzW3GSXzqJKv+51AejeOxhZzmTlTzrBWylnK727O3jqb8Deu71nrwQvJf6fUPR0PWxyB19KMrX8Pm0mRLRBS0nhQ+L+M49MRRd/kuaeN8L/eRTnAXms6Wvm+sAZqGi0kqfb19anvyGrSVPKjosyEcS3g1b9L1Slf2YM4I3IvJaptPQ5buMafE5QJe1TcgN+XNjL/D4cLsdSc5H9VX3ugnUZ+TqKyi3UcYQ=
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
- [Low] selftests/mm: uninitialized gopts fields used in
  uffd_test_ctx_clear()
--

commit 8ee91369181d6477837e66884f6a29b9ebb0157e
Author: Mike Rapoport (Microsoft) <rppt@kernel.org>

selftests/mm: free the test context when uffd_test_ctx_init() fails

This commit cleans up the test context via uffd_test_ctx_clear() when
uffd_test_ctx_init() fails and initializes gopts->uffd to -1.

> diff --git a/tools/testing/selftests/mm/uffd-common.c b/tools/testing/sel=
ftests/mm/uffd-common.c
> index a76851aced4d0..284cd8a9150d5 100644
> --- a/tools/testing/selftests/mm/uffd-common.c
> +++ b/tools/testing/selftests/mm/uffd-common.c
> @@ -325,6 +325,7 @@ int uffd_test_ctx_init(uffd_global_test_opts_t *gopts=
, uint64_t features, const
>  	gopts->area_src_alias =3D NULL;
>  	gopts->area_dst_alias =3D NULL;
>  	gopts->area_remap =3D NULL;
> +	gopts->uffd =3D -1;
> =20
>  	if (uffd_test_case_ops && uffd_test_case_ops->pre_alloc) {
>  		ret =3D uffd_test_case_ops->pre_alloc(gopts, errmsg);
> @@ -337,20 +338,20 @@ int uffd_test_ctx_init(uffd_global_test_opts_t *gop=
ts, uint64_t features, const
>  	if (ret) {
>  		if (errmsg)
>  			*errmsg =3D "memory allocation failed";
> -		return ret;
> +		goto err_clear;
>  	}
> =20
>  	if (uffd_test_case_ops && uffd_test_case_ops->post_alloc) {
>  		ret =3D uffd_test_case_ops->post_alloc(gopts, errmsg);
>  		if (ret)
> -			return ret;
> +			goto err_clear;
>  	}
> =20
>  	ret =3D userfaultfd_open(gopts, &features);
>  	if (ret) {
>  		if (errmsg)
>  			*errmsg =3D "possible lack of privilege";
> -		return ret;
> +		goto err_clear;
>  	}
> =20
>  	gopts->count_verify =3D malloc(gopts->nr_pages * sizeof(unsigned long l=
ong));
> @@ -399,6 +400,10 @@ int uffd_test_ctx_init(uffd_global_test_opts_t *gopt=
s, uint64_t features, const
>  			err("pipe");
> =20
>  	return 0;
> +
> +err_clear:
> +	uffd_test_ctx_clear(gopts);
> +	return ret;
>  }

[Severity: Low]
Can jumping to err_clear cause uffd_test_ctx_clear() to use uninitialized
gopts->count_verify, gopts->pipefd, gopts->area_src, and gopts->area_dst
pointers?

In uffd-stress.c, main() allocates gopts with malloc() without zeroing it.
If allocate_area(), post_alloc(), or userfaultfd_open() fails,
uffd_test_ctx_clear() runs before gopts->count_verify and gopts->pipefd
are assigned (and shmem_allocate_area() can also fail before assigning
*alloc_area), passing garbage pointers to close(), free(), and munmap().
Should uffd_test_ctx_init() also initialize those four fields to NULL at
entry alongside gopts->uffd =3D -1?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-fixes-uffd=
-sashiko-v1-0-a6f5a874334a@kernel.org?part=3D4

