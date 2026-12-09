Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3EEB606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9aNV5A+
Received: by kanga.kvack.org (Postfix)
	id DB5D76B05BE; Wed,  9 Dec 2026 14:00:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D667D6B05BF; Wed,  9 Dec 2026 14:00:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C7D0F6B05C0; Wed,  9 Dec 2026 14:00:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 9691D6B05BE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:00:30 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2CD211204D0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:00:30 +0000 (UTC)
X-FDA: 85525360620.27.CC62F33
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 5F93D80002
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:00:28 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B9aNV5A+;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796842828;
	b=SKW2hqF4mul++is4DNZQOVZQLGATBZWXy+5+ztt9vdI+prMU5rzAX+Q+3DpiUyoPTVPD7O
	eJ7IDzgGFjbjv4xW2/vSnmox8gpH0m5LlU3CozcXIUJftO2klbd7Fa6yvs9XXjOdrvrFWm
	vpS8E2MIDBAQKKpK0nJHOKEDiaSf4A0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796842828;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eax+PTfCurjY/Vx4+o3SLc4Jma5c1sb9hXCueJCyHhk=;
	b=YHUoqiPJ/rw+mdn9GCB77ITxkQTJM/jyVCA64oYoEYp3x8f8CuMH3svvCkJOMV+XLjVSo4
	kzu40eWTYPFnQAUlKaMnguF2+ORLctWQZftOggN/ZlHfo24B0CiyD6K9n60lHuLeYYqQzC
	l7DCnfBiThfqEHlPvVKrxSXx/IK2/1U=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B9aNV5A+;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8924643803;
	Wed,  9 Dec 2026 19:00:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37ACB1F00A18;
	Wed,  9 Dec 2026 19:00:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842827;
	bh=eax+PTfCurjY/Vx4+o3SLc4Jma5c1sb9hXCueJCyHhk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B9aNV5A+4kCkLwGpKBgBIMD1vaw9AkZPr7ZyNjcqXiqfAxmHrtUG6tMqB+kPlJrnW
	 V8yR6GDqqY+KXx2ZAG+0A1/XEUbK7QACgZ7HJN6U2K55SanicJf1xMBy1uu4GzKFkm
	 UP26btmN07Jh5q8NaUk3bQcXmSyZ4G5w6mJIlPBGQZOC6HV9KyomRtSIsoyY22gk80
	 xf2T/MH32cBxr+QNNdWHbMdDpRm/rRvZmu6+YzebShBYw5K4XWWKwUioyUXgruKmYZ
	 bZUbUAVO9yT1BXhz23AvykzLvNWapsm7NpfmmxC0UEhCLH8yREm20GJM73aVSN7+nD
	 JI2QAiMaZ32tg==
Message-ID: <sashiko-outbox-259411@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v5 11/13] bpf, preload: add bpf_preload_oomd
 loader and bpffs pinning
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
 Shao" <laoar.shao@gmail.com>, "Lian Wang" <lianux.mm@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, linux-mm@kvack.org, mkoutny@suse.com
In-Reply-To: <20261209183232.2129429-12-bgardon@google.com>
References: <20261209183232.2129429-1-bgardon@google.com>
 <20261209183232.2129429-12-bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:00:25 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 5F93D80002
