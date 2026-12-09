Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53BCC606A334
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 01:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbJjlVUZ
Received: by kanga.kvack.org (Postfix)
	id 5D1AC6B05B2; Tue,  8 Dec 2026 20:09:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A85A6B05B3; Tue,  8 Dec 2026 20:09:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4E6D66B05B4; Tue,  8 Dec 2026 20:09:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2D5AD6B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:09:09 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9F03EA7045
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:09:08 +0000 (UTC)
X-FDA: 85522660776.18.02DACB8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 16B0E180003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:09:06 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lbJjlVUZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796778547;
	b=5ADVpnvmLaTlHrDhEgezryX/HgVBWpMOwTWB1fOWUONPpwmsyL31nT0/4xM9HF4Bv/Nx5H
	N9/EXGKKpf46lK9dfb1R9qCkFtK41EHg/SElT5T3AicB5a9egKZEepSI/KXB7cQZ+pvk+R
	cVl7Mc9O3G5WnEMbN0k77GzdFtiDuPU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796778547;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aaTIOisVl+Vo659lzFMAoc+/Ou4pL+Zmai8qkUlTY/E=;
	b=AAFr04zmgORgqV0oGZ2AOQJyrxmDaqE1S77LSca3smYbk5lAD8AJNK52ZajiwLtkGIlwGs
	suXRh1soJ2Bwk7SAcCqfnAeY2w99sClDqEt5AJoOw8pRMXKY2ZjIVA9bkbTdItAVvEeVNR
	lC0y3tP8QXnWx+rNNPhOD7erhZAbTf0=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lbJjlVUZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ED34A40F88;
	Wed,  9 Dec 2026 01:09:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5935F1F0092B;
	Wed,  9 Dec 2026 01:09:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778545;
	bh=aaTIOisVl+Vo659lzFMAoc+/Ou4pL+Zmai8qkUlTY/E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lbJjlVUZMVOCcUoGF8WgsrYmZyQNFDb52QBJVGkpFLfZn7PQXx6oyqRjjqWEYcHff
	 dImDPYXRXKBLauZ3y+nfDdhm60ZYNEfzzj/897R/uvd31cWTtHpXzR5YH4fn07Jj4A
	 eV21/nxuIoaoX6ii9l9QyAA1lXqkKtMR5q3sKyL9ArurJb+3zyvdR3jrGlE523r3/X
	 BbHvS4NEDsbDrpNRmgDscFl3H/E5UOtTof95CV/KzXnzm91N/p6yK5NXE911a7TJHD
	 zTGuUI9/4L2LNaSk6wAwx1mlpBrdL5HVGERyU2S6mDYR1Lf01BSYzb3YUCd0tMEQow
	 QPcHv6DXZYWPw==
From: SJ Park <sj@kernel.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Harry Yoo <harry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] mm: zswap: Rename mem_cgroup_zswap_writeback_enabled()
Date: Tue,  8 Dec 2026 17:08:52 -0800
Message-ID: <20261209010853.101017-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208222554.1468689-1-yosry@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: z54rjhfnbdrnb65oehhr16ia9fa1igwb
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 16B0E180003
X-Rspamd-Server: rspam07
X-HE-Tag: 1796778546-389531
X-HE-Meta: U2FsdGVkX1/iNwVxzdJM3j9yHL8PFXJOWQjBZG5/0unXLbjbeEJIDxkV2E5Z2ghgblXI/IQgQbEYFxQum7iEtIfmYzwd1Wp+hMSgTsGf1R8YryVb13RKYsAM2aY/UmZwHOgCg8SNYlxYNUe7XjWE7D+gnmRSqWVJ48J4pLMB5vHS7i/EL/isLOwD+UJkj10k9eG81VL+eV87yitfvt4aBgIPhO+wpXHK5qJwH3xAPsQNUrDyry1xDMEIK0F54TACfgvkl5N/fdyynndiV0tiAigfTgeXye2fHmQAfLuHq/+h+HP1ejVe48QJ3WcFQx81yrdI3v2gB2NylYM6wbh68wal/4OIF5GB7o0SOsnOuXK3x9E2il3ZAeOKKO1aaSG8PvUt+m+BchlQg78ekiYKJW8UFExUP+lvHMKcByNBVflJxjdOR9tv9bnKlwS5q97VEGa0K2SPVydEZQOF5QoEgAbMkPa05ZwMzclZerRGk+MGNv4pxf8WkfpbunuCudDhENcwmYO0j4k7HfiSCmQt0MlsTz0hmYuXTzCQd8SeXvUHMbk1vVr2Ro+xhMYioTOJKUw2oBL7AFpEJrJgAdrPYHNB5mE5c7HwutHZi4lyr9SVD8uR8RyFIwJ7p4RukktKO+zMuYc6wbtQxvubvNZrFhZCYzDkAd/ERC9hBW+BLNwYH7k1g89JXzP1V57DPYQzavM7FZe4iUgh5gCMTLmgpfxlt+HF5SgwY0sALtRuHH7AHUFsjueJ8LQgtmZn6vZ/Pm3vmmR3S+Pj1aclOvPOmDAti+vpR/rFPSqVoGL6UP0MyNJ0Ic06/pyYasz5NccHuJJR88sNZBMxghhcTNkqnNJGz3VZMT1Ut16h6Is+OtEOUoexxPRLkIr09eQx1pqKZst/da4RvJlBKHpccur3Rb4AndVGkNwccFjfrX/68V1s3zZ6TubX2MRfvuX1sL40GZpPfUy6pgOeUkF+5fW
 PIherOno
 cNiMLIvM3bU27IjwgQax0+UqHTVq/VnHHCO2bOtideMQuPLU+kQpwPG8nWB+io6CEwiEVmI3UWX8seVuQnIDhhPbAvt0sFZUhFDS+/rnmV+Qy2UPHDIAgi56cP+T4VyOymUM3wDBj+T8wOCjug6QNzDoVKJ+tRsnFbuwDxQHtYG52zGBwiqjYh2jnIzCplAa+c1/l5YRAT49YaZP3lJq558DwdbCKOZxIubkl7MzUZC8/KliaQE4OGoDUDUBbvo1Y3RgfC9V/3Rher/Jp4tjSsGfa2OrbAHeaWitwyJY681dPfSHn4pQqbfWHkFO7oFjVVOUznb5XX0SmwoZ0rgl14iBOHVt+dSC70finfrRdrzzex0wcmgR91Q85ZRddrEqwuaZWgUNyErV7WcmCbZD/n+zpW6qZ6QnJwXIZkQ2X2Ingm55Vvb2CUk2RAjP87R0zgrw9yyp1+ggSqHBMgc4uf3fZp2cYfi5C6i1mhtWmh7fI7KLpazA3YTV08gZxCH+wV/6C
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue,  8 Dec 2026 22:25:53 +0000 Yosry Ahmed <yosry@kernel.org> wrote:

> In preparation for adding a folio_*() variant, shorten the already long
> name by replacing the mem_cgroup_*() prefix with memcg_*().
> 
> No functional change intended.

Looks correct and shorter (good) to me.

> 
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]

