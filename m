Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CEB0D606A6A4
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZcuO885i
Received: by kanga.kvack.org (Postfix)
	id D8B0D6B05CA; Thu, 17 Dec 2026 02:44:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D3AE16B05CB; Thu, 17 Dec 2026 02:44:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C02AD6B05CC; Thu, 17 Dec 2026 02:44:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9B44F6B05CA
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:44:35 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 26D6FA0221
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:44:35 +0000 (UTC)
X-FDA: 85552687710.07.75737AE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 8B5111C0009
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:44:33 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=ZcuO885i;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797493473;
	b=0/HUFU72uADmQZ3kA05xZIjnyfigHKAQEmXD4pGG40lPhDoJx7TdbkRTY5ZDBuDvCKKgLg
	faepMNJCRBEhpYOmm84vrUq8Fo/oBsUGCBU1XZui0eX43J51OekHxS4Fha1YGd2j/7btK2
	tlrNYo0ykDb/0bb3Q4LRmB09DKTrN9g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797493473;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gmcWF2u4oEFsZN04TfDcTyyOJkNcJ/ep42V9hz9Q4zs=;
	b=AMnuvY/MhF40t8Cfz5pIbPzl1pMQcn18OlBIYGRwbNgxmh/4lpvA4/SbP+6LcRlmbMtlsb
	VgBlkJFHiZD8yB3zIkfhckHcxKXmCb3Zqg4zvyey4SCf416utU/ZW8PvvZtRg4cmckY98E
	ts0Ps+1pPgd9VeIEOAAHWhOdxO74mnk=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=ZcuO885i;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0754A61FCE;
	Thu, 17 Dec 2026 07:44:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C6C71F01564;
	Thu, 17 Dec 2026 07:44:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493472;
	bh=gmcWF2u4oEFsZN04TfDcTyyOJkNcJ/ep42V9hz9Q4zs=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=ZcuO885icIzYkIK/Ben+zoYPUZJZoWnPCUJ+4kCQy/bQEQSLrfi1uDlnaZy1siQ/8
	 /n2NYrvpdmKShQ/ttCE3FpvT/OY+/Z5Ig9NQI/04I4nj2Wyt7DfEB9EfD2ErOCRd87
	 VXYFbSJS9sq+LTONF695wbHTjxlSSkFAUAb1AklBT4+ufExqT/gTY8WTQYz1jOFlgc
	 Ti5gHGY27+I4cMxrq7qK51ZpQOrHU2iD0Tjt6aGTdo2H37HhijAZMfjw5Q78kTMUo+
	 MNzeZdVYfiTC1swgaoCNv/u6Ht/ighL/yYoDvBVx8TRDakj0Xd2cmeGzT6tIadAJV3
	 bS64OTZlo/8iA==
Content-Type: multipart/mixed; boundary="===============0325840639060312228=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <a23daa8fb9733b8c89269ca5d25b2abf3a8381303d46f806cc833ab427f0b68f@mail.kernel.org>
In-Reply-To: <4f6c05ba14665ee6acb542aae7e3c4a395ac0434.1797488932.git.zhuhui@kylinos.cn>
References: <4f6c05ba14665ee6acb542aae7e3c4a395ac0434.1797488932.git.zhuhui@kylinos.cn>
Subject: Re: [RFC PATCH bpf-next v3 1/6] memcg_ext: add cgroup-attached bpf_memcg_ops
From: bot+bpf-ci@kernel.org
To: hui.zhu@linux.dev, ast@kernel.org, daniel@iogearbox.net,
	john.fastabend@gmail.com, andrii@kernel.org, martin.lau@linux.dev,
	eddyz87@gmail.com, memxor@gmail.com, song@kernel.org,
	yonghong.song@linux.dev, jolsa@kernel.org, hannes@cmpxchg.org,
	mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev,
	muchun.song@linux.dev, jp.kobryn@linux.dev,
	akpm@linux-foundation.org, shuah@kernel.org, davem@davemloft.net,
	kuba@kernel.org, hawk@kernel.org, sdf@fomichev.me,
	kpsingh@kernel.org, chen.dylane@linux.dev, yatsenko@meta.com,
	leon.hwang@linux.dev, a.s.protopopov@gmail.com, ameryhung@gmail.com,
	tklauser@distanz.ch, eyal.birger@gmail.com, rongtao@cestc.cn,
	haoluo@google.com, peterz@infradead.org, ojeda@kernel.org,
	nathan@kernel.org, kees@kernel.org, tj@kernel.org,
	jeffxu@chromium.org, mkoutny@suse.com, kernel@jfarr.cc,
	brauner@kernel.org, rdunlap@infradead.org, brgerst@gmail.com,
	masahiroy@kernel.org, willemb@google.com, kerneljasonxing@gmail.com,
	paul.chaignon@gmail.com, lance.yang@linux.dev,
	jiayuan.chen@linux.dev, emil@etsalap.kvack.org, atis.com@kvack.org,
	ihor.solodrai@linux.dev, baohua@kernel.org, geliang@kernel.org,
	linux-kernel@vger.kernel.org, bpf@vger.kernel.org,
	cgroups@vger.kernel.org, linux-mm@kvack.org, netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Cc: laoar.shao@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu, 17 Dec 2026 07:44:26 +0000 (UTC)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 8B5111C0009
