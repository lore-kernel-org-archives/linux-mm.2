Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 07BE8606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 22:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nz56ur+Y
Received: by kanga.kvack.org (Postfix)
	id 248E56B09AB; Thu, 10 Dec 2026 17:27:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 220706B09AD; Thu, 10 Dec 2026 17:27:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 15D086B09AE; Thu, 10 Dec 2026 17:27:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E7BAF6B09AB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:27:44 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 4BDB4160859
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:27:44 +0000 (UTC)
X-FDA: 85529511648.10.203A975
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 657A24000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:27:42 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nz56ur+Y;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796941662;
	b=6ezGvncX4jMBNIMAQtbeS2ygTMk1Tq2PLXK42CYOiQi5G6IV0vvImbC/DLWSoBmQTytwt6
	bmVHQh2W/mISqKfYrh6EoCANRD8hCdi0KySu2ph1ufuDKWJOq8pqBT1CYFrOASJQGHQfqY
	AhRUbnCLidXy1W+VUQe6Ud6HRLsX8U8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796941662;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cIB5JXwNCNnjYNw0sgBNgXmP4S/Q7YZ4BrZ6+YlZyzY=;
	b=e+Cmg33UxZhwfh/sjZgh07VP0xrosezf04Vyt9GRCU95/i7UqhQP+gVLq0qeOfGSmUWz44
	5WodCjclJ9fWF+DzhIAxjVQodvM1DQxgmSCjGNDJwj/ZdXdtFAfSG4jSdWOxhOhRocHj5m
	oaUXEB+yrBvrhoZ8xP+HpshNRPwRqYQ=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nz56ur+Y;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E537B60087
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:27:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CAAC1F0092B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:27:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941661;
	bh=cIB5JXwNCNnjYNw0sgBNgXmP4S/Q7YZ4BrZ6+YlZyzY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nz56ur+YObzOmK+NpvC2yTFNcLWt+oIf661jLqFeyE69w4oYpXKSyAlpXgDgcA2DL
	 8y0DP8C0TEjZgQmUyGyWvYfk7Miu7rjHHjB88J2BdpeUuiTS8fg+rgfdPp0G7UYzEb
	 AAGYz4576f4YCEY9MkQsoKKkwTY5DOyWhQkDevt1SyEbPsJkRzHCry1O/dRlAH76Yo
	 fYtyb1/vnr5oERaFfsQmMJKC2JPYieRTtdMWCkGzQGweikCgqGeUOpMAMRnjXKFBE1
	 +q9lV8fOLy+Fcfsk4vftfEK50j5ENgJZF3s30S1VAADOrSV/JvbiUVHIRng39MV9bc
	 x2rUAHZ4OWj5w==
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94a7abed56aso31733585a.2
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:27:41 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHR8kHGN8Dwn8nwi1CLNYXi29n2nCwY21qHhkIm2oO9s6bQWyfNJT+NCWTR/uL7r3kUupuFPNsf7g==@kvack.org
X-Gm-Message-State: APuU4Z9P+UNJ6snBF1mLDfQ6lej3jUa0yhJju5yOSTJo/80fzWcnrCPG
	BaZcHeP7DHdoHQqD3a4JUOAiHtP9IJbscypaO7+ItAOaNBX3k03PNGO8u+6KMuLzIzC/QO7VmKN
	PfMLj37TQ+T/3I99hv/AMv8vcqD6RGXE=
X-Received: by 2002:a05:620a:3725:b0:949:6d95:f63d with SMTP id
 af79cd13be357-94ae6df5ef1mr88859085a.25.1796941660985; Thu, 10 Dec 2026
 14:27:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209143133.4163015-1-liuxiang.277@bytedance.com> <20261209143356.4174114-1-liuxiang.277@bytedance.com>
In-Reply-To: <20261209143356.4174114-1-liuxiang.277@bytedance.com>
From: Barry Song <baohua@kernel.org>
Date: Fri, 11 Dec 2026 06:27:29 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yBw1x3F4CeM5Lj7c_VP3YSq+g8hEgrxf3t_kRHDnBGvg@mail.gmail.com>
X-Gm-Features: Aa3M54ppHQxiQNHN5kTKOVeTm7d-GmSBOvYRWdyDeFArUPqBbKywPRC2ZK83CGA
Message-ID: <CAGsJ_4yBw1x3F4CeM5Lj7c_VP3YSq+g8hEgrxf3t_kRHDnBGvg@mail.gmail.com>
Subject: Re: [PATCH 3/3] mm/mglru: clean up redundant set_initial_priority()
 and max_zone
