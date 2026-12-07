Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF523606A334
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 18:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ph1PUaTZ
Received: by kanga.kvack.org (Postfix)
	id B3F796B05B2; Mon,  7 Dec 2026 13:37:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B167F6B05B5; Mon,  7 Dec 2026 13:37:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A2C886B05B7; Mon,  7 Dec 2026 13:37:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7E9B06B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:37:08 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 19AB180A89
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:37:08 +0000 (UTC)
X-FDA: 85518044136.14.5F160B9
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	by imf28.hostedemail.com (Postfix) with ESMTP id 22760C000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:37:05 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ph1PUaTZ;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf28.hostedemail.com: domain of bgardon@google.com designates 209.85.221.47 as permitted sender) smtp.mailfrom=bgardon@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796668626;
	b=W3SPFDCCE+UqBYkkirza40VTJznz/u1K2dwhq71dPcBAHdDiuNaCYLve/aVIV+kMra0wUp
	YAsBVKApzyQfic7ZcbSxKEa7SLamvWFrMLEgkEJsQa9CBzPxkZQhQtsuAxxqqmHmAR9JGk
	ZA1z2Ra1t781if5zqZU7U3WSiDsO1qM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796668626;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GiSy/vZExnZnluY5WZOAZn23bEulpPdVpjV2K8jYqPY=;
	b=FIYd0bh/irKDJhP1BHOtK+bqqcQeKNYcEfgJRnFqAD4+7z6Z2w7MwFx/7DJJzCnQTrxYqo
	xP/SHnBTPE73Z+vP+CtwzonQFlCXFEGuh1K5MQFzAu068+quLOvHXoOrSJ5SwC+gvudr5t
	S2XgKFeu8mrIByo7fulG0d39mQ2KUSk=
ARC-Authentication-Results: i=2;
	imf28.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ph1PUaTZ;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf28.hostedemail.com: domain of bgardon@google.com designates 209.85.221.47 as permitted sender) smtp.mailfrom=bgardon@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so3104743f8f.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 10:37:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796668625; cv=none;
        d=google.com; s=arc-20260327;
        b=IYVvh3qxz3dL2y/jKXfy66aHMIpktIB+s+2VFCe99llRnoK4QmpdZhVES4q03u5HU6
         UxPuJ8BI8qDcrnzpX666XLMwAAtLbjZhBPqhFER4M/CYVvZ08z7a/pc4bhU8QKefsHeR
         rZ6+C85WEJNbpevaPaJ+xtadfvZgkDtV+eHCt70mjkzJdzDEuTT1o60tidCUtyAV/pla
         XobC9WlNqovabAMdEh0GKyezmGfBf5A//5M0cKDyjEbITlAkN3SZqtVBkyMVaAJiQWLC
         GBmTVO6N/BUOO0bsOSVj4g+a4xmkELTP1+eJUYoPA0ajl+dP0A9vKSaX7GqEpX37KUZq
         tSZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GiSy/vZExnZnluY5WZOAZn23bEulpPdVpjV2K8jYqPY=;
        fh=5jyoH+VGPBZvZvVf1IoSLuIAYABkfRFYQXtj3PoonIc=;
        b=GK5V6S7Xhx/YTBMkadOof8KauBNSCKThOJU3dg3/LbFKu2s6RotwQsqog5M52aJyRd
         zh322gEmVkRtkEYIaLighBvXEKku+6suIlAqIARbhlHLHgX3z0uU9lwrYbCq9jtTyjSk
         0KiSarCoHis0Yu+N3J3W/CnaFInAvghBBq6V0tyWq3GBPZBgXBhGn5SUnwUAQ9mJPVus
         FueItbc3aw1yf8bjKYOebkmoTBjpAOpkfr0k8EGXFEBWSrs+mf3+3PdWh/ukC9NpdAFe
         6MoSDOOyVydL/4Rq/HMJmurH+7rhfYbgatPdod0wdhIKCebzHtQKC2lOTRNF67NbgKRc
         j0/Q==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796668625; x=1797273425; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GiSy/vZExnZnluY5WZOAZn23bEulpPdVpjV2K8jYqPY=;
        b=ph1PUaTZJUCN5kZxfyE249N5Ih3hPdyE73tgpm1nCqOyFb/glr04jWtZ8qIdPVeBT0
         Sz1xz6DtR5JZjInISnZIc9/7/xC9T6yYujIw3Ppnr0jIxNv4AOpq7cDXaVmrRm90nUO3
         i7F2+njR3Zc5WP4QYwdti33llId7kR6u4PLExfkUas1zbVJe5or/At5BnuIpFp1R+d0D
         vikKnmtgS3nfTvtUHxR2zCwkgCzb/7u63Nzh7bYI8J8Rv1k2FfUMEi62KEDbWqf++ouR
         NVWsLVwezPg9t/OaX6qd8xJTgFbfHUwfRletawUYIEl6ogv3sv52763AQP6Ut4sqacmy
         XzOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668625; x=1797273425;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GiSy/vZExnZnluY5WZOAZn23bEulpPdVpjV2K8jYqPY=;
        b=ltKImZhMPsfEkequzK+bVphtWZ9etrcSAaUebopyhD/9Cw5nPACo0/U65V5UDXk/vM
         o5c2iuHZIqGO2IdSsLLLupObLuEwTsEzjiLb9mJzM+dAhhk40nqDmQHRD3BdMQJp6LdX
         yEIh6HTwn17TEm44GBCLhIUQwufBM2zR+9CVni1GmPasJNawbKV4IdpuPwQ99Q4M49cP
         26tALahGxKGNeekQYhU5INsLgfqUr1pDtigbAcnEUBxVA+Iz0rZMcFygJiksYRTcgsXy
         aO1U3F8pvIXjD4vMP7gWm0SS8fZnmlWEwaVPeqHyhTKEbYH2dl14rWUhZ10Xn+MgbJuC
         K6DA==
