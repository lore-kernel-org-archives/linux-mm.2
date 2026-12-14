Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 251EE606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 20:12:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RitQ8xca
Received: by kanga.kvack.org (Postfix)
	id 39F996B05BE; Mon, 14 Dec 2026 15:12:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 34FBC6B05BF; Mon, 14 Dec 2026 15:12:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 23F466B05C0; Mon, 14 Dec 2026 15:12:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 011A26B05BE
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:12:24 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 85C98140E5F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:12:24 +0000 (UTC)
X-FDA: 85543685808.04.848A0ED
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id DD4AEC0009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:12:22 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RitQ8xca;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of roman@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=roman@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797279143;
	b=Nv7zXWTPTAxWtERE1aywsQ5Q62TepOR+bIhyhADXp8Jo8viUmSA1FN7nPFVNNZf/Gx3xcJ
	KSV/r8ACYYmugEThb9Mv0IEC9BKwi05N40Fw42/BwyzyoXRxNMozdeyiLAnzcQS19s+9tf
	jFVYZhpwctiDjh8U+mZKmxXshy9YR24=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797279143;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6JStc3U9ngoXe/eQqeMdy6m3TisDZotmdvYldk8I3Vc=;
	b=RfiRz+3tw2ni/A9u0+hPncVR+g1h8haND7H5LCDU4gl6aq6V5hGA8MNbiHflRBUSMPXjM9
	LyKwRsTyr/+gm//yLR3dLNGpEq2as+MavE5QA+JJNRw1ZcxXXvtRh2vbBAswHnOln1Gw8d
	jBm53d/RVfvvahw7ope7N05ifsIjkzM=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RitQ8xca;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of roman@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=roman@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0DBAC434BC;
	Mon, 14 Dec 2026 20:12:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FF661F00936;
	Mon, 14 Dec 2026 20:12:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279141;
	bh=6JStc3U9ngoXe/eQqeMdy6m3TisDZotmdvYldk8I3Vc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=RitQ8xcaZOborjopAOiaYN++ppqM+8oBwBJLgNHr67zMQKbHtFcN6rRxVJhWo6yYC
	 utX5fYocdf/081ICH3dfhhFruRjD0Kd0UJYZghdO++1TG7dBIowVjjsDL6fv8HwmAT
	 4fsNHQZxUTYuz6cYQNuSTMyMXtECkyN4u1appuTEt/4NZdxlLC4fjfbty7wz5kfUX8
	 yBhD8TTJJ+uH2aFJXB2cDrejvr1FH0KG5o4iWMJ4bsEcV4izstdR+R4kRwttZF3sN/
	 RkquhF0M+C8w3fdaQeT6ubp5D4XsSpy2xiKyhnIm8oGcg44lort7lyZku5HrxlNLmF
	 JPsysfLuVYF4g==
From: Roman Gushchin <roman@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,  Johannes Weiner
 <hannes@cmpxchg.org>,  Michal Hocko <mhocko@kernel.org>,  Roman Gushchin
 <roman.gushchin@linux.dev>,  Shakeel Butt <shakeel.butt@linux.dev>,
  Muchun Song <muchun.song@linux.dev>,  "Harry Yoo (Meta)"
 <harry@kernel.org>,  cgroups@vger.kernel.org,  linux-mm@kvack.org,
  linux-kernel@vger.kernel.org,  Tejun Heo <tj@kernel.org>,
  mkoutny@suse.com,  Hui Zhu <hui.zhu@linux.dev>,
  kernel-team@meta.com
Subject: Re: [PATCH] memcg: mark the CSS_DYING read in memcg_is_dying() as a
 data race
In-Reply-To: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
	(Chris Down's message of "Sun, 13 Dec 2026 20:26:52 +0100")
References: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
User-Agent: mu4e 1.12.15; emacs 30.2
Date: Mon, 14 Dec 2026 20:12:21 +0000
Message-ID: <7ia4h5gf7hay.fsf@castle.c.googlers.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: DD4AEC0009
X-Stat-Signature: s46ys3kjhxy4de6chkgp788stweutwto
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797279142-232360
X-HE-Meta: U2FsdGVkX1+FAe4S9AKCPOMxONdjpufNEs67iApo4FCwWhiDkPkmI8HuiZ80ZMOE3ZPPxVDciti+K3hNSAuOtsJtRKjSyVz/YPYBTlv0xk7r4UN/IPGNcyQe25Cl4vtdlyP2cbdGTOWlqx1zhzpSJBP4M3OOterEv6ZpNjFMwfvfQKGuNNvaFcrODesJzjr4jyeyfsrWPAPwdA88Nno/a3Rfj0oOyeh1/Qrr/R9dYvsOQ7LhAygtfM4ezT2Dz14uMdKrNAVjXwXud/RmJNjVuUGHAybNFdrfVcoCwpyKezASVR3Sf8j7RB4lClUGwS5ZPy6unMIUDtxbpoduuFLwq5gkrx8EK7S2PDrchkxRZObxbcArcGWuzSDfCZe8pqvA8G0rqhPpy+9St/kJOw+kiqPySb3YHxmslHK9NARb6IXxfZtWdDgqT0jHfxTRlvlZ+qHPhtY7lDxJsNNj5pGJJSQGQCa8GG5kK5o4fR40jz95xNwfH3vzKuB+RkhAfwB14v3J5oA0jfQ00HdQjb02/dBknzoTRwqNqMiWBsJJXTyKEftzlQC6lLIzOiKqYjngxOrUAD4AViR+t3pbcmXs3ze/ydJ2xKi8dJv9vD2aHjDi+LOtSPJ88bT1rXuxEpIF22krgjaQ/7J52JoUuI+oB6KMHvLIADjLwHPak/H1AsfUUXL2NNfqlg4qvXjydykBIf5WF5kts/hiqSDRLD9/S0U8cOfa0wVNP4beh6x1DYJny3Kzlwupe3X6OvP9uUr997tjY4vvow3c2D47aq9gfV+Y6Khbr/El+aKjHcdNWpSpqVXM881NSfXjYoHEyzaMkSM2jZZkaYAxwIJD06DjrS0l20L53TOxkwd8f8ESG7eVzrE2m4n0wd/o0KYpO2ryHjSpCV38IUelGkwSuSCyWgFZS7UK7KSRKkJQQr93GzqyNRRVsLZtN6bxQtMLOx5BITyC/EAY4XCmwdmv8j+
 gpib2Xcl
 /5F5O5c6PU49CnhZMalIPR9ftG5babyiYrLfuqArHBj1idF5GXhnUfnV/fHFQLcbdTOl4jL4ECskHAbpsI4/w39OZxxUyDW+k1H/B/p5PQy8KdjHgzbKAF5uRi6d+Mq3sewttvMu4ANW1hUn1zLOTDtHT/6cSsJlTVg+r7Hal1vZ4bm2HXp9v0Vm9Cxo/lGpmZbLWP9kutN1PfnfpSc/Pp2FBTUho9QWmqRNSmb/H330D97zOIoefkk+5rzrQG/L2/QeurZN7A80m85jvSlwYm3O3jukmNjqjpYTUmc72JmO8ApkmitMaseo6ZXyHTI1ZjBslD6Zwbb5pMCyppGrn6dody+E63R35XuIS6m2G2dae3rDLDODyTBkpvfb+Rjp/EZ6MHVRFfZHQeTHJxEK+8TO2HhyTr7ku+e/3WXye7N6klKZTmWNQ6JD7LVF/X7dP8xEQYfw7/xG6q2GrtNU9frcpEw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Chris Down <chris@chrisdown.name> writes:

> While working on another patch series I found that freeing memory
> charged to a memcg while it goes offline can
>
>     BUG: KCSAN: data-race in css_killed_work_fn / mod_memcg_state.part.0
>
>     write to 0xffff8ab1c029df4c of 4 bytes by task 87 on cpu 0:
>      css_killed_work_fn+0x76/0x320
>      process_one_work+0x59c/0xc50
>
>     read to 0xffff8ab1c029df4c of 4 bytes by task 161 on cpu 1:
>      mod_memcg_state.part.0+0x66/0x460
>      uncharge_batch+0x17d/0x2d0
>      __mem_cgroup_uncharge+0x64/0x90
>      __folio_put+0x12f/0x220
>      anon_pipe_put_page+0x15e/0x170
>      anon_pipe_read+0x2b6/0x6c0
>
>     value changed: 0x00000012 -> 0x00000014
>
> get_non_dying_memcg_start() and __lruvec_get_live() check it under
> rcu_read_lock(), and CSS_DYING is set at least a grace period before the
> memcg is reparented, so that doesn't matter.
>
> Other callers only use it to stop retrying a limit write, reclaim, etc
> once the cgroup is being removed so it doesn't matter.
>
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  include/linux/memcontrol.h | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> index 968789451035..e58506977552 100644
> --- a/include/linux/memcontrol.h
> +++ b/include/linux/memcontrol.h
> @@ -571,7 +571,8 @@ static inline bool mem_cgroup_disabled(void)
>  
>  static inline bool memcg_is_dying(struct mem_cgroup *memcg)
>  {
> -	return memcg ? css_is_dying(&memcg->css) : false;
> +	/* lockless, callers must be able to cope with seeing CSS_DYING late */
> +	return memcg ? data_race(css_is_dying(&memcg->css)) : false;
>  }
>  
>  static inline void mem_cgroup_protection(const struct mem_cgroup *root,
>
> base-commit: 91c799b464eac06d46db68f7c03fa1d05ee49e72

Acked-by: Roman Gushchin <roman@kernel.org>

Thanks

