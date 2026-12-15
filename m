Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0D9C9606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 09:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pUKqj3/u
Received: by kanga.kvack.org (Postfix)
	id 235EC6B05B1; Tue, 15 Dec 2026 04:28:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 20E4D6B05B3; Tue, 15 Dec 2026 04:28:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1268F6B05B4; Tue, 15 Dec 2026 04:28:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D92456B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 04:28:19 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5BF70A06B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:28:19 +0000 (UTC)
X-FDA: 85545691518.14.BEE5024
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	by imf18.hostedemail.com (Postfix) with ESMTP id 6936F1C000E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:28:17 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="pUKqj3/u";
	spf=pass (imf18.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.215.181 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797326897;
	b=Nd44v4QPnXZUgpfmr0kAtBig2vebd1OrKiVarEiJm/ZIV+435Fl8HJ+aV6z4J3vnIwzF4z
	pYkEvcR/XeH69TGsQapsqr4An2ijyuCGX8mMO2aMrIdQt6vIlaZJYk7eNRg3JwYQGdIa8D
	kEA235GVmM12zW+tQ+ZRJL5QiKVo4pg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797326897;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hyLS6BFArZJ/w4DGlekBM12QBEx/3jn3O7rRVToDJuw=;
	b=tNHJOZt2ZRpnwAyVG4MeU5S5EvQwNp3Tm2lNaSJa+LPOYqRXwM1nhrDh2Fsj2UsqRJNSey
	td71YPtWHSbNNBvaw9KSOwrU4wmxLNpq+AdOe38/XnZjYebheX1EftKSHjm2ZhM0reVZtg
	Q1WZARASwq4qc7OUr3PvgANTSdqt3lE=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="pUKqj3/u";
	spf=pass (imf18.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.215.181 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so216340a12.3
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:28:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797326896; x=1797931696; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hyLS6BFArZJ/w4DGlekBM12QBEx/3jn3O7rRVToDJuw=;
        b=pUKqj3/umeAFitN+RB3AuimZM4YBaTuvLXbyGf8H7pkjqPukhh6UYr78QzTepuvdHb
         KYF3qx0dZzijbsKWXTPJAihY4Gp2xsBUyEYonogtjKgi06Tu33P7oigucUuB+CHZGAxT
         3TOVF/vEnzEZdVyut0hE09hqr2lV9f/nBF5LzwZEsTQMiph4goh9G8dLyv6nfYEIwCaH
         aKBXsA3wawTYsHCBndI9LMh1FvF+0AvQZJt7+i1zh6qxr0Ns8pR/9FWX2D5SCCDPbXBW
         TFIAudtbwbTP8Fr2P5LiUX3VfKGTCc8kK+2oIETCtMQdkrInrNEb78/CGs1hiDVKp4Al
         F2+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326896; x=1797931696;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hyLS6BFArZJ/w4DGlekBM12QBEx/3jn3O7rRVToDJuw=;
        b=GWiG3Rt5UN3RnNcZnl8bOKvHXhwji7m/E0em6HckHlMMmltBrTMmPvV2rJMMbUg62d
         EQ1qX7xKRiSEg69NuK9SRnkSkqdZQiqHvfl6nFmKcdmYURusRZvpn0vAKYmPG/+YOrJ/
         VnEj5ZIf+oueUl8TNMq+hJ68ID7NAzdks6YXd36eAUYBGNCzJB1gWKrsNs2mHGQVX8yI
         QvxAkHwGlVg8pllJ0SBdRhDHMD2JzppZXiVn0DxnwSOMI8ey3GN23tVs/cN7TSfoqWbk
         tRMvtWu7GIRGGsnOr0tkDu7Toh8tlSeuA7uT69AljSjFPV/AbZidzsh9yRby67rs8UG4
         slTw==
X-Forwarded-Encrypted: i=1; AL+hErGjKVPrtF2gGPi+UtOLEYpqB1FJbhKsApJX6p2Drzu51StmjbIIbobCEq/iuyIzdNwihv3lcAJscQ==@kvack.org
X-Gm-Message-State: AB4q+uHIRUxPMkkOafY+2kzux/aFyjUO35QlwCDd1T0sNvYK8HMg4JkW
	TsVRKvRXvXMLrU88Iif6C0sSkPQn/qNqwu6DEp48MOwtxAhJHtG0iHs7Vtww1kvX
X-Gm-Gg: AZFdTZd9zWPiY6K+NjT2QEdGKKN4gAAF7b9HOtcEs0wOYBzIhzbJ6+Hc+LsiIX2bfBW
	vgmEDKfGMttlmPRcbNQiBZX2+SImRAmxZXFf8gC7LNpAaBV9VWl3oDPNUKkq7+JhRjxPunRhzAO
	uOT6ulkj6APk0ZXe+SAXpvVhntgySuLxsjM/nMv0S87WiPkjXLwtPf+748qcu26IYirSvlYRLd4
	vtj3rF0Let2HdNV551UNFQxOzFrBN+96oS9udsOiEP6UQEPnlEfzOmIcK8gWt7J4ua30NkG+uwh
	4XeJfbVVaBtUk/G1rtWBlSSuQG6EnNqknhdAkRHPUi/Tn+SSF23sFrvGtjE/OVog0O0m1Sxsw5p
	gjwfXPgxT+rCw9U2A/dr2PPyDFw1E/fYQ3xDFCvqhyW4lW0vbPtCHDzd4RaFlb7X8CrxxWEYZpD
	XjQHGGHrTrbi5r9DtFxOB+9ts/0GbhGxIXrNmeUn9GFsgOiMqHSM/qlhKRJ9VRQEwrlinCWHbDM
	be2EIQe9Gfa/GgCaYzgqICIXV4NNcqaIBEs3Ay5IrrXXdd7hwVrlTvNGzhFkehYbyuGTg3qgQ0P
	TAKXgoRW4cBo1MrizxkgDeLaC9R08+3oIq6nynJZmTO97VuCm0dHlwgyIYwrs39wBnicaFuu3+z
	mFQ==
X-Received: by 2002:a05:6a21:3282:b0:3de:7add:653f with SMTP id adf61e73a8af0-427064003b4mr1350192637.44.1797326896067;
        Tue, 15 Dec 2026 01:28:16 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.10])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c8485ba2sm1042604a12.28.2026.12.15.01.28.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 01:28:15 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Nhat Pham <nphamcs@gmail.com>,
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>,
	hannes@cmpxchg.org,
	chengming.zhou@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rientjes@google.com,
	willy@infradead.org,
	senozhatsky@chromium.org
Subject: Re: [PATCH v4 0/8] Batched zswap_store() framework with compression batching
Date: Tue, 15 Dec 2026 17:27:41 +0800
Message-ID: <179732683649.64448.17440753114125554794@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <awXr6iHBR54wBB05@google.com>
References: <20261120041906.5785-1-kanchanapsridhar2026@gmail.com> <CAKEwX=MLrDn55wmVKKba5=PcU+qFpkEbMmN2SjGTfTBiFKX8cw@mail.gmail.com> <awXr6iHBR54wBB05@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 6936F1C000E
X-Rspam-User:
X-Stat-Signature: 7qee3xgqqk5izd593c544m1us811bw6r
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797326897-827950
X-HE-Meta: U2FsdGVkX1/+aGacCJ9Fbg/8StsK8GgrELxTBt53yFPnLpslpgQ7tggkBc1Gl+g48IEV6J3n93iPUy1u9Xd8pR8M6xHhSg7HZ/jXIKArnj4kZetcI1ya8N6HjJsm+kf7nGeJDxVm0VnBU8IC/d8QTjB+gMCjiT+aOVOQ8O/Md1m+HTGEZe5KJiXbOk6zArOgkquhjQ0JTCeqTCq82aOfExTT4+OkPRIeO97c/BULHTkPnVBa/bFIF3QP+whCtDQ9E9TAwyko2vMyqdyjQVC5o5vXj+ClOfrf+Ze3R9dIyrYs/bvogalKYGNyP6S6rNk8J02LIDoyY1N+GKKwMaSj7T3J/UvaIRX4Nq/8iyQHn2weMVW6cctDE0qS9AQ9VWFhLv1CadpxJljuf70QEik4Z39ylhXUVtPgT34p+Fy8fGi4TzQ1LQd4HtDVcvTJbKR/gIsSCjhvHpK5zXN5yzJPA9rhnG9Vb2k4LgT/p1ODWTeD89wpQblueRoqCLObmtRRkLkPitG/iJloPTeeAS9vNL6e4CsGrX+Qx5HOSn6JSDt1UsorXoBWNdN62myvNg/7uzEi2p8U1NlY1nQ/mkviyuHQ+X9O9D+x1s1R2I9YgyCqgw9MfiA1UPJniVLEiUaJLqgUEku+V4y1MHcQ9YB/G19eTu0V8MS7yArn6l9Vg3uu99WedW6toNA2NMmyc+geU3xGOzBRQLEQIPJboWp42KZrKQD5V67viu4f91rHw1/k4oY6923NjCNnjKaROkXiOV0syNUZzYdZuaHvmN++YC9nGaZ1WsHoufACEFCU05bxdtTvRbnd/23B3qb0uCjqEhsIyn0izXEvLVic2dggnYV0ANyRu0wQ3DzcDn7yLspqXfnu5LP/fJbmt++A2wOnwBt9B+zYPn/Ea1xyg1Q1MLml54JvQNp4eZZxPIYhcjYvWSfI13c0oZr/BRqYMXSL0cuTzlU6b/wbZS340TB
 zNdPEefq
 IBdOur5SdqBfhmOnaMopQgursPtAJKCLWkM2CkhyKyco5hcDqh4ApGsP26uvo/LH3DNVJ16JCd/b2sSxtmoCoRE7BwJqHck87IeDGclJRmG9n3o1XQjRjyiE9e9JXcLnOlmUawX8knIIqb3c1Vlmmb0eag8dIxorUTU1XqN9H9tNkBH7vm+xGfCdsBhbeYffYEpoWYp4ffUGnv4ZhaJk1Dpd/++35wYZSB6pXcy78YHNADwknNcIZcb5EMH46ZDGZs6gb5CtmZqKmKa61MG/yahaORbTTe4FzTgPFC0noiaZstGtQuCUrk20dizNzAHcXfXkudpezkzMFslVu33F6W7nFGiLph/wxm8hzBBBhsYJ8PvSfALSMYdM89B5/tJxwsIeuKu+n3nqxLLx2vNyfaU6xNra8wCn2BV5XxRCVW3kxSFbN8WGANHQ79rZDhYpEx2rCFmnq4cQadzMnxiRpQHKDwj62vW3P5ELmQckUtd9uOiMXBiWNwA03DFENu+t6RHw+ZKj8+Ry1CMR7PYYc/BxhuAp2u52GGbzoJ1Zy4JOA0um8FmvRiUFITjiA9WsnCxWX4gXG7+/OCTr2bzV/1FTXfMZzXnVP6LEMOAvWdlWmfZtpcCBnctmPl0Dz4OHB8xvO71rsSopnd5op6VqmxKgFpnbv5ZZR/34kSIF3Bw/UhctJgDaiMvDuk2sng4UcdTlCToNKMy9gYZk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yosry,

