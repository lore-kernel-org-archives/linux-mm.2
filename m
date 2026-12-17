Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3BC4606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJdADsQy
Received: by kanga.kvack.org (Postfix)
	id C7BBE6B066F; Thu, 17 Dec 2026 16:22:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C2AE46B0670; Thu, 17 Dec 2026 16:22:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B1A0A6B0671; Thu, 17 Dec 2026 16:22:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 84D2A6B066F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:22:29 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C9002A7C44
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:22:28 +0000 (UTC)
X-FDA: 85554748776.16.9349F0B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 1710B140008
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:22:26 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dJdADsQy;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797542547;
	b=0IfzP6P4cozNw3aSRb8OVxgzuglwhEXyFn7kPq9c3MArBRdFD9OweNVFUSyOlvYmrTMbwl
	WvGz5VOlKPQD/xd3dYqXi1WyaaPkRn5V8Loi+YHGCMKu5yAPBP6Ae7Zp0l5XsagL7/AgdI
	FPze5MHfHBLk8w/9xbkt60023lmt1MI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797542547;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Y/VI6cAt84CSSk/gmerNonddnIdvRWXN9B2Vr/k0WPg=;
	b=2uYC0meV2CCmQgvH1s7VJ/bvP9pv1ATRG3E9GuGRQeL//Q/XqkecrJN5ooxUlkoMeA4Ft4
	QCyERbUMAl9/QojKrB2R8LqEYAJQNl9rIo85H6NzyJaCt4BIMMHYHT3+dPp2g8vvX2LgUK
	/nM+5GAgBpWM3Y9RKciPPv4ci8K/a/E=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dJdADsQy;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 58EE6405E6;
	Thu, 17 Dec 2026 21:22:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5802E1F000D9;
	Thu, 17 Dec 2026 21:22:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797542546;
	bh=Y/VI6cAt84CSSk/gmerNonddnIdvRWXN9B2Vr/k0WPg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dJdADsQy8miwj8mbN/nf/4ogiH1tSpV4xclRTTXPWEpfUKJdq+lq4GBcj2G3NcvY9
	 S17t8Z0lGdKvmqP1gqlDXpiO6Gk6d8yhr4OrM2QyY+nWIOcFAqQANNuoPm6QlHiD9I
	 9Sl9JZMH16O66Q/oBi5sSdJ64KiR5h9vA5hH/rgJxm5hZ+E7skZzyEZFk5+ZJQQDWZ
	 iF/PbqZnzk12A/afL2LfNx8XcN5d8VETb08oLM5OLcOquREGbbSSfN1mro5FF+34OW
	 yfolCv8Tvv6v/20w34yXCUfCxxe2DbUcNNtD7Z8RDtSgynW9v39jzAKDhWIZv9Wgxx
	 tra6ixW3l+soA==
Message-ID: <sashiko-outbox-276239@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 9/9] selftests: bpf: Adapt test for new command name
 length
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Christian
 Brauner" <brauner@kernel.org>, "Kees Cook" <kees@kernel.org>, "Shuah Khan" <shuah@kernel.org>, willy@infradead.org, mathieu.desnoyers@efficios.com, "David
 Laight" <david.laight.linux@gmail.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, akpm@linux-foundation.org, "Yafang
 Shao" <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, arnaldo.melo@gmail.com, "Petr
 Mladek" <pmladek@suse.com>
Cc: kernel-dev@igalia.com, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216-tonyk-long_name-v10-9-84c6c6e7172c@igalia.com>
References: <20261216-tonyk-long_name-v10-0-84c6c6e7172c@igalia.com>
 <20261216-tonyk-long_name-v10-9-84c6c6e7172c@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:22:22 +0000