X-Forwarded-Encrypted: i=1; AL+hErFyA4eQsP/enqOXbk5ZfqIoQDWjR2ZhWYutIspeKe+CcOW+kf0AUEBAkS0eZMr6OEBTUyJWagHXzQ==@kvack.org
X-Gm-Message-State: AB4q+uEV2Xsm+/Q1pt1FGVfkkXS3P3g3litvZSwNlLFt5uuuJE18s8L6
	jc5eOKYaKt1Bv1MXi5uQVUF7KJb4nVweYfSRJUbX4h14QblBz0kwr5Z8z2ZIWcp9HtCSvvW7+8z
	40gW9AdNiptxHFlDRL8ypmQNYawiPbhkajIZ960NQ
X-Gm-Gg: AZFdTZcfwkV4W6xNt8gkdFrKkkcPiC6APv8iUmcIXYeVANMuLkI1sgg3nl1SQK1B6Qf
	UOfI3dJJmF2a0fJi61L4cS64zte1nAPJ478O/9ZymI7wyDDRggebMpdnzXFIzHXxp7/vhwDC7hF
	NLrGGcaOD2ZkkEzwv0zAVK4HRLVb4x9jCKO394esqfIY6+cbDLo9oSBRmi0OWdjXEgWlmYNXc4J
	f6e4YhcB2YE2UUEUa0aDW6vVT9M1LSJKyiKHKdn7FJ+aP7rImMd8jyQGKqBlHmoHMpCAYwo9sKN
	edAQAnPVMNNn1JSv5xhNC/Koxikix7aUsA9Vn+MWRbip6QOuzyTPd1wMz20/gGgyN3acMc92H7a
	KVP8EuJ7orKaOvyog6cswLlViPf6WhlUdConRsA==
X-Received: by 2002:adf:e185:0:b0:48c:4a62:9af7 with SMTP id
 ffacd0b85a97d-4d1e974dfa8mr24598632f8f.28.1796668624165; Mon, 07 Dec 2026
 10:37:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com> <axXpDb8UmPWEXZAm@linux.dev>
In-Reply-To: <axXpDb8UmPWEXZAm@linux.dev>
From: Ben Gardon <bgardon@google.com>
Date: Mon, 7 Dec 2026 10:36:53 -0800
X-Gm-Features: Aa3M54rRGTSnjRSr_ScHrjXtZMwTO6pB5Z1ge9yfE5hLX6lBK9X51FhfhEDPJbQ
Message-ID: <CANgfPd9unRjJ1et84_rr_W_ELVh1DJhfETBROwV43chTPfjTPQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Tejun Heo <tj@kernel.org>, 
	JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 22760C000C
