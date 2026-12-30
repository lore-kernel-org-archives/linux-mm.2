Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01857606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSShdN1l
Received: by kanga.kvack.org (Postfix)
	id 984356B05E3; Wed, 30 Dec 2026 14:47:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 95B4B6B05E4; Wed, 30 Dec 2026 14:47:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7D46C6B05E6; Wed, 30 Dec 2026 14:47:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 39DC16B05E3
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:47:41 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 27625A8A37
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:47:31 +0000 (UTC)
X-FDA: 85601683902.17.4720C02
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 8BC6040002
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:47:29 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oSShdN1l;
	spf=pass (imf01.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798660049;
	b=T5JiM2GDGktvniyG2keEL9OZapNImGCdi8wQ/bOigSOFHnDOhqIJO3fCqgzsTZVBFbTIEc
	1egH1QSh/DoURQ6j6UT4EDWXPd3O3Dcky7cRx2UPMKa5nP4fsHqMJ+ntxi/5e5w2WkmDtP
	ZZX5DkKEF+lqzVST9tS6IHbyYE4Li7w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798660049;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XKEot27FuwF0rhesOcOQSRkUkRjUHlDZSy7IE7QVYas=;
	b=URHJKK/BRyckCll9z/xlTc3CroVYr9Io6KyaEyPFdF8xd3xxMisYNr9zaQu+Fj9/9UYUph
	H7+0HifuQy2KWfQT3Mj06rTG4XXgLo2BQyDla/JMp+6lOUvMnpZDE4dweLF7cuuVGfCzIe
	MXkFwrtbf8VTbd/eqmBOiv8NcWaSwCY=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oSShdN1l;
	spf=pass (imf01.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 024C060CB6;
	Wed, 30 Dec 2026 19:47:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC9B01F000DA;
	Wed, 30 Dec 2026 19:47:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660048;
	bh=XKEot27FuwF0rhesOcOQSRkUkRjUHlDZSy7IE7QVYas=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oSShdN1l8Cl34EokO6ScXVW0iMYS5z1M9lg5CSquJUpkQaf4usLgEtw8QhQ2n5xQa
	 1thQjciaJtEknAnwfVTTMifRXU3dLvvSG7gGbsp48kDpXAanQ3VCy2T8fnpgRpbwbG
	 2ceXobtr9cRendR50iNoUTFtkbvdR9D3MIe0xYZePQhdfUnoUSMZNICsW0c1PLW0fm
	 wnS5y6knWtratx3JCfunRQm5K6EbfmOQ3+31gxw74fKVIP2jGDRySx1H+nLcefgJTX
	 w7le5C5CPNFBjkzoxpI+ofdhD1u6eq9wRuZlgoQunv0xt9vWsyy1BaxGJ55xN1ojeW
	 iw7G2z1H4hNOQ==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:43 +0200
Subject: [PATCH 29/39] mempool: don't export mempool_free_bulk() to modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-29-2b0dde337b57@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
In-Reply-To: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
To: Alexander Potapenko <glider@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Harry Yoo <harry@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Michal Hocko <mhocko@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Vlastimil Babka <vbabka@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Dmitry Vyukov <dvyukov@google.com>, Hao Li <hao.li@linux.dev>, 
 John Hubbard <jhubbard@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Marco Elver <elver@google.com>, 
 Matthew Brost <matthew.brost@intel.com>, Mike Rapoport <rppt@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Rakie Kim <rakie.kim@sk.com>, Suren Baghdasaryan <surenb@google.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Christoph Hellwig <hch@lst.de>, cgroups@vger.kernel.org, 
 kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 8BC6040002
X-Rspam-User:
X-Stat-Signature: rtqz79hdgro7o5hk3ozpjd4hu6mhqrow
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798660049-607533
X-HE-Meta: U2FsdGVkX19Jr00SAK/nieYSW8yc/JDNTEFgCW//3AGm7NeiHj2NE30P54NbLve8MPTV2k8490iCEQLE9HJcughftI5IRwzRMsWgmxFwUesTOWPnNKxB+zKkog4hvOpnuLNLFDmHglu0tkFD60KK4iDYzPA6+HVc6I2450+X2eBxwC+nZWrMNPjWu481Jb56F73BwYsa3LKzsgt/CMhJGtlwvi+TCZNEMXm5UiJ2eAV8f6ULpA6r2iPacceH2hr7Ud/Tnke1hH6UG6F1PWorJP5YXCO125VBf1IBsTsCA8dC0CbDfiH9PB2C+9ojQHgncsSTIdnzXAlJyA/D/BTzBCZS/MIlYcwGUN88UefSMOAx2wblz41SNPAeuK25iRNab0+8cV7VjLCiJZXJINzEizEWW7wCcC8OBuTEeN3aql9VfO+DYcuysDnj0LqRqw3T4ZEKaGiLO+9VvkhnsWKBZJatzzl1qkwV4gEpwi5ev160j+qutRhEDHnE/U9X2Xr9HQZAUWfRnTshyFVLM0ddkE1OcTJZGiaA3Psv3H4khy5aNAm0j/H6X8H6HtLM2tB0is+8byfrLsbG59facDpDJaroiF1H5CBrltgMlAx62YdSvr9MJ8wHGyr/y5i5FleliQdnTHql6DlAl26Ch3iU9PdcLHvFBP5vbGGoOWUqQrVYPETZTy5TzGrCf+Bd51FVTpESrSoC8maEc3DVP5ko6GRvMAuUKYs5I9RbvB8F+n7qdYHS8XxF0SCt0LPmNudyDh59fj/uzorVCGHNVzAZubZJ0xmez7JS2VWaXGmlGnVYhYM2+RAXsaPrg5Zbc+Ou0V4VTG7SdlyJWatNuo4GwAt+oJy4+Fc5Nt2X1rOJPWzE4cWW4UZLLtZUZWnKpqlOY1HyXK6rn+BayAgt41cRuw/f8DwPYje9sLfU1NqrfDK9tbr+ndWujPK82jzPuMuJgffaGAGwF/Wqek64HTo
 fVJQkOcL
 NE9sXcNr/hi0LLcjBKpLf1d63hsoFylz/8xrhjLWnYqwGyGMTQgl7fUiBPaeIPp0jKsywN38Sy+cHLy/hxI5e2vz6jz2PYcv2G9WOgDkYXhOtxGEcLefYU8O696cT6pUQJeZPU9ihu1Nkzsv3P9RsWgcAjJCmqmj3Pp1VlxsP8t0jSF8h29OUn+ZHVWZ7l1SCPgNVH9UhXfzwKbzKU23uF/Rq6qgoJ+lsfGYZvAN1BIrveNQ00+ZzwibVCwDMGCwxJE82LQ0N7gi8HBz683YIIbdjOr1B87LA1Qk5a/YmnYdwnVowOATHDVN0aHU0DwEzo/BaCoEnBrMNNBeRCRfhvT9rnqutgl8aOs+uG932ptNWlJcBbQ7wCKFwNiTGku2x11h4iHEwVWgjB6AGPv669MbJYZ8fAfLMrz3okqnVX6jDe2EUp3nG1HYJiRoW4vWlXu4hekl400Kj8ikjlQ8S4ExhPhb02CAlftmJ0zz9I7NR+VV5Lxb2A/c2vmnrg7MadhU3iekhUJr7chDtieS8Qx3ptVGcl0lLOWI1kGxCkrhhZX10vxJpPPKrhBdiR0HpyffEsDTPFY+G/WLgFmCBeMqd3g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No in-tree module has ever used mempool_free_bulk().

Remove EXPORT_SYMBOL_GPL(mempool_free_bulk).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/mempool.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/mempool.c b/mm/mempool.c
index 6c9f89c3f48ed..0709bb227a91f 100644
--- a/mm/mempool.c
+++ b/mm/mempool.c
@@ -702,7 +702,6 @@ unsigned int mempool_free_bulk(struct mempool *pool, void **elems,
 
 	return freed;
 }
-EXPORT_SYMBOL_GPL(mempool_free_bulk);
 
 /**
  * mempool_free - return an element to the pool.

-- 
2.53.0


