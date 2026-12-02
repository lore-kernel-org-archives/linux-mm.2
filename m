Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3D0D4606A33C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I3gJwQKj
Received: by kanga.kvack.org (Postfix)
	id 67BE06B00EF; Wed,  2 Dec 2026 16:38:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 652D46B05B6; Wed,  2 Dec 2026 16:38:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 541FC6B05BA; Wed,  2 Dec 2026 16:38:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DC65A6B00EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:38:28 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7DBA31A04C4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:38:28 +0000 (UTC)
X-FDA: 85500357096.18.1308BD2
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	by imf30.hostedemail.com (Postfix) with ESMTP id 8226980007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:38:26 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=I3gJwQKj;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf30.hostedemail.com: domain of bgardon@google.com designates 209.85.221.43 as permitted sender) smtp.mailfrom=bgardon@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796247506;
	b=7CzHw7cw6+hw/X+3sEj3ON7LA8z14xi/nukoK9jnoAOtbFo2SDqDErvQjvQYAB3Tg5WfjN
	tQ8RGtg94Icn5DkDAbtuOV84SFKn1+GLCH4l1s+rzLHeb+Yb7xxY47UBgeTpAcL72e7NOb
	u2M7r+eVWPCy6hNnILzJth5kbCzR/E8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796247506;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YM13zLG+TA2QAzGI8iZVZfbJkOeY9KL0ftd7AneF7xY=;
	b=EDxrkDe6Dh1pd9xxLvkS9lltAQUyX1dcAJzgTep2MT4o0h6uFYeahWWWLtczGoIMYE9RET
	iaL1BNoE5/VgIbfbRe5Fmx/ZXaV9XcseQ4XF5HtA9onPuMm+NRN7f6y701L2fPzRxJHlEx
	dIzFKt0ztiE+izxolvskoKOTT7kRuDE=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=I3gJwQKj;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf30.hostedemail.com: domain of bgardon@google.com designates 209.85.221.43 as permitted sender) smtp.mailfrom=bgardon@google.com
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso11922074f8f.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:38:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796247505; cv=none;
        d=google.com; s=arc-20260327;
        b=O7qCrQ50oiD/p1vheLyd9MmtlcIZ04c4BfgW5tIZilBcEOL9HFmvjHQS5gbYzKFhch
         O4TWMRhx4YbX7ErZplcn28p7eWkMnTwDmhufV1dpsGhUuml/KL6DnooWfwRlxGG1hQto
         tVqmox19WaS/dgZMPxpFJFw+N1mNU+UxxauyEDUl6MUTiPgcPLycPTFAOZKECN0XIRnw
         pS7v9msmXtXyzkKZVobauE3I0CSxkR7BejpwyhPgtCLcdIJ89iDfaJ0QokvOS0Ra/U/W
         E0sf4tgbboEVI9l5a4J1FAfuBDfnkkes8qe0tPJKEuO3V2uNilC8QR2RSYeRAlsbO6aT
         0Hlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YM13zLG+TA2QAzGI8iZVZfbJkOeY9KL0ftd7AneF7xY=;
        fh=W984pS59ien1UkXFuvU0ytiUI7NyVUtPAb5HBKhMUgI=;
        b=U0vkQ4UWxMxnst9nWcxrrr5mP9zM8EEtl/ry4FiYze5rlHGUNWJr88i+KKN4G8Ovdj
         BwZnyorr4G2abSPbQ9tUAtZY3yhmJnTD9x0mCjQwwcylPPUy0fPeoCoejGWy5E/NeSgl
         HgYc7IHwHOUSw3HYRYZiLylWrYyTKKGvY4FRRKk36FX2qyAQE05rQ8xUqTJxdfgehBID
         rgJ/D/QHdr2Zd1XkvnczwXWODGuQg6m7mcZwk+9fA1pSeqXBl+iagExOj4C3M0e7fYlV
         Qt3zxLHbOeTtwyQd5Ozyxp7ws2GNpZ0JnxMmJl5RxaAVEjk7XDp48IPZIQTP3syMQYPJ
         9XHg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796247505; x=1796852305; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YM13zLG+TA2QAzGI8iZVZfbJkOeY9KL0ftd7AneF7xY=;
        b=I3gJwQKjFWaO/OdLkDYPulrAnS6jmVG5+zR8KjH70rXtTnvm7RCj6r4hnXX4Mg5DmY
         FkXJlFZXsklUFIVeRifk6BXRMlP9Icf7bLIpJkvVSCPcF0XJ2OlpHJZztiPeG6Zod5UE
         mglJmrUvpGvw7ilY9ziEz/O8L5wHuDcA1eONtXjbO1bqzXDrXjukUgNoiYwMHjiIbIRR
         dpLoF08En6XNgTDIpd3uI0AlZ6acuuxmRtGkDmDtczoHGRM4e5RAbRyU6Zxs1mkmQ72T
         MUeCDSHWy8F6NvBFzj63v8RbCvBLKqlC8Udqm/whW6HLBz7teGllh9M2bdBkWFatIoyy
         YYmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247505; x=1796852305;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YM13zLG+TA2QAzGI8iZVZfbJkOeY9KL0ftd7AneF7xY=;
        b=mIKo3GAV5gt28CdFRVTdMfxbDIaB4zFvmZlYqcp1aiqNemBqySZY0JXWWKLOuAXpGa
         YxJ0q12QNsoOdcU1vUX2tgffIXz2fHdFKTXxDMcJyf3ydiyHKdQKmRLzj5g4bOPLKjMm
         YmlpMD0NRl5X0SmCJ+pcizhQAEyvD0aSuu4RPZTD2LaTFG10bmbNH4Y3PVWa76kZpHrg
         KPQk5Fl222akKVtX6YEfHICEwGRjAW2oDkYlxU8K4O3CcOf7I8wB7MGWavy4ueEG4PWK
         l4U3c6lQurE2nT2zPxjZq3v4FMohefyLET+e3yqxfRGoLZKSmvrxVB4gX2pjFeKnPGFs
         BW7w==
