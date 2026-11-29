Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A80AA606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 06:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EE3LeoXJ
Received: by kanga.kvack.org (Postfix)
	id 635466B05B0; Sun, 29 Nov 2026 01:52:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5E5CB6B05B1; Sun, 29 Nov 2026 01:52:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4FC3A6B05B2; Sun, 29 Nov 2026 01:52:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1CED56B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 01:52:57 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 78DED1C3E3F
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 06:52:55 +0000 (UTC)
X-FDA: 85487239110.28.E2C222A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id DBEA640003
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 06:52:53 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EE3LeoXJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795935174;
	b=PE/RjOPPwneQES8+/u2c1AdBF+jQLjjZ+WvCOqNJ6ZerHqxuUedKh89fQ9Ina6WTnN/LMv
	aQbJ0JKX/Hur98AVpfMkqa0vh+GqIx74OeODqUuSGl0l8RHt7+hG+TQkbQE9mzQ/guSHZT
	//o8D7af5A5MThmB9iMtvnFMkUUey2I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795935174;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=edAB3xxDEcz86zDej+FS8Smn7yZdfHwOOO7t0IsYmVA=;
	b=uxtXR+s9rh1rRfpah8PIiXZwcGMTHYGYqYC2CYlP2wterQ0BhIhybhYXl/6IkAhk4UmzQx
	xe7mu5BsW8wGk9qAww7jFGw2kW2YWVERvyZmi0uM88yVXLFW+mFZbwv7mz2LXoqeTE4nTe
	u5hgY0MTUew1xibJ5c30+19laKZaGUA=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EE3LeoXJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6C1D76014B;
	Sun, 29 Nov 2026 06:52:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 434D21F000C1;
	Sun, 29 Nov 2026 06:52:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795935172;
	bh=edAB3xxDEcz86zDej+FS8Smn7yZdfHwOOO7t0IsYmVA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EE3LeoXJnDv/z7eplyn6n46K4RgKKD2SWQTkZwMlYVQpBez/+THr4/B9Z3iXjDEEL
	 PZcBI96bNX+xEko4BogYhS+R170CPa+zjlOgbY3Sv+Q5zWwCaEMOBDm+RtD8YFdwd3
	 +YGosMq9G2fuVyvTw9Nmgx9sMdDlvtb/rlfbzK+t+HGC3be8EaeIS2Z/uNenpAemG0
	 7EafRdEPRPygukP5CQuWAPnWABc0GCu8Vu6wqx7O1KryPSIJecyHxiOraQYCJKdo6Q
	 YGtUIvNWpd0+45MZn5rI9mhEot/7g6YvBncgqGCNNslSxD1O1Qay05fLJO25pyuCV3
	 uC7ZqAMk2wS5Q==
Message-ID: <sashiko-outbox-239349@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/9] selftest/mm/memory-failure: keep page-cache files
 linked until cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Morton" <akpm@linux-foundation.org>, "Kurt Lin" <lylin1023@gmail.com>
Cc: linux-mm@kvack.org, "Miaohe Lin" <linmiaohe@huawei.com>, "Naoya
 Horiguchi" <nao.horiguchi@gmail.com>, "David Hildenbrand" <david@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Shuah Khan" <shuah@kernel.org>, "Muhammad
 Usama Anjum" <usama.anjum@arm.com>, "Amir Goldstein" <amir73il@gmail.com>,
 =?utf-8?b?RXVnZW5pbyBQw6lyZXo=?= <eperezma@redhat.com>, "German Maglione" <gmaglione@redhat.com>, "Miklos
 Szeredi" <miklos@szeredi.hu>, "Ryusuke Konishi" <konishi.ryusuke@gmail.com>, "Stefan
 Hajnoczi" <stefanha@redhat.com>, "Vivek Goyal" <vgoyal@redhat.com>
