Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 811A2606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 13:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RWePX7co
Received: by kanga.kvack.org (Postfix)
	id A79146B05BC; Sat,  5 Dec 2026 08:54:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A02CA6B05BD; Sat,  5 Dec 2026 08:54:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F10E6B05BE; Sat,  5 Dec 2026 08:54:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6E3176B05BC
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 08:54:09 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CC6DE40693
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:54:08 +0000 (UTC)
X-FDA: 85510073376.14.44A0C19
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 4632680007
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:54:07 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RWePX7co;
	spf=pass (imf02.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796478847;
	b=1pgrIRUS7rbDzmZ7z2viqenmhqexNHvn7gW8jKsRBw8jh8h6Fh3gSGDrNkR0DmzQI939Bb
	0Sq1OKp98hXr4FV7JB5nlNQnkkg+Zn97dE351f9xOte9Gyb/iW+v4+IZYuhYE7fhOhnFmf
	lhDhjVHvWbKa0gkdwLIlKMkvi3prcAY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796478847;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3nO/dTluVIQfSBrR/nGXeWjmC+iRK/IoARcd2lKkCj0=;
	b=1Z2vFb71gBC0Ks3Ivh/WQOUImbntVbJ/Jdq2b8EmkJaswV4wrAfwWw846I9ERpQG8ZgAh5
	iCrkz2L24FFH9nwetWiKmn88zHCW2SqzzXjrwbZeEJfIoMD9c1BjHS7ZsaJX+OoVOiJmjh
	OWWGpgGhECqvuRTIpG3eKOf7Bw7n6jk=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RWePX7co;
	spf=pass (imf02.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C5DD7600CF;
	Sat,  5 Dec 2026 13:54:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 898781F00936;
	Sat,  5 Dec 2026 13:54:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796478846;
	bh=3nO/dTluVIQfSBrR/nGXeWjmC+iRK/IoARcd2lKkCj0=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=RWePX7colpvXmZ9saDlFVta77mW+6qRj0bg0fQYcajq6U3+arqCfSUE5T1E4MBYRH
	 KOlewgjWsQRLvxmq22vUOhqgqwQ25PtIHUHDufcdfdqU9ejzgYS64YQzI9cWqh4huW
	 wQkt/ld1wb7F0X2+FsQ185+nrRsNDpMif0IOeYT1Ng8/LQKHqxCFRzlOrByJ9PW6YX
	 thWt8ihq3Ss+Y48IcEVcfGcJ8X/Srk6XEn6c03Q3IZsui6p7y3kuAkutAvfCasVWTX
	 naXXHctNBV3q1oqU0/Rf916SroQukJdC+P/+gTqIqECCGxlnwVdy5z7wpfD30Mdmch
	 rqKC5vbkuP85w==
Content-Type: multipart/mixed; boundary="===============3395755289360396789=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <bfaed1c60f1173ec82e75cfe638b2cf0d25731ad5359d4d974c15dd0d2b0024a@mail.kernel.org>
In-Reply-To: <20261204233428.14861-9-mason@kernel.org>
References: <20261204233428.14861-9-mason@kernel.org>
Subject: Re: [RFC PATCH v2 8/8] signal: move group_leader into signal_struct
From: bot+bpf-ci@kernel.org
To: mason@kernel.org,brauner@kernel.org,oleg@redhat.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,bpf@vger.kernel.org,linux-kernel@vger.kernel.org
Cc: akpm@linux-foundation.org,peterz@infradead.org,mingo@redhat.com,kees@kernel.org,viro@zeniv.linux.org.uk,jack@suse.cz,tj@kernel.org,hannes@cmpxchg.org,mkoutny@suse.com,bsingharora@gmail.com,eddyz87@gmail.com,memxor@gmail.com,yonghong.song@linux.dev,martin.lau@linux.dev,song@kernel.org,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,sched-ext@lists.linux.dev,cgroups@vger.kernel.org,linux-fsdevel@vger.kernel.org,linux-mm@kvack.org,mason@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sat,  5 Dec 2026 13:54:03 +0000 (UTC)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 4632680007
X-Stat-Signature: f5iap8dhdbw7m4tb7ia75p93ruq1579h
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796478847-169728
X-HE-Meta: U2FsdGVkX19Hdu0jA5wSs0PPr+btSQuntyU0qUh77q4L4vSzHmjbC2Wh6Ki4RMthqJWGw3ZHuLYYC9/i4ggYchHbxy2qykqKaA4Psm2hzkpOp5bzaeNQQlsgNNidop7PgEJnvmmPq3aJxbiqZ5c733vcm4fS9DEi5HFemJNIXd342g6/da1YncUnmUBU0kahdMVwlQFC9u4g8IUweMFR+QDH2g3JoDMcoJkNf4FuED+hG2vjuTK2ArWb97U9J8N3YJg0ragADX0A7Pc4uD9anNAgQlYhjL/X6hZA4oO5rDwgQSZ+QAhx40y0oMeBmJjCECUjwRbSjSjNIVyKJPLHAOE6w8jItiC45nmJRfBG4G2EivYoPWlO+ea8kcO+A/KvrjW+K/mUDjTkF2HCjrYoclA71TvGwjMAeT8VumcyCKg+ACUBNG10YhTZdK4pPxFpA7XSi9PxGozH03aOe3uuxZ74hxsDToGEHAKVJbi6MVgVAjV6NqbgkFNVfgx50AP9sBZHBdrdu1j2kvUxdrW7ECZDskQhyKjlNTPF3RpHI0wkkwQrwF4gYKt2GtKPZ8HzxLHNE7Yv7DFtb3ZGdhP4MIpPZwGKh5bsWMhWFaYe0hpy0OfsKtzopYih4yNkNt4B6SuQkXEcx5N8fTMazIfNL6+4KkqkgQRcJJG+gDf5xLq5vG1NtfW1WIfd28Gf6EdehDbachzlAwiA9KjDZAzTF4jzGmqYaxw3i8+g3AijNonlMOPaVRvmVbrwZ2MaEmbnZ6Jt0wlEQIF5OukFlfCAZaf1X6vFh7Da0O1KuJ2Ajn3/mb99TjJwU/YJ2CqkmU6m24iPZzus+8HvqJPysJwswnVEYS5AOZKn3THz5acyaZmb+CYWR8EjtkdHgeLu4jSFWfGKYXNWOTrdN1HrAv0/Dh5STrB5jn57lWZL839sxhjS88yKSZPBuywwDh2cMozncJwbtdHMwos+nxmdFPF
 GPFH0Pm5
 mlOmd+3WzlY+bbYJWzgxPox+NwJhOLfhdQlu5R3CSEfIx2owL0FE+jddrES9FwOD+oN9JOUsvao0mCzJWIqYqmq9bTjrjadUzeYTXE/TcFfu08UX2fjZGRrQufjoGr7ZCbK0D0bhmBcfkC/U1YiyR/u5VZcL4S2RAKRWwaa0B6BueLN/RpgDwLL9TdTx9ADn+g61RzxMHVKxnbhMBgX2ieQJXqPl0b3XXLswNdaAMoMx1LRcYGnSvE7potQ7IMxoc2WJtCe7NP2NzG1bpyL+7IxQV6ETX+DIuK8qmZX38A0qZxNcC5wce1VkxPnVKc+Mn8TMfBJH8LOMRcIi2mgeXUkhHWyPk7QB80VIyk+GYjJCch8mB8kiKQKKZVSo3Ka0Prl9ASjrhM4TQBfyRmGizkWYQSHdt7JyHMtxfuCN5HxIsgkbAiK6U/lEjY3GkNcTqDzIyxpenbGw57IqAEaJxnUKVIyC7vJuIAZRj5RjvtDnw2KG3S+g103foVod4eH9Gz37bIm7rnafHlroNtshpnXpad6T5B0qo2fA5AEGhbZNoubfH99CU8WBTsMecisIwUoGSNsTgHDg1mAla8F2ghs8A80eL8vqJHlMdv+zcPZtfXWr/YQdTFEOtr0PY7bxEzBXvg8QwdjqpvvaFM8ntO/PBidR26Um2m94uRLj9t/69tea9GGoUjtWJpQed1k/iggMAPcyUJfR91K+onzF6Bg77iEbvdup0dV2J
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3395755289360396789==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> signal: move group_leader into signal_struct

TL;DR: Removing task_struct::group_leader may break the verifier_arena_cast
selftest, which still reads it via CO-RE. The load may fail and the "arena
cast" subtest may then fail. Unverified; it likely needs converting like the
other selftests.

> diff --git a/include/linux/sched.h b/include/linux/sched.h
> index 691a1e322985..123877b74262 100644
> --- a/include/linux/sched.h
> +++ b/include/linux/sched.h
> @@ -1104,7 +1104,6 @@ struct task_struct {
>  	 */
>  	struct list_head		children;
>  	struct list_head		sibling;
> -	struct task_struct		*group_leader;
>
>  	/*

This removes task_struct::group_leader, but
tools/testing/selftests/bpf/progs/verifier_arena_cast.c still reads it
through its own preserve_access_index definition of struct task_struct:

    struct task_struct {
        struct task_struct *group_leader;
        void *stack;
    } __attribute__((preserve_access_index));
    ...
    int untrusted_btf_id(void *ctx)
    {
        CAST_R6(bpf_get_current_task_btf()->group_leader);
        return 0;
    }

Because the local struct is used, the file still compiles.  At load time,
though, can libbpf resolve the CO-RE relocation for task_struct.group_leader
against a vmlinux BTF that no longer has the field?

If it can't, the load instruction is poisoned and the verifier rejects
untrusted_btf_id(), which is annotated __success with
__msg("R6=untrusted_ptr_task_struct()").  Won't "test_progs -t
verifier_arena_cast" then fail for the "arena cast: an untrusted pointer to
task_struct, it's a move" subtest?

This was the only remaining group_leader reference under
tools/testing/selftests/, and none of the later patches in the series
converts it.

Should it get the same conversion as the other selftests, for example
bpf_get_current_task_btf()->signal->group_leader with a matching local
struct signal_struct?  Alternatively, another task_struct pointer field
that the verifier treats as untrusted, such as real_parent read outside an
RCU section, would also satisfy the test.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47525108594
--===============3395755289360396789==--