X-Stat-Signature: 7tp5pjr3bnh4maxocej8omui9tt7arwz
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796842828-576902
X-HE-Meta: U2FsdGVkX19909abYev2t6DuMmqlTKm4dIy9Cb2uNTqsFUMFD9MgloXqHzRIl33k6wxZNYx2HH7ntBrVE4DFuvYQuYbJKV1JHRUBE0qYn3N1sX8ozJwd5RxkJr11Whs0ATbJHoZHlErq64vUQIIMm7/m7ZsTnfJh57g2Gce8+FgeyR26iN+e2YT2EjugUOss5/7KFevlOoXODPPpgwySuuFzA6ujCQY241lfo3dr56smBJ4R3u8+CxXJ2XRq9axEuZ9Qwul86UVOKWT/hVcLX+PhVpBUBcYWB73otl+czt5/YJxsu/YKZXuecf7VxTdLRjQRpKaasIbsoxn52e+Rq9zQZWcX5knlBsaA2p0B/NohI+LCl5U6XlCY+oqqoZpsw6/9W+58UG6P+oG0lzjSs7YxJekQZ+BTKKpzSkdXWf/bR5Ug+guIuy00lEAHjxPLQLRB932zr9YRuzuCoZJ9Uf8cPkPBwMil2xALqgiE9ZbrrxvrjjQxVFTq/VlA06nwQbbp8Yx+d8DtYLVhhvnZsHqOSqlc52gNM39eXGDJBq1BXvq8HMoMgt0JcMycRpwpD7i7Pskfz1exZReRIMo8mYcYu17jakoXZcd66fO6/OAFKiG1pYQgihmVxPcqmlPa3dRITz2qB+hoRaNC08E55I7i4XlYbNMv1uQAhiQ3lGOSvBqVwAz87y6ic+BNiF6p9KjgHp+SWQXC4yTJKschDpCkSAE7fyuqItGqdigJP1vuMqfg6tywX+FamQALefsyrmEOisBN6ua/q2RR9kPWeP7WQUtFatVfhs8VSzSiNUqAb7D5myhvvpkySgpU3ay4lazZ7olJz7IlxO7OSROhxFNcPiRH0jB9k/SmpT2nHVQZitSsZ034DJSEKeUgfAN8I/qMerTe4q3BzrtKlmMO6FB/WplukDwio9yIvjJcYGyLGy+/jk+Dm5v26BcqdsdRbfVdD78dqbOnxiM7ePZ
 1+ooDr9e
 RsJjx1RPoOuZPx6R0wUu60QGQ5qNxBMe30cL+onvaW1I6ggwYJ3AJFcRVM907v4YN2rc455AkCA1t26Xc0evC8vtTQu/Jub3A7OPS3J92eljQVczlsK+na/XDiOQEFan/q0qJwdXwaYsADTKN3JKWJAhmYDClMsnv0Q33dAQ3tYlx4jhz21D3yZyPkuo3ZxrJc9NSfXsSliTXNCpPtJKiRlwdkT4VlSgupY0bHqKlG8iL0E8mrNqoOFKzwYqihE+G99RtpVXqn3NhFS28a/wx1fITKtz20VomNNP2VNyslgk9yFddAtZamIFW7XYrZD3B0nPmrNHQEvmtVnuXa4Lf1nKS8iACutLv3Z7+RWZy2PoOzexAehYlamEBXZhM5Z2XVcqL7XKiHpPz7j51tzCCqPHuCnLrC20R6AbaXY56hcdLIu45Xh6hDDG35EuXEAm2ZwiNIPKgERohFQlZmsescoKNoXWUSOE0UPiHNY0h2/yWUlyx8HfiPrsMXr6owbnB8eBFLX6szmc6L0BCoAbeOszSGCsreRRFnFbn+8yr8RbloKSNGpOLbffSUbTFEA4FSvalnhrsPyrBPnynVhyAQMi3HnuHyijTlSAN6i00A1n72uv695oJePUv7NxHwonwDCeBPFl4rC0PLjhZq3GU+wNkprqcu6rTsI2Lqe4uy6UEcqsJ1y2/KukBZui2HtuFzCTziV8ATugUJkInKTeRFPxxiD5f+GP2a5uZYmWfweBMESSlAB8M/5sVowlVkW11zH2Q31SSRvxGe+5bkrFHKavD8+XGWVfRWHxImHLgOYOfKnT4rEHS/hgjP22MuRrulFGbSuXblkJL/5aJFubVnWjVax8ZEbVlHGeJcsXXMJyTQMbr0czZ2VygsphrW6nFDzrX3gIRZ5bKXQY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] bpf: bpf_preload_oomd_init() leaves init_done false on
  built-in boot failure
- [Medium] bpf: oomd_detach_locked() uses async bpf_link_put() leaving
  policy attached
- [Medium] bpf: load_oomd_skel() runs kern_sys_bpf() in caller task and
  fdtable context