X-Forwarded-Encrypted: i=1; AL+hErFHupQQoIo2f8XSMElWscLbAW/LudEnX38m+ld1V9x8tIHiXPxHcDQf0afN5CiXYVH1ZERHxPwgfw==@kvack.org
X-Gm-Message-State: APuU4Z+ynUdPEerXBPpsIeCcZ1KlzidhrmuHGerx2PB2HZtpM8BX0QRr
	i+P83QwNbfKNEe+ET5SmZPiTWvYL6SjkDsSol3wG/+CePmdYyoVTP1PXYsGFlmkWZhr+XU0kbEj
	/PjL3JFaiBeldSt3eR+J0lnFNJHq5jp34NvhVmkWt
X-Gm-Gg: AZFdTZeLyJXcSnfsLqgijIArOW1nE/TY9zluw5X4k66+HKOeqb9WVU/53V0ePzAiedT
	SYYCAXIC8eGMdBRTuRPW5u8WEBIAfj3tm5+1i/wcaxQQ/ND9ya/glaMIegZ9iIuiJ+pPZzivI2R
	ZRSupvl4sSDxn1lDa3e28QhzQ96nWXbdVivqRSYD2e6aeG73s1gQ85jKvYBT0UUvC9vLvqkrIpl
	/LDDKhZwCs3CYRQBsKVCYPW7x2NydGyM5oh85bfbu53ZbGclUPgEXVPrGsBJqH579BmfuKp4YoC
	jsP73pBg5o78MsqX8XX4pDy3X+FdIi4IiTF/zrd566APaMoRQJ0BeMO/wsScZAkiM7dBXxCY8fD
	mXwhoei/U/D+2rmBxwenFfGMJY1AylPbUF/MQx7pZmZ0f/I17rzobLlpsIkh6509u7LM=
