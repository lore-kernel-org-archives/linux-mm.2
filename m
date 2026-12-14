Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED08B606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=P0GiCP+c
Received: by kanga.kvack.org (Postfix)
	id D40C96B05B6; Sun, 13 Dec 2026 21:14:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D188C6B05B7; Sun, 13 Dec 2026 21:14:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C2D926B05B8; Sun, 13 Dec 2026 21:14:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 9C6B36B05B6
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:14:52 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0A1F61201F5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:14:52 +0000 (UTC)
X-FDA: 85540970424.13.5D3A373
Received: from mta1.migadu.com (out-226.mta1.migadu.com [95.215.58.226])
	by imf01.hostedemail.com (Postfix) with ESMTP id D02274000B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:14:49 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=P0GiCP+c;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of xu.xin@linux.dev designates 95.215.58.226 as permitted sender) smtp.mailfrom=xu.xin@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797214490;
	b=04vYWwoR0OuxLxjyBZphpqnVH/ODKRKglTqIdr2DeSyqXikzEIByLpP3tSIaIYE+yGCJc+
	qF4J3z5dCOEOEG4NUHxLoCjdEYzJbORO7yMag8OtnLgjDi+rsa+WvaNhM+kPjnX6dBQ/I9
	+EfwQhvaTpGeF8TmUUR+ezt2+nt7HnA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797214490;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5y1nrJ86/SRArltmJq8WnigT7c62yhBafQzIqxP3IiQ=;
	b=1gCI1yF1SPdtK/zEPcT/7YXtxTNgFQMkfRFQNyR1ZL6n0I6+xK0tLNmeKFKPZeG3WfTa1w
	AcCsB2edmuG2elqgR1fNeRvV8qngi8uhrMMUgU7ePjKP29kdggpL9ufm5z9b/OyXJZf0IE
	MJwEDUfC6fwOoCCKP0IV9vyITpLjqrw=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=P0GiCP+c;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of xu.xin@linux.dev designates 95.215.58.226 as permitted sender) smtp.mailfrom=xu.xin@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=miH5aNzd6bB41ZdcYcwdpSLSMSn+WkLwa3Pa4SOd2Co=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797214488; v=1; x=1797819288;
 b=P0GiCP+csIwLe4KDL1q3yQQNZuW5n/Zz4D4IrjdajNba5HcVLxEAAu/uxwg0MFSBS6WLi0TI
 4yIxDFbE6G+weeen0hsu+27y7QCEl3PPBYGWnHTPzKYeXPiRAftRlySAAW9gHjIFYgZGlkmVE0y
 qnAivsrhnNMlfcrPNbapMYAM=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 0fecc63825987ad7;
	Mon, 14 Dec 2026 02:14:48 +0000
X-Mizu-Trace-ID: 0fecc63825987ad7
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: david@kernel.org,
	pedrodemargomes@gmail.com
Cc: akpm@linux-foundation.org,
	chengming.zhou@linux.dev,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	xu.xin@linux.dev
Subject: Re: [RFC PATCH] mm/ksm: use checksum to speed up page comparison
Date: Mon, 14 Dec 2026 10:14:39 +0800
Message-Id: <20261214021439.204482-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <89e64c5d-f317-413e-9fa3-9b7e0a7f0f5f@kernel.org>
References: <89e64c5d-f317-413e-9fa3-9b7e0a7f0f5f@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: m4h7wxpkcrnyqc8xbyyq7qpgp96qg5jj
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D02274000B
X-HE-Tag: 1797214489-46009
X-HE-Meta: U2FsdGVkX1/950Heqio+5GEnYHk7FUbC2h69ebXj9nE6Axab1FFIDR2pXg0hIXEK6uctQQTRAzAmQzX3HuBcWo1PhE9G0HTD9MTvX50b/zJ96Z34OJDiqvdVQ7CC817499GgqAkYmNbq0veCp7tOisf6/sygfFXOyGg4YGlwC2zKq0bSb8oR9tMQnzMUK66JREQ/0+1RD7TSNVvJ7ZyPmN35AjCyAOAo1oUyJQZWgrmrWYOFvU74zz9jCH4Qvjg9DaZFJucdZrQZ3N0DwNAVff0Tcg5tshpXthctDz9xhnhs/1T1RNcp9heuzG9o0R4DSWd2ISQrWeP/WpDgRy+MZ7w5LJaIcIYwp26KdP2faahU7JB7+UtMCHVmpBdNFmPLkKDO478AK3oMB9bIw+ofB5Bn5OWP7x3RXK7v8pWYlh9Pi5be2jaPgMnEQ8N3ylI7hTpEYdwdbZSrQdmOVa7fWLTaZmlskaORwmPKSmYmlMT/27VUKclLRH3BbndAUhNhJK7ORjNuzpXrLq2BvQQgt5UAy5R9knYyXTTXYY/W+gi5dR9bsmQFb/U7I0YYJy+YdndlrMwqVFasKuMOLPp2m5IJEuc9ggcAjdPVQNAbihtD+H83DBkbzl5k2N6erSOqFiOYXIu7GC3Nq4xqxdvTk3JpCwqcMVVBgK2/kLVM7NPq7iH6WXqihba9W5kqZSddAYhoMiQbzj1U+b0vBtj7axOFTLbRF+GxDppRCK1XMQvOQiwo4iRli2vi+OawrXl1M5o2ECxXlVgiuoM9NMSqkNrgkWrUVuaUoDiYJjwQ4tCg+6mT1Jdr82yQpPkkcI1O3Rexypk+DW4y9Cvipd5VAacWWY7KU7yEqvsvcmOgOC1mglAd4LAEuEh+3txqQRcAADIgXLa4AwYzLGZqAX0R0caTdFjZLQiblSPqFNkYE3VitXetdxGAwpNNVxAEdoHpPyR/zYXCTun+2yQDcHm
 DZJNm+YO
 /6M6BvLzve8qemV9vqpuX1Ybd8Uv5CHvHS2qigSO0+uPH0gP33ipb0vlcN3MeQCd7tpHMgZ7Ww7dLS3PeMAeh+DW7Flsy+OMVbPNL3of59hdySeQkAsNjmpz6hppTEPo1VZhCTS5x7BbcoX0Cyea9iFsTwphkq6IbGUTwTdSos3aYgAbNB6+rZkiuI6bDgkEZSQ3JsVdhoH3p1+xukc/STZoyWT3k7ObAooEdYGMUXnrKGcLMzzwqo9ggnrO9U2sWomTtB05DvI71Frzf9sARG8HXGe4HUUFjnbfeBmlfOhl0rSjSh8cEu+0jbM6rXzwfR5ZAIywxSbk/tvQU6tz37YamoJCcOszAsCvxhJCY2ipbRKcA0f6jPPjtHsg6FDQGd+qcs+5ff5WedPp2TOvhgYa+uoNaeaskcfQ9gZWrmsMSOJV+xRHlgabmDg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> >>> Configuration:
