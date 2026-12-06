Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6CE11606A322
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 22:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=nx+d7KfI
Received: by kanga.kvack.org (Postfix)
	id 801F56B05B2; Sun,  6 Dec 2026 17:33:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B2A16B05B3; Sun,  6 Dec 2026 17:33:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6A22D6B05B6; Sun,  6 Dec 2026 17:33:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 495CD6B05B2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 17:33:55 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C5FD61407A8
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:33:54 +0000 (UTC)
X-FDA: 85515011988.24.37CE4AE
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	by imf08.hostedemail.com (Postfix) with ESMTP id D825916000A
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:33:52 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=nx+d7KfI;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf08.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.169 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796596433;
	b=WDxc/yVEJg/wgc9E2aIKZrvSvp8pR+MA/0Ijt0Rw5zsfNrI5ZnL7lhljavfi/OXcY3lIYe
	VBumUH3n04GzUnYczJObCMaICaGq2gdbb438VWghZLqGWXFZZYimvcGnmloh8VYxlHznMJ
	AnQoluImsIxbMDfmXXhOhxPP/7B8USg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796596433;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8llystZp3WsJJmy9NGsDeFSmdtURSRXAs5s9gq9UOZQ=;
	b=uv5o4qBdSrHLHZi6uWKdKtOsqI/m1+lqx/L+q1aUaqAW63//KiwiX4XHAnvR50lVO/KYPG
	qt+yAfQYjxuQb+tkEE4t4/Duc+5UB+yYhHpon0/7Gkbj6ioiDVayzdr2OovGHQag78Vg2W
	23LUyEwj3KTydhflP/wc7BEnkljjbOQ=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=nx+d7KfI;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf08.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.169 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4ea3c5afaso17644347b3.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 14:33:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796596432; x=1797201232; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8llystZp3WsJJmy9NGsDeFSmdtURSRXAs5s9gq9UOZQ=;
        b=nx+d7KfIUfmRHS/k0aOhQcG5Yb3L9mv/cMf052MhIsY8GC6vjTJXD0xkMj2EGX919r
         EDymQd7v5/x7QeKAXT3s40c6/zNoob4MKeOVI9/K3QRRDJZE+qsl96WoVpQ6rl432/Pt
         nO3DLt0nAHBHJ3UdtcyF2KhoR+IwifIdeUivs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596432; x=1797201232;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8llystZp3WsJJmy9NGsDeFSmdtURSRXAs5s9gq9UOZQ=;
        b=0BCOtAESo6gPV/HUUrgjvkZKp/NEOfELMebSGW2ZqWWJhngl7UPZVr62gUyGwMW0nL
         t7+hZEsY+5A/mKQhUGKzld8fW6dQjCqmoeIwAISAf0XuFG6x6IYchwypDcWOQH+VOdnH
         c1tY6Ad+rNB3HpKv+DlmliBXOVQBQSknfdebN9/GgmI250nnMpIOmLTWoKSjNK7v15NZ
         kUCXZWakhjrNr2vOBH2Rn2+7A6L6sBCJTiFTaz7m/XvFZlhMY75f7urmXj+/sHKYLYs0
         cmxJlkLmAQLRwq+/Wk6mLF5E4xP3sTyiTIVOeJKDWE8n9v91YNxNdZ7uI2TvsqAuExNo
         cGfw==
X-Forwarded-Encrypted: i=1; AL+hErHki3ffMF+VFpLZp10+ptJhs6fZd744WqvGX1f+19qrG25NeXg6y13Tas992Xj2E9XhkspOzObJ7A==@kvack.org
X-Gm-Message-State: AB4q+uF1A6Zlm3+taNVFkmVcadwvpTj8YRZrTveAnlFFN5fgt+7+nSyA
	SlsfYjEu5Q4QCThHlasv7gFV5z/e6i1J4tG5fpqn715/WXnIepgERL5ZfnFOB2FIysI=