X-Received: by 2002:a05:600c:3b94:b0:4bb:6f41:39be with SMTP id
 5b1f17b1804b1-4bb8880ca3cmr997134355e9.15.1796247503801; Wed, 02 Dec 2026
 13:38:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com>
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
From: Ben Gardon <bgardon@google.com>
Date: Wed, 2 Dec 2026 13:38:12 -0800
X-Gm-Features: Aa3M54ruz3K7SZ0agk6Yjn7NxIYPsoKLnFtILREJJ91SbA5U1e9POPVT1IDPaG4
Message-ID: <CANgfPd_58-1ckL01YVM3HF96c2FefruckzMVs+XMQDN7M4_wuQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: gyofaewuq4qx7s8ykkpp7i1d1xbzbqxe
X-Rspamd-Queue-Id: 8226980007
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796247506-820988
X-HE-Meta: U2FsdGVkX1/X73AbV0+dSbXrg8/93njZRSqQwiSRKrPEJcOW3omTRd9G7N4BjiRdaVmsMXR3lxaUcAYeJ28ptVdkSISvDLD5DqsSMfezSeJ/A8kC2Kl2kpJkoAxOUoEeNGcb4kK2WAgArXJssfMi0NrGcfADVwyXfBaEYucjL1RFBe5ZkqTcN3h0OtxV3/rtfPSwesbDsuivgP5YtbiNNf/+cOygLZDsdQHUzgC6eyjuxVDq64IhR5uKmCkHZGPwzOb1MV94+VwOHWl9WRN4F7TpZWmgc2GP7RMS+48k4OKO4KccaWS2967KrHfyRJW4rSuaGgbD201nE+BWcSVZO4aYov7KTmbt96QmiUl2TwA09N6W17Cusd8aatHvl8ArT5bjLdh5N4BXZgxAAUnqYVBzsikxpztfEXYyT23co+rrK3dRP0ONUNfDmd4L8G+EGMpw0elXzftTxq2sU/m/CdAK7h7Y4eF05249pQLnSz9XVVf3W+lCUT4EEqYH5z/MhXnU4Fgk5C3xLpqT1DvITVlnd2197UjVX0+7ExwrS/SkZXF/ZfC8feGqbbtXD+EBW5a8h9aMas/pQtf9XOR4DLdI107Fmyc4jaz2g2sGLgUsVwoh+RpuWkPQ4A0tpvirZ3/ot1S7SogV0aejpwq6mWQ30IGuy7a9vM5sWqKVSL2LUbiG5ZUqB2HMAHCQUdn1sNt2AljaX37DYulNelpuWHSanC++2Xv9uUhbhENzWsvd5uRHKmAJuTvouM3PrZv5n3dauG7clWGugF+n5Qy2pqZ4a9I+kQjXlbmm3zef5dvTf/KW5P9XvGbgIs1NuiGenC2JRZ9g43OAB/y6cvsCj9J96anDZooidUu8jPC2Qs4Y4+xHoKglccVB46CQh+tE8GkSkZaY2HvzrkENzkdiSjG86FqxgdW2Q3z48u0/nAJGtv+Ibwyb/AHeWpAycy64myjnWTx2z+URCQp2kaC
 wDwN9k6s
 tlYQff2xSENnn8iLGwk3eSWmH1TiwNIOEdzvld/yTaN3EYy5GYwk4lMmc6zJlPk/ZiT9DoBnwnqbapGheaSa7u9XYZ2plcSjAX+FL+D0Rydj5cfaUk2xzSIr0mWU+801pbbiVNW62OxNVvjx8E7TPNyU22TXcxM7hIpsgrHv8zBF5GYY61UGflrW1L/iArNPgoT9+XeliY/GVozhGeikpztkU+SdMkUF7vVgeiN3XzNX5xYe0yyofFGagG6ILSnIvpOQEC5Xsl7jivqKtBuZo9qrVZVNMUjaGEM1kGFAUe91OzNqSQ5k3QG3DdmjZX3udHV1XhFJoPkPr9YVGcbdJ1iI0rcntihCsD4Tq+odhBuZw5HAYHDQUx4fR3lZ7IoDUlopSYc9VIhsgSn2xA547/yn3Y0biWdPqCreE+rNBHz/phOQyUOVjMJrExZ67Lps5qEMsr3z3YXYwqkDbma3xCR88KLubYzCxxFAjYFo0SiahQaQhXo/gCZ//GdX344KC+WVgs1l/r9OKdBogext7jL8jtqAojD5jSq0tfpfNjFOSZBsM4VvnJS41GB+50ZlQBjRLgXQL64GFapBduOMQXGWd3gssTOj7mSKla+mOixwbidsAmY5MFJyIF0qdxKAGhaPFiZUALTiNhPGuPEVz0JGI2E7zDHE8D3TCarQ5/4yUSzC+JClBcrc5E/CfdA7Zwz0JDlri/L70CHvvXdKMDYdSipb7WYK9ItHsJWfuzEeoqJakCDQ27etNpqiyQgGVsVNPkqHLHM7gqho3GlEveBRbaR6bNqn0q3SqesV+39F5IgpMLhT0QFWYWUmVPOKGAUOM8dcAxplYbdUEJSef17pUYQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 1:04=E2=80=AFPM Ben Gardon <bgardon@google.com> wrot=
