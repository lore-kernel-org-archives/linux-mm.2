Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0F707606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ubtv7SOE
Received: by kanga.kvack.org (Postfix)
	id 2E0346B0681; Fri, 11 Dec 2026 02:56:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2B7AC6B0683; Fri, 11 Dec 2026 02:56:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1CD376B0684; Fri, 11 Dec 2026 02:56:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E9BEA6B0681
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:56:34 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id CA9A21A05E6
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:56:33 +0000 (UTC)
X-FDA: 85530945066.25.3AD45C8
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	by imf08.hostedemail.com (Postfix) with ESMTP id E111B160008
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:56:31 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Ubtv7SOE;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.52 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796975792;
	b=iEGi+WI0mhyr79K5i3TslBAwXCWYE5d2peLozEuOgafFcKZRHGQj82BKgrLlta9FuHi8ib
	xk5isuUQw5kd1p/GQYlNJEL/kvyObAiXhQwgkmBwIqpR6enQSt9X4LFWX7yW9lKhzxEUgy
	t8Dc6bSAIaV/8JuK6s2/m84E/69VovE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796975792;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nq9dnc16w35K9v+WYqXKVlcy7Q5uxdOpigc+b45d9UI=;
	b=NA1Kmq67VhXJ7Fy0HOYal/KKhl30uf/Qw5OfRC45h/Oc4YyNOUCwmbQVRBw2b3NWGOOvEg
	FVEaZmYaIVxXTZDMDEAbQUttPWLf4CnjVeS0h+cuVHJQ5PgCH4v+gpoEdpETzdYNdIfpM2
	k9yCiCAgC7+4fT3SMgWffLHI3Tst5Wk=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Ubtv7SOE;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.52 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso5039785e9.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796975790; x=1797580590; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nq9dnc16w35K9v+WYqXKVlcy7Q5uxdOpigc+b45d9UI=;
        b=Ubtv7SOEWReHN+iZ7S53VAmLq6RedSIy6gxy8MdscLQShfIcKLRdzhB/gx0Vqe4qFc
         ossdKLuqMx9WTK1y/nntC8gUKE6ZI460tOK+gnWAZDyAGjwl1aXZnj6RnsQBJMR6PMvW
         7zYGW+FM1vUHTAAiNdT5Gl7kElZ7hXBMj95YnFDPomAVz9LclGfayRLImn8C+uFB6DkS
         328VCjT2z/J1CtHx+2RnNlw58UpkUGiEOvBNNgrufUOiEud1K0GB4rLM+BPokPKcAcTo
         +VFkLvmR/WLL9JaxgQxOGsD2B1E07/opIfQh3E6qiP6ZfCPSm3BwFopnARxHZFWhFJa4
         igQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975790; x=1797580590;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nq9dnc16w35K9v+WYqXKVlcy7Q5uxdOpigc+b45d9UI=;
        b=Mq3zVll6YrfcHzVs2a9Keq5UuXw+xBS+2Xe77nE+VpBcFgdYrH1wArDqPXEeQ9Ig0X
         levgmnxUrKvV4olKWEa/P5I2Jtkih6Lv4X4g4T4ZxbjCmTZy50+UuSkaadQnjFDAOYZN
         jZqY3MWbhArEBKZ1a/2LhYx8KPZPyenmphaXiSimJRDo6yx+zTtWLSpFZv6XzjO+2eVQ
         XJBu4bHWiI3ODMjozpwBpq15kqfehW9pzvYufVvTeu0zKTrGxKJ+vrqLpm0ju9l3nZgb
         ep7Oo26UZ5x2Pyygqj9r2jqN+myeyd0nsE0sK72MY7bbJGu7d70yowE2nYfBbpFydSgR
         KQLA==