To: Xiang Liu <liuxiang.277@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Bo Zhang <zhangbo56@xiaomi.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Yu Zhao <yuzhao@google.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: fzskozi4yahjc9bo9b54sf4hcaaj5shf
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 657A24000F
X-HE-Tag: 1796941662-114037
X-HE-Meta: U2FsdGVkX18OHxAnoWOKZgdZVgVVi8g7j4xaZX/YZMlmx7ffhGQLorutjGDFw7rANc8SyMDKlnCaoaMFmaNaLEXU3i8yVEJ9T+5J4GpTYP+YogwHt/RJwtxfb8XUQdeibmjBnwMCXFGJaeeCUAniB7/NzttSSurfGVZGmwAlnABNkJA0ediKpK1c6IHaFIqk6bRvnr+0pgoGt5qP5Tea82YeJfE+XdrEQpFQ5xgb7rOgL9j2dgQE67EOZc7WNCNQSdZ3kMfdBbiWsN3MRfnCRnOHOyzjSJ4tmDz3wu4iIz4G1r83tjcKa7NFapTNOZVf8dIieraelB1MIGNMzUpyKHereB5gjLn4+F+Y6tkXt+MQxC+YrwfOe/rjzuKvK8htZeM95yJM1zgVZRGVDZd4zJwPaNm07PJZ9Cq8dmkYs6H2+j7ShODjeTilOH6YrNO9+1VVSHmSatV5jDQymXWHyCxabjyIWBTygmH2uuunSdLNsirwliLJTACPYACgPc9kOxL1/FqiaGfYIHXezNuRUPqGAOAU/VNeUk0kh69m5B6WSKi5o5x0wEy4mRAReN+ye4YlqVmvyB8c+M0CxOnxjlCkZaYcKc10BkWwSSE/qGq02BOPHgIxcCoZiIUF/kdOnS1Bv7qJBAuZf/Hjt+1Bf4OIA8hlGHtHJKFDST+Wlp+acQUUqOk+dWDgoMBXXGEVE/egxDDoJ+6E3EOYJA5/vX57wjc9UGcEM7A1S5RbCdu1x83OhyL0YYc/KNJ//fJtEbtyB6brirHRwPyUm7c1BeBaBMCYDbtzJNJZ3J6Xzouzhi1UQJBAoVC5rCqincLvSvoi6GIwot59Cp2c+ddsKMHuoZGY7RAIT6lstBKwWuwU4LGqIYXuMPn+TpcClWl71BCGxU6xvU8jKaUlrGNNrXuHSMQ8Yc+FybIKVt8AM2cS15SGglWWdFW10Ao8HGAtl6XKkE/CR9qbggaPGCu
 NdR4Ztb+
 BiRYAE+rXZIGpfcYaP5QNAcOd5jX5WfO38HKT3CcfnVuwDpDs1aE5Hbr6MB3xHOCiLqFUbBPaXJpah5npwaBY65pUyLZ/giepEdnmEnZ0+8hULZjyDDKEM/ub80m8u9gaRBbjo/QIYBdATqjRbJdYrnFMKP/8bniDrlls+q/enuhds3gkfuxXLLLACeZyNjQAgK9BmKZ6SVD6PNe3yiBgyYM10/NwSEv3kh1UfoxMb61REOSVNJYuqN4JfyOE2+p1Sp6eOv7HCHLrF3BuZORBJ8lgtg7XlAXfsWN6MSNbsnYq2l2zpO9NoScLHY2YTAhhsS6LtcjwsxrVULnfGlboo8qJJfyH1lZZzxe4jiQm7LhlUESUVksQtd4vR9uXr7zstqAfmk7JIpKgzxZKV8uW+4fvNPAtMuVIhPYvwL9+2DG9yvRTpnC0i+J91zss1bTDjVtWndRE1mys+pWCA6qeFYUZb33IuO+iCZAiqpm2RmiZbAlzYDs578xN3FNzw/WcI/3/wroBcXAZ4JY+OZzHNB10kiLoivQpzDp/UYs/Ptw8BlN6gs3QI1E+GWxaZgfxEb5wc+NBfgw5bB2CmH/vxc04EC3zX/DVviKUqGpDO9U3/Mc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 10:34=E2=80=AFPM Xiang Liu <liuxiang.277@bytedance.c=
om> wrote:
>
> Now that lru_gen_age_node() checks the summed expired evictable size
> against the priority-independent MIN_LRU_BATCH threshold instead of
> calling lruvec_is_sizable(), two pieces of code are no longer needed:
>
> 1. set_initial_priority(pgdat, sc) in lru_gen_age_node(): commit
>    30d77b7eef01 ("mm/mglru: fix ineffective protection calculation")
>    added this call so that lruvec_is_sizable() would see an adjusted
>    sc->priority on the first pass.  In practice it was already a no-op
>    on the first pass because balance_pgdat() calls kswapd_age_node()
>    before kswapd_shrink_node() initializes sc->nr_to_reclaim (leaving
>    sc->nr_to_reclaim < MIN_LRU_BATCH).  With lru_gen_age_node() no
>    longer reading sc->priority, drop the redundant call;
>    lru_gen_shrink_node() still calls set_initial_priority() before
>    shrinking.
>
> 2. The max_zone parameter of lruvec_is_sizable(): shrink_one() is now
>    its sole caller and always passes sc->reclaim_idx + 1.  Drop the
>    parameter and pass sc->reclaim_idx + 1 directly inside
>    lruvec_is_sizable().
>
> No functional change intended.
>
> Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>
> ---

This one looks fine, but I guess you'll need to rebase it once
you revise patch 2. I'd suggest swapping patches 2 and 3 to
avoid unnecessary churn.

Thanks,
Barry