- [Medium] bpf: runtime oomd_enabled_set() charges and pins caller memcg
  on global maps
- [Low] bpf: load_oomd_skel() discards skeleton open/load errno and
  returns -EINVAL
- [Low] bpf: unsynchronized enabled write in bpf_preload_oomd_init()
--

commit 972b87af14c12dd28cf8810b5e5d49dab94dd57d
Author: Ben Gardon <bgardon@google.com>

bpf, preload: add bpf_preload_oomd loader and bpffs pinning

This commit adds CONFIG_BPF_PRELOAD_OOMD and a loader module that
lazy-loads and attaches a precompiled systemd-oomd style BPF OOM policy
to the root cgroup via a module parameter, registering its maps for
pinning in bpffs.

> diff --git a/kernel/bpf/preload/bpf_preload_reactive_systemd_oomd.c b/ker=
nel/bpf/preload/bpf_preload_reactive_systemd_oomd.c
> new file mode 100644
> index 0000000000000..ba31e8ce4cab8
> --- /dev/null
> +++ b/kernel/bpf/preload/bpf_preload_reactive_systemd_oomd.c
> @@ -0,0 +1,244 @@

[ ... ]

> +static void oomd_detach_locked(void)
> +{
> +	if (!oomd_link)
> +		return;
> +
> +	bpf_link_put(oomd_link);
> +	oomd_link =3D NULL;
> +}

[Severity: Medium]
Can the OOM policy stay attached after oomd_detach_locked() returns?

bpf_link_put() does not detach synchronously; it queues
bpf_link_put_deferred() on system_wq to run cgroup_struct_ops_link_dealloc(=
).
Writing 0 to enabled or finishing rmmod bpf_preload_oomd can therefore
return while the link is still active on cgrp_dfl_root.cgrp.

If enabled is toggled back to 1 before the work item runs,
oomd_attach_locked() attaches a second link while the previous one is
still present, and rapid toggles can hit BPF_CGROUP_MAX_PROGS (-E2BIG).
Calling oomd_link->ops->detach(oomd_link) before bpf_link_put(oomd_link)
detaches synchronously since cgroup_struct_ops_link_detach() is idempotent.

[ ... ]