X-Forwarded-Encrypted: i=1; AL+hErG8IKnAENZu4OlgAfZOGEiGSWJe7EwRInJ2R9wAsx2WnljPtO0OYeUp3goCMM+43zfnpHHt1ES7IA==@kvack.org
X-Gm-Message-State: APuU4Z/UJk1wyAqAIqJH86v5jfy/F21I64c/DlMWihL8YLSvAa+oTYqq
	buoSleP8XMqB+nxXBPTdzGGh8shhgDsNlK+B0X7Suk7aOFwPfKaxBM6d
X-Gm-Gg: AZFdTZeoSBpY24MW0U5do9nChEn3GwrTA2UnHBug5aD8CsYu0upQOb9T+LxJWjxcVDI
	/Qfvq97Y+aRpgXG/6zhJn6XyuMMYRXHuyu9tC8DnuVfrHTkTdqIpXjrdlORyMFu9buon3+u3/R0
	fLWCMiZRG5JWxm2DgiEHqfPjVpWUap07Jt004I/aJIQUUQpOQvDpPJOUWzyvz+py3vun86lb0wK
	wxhV3WVXttaAdQtTHIizQsPO400PEa0Ydanxb9LifPoVb/9vEMzNQPcxDIfZqWqrrkLcMJpGm6H
	BwWpdcSbjKgHDgWe0Ea9yurqgBBSbXmXGa9caTDm7WpakaRYaX0ndR30BTqrQfKlhz2WuEylqJn
	DnLdROcIVAgOltli/KZuDIyujMsktQyBJ4GaJyScuOVhsNzwRQBZW6Vf+bQktSsooWCiHTe3SWs
	n6HNNcJ1VJBQvs7xItIm6l+cRiayIw7aMSM/ai5/DM5ueqGxLRmxnPDND4RThb7IzTMAdnaGtO3
	RBE4eZG6HHCD+Y8ZB8n6DIRiltoeCSa2RbcwdOY4pCw5HVnQzWFR47LLt4K6Q76MiuOyqRng6FK
	a+LxgFHETvkkFDVBVVW6dn3pEXOQVNsdjcaZYUK8qdBZa2+iWeSpbpp1
X-Received: by 2002:a05:600c:19d4:b0:4bc:25d4:b8d7 with SMTP id 5b1f17b1804b1-4bc27be0f8emr29720895e9.29.1796975790334;
        Thu, 10 Dec 2026 23:56:30 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm29261055e9.0.2026.12.10.23.56.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 23:56:29 -0800 (PST)
Message-ID: <14c11036-e2c8-4fc4-8e80-eae8ef710511@gmail.com>
Date: Fri, 11 Dec 2026 08:56:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/memory: don't let apply_to_page_range() get any more
 users
To: Chris Down <chris@chrisdown.name>,
 Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Liam R. Howlett (Google)" <liam@infradead.org>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin
 <tursulin@ursulin.net>, intel-gfx@lists.freedesktop.org,
 Juergen Gross <jgross@suse.com>, Stefano Stabellini
 <sstabellini@kernel.org>, xen-devel@lists.xenproject.org,
 Peter Zijlstra <peterz@infradead.org>, Christoph Hellwig <hch@lst.de>,
 kernel-team@meta.com
