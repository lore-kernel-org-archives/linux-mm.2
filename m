Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F2C8606A33B
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HE5EfmTL
Received: by kanga.kvack.org (Postfix)
	id 4759F6B05BE; Fri,  4 Dec 2026 23:17:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 424C06B05BF; Fri,  4 Dec 2026 23:17:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 314526B05C0; Fri,  4 Dec 2026 23:17:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 00F7B6B05BE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:17:54 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 7A7D8A80D3
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:17:54 +0000 (UTC)
X-FDA: 85508621268.19.E80DBEF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id DDBC540007
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:17:52 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=HE5EfmTL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796444273;
	b=XT08x4xzc6SK+9xMYRl//xKf2Tg+MM3/B3So6hfTWhsYiClcRzWApPVKqjsYcbgggX7KjJ
	8URg3MOk6mzmq1G8Vxha7WNuOhinFjniu89IPGeVj/zNf3GFvqN9kLlfZHoeVLGEyaSNiU
	xjDSfq8qnXnqXrn5ospNlhsrttHDL+w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796444273;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kwvCI6flBY0lXTN1VSAMe8/WrHIoeXquU0TzFb5yi8Y=;
	b=3U6gUtyLZ/vFnQwMZcyH2hiZQWJuKATNRfPyyhTPacI29RC37etqBjU1QJzxrH3CDIy80B
	kGUGPyrIdZJJiR3QKDomVoD1s2/pVV0lxjLDs43njvL9HTEws5C6aCJRKJuOKLlzYoBT1s
	/wBhMMOstA0f5jFsBGM1thAey8Fixuo=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=HE5EfmTL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0F1BC460B6;
	Sat,  5 Dec 2026 04:17:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CC4F1F0092B;
	Sat,  5 Dec 2026 04:17:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796444271;
	bh=kwvCI6flBY0lXTN1VSAMe8/WrHIoeXquU0TzFb5yi8Y=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=HE5EfmTLKOWCz7LIWGBLG+PbR9KUmuhn0I7++vlzEtKkQgkiozBiMuFWWXBRVOvsA
	 Nbc5inmSAZl97QP8YakP15D7BTcdYgJ7LnhAj4zhKSeDmAiAruzcqf/wNl8+4Zz4Ay
	 JBM4/oaafFeYzBziojKAhjY7szEQTQrXLbS1bkoquTi4GzPkcMa90LI5PY24PRO7zX
	 VgK8BuR4JxtzxSouI0gN7DSYJxwulPtN5LVOR0vt+cI6EvRRWhI/e0lhLauGV7aQ0z
	 N2b3wGyqkJ2kkxqwFq2OXRHvPh34+f3A3rrKoIvrz4r5OQli1Bb9AeKime8hqlGstH
	 OgSGfU67/sf1Q==
