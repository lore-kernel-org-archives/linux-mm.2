Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E95E0606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 18:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Ne4sqPlE;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=7QGVv70C;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Ne4sqPlE;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=7QGVv70C
Received: by kanga.kvack.org (Postfix)
	id 130746B05B0; Mon, 30 Nov 2026 13:48:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0B95A6B05B1; Mon, 30 Nov 2026 13:48:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EC2826B05B2; Mon, 30 Nov 2026 13:48:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B751B6B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:48:29 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 257EBA0BDD
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:48:29 +0000 (UTC)
X-FDA: 85492671138.19.2B75A41
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf14.hostedemail.com (Postfix) with ESMTP id 089AE100014
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:48:25 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=Ne4sqPlE;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=7QGVv70C;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=Ne4sqPlE;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=7QGVv70C;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf14.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.131 as permitted sender) smtp.mailfrom=pfalcato@suse.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796064506;
	b=3CoFDXctXhtBmKE4lzsOla6xpszxmfzDCHB7EZpK3zZmVYM0iXX+3uVCcAikTP8DfVhzEI
	l0JRa3axSvh/jGnsIC2nShB5Zw7mqOt7FpF20Z7k80020QJWv9HNW9rUVbTt2Q72IefI7X
	oRBfWkDoi22QKZSKo0KmUCYqopvFbs4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796064506;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uh4pdAv9bG6jZEOPd6P5saCUeiUGvyeT7S/Blga8w/s=;
	b=kNnLRFgv0fQbOprgnAIh1mmLxL2uhGGgZjk3YCXYA/KQ0/q0JrEpzz73vbOaOPC9MZecGN
	hY2PIfwL24wtrDEWoIryh3m698NOUNyfwQTwTy8V089uy97fW/v5mw6fzBVNROUK+m90qX
	1Zw9a/OADVGYugj/R4KiOqtRQa8Ny4U=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=Ne4sqPlE;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=7QGVv70C;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=Ne4sqPlE;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=7QGVv70C;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf14.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.131 as permitted sender) smtp.mailfrom=pfalcato@suse.de
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 1981F1FABC;
	Mon, 30 Nov 2026 18:48:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796064504; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uh4pdAv9bG6jZEOPd6P5saCUeiUGvyeT7S/Blga8w/s=;
	b=Ne4sqPlERM6jSiOafThOBUYY6x/CeUGpeG/LiqcA8eFnTNa8eCiSCaRCt3UO8t1gO+lrQz
	9h7X6qiNuEclXu6aiU92/oWjWyKTPlTX9JMoD10bSsn4NemfyffSJJod5USf5+P74Tz4WK
	Mx8jXChlHb4FOZvJSQjtP6d+feXb3PQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796064504;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uh4pdAv9bG6jZEOPd6P5saCUeiUGvyeT7S/Blga8w/s=;
	b=7QGVv70CS/A67SEmHB020EBb1HRMovcxyyOq73xJv3opW5rN+koVt8FdOnHCVOHajz4OOG
	RTak2rbjhbU+ZYAg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796064504; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uh4pdAv9bG6jZEOPd6P5saCUeiUGvyeT7S/Blga8w/s=;
	b=Ne4sqPlERM6jSiOafThOBUYY6x/CeUGpeG/LiqcA8eFnTNa8eCiSCaRCt3UO8t1gO+lrQz
	9h7X6qiNuEclXu6aiU92/oWjWyKTPlTX9JMoD10bSsn4NemfyffSJJod5USf5+P74Tz4WK
	Mx8jXChlHb4FOZvJSQjtP6d+feXb3PQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796064504;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uh4pdAv9bG6jZEOPd6P5saCUeiUGvyeT7S/Blga8w/s=;
	b=7QGVv70CS/A67SEmHB020EBb1HRMovcxyyOq73xJv3opW5rN+koVt8FdOnHCVOHajz4OOG
	RTak2rbjhbU+ZYAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 32E7013408;
	Mon, 30 Nov 2026 18:48:23 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id D3KSAPfEDWttHgAAD6G6ig
	(envelope-from <pfalcato@suse.de>); Mon, 30 Nov 2026 18:48:23 +0000