X-Stat-Signature: prfawmh9dug1t6ixfz3sjympg5ky7s7k
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797493473-899737
X-HE-Meta: U2FsdGVkX1/OTHL2C4+vPjh76xoKoxes6ly8wUsunFynLGXJ0qSDBjAM9Ph77HEPbs7KIy/PJF+3K8HyXNoihjBbW9MROZtFhSz1AEnJWpXIVpwwgd91W/aISEYm6o59VyHsqUbB7Lk2iZwzQKp5si/ahyWhT32PQTKrW2q4Z71rvionTWUdal8T12FG9nwBCDSGzO0dcmJj9qWy23lgOuJgC/tj6O8QLE2YxBLVnbtBhlcK+fOXJPuhBjF8q1Ez1gOPyBfj0DYGaUA6zN+vOGzMEaKpfh+m1xNLOV4/3w+/N7dtRAwAMoFhEn09OZls5h8t+NpD2/XOx3Trvl2MsMR6nEow46vn2aH6aPnMU1OcQ4uCqOcNR7SNQaISUL5bzETYn/EaLdfxjiISizYqR9yHmMOAsTz+cG1eJJto/XA3+Zod8/UdJqKCCEtnRkYfeaPJY+JR8LHwFtGRU2d9XLVn/aVARGEOJC57si2fKmYB61QVSZe899ES4zLWCwliFy+YD6KAtSXwj1IBd3RYz6a8uFEMustWp2QZpFqK0Z5XcDySbnJUA5TtGudsUoNe6yA7xPL3gZ8JRvGVeEO+OkXQdPy7/9Oq7MLkKgkSWTKXVaj3uofUJgjJyY3ZE9B14Dmc5d8x3R/pYPUEV21O29Y37vip1B8Qc3Quts4+fpp0Dr2jaiHDc7s+mR2QTIHPxs9aFKeb53P7Bf1LjKnyX/Y1Fqy2yuShRtOyviguDP2Oypbmp9+fiW+46LkceNfduxPC/t3cEohBUgU/m8gsy5K8GhRC9JFNfAFxsvBBHz8UAExwXIN7aC1ioRhU8Cx/ckk5fn4WdUEdEjRXwhFAvadn16/xZmxonrd2n3X6sG7DcFcc3yrp7a7AS0vnxYRdju3rKMpLwNKaOr/wx5FPkDT6JrJ29KTnPX2VwdJTrzSk8JG/KKlqw5R3hjjMrQtp0wnW+BQSy52Q89mH0nq
 I4EokVIL
 dvIRfAGxO/iwnNENW2Vqq/NQvF6a+DUJufn+P/2nm4bHfIgnChmmiFVSSM/tr8tAvZSt2iuAoozkLBtOPwjgZwJ0VKt8VcIaOCwt7gdbky4T6MbCNpC/cIihxWxMClxm7ZCnkZeE8Ahsl64to7v1A2RrE2Wdt5e24wMpWCOQzbqCRb6X0vBhgs1sR2IH0pU74zuo2IhteQWZk39BYbj2mKtiewt9s9hwWwceKzLy6Qxqlv/KEcEm8Syxz9YGjxQV/fj9vNiXQS/+1UC5YER5UjcS3+GyPCsnll6ujzJYW/xj+Ikv73tNgh/gKCE+Xpctq/vYCnBrNJ6RWbmc4YN03DtCAl4n4Lm8ljodBNIkcVpZdgOpJvuGqcLp5jL7z615dDS47G855vJXvVA0Ob6F6fHvjliwtfGVhWeJpbMYF9irI9G6gjQCV1/HqAHchng2ac+1r9QLZNWRPhe1ORNJiJQq/P7drvyPs+9h1jCuOrtbkxe3nFnbeYA/111xXf7XhbQXfVdq4qJsqCdXqtfGUdU2bEiCPSjrgKPvocVHQzfnVAlyurzvStkTr7nsRhrbmRaDAlRLint/GyjznUEgl4oN2G7rIt+Dkkd+sSDJCGFNGoh0euNWf7e/cd4giD7aVkYetGH8r2181Fn1Y1l0W9wSkfyU2sU79NU5MQYpV17iNG0GgKJx91heKHCM25BPdgVa+1BC4O1jFomzHFTcJ7Gds2eIZbBjESho1afYCajBO2jI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0325840639060312228==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> memcg_ext: add cgroup-attached bpf_memcg_ops

TL;DR: Comment only: in bpf_memcg_get_func_proto(), "none of it sleeps" looks
inaccurate, since base helpers like copy_from_user may sleep. Charge-path
safety actually comes from rejecting sleepable programs. Suggests rewording.

> diff --git a/mm/bpf_memcontrol.c b/mm/bpf_memcontrol.c
> --- a/mm/bpf_memcontrol.c
> +++ b/mm/bpf_memcontrol.c

[ ... ]

> +static const struct bpf_func_proto *
> +bpf_memcg_get_func_proto(enum bpf_func_id func_id, const struct bpf_prog *prog)
> +{
> +	/*
> +	 * The base set is all a policy needs today, and none of it sleeps.
> +	 * Anything added here must be safe from the charge path.
> +	 */
> +	return bpf_base_func_proto(func_id, prog);
> +}

Is the comment "none of it sleeps" accurate?

For a CAP_PERFMON-capable loader, bpf_base_func_proto() returns
&bpf_copy_from_user_proto for BPF_FUNC_copy_from_user and
&bpf_copy_from_user_task_proto for BPF_FUNC_copy_from_user_task.  Both are
marked .might_sleep = true, and they are returned regardless of
prog->sleepable.

The charge path is actually protected by bpf_memcg_check_member() rejecting
sleepable programs, and by check_helper_call() rejecting might_sleep helpers
outside a sleepable context.  The proto table itself does not guarantee
anything.

Could the comment say that safety comes from rejecting sleepable programs
instead?  Otherwise someone relaxing bpf_memcg_check_member() for a new
member could believe the base helper set stays safe on the charge path.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49999737771
--===============0325840639060312228==--

