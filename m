Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 34B15606A691
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 11:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SaU0emuq
Received: by kanga.kvack.org (Postfix)
	id 55E916B05B2; Mon, 14 Dec 2026 06:58:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 50EB16B05B3; Mon, 14 Dec 2026 06:58:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 425146B05B4; Mon, 14 Dec 2026 06:58:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 233416B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:58:33 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A1EC0A032D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:58:32 +0000 (UTC)
X-FDA: 85542441264.03.88C39E9
Received: from mta0.migadu.com (out-238.mta0.migadu.com [91.218.175.238])
	by imf11.hostedemail.com (Postfix) with ESMTP id 6CCAF40009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:58:30 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=SaU0emuq;
	spf=pass (imf11.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.238 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797249510;
	b=ND1WaXBTL7kOY5NceoBI1XYVS6+HW9L/I1F0oTO+dDfqjYjWbAylXbiP9c/jqzCMe4ACF7
	RE2zMC3PXD6cGkBud13nEBh5SSTu58d6suy97D2MyJdrXVhxry2XVWIAfn8m1KT2ZA2WyG
	b6v2WTopDfgyOXDNKoOj9ZFk4XDIvK0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797249510;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cajPuOExQmeF+7FEsJYP3FOUdsle+J5Rxb3+UW/T3MM=;
	b=z0WFU9WdPZLlLZpBP6uQMSpCb15DhVnlMttPbJwDFHym+4fGehHCG0qs2mOJ5wxsTCLily
	jc1f9NmxMxV23cl/OOM3EuYA6QTgfZXEV2B10kkESBLWVM96SebC6lv50DyeCVcnnzesOM
	FRIb9RGZQHMxPBBMfA2Zp02nxVHGdnQ=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=SaU0emuq;
	spf=pass (imf11.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.238 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=7mflA0nPhBUrJoQBr1vMdP5Si/DJ9KK7atRo4OeTgWc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797249508; v=1; x=1797854308;
 b=SaU0emuq84Dbo3vZJihUwaHNwCzZtU/fErae6T4d8LjAiF0d6FEXHRwaDqrd2s75VVeZ44Q/
 uVrYV9HppX2+OCxFfHXCa2vX0JJMddl9ocL1E0D9wPyAvbG0JDzT5hZVDC2YAFFOyxRiMzPMvbp
 +FKdHapHgvyOH1i1d8rEta5A=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id ff17543c1cbb7540;
	Mon, 14 Dec 2026 11:58:28 +0000
X-Mizu-Trace-ID: ff17543c1cbb7540
X-Migadu-Flow: FLOW_OUT
Message-ID: <a2c87ad1-7efc-41ee-8587-7cfbc01befce@linux.dev>
Date: Mon, 14 Dec 2026 19:58:20 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (macOS/Intel)
Subject: Re: [PATCH] memcg: mark the CSS_DYING read in memcg_is_dying() as a
 data race
To: Chris Down <chris@chrisdown.name>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 "Harry Yoo (Meta)" <harry@kernel.org>, cgroups@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, Tejun Heo <tj@kernel.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, kernel-team@meta.com
References: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
Content-Language: en-US
From: Hui Zhu <hui.zhu@linux.dev>
In-Reply-To: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 6CCAF40009
X-Stat-Signature: 3wht7hip1t4gbcubkpe7mus4x6enodbs
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797249510-688079
X-HE-Meta: U2FsdGVkX1+ymQ/0zgZRXEtyOA190snAenFEMa15hgtzFKi5nY5qZw26XqnSKJxcMYX+oLxLIjP+CBzuyE8njMazWNxK9YmftJBh5My/l3MUGdfW4hgsqmB6rR+6sBNDH/kcK3+gpEr1J/Rj1dUO4UXK79tgvTI7PXXISB1yAgIDEktP8FUy4zirnGTZlKrPYZzX1eG9GlsXFqI08Y+ICMo2KLxL0lR3C7GcjU+mDR02ZCH3T59ExctYaBu4xkZmD795J4d3OruAGhRI0UMr6AzcYXTm8+4EFYPSjkp8BwI1QJj9gC/rloLZ+xm7VPXd9snAIzrLzTkyHY7+e6PPo10ZkTCodCHM7M4d6kM2SvYvh2lhizVvsYmfzTncuCz+BCrZSQQ09Uy+6/vEJviso8nfm0vwLuSFhOCbfOs3XKt/PbWBK4F9L65kcIhPjdo7FdVUlVyZkjJl1jvlutwWhGFL6D+KuTJ0ZbYCTSZRzx2NzNbqCLzUD51C4kO39iKlBnHEhbW0liSejwaQjP4jSIXtZnbXGi5dZJSqqP4BVKRIAAkZfj/5PEDLHkA50C31yApiDMBzcUiAycgCoSDa3XIftD5AYuXCxsMqk69TF6bKwQzJgzwU2xeaubUE5KCuGmDlNNZqs37zEexLr/iRMWkr61IEBXVtUuXf+W3QB1RD4bZnpL0evccMuNHrAeWBSEsPIrXPolAwY/h6Yr5SJJEPm6O4V7ZF0zo2xVFAPCJoVFyLvFGDz21u5m0OR8wpob/148HivfNDeok8v1cvvdGqGuTArbMqccPZWSSwbQ5E52eTrYVKaqEBPCyEWCeQH+w/4wK1b9dDNDm6C3zczT/+KUQ70xsz8XIceH6JVKF7EHloRAzNxZG1CRtKu/pSUXChKfg9VGepjCVAgXsXfDvgceAbLAb4mdC72ofZkXSO4LLuSPIXNTn9YUx9mM2UafYNMFL3y/Hbj4xuIvi
 JCjju5pY
 f/tDyqeaSacNaV/KdyYF0J3T4W2XRlHwpfAIjcYvahOCBRM/WnSPVYTIRNg16eoH1No+VVdmtbwhl+IDqKedEHyYeDkcIVUv2wSbhd/hCgEsIp+WzwE9PEcVyzjdMJyc0oK2wGequBrB4kuoxXXXXRUio+2PXU0/ANy6gExIHlXT6oAheG5cTjyEdWrteQVLC0meH1aVc8sEDtd3Z+jdaIULYbQGfI7ciU/iQ6xte08Pg3EHbvmHUjzF0zFq7T0J9T+msdNru9VuawniFiRxw8FFXEx0BezNu0H/hfzY6jsk06z9vPYzZ8lsopErt0qLADn7X0MOQqkVzlDSHI0cEWMau5eaO+tjQiKc/IwPQpdB3DYANtPBX3sbHvPFReN3UTHL3+R3ANU1J8LcHiepvPs6Gt1P0rnOlbx+nbeucl4q+tqhoCxTUEaFZKtedRTeyGeeO7t1o07YaI1fX2oGeOaA1nJQfpa9jGOaTU+KGV+sQix1jlClM/8TBTuh530AwdLtRcHBefRCg0u+FxJ4E2LK6CTotRWFg+UiJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


2026/12/14 03:26, Chris Down:
> While working on another patch series I found that freeing memory
> charged to a memcg while it goes offline can
>
>      BUG: KCSAN: data-race in css_killed_work_fn / mod_memcg_state.part.0
>
>      write to 0xffff8ab1c029df4c of 4 bytes by task 87 on cpu 0:
>       css_killed_work_fn+0x76/0x320
>       process_one_work+0x59c/0xc50
>
>      read to 0xffff8ab1c029df4c of 4 bytes by task 161 on cpu 1:
>       mod_memcg_state.part.0+0x66/0x460
>       uncharge_batch+0x17d/0x2d0
>       __mem_cgroup_uncharge+0x64/0x90
>       __folio_put+0x12f/0x220
>       anon_pipe_put_page+0x15e/0x170
>       anon_pipe_read+0x2b6/0x6c0
>
>      value changed: 0x00000012 -> 0x00000014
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
>   include/linux/memcontrol.h | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> index 968789451035..e58506977552 100644
> --- a/include/linux/memcontrol.h
> +++ b/include/linux/memcontrol.h
> @@ -571,7 +571,8 @@ static inline bool mem_cgroup_disabled(void)
>   
>   static inline bool memcg_is_dying(struct mem_cgroup *memcg)
>   {
> -	return memcg ? css_is_dying(&memcg->css) : false;
> +	/* lockless, callers must be able to cope with seeing CSS_DYING late */
> +	return memcg ? data_race(css_is_dying(&memcg->css)) : false;
>   }
>   
>   static inline void mem_cgroup_protection(const struct mem_cgroup *root,
>
> base-commit: 91c799b464eac06d46db68f7c03fa1d05ee49e72

Reviewed-by: Hui Zhu <zhuhu@kylinos.cn>

Thanks.
Hui


