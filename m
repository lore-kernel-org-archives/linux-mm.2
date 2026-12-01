Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8E48606A329
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 18:16:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N97hwToZ
Received: by kanga.kvack.org (Postfix)
	id 6DC246B066D; Tue,  1 Dec 2026 13:16:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 68C416B0692; Tue,  1 Dec 2026 13:16:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 57BBF6B0693; Tue,  1 Dec 2026 13:16:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E042D6B066D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:16:25 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 5DCD9C0FF0
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:16:25 +0000 (UTC)
X-FDA: 85496219130.17.FB5704F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id A2C75140009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:16:23 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N97hwToZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796148983;
	b=UG3Y0+QQdhT5QdmxqNeqyc2xxljEgKh+tDjAO/ljeuyvA+fErZR9yE3SGZ55fgvwBpHTZw
	P1WZvKtxhF5GTyzmpBdY2c6pJD4aEZnPTbsBfb07U5u+S7E+3rQ03zRr7aRCb7T5oFedP+
	MAKiGLShWfufN2X8S1A8+aJU6xuBx7w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796148983;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9rGrlqHxHNR3WA60M4g5DjIYv2Ll9xR+iZm3z7oMJsE=;
	b=YnpcBYfhAmoYGy37MJXpL+zMzu2A5xJz/ono5cApgHO3ZWWT/QisYZeeyr/L9a+n8pG1r+
	XWZXHwiOk4COJB/PTDARxZzaT6nhcNjdRUqInarDp7IPsECLLT6hnANb36pMPvKstbIFYG
	VlVAMo/cumazo9xHZrdx8ETOPjjTmuU=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N97hwToZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EA29444F1D;
	Tue,  1 Dec 2026 18:16:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 788B31F00927;
	Tue,  1 Dec 2026 18:16:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796148982;
	bh=9rGrlqHxHNR3WA60M4g5DjIYv2Ll9xR+iZm3z7oMJsE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=N97hwToZhlrNW0oYAEjlIImS3TH96cPALEEjbZrbsKzhq2fmCcJp8OrBSVY0V0xmD
	 +FoX8gLsP26tZUfcCbzss0OH4/OK8RsYd8rIaYcZE6H79FUaTNNc3Bicm/L7N3/TWQ
	 GvIFKZf5SDh7mJqRnxTM2yOg24TF3Zj/40gZRK/olQ5YMSVrLZQEet6xtbGTj2NdGt
	 V/1/9FVVG18vU4qu9ib53XHgodN8ckF/BA7T+5mXfzsZYr8fzfnniYW+qgQYI4sEtQ
	 Hq2xcwnfPECFEu0XO1syy4VI3o1O4lStSG+nlmn3Lv3zKjhwk2I6udw452Vh0fWWzs
	 0mDiS3UIq6qLw==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Date: Tue, 01 Dec 2026 19:16:05 +0100
Subject: [PATCH v2 4/4] mm/slab: clear stale layout values in
 calculate_sizes()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-slab-ai-fixes-v2-4-7419dfbd3bac@kernel.org>
References: <20261201-slab-ai-fixes-v2-0-7419dfbd3bac@kernel.org>
In-Reply-To: <20261201-slab-ai-fixes-v2-0-7419dfbd3bac@kernel.org>
To: Harry Yoo <harry@kernel.org>
Cc: Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
 David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Stat-Signature: e5o4huprhdwx8s61bhetnrer5ksr9zw8