> +static int load_oomd_skel(void)
> +{
> +	struct oomd_bpf *skel;
> +	struct bpf_map *map;
> +	int err;
> +
> +	skel =3D oomd_bpf__open_and_load();
> +	if (!skel)
> +		return -EINVAL;

[Severity: Low]
Does oomd_bpf__open_and_load() discard the actual open/load error code?

Returning -EINVAL unconditionally collapses failures such as -ENOMEM or
-EPERM into the same errno returned for invalid boolean syntax on the
sysfs parameter.  Calling oomd_bpf__open() and oomd_bpf__load()
separately, as load_skel() in kernel/bpf/preload/bpf_preload_kern.c does,
would preserve -ENOMEM and the exact load error.

> +
> +	map =3D bpf_map_get(skel->maps.bpf_oomd_ops.map_fd);
> +	if (IS_ERR(map)) {
> +		err =3D PTR_ERR(map);
> +		goto out_close;
> +	}
> +	oomd_ops_map =3D map;

[ ... ]

> +out_close:
> +	/*
> +	 * Close all temporary fds including fd 0 so the caller (init or
> +	 * userspace) does not keep BPF fds open.
> +	 */
> +	close_and_clear_fd(&skel->progs.oomd_out_of_memory.prog_fd);
> +	close_and_clear_fd(&skel->maps.oomd_policies.map_fd);
> +	close_and_clear_fd(&skel->maps.oomd_decisions.map_fd);
> +	close_and_clear_fd(&skel->maps.oomd_pgscan_state.map_fd);
> +	close_and_clear_fd(&skel->maps.rodata_str1_1.map_fd);
> +	close_and_clear_fd(&skel->maps.bpf_oomd_ops.map_fd);
> +	oomd_bpf__destroy(skel);

[Severity: Medium]
Is it safe to run kern_sys_bpf() and manipulate temporary fds in the
calling userspace task's fdtable during a runtime sysfs write?

When oomd_enabled_set() calls load_oomd_skel() at runtime,
oomd_bpf__open_and_load() installs temporary BPF fds directly into
current->files.  In a multi-threaded caller sharing current->files, a
sibling thread can race on those fd slots:

CPU0 (sysfs writer)               CPU1 (sibling thread)
oomd_bpf__open_and_load()
  installs temp fds in files
                                  dup2(other_bpf_fd, temp_fd)
bpf_map_get(temp_fd)              <-- captures wrong map
close_and_clear_fd(&temp_fd)      <-- closes sibling's fd

In addition, __sys_bpf() enforces current's RLIMIT_NOFILE, LSM policy,
and CAP_BPF/CAP_PERFMON capabilities, so a caller permitted to write the
sysfs parameter without those capabilities or fd headroom will fail to
enable the built-in policy.

[ ... ]

> +	if (new_val)
> +		err =3D oomd_enable_locked();
> +	else
> +		oomd_detach_locked();

[Severity: Medium]
Does calling oomd_enable_locked() directly from oomd_enabled_set() charge
and pin the sysfs writer's memory cgroup on the global OOM policy maps?

map_create() calls bpf_map_save_memcg(), which binds each map's objcg to
current.  Enabling the policy at runtime from a transient non-root cgroup
(such as a root shell or systemd oneshot service) pins that dying
mem_cgroup until module unload, or permanently when built into vmlinux
since free_maps() is never called, and can also fail with -ENOMEM under a
tight caller memory.max.

[ ... ]

> +static const struct kernel_param_ops oomd_enabled_param_ops =3D {
> +	.set =3D oomd_enabled_set,
> +	.get =3D param_get_bool,
> +};
> +
> +module_param_cb(enabled, &oomd_enabled_param_ops, &enabled, 0644);
> +MODULE_PARM_DESC(enabled, "Load and attach built-in systemd-oomd style B=
PF OOM policy to root cgroup (default: 0)");
> +
> +static int __init bpf_preload_oomd_init(void)
> +{
> +	int err =3D 0;
> +
> +	mutex_lock(&oomd_lock);
> +	if (enabled) {
> +		err =3D oomd_enable_locked();
> +		if (err)
> +			enabled =3D false;
> +	}

[Severity: Low]
Can the write to enabled here race with a concurrent sysfs read via
param_get_bool()?

When built as a module, load_module() publishes the sysfs parameter via
mod_sysfs_setup() before running bpf_preload_oomd_init() without holding
mod->param_lock:

CPU0                              CPU1
load_module()
  mod_sysfs_setup()
  do_init_module()
    bpf_preload_oomd_init()
      mutex_lock(&oomd_lock)
      oomd_enable_locked() fails
      enabled =3D false             param_attr_show()
                                    kernel_param_lock(mod)
                                    param_get_bool()  <-- data race

This produces a KCSAN data race if module init fails while userspace
reads the parameter.  A custom .get callback that takes oomd_lock before
calling param_get_bool() (matching the mod->param_lock -> oomd_lock order
used by oomd_enabled_set()) would avoid it.

> +	if (!err)
> +		init_done =3D true;
> +	mutex_unlock(&oomd_lock);
> +	return err;
> +}

[Severity: Medium]
Does guarding init_done =3D true with if (!err) permanently break runtime
enabling when built into vmlinux?

When CONFIG_BPF_PRELOAD_OOMD=3Dy and bpf_preload_oomd.enabled=3D1 fails
during late_initcall_sync(), do_initcall_level() discards the return value
while param_sysfs_builtin_init() still exposes the sysfs parameter.
Because init_done remains false, later writes of 1 to
/sys/module/bpf_preload_oomd/parameters/enabled take the early-boot
branch in oomd_enabled_set(), set enabled =3D true, and return 0 without
loading or attaching the policy.

Setting init_done =3D true unconditionally in bpf_preload_oomd_init() avoids
this for built-in kernels without affecting modular builds, where
returning an error aborts module loading.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209183232.2129=
429-1-bgardon@google.com?part=3D11