> >>>
> >>> echo never >  /sys/kernel/mm/transparent_hugepage/enabled
> >>> echo 1 >  /sys/kernel/mm/ksm/sleep_millisecs
> >>> echo 100000 >  /sys/kernel/mm/ksm/pages_to_scan
> >>
> >> Given that the default is 100, and sleep_millisecs is 200 ... and it is known
> >> that frequent scanning is harmful for performance, what is the real world impact
> >> in common setups?
> >>
> >> IOW, do we even notice / care?
> >>
> > 
> > As described in the KSM admin guide [1], the default values for pages_to_scan
> > and sleep_millisecs are intended for demonstration purposes rather than
> > production use.
> 
> Well, I argue that
> 
> 	echo 1 >  /sys/kernel/mm/ksm/sleep_millisecs
> 	echo 100000 >  /sys/kernel/mm/ksm/pages_to_scan
> 
> is not for production use either?
> 
> > 
> > At LPC 2023, Stefan Roesch described the use of KSM in a production workload at
> > Meta [2] and presented optimizations such as Smart Scan and Advisor Mode, both
> > of which have since been merged to reduce KSM's scanning overhead.
> > 
> > This RFC proposes a complementary optimization. KSM already computes a checksum
> > for every scanned page to identify frequently changing pages and avoid
> > unnecessary stable and unstable tree lookups. Reusing that checksum as an index
> > into those trees can further reduce lookup costs, lowering CPU usage without
> > changing KSM's behavior.
> 
> Yes, but the change is not completely trivial, so we better make sure that the
> change is actually worth it in practice.

In our small embedded device use cases, we actually configure KSM in a similar way.
The goal is to finish 2 full scan rounds as quickly as possible and then stop ksmd.
On embedded devices, we generally don't want ksmd running continuously in the background;
instead, we trigger it during specific windows (such as off-peak hours) and expect it to
finish scanning rapidly (e.g., within 1 second). Therefore, this patch has strong
practical value for us.

As for the patch itself, my main concern is whether the union overlap between the
checksum field and struct list_head list is completely safe.

> pedro@fedora:~/tmp/linux$ pahole -C ksm_stable_node ./vmlinux
> struct ksm_stable_node {
> 	union {
> 		struct {
> 			struct rb_node node __attribute__((__aligned__(8))); /*     0    24 */
> 			unsigned int checksum;           /*    24     4 */
> 		} __attribute__((__aligned__(8))) __attribute__((__aligned__(8)));       /*     0    32 */
> 		struct {
> 			struct list_head * head;         /*     0     8 */
> 			struct {
> 				struct hlist_node hlist_dup; /*     8    16 */
> 				struct list_head list;   /*    24    16 */
> 			};                               /*     8    32 */
> 		};                                       /*     0    40 */
> 	} __attribute__((__aligned__(8)));               /*     0    40 */
> 	struct hlist_head          hlist;                /*    40     8 */
> 	union {
> 		long unsigned int  kpfn;                 /*    48     8 */
> 		long unsigned int  chain_prune_time;     /*    48     8 */
> 	};                                               /*    48     8 */
> 	int                        rmap_hlist_len;       /*    56     4 */
> 	int                        nid;                  /*    60     4 */
> 
> 	/* size: 64, cachelines: 1, members: 5 */
> 	/* forced alignments: 1 */
> } __attribute__((__aligned__(8)));

To Pedro:

Could you provide a deeper analysis on the safety of this overlap? I will also
take a closer look on my side.

