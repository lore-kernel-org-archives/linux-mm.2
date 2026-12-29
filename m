Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5051B606A335
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 21:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZiU9e7Jd
Received: by kanga.kvack.org (Postfix)
	id 3511C6B00EF; Tue, 29 Dec 2026 16:52:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3015F6B05B0; Tue, 29 Dec 2026 16:52:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 216FE6B05B1; Tue, 29 Dec 2026 16:52:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E58D16B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:52:41 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id BAD4740504
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 21:52:39 +0000 (UTC)
X-FDA: 85598370438.24.ED110DD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id D8C5F120014
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 21:52:37 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZiU9e7Jd;
	spf=pass (imf29.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798581158;
	b=MhnDnhXDJflnWLmXFOq+Kn6rIqeKmNySeXw3csroTJipUJ3zMXkHTLYo1hS4c1qA47U7lV
	UUJuimkmzMuPC1aRGF9vkQeQA2rG8NZBbq+bPcIu2b2nJZZRnBWXnnTiqa0j2qOeRZJVOG
	7Q03Qf7eU52f8z1TZHaN4t4iGkgTNkw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798581158;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WVBGHY9b0lLQUAv/RJspFdgBgoD/2CJGTVf622VjetA=;
	b=UrxAvv241VhUCb99avfWG5BivjrHJGypEfU7YNHPKl1yY3yNH8u2mZFFaSq6iUP0gVvGIX
	nOT3CH2AIHC9JWfhwVmbohOMEg0EeX6i+0uH8fOQKxzL2lW3GTWgc9n+T5r6CWRO9DKcJc
	HkBk4h37NyNJThTd5GYZYU0eTIIJIoA=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZiU9e7Jd;
	spf=pass (imf29.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5EAB5445DF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 21:52:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 425821F000DD
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 21:52:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798581156;
	bh=WVBGHY9b0lLQUAv/RJspFdgBgoD/2CJGTVf622VjetA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZiU9e7Jdcj645XZyKeJWvuH0fODEg/syfdo/HDv4+ju9FoOwPUN/itnpWCI5sP4Lz
	 LyK9kfjG25WmCXTUMwNRGJUPGlnBYfGwqHtrolAehHXxd+vYFMQTM1BjkxUVMGZAx7
	 6hhbjWWi0AOvEQu+AP+PSMU335YGQqHPH9595XGjOmXFByrcrp/NfSQxM4RYcm22Fi
	 ztcqck5HD8x4Rf0vGcVwFVitBER6omj5RIAFXe+iclnN6IRTuXogCdsp83c+9Ous4S
	 xSYP7cDNmly8Xcy8L2ruZNTF/C2RtAGxUZaHj0UfKhAGSMYwQS7T5h81Kxs87ZvFCI
	 2NHU0My0on6XA==
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-952a565e2b2so453050685a.1
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 13:52:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHg0xNg8xBJL6OKMA7MYc5aWzivrf+8AGolynekWynOG1t1ydpCIeVyzruRiAqFG714BHkvTGixww==@kvack.org
X-Gm-Message-State: AB4q+uF7eI06457S/NEkn8ajkv8hPG8kZdDxMzgWO6t0NAF9zWIx+5XP
	lEd+tusbg7t18QETxXYsB5UMIlMC8j20jxaNckn0UKGH1wZyeX1kjyZR6kxX2rWA/GQYJCDlE5I
	YC7u4MDqOf9yGgySBQbWyhffpl6c34AA=
X-Received: by 2002:a05:620a:489a:b0:953:6409:3e0d with SMTP id
 af79cd13be357-9562d93af6bmr4419510085a.36.1798581155617; Tue, 29 Dec 2026
 13:52:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227101357.990838-1-liuxiang.277@bytedance.com>
 <CAGsJ_4yyy+8fhnujfsHJffwSJKqTKL66Gxe1KfwgSDxzpS28OA@mail.gmail.com> <20261229165735.1336595-1-liuxiang.277@bytedance.com>
In-Reply-To: <20261229165735.1336595-1-liuxiang.277@bytedance.com>
From: Barry Song <baohua@kernel.org>
Date: Wed, 30 Dec 2026 05:52:24 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zTM_c4y8y0GwFLtMbo1-gGu7DBJM5QuMLp_1DtGSeRjA@mail.gmail.com>
X-Gm-Features: Aa3M54oEEMXnsIovAt2XPa32yubJDK-BuIt9quwP8HrY_xThCgOvB8StpSwhh4g
Message-ID: <CAGsJ_4zTM_c4y8y0GwFLtMbo1-gGu7DBJM5QuMLp_1DtGSeRjA@mail.gmail.com>
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
To: Xiang Liu <liuxiang.277@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Ridong Chen <ridong.chen@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: D8C5F120014
X-Rspam-User:
X-Stat-Signature: nab6hxz75oreehq3rap9uieqeb3e8bgp
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798581157-970365
X-HE-Meta: U2FsdGVkX1+36r7Fja1fzdqOoKl9tsEPzbE/2+yBdXI0SEr3nOZdN5fTFvFaoUYK4BtnQNdMd52vpBELsTC9W96GURHHfCFbpl/Aaw/6dJ1J/28XOI/M0U/rpoxe66uHSDfxH2k2iiwe94VWk+f8DDYyLvkwRAK87qySOARtI9PJvhR220q22++ROI7HWWRgRuhIpLtYINhdco/sWH9A7uwISRe8Jp5ieNH6JyetlomSEzH8LbhZ1yt5fpzLLtl6CCa/cUHcjen5zhZjfrgLrRvNTWLr9JFrTCsWIe7uG8oD0ytNvrZPjiuns7X5JTpCBVSJ+2lU/O9EhiXuEAaBLZuxLV2TQkMaS+OrBkGx8Xur6Ed5nuQwyW3/bOg5od1NM6zToJs8JrDIzgvxFoOYmu4Mp01c5+VrnKBgOYRA0eWZC8VxccHF/f8eut2iqMHSSnnpRX5a6FGJXanRDU4IqdHuOIrK5xkk3HFtXd9uEgy2TdKjFwxIn9OsCk1pdTOCLUgZokZpPtooAY8KqkNhYUyqywWkRMhJmvBXksaVGg9LC5/Nv3AiEHZ7gjwJEZiq3lf8TEDrwoI4R0R/p5KtZaQjeztWmuVo2zaor3DwZX5ZTyukJlvgrrl9wHU977gLl7IHoIAdP1FTtb+nMmSoGXOy68eUBDVLeV+jaYFn26gJtuiPXMs7RjYuo+RvUb6n+/CY41b+RYrD434ScPNoIUxm/g1pm/weYFENR5CZQ85y3IqojwSS5YIZq2ivmj2dC6yOuNE6sk2dEM5Cg82MBf5pzMT5MxEF5GiriLZlADOqWgWO0CipRaA5vD0z6U+ktvLlrJPng/5zgY+GFlMPLj1TDs+s4y/rnnH79k5s4k7BJep4ypLZhZq3HVooIiQKmtX1mG2Je9rUZ95IqjAkicnPTJn9owc93tffJtRfPMcVb2aFiFYsoNajogFMHOVLO0mDQFOJoe51edTf5Ip
 /0Ed77EP
 oD0ufR0C3BWL9RFA4UezGmCl16aArtgub9wto0YK8Nibaslg/BXkYzVeIaYikRwi39nT0snosJl+WSCzgTAynAoIeJyIljXfJG8cg9N5wkuGsH8avWiuN9N+D5M7j3I3SklU1nv84wxWUZCoY/67SGmOx/7zRK+RlMyz/EPgbH6LpFkAyTEEoSm7YfOUYniLnrb8PwOilu0TA26Vo1H3xS+dXA40cJudCHwdIK2ipIIFeV/3i6ZgkXXzZsp0hzTUsqQXW+32WEZqGdqV8Y6Ion1KDYxmXJUwzd5vplK+iZjam6XouuQCJoi4cAy37dU8Nc4KStXdQqsdWi7sZhRJcMsJxG21BYZUAV4EPVq9RY62SEvcZYBo+BQnN8xvlJLNHvpoHbktjdBELyJ9mpvAktCfWvz5kQzB/XXhLfd4p5XSYvawECTLjy5AFC0fhWGJoJY5bUqwuWF5ULc6ZpQzBZgxKbLX0sNnhZ+LPDzSWSFhvoQAbgQUzDOSe2ikQiFzz4DWPk6eYC7eexuA4ssWQvvy29/RJtYjxF/9yDWW7NBnFI74rb1eFMLqop61lokqWVcq8o1r6qGmz1tY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 12:59=E2=80=AFAM Xiang Liu <liuxiang.277@bytedance.=
com> wrote:

[...]

>
> For now, I'll focus on verifying the locked-folio case on MGLRU and
> follow up with a separate patch to restore !folio_test_locked(folio)
> first (while keeping in mind not to copy classic LRU's
> !folio_test_referenced() check, since MGLRU uses PG_referenced as bit 0
> of folio_lru_refs()).  I can look into the extra-reference cases
> separately once I've studied them further.

Thanks very much for the detailed investigation! That makes a lot
of sense to me.

I agree that it would be good to address the locked-folio case
first and look into the extra-reference cases separately.

There might be another related case as well. I posted an RFC
patch a while ago:

https://lore.kernel.org/linux-mm/20261003054216.9155-1-baohua@kernel.org/

I ran out of time and didn't get a chance to follow up on it.
Perhaps we could revive it together if you're interested.

Thanks,
Barry

