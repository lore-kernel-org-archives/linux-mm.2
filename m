Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F7DC606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 02:06:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UwJUwdw9
Received: by kanga.kvack.org (Postfix)
	id A53A56B05B2; Wed, 30 Dec 2026 21:06:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9FD836B05B3; Wed, 30 Dec 2026 21:06:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 913636B05B4; Wed, 30 Dec 2026 21:06:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 62FD96B05B2
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 21:06:28 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C0F93A8173
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:06:27 +0000 (UTC)
X-FDA: 85602638814.01.60F5662
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id E47311C000E
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:06:25 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UwJUwdw9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798682786;
	b=mhhM/q9J+tMneiWNpaOQf+xZ0wfnNh+7rKcR4L8YCm/BBwANxnztoaNcBGXu7waBLnj8Sk
	tVhAsmhQW7MCcRqPfEUFtX+cQAQT3I06SHSj2+x1mpyc735sazRfZwy63GoCKn28/qgpu3
	i2qLSSX1WIeSdTbcR/ROeOroSgDQCqQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798682786;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XlRvpt+pKZZj75Ta5wo3dpMQL8AwwKpdoJ7s2pNzK3o=;
	b=jLKynOeSgsMMKm4UtrwmfMel9axSnbbyWehelIZRr4bXN7VLeoQ93pe8v7sQcXlLJAoKko
	TI6IwEAzNGHSNvR2rynKwBcipg2NluRl1rLib2Uxl5ZfqURSLC0aqSDd87VIuI9Tsp2l3n
	H/gESa43JHSPqCHZBOFu+04L40s6n/g=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UwJUwdw9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2202642EF0;
	Thu, 31 Dec 2026 02:06:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 971541F000DA;
	Thu, 31 Dec 2026 02:06:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798682785;
	bh=XlRvpt+pKZZj75Ta5wo3dpMQL8AwwKpdoJ7s2pNzK3o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UwJUwdw9Opoc0lrXbW+CRVujoIExFJNq4kuAIlO3GOQUU1lw1i7aKzWOxdElrifDe
	 OeQ7L3iawgZsAFtMj95gGif4wPeNLuswt7kJycVTfl79FLilhPvUm1Hzq5bj7WZJ+V
	 vCbm+FVf1xGssHdmvXs7nG3xQgavOg6eI67P6HfmnZijPNY9gD/CTmjgWexau9jXbz
	 3jnIX+I3BdcPh+jGE4vsxu61DD9+Lm/PWSfJQfkji4PQ0/LVOM1+q4j5v41FtNDyPN
	 UZL9bEn+RhaWWGgRhmJjgpO5HNxaY/MKalh4n2OfeAhaXIrV6ztabxtdYyWC1F0BQ4
	 bnyRhHvvv6PBQ==
Message-ID: <sashiko-outbox-293478@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] memcg: make the per-CPU charge stock page size
 aware
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Morton" <akpm@linux-foundation.org>, "Michal Hocko" <mhocko@suse.com>
Cc: linux-mm@kvack.org, "Robert Kolchmeyer" <rkolchmeyer@google.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Muchun
 Song" <muchun.song@linux.dev>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Michal
 Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman@kernel.org>
In-Reply-To: <e0a356c2f0bc4db08483e21f4409601e.1@linux-foundation.org>
References: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
 <e0a356c2f0bc4db08483e21f4409601e.1@linux-foundation.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 02:06:24 +0000