Date: Mon, 30 Nov 2026 18:48:21 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: Chengfeng Lin <lin2530632123@gmail.com>
Cc: Dev Jain <dev.jain@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-mm@kvack.org, "Liam R. Howlett" <liam@infradead.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Jann Horn <jannh@google.com>, linux-kernel@vger.kernel.org
Subject: Re: mm/mprotect: testing a zero-offset fast path
Message-ID: <aw3ErpDOoG3FBr-C@pedro-suse.tail5790ac.ts.net>
References: <CANGjgd=LeQwXaV0nH3wojMvZDQbBJV06jpGcd7BoYp9qzdEPew@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CANGjgd=LeQwXaV0nH3wojMvZDQbBJV06jpGcd7BoYp9qzdEPew@mail.gmail.com>
X-Spam-Level: 
X-Rspamd-Action: no action
X-Spam-Score: -13.51
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 089AE100014
X-Stat-Signature: dopt4csodrjbz1bkme3n5r6diitnc9o7
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796064505-975771
X-HE-Meta: U2FsdGVkX18RUzNMcyahoXpuzgWJ4jJHYBRqPk+6qtF2a7xvf+BAxooF3w/8E2/7UHG2marI6XWboBOGRSpAqb8VmfPtt4YG935fHvo9LbpNlF1ueMFkTeqROG7TPfdIATL/JAPE3QfMS2Mm44qzEv8p4wuzChk3446ckq3O1GLMapSXU+qG2nLnL6MKWg8GZ+rc02UcjuBW+oGBo0xSwwknrkRcJDVpw7ETdqlowpmTFqcwxXyBdlTIGduYfhXYAleoSmFRSYsr93sia1QneW2FOWIvHBFSdCK9vy98KKEWRN+DtURr9eBZXUEf2RBg8N4eLQbahSf0JcnxjmgHbVwdRORCL9pB3vaqYUsnHvkXsdlAEMhwuEJyH5CMtErSNQtk37nXIwzbQ/U7EAn3V3Po1e+xuy+qJoPnKDOehLaLHuBwD2ILgh+YkrEAXGMqjqZZq2envGYpRr1n2H+Q6+bQ7EYbGv8IU2I+iRN2c3An8TAxE4pYVUw2ando8Pdhd5IwJO4YOUN/1s5WwHh6H5j+dBI9roaIng+s8DWHWt8zED5BTQ0Air4BLpqX9RFH8a3RnzSQBqrHUm3pOpbEsfzsaMFPEhd1jrKnpt7olSuCD5Ni/WKGS2/BohIvAn29gs+EoYR+Ku/mQPVVjUn+sKcnsngUXcbAr+34KMVRpX8obAvSvTVq2PWuFS+T6wrkJWfCTCZYLrVnunU+Tn8bsjsU9F0VF6Y99Kq2OTyHIPKxzOhDqUrD9jX0OtySbkR8DH0fl3JaVOefmlQLAtL7GrUpdYrR7ouReHm6UwmTpxnYI3oKdFAyeyA+qPBieL1vIWgqRPsh3nrpOHdnCGNojRoE+IU5252LU18oB0GgAJSPT5I3h6BUpsHV+rafugjyKAo3UQNGbHtLqVHd7+gFu8Jsnff45oWkbw+K+cRRokWkq8VckSGXpHugiNiRuE3+Gv2/EfQvULKeg2sDrSG
 fNbcgbNJ
 J5boyatut9CImgiusqkbOtp8P9Xjj+6hqzUT8L11yhMaC51hefjVXbu3lrtFZcGNKgQMmoWHKGar54uDEuvkIw7IFWal2e3S0OOEPpfyGB9TBHF4IzkFlv/VQL1LJjX0wt03AoMP8cPdV6dHCb6WaiUiACwuoo+5OsUqO5K8Y9lW1lc+lz81xqc6vkxmG3iNhWsdS+qOu3RKgZzcMsXjBDW1CH8eQUi02Dsj0WV87c7WimgxZtK/TELLFV9zF2qn883ctI2rkn3rtTyh5aMI3xxd1nC8lNk8c/ZVr5zEvcIJES1eav8aRoG986MsTi8zI7cgFVuWPS3N0f5w+HiE9bZ2kEFv2eg2BG1rtkjcrMWCE2o6M2i5yaa3kC57mdgAlcK4DDZydPLk7fuKyYh1GEMQE1EL7IrrL2nTo
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 05:21:47PM +0800, Chengfeng Lin wrote:
> Hi Dev, Pedro and all,
> 
> On bare-metal x86 (i7-12700KF), I tested mprotect() with the libMicro
> benchmark used by MMTests. Before timing, it writes to a private
> /dev/zero mapping to populate its pages. It then changes permissions
> between PROT_NONE and PROT_READ | PROT_WRITE in 128 KiB requests.
> In a direct-parent / cac1db8c3aad / direct-parent comparison, requests
> took 8.1-8.3% longer on the commit than on either parent run. I saw this
> both with and without reading each page before removing access.
> 
> To isolate one cost, I kept batching enabled on v7.3 and skipped just the
> two pte_advance_pfn() calls in prot_commit_flush_ptes() when idx is zero.
> At offset zero the subrange starts at the first PTE, so neither the old
> nor the new PTE needs its page frame number adjusted. Nonzero offsets,
> protection commits and TLB flush decisions are unchanged.
> 
> Means of nine uninstrumented runs per arm:
> 
>                                    stock before   guard only   stock return
>   libMicro with read-touch,
>     us per 128 KiB request            2.462113     2.377241     2.456938
>   Separate 16-PTE fixture,
>     ns per NONE + RW round trip      2669.41      2591.66      2676.70
> 
> The first row averages libMicro's default usecs/call medians from all
> nine runs per arm. libMicro filters batches within each run. With -w,
> the pages are written before timing. With -t, reading each page before
> removing access is part of the timed work. The result is time per
> 128 KiB benchmark request, not syscall-only latency.
> 
> Request time fell by 3.45% / 3.24% (about 80-85 ns) versus the before/return
> baselines. In separate observations, all 8,192 batch queries returned one
> page and all 16,384 PTE advances had offset zero.

This doesn't match my expectations. What architecture is this? pte_advance_pfn()
is a fairly simple function with (AIUI) a fairly simple, predictable branch.

What's the difference in codegen? Could it be some artifact of code alignment?

-- 
Pedro