On Tue, Nov 24, 2026 at 08:29:33PM +0000, Yosry Ahmed wrote:
> [...] I confirmed this by a hacky patch to shard the class lock
> into 32 locks, which caused the same usemem improvements [...]

I saw a similar bottleneck in zsmalloc with a single zram device.
What stood out was how much the page contents mattered. Depending on
the workload, many workers could end up contending for the same
class->lock during reclaim or when faulting pages back in.

In one controlled test with zstd and 32 memcgs, most objects landed
in the 288-byte class. Splitting that class four ways roughly doubled
refault throughput. Splitting the 32-byte class instead had little
effect. With a mix of object sizes, the gains were much less
consistent.

Sandboxes running similar workloads on a shared zram device might
also put most of the pressure on one class lock. I haven't verified
that in production yet.

I've also been working on the swap queue series with guidance from
Kairui Song and Chris Li. In my tests with the series, spreading
swap writes across four zram devices reduced lock contention and
improved reclaim throughput. Within each pool, though, a single hot
class can still become a bottleneck.

For the single-device case, I'm exploring selective sharding. The
idea is to measure contention per size class, leave lightly contended
classes alone, and choose the number of shards for each hot class
based on how much contention we see. That could improve throughput
while keeping metadata overhead down and limiting the number of
partially filled zspages.

I'm still working on an RFC and would appreciate feedback on whether
this seems like a reasonable trade-off.

Thanks,
Lian

