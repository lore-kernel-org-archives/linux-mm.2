Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35553606A32D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lr9zzd4k
Received: by kanga.kvack.org (Postfix)
	id 5859F6B05B2; Mon,  7 Dec 2026 15:08:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 50F8B6B05B3; Mon,  7 Dec 2026 15:08:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 425B16B05B8; Mon,  7 Dec 2026 15:08:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 174956B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:08:25 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A34DBA8439
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:08:24 +0000 (UTC)
X-FDA: 85518274128.14.C6226BE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id E826B180011
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:08:22 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Lr9zzd4k;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796674103;
	b=sjTp2ZPg1Jc93GpFGRZBO+2Z65Q+e/xotCl9wdTJQrhl8qFMAM1mMCZg7Jqb7a01Ip03gb
	IkOq9S9jm9y88WXapjkS9EuDusLQ1zzlGBmb0rA/u+f01T9HCGPlY5wSd3sIBlgKLHV7Fs
	Hcdc2cNSTOnnrzI2my2cTDnhFVsWI9k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796674103;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5k+OxQrh6JtT3KC/zG8foMHc5scm0j0d1qi5I2vhPY0=;
	b=m/dUFVvKpYxvOaljHowQInNHiaKOcVOFL4fcCKy6ryByf2IOA7CoOXWljCxLoBZk9xUnQa
	PEK7S+LEzFRVK8DIgFLLFwAvg4e+6txruM1PkBz8s/o3gh4YPPpGBnz48yGZ2J8wAY70u5
	nKt1As3roB4fV/gaQ1MKvoaoBGDgq/A=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Lr9zzd4k;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 73577455CB;
	Mon,  7 Dec 2026 20:08:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79A111F00A13;
	Mon,  7 Dec 2026 20:08:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674101;
	bh=5k+OxQrh6JtT3KC/zG8foMHc5scm0j0d1qi5I2vhPY0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lr9zzd4k/ToNR+90nwdr20wl0HQbNUlvEkVwrKhWK4B7Hlxsmf0P5IyJUY7zfMZ24
	 rQ5+txwpMw+ePTlr8B07dfutVy61Q01QhOXff4Rqu0QqrUm256V/PKy+t2DQlNGwQo
	 8/z/3NQ+lJBFkAY2OZxe3H8bBmM18GqB87RekYpsyILHY8qVBqTGmfaxKPsGcigSV1
	 KCbX6JvEaSAKBt3B0zIQCsd6JUpdGEfr6g9gTuuELTEDDXReYO+ubdn7RcDeqbi3tP
	 YIOutRoxko6LpYhOkBMuD8vEGoPOhvqnTP3VvusvbrtzuUuSgGoD7sGcwSWvD9xJvJ
	 kPGzAXQlwCY7g==
Message-ID: <sashiko-outbox-254975@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v3] percpu: do not put btf_type_tag on per-cpu
 variable declarations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Gupta" <vineet.gupta@linux.dev>, ast@kernel.org, andrii@kernel.org, daniel@iogearbox.net, bpf@vger.kernel.org
