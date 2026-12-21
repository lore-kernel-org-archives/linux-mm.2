Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D6DB606A33E
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 14:42:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HXayWg3u
Received: by kanga.kvack.org (Postfix)
	id 675F16B05B3; Mon, 21 Dec 2026 09:42:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 64D826B05B4; Mon, 21 Dec 2026 09:42:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 53C0A6B05B5; Mon, 21 Dec 2026 09:42:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2B7F86B05B3
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:42:56 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 644651A1503
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:42:55 +0000 (UTC)
X-FDA: 85568257110.18.A7D1FA9
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	by imf06.hostedemail.com (Postfix) with ESMTP id 737EC180011
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:42:53 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=HXayWg3u;
	spf=pass (imf06.hostedemail.com: domain of chris@chrisdown.name designates 209.85.208.54 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797864173;
	b=kS4IX2vP7MmT8mdd4onJFAZ9zGnTZtrN2Ky507kbTWsaWwiPSRBrtb5sELxmlZRvg9T0Cx
	vgO1SJ+CAZ6EQzOs3U/baX3YcwBz/bYVxQlTymC2+QTO+JZUrLZqPoLMid2yOvvsP+cAK9
	Ds6dV5B1AXGUURhPH3lz6hCA/onVl3Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797864173;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=w1ubmYM3jSm1b4ASFxH2lpVPQqscivkjupdYZULuTiY=;
	b=7A5LQLNSXoGdFYmVbgvL3QOUH8XwK2EZnwRGKIHobHaVs8qhp96ahDC8rj6tiuA+Ykwdkg
	EY0/OYPnZQbssy22EOAQHllrFRXZj+TVc0QXYiHohaPTdG53/BM033VWwB17hD1SQkFvCD
	nmM2LzCJeeEdfrl4FCn09rW+2oeY8rU=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=HXayWg3u;
	spf=pass (imf06.hostedemail.com: domain of chris@chrisdown.name designates 209.85.208.54 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so5315448a12.3
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:42:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797864172; x=1798468972; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=w1ubmYM3jSm1b4ASFxH2lpVPQqscivkjupdYZULuTiY=;
        b=HXayWg3u3vE0ExschR6sCxrwhYHFQXiI58iDtpea2hgaDrcVk/HgglMph8/MHPXA8u
         ZhbKtzNK0Uz9ezbhUG3bZcywP3055HxYdilcbYerZrJomnEDCaRw294pRF9Zrd5EgRa0
         0CWogWBUSrJPwHbbz/7Ooti+juNrIlOf7m6xg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864172; x=1798468972;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w1ubmYM3jSm1b4ASFxH2lpVPQqscivkjupdYZULuTiY=;
        b=doU+Pt9uxkVguAGGc+uf92AyiSKauBUDRoW/VRtxUh3a02/M3k9Qa0p9kXvvnW7ww+
         WEQeJNBhjUcPK0hFBMDBEBwZWSRdAWxXZ3kYHUzhJbJxdw603/k9NsIApAmjZpzpn/TH
         7TmH0d8tzoDYAGyTNWkvf4u7bEE5yxIgw0Rm815JgWsrgUhKHeM7YA444muiw3Y8mMT2
         R/fFpQ2GIBuiTG0Vn6/0919HtYuD0WusU5lwaY+/7h814ESJKAM0kMVFhpSH2yULmzlY
         cvI+TFaw6vtCAUuQ+Adg4rHKYlRUQBDtnfgnKEgozdbHDiyN2G01qdN8lVINkmhG6ntd
         8JdQ==
X-Forwarded-Encrypted: i=1; AL+hErEOl8lNh8TwrM2NnuBK0CwGV/ZOnBOiM+2So1xnwqtQKEsRs0HglXiRfpRLWpHSvXRHA4chEhKcKw==@kvack.org
X-Gm-Message-State: AB4q+uFyd5u8ApAdQTgdpkm4g0RB8FFu02XXkN4eFuJ9BADU9pEWXU7O
	abfsUm247i+a5tJUCS2dmbfouXcZcHcEe1WceLzylHxzvIeduB9bfWHZPwiPb4rynic=
X-Gm-Gg: AZFdTZc45VC0MxxZ50l2xOmjROaJ8lVsGQmFdtHKMWBmqEPJD5eZQ+64O4ny2jbo/NC
	HWUcQAcualUYmLb5Hp7/ju+2FMS42n9D/boVLd3AT0O/t2eesQgRymcnpPkFsTBTsW99Vpz334z
	ti6EIiJ+nfnVvsTJ9UWpdupNefzwcg0klcIvO30mEoc0ffLPfDtTgXgnO8jydB1qBHi4GCkhYnv
	KLalOzbPBR1VCYLc72qq/nmBzm/W581K80BL0FOGvZYmi2s4QCxnvLzDtGdo4or3QAg0SbVTXAa
	2oLoROHrhBn8M4gdNmp7EBNgbc3yY399N5JEY5Lwp0A0PoeNl6cGFspvOMG1YI5/SxIYpMMQqW+
	+KqVgTqd1U3oQ2lylDWDr+2wiovhCTGpaNXEjvItjw/izIp37a9IDDvsuVvk8gbrRiIfDweAY3b
	dK0Xi+337l81tJjpYh3523qI9grJsB9TIVUlbMf1LDE4QcIMZ97tnOhzDUU8oFV8fCneIDRnXyx
	NpxOZzchih+bBYIn4rvHlLsZkrqS8EJr/4FrvjEL0WyCSeZ+wRidSFZ79Ix+HUmLX5rWRq5tIob
	EgFKdxeVtYAR94gKZTFztKC5SrX43JX+bp5s1MJYCV2yFtrcv9Bw2AJjnT8Zt8u2CnGbPl4sdb3
	YLfvkKyTWgoPjoEHJ7PCV7eYtGkC58/y6tz9nNSjUAb6Cssa1xF7eIxS6lVqIwibQYS7y04hFO3
	5LGzyc7hOhlTNV03nNjJXio8Py9FlyQ8ylTssBcGWDuSMnTyIzhkurVG7OM8EHD9PjyVg9eU4Bg
	8+rl3l87g==
X-Received: by 2002:a05:6402:2353:b0:6d2:48df:b916 with SMTP id 4fb4d7f45d1cf-6d248dfba98mr260728a12.9.1797864172001;
        Mon, 21 Dec 2026 06:42:52 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm1284935a12.30.2026.12.21.06.42.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:42:50 -0800 (PST)
Date: Mon, 21 Dec 2026 14:42:48 +0000
From: Chris Down <chris@chrisdown.name>
To: Ridong Chen <ridong.chen@linux.dev>
Cc: Barry Song <baohua@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, David Stevens <stevensd@google.com>,
	Thomas Andersson <thomas.andersson@gmail.com>,
	Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
Subject: Re: [PATCH 1/2] mm/mglru: actually full walk on memcg_full_walk
Message-ID: <ayk66Bo09lQyS-Qn@chrisdown.name>
References: <cover.1797540904.git.chris@chrisdown.name>
 <aecb4711f69942b318211b87becbd12accf42f87.1797540904.git.chris@chrisdown.name>
 <CAGsJ_4y_5wLjg9EXB4_K69R_r_Xz+HjvGQQ+LgiZ5ijNiErzRg@mail.gmail.com>
 <1fcab34b-589f-4ad3-97b0-d2f71c1a24e9@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1fcab34b-589f-4ad3-97b0-d2f71c1a24e9@linux.dev>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 737EC180011
X-Rspam-User:
X-Stat-Signature: xzcr6bsoaf4figrhem36sy4rnm57meqx
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797864173-909698
X-HE-Meta: U2FsdGVkX1/SS5tCq4eF3YyFSbKdT9PkcN6jVqQzZK1w62+nRqOfJO/m460mBUQyP1eV2Nu7YW5mzjGq0gDcKNoPbZ7ZA/pBnB9ZR+2KAaujBwFtaSuFnlDnHgi7KsfqZE73/uYfn9TPAbR23grKmNk4m4rfHJ7TmmqiB15tvB9b6GuGgNE2nkrSXhfTLGA+EacD2PZ8TjXg/s+nzxNBtPoAHEXBhcXXqbI0Ue4GGizITfQnFw0EBpYJb3Oxk6LDo21OUlTHk6exnB6mN98/UIXivzleSXubJUmRa7QS+yunW/s/on9yXSlqgpJMAcJLAAZbIeb9PvDF9ym/M2nUm+M+Bz/H5vf5rKOcuqIZPaElOSs+BZ/tc6Z8zUUhx5BpkARlzm80vD9qjSFjfjUCePkoZXnnDW+ayCgYwdcFABv9cwfoskfvhQNTcTOfUnTcUd99Nljr0R+9FhU/KC5o6pb4YvgE1r97hvcnu2T4Zd/gzbSzGfJoXUN4AHTBhQVpe6EhTRPNC6dYLFmDE2DX62h0SmXQz0u3vqCiSAaM0ByNBi2IL/XYN/EpcUt7+MAxDCHcf2xawXXxJSvXaE5WSZcotnjmCnjKgcTpvN1B+XvMR9Bzz663BCPaHcDiE9c9MPBGN+JqpjmGRJPalLENsaBiW6JTk6TWiWXKH867GgezkIsxQkeDVjr+9FVM8h6jSJ7G0V8ya52ukZuPNM8yDIxNQHPINZKqNkD+99rXUOJNOZZrpdgG1+lCb9JEt5pYTgwE1YVecnebIZACvDnrwg2HzC0vh199jdvBBDJlI3UUXYjG5nd1TGoSBb4diqw8c0g2KjP1BmTW3IONutE+N4NYQnb/VA322kMo8CIs+Z8j9FR0+KhX3TzeCbPhTj/tiFjjsDULs6focJ4hwgxv5Ka9L8YMq72MKklpCiV9hBMpznjdii79+5WSN2i1hniA1uq3zdxRyujFjiOP0YS
 4HbWEfDJ
 QL/DRrObKzJtIkVlU5xD+IY3ux/0Owf3s9pupFpyoRMavLO9phaoAzGiCot1Dwhb7asjTTaYMlTfVM0IFTCsjGox3zncZTcE44dzj74xjOAmwItw27/7cCywVEaUV/7gKDHkPV4aLRQzc1biS1BkHTO7arOuBVmLa8G+pS9/b+nv89xysAuymopuAw+6AfNlf0h9SKtoaSXFMvuWM0FWcf77gY709yUx7LSlRZ0zINUEOygW1A8u+55YGmdBzQEVrjwDOx6ydj3CKkbObmGW0z80xqI3YRi0cSvHwMiIDdg/jfAQo5FTvIJGrTkbVpgy458gXUwDKWzHtfnJiw68lW4HVFHZ/K7Q2leVFrYCDlpe+tnM7/mTwTtPCiEM4FYOVS/vSio/QaFkUuTAyh9u3alGLy4lKBdnuxo5eGjZAAx421rPLEoadXAg0HgIUE5rxvZ4LE8KCpgDMwdKt/25W4EfbnBKY0K5qR2Lw3fxT8LSJJKdaz7x8ecfAbkZnxUVamnEaoRMypK7Ns0TSgbsPc020WBzPlir5kNZjKBJn0tWc5SXIXWYU7WN4gfqy6OHIaJYertuK77SYsPv9DJUxzarHaqRYZ2JhgsD3HxbbsfuzNjoq+1Pk60GTy9WNxvkuqIrltSViZscZjatapw9atQQTzE7lLf9ICFxLyV3Z6D5xC2FslMNLJgXHA8Mf95Wsy5fkzEGz+StioBQovHfrXQ0S/IG0MuL7jOtLCm6DvrJ32aglvl1wNIeSbZ/OJ05TZ7BtU5hnaMZcWI2pcR9v4JXwbW5zn3waYTTW/ngwtrFbM61bk2MGeQbjCw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ridong,

Thanks for the review!

Ridong Chen writes:
>reclaimed first. So I wonder whether patch 2 alone is enough to fix the
>issue.

For the cover letter's test it is, but not once everything large is below
low (see my reply to Barry for why).

>Chris, could you share your test case? It would help to see whether the
>problem still shows up with only patch 2 applied, and if it does, which
>memcg keeps the old generation from emptying.


Sure, something like this:

    mount -o remount,memory_recursiveprot /sys/fs/cgroup
    echo +memory > /sys/fs/cgroup/cgroup.subtree_control
    mkdir /sys/fs/cgroup/prot /sys/fs/cgroup/reader
    echo 300M > /sys/fs/cgroup/prot/memory.low
    truncate -s 200M small
    truncate -s 6G big
    sh -c 'echo $$ > /sys/fs/cgroup/prot/cgroup.procs; cat small > /dev/null'
    sh -c 'echo $$ > /sys/fs/cgroup/reader/cgroup.procs; cat big big > /dev/null'
    grep '^file ' /sys/fs/cgroup/prot/memory.stat
    grep '^low ' /sys/fs/cgroup/prot/memory.events

With 4G and 2 CPUs, current mm-new ends up with "file 0" and 508 low
events, which is not right. By comparison the classic LRU and this series
still have 200M, and no low events.

>If a full walk turns out to be needed, could we fall back to
>shrink_node_memcgs() instead of adding shrink_all()? MGLRU already uses
>it for memcg reclaim, and it computes the protection top-down and
>handles memory.low and memcg_full_walk the same way as the classic
>LRU, so we would not need a separate walk to maintain.

shrink_node_memcgs() calls shrink_lruvec(), which only goes to MGLRU for
memcg reclaim, and lru_gen_shrink_lruvec() warns on root reclaim.
shrink_all() is just that loop calling shrink_one(), so it seems a smaller
change, unless you object?

Thanks,

Chris