X-Rspam-User:
X-Rspamd-Queue-Id: A2C75140009
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796148983-97803
X-HE-Meta: U2FsdGVkX1/natUgW27bukB9Hkz4udU/Qgtf1+dDQI+lI8PaHnCAoXaRviIGN3IfLoicVwPSJfjWM439o89dj19bJnbTECt1xwK7mR/EgsnXKOofTHGaObtIBbihb1dsQtoqOV4jPBpP0stlX+YfBCesYvOmmppewG7wbFU+qGrVUAW9Oy3WHM5f5TwXE8gOwOeUcYGoHu5hX3JWxz8zyf46R3fomMxA3nBAzPCVkv7nGnTqGwG+d/8MiPnd3+08avZd8EodhoCOH43XFAbqAzBrXhgJzoLo0oVip+oXjf0Q87xT111KcjU1u+abbyHer2qn04GZhxNMAkZ9KdAPONvyvn/i4esC63Jf8Mky7O220M/euO04pW9MaaatDGDyqrbcThKZD1QexkXAEsLdQ8Muoh2JEYwr6U47frD+xkz17WmTOpMAHmhRbPABwig8xildM2/P45k+LvrAGUl3j1owYml7C99S0Dux4oIO3m2UpsvdZfWjWKWbsikbLvRc4htZXTQCs5iPR7qhirYPCNHfUQgY222E3o6M1vmspV7GXAvRNCH9MzajHM8ZH4gfepgMYHD27EXV3ew2BzwOi13QcTRyH+gHbFKWkwangDiVzGtBviHWAZmijwXg4RcA5QMoCNQp+8XNItZ54rT1bHvpRYLALBLm1/AVdqasSJh8+C06bpTR8C4KN+3JIbJ8zIEUkkqV6tu7SsQSr44Giw8WEarguMG9I/n/ROUZ1kvnI3lPiBgXEeLOJ2tW9J+Ds5aHM+LL6g0xxiTATyZRbCbGdh9duty1Id6id/YJQ8d4vXwCqu0ZZaNyVSkUqbXKeLcJJoSkInaktatGPi/16vRpi+5v8OlgGLuJiIahxa/TAI3G6iribFLOyqUYUlSSUxjM5szffxzwOGceuvU90d8VFyV4SsdxsSANr7jf63uCW56unUeSOU7M/1sOViMD0DLjX/f4tw0utugeHzi
 F3K8dVkh
 Oq9wWi1gTv/lLTWCPjJIkYrTw8YfLInlINATpjP25qZyztoCwwQNJPD4bZJxISDqNiuHGyHsKdv2Z0VSsRsUjkSErqnC8Pm5Ag3ZGOAIsYN2M03Z+mXxEj0wUpfWFCMnk/ZzIFYG5nYH0FheN2Q727smyqsHzWnuTApvd9HED9mjCG+83lVvPiUrfE6upyDoEN177FpFV4xkNS4sXHPA1/hzYSLj+GZxnQXn1Asj37e3Ux1fYm0UF6xCAvcAyYjMxaD2iawxJmlD0RB6d2+1kgZ7fWS5g8zsbST4sRaiQS4tvk9xU0X4v8JkMTlUuKHXsZWCN74qw2pjm1b39kdtspfvaAwTUR/j8zdUoV0KcFMsR7QPgp+ysBU5Mtux3h33mZv1TBKyEiLLLWHf+Z6sEs9YZjsN/9iLXDmcyFm+JlLtIPezdXn2WmPsu/n3aBY7B0fcSOCajhI/hfoXXW+JmKsv/g9+/9SrgcrEvXISng+JwE+w1Q0yAslf7sMt7iaLYc4rRdfzjoJL0sT1oWUbU/bO2EMz0Gc8zdHfWsA8/9FgL4Pg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

With O in slab_debug, SLUB can place the slabobj_ext of an object out
of bounds: in another object, or past the end of the slab.

If debug metadata raises the minimum order of a cache,
do_kmem_cache_create() drops the metadata flags and runs
calculate_sizes() again, which has to recompute the whole layout. But
calculate_sizes() only ever sets SLAB_OBJ_EXT_IN_OBJ and s->red_left_pad
when they apply and never resets, so the values of the first run stay,
and alloc_slab_obj_exts_early() uses both. For kmalloc-cg-4k with
slab_debug=FZPUO, 4K pages and no KASAN:

                              first run    second run
                              =========    ==========
    s->size                   12288        4096
    alignment padding         yes          none
    SLAB_OBJ_EXT_IN_OBJ       set          still set
    s->red_left_pad           4096         still 4096

    slabobj_ext of object i
        = slab + s->red_left_pad + s->inuse + i * s->size
        = object i + 2

The fix used here is to reset both values before the second run. The
s->offset is already reset that way.

[vbabka: consolidate the resets in the caller]

Fixes: a77d6d338685 ("mm/slab: place slabobj_ext metadata in unused space within s->size")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Co-developed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
---
 mm/slub.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/mm/slub.c b/mm/slub.c
index 4e29720ee62d..a3d5d3dbf8a5 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -8871,10 +8871,19 @@ int do_kmem_cache_create(struct kmem_cache *s, const char *name,
 		 * order increased.
 		 */
 		if (get_order(s->size) > get_order(s->object_size)) {
+
 			s->flags &= ~DEBUG_METADATA_FLAGS;
+			/*
+			 * Reset fields that the previous run may have set and
+			 * now might be different.
+			 */
+			s->flags &= ~SLAB_OBJ_EXT_IN_OBJ;
 			s->offset = 0;
+			s->red_left_pad = 0;
+
 			/* Created as unmergeable, so it has to stay so */
 			s->flags |= SLAB_NO_MERGE;
+
 			if (!calculate_sizes(args, s))
 				goto out;
 		}

-- 
2.56.1


