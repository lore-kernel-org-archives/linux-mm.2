Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A1E78606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 01:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaXPqszt
Received: by kanga.kvack.org (Postfix)
	id 790086B05BE; Fri, 11 Dec 2026 20:15:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 73B9C6B05BF; Fri, 11 Dec 2026 20:15:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 650D96B05C0; Fri, 11 Dec 2026 20:15:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2EC9B6B05BE
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:15:35 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A87131A0B4D
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:15:34 +0000 (UTC)
X-FDA: 85533563388.24.CF508D0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id B828C100012
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:15:32 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WaXPqszt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797038132;
	b=Ma69k9/V9LY6zZ0yhxBGV3kBlyNCBcSzRFMGScgihfkWjzTyAehiBCsi3/lPBTVbFsdi15
	T6SirR98G/33ZMPG9+49ix9hel//eNQ2trn2SYExjYON1ccbeVFRUIN0wIYN1Qxe9TSqC4
	of8J8upIRQEkcwsNdrXkTivhV5/IPUQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797038132;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IlzTRQVwiMagM5ZK7RLi7DW7BtviWOgaA3CqH5B1/Ww=;
	b=DewVmJZ53PumgZW2ioifTCB6K0YV17iTTO7DRiXrI9HEWROBbZa70IYSzhEDj/K7AKIquS
	nPSkD4uOF/GdxOA9X2HfqyQ6rz3oOMC2l/QSu557zn5QjUbE5ddtqKZNbm7FOgdJcKyQW1
	HyahEoJf2R2vP1m214VZAGlT09c+UWA=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WaXPqszt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6F4F661E4C
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:15:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21D611F0156C
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:15:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797038131;
	bh=IlzTRQVwiMagM5ZK7RLi7DW7BtviWOgaA3CqH5B1/Ww=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WaXPqsztIskyknNNGmFTivGf3DH8sr1jBk0DDVVEaWvycXI3R3trsBjSEkie4jIkt
	 5YWEmYUxFEMssr221qQCHyGhycqngR8L3mKQdiP7fc5HuP3Zuq7Q8JWdnWYaflCI1K
	 343CrGVAI5cCVLDGfXzcXnbzl4sXetr2PcsNFACfoJpKwZNOJBSWto9p5eL/jwyprW
	 vFJsrZgpeMdjmuSNkrb3+O/ZXeQAJlLFC9TbVdgABmVt2UcTvoUImU+HFphSNsS9Z6
	 6qs/OlDf0fDcByO2kaRwC/rw30tHPEHu6xBf8KGQgd5ptykcORIl5HwpHReZxAQy3Y
	 sp95Ev9lDglcA==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c516a192844so199130866b.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:15:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGMaepIqNxrEvfet+r9wzaVnwKjLPuwmrij4Cf54Lu7cRLzkU56CH8NoOkdv5DSD9RcsK2wmU67uA==@kvack.org
X-Gm-Message-State: AB4q+uGQi2TXDgb49nBa70WItejvu/1vGah84pqPUPaWE334pCgMpNOl
	+jnKuPEl5J0ets8hjxKsiZUQR/ROyw+fudgfVOZwfjvw8efEsYYq4+PRHQj2lN4Q4K+NdgNmx5s
	7igbJynwkCHLjqhm0EoeL9/24fK9eSC4=
X-Received: by 2002:a17:907:d94:b0:c54:1824:8ee9 with SMTP id
 a640c23a62f3a-c55edb1aa34mr24329366b.14.1797038129997; Fri, 11 Dec 2026
 17:15:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210083855.482119-1-hui.zhu@linux.dev> <20261210113941.b2315ed4d0c5de07b380d50b@linux-foundation.org>
 <5DB37449-98A0-4755-A3E9-0BA487BED23C@linux.dev> <20261210192531.eab18d91d2400ef411dde389@linux-foundation.org>
In-Reply-To: <20261210192531.eab18d91d2400ef411dde389@linux-foundation.org>
From: Yosry Ahmed <yosry@kernel.org>
Date: Fri, 11 Dec 2026 17:15:17 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMkr5YFCXzJcK78uY+gakEsX4DSSOpaZOH=aefO9_sLqA@mail.gmail.com>
X-Gm-Features: Aa3M54pLf0VkCN7oRONkW7-ZvCTAxpnWc54VpxoBgudvnHJJnj7YPhKCAMpivzM
Message-ID: <CAO9r8zMkr5YFCXzJcK78uY+gakEsX4DSSOpaZOH=aefO9_sLqA@mail.gmail.com>
Subject: Re: [PATCH] Revert "mm: memcg: skip the RCU lock when the memcg is
 not dying"
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>, Hui Zhu <hui.zhu@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, Hui Zhu <zhuhui@kylinos.cn>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: wizwym5tou713w1hmu5rm149j4uj7inc
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B828C100012
X-HE-Tag: 1797038132-747775
X-HE-Meta: U2FsdGVkX187c3r081uYqxyL3fIlTWtpB0O5omoRNqooLKQ/aI7OADhYSPnYZ2F6GC4n5I9JNb58swNm3waJylnL0ugQN/C8aOwWfKCsKdhlo61OiCiFFgDhCb6FYiM0XuaMSmSLsRVcm0rqgnFljsb9eSD1qf7k15t1jSC84wsPBwocFdXsDah4NA8leorvdvw8eyEAa2AuHDiShRG5xOWUxXsA7AU4TcWS4pkGqxhn/jWrVgOxAjW+BH4K1BinDR+pzGjcvHgmIdWI8YUm+RUg3TuyeMm5vqGpPA04O8+NZDFuvT/wYwjHlUijg5EkKWPwzHw41k1MuCoHHCVJpUn3hFGE7hLCKpOqmyZYDeR+kqnF2QYMDKxEcOtrxHL9enlgrBTtM46VOD3JQMySL2yR7Vq6D9DDI1B9F0KE7yHx9hiCiNtdZYALb4E9k6zRk2Gite/VoxWZxI741+3Cvkk75afVoiapanrFY1Jgg6j89O1fnohmWncxSuy5GDv9L1ueujiZVlqtNTP/loMn4ZMlZKlLd8NH7rdaA4ct32+TyRq2bXTw2THAX/KPKtl4NF0aBfq9uYyd/bsjv1qLn8zg1ORf/nLPuzSEmATWMLjYIblt6z4+okvPEcZZ0rulAaldhhJvCPvlTiVqjWYdA/UrvP1bwNPncmELjEKq6XiC7+PolQ1MmacQ9kVJCXVlT7OlLN8n89I4scsM8HhZrEIVmJxQVUKz9YA1D8lfa+4nF2FbBu7mJtZr8v09NnrVwXl8QOJq/cmX5vgsk9FPYbqh+9t5l1O4kSr2j0YHqVL10inxUmFJUaupZQJPfMwtX8Hjf8tue1FaipBMBblZsLg377jVMcSTllhVHT0XpLhpOdSuJ9M6slAP8nuAhhhNbdy3NMkpg/OFoWj0llfWeA6uTVazH+sr0jhAmHxuUBcVUd1e+G2TS3muCFG6TIa8L8oBkvDeePwNiH39D3m
 JfC5vcg3
 b1ckrM5DIrDvF23/ymye9h07tKGvC+uiu29iC3TQKbvc1+VP0a5yYO0QQ50XowLwJCWBIJMp6dO5zxqlu36hnFIMyCoZXiVg+1kyRln4wHL0Nv7K3NiSy9dLREpudlHGTatFgl6+v6w8jy9K3uHCZVfg4B5DmTh/DDO3xfIuTyhTB5O04rF8vkpAktvMKImgdWRuyAifgbJ99tQTvqn3wpdQ1xRdAZgz/jYaFKbaFQKi+on31dQOdU+Sn6CoGhmPH/SwUgAFvYJerEv9P29UjDpAvyJOT/mu6a4VC0SjSj3jXbCMq93qE0+H47vRW/KzVQExQloKqOa2gHNBmE3f8JjZVSgGR+iSMu/zYhokFHad3KdaYbcG9kbjHhBW9DrB62jQMP5oX0lgeacrxyutIeUosw3JlqwIU8kEJQoyw0ut2XBTx3Ecm0mJjdLotCwAW4cFp7BjMVPB7ERy0bLzAvHatYe3n98v3g2TFNrZtk6UPc4GXatS3wLCynmXdqBk326fY8vYG+OQtTAf59o9Vf/89qNtKIabA2X7N9I+bZX3iwoDvk59s3s+Pp4SYvJndjtHiB6JTq4oyzsfDWGQnGolyG8iJFzmNjJankH1NmfZ7urEzKsyHw/eibnPg77GBdxpVwfiKFIL5OBmH39EEVT7UvO7yLcWZRANr1ZZhGJQ8IkghgXxXVCIYKusZ5RqW5ugMCAFDUKaGjdqN9C5AVD2zEfL6Pb29ZD3s9ozwLeWHtkozLnWsnViXZkOSGF2nhZErHKazOVDmJKLNAfl6nhnl0bx9uYnx5zDeh1Y4AXEGJd6dkbGpehf4uBOc0ZUneaeT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Here's what I queued:
