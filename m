Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60378606A698
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ArLtnYqR
Received: by kanga.kvack.org (Postfix)
	id 749226B00EF; Thu,  3 Dec 2026 10:02:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 720076B05B1; Thu,  3 Dec 2026 10:02:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6365E6B05BA; Thu,  3 Dec 2026 10:02:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 486FD6B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:02:34 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 453901A072A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:02:33 +0000 (UTC)
X-FDA: 85502988186.12.4A0B161
Received: from mta1.migadu.com (out-49.mta1.migadu.com [95.215.58.49])
	by imf19.hostedemail.com (Postfix) with ESMTP id 499661A0010
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:02:31 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ArLtnYqR;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.49 as permitted sender) smtp.mailfrom=hao.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796310151;
	b=inBjor84KJH4oavv8B4Xt6Z81MSh2WP0f8aogMoQJkdaJfxrlWNDResj89vb2IjBObbjYn
	e20FT81Cay+gk9Gr0cRCOrygCHjxhELODHnilSimOe1S7ZjdGHrc8a7h00QBzTpKZafHg6
	qaSWBg2msqx0tOtAhMSsi/CvHQFQQRg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796310151;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ahkvBuSObCrPzJqDGpc9LIveICW28dufuhf4Fq01vKo=;
	b=ydkhyPaUOWBOT9R6zy8EDzjuXHkWVom2ndOEhgE4tVyDaHJl/w6HtjD3GDwWX1JIU1v9rr
	08MhO4MWwd7fMtY/zM4YXv8v2lNsasbXrC+v/nnnIQ8Fx3sdvutCWpCqoI3tCiTRNvq4JP
	n3IbBHRYisqflGvK9NqdONFCNJjzSBA=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ArLtnYqR;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.49 as permitted sender) smtp.mailfrom=hao.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=T6/oxiQU1IuLM9EW5X0Sv8qcb1Ys/0XOSNuqJK/tMT4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796310149; v=1; x=1796914949;
 b=ArLtnYqRAbhM2KFjWsOubzqjQ7c6ttatY/hr+DyC3TGWMUkgNG12HxlrBoFqd49KZEzeM4g5
 l0il6Qm37B4domC2K9+pLkKZlCi70FZ4qrkSV+t5/LjvWcYj1D13HCwEQxhb7RCPpqc3TE7LlP8
 yuQSzulO1mB8JE8JO4AsINis=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 032807d8229c6890;
	Thu, 03 Dec 2026 15:02:29 +0000
X-Mizu-Trace-ID: 032807d8229c6890
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 15:02:02 +0000
From: Hao Li <hao.li@linux.dev>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	"Liam R. Howlett" <liam@infradead.org>, Alice Ryhl <aliceryhl@google.com>, 
	Andrew Ballance <andrewjballance@gmail.com>, Matthew Wilcox <willy@infradead.org>, 
	linux-fsdevel@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, netdev@vger.kernel.org, Kees Cook <kees@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Amir Goldstein <amir73il@gmail.com>, Casey Schaufler <casey@schaufler-ca.com>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, linux-security-module@vger.kernel.org, 
	Richard Weinberger <richard@nod.at>, Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Eric Dumazet <edumazet@kernel.org>, linux-um@lists.infradead.org
Subject: Re: [PATCH slab/for-next v2 12/14] hostfs: specify SLAB_MAY_ACCOUNT
 for inode cache