X-Gm-Gg: AZFdTZdtv7k+XJba2BKhPZvh7SCPnvXciMUrph5ioDf8K1yCaxzY0KmgG+LqgAQX5Bj
	OAGZnGFe0Ga1P3KZQNXeAtX16pNVKrkMxtPJqT43uBWasjWZ5CFZA+KteaHvovdIX6SRzeTgEeN
	EHIfxizY+9FqppjAbAn/6Hxn4vd/t+Z9pjLPWa1AJoCKODKr7vVydwr7S9SPVaW1hCxhStcqmQP
	ZOmULC9ZW9N4Q+SgzqTn29SC4WLb8KRCQtFzm5h8Xm54udM2iTYBZR2ZAXs8SXT2D8oRNh1O1hU
	gFNmTZDHuR6owSWUvQuFjwTpc9kPYJV+a/63Gk+uNQkTeZ2Ad0omqiYe0J5Kw1JdlUevNNDMkU1
	JBMdH3Bhv02C8bZ0KyqsHhLB7XfEr24xUjs3wos06hRIGamM918hrhiLJJgoXtbClEfyAQXDXWl
	W9iZ/AwpvbelIwNbp/59kA1vCJCNj5dvmEdfwysq9UHdF2Y3s1XMn7whJbxZN9gaCyIORMLJtlS
	RjvpxznQ644cZFi2MGreI7W/6uXoEiW0fYbQfaimVdQ1SnRK321skrsUlj+ff6lmlz3o+N/R4Xp
	pTX2VLNbdKGCpNF5HRYeWI+QEkCl00ra479G8ssye1Coi6S5yRuneqKmnS/M5gMFG7/o4eggkSD
	JuEJWUJufuz3/g8yJR3t4WcejAq9vuVbirSkqlZRlRRGcYsXproSUQr3EhZWEQkAwZVj9r/65ay
	AU/4atBMgf3lj34oV0yUi5iBNQsjmO90Uwjkrq6Tl+1tLF6RR4RCoVFqBhjQTWLE0LtCINNUbTV
	zx5WfZppD5es1sS7GmtRiXj
X-Received: by 2002:a05:690c:6f8e:b0:8b5:1085:bb81 with SMTP id 00721157ae682-8b660d5a793mr33309567b3.51.1796596432122;
        Sun, 06 Dec 2026 14:33:52 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d547ffsm38380287b3.16.2026.12.06.14.33.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:33:50 -0800 (PST)
Date: Sun, 06 Dec 2026 14:33:48 -0800
From: Chris Down <chris@chrisdown.name>
To: Johannes Weiner <hannes@cmpxchg.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Mason <mason@kernel.org>,
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>, linux-mm@kvack.org,
	cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
	Dave Chinner <david@fromorbit.com>, Kairui Song <kasong@tencent.com>,
	Muchun Song <muchun.song@linux.dev>, Qi Zheng <qi.zheng@linux.dev>
Subject: Re: [PATCH 1/2] mm: list_lru: fix XArray node leak at destroy
In-Reply-To: <20261204173929.2355221-1-hannes@cmpxchg.org>
References: <20261204173929.2355221-1-hannes@cmpxchg.org>
Message-ID: <axXizDYakr9fde5J@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: fbm6rmh5ramy9suf9eutryoc4atnaqxs
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: D825916000A
X-Rspamd-Server: rspam07
X-HE-Tag: 1796596432-205218
X-HE-Meta: U2FsdGVkX18UEzCe3Db7yt3CMxIC1hbI5iuN+jDfMTpi2Qgbab2SSCOA9HrH+C0Jwz8K/lpuQ7yaWnvgiTlmwyrNKODbnZmSNlvEEmZ6dcoNUCycUNdTOhnK2Y/bB5pPYs55BBXPX+9kwqbwyp60TNFFSy9i7z2uR5SnEpOnXnWbIuBzUWJtGdBgqtXYh++DLuYqc8vTwcSYPLwcKRUZFxj/v2mFbPn+6jcRUcp0A3GzY4tZeQ/EFQrvukiWYqh/iIQdwqMKzJu/gJ4qpW3m9/37N+fyUPB72CO4uLdJbzcr0xMuDouiGazr5VAl5oaIPn3aOGc7kfoZYGq/XqSFC4nQ+YeTjqyeMPZGQfUD89gZjZaWpgCB8oSKsXbGDNO/ir8andqAhZZnP162+6rSUM3oT/et8Xe8JfbomQ3zIHf7GAw65lErglz3eh3BCvOSm3H/61vN+5JfTRt9NF2IC4eHx1PJX4CEemCySNGLyqFAjSaZHbhPqeA/s3HlHCzLVym2UKHcyS2C8Zj9pyMIbyS2QrqBT9/SnnTuqMFNL7AdxNidTf8ehi13obzdvfwtdNmD/LmVqm20OvfKHrVr9sOK84UwUEO54b9rtZCMlgoXVb746C0f/vqrK3T6+PEzSyy1YePLzhHydNo2XDXVSfwx2xbEJAJIB1qtUntm1ubM7haPVCNEFDQYm3rHemYuqghMgzwB3Hyu90dV5pQdUQVUs8H5oRQrCJqjyqVF1EO1Is/7KYhbl+NclDeFY2JuLFL8NajB74oVNgTWlNETpdSqeZGL2RZMdYHIh/9OixJ/gj8GPLMu9Jp/IJXUFhRpPgVQL1p1NJRB9PJ9nJeMAB+7zTDU+2FcqQXAiZLvvduqVIbNnCya4xcZv26QvMJb/n/4uBckbc155xArXUn6mmvqw2vKSPEpjnvebyNSnfnBHQxtkZ8Jjje6360H9537iyV7qyEk7pwDrPXk6za
 kkZe8omj
 E4uZWbkR/YD3Kme20PtMFrcNJaM2BotaNotcxKfxw7gk4dglL6MdqiBm5Pvl2hwA6nadzxOBMrnGy+7LRUwuHabjV+hpEJnyrQIhO9adzgiFix8a2Hitygk1UwnOesDuBTOQ41KcyWTgYoAztd8bcrkAzsx7iw538SFV2rsuvlhq4QJHMycGD8gIV9a5ywKeAFtjbHx22oD9ALP6Uo9mbxjls1Hm3zpcyDuAUwhw6Alv/Xh4zds7JXtImUTF59mANupOi4EQGAv4WtWyDNzyK2gjopxOPxyppjwge8Tci7uar1HDMRUsDQciS7l7XzJq89YEEZ20BcJ5DxKAObm9+Pn6tqxDFfKKpl9m3SdQ65CIg6rqo/CNSuAH2OeZRzUv/0M6bZJnPOD6skz5N9pTKNv7gZQnnKIV3OPANROQyBLUmqYMfzr6HgKyVXxTS9NWGdiQ2VbDbCaKp6RlyTKXhqTVyp7uvo2cwjeCy2aaU4s6ClhE5AIFZ69BXTNhxNiItVo6LwU4v3A+IJEpwVuARvNqrhgtrTaFqFQscNkU9zOsSssKP+XBVojNN0lvWge2CGBjBd1xH3se/0p2qLzjQ7quycWi8bC+XasYj/ClBLLErSwWxauphKiG4kLIHZGuSAd7isXiWWPxBd5tlNHOykrAE9iZUkmTi2dVbPCzymIPpWxSMlN9uGIwdI1/Oo7U9Go9C
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks, I reproduced the leak and this patch fixes it.

Johannes Weiner writes:
>empty. __memcg_list_lru_alloc() gets there with GFP_NOWAIT when the
>page cache allocates a node under memory pressure.

Hmm, the page cache path stores into shadow_nodes, which is never
destroyed, so it can't be what shows at umount, no? I am not an expert on
that though, maybe I missed something?

But my confusion notwithstanding:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris

