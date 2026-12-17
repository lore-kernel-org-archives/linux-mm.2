Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E677606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8Msd929
Received: by kanga.kvack.org (Postfix)
	id 23A036B0717; Thu, 17 Dec 2026 18:56:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E9336B0719; Thu, 17 Dec 2026 18:56:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B4426B071A; Thu, 17 Dec 2026 18:56:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D122D6B0717
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:56:37 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B33671603F9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:56:36 +0000 (UTC)
X-FDA: 85555137192.07.448B755
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 169CA180006
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:56:34 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=O8Msd929;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797551795;
	b=dFtsazXGHaAzK6vaNP4jeLOe9D6PeTcyg0G2mz4FwjUrAs4aPcNjWOt/1zQPROZcBrnGlY
	vHRIYS4+9rKltGjQiNJlKlr5Gn4q4UrRfOYwK+6vkzqaOg3akY2woT1Rb3I+fmjn8EerZZ
	cXzV6XlPvj2LkmGQSLBTc8Xnd3rRscE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797551795;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KuzfOi+AuDkHlTOwYaKCs4TrUFTbyd056WTFCQTPvAY=;
	b=rB68OkVKrUW9f0vVIxKn3N2kxIO+Rb/x9kDfU3tnS8UzsYmNGVUHsPqhLb7CK2NR82rcve
	rj6LOhS6JeXkeAnUWk+2273dVRDtvlKA0w8f8rP7u9VfeFDxHqDq8UupLORm76I1CWqvIZ
	EVSm+UGpjBu8FLXFOP7RvxHYgNp/qeI=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=O8Msd929;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9A883600F2;
	Thu, 17 Dec 2026 23:56:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5C7A1F000D9;
	Thu, 17 Dec 2026 23:56:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551794;
	bh=KuzfOi+AuDkHlTOwYaKCs4TrUFTbyd056WTFCQTPvAY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O8Msd929EnjGEW/FfeG5l6l+1HcicclKrwMFY/PiZ7m7ERJdTld0mRiDQqLys2Ez7
	 mk9uFb60mRLnsID4s9G+hTq43RyH6ffILbihbIj+1MtRmxiSfxzLyRgD2ylZhjmjFT
	 blHnQUVxF7n6yvSqZ091UJvRn3xGjVo2gzu0GI0gZvnKezpS742kijOKJCF1Plq4sJ
	 0AhSQN2umFjAx6glhbavUkpOpH3cvHq3qV9ap3jTpp3PFXa9QtX/HhMZWoqvDIAAOS
	 f0vrXkK9Q99bAvF59qZJl/zRFUSFxN4CRJF+wYDt086mOqtjb0KDj8nB0h5egYVvDS
	 8RijMg3N6xcRg==
Message-ID: <sashiko-outbox-276433@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 22/36] bpf, preload, oomd: account for clean
 file cache in threshold policy
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ben Gardon" <bgardon@google.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Tejun Heo" <tj@kernel.org>, "Lian
 Wang" <lianux.mm@gmail.com>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "David
 Rientjes" <rientjes@google.com>, "Suren Baghdasaryan" <surenb@google.com>, "Josh
 Don" <joshdon@google.com>, "Sweet Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi
 Zhou" <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>, "Chris
 Down" <chris@chrisdown.name>, "Peter Zijlstra" <peterz@infradead.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>, "Mathieu
 Desnoyers" <mathieu.desnoyers@efficios.com>, "Ingo Molnar" <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, linux-mm@kvack.org, mkoutny@suse.com
In-Reply-To: <669265cec6ef1c346e2ba018d7bbdc2d1becd594.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <669265cec6ef1c346e2ba018d7bbdc2d1becd594.1797549893.git.bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 23:56:31 +0000
X-Stat-Signature: c9ejapytnin4c5bf3ac3ferp3obwek5u
X-Rspam-User:
X-Rspamd-Queue-Id: 169CA180006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797551794-434421
X-HE-Meta: U2FsdGVkX18Fyp9RfKD2M+qK9lhLoRBMyL+YP20T+GEfGEBjpGLrjUAnNDUEkV3iBJ/X86DmhE1rByTvtgrwo7UjFlYIc5H+Oao8U7CmQyaTz8blnU1lazjGrHOVAe5BJfYGXI93U70h+biy3UN7fsJ7HowJ326Me0OUHaS2fjW16wWPK0x4J6hchHV5tYcOwwt01JiImXtqmV10XSivu82oa77invxk0QWX/IJyYNUE9gRGoGbtk3Z4pFlaKXATW5LJphw1TymNWxpXZ09wPIxX6O2pQS9d4sAs6WNB6BHuMN92xuXzt560YkGU6zYlo+7RgqcN0QnwT0QPny9N9WAMVvvsKITOd4bGgGWuj4heUm81Wwr7MibfFXlFGr8qwqbs2XCg70bcFIPTxnTcemkl2gyUjgp8coQhqd13CyDm168O2IhYGyHa8TaZ331qbmC7TvDJF9dcW6+tiLB27W3dVoAYZbua1o9WzyWhPtztuiqiISuk5tLIOOWaP7vwMcQkV41Njz1N6A6SeHaS4A0AOer+NfQYrfEqgkzk1S0Y4jk5YpxFeCOUJuJuDsHD+OHVt2mcg/N6YwBA/c2x4+Te5+Xe/H3iO+iZ+b95YBkS41pmUKEq4Itx9fmwbEJlMfUxMNoY/pBn13/ykkMnFZ5fYDiYT/rNQSLSMTI3iiMQbVGvkSeqAwEBotTYv5itfmX+AOi9lduTpxCKQu2bBWeuHXBjLhmeXgUWs/wyjUjzugP5WOctImGCqrImwxHoWH3uGPSivdGLRKpnsk6u1hFHQ+YiiEqwOB2MOyCUhTDXWTklwuS6iwwaaiceTUMGN54N2MYUERYloQ6VgVE7C40ZcCiZcq43lcT3hKLLpLtetotbZKbM+wE2Xif59qrG9cSnqM4fkV81zQAgsKszMnvWDeaVu1YzXZ5BqGt69jLz/7Fm4duymLrhjuktgbImL3qJa7CO3HhjCpchPOs
 NNbmBsgb
 dVxH41FGxTMy9byq7PCaDXVKFkBDMj/ufgqIl0FGFrNuulAD9YaOI8jyiWosQC6+QKpU+25wFta7uHlTSMsbQwCzTvN2xbHR67F23q+AmBIAZ9pKX89XsL0vlzPF8kYODAZsuMuo9PSXAZGhOT5XQIHhdez858RDjvL+KyvAZ1SaQEp/oP9hxmPmvKRTND5zr6/aGk0C2a6LAiUNHkr3cMiX71+baBr3iyfeZ2T8tVhQr0k44CShMGBVk1Dtv0uPeH9YoiO8Fg/4kKvlfb1Qbq2G06QepUTo0SGsKrSalPhqTES5wYt2WcmDD0Uhta94pmQ/x1NzkWdt5TrxsXQr8U2GCp+QiiQJUYX8SScycYi4M6prvLEBFkZuru8l01+6WaqOHqbqptK6dc0NVp7xaccmNjoWfH9BxBF+z8ZXQXV4WmR5qC6miLUjKU8W3oK9XN4kZImtY1mUTCno8J1fSjjYtKL09fYPPH2orF/uE6WTOljETMpIEb6pzth4aDflqxbOT5qbGlHKrbahC2+yMpUV3vJ8HaYNZe8ny4eOlNu7QNJuUO5tO+ArertdGk248DcLK0O1U8ZX16DG+zuGvIF657Eh1edQ7DLBjx+53uh7Z0vqy2eI3Nv6DTSUXH1oQW6t0fhlvvIENnAub9uJ6DddHLBfQ9Gqx6AsShZsgXgWmN6+zy2eaVBz/sgOHeTokyVCLoEdeZy9GBfn9U3vp6l0g5kNHS6mIEw0PwQKi7N/tPjgN9q+vYdWxn+AjJ0pnd0AE5pIxPjESs+06pgcb+wO8lILj1HozYD1PMwq34iTC2jLIGdkpejMxsoenTt7Gxkp1p8LbCztwH+2B1cqhR3exPg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] bpf, oomd: typed const char ksyms break
  vm_node_stat/vm_zone_stat resolution
- [Medium] bpf, oomd: reclaim_wq_cb() flushes entire root_mem_cgroup
  rstat tree
- [Low] bpf, oomd: memcg_stat_bytes() omits 32-bit truncation when
  long_sz =3D=3D 4
--

commit 5d5fb5ec4b88fbb4aa694ffc0d3dc6ebffd1bcf6
Author: Ben Gardon <bgardon@google.com>

bpf, preload, oomd: account for clean file cache in threshold policy

This commit credits clean evictable file page cache when computing available
memory in oomd_threshold.bpf.c for both global and scoped memcg modes, and
flushes memcg rstat in reclaim_wq_cb() before re-checking headroom.

> diff --git a/kernel/bpf/preload/oomd/oomd_threshold.bpf.c b/kernel/bpf/pr=
eload/oomd/oomd_threshold.bpf.c
> index ca9ceddaffe87..8e2c3289a6cd9 100644
> --- a/kernel/bpf/preload/oomd/oomd_threshold.bpf.c
> +++ b/kernel/bpf/preload/oomd/oomd_threshold.bpf.c

[ ... ]

> @@ -21,7 +22,18 @@ enum zone_stat_item {
>  	NR_FREE_PAGES,
>  };
> =20
> +enum node_stat_item {
> +	NR_INACTIVE_FILE,
> +	NR_ACTIVE_FILE,
> +	NR_FILE_DIRTY,
> +	NR_WRITEBACK,
> +};
> +
>  extern const char vm_zone_stat __ksym __weak;
> +extern const char vm_node_stat __ksym __weak;

[Severity: High]
Will declaring vm_zone_stat and vm_node_stat as const char prevent libbpf
and light skeletons from resolving them via kallsyms?

libbpf only treats extern const void __ksym as a typeless kallsyms lookup;
const char gives a non-zero BTF type_id, causing both libbpf and gen_loader
to look up BTF_KIND_VAR instead.  Both arrays are ordinary globals absent
from default vmlinux BTF, so weak resolution zeroes their addresses.

As a result, bpf_ksym_exists() is always false on standard kernels, causing
global-mode base_free_bytes() to fail with -ENOENT and
host_clean_file_bytes() to return 0.  On kernels with global-var BTF,
libbpf rejects char against atomic_long_t[] and fails loading with -EINVAL.

Declaring both as extern const void __ksym __weak and changing
read_vm_stat_pages() to take const void *arr would restore kallsyms
resolution.

[ ... ]

> +static __always_inline __u64 memcg_stat_bytes(struct mem_cgroup *memcg,
> +					      __u32 index, __u32 long_sz)
> +{
> +	__u64 err_sentinel =3D long_sz =3D=3D 4 ? (__u64)UINT32_MAX : ~0ULL;
> +	__u64 bytes =3D bpf_mem_cgroup_page_state(memcg, (int)index);
> +
> +	return bytes =3D=3D err_sentinel ? 0 : bytes;
> +}

[Severity: Low]
Should memcg_stat_bytes() truncate the bpf_mem_cgroup_page_state() return
value to 32 bits when long_sz =3D=3D 4?

On 32-bit x86 BPF JIT kernels (CONFIG_X86_32), emit_kfunc_call() writes a
4-byte unsigned long return to the low 32 bits of BPF_REG_0 without zeroing
the upper 32 bits, and the verifier does not zero-extend kfunc calls.

If BPF_REG_0 holds stale non-zero upper bits, comparing all 64 bits breaks
the err_sentinel check and inflates file_lru or dirty_wb by at least 4 GiB.
Masking to (__u32) when long_sz =3D=3D 4 (and similarly for
bpf_mem_cgroup_usage(m)) avoids reading the uninitialized upper half.

[ ... ]

> @@ -216,6 +332,14 @@ static int reclaim_wq_cb(void *map, int *key, void *=
value)
>  	base =3D resolve_base_memcg(base_id);
>  	if (base_id && !base)
>  		goto rearm;
> +	if (base) {
> +		struct mem_cgroup *root =3D bpf_get_root_mem_cgroup();
> +
> +		if (root) {
> +			bpf_mem_cgroup_flush_stats(root);
> +			bpf_put_mem_cgroup(root);
> +		}
> +	}
>  	if (base_free_bytes(base, &free_bytes) || free_bytes >=3D target) {

[Severity: Medium]
Does calling bpf_mem_cgroup_flush_stats(root) in reclaim_wq_cb() flush the
entire host's cgroup hierarchy unnecessarily?

Passing root_mem_cgroup evaluates memcg_vmstats_needs_flush() against
host-wide updates and runs css_rstat_flush() across all possible CPUs under
the global IRQ-disabling rstat spinlock for every updated memcg on the
host, at up to 1 Hz while base stays below target.

base_free_bytes() only reads memcg stats on ancestors with finite
memory.max (and none at all when uncapped).  Flushing only the topmost
capped ancestor of base, or skipping the flush when no ancestor is capped,
would refresh the needed stats without contending on the global rstat lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D22

