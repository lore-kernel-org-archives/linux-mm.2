Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6BCBC606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 13:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWzOVGkS
Received: by kanga.kvack.org (Postfix)
	id 85F616B05B4; Sat,  5 Dec 2026 08:40:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8372E6B05B5; Sat,  5 Dec 2026 08:40:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 74CFF6B05B6; Sat,  5 Dec 2026 08:40:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 537C16B05B4
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 08:40:38 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id DFD0C1A0631
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:40:37 +0000 (UTC)
X-FDA: 85510039314.21.AB1B400
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 3A03CA0011
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:40:36 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dWzOVGkS;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796478036;
	b=gpcTwjA9XFtrwaR0Q8LT64VrURtRYZjeiqQ8YhTlyKpef67RB/tnAEMQEz9qmuWPwIRixr
	uiNNihIevvLZHgxpHaUtKne3sr4h3wGD0jGjEpxv9URAnrlA4C4Tg8KJSDzTckPenNwkLb
	WVqEBB3OydcmGfDIFKwtKQgrGuho5YI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796478036;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F2EQbb6F/s/juBKaKb7p+1hpTgxsEc7MIK4yu253yQg=;
	b=gRJoLqJ10BBl1PB/hSqx+g3bvSNYkfNUZYcej9E8n9UmxSY7FtzqPLkAZ5dIgFlYKo6Fdm
	kvDq++CUcyxEX1Az5GBh7aCpnRdBR+cPLFX6vPxcYI1I7VZjywQ38XiUYGO61YaRtKj7m3
	DJyYe/DRqY1UZidDQvwPZVbw9ln0Vlo=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dWzOVGkS;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2C0A44372F;
	Sat,  5 Dec 2026 13:40:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19D9D1F0092B;
	Sat,  5 Dec 2026 13:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796478035;
	bh=F2EQbb6F/s/juBKaKb7p+1hpTgxsEc7MIK4yu253yQg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dWzOVGkSi+cgP/+MmHMOjZKIilEXc1pIgIg1/uBA/TCwbuxIr4QhU/UBHtFgD6Lfp
	 nhJLGiwy9IeoLo0LAw6a3vWclknsFp9RIr2JWJRtDSBFTAFeIwuCvsRQJ8Pi7JIxrW
	 JKZPvawVa1NvLwVIsmDZwmNvj7oDd1stUT2p7/5PgWI4FsqtKaImp+n9/ILmbe1c35
	 SE8YnwLz1dHIbHH0wBTJVPRGwuJ0YRMWEfvQ5gpzcEW0h7m+h+IAzhTEjGIeMiXNGz
	 VrGHkoFvdNQgnpSa/UjC4V8UQ2Fl5FeohY1h0CQcQ0emUuDUoVRblxfcaYJKYxiJRo
	 GYMjKkKRDqrjQ==
Message-ID: <sashiko-outbox-251594@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/8] drm/amdkfd: fix crashes if a debugged process
 exits
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Mason" <mason@kernel.org>, brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>, amd-gfx@lists.freedesktop.org, akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com, kees@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com, eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, sched-ext@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261204233428.14861-7-mason@kernel.org>
References: <20261204233428.14861-1-mason@kernel.org>
 <20261204233428.14861-7-mason@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 13:40:33 +0000