X-Stat-Signature: pypamoi6mtoj8n9fhk5y8paqnopjj6cd
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: E47311C000E
X-HE-Tag: 1798682785-580313
X-HE-Meta: U2FsdGVkX18zXfCjKKSRCnRAdRWDx800JPMsP+o1vTbNqHQV3j/SF9/v4X5X1jOXu8fQSKgnIa4McujWN9iJyxD+gxErA+YU+7xncpRPXCeAihWYzXfR3dOvVe2YZp+dE5HS2jr/EEK8m9zp0Z4zdZQwNptCt/d5kXJkg4FsSf+4Gigeh9Wukc0stfgg+Ty6nlaKLFtKEf6Vyf1FKZuGW2wFQwoPQYJv2Fe3UI0wyLQ8uA59kd+0Mi7q+Je86gpjH+2KDpfcuA66syL/S10uCk4fJmUs4hYWUFNapIIWi6vjzQ42C7yrCwA2WQfGOea/lXKAr/buDH+PXBpgVl8c/RypdOtKH2PEMseGdszY3krQYF6hnrKYDWol8bwcmM7rvfvfVK+G+ixv4zzzmD+zl6RdPJ6A+g2YC1BiZKm2ltGic/1xBROODNza80cJSv5s6dDYpnGI2xllgifEQ3X25UphBbHo8gjnv3qIRHm5XkrwvVJWQdzqczpL5Mjnsu7TLf22X+kc620JbSJJ6jvHjxYHA3mLNhORXnDZ/ktnkoqTlYbJD4HPXSLn0vxbTg5xjX9ga6gfCeKIPmed4K/Xt4bhNQ8zwCgGfWKhPIDS9hMU9C/sjXDI5dGBVC6G/dcrVy0vAqfJhATjPaxGmFhg6P+giZPYVj/5IrmWyDTmsWzMrUkderfli2uCV1bZQhsmVL5ZeYRV2UDtwQx8KYYIYhHSEypYRQkP7fE8U29HLeBsoEJOo/jXYLmZYz3DiRKJFVkr18rLU466Am6y6Jvqmdi96wZndRM8D0hY/2M7NOdmLYRpKnpZQpyXsS4GdsXo7dDG1kcq5Qr6hqyiXTghaGge/V2NRDNL2YuAB4exbhDrzHNXqT+zv4azfuwhF8fvz/+TMNpBmYaCNN9i3gqzX03CIf85A3328J7IC4ExS/pIVMnCyXkqy9p9FQQlZUNS3C20Df5j8IExIC4NpZC
 LNbiRzg9
 DTw1vQHkT0olgrwH4iBtNiq32NZ4tboz8e0ls3fd3zt0Vl+fMfA/I+jlD8vqA54E9uHySCo8Pq7G3/sDTGAY+g2W+LccDs1wT67kU/YSc0e5hde57twk8EsTbtBokfV1qsE671teud8OAKoylId1QGjL7MYo+XJ+tYeubLUSNWOv4Knekbm5FU7WUHRPx2Zp6Jv8aDCKFgHN+HkwnXH52XubWGa6jSirZ1lnG4fSV5I/786XNvCWt3aQkxJ0CLWUeQ/KjSC8P3G9EiXVex9oVmDx23xtytIF4xL92l8iBKqhVsLeVqMg+8KSv04pWTnW652+sDPo1g0Kc6sk0hvot87rmrklLthWRTUV2JH7365aK9YbmdFTfiK6Fzt0iXst17Rd4w4aMW5k84YgCISwhT1e9i1XQxcLAnmp4a3oU1fZ0yRI52hhNLKgCKVDiP5zwpvfy9bZO0FkEaW95AQaSha0g9ArqBFfDlkN6fHMNyIQXIw9uLzuVJgm+aI5zWi0bbTDkLj+VJTE9Xy6pdFLr+8nI71litzIEsRty4d5JSL2S7ilE9tlwQlOi4agKUW18jEtrAA6sKYTbn8/8kiRRWKbHX5El3y5QcIVIIO6vftDSlqxZqVST+5h0rAiox17W60yTlPlI6YO41qKu9jfe5b8loGGYRyFAIcAKGQ8XB+EdzFQjflSOOi+S4+6H3baK6sBZHMxIEPadaHWNNKJ0COmCjC4JOxRF2CVY2ajtUOwQiPeuMo5+X0avGLzRdbiyjqqZd1fqir/zR3l8iEf9nfhlsW99Za3TxTBSEwC3dndoXJO2ynjAf47Rd6bZOEgR1HC0BTjtu2nukTEhs6d2oqT2SE6RhjVUpYisETZufkctOPoR/apWtLuhymHKzwQqmX6dUqr6TOCy7tM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: unscaled HZ/100 cutoff in __mem_cgroup_handle_over_high()
  skips retries
- [Medium] mm: memcg_enforce_high() batch drop amplifies reclaim work on
  large pages
--

commit 075b741cafa5661cba0390c24c1216073f1f5a20
Author: Michal Hocko <mhocko@suse.com>

memcg: make the per-CPU charge stock page size aware

This commit sizes the per-CPU charge stock high watermark at 256 KiB (at
least two pages) instead of 64 pages, while leaving MEMCG_CHARGE_BATCH
unchanged for other callers.

Link: https://lore.kernel.org/20261230095927.237372-1-mhocko@kernel.org

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index d2f747b0c5614..19241dac727c3 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c

[ ... ]

> @@ -2822,7 +2827,7 @@ static void memcg_enforce_high(struct mem_cgroup *m=
emcg, unsigned int nr_pages,
>  static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
>  			    unsigned int nr_pages)
>  {
> -	unsigned int batch =3D max(MEMCG_CHARGE_BATCH, nr_pages);
> +	unsigned int batch =3D max(MEMCG_STOCK_HIGH, nr_pages);
>  	int nr_retries =3D MAX_RECLAIM_RETRIES;
>  	struct mem_cgroup *mem_over_limit;
>  	struct page_counter *counter;

[Severity: Medium]
Can reducing batch here cause moderate memory.high overages on >4 KiB page
kernels to skip both reclaim retries and throttling?

try_charge_memcg() passes batch to memcg_enforce_high(), which adds it to
current->memcg_nr_pages_over_high.  On return to userspace,
__mem_cgroup_handle_over_high() resets that counter to zero and calls
calculate_high_delay().

calculate_high_delay() scales penalty_jiffies by nr_pages /
MEMCG_CHARGE_BATCH (4 / 64 on 64K-page kernels), and each refill is then
checked against the unscaled penalty_jiffies <=3D HZ / 100 cutoff before the
MAX_RECLAIM_RETRIES loop and schedule_timeout_killable().

For single-page faults on 64K-page kernels, charges cannot accumulate
across userspace returns, widening the unthrottled, no-retry band from
~1.3-1.8% overage to ~5.2-7.1% (and up to ~10% on 256K-page kernels).

[Severity: Medium]
Does calling memcg_enforce_high() with the smaller batch amplify
memory.high reclaim work on >4 KiB page kernels?

On 64K-page kernels, try_charge_memcg() now calls memcg_enforce_high()
every 4 pages instead of 64, but try_to_free_mem_cgroup_pages() clamps
nr_to_reclaim to SWAP_CLUSTER_MAX (32 pages, 2 MiB) and
do_try_to_free_pages() loops until that floor is met.

Under sustained allocation above memory.high, faulting 64 pages can enter
direct reclaim up to 16 times instead of once, amplifying the reclaim
target up to 8x (32 MiB instead of 4 MiB on 64K-page kernels, and 16x on
256K-page kernels) and multiplying LRU scans and PSI memstalls.

When memcg_enforce_high() takes the use_high_work path (such as softirq
socket charges), it also queues high_work 16x more frequently while
high_work_func() still reclaims a full MEMCG_CHARGE_BATCH (64 pages).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/e0a356c2f0bc4db0848=
3e21f4409601e.0@linux-foundation.org?part=3D1

