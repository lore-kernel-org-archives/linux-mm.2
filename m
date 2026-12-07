Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F815606A686
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 22:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BN1vn8+N
Received: by kanga.kvack.org (Postfix)
	id 54CEC6B05B0; Mon,  7 Dec 2026 17:25:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 525346B05B1; Mon,  7 Dec 2026 17:25:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 43B996B05B3; Mon,  7 Dec 2026 17:25:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D59866B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:25:16 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6078A160ACC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:25:16 +0000 (UTC)
X-FDA: 85518619032.23.1E23708
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id B9BDFC0002
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:25:14 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BN1vn8+N;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796682314;
	b=kMKqen+yZURvqIBapTEfmCIalz3lqgb6MsBvVamXkm2O//qYY87Z1VXOPo9OX6iYxw5rby
	6S5qj8pz1fyYerPmIteSlxZo4LAogBjZG8e55mVlaenbg8/Xp9qxIbSGBp9pezx7ECdL3r
	vgTcpv3h/7Nt+Pfyg5CBHHeEnHpOe7g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796682314;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zu0DXTLlKxP2dGXELTPfSVeesPQllcI2EKjkebnTFfg=;
	b=smZz6eK6z2wiMKeTRpwhm4Ii5UwDvkHrcGjJTk/pqV2YNE8NvnfnfFBrmdwttRHSYgMXQx
	aaQxLEbai5pfQnrjxxqW51gfqjmtz1B2YAT4LOI18VyOLdX8SVBC1T1/GA7+EHAzU35uyp
	VeS81XuEkZZxIcjLAyDENrLgQx3dBdA=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BN1vn8+N;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 714E4624B8;
	Mon,  7 Dec 2026 22:25:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D1291F00936;
	Mon,  7 Dec 2026 22:25:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682313;
	bh=zu0DXTLlKxP2dGXELTPfSVeesPQllcI2EKjkebnTFfg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BN1vn8+No+Qcf0FKK8nkFuueXCVK3s1e4fSoJsyhkp5I8TJ36jD7+FjlYpNDV/2KF
	 Bh6qWtVStzKijtLNGvl4yoHSlVA5huCfCkPKd+YqTcYwPCtDa282GfcPhgAueGh0hR
	 saBoT3AmWga9e98StkOJ+TarCY0NObrCy6GxTplSJWR8euQO9gIbXs/JSsNfFkZcwu
	 ZlLhyKIquND54WthrpOnYdYzAlobGXRCsYBgY9a9G2DiiNafM0AX1UKpR5PXCvno1a
	 MlqgNjvSOkcv6LSQBAGEcJ3pI2ORvh5wgCuhvgkxL3ia1P8zzhASPopdbaVmT6AfUs
	 hOMO8m8Oz6H9w==
Message-ID: <sashiko-outbox-255281@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] memcg: uncharge kmem folios with
 __memcg_kmem_uncharge_page()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Tejun Heo" <tj@kernel.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>, "Muchun
 Song" <muchun.song@linux.dev>, "Harry Yoo" <harry@kernel.org>, "Shuah Khan" <shuah@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, linux-mm@kvack.org, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Vlastimil
 Babka" <vbabka@kernel.org>, kernel-team@meta.com
In-Reply-To: <0e52b84e08a4691c9512e09cc0cede1b06484731.1796670031.git.chris@chrisdown.name>
References: <cover.1796670031.git.chris@chrisdown.name>
 <0e52b84e08a4691c9512e09cc0cede1b06484731.1796670031.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:25:12 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: B9BDFC0002
