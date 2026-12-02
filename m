Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 519B5606A331
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 10:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0IQKH82
Received: by kanga.kvack.org (Postfix)
	id 294096B0604; Wed,  2 Dec 2026 05:12:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 244AF6B069F; Wed,  2 Dec 2026 05:12:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 15B0D6B06A2; Wed,  2 Dec 2026 05:12:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A55E16B0604
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:12:44 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2E0911A0234
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:12:44 +0000 (UTC)
X-FDA: 85498629048.07.2721244
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 617A72000F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:12:42 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N0IQKH82;
	spf=pass (imf03.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796206362;
	b=wh65QTrOrf+IllLWMLnwfV+72MTVmv+EOiw/z/bn2AVoPMAY/4T2B5Por7HM3iV/euGYlq
	K2LOeMYN8A5OIsIrBn70eixYcyqgx6UoxU+03qQRVvr06NDBdp7+FSIDG8kMtjf420FPWT
	kC+/TmjFk/mG2lnySxywmaryUpx7oaQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796206362;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6JwDfakU6fu9O/XTU2UGA0taxPP+8thQyQY622kc/jg=;
	b=oVi3y+eDNHuuBeTOP+Cx7gMhnfJuBgy1Q/h1FbRfs9DiCQG48qSprz/V+QeWahp6lLi4Dq
	8zHASJvhAHjJdYt293wEDK5WZ3DZusq2oK6ew34eAzxpnIkouPvlEyiiFmdWYu/kNQoBwV
	l+0jebZhQMm6MxA7eQjM33ky0/GEgKc=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N0IQKH82;
	spf=pass (imf03.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 42281452EB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:12:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2678C1F0092C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:12:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796206361;
	bh=6JwDfakU6fu9O/XTU2UGA0taxPP+8thQyQY622kc/jg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=N0IQKH82WmOBt2t7RyPV4ZjIEOd2T3kxsU7y7EH1EIOkP5JUqW9n9nGhPwHMmhU74
	 R1cRj6n0RzfWh2iJ2aJramTDH5EH27I2/8Pf7p0UGOLq+ZSTakn0hWP5jQqRbL3vWE
	 obZlEzIdndMpWvUmAHyTPkSmXSXVvN3TL3cbW+zapJ8W7AgP6vLHfhAsgUh2ohaMPQ
	 UY0iC9iLJ+M0r4NBX0K73F2xE74HgFo1L4fxdVaUbm43wiXg8tjw+eeDRv4Zur4rPU
	 i81pHJoMlxvOZZ0+MwU8oNGta55pVMIAYhSodtoSDXjpmRTynuhBojlPLYIONFuvYx
	 bgJVfBeMCejsQ==
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94961d90b79so1268447785a.3
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 02:12:41 -0800 (PST)
X-Gm-Message-State: APuU4Z8k3ZYcD/wpKTJIOCxSIHGKueOFIHYJundVt3sXBf1Xswkr62Bs
	qKPN00FX6PvX5KqOh/mxBONuxHBMBsQk4sV/MnfZeZb4z+0gGBmV+KtclknDQIWjoBA4L470cdX
	hVqLqjKqIc3Vs5hioOETBaEFESznBL0o=
X-Received: by 2002:a05:620a:1996:b0:944:9cb:d41c with SMTP id
 af79cd13be357-949ba95e8d7mr7590707085a.19.1796206360508; Wed, 02 Dec 2026
 02:12:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202061720.284064-1-baoquan.he@linux.dev> <20261202061720.284064-4-baoquan.he@linux.dev>
In-Reply-To: <20261202061720.284064-4-baoquan.he@linux.dev>
From: Barry Song <baohua@kernel.org>
Date: Wed, 2 Dec 2026 18:12:29 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wvY4eL1xJhZFrSS8+0iU-u_WZyxyad-_ZbKjdA30BJtw@mail.gmail.com>
X-Gm-Features: Aa3M54ofr1mPZKqSAmwQNxOFX9E0HrqgCK1UvSxqo-cXmW3j7aKZ8_lg9elcNCs
Message-ID: <CAGsJ_4wvY4eL1xJhZFrSS8+0iU-u_WZyxyad-_ZbKjdA30BJtw@mail.gmail.com>
Subject: Re: [PATCH 3/4] mm/mglru: split reset_ctrl_pos() into _update and _reset
To: Baoquan He <baoquan.he@linux.dev>
Cc: linux-mm@kvack.org, akpm@linux-foundation.org, kasong@tencent.com, 
	qi.zheng@linux.dev, shakeel.butt@linux.dev, baolin.wang@linux.alibaba.com, 
	hannes@cmpxchg.org, mhocko@kernel.org, Baoquan He <hebaoquan@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 617A72000F
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: qfq841w6t9bezhq5h954iuzimjtrfrew
X-HE-Tag: 1796206362-111351
X-HE-Meta: U2FsdGVkX1+FBQk3eZ/3Oy0Ff53RElIXMefQVtE1KxESEz03fQ2ekEQHxmXnKeyFyGEH0BxVgjS78P4Rw+3pzyQji6ItrYsXgttsZgHt4AeTCwCkr1NsmxZ8cB16PmVFervoqDUFN9crd/pmKlQ14VOv0vxILoxrV36dryg0CPi6YQo+QhCtvhYwWAa/lIDMKpBgrvZFNNKNO31KrkhXUZydvJh+mIsELLmk83mE9y3RPix0g86DsK42H+7Jrv/4kUOm1Z9c87I11jZnl2vfrnEpYgCD+h+5oUTVrydwv2H9O/+SPuxpzRMn5L4qi9WG/205Mqo1oAsJyjwGNOqrLzsk+4N/VMR5hM5+lezYvlWewGLQueaT895h0871RHMbSo0ob2QL5RfT6T8Ey1+kEaxe+79/hQuseaI19FkuDn2VdR9PJ1nsikSekVkg4tdTn0NGxzdgXpzvh8sXGDQFSiP1y2PKqD9hck6g5ZTZnTNjqlgj1K9v+KQkFvnsCyL0mQLWbpM24oajLf6VbeYWI8lms+II1ZQdExMMls5G8nuaR4fKltU2+jTJAKeQG609Or1S584P6XBlq72Sd89g0T+cevzECbiPm0HZl2g/u2HEFqdreeVPg+j8SRKyCjte92V1nHA3YOWCOFjrjb0yQcFp+xQAB14A+vgoRvTqx5Jp75u1lu25LCVr/jPvQ5XlVW7h3JkcgbnQ16XuIqbXsb9YyANMy+IlHrE/rr7ZXE3KBem1TfE06xNQ3bPZT+4heoiAi1JarNhMKb8Xj/LsMf60dSNK3NDUpXXFhTHhFFnsf3gBzZa4SpJaBSfZK7m1Smr7YnzugElQ6N5VJambzeixHE4alSxj2En8uaQHfgAlGUcR1sQgkaEvoT6gfgmeRaMy7ctLn4nJNYE7lsSzP8HKF/0/apVYTv0nMtyz8julqCyO5PZtTkqY7Vrv/Pyg/HjFOoE7hSdID0cGYPU
 /YzuhZOQ
 kocfwG75IrcDg7hCUUO9NnyvAV3qq4arkgau/JRZ1ESlqv99e4HWnb6Gp7ElxvYFq6xAHUPDW4CfzUIrEt6dv13p2vNj+LNSyVfAVebLTE9ufxt4B5p0xa0VD9PKqFQYj9a8OTuoQlFno4TlaKl+xhwPzIGBH81Mfm1LEKauaCE+/huesqRfD82Ebpb1JYVMRuSbE3KHBnDuAd/cuCfZimJf8yJWBvcOuaJdYhicKewpxdIGGgaBM0/49yKkZt/BUFtTnRJIZrUBmhL176G5x3DAcUyoYwpLUmrqPzeqrGxizQuHbmeKlKldyGOuzQ2nA2HTET7324tBtwDKHEyTF/TK7xy1AeWBLSlpYAvLkYsCHq67jmRB3FdqMN6rN9OvN1QsYCNZDuZsaLfSOO7sKem5Zoo5Q90JM2tUzwsYjDK9Z6Arty7RTGZofFXlkXFeo57CVYHgUhW/zPlth3OJi6y7ryQm893aNw8gyvEDYWoQD1JcbhMqsqcwfL0l+mscAkvibhDXL3IFXj+sy7aPYeFWauWSQieoprme81cohjzL8xqGIk6Sr3XBkHjz2hI0jVRe8Ktw3CpMuDl0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 2:17=E2=80=AFPM Baoquan He <baoquan.he@linux.dev> wr=
ote:
>
> From: Baoquan He <hebaoquan@kylinos.cn>
>
> The single function reset_ctrl_pos() handled two opposite operations
> controlled by a boolean 'carryover' flag:
>
> - carryover=3Dtrue: fold retiring generation stats into the EMA,
>   and optionally clear the slot (from inc_min_seq)
> - carryover=3Dfalse: clear the slot for a new generation
>   (from inc_max_seq)
>
> The boolean also controlled which seq to use (min_seq or max_seq+1)
> and whether to early-return. This made the logic unnecessarily twisted.
>
> Split it into two self-explanatory functions:
>
> - lru_gen_update_ctrl(): fold stats into EMA when retiring an
>   old generation; also clears the single history slot when
>   NR_HIST_GENS=3D=3D1.
>
> - lru_gen_reset_ctrl(): clear the slot for the upcoming new
>   generation; no-op when NR_HIST_GENS=3D=3D1 since _update already
>   handled it.
>

If we revise patch 2 along the lines of:

https://lore.kernel.org/linux-mm/20261202095957.52379-1-baohua@kernel.org/

we would end up with the following names here:

        update_refault_stats()
        reset_refault_stats()

Let's try to hide all the control-theory details inside the helpers.
LRU callers shouldn't need to know anything about "ctrl". The
interfaces should expose only LRU-related semantics.

Thanks,
Barry