e:
>
> Note: I am taking over this patch series from Roman Gushchin.
>
> This series adds support for BPF OOM handling and proactive OOM preventio=
n.
>
> One might want this to:
> 1) Implement custom reactive OOM handling policies with smarter,
>    application-specific victim selection.
> 2) Add greater NUMA awareness to task selection.
> 3) Create proactive OOM prevention policies, which terminate tasks before=
 a
>    kernel OOM is invoked, to preserve memory QoS.
>
> This creates a generic cgroup struct_ops interface, which is invoked befo=
re the
> kernel's OOM selector. A policy linked to the struct_ops can select which=
 task
> to terminate, or expand a memory cgroup's hard limit to resolve the OOM
> non-destructively. Earlier proposals [1] have augmented the in-kernel tas=
k
> badness heuristic, but this series goes farther, leaving policy entirely =
up to
> the BPF program.
>
> Past attempts to standardize a single memory-cgroup-aware OOM policy [2] =
have
> shown that selection depends heavily on workloads and cgroup hierarchy la=
yout.
> A BPF interface will provide flexibility while keeping the kernel OOM
> handler as a relatively simple and reliable fallback.
>
> To prevent OOMs in the first place, PSI-driven userspace daemons such as
> oomd [3] and systemd-oomd [4] terminate processes before thrashing or har=
d
> stalls, while leaving the kernel OOM handler as a last resort. Moving som=
e of
> that logic into BPF avoids deploying and monitoring a separate privileged
> daemon that must itself survive severe memory pressure. It also unifies O=
OM
> accounting and logging, and gives policies direct access to kernel memcg =
and
> task state.
>
> Series Overview
> ---------------
>
> - Patch 1: Preparation: mark struct oom_control::memcg as
>   TRUSTED_OR_NULL in the BPF verifier.
> - Patches 2-5: Reactive BPF OOM infrastructure: CGROUP_OOM_OPS
>   struct_ops, bpf_oom_kill_process(), bpf_out_of_memory(), and
>   cgroup hierarchy handling selftest.
> - Patches 6-10: PSI integration: psi_avgs_work_tp tracepoint,
>   psi_group::cgroup_id, allowing bpf_out_of_memory() from
>   tp_btf/psi_avgs_work_tp, and PSI selftest.
> - Patch 11: A systemd-oomd style BPF OOM policy example and selftest.
> - Patches 12-14: Allow proactive BPF policies to directly terminate chose=
n
>   tasks without falling back to select_bad_process().
>   This complements bpf_out_of_memory(), which runs the full
>   out_of_memory() path and delegates selection to attached bpf_oom_ops
>   handlers or the in-kernel selection algorithm.
> - Patches 15-16: Allow OOM handlers to resolve memcg OOMs by raising memo=
ry.max,
>   as suggested by Michal Hocko.
> - Patch 17: Documentation/bpf/bpf_oom.rst

Apologies, a script mangled this and cut out multiple sections. Here's
the missing content. I will fix if/when I send a v5.

Base Tree, Testing & Tooling
----------------------------
This series is based on bpf-next/master (commit c846c98451b9,
v7.4-rc3-2627-gc846c98451b9).
Testing:
- Built each commit incrementally on bpf-next/master with CONFIG_WERROR=3Dy=
,
  CONFIG_MEMCG_V1=3Dy, CONFIG_PROVE_LOCKING=3Dy, and
  CONFIG_DEBUG_ATOMIC_SLEEP=3Dy, including BTF ID resolution
  (--fatal_warnings).