X-Stat-Signature: a84tatb8dbtc7ebgnw5zzhag7d95uz1y
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796668625-269874
X-HE-Meta: U2FsdGVkX18eR6vIc7kvuywA9wxa6lQCn4d9uAcXAtc4WTsFKfNCFOacbPap+HNRbwDy7MqFQYHznSaaUvFzULnfz8Y4WTfeEOKwyay+EICIB/fxoHOKF2ZQKkMfwn17mM9puFlD1i2YoMwSJbdWppSNHHXtbDWJLw8IQQI4ZqIj62T8V1NSLe7f/aNUhTEtnJG+yRcyzEb+Z0k46xTdFkpDDERfrmYZqKFsTby1drE/bkH4RDiv0wGKmJGvboRp4bQme+6L8XLZhsfRUDKEsI4AJCPpY61k6qgsvN4db6b063XKzHeVmx1orlwumaegpmTwVE3wZdhgR7r0GLd+MFogQ7yqcVa+dvMM+Ir2j9qR65rI5tnfeaBxOZxSR+dMdlLa7pMg/IZrxjxp9ZjOk7MdwmFICsifgNhY+xYKSEzt3Nuo3Nu+lPpyH473nbFCGXQ+8iFUbjXp5l2vMCWNoRDcPNopk6pQaKwcNkVqDO0/dMlp7YtZaey6xaiYG0TfmHHjGkjffZO65mT717Pyp7rlsurHdhToMeVWVoT99Cn/b0P8CHCJPQO6R753Dmrq/SQqR+VH0qOwf5yKLCMmKMNQfnvNHhTeoI2ioujSzpLQS9n6kTQdOSjiBsaupN34P5+RTVmZX6URimGiQgfX3/2kHcMQIqF0Nu3Zl3xQDqtbaFZSwjMx2KesRqtafmh6HTawb8MJy/VjhGl2Ludio+1SJV9P43SOtv1kWiAuSk6vR+fw3f+I4YJyX2BAliP56cbhvh2QM6oeQUAZZuVJdVXTUSVdnSj27N9kwyaWxRDSQKSJ/q7xtak1pdCg+6f+7fGsDrUlqAQdkNvyvifc73pHgOoYl2J6ycPvS6u0dS1a4Sw+7NRmI+zDHMXKiEf5b6JQhxIXIuCyss4lTy4ooSga0zD3j5O6tM+RjfkKrtgp5lFcXPkDhLf3ofpzth5tBGRcEdT/qZExHY3uqbC
 00ELQH7d
 hMpvkzxLPMyL2WFaXlie8iBQEHr5CRsAchZB7bcMTMYjIPrcVGGoQ36nzj7Ifaa1U3rgREPB82UMlNzA0Jku3gi0SKh1ayRXCKuDczwJN2RxofCoTN97kTt5VXn6C0xDHBqMSMkj6T2gvhAp4f9V099tmON16qH6+rCISlcLRS/urYryRRctCUATeqAhp22t89P1HweyJaKq+vTAds3tXZ3mxyikEXxUfo57NXRD+cykJSubP3E4QXHKjtLY7el7kiJD5SbV/Fu4M/2S7N1i/O3Z6QAvz9ZgwNJqarXx0s/pwGnjeyG4reIHOX2qYUWRs6f/0pafYjKUe4e43l5BDValUdisMJ2dtt7DcocLs6ChCrrRfsIgKKNt9j68bQfWQhhszUCo83vHnpMW4gmYSyDzeSPvwJFn2vHoKOADAL+nPuFon6dnwppUl3f/J3N3d488C7Ry2ahNMwExHilt1DXg7dZV/Vq8YoG6JbB8QWn5RME4gMQh+mu5bwgK9XDAGtzhe1EDNI7iydgNCbb9UrKvonSnRL9Yql/w4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 6, 2026 at 3:37=E2=80=AFPM Shakeel Butt <shakeel.butt@linux.dev=
> wrote:
>
> With the push for aggressive overcommit, they are reaching a breaking
> point. At Meta, we see oomd stuck in memory reclaim in syscalls and heap
> allocations, and stuck behind global locks like cgroup_mutex and
> kernfs_rwsem. It gets stuck exactly when it is needed. Today we need a
> reliable OOM killer with the same flexibility and high-level knowledge as
> userspace OOM killers.

Certainly.

>
> More specifically, a reliable OOM killer needs a CPU guarantee and a memo=
ry
> guarantee, and it must never block on sleeping locks or other shared
> resources. Only the kernel can give this; giving it to a userspace daemon
> would be hard and messy. So we think we need to go back to an in-kernel O=
OM
> killer, but a new one:
>
> 1. A dedicated context. Today's OOM killer runs in whatever task hit
>    the OOM, which may be a low-priority or CPU-throttled task. The new
>    killer should have its own context, a kernel thread or maybe a
>    workqueue, with high priority and access to the memory reserves,
>    and it should never block while it decides and kills. Today's OOM
>    killer stays as the last resort.
>
> 2. BPF for the decisions, to keep the flexibility of the userspace
>    killers:
>    - when to act: how aggressive the trigger to kill or release memory
>      should be;
>    - whom to act on: BPF describes the workloads on the system and
>      picks the victim.
>
> 3. Workload-defined actions. A picked workload can say what should
>    happen: a cache can shrink itself, a build or test workload can kill
>    some of its jobs. Killing a process is not the only answer.

This is an interesting idea. Are you suggesting the workload just be
notified and given a grace period to free some memory, or a way for
non-root tasks to register a less privileged BPF policy or some other
mechanism? Or maybe just giving workloads better sysfs controls to
inform OOM decisions would be enough.

>
> This series moves the policy into BPF, but it still runs in the old
> contexts: handle_out_of_memory() runs under oom_lock in the task that
> hit the OOM, and the proactive path runs from PSI's averaging work,
> then from a bpf_wq or task_work callback, and then has to take
> oom_lock. Under heavy pressure these are exactly the contexts that get
> delayed. The watermark policy you mentioned is the kind of policy that
> should run in the dedicated context.
>
> I am working on a prototype of this. The BPF side will most probably rema=
in
> same as this work. I would like us to build this together rather than in
> parallel. Would you be interested?

Absolutely, your motivation is very well put and matches ours exactly.
(Though my cover letter did not convey that as well as you just did.)
I would be happy to work together on this.

>
> thanks,
> Shakeel