X-Rspam-User:
X-Stat-Signature: ruzfed58o3x6p1fmhfx3t1qftztyfuqz
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796682314-220133
X-HE-Meta: U2FsdGVkX19kd/lnlUh4PCegks7a6y1AEdDHS9jeDHuYHzicrrWBFjmM+hBK5GoeuXYI+GwKwzS4GfWAGvr29+sJnx46rEY4MLcwDQ/lVwyGTyuW0014OutfayUXx9I86tc5LTGwVLfOqYl9fMz+60kF+uUi2BQKK7uHqw962i3KFDr3MpZDI39kJHqApfn7oHzb5XZI+bMFCZgBX3jEb6WNIEgttXw/nKt4xemmQitaKPE/KCDTm+Zp0I2KN87GtxBDq1KhwPKufdCkESkAPLJvQiyLu3BqvHw2jadBwKQAj7ix3Y4ydqDh3vmfJb/UKPojkPj8xmWZwyjFrGNjwfMhoPR7iWdSXl28d/EfFWrIHQ4phqrvllq2DAGphZbEn0IMXbJAcQ2Dkhw2dbMzj3gbSIGPSaLuGoQFUofLmS9KtspVSOepCD/cJCgkudnHFStrn++52haYXk2e5cNZGA3vvA3Ifz3LsFh0wYGr+Unf/PsIRGdw6owGgwlFCDVVmjMCjpyrYtB2f0PxKxL3S1fmZmJ1C+QCm3eOhuHJhYorstoQ0Z4c7VwvGGHPQSfKN87MwlFsmExZ0j3YmQlraEKPi8fTrmPIRDOCcSliA5qUMgi9+TBpLEMaklls8K4N4XgtctBjxO/uGVgjmPp6g+wMPKSZe3PYg79ikiVMlycw+eQomtELKihoIoZNTv8F4c/aK7ZnWJPPGs82MDlk59spvo/AhJEQ12ILpjTTio59Lehp/NkZWVH9xa89aXCYh/7SaLv5/fCQ1zT7tK+rwsLy0YIVtDXQgqjXBhdbkhW5Vr6B+KPZOuzCXdnfsFRqj9o0W/ht80ftLKbl3vzX1znkPBtZyKTGKJRKhBZFrGhNRGoy6Q0ViNfwpScp54iEKWMPy6TdVhNmYxaq42BIHEEWY7AyWomHFPZ6PlzKqpRbhCzkecX/3s2zv8I9ZgVT2bEpl+8nmNDuGDWukFH
 xT8NHjAn
 v7POPPGWqLOI71IHe76G4WSCY5oiJkfEXLb1ypi/ytDMavVqM/cDijLBNkGejq6TOa4OOtOUuf8raaXpPhmn9vRjQYynG/fLYcvevt4TfIjjQN/VUAw9iLcZKkcrEuHuPauYE42qd0dSQzFNlANsMx9nVPvwK9qYbZW0CbsmPYjNiVjIzT0GN9uph2qFivKs/Pf5v40kNt4UWP8X4U8JdU+StI8A36ln8G509Y4Zoe842AMCuMbWor7BQ7AHlcve+7cc+pvQpcrT3Ol0VAIfzef53qL9RBbMwxbli1BfQaKFxtI/+kg/ux0ygaWc5IgbhjLWtuxlnSU3NCRHOiBbmOn37NCurdVgGkE9sUw3BROOrqRD6a3M+mbIvCxM2iIM5Q1fyLF+zKCCQlfgqbVspIvxAyk8PpOzKfE9rgYSgb/IFw1s5VYrfmAkOQyiTaV+JBAwpMqSDlg3MVQVxgfso2SFuNp7d25rMKuuED4q8ziH78l0xUzw7BYPfBGa52zYAZQWUOoPLfI7Hb6dRQr4PiJKIj9XjPm9rds7iPt30s4ZC1bUs9bqWq0qxPtuyIlL/LvQfDa4lgVbNoDqVbIMHE7ZgynbaJ6jqhvFAWZw28uexLOpIckqcymf1zL1tAbUHEOBe6aeAzu7HoIupcRUzxV1oNb4TPf2d18WlacWXaS773/vpZf0LvmUW9N8nUFmHyFU2f2zzgycCh6RZOQvU8eL8ODg6hKWZPEZD4tySoq9xpvgwKxWCRFvNJgSenrMVHpfmJ86V0/LDGXMh11u8nPBAC/3Yie40nhvx7Gae6kJBXwxMNZ3bHUF50PbjaNov36mzan8+NGkS8yM5widlAuifhv8RJbFLZySHwEDsQa7FO86MPZCO3zurUmv7SeLgCaT9p5Xd4nCnw6dj1VFousU3vbSAq3hSYOfN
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
- [Medium] mm: uncharge_folio() leaks root page_counter for reparented
  kmem folios
--

commit 39fb612a384f067328a12937db46e8d8ee3dfca3
Author: Chris Down <chris@chrisdown.name>

memcg: uncharge kmem folios with __memcg_kmem_uncharge_page()

This commit routes kmem folios in uncharge_folio() through
__memcg_kmem_uncharge_page() so they are uncharged via the per-CPU charge
stock instead of uncharge_batch().

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index 3d040fea074ac..b2bbc1c0fef8c 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c

[ ... ]

> @@ -5575,6 +5570,11 @@ static void uncharge_folio(struct folio *folio, st=
ruct uncharge_gather *ug)
>  	if (!objcg)
>  		return;
> =20
> +	if (folio_memcg_kmem(folio)) {
> +		__memcg_kmem_uncharge_page(&folio->page, folio_order(folio));
> +		return;
> +	}

[Severity: Medium]
Does this leak root_mem_cgroup->memory.usage (and memsw.usage on cgroup v1)
when a kmem folio is reparented to the root cgroup before being freed?

Top-level cgroups chain their memory and memsw counters to root_mem_cgroup
in mem_cgroup_css_alloc(), so child kmem charges increment root usage.  If a
child is offlined while a pipe buffer folio is still live, its objcg is
reparented to root_mem_cgroup without canceling that root charge.

Previously uncharge_folio() -> uncharge_batch() still called
memcg_uncharge(root_mem_cgroup, ...) for those folios.  With this change,
__memcg_kmem_uncharge_page() calls obj_cgroup_uncharge_pages(), which skips
uncharging whenever mem_cgroup_is_root(memcg) is true.

On cgroup v1 this permanently drifts root memory.max_usage_in_bytes upward.
On 32-bit systems, leaking root_mem_cgroup->memory.usage past LONG_MAX makes
page_counter_try_charge() fail on root_mem_cgroup, causing mem_cgroup_oom()
-> mem_cgroup_scan_tasks() to panic at BUG_ON(mem_cgroup_is_root(memcg)).

Calling memcg_uncharge(memcg, nr_pages) in the root branch of
obj_cgroup_uncharge_pages() (and in memcg_uncharge_kmem() for reparented
non-root objcgs) would avoid the leak without passing root_mem_cgroup to
refill_stock().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796670031.gi=
t.chris@chrisdown.name?part=3D2