Cc: dennis@kernel.org, tj@kernel.org, cl@gentwo.org, linux-mm@kvack.org, akpm@linux-foundation.org, chris@chrisdown.name, acme@kernel.org, yonghong.song@linux.dev, eddyz87@gmail.com, martin.lau@linux.dev, nathan@kernel.org, nsc@kernel.org, linux-kbuild@vger.kernel.org, ndesaulniers@google.com, morbo@google.com, justinstitt@google.com
In-Reply-To: <20261207192655.247988-1-vineet.gupta@linux.dev>
References: <20261207192655.247988-1-vineet.gupta@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:08:19 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: E826B180011
X-Stat-Signature: un858jkcex1ykwcgx3b9j6yyo7ky8dwb
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796674102-502982
X-HE-Meta: U2FsdGVkX19WMOZDwZMW8cO4JW9fprIaNrz9aSPuUEHGs2mnQ6zu9v0tCQnPGrEmsOAS3LO44EVlA6blYf4WNGivSBonA/Y7BgNKceRdpIOtvrDCQ6u53GsbNQs2VHG2lBTRRRaBUczqSseUMdMfy0/8yb7pHLblmEO6a9LtcVCn3+I8ReyW2+L8ii1AVXuhOr6WuRodTKm1vQlgBce4cDuEi6VIa/ilb7aM/c609uWyHZJV7IGn2ypiVNza3WLdFZKcFO+AadvY8OXAeAI3pSHj8rXdCoccBLwLFS2jWnm4qqknV2QUSUk5MSi7qhu9Ec6AfRxsDoIJHNzLk1S8FcHAD0xL25YcWYObxL/05qPu3EJw6cV9krl3sTXDae/9FZ10YBS5F0SRkwsvTnMjVkpNoTaqPcICQA3HsJ6k7DNGmyaU+2qQIo4XmYcohK6sSOLj9TcPm4ghUne7kWAgJzd8qYA2b/1w9DbjIv5rr3ilaJhRfFfcC/rwgH0GimKYQ/cbRzuTjbBYhk/n827+jsFA2ZY7uDY79/f0xO762uY6MXlruFuWVb3ZggUl7FYKmkoBHHY7j/NQQeooklFYdzGob1saQ9R4EGKhgPV/c9UlfUy50S4n4Rj2lsI0+kORdb7VyqQTIpwfl5MVelyOFnopvqxT9aJgNaICI2ezBzHyuTyiKEkubGMQ64uiRMCoeLSM0Yf1wsIAamKSHSvMuq+fm/27p2ARKvhuTvfPEfl6LBoNFGALlx9fNWCK+WJ8E4xqVmArGbIun+5HcNfp9U9uy6MuoafBkAhVuuXn7RV8u7m7Y/KT7EXJ1NYm9iNtFye9/yKxZ/TPaSp36hckxRDGasSXCU/ispGLe+/ImevVNvd18TitHcJktptJH7GKU8xBZlp7C46dR4Cvf4ALaQ/9gydpBkndHA6fN7nXUG9bpXjCky8g02K3UFzPPAgpeJJp5ZF6AkHPjXWdbsJ
 Wza2X2H6
 lWUMLMYkbh5vPP+hyAorneYv+dxS7QnysIcMZa0ONz59GWG2Q2tKDUrOSQqFcnkIHU7vn/WK1irS2MyozrEQtrt0VlJhNyPWorGoJEazbvYFJbdkf3RhTvs88kL3xJQdboO9qVVya64xRw2nSVAQCnjuxTkFi9WaLqBJtKsUXtlU9khgCtbUxQFcWOUbHvUe62hMEnvZ7S5W3zBSuexNABbfA4xbha+y5TQEl81wXKND2K9j3FGhWswnduFTAvLmlRVi+2WeBIibX0FngxTCuR9YmH2Rh3wLwdLWVt+sVKdTgOAPfsickfk+JLLKVTRYywg8jQ4BryHav949A1kDvV2nSloJytgSDHhZqscKDWRg/gHe914KxlFSUNar7dUaCa5MxlCGjPZVNOkqqtvnmEEy/ECyGZlKD3npaaFUHHP7GT39+mdZ9Uh7uyrGY05YV3pgOjR1GtiMXSdZl6QrMYOZBpnFOJmWse5GdyY/NY5cWkXNQp3YBbRu34Sa2Sj02+dMRk/cHpsX9gveCimTq4Yt63l2UKGOEcbb9xceQuErAjhWLYc0cp5MXbsoIqM1ZXIH1QBSIDtUybUEoximHS1fWUixZo/9yFEw4xwqKg/5LbJ8H31qUUUebtp98BGCcg0yBy+FBxI5+uBM/0fRtQiQmHc3TFuhBa+LRZFfvMtwtvM6Br99PgqsTJQc92JRggVX/dG1FUPm8ChWi7BrU5fVIQeJCqOPmmzv01Xu6s9ps/42D3ErFr5Dr//TNyGaPGhBvsR1DpK8JkQ9NssY5IcHL9nkc0mLToyYdgnMRUBQb6BMpgAfxGH0DQDJJRWEATkuCfy8yMZlEmMIQ7Pe2iD9//w==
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
- [Low] percpu: missing Fixes trailer for commit 9216c9162378
--