- Ran BPF selftests in virtme-ng (--cpus 4, --memory 2G) with
  test_progs -j across oom, oomd, oom_kfunc_neg (3 verifier rejection
  subtests + runtime boundary checks), oom_proactive_kill,
  oom_raise_max, and psi (3/3 consecutive passes on bpf-next/master, no
  lockdep, atomic-sleep, or kernel warnings), as well as existing
  cgroup* (23/23), task_work*, task_under_cgroup, and
  verifier_kfunc_prog_types selftests.
- Verified compilation under non-default Kconfigs with CONFIG_WERROR=3Dy:
  CONFIG_MEMCG=3Dn, CONFIG_BPF_EVENTS=3Dn, CONFIG_MEMCG_V1=3Dn, and
  CONFIG_CGROUP_BPF=3Dn.
Gemini was used to help rebase, address v3 review feedback, and for
pre-submission reviews. It was used in writing patches 11-17 (kfuncs,
selftests, and documentation), this cover letter, and the v4 changelog.
Everything has been reviewed and verified by hand.
Gemini also pulled from a public, but not shared v4 from Roman's GitHub:
https://github.com/torvalds/linux/compare/master...rgushchin:linux:bpfoom.4=
.rebased
Many of the responses to v3 feedback were already done in that branch.
[1]: https://lwn.net/ml/linux-kernel/20230810081319.65668-1-zhouchuyi@byted=
ance.com/
[2]: https://lore.kernel.org/lkml/20171130152824.1591-1-guro@fb.com/
[3]: https://github.com/facebookincubator/oomd
[4]: https://www.freedesktop.org/software/systemd/man/latest/systemd-oomd.s=
ervice.html
[5]: https://lore.kernel.org/all/20260917200542.3689605-1-ameryhung@gmail.c=
om/
---
Changelog
---------
v4:
  1) Taken over from Roman Gushchin by Ben Gardon.
  2) Rebased on top of cgroup struct_ops attachment infrastructure.
     (commit 369d9dcd8fb8, Martin KaFai Lau, Amery Hung [5]) Dropped custom
     cgroup struct_ops link patches, adopted CGROUP_OOM_OPS.
  3) Dropped mem_cgroup_get_from_ino() and read_cgroup_file() selftest
     helper patches (both merged upstream via Shakeel Butt and Jiayuan
     Chen), and split the standalone libbpf -ENOMEM bugfix out to target
     the bpf tree separately.
  4) Dropped bpf_task_is_oom_victim() kfunc in favor of reading
     task->signal->oom_mm directly (Matt Bobrowski, Alexei
     Starovoitov, Michal Hocko).
  5) Dropped oc->bpf_memory_freed dual-reporting check so handlers can
     return > 0 to back off while a previously selected task exits
     (Michal Hocko); treat only positive return values as handled so
     negative errnos delegate cleanly.
  6) Bypassed bpf_handle_oom() on SysRq-triggered OOMs (is_sysrq_oom(oc))
     so SysRq-f remains an unconditional failsafe (Michal Hocko).
  7) Hardened bpf_oom_ops: added .validate requiring
     handle_out_of_memory, validated ops->name with bpf_obj_name_cpy(),
     switched bpf_oom_func_proto() from tracing_prog_func_proto() to
     curated bpf_base_func_proto(), walked offline cgroups up to the
     nearest online ancestor, added lockdep_assert_held(&oom_lock), and
     encapsulated sleepable RCU Tasks Trace helpers in
     include/linux/bpf-cgroup.h.
  8) Hardened bpf_oom_kill_process(): switched to find_lock_task_mm()
     with MMF_OOM_SKIP and OOM_SCORE_ADJ_MIN checks under task_lock(),
     enforced oc->memcg hierarchy containment via
     mem_cgroup_task_in_hierarchy(), and fixed
     bpf_oom_kfunc_filter() to check set membership with default-deny
     (Martin KaFai Lau).
  9) Hardened bpf_out_of_memory(): registered directly on
     BPF_PROG_TYPE_SYSCALL and BPF_PROG_TYPE_TRACING (restricted to
     BPF_TRACE_RAW_TP on btf_trace_psi_avgs_work_tp under
     CONFIG_PSI && CONFIG_BPF_EVENTS), moved BPF_OOM_FLAGS_ALL outside
     enum bpf_oom_flags, added oc->bpf_declared to prevent panic() and
     sysctl_oom_kill_allocating_task, clamped oc->totalpages in
     constrained_alloc(), normalized root_mem_cgroup to NULL, rejected
     dying memcgs, and accounted MEMCG_OOM.
  10) Switched psi_avgs_work from TRACE_EVENT() to bare DECLARE_TRACE()
      (psi_avgs_work_tp) to avoid exporting a pointer-only tracefs ABI,
      added include/trace/events/psi.h to MAINTAINERS, and guarded
      psi_group::cgroup_id with CONFIG_CGROUPS.
  11) Generalized selftests for parallel/multi-CPU execution (serial_test_*=
,
      pipe-synchronized pre-allocation without cgroup freezing, SIGKILL
      and runtime PSI checks).
  12) Added systemd-oomd style BPF OOM policy selftest (Alexei
      Starovoitov, Roman Gushchin).
  13) Added bpf_oom_proactive_kill() for proactive OOM prevention without
      select_bad_process() fallback or dump_header() noise, with selftest
      and negative/verifier kfunc tests.
  14) Added bpf_mem_cgroup_raise_max() kfunc in mm/bpf_memcontrol.c for
      non-destructive memcg limit expansion during OOM (Michal Hocko),
      with cgroup v2 and v1 support and selftest.
  15) Added Documentation/bpf/bpf_oom.rst (Michal Hocko, Matt Bobrowski,
      Hao Ge).
  v3: https://lore.kernel.org/all/20260127024421.494929-1-roman.gushchin@li=