References: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E111B160008
X-Stat-Signature: qy68fjo7mdib69gqmqsknpj1ikigz7i1
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796975791-734171
X-HE-Meta: U2FsdGVkX18pHE5Gwp4RHoxT3teLO1S+l3FTVYaAulicI6w86b8AzkrjQuE+o/ydIKTOWLkWwZw4tFzpKDn/xcCpr3ghLxm8sBDDl3AqCnscJI7Jz+cDhAi6lyiE/yxAjXTC1NB0n61MpfOtgW4RpbAlunR8VrmPHSPfh3juf0g6r52subTEjHC8tXlcnPILCO4T1U8pRzy/p9hCA+SddGOHAM9VN346Jt3OtmhAdGFCMNxeQYjVPzJoHiNI8/P/s71vvglfr0Z1131g0XNJkBzme+1s2OaqjG2vFFiGYFlvu+sO0L9ziRJuZkEoYVN118QdMtJ6OswAI0kqlpC5v6llUCNyuBGDIhJH6PqrGgY6FB+XuY0CbaWBL4u0k1/zHPpnD45OjB84uW12fi05a+j5S2bZI8meyRwZ9dt1y7MH/DM+bR/JfssoBpwyuaCIyTjIrXQc5zjdxs/GFOpXdEYZiAWGAhwHqskthI2xXMoynWwcM7DolLS/mlx8URy0tIN/E4YHMGQAyvsIGVdohMJqhK0oGp5f7c2wTnz8w/+HiFIisT8/F3UWfC8miwuiYSb1lHCgiawqVuCXG1HzEH3Nh4ktO69cVvMv0HX+TYnM/y+8X8SgG4cSSJO1izX522ZpC7Ell/3wbHmlPMGLbrAuLixNEE0PUBDCZbUHfQFTJp8k8Sm+PCYVD4jLyE9hQB+HrUAsZobX37H7kc4bB/OEw6F1/LHi0zE4VHO7w1xAVq9lGDP1xN1mCQlvVPapC98wlRLS6za9ga7e3ss2HRMqus4YkNRHVSf+OD4yCGnR7FKYLZ06amdVPW0L3ag5WWWPyCyHDN9uwgVXGBFXhCv4Q8XtuJxPPjqwc7B8n2KIgnEElK6qEp4nXuzliYe5nzXa/mnO7SdzKd/4dX8xWfkDQl9Q5prKmOw8gN5GaDsLpGSVOiAvu0KpFu01ZhNDWnbB4D1sDRVT0hs5DZy
 7uvG5fi1
 Ol+xg3fjTQUpmxdKJI0BdnQqe2KyPHkag5uLpGHBj3+H3VDmcMT0rL3AqG9gm5BP2ZyhpPDWXbuqnE3k9LcoiHJo7K/i6UvR8UdaZN3iOYviEa/kbZHge7Dwxly09c7JOkdXSgbbBehxG+hGQ9DHQuskaqPrudYup3p+K3hc7ayf5mSr9NXSkSBa0Bgkzyqz8ktatzcvJS/w53NnzBpmZIjSvFIbPaBYGndahGBufYnKKO1TfjwXjen16KuBaod8q2v8Cft9PzE+MchkMrW//zryDlXT1fSLVO+b2S1kzBLtY4Ub5/Kpko9zD/ySDES6k1VqiEwvHplH+xj8MIBisEtUoKiz4anwM6b86BL74W9n7fDg0Dhsv0q97zP5ZBjFGP92PSp2KzqGmmG7XGELJyhb0Q0UwXr5/stKRrpLIhhQ1ymaVBOBSyg6QxdFifIfUK/ifdMHQqNfYUsQr7QQATTMV0fCs5Njdw3c/q54VrzIC8nvI212Efm+obj9LEfHhIWRZY+qcPfBGTmveO7rXClzRzCB3SFEwmKpFSwUqKioL2jRhi6mGiTEDtyZWK4HzJkvrxgXsN3pw3JLb2/BmXAAN5n+JoksGJMeARgsO3PJwzM9T7bKG1gwHwbVZPy9/vNFgL2OgMoJbWQ+Kihd5O+t9kDXlwNuQiABdSIU+LbCervO12J+SipEvZ6vH5i46qPuf4JSMrcDS8RR0MrVpH9B7f6WFgMzSgOhp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 5:38 AM, Chris Down wrote:
> apply_to_page_range() lets a driver write user PTEs directly without any
> of the checks which vmf_insert_pfn() and friends do. Drivers should
> absolutely not be (ab)using it.
> 
> Unexporting it needs longer term discussion about what to do with i915,
> gntdev, and privcmd, but for now let's make sure the tumour cannot grow
> any further in the interim.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