>
> From: Hui Zhu <zhuhui@kylinos.cn>
> Subject: Revert "mm: memcg: skip the RCU lock when the memcg is not dying"
> Date: Thu, 10 Dec 2026 16:38:55 +0800
>
> This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.
>
> Commit 7c0a645068de ("mm: memcg: skip the RCU lock when the memcg is
> not dying") assumed that the RCU read lock is only needed for the walk
> from a dying memcg up to a non-dying ancestor, and skipped the RCU read
> lock when the memcg is not dying.
>
> The commit overlooked that the RCU read lock is required to guarantee
> that non-hierarchical stats are reparented and do not get lost. As a
> result, it broke the ordering between stat updates and reparenting.
>
> The sequence of memcg offlining is as follows:
>
>   1. Set CSS_DYING
>   2. Wait for RCU grace period
>   3. Do reparenting via mem_cgroup_css_offline()
>
> Paired with rcu_read_lock()/rcu_read_unlock() in the stat update path,
> this guarantees that either:
>
>   1) the updater sees CSS_DYING flag and redirects it to the first
>      non-dying ancestor, or
>
>   2) the update is applied to a memcg that may be dying, but if the
>      memcg dies in the meantime, RCU guarantees that the update
>      completes before reparenting, so it is reparented correctly.
>
> Without RCU, reparenting can complete between the dying check and the
> stat update, and the update is then lost in the dying memcg because its
> stats have already been moved to the parent.
>
> Revert the commit to ensure non-hierarchical stats do not get lost.
>
> [harry@kernel.org: redo changelog]
> Link: https://patch.msgid.link/20261210083855.482119-1-hui.zhu@linux.dev
> Fixes: 7c0a645068de ("mm: memcg: skip the RCU lock when the memcg is not dying")
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Reported-by: Muchun Song <muchun.song@linux.dev>
> Closes: https://sashiko.dev/#/bug/linux-af13cf54-9e88-4cbe-98b0-9232cb232a7a
> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
> Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
> Cc: Johannes Weiner <hannes@cmpxchg.org>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Roman Gushchin <roman.gushchin@linux.dev>
> Cc: <stable@vger.kernel.org>
>
>  mm/memcontrol.c |   14 --------------
>  1 file changed, 14 deletions(-)
>
> --- a/mm/memcontrol.c~revert-mm-memcg-skip-the-rcu-lock-when-the-memcg-is-not-dying
> +++ a/mm/memcontrol.c
> @@ -915,17 +915,6 @@ static long memcg_state_val_in_pages(int
>  static inline struct mem_cgroup *
>  get_non_dying_memcg_start(struct mem_cgroup *memcg, bool *rcu_locked)
>  {
> -       /*
> -        * Fast path: the caller holds a reference to @memcg, so reading
> -        * its CSS_DYING flag without the RCU lock is safe.  The RCU lock
> -        * is only needed to walk up to a non-dying ancestor, which
> -        * happens only while a memcg is actually being offlined.
> -        */
> -       if (!memcg_is_dying(memcg)) {
> -               *rcu_locked = false;
> -               return memcg;
> -       }
> -
>         rcu_read_lock();
>         *rcu_locked = true;

Do we still need to keep rcu_locked around?

>
> @@ -937,9 +926,6 @@ get_non_dying_memcg_start(struct mem_cgr
>
>  static inline void get_non_dying_memcg_end(bool rcu_locked)
>  {
> -       if (!rcu_locked)
> -               return;
> -
>         rcu_read_unlock();
>  }
>
> _
>
>