X-Stat-Signature: icfm84en3it8fognid4fn7pg1p7nxnn5
X-Rspam-User:
X-Rspamd-Queue-Id: 1710B140008
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797542546-23729
X-HE-Meta: U2FsdGVkX19sZiBYv3UtDKRMz/fnCzh0WLXW1Q8jjpBFYQXHYDrsC1p46Mxdti+2UeJocjRA78x8Am+zacqQ3sObe+kpZvtJBTYnvCl5jDD1YeeISDkQLxOJr2PEPikXs4mV7znhmM4QBmqxdF6G42M88EwCJF3kM6jGi4tMtGVkmXBfOfORL01q94ESGmcgLQelszT4M547uLvlq55KOhTb7/aE/wZeGQsXSzaXeK52CBvS3y5GqJIsquOdQD4CNeNxIUp9xAQ8EAI8WeqdqYBSLlBzPlSbYV9eWtyps8zsFMoiFz7XHb+K9H18QwW9aUwBBWRuJCRT+1/c8xQ7kIW2DJke7+AljLk4ARA3e4bHdQyWZlN9HQH4f40rKFj0BlOkBONPKalN4k0JQiYbdju1umlGcuUUj9VLd6+TcMc+8G3pHG4vZSdLdoTTdtIQN+E8CzLV1aeQwZYQolWvs0wYBke4nUErGVF4g+dnRMqjoj9EWTKIqkEkzb2b6p3AXqwaO+x2Qqe9frcJJAEP49h2rMQAAzSZM1cQf7Kwdb8weli/8EInIP2GmSDs4d3vaQ6Aw86WIoDt/hoAaPS667bevaZh+ipzmExmVxj4FrU+u6Ha8VJCvXhT2UgP+7cy2oYCqoF0Q9lFapRlBlzdJjvgVNooVJnC+l5T93SXGnYBSROpmmkmU5sGqtagRr8zpqeD2HEDUVrx0dWPWiKwwXlnByydBY5D+M09EINK9Fq1MgzhsiCcSA2fDruEApMdM/vHT1zuWCU6dhAVaU+Y1OT7m6Sn6/z747u0qB0H8380gdkjHqq7xKyubETUZhXxrPfCZaL86Uff4Azjn2jqRGlu70pRvO+lou1jvBht3RygeQIVpsoMXvSWeol3QkAGPWHp77bcXq3Xgc2MSdNdgZ3fmdmIIAx0BnVc6dqziIqOBPcCnXYMSy7EyObX33xi5i3z3duiOqu0fJCUu0K
 OsyrT/I2
 VqH4Su5vfoDd4y/9EhjTxxF7oovpkkZeYs9WWX8Ba0DPDoV6SFUKOkRsCsv1DQyVBrNbOXJa/SqiB/1nihHOeF6eZzRxJlSSNKs6mG8vjJ6jjjOkHYA4DKEjyGnpanYburQBwXQILJa5FtNZIQrifhhjzKKnoFmFn5lyQ4z6jjgMEZV/8JcZ5aqD4g11GMW+rfulQTo3BA3qhrDdlZVXOZaigLbC3fs9adi3Xtw8k1UZ4nKbVd861WX4jf5JNXhvK+9RojGVuGEIuwA3Jk5dH5fpJwZdvGAXaph/xtZBHhGvUIaKskw7tZvSFSMJ+WVAeOYtk/DWI/AQiHKL/nJHNX2PQqvxU9UPf4SIUeoCuruzibaH4McbIi7/HMLeNbQTV2eB6lILLH/eABexr2/xBJ+d62WM7wR7QBoL1i1FrZTDqfrK9szR2QR6XzGAZcDWWIFYX+TyYhmHyI3cKRvTOQh7ExJXX34/4GF8lniDLnzNfFhtZ74BxxBpZvpK+5wYrZmze1689JKWgIjhPtVXYLdguVVte6LjsAJwIEiXE4J/k4TNZl0Pasa/+qL2bcuZSVIid5eVwYQadfJHDAJq4OX9gOqx3PfHjq1aBsDrb1YrcGGFiFCXwrtVckfeNZKP4yP4ziCsuHVm4N5svGvF5t2dJA8n2L04rYtXyrDTNvdkMxk/gSj10vRW46fTJQZp+lWcuCIoaPT6Sd9VbKtlAaeY0oDQgX4S8XhZjWlMvACK7Gy5h3850NbrkLTMDzu9QQeYycoy517Wqip8FPUs/2VL669xG0a0orUyshQmB2zPQ/ihJvOvrb5S1u8PURaWCQzGrBrnfNU6DDxytSPN6GXTGTaKV1NwdIydBJvYBXmzSKxtLHp9iul2QKuTKBXVO89X9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/bpf: kernel_btf_array_out_of_bounds() misses comm
  array check
--

commit af8eaa5d4234ab05a1415225f46aedd85c7ce874
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

selftests: bpf: Adapt test for new command name length

This commit updates BPF selftests that test out-of-bounds accesses to
task_struct::comm to account for comm growing to TASK_COMM_EXT_LEN (64
bytes).

> diff --git a/tools/testing/selftests/bpf/progs/verifier_btf_array_access.=
c b/tools/testing/selftests/bpf/progs/verifier_btf_array_access.c
> index 9dc2c9a5f8b79..af7b08dec824d 100644
> --- a/tools/testing/selftests/bpf/progs/verifier_btf_array_access.c
> +++ b/tools/testing/selftests/bpf/progs/verifier_btf_array_access.c
> @@ -348,7 +348,7 @@ int kernel_btf_array_in_bounds(void *ctx)
>  	return val;
>  }
> =20
> -/* task->comm[i], i in [0, 31]: max offset runs past comm. */
> +/* task->comm[i], i in [64, 127]: min offset runs past comm. */
>  SEC("syscall")
>  __failure
>  __msg("invalid variable offset access into struct task_struct")
> @@ -363,7 +363,8 @@ int kernel_btf_array_out_of_bounds(void *ctx)
>  	r1 =3D %[task];						\
>  	r1 +=3D %[off];						\
>  	r2 =3D %[i];						\
> -	r2 &=3D 31;						\
> +	r2 &=3D 63;						\
> +	r2 +=3D 64;						\
>  	r1 +=3D r2;						\
>  	%[val] =3D *(u8 *)(r1 + 0);				\
>  "	: [val] "=3Dr"(val)

[Severity: Medium]
Does adding 64 to r2 cause kernel_btf_array_out_of_bounds() to bypass the
comm array bounds check and fail its __msg expectation?

With r2 in [64, 127], min_off lands at offsetof(struct task_struct, comm) +
64, past comm[64] and onto struct nameidata *nameidata.

btf_struct_access() calls btf_struct_walk() at min_off before reaching
check_variable_offset, so the 1-byte load fails on the pointer member with
-EACCES instead of logging "invalid variable offset access into struct
task_struct".

Using r2 &=3D 127 keeps min_off inside comm while pushing max_off past the
end of the 64-byte array.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-tonyk-long=
_name-v10-0-84c6c6e7172c@igalia.com?part=3D9