nux.dev/
v3:
  1) Replaced bpf_psi struct ops with a tracepoint in psi_avgs_work() (Teju=
n H.)
  2) Updated bpf_oom struct ops:
     - removed bpf_oom_ctx, passing bpf_struct_ops_link instead (by Alexei =
S.)
     - removed handle_cgroup_offline callback.
  3) Updated kfuncs:
     - bpf_out_of_memory() dropped constraint_text argument (by Michal H.)
     - bpf_oom_kill_process() added check for OOM_SCORE_ADJ_MIN.
  4) Libbpf: updated bpf_map__attach_struct_ops_opts to use target_fd.
(by Alexei S.)
  v2: https://lore.kernel.org/all/20251027231727.472628-1-roman.gushchin@li=
nux.dev/
v2:
  1) A single bpf_oom can be attached system-wide and a single bpf_oom
per memcg.
     (by Alexei Starovoitov)
  2) Initial support for attaching struct ops to cgroups (Martin KaFai Lau,
     Andrii Nakryiko and others)
  3) bpf memcontrol kfuncs enhancements and tests (co-developed by JP Kobry=
n)
  4) Many small-ish fixes and cleanups (suggested by Andrew Morton,
Suren Baghdasaryan,
     Andrii Nakryiko and Kumar Kartikeya Dwivedi)
  5) bpf_out_of_memory() is taking u64 flags instead of bool wait_on_oom_lo=
ck
     (suggested by Kumar Kartikeya Dwivedi)
  6) bpf_get_mem_cgroup() got KF_RCU flag (suggested by Kumar Kartikeya Dwi=
vedi)
  7) cgroup online and offline callbacks for bpf_psi, cgroup offline for bp=
f_oom
  v1: https://lore.kernel.org/all/20250818170136.209169-1-roman.gushchin@li=
nux.dev/
v1:
  1) Both OOM and PSI parts are now implemented using bpf struct ops,
     providing a path for future extensions (suggested by Kumar
Kartikeya Dwivedi,
     Song Liu and Matt Bobrowski)
  2) It's possible to create PSI triggers from BPF, no need for an addition=
al
     userspace agent. (suggested by Suren Baghdasaryan)
     Also there is now a callback for the cgroup release event.
  3) Added an ability to block on oom_lock instead of bailing out
(suggested by Michal Hocko)
  4) Added bpf_task_is_oom_victim (suggested by Michal Hocko)
  5) PSI callbacks are scheduled using a separate workqueue (suggested
by Suren Baghdasaryan)
RFC:
  https://lwn.net/ml/all/20250428033617.3797686-1-roman.gushchin@linux.dev/
Ben Gardon (6):
      mm, bpf: introduce bpf_oom_proactive_kill() for proactive OOM prevent=