Message-ID: <axGEU_WtFGtDDxNs@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-12-7c680f02a734@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-12-7c680f02a734@kernel.org>
X-Rspamd-Queue-Id: 499661A0010
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: x8z4t13yjbs9tsryfrjjyktnafij7ze5
X-HE-Tag: 1796310151-844644
X-HE-Meta: U2FsdGVkX1+eSBo7LDJkrB0z5MoSD/Xqo2V4WVLQ2Ecw1zwmoqF5heAJRIys+PRbCc0Y0diUdroM9YircOovzarOvu6iqladXT87JbrZLA8Ssp+dTpzxztxepJhmDAq/gOj8UXAUWsaYxbX+O9Huq3BJYo47krKZFegzVfj3XxMfaXIzUwdn8usqHISFgdi/CCNZ9n9p2uryfA/tLhjvwOOp/G/PvJt6JFyLxtLael9sPHOBkMnR7bdMuJlj1m+gLqdItdJWbEIzfI2uGLv4AW89Iw08sigHV8JkwHf9ibF5IpAX8XLfxCx32nxxq6NCBNXfd4X5jNW8exeydM3TC1uvXuzOdZ8IwZm3mX0vidhjkOS4bshuFky0n5RJj5G/QiiDzlNJvXxTmNU0zoKHOGz2ONRS9q6nbpf2/5HyqUrbp/Ay/nwbZY+vduFyANER27efAqrC6rl8jR4Kdnh1hauN8fABoaPhfGgJL1fGBLci8Cn03s2sDRRpZN+myaxIi00PH//0q/484Zr2PxhxTECQ24xY/hSYJ3CYA6egDfbI/fNPGCjbM5sYO6ngq5hq0McSI3/iIV7jAGaUe5ZQnUaZb7/ueDbP9SyzSlTqFtt3pR17ETDTHHHSzleO44k3/Iu/ptV/fvwAX1bSTMuKVuGFUi7WHBdc+dFHpqSj98xqRsNr5NntrQDyUHxXMis2ZOSP8triZxyJ+LuT/smhoMJYpsYla5M8ydfb+NpLn9oXsOlSnnv4UZJ97XoQK8UzcHgh8CHSGQXI+1aSB5cRRzMdKBm/p2tVYC/T7VQcNi6UO29fSiDDjbhykKxTbQBVSikotVa4i53EO5fmLid+ikyXFmU4y0wt2pR/BjF3Jl+/IqqEdm36LuA/0B/WT0GXjH88UBUnzR97u6ser9Fig612fELNSVxRnDHmfzb3jTkqZrZICldi7PbdSgjNiUwZVnJCPadOwGEr4SwS/yx
 CgHn/Az+
 9kJmhmmp4RmdpONXi81Y+i7I4qPblYREsi1845x3om5/a1Bx4LrTuMj0DXtbcLvgCT/MatwnmuP+/qnxT8puVePoghsFRUKZYZ1h9oagFp2RQYW/T86MGBLdAN5Sui7vMKJjzFih06wBoT2EUVQyYEvM/6uvhWKk7fYjmlalIkFf19F/2xjvGG0s/WMOCsYdLam26yideZ2Bh7Fcn2O7Pn5JAaKMIdxw8WNhMXF4Wza9NMD5sHfyzmGxySeiQlLB60eurGinj8sUhXkL6FZwdnMUhGeWkw4SoUU2babs/LEs85uIkQuYVwB16nXqsyKReBhuQtWuKhPzy8icY0xFO4XLjE7IoHPZ+akTxSW8YEZmZ63Dt+LDcCluUHGixEQffmGcUruijazY8kN8DhMTyiIX3EYKYXKoqQGke1IkeRz8GwfNPp1TDReW9aOP9Lb9e4pvZOVQzBdhE5qVpXrpCrORkIrqZKUmkvoL0SkC+XGU7DJAIYVC/YApGOqCQzHALc0ylX2J1KIrP+6SXoAaG4Ii74TyWnbkWtX6efPL4l/eviD2OHsq1aWrIwou0jHVI/NURDjryPdZ+7gXepvLEXxpMRgu6mVYY3fdx+W8TUITypSk48Ki8xd1S4rCoocNpnnv7r4bCMPu0BfQWkTExYmsRHY2dyF1QAwXB4CYJufDsPQ4AidmklxqmknM5WHoPDik0byDXMaiuzZkugDBseahR7qdVPtt2M3Qr
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 09:37:13PM +0000, Harry Yoo (Meta) wrote:
> hostfs inodes are allocated with GFP_KERNEL_ACCOUNT. Specify
> SLAB_MAY_ACCOUNT when the object may be charged to a memcg.
> __GFP_ACCOUNT without SLAB_MAY_ACCOUNT will not be allowed.
> 
> Path: lookup -> hostfs_iget() -> hostfs_alloc_inode()
>   -> alloc_inode_sb(sb, hostfs_inode_cache, GFP_KERNEL_ACCOUNT)
> 
> Cc: Richard Weinberger <richard@nod.at>
> Cc: Anton Ivanov <anton.ivanov@cambridgegreys.com>
> Cc: Johannes Berg <johannes@sipsolutions.net>
> Cc: linux-um@lists.infradead.org
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  fs/hostfs/hostfs_kern.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao

