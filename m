Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6787D606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=coxPQJCq
Received: by kanga.kvack.org (Postfix)
	id 419B76B05BB; Wed,  2 Dec 2026 16:45:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3F0FD6B05BC; Wed,  2 Dec 2026 16:45:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 32DD86B05BF; Wed,  2 Dec 2026 16:45:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0897B6B05BB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:45:25 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 88C371A04CD
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:45:25 +0000 (UTC)
X-FDA: 85500374610.23.B158C4B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id C68DE100011
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:45:23 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=coxPQJCq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796247924;
	b=5Xs7BeQzxlHJ3/lCSLR6P0zblUTc2CHol0+CpFZC2B3o7Q+Rw7aYufCJCfUNlISy+27GB2
	cpv+keVoKsVT1ULLowmenVuPZ7dA/GSjVSJfFGLIi4ZvNwvfnRZ17q/WUvRqmQ0M06BaCZ
	YK40gP7yzMmST9MMWr0ofS4sG/LAEyM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796247924;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sRDOSU13AtAvTMzo8Tprs9/kw0QdCm7/AYp9atSZTGE=;
	b=NJz3UDBCjcDjZNNA6XD321Zf4XOkbxOyEYcZj+CuAD+RALGkVgoqLOuqlHrtbI/H19Vk5m
	Vs9OTX89N89l8uVnMYeGdYMAVYEwWSOCP6n51eKEPVhUO3JtPblqppG5CD+2gdUuzICjKX
	uiDPaQJmlFmNdDj3RFfuDtqTrHm56pM=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=coxPQJCq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EE880438B3;
	Wed,  2 Dec 2026 21:45:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 840D11F000C1;
	Wed,  2 Dec 2026 21:45:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796247922;
	bh=sRDOSU13AtAvTMzo8Tprs9/kw0QdCm7/AYp9atSZTGE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=coxPQJCqRAB6dsWr12aXUv6UQMajqMoeyn65P3QAq5wamehyhgXICE60HKjzyuuKv
	 mW764vXfSsSWhsuWRWhgSN3fNOfowMehrJv1he4s3bHxueT5KYoXKG+H+4tuBLkOSt
	 aC15cTT9m3tEajTUkTsmPP545qmhBa5kulycQ0rLYYpT0yfrpSDQ3HFuFY69Z/XaPA
	 s5HftrLARJJcnfLrej80cQg3P09W2Cocf8Nm/7QOvgbE7eo53/pfW7W/xPQvhLK0bg
	 zpK+XfLzBNL74J99d4wtW/7Z4YtOhxvbbxF7NJG/Ay2nzreO6mJ3Rn4Fgq+PMe05XN
	 Nkph6+riQYDQw==
Message-ID: <sashiko-outbox-246659@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v4 15/17] mm, bpf: introduce
 bpf_mem_cgroup_raise_max() kfunc
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ben Gardon" <bgardon@google.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Tejun Heo" <tj@kernel.org>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou" <zhouchuyi@bytedance.com>, "Yafang
 Shao" <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, linux-mm@kvack.org, "Muchun
 Song" <muchun.song@linux.dev>, mkoutny@suse.com
In-Reply-To: <20261202210415.517651-16-bgardon@google.com>
References: <20261202210415.517651-1-bgardon@google.com>
 <20261202210415.517651-16-bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 21:45:21 +0000
X-Stat-Signature: ffq4gum7jw173p3knxixxxxdfnjaih8x
X-Rspamd-Queue-Id: C68DE100011
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796247923-273433
X-HE-Meta: U2FsdGVkX1/jESQiTy3+gvub9xsUda7POhogRnOyQ4mUb1YD0mpk+DoBT3+seGz4nICHsEPrSrxCtglP9wQ3Ohxheq9BZDrh3zSB82jxHwufvg3T/JewggUEttsZCmN7IXDqGDQnsJ/KwpKXBX+ANka3jSUNsEk158r+6su5/SA/gNpeDNGOmJrPVd9eIZ/t7vD19zWnDqXlPlw9sX6cqjAeXnrhJemfFCBDwWDsZ7yAeS2Jg34BvIVywNWZgBE5iw8O1KmXTkbPKOoW7CjhpN+oynUrmeD6z3LeKqkF8VfJY16ayjvoruo39cyPa8GYWDoiQIgs2HZsOtmhOUsjaqgtrg/3mvaucIOy3M9xF+e7lOM9A/txeVobAklTCOXdrMz1jrZXnqwzTuTd8D8atPUlFEYhVzUKa5Nn1JJHxY9hKMIz2KQL7UbZQt8utYEu1vYcatxEctJarsS0zwsQExPfTMswwHdL7ZIS1xQA0KSLj2abPtupG/W7CrRd1elq9gd/w945R1Qyh1v69WcUStedrRv6q8zbzoJRu8Va9yqyWuLf+/99n4FejV03PdGqGqXwNmU47kJAmE0hA+3q3paaRXom/hg3jL3X4Wgp37epZNAfhJPwCCkmPui5516+OIxFeJ/z2lYk0JUMbq2MX3oZrd67368PaFN0z7h1HuBXqt9h68UlX12fvJ4TU7uC8gNDVAuzDRb+tsEssVHfuMVwnIbmQYg2c+FnjozSf24SXI+1AzDKpkgRCuJrRkVgtKjuyFlt5vngv2KiswAlOunK1S049FEZuHlRH2au8UeJXH2EKwqU7SrNvDfU6eLuEVbwdMTlhmqmPU21rAuSkjMKCU4qoDifrt2+xoVm2ZiiznteoMJyQYocLHzt1Vof2/Cg1PkBbIPnwDA8WvIpgB444OrmVyUrUO91l74aAo2X/J9xGman77FBiTUhskB6G4xCM5eHZ0PGSMcqaI0
 u6EvtJ9o
 XSBfm2pBcUpq35QFmTGCXOjhFMJ+02HqHliD1dy8C2GDd+lCqgEHW3sgdWqrETxpgTyEeqWDepuXt+THkA7AGWSEJuxgjdb4DSMYevQoqtFWXacXNtOc9jGLFyBM6LWuSWPOmU55mbj/ZQtlVeFAcqQFUAOpDT91PTA9m2Czf4D5esJwUQUKKVazFRwHERCKhpSkavLVqXEsfycgYIVW9kdqQkSY3mOiB65YgAbLSnSAMtGH18Q7fGZZdxBfUc0uUzBCCOmLn6vmnavWAiEnC8RrjnRDuPMD0dsg+i1HxY5UtkejdPJdaUxRLXY9+YDxhtTiPLFKNzduA4y51dL7/vgarR3DDEYFG6eKUAtqb3m5peLVrxP7WU8M+RqSHINM6L9pzvNHjj/iRbqXIzyjsP8BylrD91j2ChH4hNL1YuQ0/C3BkIVZnas90jS0w6zVSQJt86J4p5kqb0xK+Qf6s8cOjYscu3iDrZT6OwyXxX5wimawaGwTeF/9evFnBIU4g0r/eCsF05ED0lzxMvzkkLVTGety3MMhh7yIw89TPiW7u1mSX+rimvDv9rTUynB9cXgoPxvXUdkT4sEjAer7CXINAGq4ZJhbxKOzrXLNM99k/2UFfuyTevRemIThHOUy/oyo6RMBlhXUFRpL2ASzkyEtA8dayO1h/6ih3ja/t7k4XS8fk0SCAsP9y0q2gZnmXw1ODrNWPi9t5P6Yb2q3uASh12sb4pGbkbycI5ELkpLbahy1DFXshghla5H0ZymTL4Z/oTTuEAgrOv7Z1o6FD/Ls9hjFcyI3EdiQjRa06ieg0YVYivW0e3lUHPRUe8WSnmwB+4OtQ14jRIX0LHaWmDlHBVuJoQZ3P2X52pV64CBZKDLftO+xiqMOakHVKvEb4GDaFdHas18Q9jU2/hPCcaIdm19xd9RKv7Ju2M0qm2r/Gt55y2Zzwd6t/UQ==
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
- [Medium] mm: memcontrol-v1: lock ordering inversion in
  memcg1_raise_max() under oom_lock
--

commit d797e91b36bda7b1b912733cac44ec80ba2bf974
Author: Ben Gardon <bgardon@google.com>

mm, bpf: introduce bpf_mem_cgroup_raise_max() kfunc

This commit introduces the bpf_mem_cgroup_raise_max() kfunc and
mem_cgroup_raise_max() helper to allow BPF OOM handlers and proactive
programs to increase a non-root memory cgroup's hard limit.

> diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
> index b7f2868885071..d50fe775f1f3e 100644
> --- a/mm/memcontrol-v1.c
> +++ b/mm/memcontrol-v1.c
> @@ -1418,6 +1418,22 @@ void vmpressure_unregister_event(struct mem_cgroup=
 *memcg,
> =20
>  static DEFINE_MUTEX(memcg_max_mutex);
> =20
> +int memcg1_raise_max(struct mem_cgroup *memcg, unsigned long max_pages)
> +{
> +	int ret =3D 0;
> +
> +	mutex_lock(&memcg_max_mutex);
> +	if (max_pages <=3D memcg->memory.max || max_pages > memcg->memsw.max)
> +		ret =3D -EINVAL;
> +	else
> +		WRITE_ONCE(memcg->memory.max, max_pages);
> +	mutex_unlock(&memcg_max_mutex);
> +
> +	if (!ret)
> +		memcg1_oom_recover(memcg);
> +	return ret;
> +}

[Severity: Medium]
Can locking memcg_max_mutex here cause a lock ordering inversion when
bpf_mem_cgroup_raise_max() is called from a bpf_oom_ops
handle_out_of_memory() callback under oom_lock?

memcg_update_tcp_max() holds memcg_max_mutex across static_branch_inc(),
which acquires cpu_hotplug_lock via cpus_read_lock():

mm/memcontrol-v1.c:memcg_update_tcp_max() {
	mutex_lock(&memcg_max_mutex);
	...
	if (!memcg->tcpmem_active) {
		static_branch_inc(&memcg_sockets_enabled_key);
		memcg->tcpmem_active =3D true;
	}
out:
	mutex_unlock(&memcg_max_mutex);
}

Elsewhere, cpu_hotplug_lock nests outside cgroup_threadgroup_rwsem and
oom_lock:

CPU0                              CPU1
----                              ----
lock(cpu_hotplug_lock)
lock(cgroup_threadgroup_rwsem)
                                  lock(memcg_max_mutex)
                                  lock(cpu_hotplug_lock)
lock(oom_lock)
lock(memcg_max_mutex)

 *** DEADLOCK ***

CPU0: copy_process() -> cgroup_can_fork() -> futex_hash_allocate_default()
      -> try_charge_memcg() -> mem_cgroup_out_of_memory()
      -> bpf_handle_oom() -> bpf_mem_cgroup_raise_max()
      -> memcg1_raise_max()
      (with cpu_hotplug_lock -> cgroup_threadgroup_rwsem established by
      cgroup_attach_lock())
CPU1: memcg_update_tcp_max() -> static_branch_inc()
      -> static_key_slow_inc() -> cpus_read_lock()

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202210415.5176=
51-1-bgardon@google.com?part=3D15