X-Stat-Signature: m1ocqb4na9g9na13pyugb8zw4rrbpkak
X-Rspam-User:
X-Rspamd-Queue-Id: 3A03CA0011
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796478036-780496
X-HE-Meta: U2FsdGVkX193sNjAtm/u0AKb7AEgZr7yCwH5Y43y28yUOGa6CnXjwfdswiAew8f1ZzJxXn8DQBD9htHWBTkvRJzPuNC+ub3UQB4w7WpV1f5XFBVltKbSSTekE8A4ng+Pz7/0CkyJG0FcjycfOSn+BqGFWWha2CwxkdOQkTIgeElTQXWGvkeTie+nZ7jUwAboiMRVYAH4kfUs58yMrVgD7ceLL5FGJ86Z7ONGhZr+aPQnHs0BviqEO6nOHBXs3L+712pCo/R2s1YQ7U1fKlAbeckuZ5sxFURORurUIx3sjJGwkjoo2xHmM3BLZz6Ez7BgdTP2vfq8lVed1YApyoAN8kgdhOk7YFjBXKqctuX2D0JS4DNWQX2Ea+YBUmQw8UvhQvRG/dhFv1OhIiHYZh43NoG95P5JsJqc8CqB2FuJT5ABOoC3eSD03KVcN9EgGyaQ99bHF8Q4WEgZwCQLRS2yMvl1LKLRJfiz7p4e9dUZUpEW8g/8jzJ8JZyHjusozsBUpTpYGyu/mMuzdXrNIegEXjFB34ZFYIzN7lO480pG3miiHeKMsGlfk6Kdxcke+NpgAzNTTgG6klvLHbQx4eEQvCws1YMQIwrO6h6U8RKJTfsmdXGxZsEer5NUnyucjjhdmvMYEY1++OqIJf4WPgwLC+e09jSV9tfWnJxUmKxY97kQRxNHOY5Z2Xkohwnfk2td9R7dIyxUPBNnat3tgGcC4WQHKi06kBPxw4Wld0Df3XGF+ASVcm8Bb7HOZ9ERyon13y0VKjYnW8esC/bhvIUXrwhfQvgrXdHF3+cOtvUn69xU3yG130CO/fTa/Vk5Hl7DwLxEVBnxP65Kq3xVMWtSMuY7cwRzLWW8yb7oGm/ubNzRQU9ds2mkzC42QnVf7oNKmFhe48fPXX7IBIkXeBQumX8N4/xSKhCxRkf5zNtotn4GGNgkQeQepCs9gchBDkUUhhRIUhF8DU2/wZCiVhX
 T3r5hjbp
 5miogshypKJ5rdgS3XYmls9F9WO6UUXsLkOG1xcEYx9GH2IaOxUOerkFnJwBkCUcC5GMVhxwF2IZnoQxDOAicUInbeMBwva4vS+G5hPTOPJTeNaIdozEuLhv23uTuKbj/+TJ7fqZGg2AhTTr9fFhMhg2WUQRYFiB1XbhkR3ksf8QmPKHKShXaijOPTHOUansf8Vcbe951GsYWXQMCzCvvG86ZyqE8OPOZKAIKaPYgAoX6vI92KCF9ShjQ6K1QM7FAhVSOxMm8WJPnux4mJV3Y8h0PS4Q4RUn3/0hFFTke3iXXJq5rLNTXEtFVgXLW4+8SFPY62NoZ6R7sMgloozFg8V14Z6oQPQ3LTCKL/e5zeVfbzv2i3cwCmfOc+sGdmrsy2cQH/7WsnS407Ntk/hIGFLeGJabThEL+SlPdba9Angfaet7CKKHZyrdY/C8BD7pbnUd3JCOyL/hPiimesEGaDPkLPZUUAcio6JY5xRvKyXXpCJtQRTVi9Z9P2DJ/PIFB7YgbDwXAh3J7725zFFs/x7ZCfAt00KBWYE8gQ7/BVqRxuj2bBHyZE7nP/5LqlINfElYEWNMH0uBewL+ZD8AgJhwjIAKj05ZrAX1fUC98gHwxtz8C1GL3FrqHuLJLvOx+kYmPhZenXpl2RPN2djw3DFvjPH5AYkjAoVn/eNlDY3Xi/Hv/Rsv6t/waMz611ZIWkZhNd/b5DZ/IzPJP4wG05ouvkfO2ztnJlK5xFYfa4l6p8v5gJ9X7Tzf6IVjA2iLArZnZM37g5Mm8Q6dOonvTlw5YkTDIeq0vC6CEJE86wF9xMxoop23vdDJ1qs0VA4Vgc60X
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
- [Medium] drm/amdkfd: missing READ_ONCE() on thread->group_leader in
  create_process()
--

commit f69fe80acbca9fdd8995442c66a399acab3c12dc
Author: Chris Mason <mason@kernel.org>

drm/amdkfd: fix crashes if a debugged process exits

This commit caches the target task's mm via get_task_mm() in
kfd_create_process() and takes the group_leader reference under RCU after
checking pid_alive() in create_process().

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/a=
md/amdkfd/kfd_process.c
> index 336c66d9c5a73..458637a81f66c 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c

[ ... ]

> @@ -1692,13 +1693,20 @@ struct kfd_process *create_process(const struct t=
ask_struct *thread, bool primar
> =20
>  	kref_init(&process->ref);
>  	mutex_init(&process->mutex);
> -	process->mm =3D thread->mm;
> -	process->lead_thread =3D thread->group_leader;
> +	process->mm =3D mm;
>  	/*
>  	 * Take the reference on the lead thread before the process can be
>  	 * released through kfd_process_wq_release(), which drops it again.
> +	 * A process that's being debugged can exit meanwhile.
>  	 */
> -	get_task_struct(process->lead_thread);
> +	rcu_read_lock();
> +	if (pid_alive(thread))
> +		process->lead_thread =3D get_task_struct(thread->group_leader);
> +	rcu_read_unlock();

[Severity: Medium]
Can passing thread->group_leader without READ_ONCE() into get_task_struct()
cause a refcount mismatch and use-after-free?

get_task_struct() is an inline helper that calls refcount_inc(&t->usage)
(atomic_fetch_add_relaxed()) and returns t.  On architectures where
atomic_fetch_add_relaxed() has no compiler memory clobber (such as arm64
LSE), the compiler can reload the unmarked thread->group_leader across
refcount_inc():

CPU0                               CPU1
kfd_ioctl_set_debug_trap()
  ...
    create_process(thread, ...)
      pid_alive(thread) =3D=3D true
      t =3D thread->group_leader
      refcount_inc(&t->usage)
                                   release_task(thread)
                                     reset_parent_and_leader(thread)
                                       WRITE_ONCE(thread->group_leader,
                                                  thread)
      process->lead_thread =3D
        thread->group_leader       <-- reloaded without refcount

With commit "exit: reset a released task's parent and leader" updating
group_leader concurrently, a reload leaks the old leader's reference and
stores the new one without a reference.  kfd_process_wq_release() then
underflows the refcount, leading to a use-after-free (and a KCSAN data race=
).

Using READ_ONCE(thread->group_leader) here prevents both the reload and the
data race.  Although the follow-up RFC commit "signal: add
task_group_leader()" later wraps this access in READ_ONCE(), this non-RFC
fix should use it directly in case it is merged or backported on its own.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204233428.1486=
1-1-mason@kernel.org?part=3D6