Content-Type: multipart/mixed; boundary="===============4011792300157996071=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <6a55c0f79ed188a3985b11f045ec7ca42736572ebea2162ff840a903d4d20fbc@mail.kernel.org>
In-Reply-To: <20261205032633.1702772-19-jarkko@kernel.org>
References: <20261205032633.1702772-19-jarkko@kernel.org>
Subject: Re: [RFC PATCH v10 18/28] fork: Support CLONE_INTO_RUN in clone3()
From: bot+bpf-ci@kernel.org
To: jarkko@kernel.org,fsdevel@vger.kernel.org
Cc: jarkko@kernel.org, bpf@vger.kernel.org,
	containers@lists.linux.dev, linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org, linux-security-module@vger.kernel.org,
	aleksa@amutable.com, alex@amutable.com, viro@zeniv.linux.org.uk,
	ast@kernel.org, akpm@linux-foundation.org, andrii@kernel.org,
	luto@amacapital.net, arnd@arndb.de, baolin.wang@linux.alibaba.com,
	bsegall@google.com, brauner@kernel.org, daniel@iogearbox.net,
	david@kernel.org, dhowells@redhat.com, dwmw2@infradead.org,
	dave@stgolabs.net, dietmar.eggemann@arm.com, eddyz87@gmail.com,
	emil@etsalapatis.com, ebiggers@kernel.org,
	georgia.garcia@canonical.com, giuseppe@scrivano.org,
	gnoack@google.com, hughd@google.com, ihor.solodrai@linux.dev,
	mingo@redhat.com, jmorris@namei.org, jack@suse.cz, jgg@nvidia.com,
	jlayton@kernel.org, jolsa@kernel.org, john.johansen@canonical.com,
	corbet@lwn.net, josef@toxicpand.kvack.org, a.com@kvack.org,
	juri.lelli@redhat.com, kees@kernel.org, kprateek.nayak@amd.com,
	kpsingh@kernel.org, memxor@gmail.com, lennart@poettering.net,
	liam@infradead.org, manfred@colorfullife.com, martin.lau@linux.dev,
	matt@bobrowski.net, mgorman@suse.de, mhocko@suse.com,
	mic@digikod.net, rppt@kernel.org, neal@gompa.dev, oleg@redhat.com,
	paul@paul-moore.com, ptikhomirov@virtuozzo.com, peterz@infradead.org,
	rdunlap@infradead.org, serge@hallyn.com, sergeh@kernel.org,
	skhan@linuxfoundation.org, song@kernel.org,
	stephen.smalley.work@gmail.com, rostedt@goodmis.org,
	vschneid@redhat.com, vincent.guittot@linaro.org,
	yonghong.song@linux.dev, zygmunt.krynicki@canonical.com,
	ast@kernel.org, andrii@kernel.org, daniel@iogearbox.net,
	martin.lau@kernel.org, eddyz87@gmail.com, yonghong.song@linux.dev,
	mason@kernel.org, ihor.solodrai@linux.dev
