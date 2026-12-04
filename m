Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2B8C606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 07:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Izg9Nrbq
Received: by kanga.kvack.org (Postfix)
	id CB7126B00EF; Fri,  4 Dec 2026 02:28:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C3FA36B05B5; Fri,  4 Dec 2026 02:28:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B077A6B05B6; Fri,  4 Dec 2026 02:28:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 899E86B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:28:27 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 0EEE1160279
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:28:27 +0000 (UTC)
X-FDA: 85505472654.11.2CEE090
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	by imf22.hostedemail.com (Postfix) with ESMTP id 3E2C9C0008
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:28:25 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Izg9Nrbq;
	spf=pass (imf22.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.214.169 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796369305;
	b=YRwcdGyA57rwr+I0YlTVJmPUPR/Y9Q7FLuy9pAs1qFTzJnBJutXHwT+AKybaJUJGm2O11N
	9iD+KZQSK/wjY7EoGpCHUYqW4GNRQGJu2GLV7zm0JKCP6NdybZG609WQKaHsW+2hRoruoL
	Mhmm5ztrhdZbwOrAtyjB0iFkVpr19t0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796369305;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+SkrJQ3SXpJgSAHYGNwqvLZ6TBbwDNsltKmv0x9xkbw=;
	b=JlJ9tvJ5cw+Q7wbKFMOhGhmzkfW4L0VBcLWMV1FxW1msPBGhtrnYQBPGLwdHj5RV37MzoH
	HPaMRTB6aPT676+kxQ8jOSng/JzMRuum1qzwvtYbU4SKn1b2/e8f5FUNYbY3CdNl8vnyac
	+w43b9BWoNthqLI/+xG+H8siD9HNQ1E=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Izg9Nrbq;
	spf=pass (imf22.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.214.169 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso5023095ad.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 23:28:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796369304; x=1796974104; darn=kvack.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+SkrJQ3SXpJgSAHYGNwqvLZ6TBbwDNsltKmv0x9xkbw=;
        b=Izg9NrbqlD2Wh6BdNJNs1jpBmivviOpU9ucBl5eL+2VbDqsezhex+7UG3gY+s/cvvB
         9BHF/IVEv6z+qagEJERWynKuzymQoN/ixVdU6ew8itYms7tZ7GjJdt+c9qCK0iR0U28M
         irN7Zjc/Onpih4qZ8GhU8bhyjpI54xIO42A5dPE3gqd1G/z56R5k7bbEh8pAVjXC573y
         E0XH/GHdwdI+09+9+2S4w2n+lNDpS7c3T+rEiNI7F1+fkuX5zkHgXmVqDc1iqzKWfnMj
         MttlNnbXQi3ya51cWJRNQvAsuNg0LIrsEIDzuvXYHSZ/IPZ0d+jNLATUNbGqSN964s/R
         Xh+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796369304; x=1796974104;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+SkrJQ3SXpJgSAHYGNwqvLZ6TBbwDNsltKmv0x9xkbw=;
        b=bMM5a2OzpQ450BUGrBjnvW4Sw9JXF5e25/RJQH4/ggPhMttzGdAAI4wiBQPvs+R/6w
         LvaJnj3J1xaUvkHK3m8RH4w5iUgFohulmv2QyFIaD8wbo069Q1A8ZPMAH83rOl+Yr1cT
         QSmAOR3uFKFZMu44eAjN4o28hXwwyAHPMfyiGVvs/lWrAnwd3QYyZLXg01D8vAy3Jwct
         TE/fjD6wBBgfT+5WsUGv4kjCsARibChQvCSYus6ikyuVrUUOHV77qojcNEoqBxwjmmE7
         1cV7gW+b+Amr/umOOI7ab1hZ81EWBpD3NIBzB2ebS0bEEvjvE6Ne1HYEW4VMjDSqvfrJ
         Lrtg==
X-Forwarded-Encrypted: i=1; AL+hErE92xePV8eXd4jN8XaPyj66yF4+WCCkP22cVhD47lXHK30Z26225ECgVgZ7NJR3Y0kgHyMhIPm3gg==@kvack.org
X-Gm-Message-State: APuU4Z8PreccqrYxTL0yB5L9jLCGDsWLkl3Z61jMXOqkvLpntqx7i5Km
	PpGDbz/oerwCGhZRzIz8liXM+cKkNeh9m/aZGzmEyPNNhtfm2qt+J9xI
X-Gm-Gg: AZFdTZeYqw1cOTkmU9B6bCG+vDrcdBiXDQ7h8fCDnkxzluRZLldmfC6vX8Rm53342Ps
	HJd5y+QKXpL3h+nsWTWYPyv+Hu8JT/J6xpBaWpqWK9Zb8RpRQDgduYsLmmprY3XbekPnGQ0CQDp
	irYLna2SCo2TH/OtLM7DE1gCmvrvBOtj0TrRTHUw+ZIlq2tU4vsAXEeHblibz4+gsuRdD3dLtLe
	2b3ygaJEg26VwsYvT/Mch02zVaIi4Il3+PXvZiPRpBPsslvhy70mQSPNObv46hJyn4XyR0toDqG
	MCoatpGdyozUGs/YqDW8hpsHY/+1ScMhhQl9fgLVXvanLKEQdIAE10+1eEMMSDeChrTH8SHj6Lq
	vZwJBqo7JSvvE8E5QuHGCROTArarCfcGDNzwfd+N3Uyt4d1Q8F8Rtq5nnBbYtbHSiOxFbY6tfwx
	YXgK7GiWozWsO6+ctVGVhykSwHUplm7kZH2K1x12o3UjDkK6CbxU5y2JNIK+go9phPji/ZZyn6C
	BUzkE7ijU97oFEpkCTDgfJmbbcqRQxLYNHVf+5JOCvXq1TGKmWpTFYXfAK0OXMhslTc8iab0OLC
	2N87zE3q2Of2qLw/dwtYeeOs0qAfNrdA+rvUYmk0ubeoy54zwQFCZjAXU5vCZA4=
X-Received: by 2002:a17:902:d511:b0:2ef:db5d:59a6 with SMTP id d9443c01a7336-2f1ba2a5e6fmr7591475ad.23.1796369304068;
        Thu, 03 Dec 2026 23:28:24 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.11])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm6541025ad.46.2026.12.03.23.28.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 23:28:23 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Youngjun Park <youngjun.park@lge.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Yosry Ahmed <yosry.ahmed@linux.dev>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v12 1/3] mm: swap: introduce the swap tier as a swap priority
Date: Fri,  4 Dec 2026 15:28:14 +0800
Message-ID: <179636926319.93850.4085352785429729792@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202084826.2131931-2-youngjun.park@lge.com>
References: <20261202084826.2131931-1-youngjun.park@lge.com> <20261202084826.2131931-2-youngjun.park@lge.com>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 3E2C9C0008
X-Stat-Signature: xtccj85dm1usrckxjkfiapwfb6anr9hm
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796369305-827051
X-HE-Meta: U2FsdGVkX18hA54F2PGyAuzGcUwdnO0tYMVpIytNJZPOJPm1VQxkT8+m/xMLRyH6TFVk1ccpxPsw9Ha9WRcxV+EgV16arDuimQrBPif3rvTCr6lJCf5B5/MPP8G/taWbrn0nzpdMASvdzQbLvRgUndEkAC2lbm2LFSTGv1eNd5orzwavNEuzgB5YzP8tf2AbZKa8goK46sm8qQiCDw1+yAX/E2VA2vPCVvzBmSzrlNvQI68b/CTABvcjE/2H6lH0Sq8t/IkM4C9tCuwsQTUYJ/N2OBeA39ygwsigInRvNwZv8agb/ENjdvleehp6xGvp6vAKANbfcHG85t9g69StztBaA6cEbuXtADLbof5RimrtW7PPj5T8dNW41buaKpuis+YpEev8r4rg7cURW9YQSlNZad+O0+7ICkleyf9ltR/Nk8FEZgp8FITk+rsKDV6rb7LGbuxNx937y1/YrGlOlrC3sIxGqDWKh2ruhILpfPxbC1IlE3ZMjmIq71REa1K9eoP7T+tly1QrzaZqX1ah0KS17Kp76K5oZlFlR/ZLkGtCcWTW0YQgUJ39WIVZjbmY1ORG5lbZ1CpMU7EtXcWaxfvx53+DYfdQAgsbcF/oZ/H0JdNWl+sZRBsW5JJUQVqN89v0XXI5XZdEM6r6ly213yJJFy+G/+mJpz/K7E+mpSnknlszdyehGa6JUeOwW33LjpjlLBjsaLESbsnFPKu5BTTdUFTqmRqpXCZnq+/egSyXSVQLZpxLF7jrYoFf3u7da9Xt+q0EOkdTTYRG6Nlbj9R2qQTRvHXe2U8j7PIFzMuOubIKqw+qYsFeONONbhbecGq6BjxB3e5afTHqMRKj68AOo/YsP3Hko4dDmUd/pYSw9L9sVCu4gwFXQ6e55/y8Qwn9OEMKq3jusAJgtbP3IpEwJXdNfgtm2G4jc4No16roZfRdAlZDrLKESbGw78swYeNA9Mn5kfMwNGPpBLz
 luwylAzJ
 oyqeN0LggYW5iAIoSvwqyavDN5ai34Ka2CMATc4HQWU0Ywd0Q5XmmzLLoLNBrYRuapxg3U9Q7kHHGCKfciKpFDdeyaAOjwbYPrNoxLFSufjT/t7RSB68ZJ6SDSlgtB90Jq89fWFtxvJP7OUxMCGDJzBbDvQ/3Ur1hAgcWSpe6e2LEAJB7zrl4jQqEO9L61wcjNXtQZfcJ3r+H22HDlcFP9oTZcRrI7Fmik9LDk/8uo5fUvX4fDi2UruS8ftEBpAShTl8/7StGpgyAp0qvdps1iZxmckCMEHSSnMwt2qI1a5FAjRu59zX4k2VMj7D/OD/EzAod7iO9pLBA6KMwhoLKvOaMqq2k0THzivuwdq2mGtgP7b/3MlJ62/RTivTHcVdOWnmWoF42e0IRls41uEa2f1C5xaMqruNFTY3id+99ne1Q9k+YUqLfHZn+fgYUJU+T0p4BYvKr0uBWHcuFgE60d8Ok4g6dzPRDQahPo0yVzDgo4EAXVTta/DDHOaT+rEQTU8aHve1JbqwcXYwJprFBsonD/R/47ctWJOCnpbQ5khWKz9PvO7kLcaL77bupo+yPVWgf7+DyI5L+oQqorfghq/ZA/3l6XNx7v4TbiwXi879xokxIwTnoVeUDZD4jpyCkvUCXE4lt5taOvRdbUeO7vKEDY8P50+O/lhLxO5XlPo8CtlFzJhDZVo5tMWqNcBr1eV677P6e+nQtcSbinC6grZj+ecojpBMC9Oh3iJO8xAw6gyw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> +static inline short swap_tier(struct swap_info_struct *si)
> +{
> +	return si->prio;
> +}

LGTM.

Reviewed-by: Lian Wang <lianux.mm@gmail.com>

