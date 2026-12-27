Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5034606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 18:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aVl+cytM
Received: by kanga.kvack.org (Postfix)
	id 988F36B00EF; Sun, 27 Dec 2026 13:48:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 93AA96B05B0; Sun, 27 Dec 2026 13:48:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 84FB06B05B2; Sun, 27 Dec 2026 13:48:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 5F1816B00EF
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 13:48:05 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C5E06A04E1
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 18:48:04 +0000 (UTC)
X-FDA: 85590647688.23.C161D3E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 264641C000E
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 18:48:03 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aVl+cytM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798397283;
	b=tpZnw/UuYUdG03WD8xsYCyLIr/AuViqqPB7i9cTC8c8WM2BMhABJWwp4Y94UhyP4qk9IoH
	PKl38BHyrP42xsPUK5WN+rBDP32CQ8p/tP7UrXhxw8PQSMHEVjNvmUYOf/u84nIOkyVUnd
	6yz6b0BsTvFDLvmtkPYOZWE0sT6fMEw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798397283;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ILMib85IhB+gzPXUVebQa+qHrpOKGgUg+eCF7+wXGSY=;
	b=JggAebGiM7p6osID0sVbfCn0/TI7IgPQrF4UzoR2YF8jwO3E5kwCTBsoiFIrRJUxmQcmqz
	6767jOkVlcnCiIbA2Pxi4bksVBQ4IReIn4mDTHanvLKdxAosifRQDczd5IHg+oBX9I6Ln6
	hCNSOMIKuSeZlCeYqWvzexJzC4JaMOg=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aVl+cytM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 56740609CE;
	Sun, 27 Dec 2026 18:48:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF97F1F000D9;
	Sun, 27 Dec 2026 18:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798397282;
	bh=ILMib85IhB+gzPXUVebQa+qHrpOKGgUg+eCF7+wXGSY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aVl+cytMURwk6YC5PQIkI6TqvwE5dXK3oIuooxdubPb0Omx0Mr9uLDqZi+o27CKEe
	 +yUDrEpCYAUS/UCmRCjafD+2IaVziiR0NHu0IS9Z8krB/3+fKuWlznRdntN9o17hNw
	 vf3OtMfTtxzpUdIJI8BWQW5TyrIjp0kbs5zd/lcnNUp6NspKlyykfNZlvstTcdDmDA
	 XyTVzkWef3ZukA8cDQ8o0BVmjy5Eg82C/nJOtwd/ZZdhOhKte9fdyd4OGdmm/4LTVD
	 R4H4SNn3k8akYNToUWDCm0mVmi9s7jGzicqrWw33AobtBrnsOtFaaH5kh4F2ZqzC/F
	 1ES2lBEYIAxkQ==
Message-ID: <sashiko-outbox-289754@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] binfmt_elf: Batch argv accesses on native x86-64
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hristos Nenkov" <nenkov2004@gmail.com>, kees@kernel.org
Cc: viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, linux-mm@kvack.org
In-Reply-To: <20261226184613.441731-1-nenkov2004@gmail.com>
References: <20261226184613.441731-1-nenkov2004@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 18:48:01 +0000
X-Stat-Signature: bfthf5f5c9j4as8f81tw3wcphq44h995
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 264641C000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1798397283-141874
X-HE-Meta: U2FsdGVkX19kn6NeRGAHA9liR1OPGg2UDpTJeZPFcplZnbFB0l1WoQgS4lCH6j3HX/MnCCWD0LwazSGYgRJlMIj95PLPToGFEuE2FXeGMmb74nhAGGLZhihf8y6PW6b0jUOKYjX6+GpWn/w05fv4k2qQPpSKUeCNtS25gUtrAP/ZGNzJMfRQxkpyRcU8rNKndpicdVMo8F3V5jdtsjfWbzAGYvJyn1ppgvdW2+DgZW4iXGUeGV4fzhDvRM6ov2W04nTClsfi8lHBhxVcPSrpzgc9whr2y459gRgoBAK0yzZnkY8wYE70cJa59uA8px7rjem/iT9Xrs+oNehBTec1VzACVDQmRm+Rlrhb3IQayimUmUK2wz4BzblOKDBKvGc6bguzz770lqMX8BjSopmMxSPZ2+FsaWMxCTfL9qLCVjj8OvLqiZGhZl8qMqwzoxIrHBJhLitV+3q/Rx1w7aCkedP+4aJ7cQYOCV5aru/Oi7baarFs+IHtODnrJ/gylAYcrc1mMHNVWQDpQqfuUBA/2MHVnV4r2cP2yt7IW77D18+LRkn87Djt0ad5MJoffSTc9v+64Rfg9YZ7ZsRuccOXchlRb8Po1eqcbsWKb+t809OZn8c2oJYWkm25/dmBnV8Q0HZnrdw0dJ27/Gkfxu5EuRc96XeHparz6eI5AboTJKsR1Uyvx+CAaNQZGXlOqpeFhwaW3cBOhO5b6BaFdJjw119ppnkjSCz6+4tTj2EzKSDS6xY2C4YMnuouBngRCK3wZKog04jCESKrFYJgF1BZcq33zbjRUHAU2OjbPlwTJj3Mg8hE6p+MYHgX+a11tYZ1gxGKaK+3cL0hrvjM2GxNFsgs9DGbZg08cGGxN9yPmNcZCY/XqYewdi1e0LvVv/Gqvl12HTAtBddhHOkQtH3H0aJ+e4UTUkSK28SlxQMlRvrPpT49N/gDxwLnxho6xKrTYwkDEVdJdbsSm+g8fRT
 AtiADKwy
 YrtUOtHKPnsn73POmenUMQTD8Toyl/dO3ruzkejBMZaUTHC3VarR3hVjkcOOOYB7tZZNpDA1/9WeacuZYPXzj3d6AnwHVwbPtHl36su7s0Cwfji+iRCgzAWSLs8PpvV8ReFzHQRZCJQaM2BryXQGhZhuZf2+gdKqnexYeRpAACjQ0mLJl/EpEy7urEb2KYvGClapvLzXteQh2sBA5ZNsoeNCz2GRqAGvhS6TfRTUT7Xw2xfmysbkyidS8mOH2q1IZ5tAHSQzu8wLavz4kvgDF0ZX0oWXVzv0chC90+kv9aTwRxttxDhijVOG4KrFxL7VD7RAEziVOE1HzvbFO7zDchWNcWNL2SQKZQk0fBTDWe8IgpTFNj1Mn3Qi6mXHZby5vffbA3klc8PEVq0bVcOwZBPJC9Q5vUaF4cJ4js/xXpMcGDLMUi04ftGRm7uaTv91791ojpEmapbkFTyupOfAaOl62H4Vspo4zsBYBbuXqNAarAexBQRwH7/KfEeW6siFmnSbk480Fi2YS08X9Mi0aZFL95hP3Y9bPhkWSi5ZfUpRdgr/XZbgB+FOF5YoQECymV1vx1EDnWeOBSN1aiH7HAf2RktE2LTYNB48A3HMaC+E6meUw7h+3TaXh/4p9ZFdQmTtt5w8+EhCkQSxbP2Gsqb4B1uF4AmymPoiI19ojlKwSOmNfQogVtsrdhvZLon7lVfc+2k9G1Y7eQ978xYubdLu1ifzVT4enIOSD3vPO+4/dzBMC/+QYRUFEgEKc52zBm+cBvLUMX9xpRwpKmCy5gOstrz5av5/ZFWTFAE9Z631Olg6j0QTdVJp9jg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] binfmt_elf: CONFIG_X86_64 guard enables put_elf_argv() on
  64-bit UML
- [Low] binfmt_elf: CONFIG_X86_64 ifdefs and duplicated word-at-a-time
  scan
--

commit a77da95df6db9ed5b6291cc0216e7d90f7458a7d
Author: Hristos Nenkov <nenkov2004@gmail.com>

binfmt_elf: Batch argv accesses on native x86-64

This commit adds a batched argv pointer and string-scanning helper,
put_elf_argv(), for create_elf_tables() when argc is at least 256 on
native x86-64.

> diff --git a/fs/binfmt_elf.c b/fs/binfmt_elf.c
> index 600c72decd36a..75a76bd8b31b3 100644
> --- a/fs/binfmt_elf.c
> +++ b/fs/binfmt_elf.c

[ ... ]

> @@ -161,6 +164,77 @@ static int padzero(unsigned long address)
>  #define ELF_BASE_PLATFORM NULL
>  #endif
> =20
> +#if defined(CONFIG_X86_64) && !ELF_COMPAT
> +/*
> + * Write at most 32 pointers per access window. Keep the usual store
> + * before each scan and fetch the words again for every new string.
> + * Return the number of entries consumed, or an error.
> + */
> +static noinline int put_elf_argv(elf_addr_t __user *sp, int argc,
> +				 unsigned long *pos)
> +{

[Severity: Medium]
Does this guard also enable put_elf_argv() on 64-bit UML?

arch/x86/um/Kconfig defines CONFIG_X86_64 on 64-bit UML builds, and UML
does not implement user_access_begin(), so unsafe_get_user() falls back
to __get_user() -> raw_copy_from_user() -> buffer_op() ->
do_op_one_page() -> virt_to_pte().  For execve with argc >=3D 256 on
64-bit UML, that turns argv scanning from UML's page-at-a-time
strnlen_user() into a software page-table walk per 8-byte word.

Checking defined(CONFIG_X86) && defined(CONFIG_X86_64) (or
!defined(CONFIG_UML)) would restrict this to native x86-64 as intended.

[ ... ]

> +			p -=3D offset;
> +			/* Only the first word can contain bytes before this string. */
> +			unsafe_get_user(word, (unsigned long __user *)p, invalid);
> +			word |=3D aligned_byte_mask(offset);
> +			while (!has_zero(word, &data, &constants)) {
> +				p +=3D sizeof(word);
> +				if (p =3D=3D end) {
> +					tail =3D MAX_ARG_STRLEN - (p - start);
> +					break;
> +				}
> +				unsafe_get_user(word, (unsigned long __user *)p, invalid);
> +			}
> +			if (tail)
> +				break;
> +			data =3D prep_zero_mask(word, data, &constants);
> +			p +=3D find_zero(create_zero_mask(data)) + 1;

[Severity: Low]
Can this reuse a shared helper alongside lib/strnlen_user.c instead of
duplicating do_strnlen_user()'s word-at-a-time scan under CONFIG_X86_64
ifdefs in fs/binfmt_elf.c?

fs/binfmt_elf.c is otherwise architecture-independent, and nothing in
put_elf_argv() relies on x86-64-only instructions.  Factoring out a
generic uaccess helper avoids maintenance drift against
do_strnlen_user() and could also cover the adjacent envp loop and other
architectures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226184613.4417=
31-1-nenkov2004@gmail.com?part=3D1