Date: Sat,  5 Dec 2026 04:17:45 +0000 (UTC)
X-Stat-Signature: 1u9t38sp45pi5tq9r4pinekboriua6ue
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: DDBC540007
X-HE-Tag: 1796444272-536289
X-HE-Meta: U2FsdGVkX18BWyDNHIHQFg8X4ZbN6JWvznBnMBJ3I2rImI9ItdHscL2wJt1M1cTQVwOhsnovX4WekoHjzS9LBPMhT33Yu0q313r/05Nw9lbiU4/YXQYRKWsCYGb1lqxuY+/4ANw9aUUJLGnok1DxIov6AY05onwjFybNBNGOZMY2yRXjgu+UEKSjlSyT/Wort48WxGo89LFU6D7ljG1/U4Znc1mVLUwola0v1s/H0mEq7bdlPVZra5ozEbopXlyGra3DK2sEeObPivsoIwpe8b+XLBwSmKYHQuyzN6PZnSy3PhCwaDAq7qqmkn8hoWP8fP8XHN5khu2DncKDvLpzKFDpSeGarpGK9wiqI/+XJfeJseKDEgkItlHLH/H6fSQSQAkUMy7aIjl59cY44BG4rGqPGYY5ssyyYFF+rTMQ5ylhT2kAhfzVF8ZWxqPvyC+UoY5E5ro4Ke+JJykoi4REP0TW/UGV4q4hbM670ijaTHqsY5jxSf3dFTPgNJ9E8QaBUxaIteNaA8znj924O4OkX52d3Zo0FEkA/n7+8TfFPtAR6jWOP7SaYw63t0cfsFjJQq/07LdHU6npM/ykK2IfoXZ1BJiHvWXIJiNveMxNgI3OC9FJS2Y+N65C2dn1W+zpempp5I1UWzNCy7/mfdQsxp9UOLhNxIk74UqjQyrq6m2DQP8c+qwNchYqgZBcGuMfe/HoZS/UTXTZQRTarZx2r/HmUIq72Ld5ZlGJLQBwT9jVYyZOo+tZsQaL1e/AOLmyY5mSbu2XmHgODTQDJTEl9c7O4OqWNGwXi/OkxTIEj4T5VX8Njmjdgcu4+y2mv1OuNOQG/vrk0LDn6sgiwAOdANelQSXUPgYpyxhrnKtvmyMPLMvZ4dNQwWsXXe3jQAeWIl/UDkjha5xvLQyE58IjosYr17NrHRvHh8znCy0q1i2w19pI4co+xNW3uEZA53HC1sgPvipw+RxQgPKN1Ok
 B89uR825
 qFGGQ5fSuty9DiAPVFGTwt+B7u79bA8UpGLra9qluD+mpQIJtGvcymJ+LH9C1xYQf9qzYKO87Y2IceGy2uEJxQGNvrI3KvUIAtTb5kJYP071hDfQ50mZDQj6/POBwMDexF+knsu/OvyO3qujfpCcu75m0JUtrRCoCz0UwU+ySXP/1o+QaJ0ZP0ElBdQzNw78ngrgSZ/U8zJbkDI02+LXRSXBfNbnoNIRKC5rTvpTFfy6vFPuGm55EnVFZ2B1BvSpnzy0QLjkwvz2Re3e13E87adH7EPxyPGvELlk5J9Yuarxzugrg6XCQB8At85hMGsqvCiscYXywT4xRp+QkQqtCbGcdjsMM+vUMiUEYieO8ZKx80rYKy7fnVOkKMNoUrsyIst3aAIi867Vz4qLp5kE7RNq34vM6zftmW11hhFansr8xRQ4Ss25GwmfjxvYoJ2Lls59VvxXckoz6dP0ALS0P7IRwvOcH53salQXyGfQJx4uPtQXnB9BMC3jgfG75ekheynY/wCRnWmpzNQjHtbN+sbHT2WU8F7iAyGZ6wcYkp9Kb6ECcMsDzs0oBqIR/ZpFobaied2xiBwpeWQfARO0ai/6BlECFhODXHmFfApDM1GXcrGA4aQdgSxSU5LxT+kuEwNeSBhiTbEvLQS8boIt1+NOCcvi+sqL6b6d/+cVFVN4xX8BAGImieR3zxK1vLvGmD/aCLnmSNm/uskNq2DRgQCAkOthu8UjEXECb0Bc5Ww18OIU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4011792300157996071==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> fork: Support CLONE_INTO_RUN in clone3()

TL;DR: Design/cleanup question, not a bug: new pid_ns_is_adding() in fork.c
duplicates runfd_pidns_alive() and the loop in alloc_pid(), differing in
READ_ONCE() and init_pid_ns handling. Could they share one helper?

> diff --git a/kernel/fork.c b/kernel/fork.c
> --- a/kernel/fork.c
> +++ b/kernel/fork.c

[ ... ]

> @@ -2019,6 +2035,17 @@ static bool need_futex_hash_allocate_default(u64 clone_flags)
>  	return clone_flags & CLONE_VM;
>  }
>  
> +static bool pid_ns_is_adding(const struct pid *pid)
> +{
> +	int i;
> +
> +	for (i = pid->level; i >= 0; i--) {
> +		if (unlikely(!(pid->numbers[i].ns->pid_allocated & PIDNS_ADDING)))
> +			return false;
> +	}
> +	return true;
> +}
> +

This isn't a bug, but this helper answers the same question as
runfd_pidns_alive() in kernel/runfd.c, which walks pid_ns->parent using
READ_ONCE() and stops before init_pid_ns.  alloc_pid() in kernel/pid.c also
has an open-coded copy of the same loop:

    for (upid = pid->numbers + ns->level; upid >= pid->numbers; --upid)
        if (unlikely(!(upid->ns->pid_allocated & PIDNS_ADDING)))

Could these share one helper in kernel/pid.c or pid_namespace.h?  Or is
there a reason they differ in READ_ONCE() use and in whether init_pid_ns is
checked?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47474652355
--===============4011792300157996071==--

