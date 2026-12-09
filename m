Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 854DA606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 21:11:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uj/o5YHZ
Received: by kanga.kvack.org (Postfix)
	id E40BB6B05B2; Wed,  9 Dec 2026 16:11:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DF2AE6B05B3; Wed,  9 Dec 2026 16:11:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D06BE6B05B4; Wed,  9 Dec 2026 16:11:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 63EA96B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:11:16 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8937DC0592
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:11:15 +0000 (UTC)
X-FDA: 85525690110.27.A4A6E7E
Received: from mta0.migadu.com (out-184.mta0.migadu.com [91.218.175.184])
	by imf05.hostedemail.com (Postfix) with ESMTP id 61C5D100009
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:11:13 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="uj/o5YHZ";
	spf=pass (imf05.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.184 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796850673;
	b=11JzdeWu2rIfEklcT1Y//m7A6jszqt7AVF3dnxD/4H0TYSNVF6ukAk6sCfTXQkQgSDRKP5
	R9K/dmakji6668bedt/Tw9m75FjZbPDgU1CjvjwtnNGwOEVtBLGoonT8U8hwsbQvMH2PoG
	/K4BLAipS9wCcUiXvfbyh1VdcdxQ4Vo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796850673;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KVwJO7Op+IFl29qKM3NiiBjvdV9IimjDl7c+x/1FfME=;
	b=LbwfxLMGhyBFfTWDXE7OlFsE1zbe13iZi8vXI9R/O1lDpom2reM9t3O8IwHNJnf1Gmbv/B
	8Gzjy8/hgeUARJTy++7fyUCUWFMUnRiOtYl/Sh98jnoD13DvuhFiqDnt1m+0t2FUBRWEpT
	3fC0Kip4mAgv48sdtgIFwC5rNBInRT8=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="uj/o5YHZ";
	spf=pass (imf05.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.184 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=QPx22bd7XM+qJGefiP/5meCKRH5+P0lt3wVb8LfBCyE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796850671; v=1; x=1797455471;
 b=uj/o5YHZL4SHdFuHhupla4LTuLc222QW1ZoqrKDV0Gin0jJq6bbVuTibUGf62YHwCqzw0+vX
 Z2GY5TafhUPWIzV8i7RPbaOzBtB2sbagVUXuPgOdJOZxcdQ/IAUQqLt8k217LYfAS8VFtsed/cL
 QPQCztxMu5B5AgioxneVI61E=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 7efdf83f7b6abe0b;
	Wed, 09 Dec 2026 21:11:10 +0000
X-Mizu-Trace-ID: 7efdf83f7b6abe0b
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 13:11:07 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Chris Down <chris@chrisdown.name>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Tejun Heo <tj@kernel.org>, Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, 
	Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Vlastimil Babka <vbabka@kernel.org>, kernel-team@meta.com, 
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] memcg: cache whole pages in the per-CPU objcg
 stock
Message-ID: <axnD0aX7cuRJVeVG@linux.dev>
References: <cover.1796765403.git.chris@chrisdown.name>
 <070c84d893a085c73515f258fc8db1bad04be3b7.1796765404.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <070c84d893a085c73515f258fc8db1bad04be3b7.1796765404.git.chris@chrisdown.name>
X-Stat-Signature: jhd3q6k8sbdszt5st3hk3eitmpr1q3wc
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 61C5D100009
X-Rspamd-Server: rspam01
X-HE-Tag: 1796850673-252572
X-HE-Meta: U2FsdGVkX19i8wDLJKzZQRJuLJoWiBjcoD9Gcfo7mGSDwZpjpXFE+hou6gIcGGfoArdLj2tTfrwLdonDtw0ib3XKC0h0wMkJkB/99L6vUHg8Bz78jX9DSB3QzasYS2YOi/UHp0XNgWEI6UA1YLxmCuyPhLeEb4tYqAsrYixdjxqovDAoIrXHgySbHTWjSK4nlsoigLoOBLh2xs0e3fVxDqQTlbR9H6/9unhBd/367GjEEUG9LQ9gfah3hvi1GvhNtwq62hdrDLpaYHLeCzmDQ6RMM/4sVApPzpvwxBBfyn2Zvytz2BY+rctUA7EbAvS8N6R9egrU1Q1P8cpEnhrKmrzr0eqQKyJYQfPFCpbqwIj8AlUuzTcyklzH77Uxnh/1aoV0EalDslLOs5C5x2Ka4sb+pF1ry3DD9KkcuA3zeiHfi5ZNi1hncJppOwBNxe9wnUlQWgKJ1WEiZW8jPLowmQSfxvqRuuyXaRLcEA2QKkmBAUNO5h88g9uyrCMLGflM+zsFmg1bPPUIf5b9eQjeOvrGu6tnmELYLkhNbD7fsTp/FK4/fNt1K77zdP0fxyKGrwGmL8JdftcFWLUlBkSRZK8SRx9LDbST186Fr6e8lhNLRhzlYTKkefcKwzIMGKQHfm6N5G11MUYySCwcFf643J5iDAYRTMfUzDjmxpja2N+9E1cFlCn1FXrCalaRBI4exblJyVkZOTimXEcdUA61bFFQUYCjS0rPL0xnx/p1Jk2nGGgL7sY+KrRepMIgjjS4I1Pp9Cj0YzSXGrJoYo7iXJLffjR6D+rCVseBgVjUnpNraut9HadKb4EHv3sGno1ukVEcZmgJfl40pchFKeUbGMJ4aQrIWBu8F49R7s4nxPa2dwykdsK7xmRSTk0k9sVthyvRUw2I9RgTGSWI5pK587hNX9xD1ezCKo8Qxl5tEv9/CCSYtiJZYRvOYW2wsFkNdL9508DmETq4Yo3Xse2
 tplccGUm
 inBogjDjugx/MDfonrCI+9aRArS8BAk28dEvAkVHlfcYZWJCzFNIhEKOp1rd2Xf/plkCe99y9QfRKp5tp+qN0CIqXSPiV58RtYzhK8r5VSHf2UTjsj4WSY51tyHWL5qETrr8+940+AynFgpO1RezJ1iBKQaZKSMv2wyt56wQUaAXOzGElu4JYI6B38T5lWNY8rFLYx/DE/AfDf8oKTxa5CZhiBtsDnrzEEJYfSl8b+KLOmTnGpTF0q/SecXesV4t46ZFlD6C0GrGd5TmAfSINBmM2Q2vvG9NXjWQU8kyChXsPSrZ1bbJUhJyAt2LsMzxr2PdfgUW3IJ07YI0Q1EG3qGAaFFyHStwFpGCimU25SO7aqhEvd1ac4Iyn2R7v9b8tODa2D16MVUHjfVa1lCVYiGZss1z0ggypl9NtzUgnEfgBSFueMTpseW7C5i9B/LIAOTaGjeM26SMcKiJhp3JxF6xXByXQX3CnbxD1UTOd7wgargjsxC2nPA4Sx/DqMV+Bw1kvczk0r35VPW6i61cOjg/W3kxZsi1iHTlcUPVsagxaQKTRjI1Cre93Nw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 08:10:07PM -0500, Chris Down wrote:
> The per-CPU objcg stock holds less than a page of charge per slot. When
> a slot is short, kmalloc() charges a page and leaves the unused charge
> in the slot, and kfree() can then push it over the limit and uncharge
> the page again. A loop can therefore unfortunately hit both slow paths
> on every iteration. The same limit also unfortunately makes whole kmem
> page charges bypass the stock.
> 
> To improve this, let's let slots keep whole pages and drop
> allow_uncharge, and trim to 16 pages when a slot goes over 32. That
> would constitute half the charge stock's per-slot limit, and be enough
> to cycle all 16 pages of a default pipe through one slot once the next
> patch uses the stock for kmem pages. Cached pages then stay charged and
> count towards MEMCG_KMEM.
> 
> Offlining a memcg reparents its objcgs before draining the stocks, so
> obj_cgroup_memcg() returns the parent by then and the descendant check
> in the drain scan never selects their slots. Let's have the drain scan
> also flush slots with whole pages on dying objcgs, so the offline drain
> releases pages cached before offlining. __refill_obj_stock() checks
> percpu_ref_is_dying() under the stock lock and uncharges whole pages for
> dying objcgs, so a refill after the drain does not leave pages charged
> to the parent.
> 
> The drain scan runs without the stock lock. If a refill sees the objcg
> as live before offlining kills its percpu ref, the scan can then pass
> that CPU before the refill updates nr_pages[]. This can leave up to 32
> pages per slot charged to the parent until a later drain picks them up
> through the same dying check.
> 
> In the same setup as in the previous patch, kmalloc() and kfree() pairs
> take the following times in ns:
> 
>                                              before   after
>     2048 bytes, straddling a page             82-98   40-44
>     2048 bytes, other runs                    40-47   40-44
>     256 bytes, not straddling                  40.8    40.9
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>