commit 2d0a97d09df486ff2765c2d9c7dd9d96617fe41c
Author: Vineet Gupta <vineet.gupta@linux.dev>

> percpu: do not put btf_type_tag on per-cpu variable declarations
>
> __percpu carries BTF_TYPE_TAG(percpu), which records that a pointer
> points to per-cpu memory. __PCPU_ATTRS() applies __percpu to the per-cpu
> variable itself, so DECLARE_PER_CPU() and DEFINE_PER_CPU() put the tag in
> declaration specifier position on the variable's own type.
>
> arch/x86/include/asm/processor.h has
>
>         DECLARE_PER_CPU_READ_MOSTLY(struct cpuinfo_x86, cpu_info);
>
> which an x86 defconfig preprocesses to
>
>         extern __seg_gs __attribute__((btf_type_tag("percpu")))
>         __attribute__((section(".data..percpu" "..read_mostly")))
>         __typeof__(struct cpuinfo_x86) cpu_info;
>
> and GCC warns:
>
>         processor.h:232:36: warning: ignoring attributes applied to
>         'struct cpuinfo_x86' after definition [-Wattributes]
>
> which -Werror turns into a build failure.
>
> The compiler is right to object to a type tag on the aggregate, and the
> issue is fundamental: every variant of an aggregate shares one DIE, so
> there is nowhere to put it. clang drops it silently and GCC warns.
>
> The tag is meant to record that a pointer points to per-cpu memory, and
> cpu_info is not a pointer.
>
> And this gets worse: for a pointer-typed per-cpu variable GCC attaches
> the tag to the pointee, so
>
>         static DEFINE_PER_CPU(struct bpf_hrtimer *, hrtimer_running);
>
> comes out as PTR -> TYPE_TAG 'percpu' -> struct bpf_hrtimer. The truth
> is the other way round: hrtimer_running lives in per-cpu memory and
> points at ordinary memory, while that record says it is an ordinary
> pointer to per-cpu memory. clang emits no tag there at all.
>
> Add __percpu_var, which skips the BTF tag (__percpu under sparse) and
> use it in __PCPU_ATTRS(). The cpu_info declaration above becomes
>
>         extern __seg_gs
>         __attribute__((section(".data..percpu" "..read_mostly")))
>         __typeof__(struct cpuinfo_x86) cpu_info;
>
> The pointer spelling, T __percpu *p, is unchanged and keeps its tag.
>
> A side effect is that an x86 defconfig built with clang (not GCC) loses
> 140 TYPE_TAG records and the 140 pointers to them, and .BTF shrinks by
> 3360 bytes. The reason is that before the patch, the tag on the
> declaration also tagged the type of the explicit cast in
> __verify_pcpu_ptr():
>
>         const void __percpu *__vpp_verify =3D (typeof((ptr) + 0))NULL;
>
> clang records the type of each explicit cast in DWARF, and pahole
> converted these types to additional "orphan" BTF records, not referenced
> by any other BTF record. The verifier uses the percpu tag only on attach
> function arguments and struct members. So the loss of these tags is
> actually a net improvement.
>
> Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

[Severity: Low]
This fixes a GCC -Wattributes build failure and wrong BTF type tags on
per-CPU variable declarations introduced when __percpu gained
btf_type_tag("percpu").  Should this include:

  Fixes: 9216c9162378 ("compiler_types: Define __percpu as __attribute__((b=
tf_type_tag("percpu")))")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207192655.2479=
88-1-vineet.gupta@linux.dev?part=3D1