In-Reply-To: <1c93b263b19d4465899bb81efd62bcb3.4@linux-foundation.org>
References: <1c93b263b19d4465899bb81efd62bcb3.1@linux-foundation.org>
 <1c93b263b19d4465899bb81efd62bcb3.4@linux-foundation.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 06:52:50 +0000
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: DBEA640003
X-Rspam-User:
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,PDS_BTC_ID,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 3bajk6t36ufeqwzhjyp51wx8tu4mq7np
X-HE-Tag: 1795935173-964448
X-HE-Meta: U2FsdGVkX1/VDhe3ZFBDsM3LKI4kGNdnYO6FpR1FFIrqm+p5ZfPku/KiKVspg4hM2QzXNu9Xg4nXY5rpDjREgtkxtwLX57xrvmni9AtLsxXTNjbWavZs++/ZRfYItIDjyOu/+NrGZzukp2ZcvXU6JHXq7lRLmSWAOxCXL47Ug+cKi3jpIH4Qx2+dv9WlAWqZNxFMvwWP6YN8PZqKP7nfrVeJIub6duD+H+uSVILWLizEJ4l0Ot5yXDQAv8K9J9A6OMr0oUA5OvzixWSqskjW4axbkIlOjXZCRLIugeLpZ+MJ6WRoFg92vNhbmYk10VzjYEgyBkPvUU2NqV2wGIukJg7hLjSbKcJxMlLmxsB391ldtTyFpze3nnPYC3vxBOVWpsSnwXWFMos0UCQTDzKJy8RxcPqs2pVDmGNesXjBHoO7XoNg/qbqqQ9e2Qx/KrqacMaPtkHD6zpkKteRxdpaTs+l7PJTpbo4N7nFAUJWqdn5GQib3TujNK6SiXsCC4lJI7UkYtJGepOH6+EDn48bAYzUEU+yFnBu9VCln7C8c0El0suYCedgG8AOMcLQl2Y+Wq+0DOd+8t29BR0d5SrFrLmAu2P+iyTSP75mO3pkSC2uJS1brAWmtGE9AXqHMG9sRHY/+GpP9BSOI+rZMPVTmOjepE0pibIst87GI3kLLZdoBUx2rWiTOj+QKCSW+7yhtxkmebrnK++Cp+clduoGn4nuPTkvJvxIp9n6IFVA3uoPMVDDuI6TIy4sVjNzeOJWaZoRIhUR1r0Y6viMWMVnzpO0MuyhpuBuqp9MznLjFn4Lu4PSNtD9J5SYAW7x2BYylACvHcREnB2HJrsYshukN4SOkwrSl0X/cb2upeB5+Ogo5p/oVQQwLNYoWZyelxF/XdBOCBLqfF52Fp6boSbyAzHnEnLxFK7YpH24UODqs0isgASqvnPy4VZ4bpCp2XmMyP6S+O1Y6OToFgLNRro
 DL7dCbrh
 7QcdfI9Rm81EsZ4yNVMaobF5eId0IQ7kW/FXIy7DT1ND5/FVHtphXSYKDETUhSFhXHQjUOrHzDQx/NUu5iPHL+wG/Tpj2ZEj0VreoZPQ/MjFK3g5bm+KEdV3Sy6W6IyyTJ8ofwkZdgTVIy81xj+XqPmrK6OPz+GSRhviWOBxybPO9khMBktz7d4LLG+IwfVNtxL2LM29LHqAZFwwKeNBjFROFt98V+2ODELLYpP8Ev13ParDMs7JHEbcKGSFcNKSNoN2F9JdcddFSIu6XpgAguUW6DTPx7Rsmwg4uWGug4NUp82ylly86eDAJD0ayAR0eNlDxqeEF3kqT8w4B5pj0Y/xFkpSjtsBFnGpxrNeHhpCX3lBlnf5h9GCVZ7pISsC/JUKBLvAqLz4hnhvh3jxy6JedEBDzKSRBIaou2TWyWJgeX6PfXqB3tERR2pdI1S+h7ynH8WcHc7AFek+XrsOT9rxgmS8NjgznUmUrWhIbFjE02BxaDDXahkzNLBedJq0vwr9u1/vGvj9W5LzvzIhCJw4gQShrW42WXsT+hhuAE4BrsIsEturmdiXNSyNmw0DhKExxhlqZQ0vViJA9AlNh/9VkbJfLafAL91Rf6nKaXsfnvlIsFodxgulik/mx1Em8GN3JXUtf/B9fGniR/lP0E9LRJi6sRNhDLPsfE+fdlHwTIj/puvt4qRF2U+bY3cIIzhqyznugYyOW7RHnC8jro16Zv449O3OX5vbPbIPepSocLg0WdsMwIFc60/uW0mruANqLvN8+oyZsa4GAkUmuTqPJnz9TALhCSiEQ5FYpwuOEdhcbhcfAba0kP3Ekyg+2dxQkco1WBa8Rfo8fh8qSAaaYfl2YDJ44BNOMqDc61w0NdfCFQxwjvOnCGVu9IkzBBJKG3EZtB5X6ComuB/B574oocnsHacc6cP9LUEn733mRlGIlyfSKxV8JKE4lglIVphm1+G0rb3gqrilQ6UCWQOSlzA==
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
- [Low] selftests/mm: test files left linked and untruncated on ASSERT
  failure