ion
      selftests/bpf: Add bpf_oom_proactive_kill() proactive OOM test
      selftests/bpf: Add negative and verifier tests for BPF OOM kfuncs
      mm, bpf: introduce bpf_mem_cgroup_raise_max() kfunc
      selftests/bpf: Add bpf_mem_cgroup_raise_max() OOM test
      Documentation/bpf: Document BPF OOM handling and kfuncs
JP Kobryn (1):
      selftests/bpf: Enable CONFIG_PSI
Roman Gushchin (10):
      bpf: mark struct oom_control's memcg field as TRUSTED_OR_NULL
      mm, bpf: introduce BPF OOM struct ops
      mm, bpf: introduce bpf_oom_kill_process() BPF kfunc
      mm, bpf: introduce bpf_out_of_memory() BPF kfunc
      selftests/bpf: Add BPF OOM struct ops test
      sched/psi: add a tracepoint to psi_avgs_work()
      sched/psi: add cgroup_id field to psi_group structure
      mm, bpf: allow calling bpf_out_of_memory() from a PSI tracepoint
      selftests/bpf: Add PSI tracepoint OOM test
      selftests/bpf: Add systemd-oomd style OOM policy test

Documentation/bpf/bpf_oom.rst                      | 138 ++++++++
>  Documentation/bpf/index.rst                        |   1 +
>  MAINTAINERS                                        |   4 +
>  include/linux/bpf-cgroup-defs.h                    |   1 +
>  include/linux/bpf-cgroup.h                         |  16 +-
>  include/linux/bpf.h                                |   1 +
>  include/linux/bpf_oom.h                            |  44 +++
>  include/linux/memcontrol.h                         |  27 ++
>  include/linux/oom.h                                |  39 +++
>  include/linux/psi_types.h                          |   6 +
>  include/trace/events/psi.h                         |  19 ++
>  kernel/bpf/cgroup.c                                |   1 +
>  kernel/bpf/verifier.c                              |   5 +
>  kernel/sched/psi.c                                 |   7 +
>  mm/Makefile                                        |   3 +
>  mm/bpf_memcontrol.c                                |  24 ++
>  mm/bpf_oom.c                                       | 187 +++++++++++
>  mm/memcontrol-v1.c                                 |  16 +
>  mm/memcontrol-v1.h                                 |   6 +
>  mm/memcontrol.c                                    |  38 +++
>  mm/oom_kill.c                                      | 313 +++++++++++++++=
+++-
>  tools/testing/selftests/bpf/config                 |   1 +
>  .../selftests/bpf/prog_tests/memory_holder.h       | 158 ++++++++++
>  tools/testing/selftests/bpf/prog_tests/test_oom.c  | 218 +++++++++++++
>  .../selftests/bpf/prog_tests/test_oom_kfunc_neg.c  |  79 +++++
>  .../bpf/prog_tests/test_oom_proactive_kill.c       | 119 +++++++
>  .../selftests/bpf/prog_tests/test_oom_raise_max.c  | 135 ++++++++
>  tools/testing/selftests/bpf/prog_tests/test_oomd.c | 274 +++++++++++++++=
+
>  tools/testing/selftests/bpf/prog_tests/test_psi.c  | 107 +++++++
>  tools/testing/selftests/bpf/progs/test_oom.c       | 132 ++++++++
>  .../selftests/bpf/progs/test_oom_fail_ops_oom.c    |  21 ++
>  .../bpf/progs/test_oom_fail_ops_proactive.c        |  23 ++
>  .../selftests/bpf/progs/test_oom_fail_syscall.c    |  15 +
>  .../selftests/bpf/progs/test_oom_proactive_kill.c  |  46 +++
>  .../selftests/bpf/progs/test_oom_proactive_kill.h  |  12 +
>  .../selftests/bpf/progs/test_oom_raise_max.c       |  55 ++++
>  .../selftests/bpf/progs/test_oom_raise_max.h       |  10 +
>  tools/testing/selftests/bpf/progs/test_oomd.c      | 346 +++++++++++++++=
++++++
>  tools/testing/selftests/bpf/progs/test_oomd.h      |  33 ++
>  tools/testing/selftests/bpf/progs/test_psi.c       |  88 ++++++
>  40 files changed, 2760 insertions(+), 8 deletions(-)
>
> --
> 2.56.1.911.g883d8bcb20-goog
>