--

commit ab1ec762ba7c473ad6543ed54c4b3f4498c666ae
Author: Andrew Morton <akpm@linux-foundation.org>

selftest/mm/memory-failure: keep page-cache files linked until cleanup

This commit delays unlinking the page-cache test files until test completion
or skip paths so filesystems such as CIFS and 9p do not fail fstatfs() or
ftruncate() on an unlinked file.

> diff --git a/tools/testing/selftests/mm/memory-failure.c b/tools/testing/=
selftests/mm/memory-failure.c
> index f94f2168e46c5..3812d57bdee64 100644
> --- a/tools/testing/selftests/mm/memory-failure.c
> +++ b/tools/testing/selftests/mm/memory-failure.c
> @@ -266,10 +266,8 @@ static int prepare_file(const char *fname, unsigned =
long size)
>  	int fd;
> =20
>  	fd =3D open(fname, O_RDWR | O_CREAT, 0664);
> -	if (fd >=3D 0) {
> -		unlink(fname);
> +	if (fd >=3D 0)
>  		ftruncate(fd, size);
> -	}
>  	return fd;
>  }
[ ... ]
> @@ -362,6 +365,7 @@ TEST_F(memory_failure, clean_pagecache)
> =20
>  	ASSERT_EQ(munmap(addr, self->page_size), 0);
> =20
> +	unlink(fname);
>  	ASSERT_EQ(close(fd), 0);
>  }
[ ... ]
> @@ -423,6 +433,7 @@ TEST_F(memory_failure, dirty_pagecache)
>  		ASSERT_EQ(ftruncate(fd, 0), 0);
>  	}
> =20
> +	unlink(fname);
>  	ASSERT_EQ(close(fd), 0);
>  }

[Severity: Low]
Does a failed assertion in clean_pagecache or dirty_pagecache leave the test
file linked and untruncated when jumping to FIXTURE_TEARDOWN(memory_failure=
)?

If any ASSERT_* check in prepare(), variant->inject(), check(), munmap() or
fsync() fails, __bail() runs FIXTURE_TEARDOWN(memory_failure) and aborts
before reaching ftruncate(fd, 0) and unlink(fname).  On filesystems without
error_remove_folio (such as 9p, CIFS or FUSE), cleanup() -> unpoison_memory=
()
in teardown then runs while the poisoned dirty folio is still in the page
cache and fails with -EBUSY, leaving the page hardware-poisoned.  The file =
is
also left on disk, so the next variant reopens it via prepare_file() without
O_TRUNC and inherits the poisoned inode (until a later patch in the series,
commit "selftests/mm/memory-failure: extend page-cache test files with
pwrite()", adds O_TRUNC).

Recording the test fd and filename in FIXTURE(memory_failure) so
FIXTURE_TEARDOWN(memory_failure) can truncate, close and unlink the file
before calling cleanup() would handle both normal completion and assertion
failures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1c93b263b19d4465899=
bb81efd62bcb3.1@linux-foundation.org?part=3D4

