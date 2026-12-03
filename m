Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14823606A334
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oi2O4Do/
Received: by kanga.kvack.org (Postfix)
	id D95D46B05B1; Thu,  3 Dec 2026 09:50:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D6D5D6B05BC; Thu,  3 Dec 2026 09:50:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C85636B05BD; Thu,  3 Dec 2026 09:50:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A71B36B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:50:19 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id AC08412071D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:50:18 +0000 (UTC)
X-FDA: 85502957316.17.A2126C1
Received: from mta1.migadu.com (out-11.mta1.migadu.com [95.215.58.11])
	by imf13.hostedemail.com (Postfix) with ESMTP id 8DB4420011
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:50:16 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="oi2O4Do/";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.11 as permitted sender) smtp.mailfrom=hao.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796309417;
	b=cKQyLBJpgccak2flII6r+QejWX0D5djas/RUc4eJyNCTAYfCZa4gtPfo2gSBhHhWr6PBeS
	COb99Cp4Thi7M5UWKJ7Si8gfjnGTUPBl0E17ROHy2FsWqyaME7nx2rFpNAZUkNUVBxWhwQ
	aPfXoQQJl2JTdjRkWX1eQhWUX0Y+Fd0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796309417;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wO6Ua75870FLOSViKBW2NlIoZHVoiKbwwEWIZXdWFkU=;
	b=f86+UsdopXMwK7NFopnW3AU9Em6J9tlEG+d1YHzlbfiOaHDs6ykcVrlHRa8MrG+GskhPhG
	SIFnggnimHLOLBsNeryKSaXvQ+qIO2apw8m6XtMgAMwYuPWYIZSzgzqVH6leNMUj05TsZm
	Xb4KnWsA8Vat9TI0lJkMsFR4cvTMzE8=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="oi2O4Do/";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.11 as permitted sender) smtp.mailfrom=hao.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=c86YPZ76pKx8ieXydSvu7hqzMk+xVcpNoMjBwJDOOXA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796309410; v=1; x=1796914210;
 b=oi2O4Do/4cjljJZpLxEXUvznVXcKfXPWnABfie6Nl0dnCH7Cxl2vFkfeH6JSHoKJzu21c9Ex
 cBVaaf8uwC5/uwiXVA7B3x1oF1YqBHqdJTYPLtpep6bqcGz1t9f11hzj1fOmynXl3BOXUHumLt4
 LX6w9K0Y2DvMe2urvPsVuUV8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 4622d42f232e1368;
	Thu, 03 Dec 2026 14:50:07 +0000
X-Mizu-Trace-ID: 4622d42f232e1368
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:49:32 +0000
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
	Johannes Berg <johannes@sipsolutions.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Jason Xing <kerneljasonxing@gmail.com>, Willem de Bruijn <willemb@google.com>, 
	Mina Almasry <almasrymina@google.com>, =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Subject: Re: [PATCH slab/for-next v2 05/14] net: skbuff: specify
 SLAB_MAY_ACCOUNT for skbuff_head_cache
Message-ID: <axGBYPHMMWPi8d0h@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-5-7c680f02a734@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-5-7c680f02a734@kernel.org>
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 8DB4420011
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 75779d9yty5bbg39ekj1ame9oz433btt
X-Rspam-User:
X-HE-Tag: 1796309416-69512
X-HE-Meta: U2FsdGVkX1/eBzfZf+oqlHbaVeBo32O43XgnMNqxqsn6UOMEDYgXpheQAEasiPsNZijurfd+sck+ZUqS75WaoHK4dtC/6A6bP7FWgGwNSmV1kS0erww0PzWEcYSWszrqpSWbJrXGhVFKqNfXn3R/49QZu7xgEkOy7/jaw2w2WOLTOma79zgu1/i0fedeXqyDzD3VFxrPY0TuocY5sWwFt7ffZBp6QdLua8JMP9K/qVJT7EnnVaep1Ka+tEJRYQolfGcV570uquMMhV4HHqroDv62HoyFSRTsa0S0yS76bF6KJ/HHMv7DGyj5+vYNOz6XLZMHAniXE5sdlHdCZ8D2nW3Jon21NjbV/aNFEyXrsttxHJ6CSPEjYp15NptNgejvADzjBaYqBrp6QW+gc3IOdPkdkVr6CjhAwwAwf+YvagZ/PTFSwRFhoz+eyql3A60MIPhxxayxILccXRg/niIIA1zGN0QnGzMGS0H+KlObHCH0oUXUqHPtUdf9U//I+G85kKzd2IaBIpWQXX8Z3+6fGe1/eaNwLvXJNDfUYlR0KFvrNotNu7Isfha1aJFDd0+YxQfj1rVcL4FDFxTMzfDPcA7ZutkVey0KYLod0dPA097OTz9p8YAGhPIf9cnkLHy2UQmOpRQMtR4RRAElgO4phE4YgIkWSLVZ2/FZxGBrr11yrTJboiaru4MDdS6Ltv7dyA56g3gf7PlW7Q9plEeaU/CPjCN9wTODv84e1sFLGRjtoTTpoWoa/3Sk30T+6ygu4wX1Ll2zEXpf9/oX2+GDyffLG8AbAYVfONw407ppCLfFMe911TZYl6WKKvIyZUF5lqev03Z3yGucskWcO2C8a8rbpGBY2M+un8UCsOYf3dSfMp8r5rSpD3EIORpOuxblTAP3lJkXgJtEelSvSImLDIj7MSpRGZP4EKNIYnQ+m9PuYjw+IoKmgP70eJHUj4qIekkdcYK8FaWCt4ElL4E
 rFmwgjIX
 vHZaDVsrXMBgI1AehlKnI9Iqrv8/UAo2gFf8mHInz5ILHcK56oKf83fvacvtT+ZJruRTtQMrCwlpNPzpUL2n9O7GZoL+oGURxm6+G4pzD4bNq3tyWUeTymBQQX+l8r9EyM88x2KvpeoRVM7Z25ywzlFrTRpc9XN/vVc4pIAWZ3xwgbYwz0l2JpQOQIblGGPvc4d+8WaKQYqLa44QVxZhJ4S878IPOUFJNhozwc6Kp63bKs/rvVKVKOZHvjhQacN1uK5JICd1EN6quzF1+W3Wry94l3XKGufGSjUeK1yC1xnNAvTYA3HoHgOgWqioTx6VGvejSnyNoYc5Td8sN9ZuVDNIgXui0dLXcJTOl+pohdLfmCmcO5cNXQtzxhSRLxxHp1JGov0kjiqzzfScJF62BxMmL1RL4nv6Qxw1RITi/zTeARtceSpiBzAqpDJLGOy18r486rwoRkuYN3jnha+SDFYonTGwot41TE3EyzqPaP+ErJOhxfQsdD2HzINvhrxycUlMZt+f/Olw8HyZLtYV7bKKMt9SFPFk0gcmGyo1hou1N+DL6ZN9BRzCnstDnW6DScsGQCGd77IO3/iogQ/L9LRjVf//pmE9xrtEaxmWFGg2IovZDeLv8WYHYsK8FNb/8UR8xS0Cx6n93Y8V2jGMajmOhGBHhdsfYdIolRFeb9TQcIV3PlC/kWgQheUEYU9hMbNmVe2TdyUWuI4Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 09:37:06PM +0000, Harry Yoo (Meta) wrote:
> AF_UNIX sets sk->sk_allocation to GFP_KERNEL_ACCOUNT, so skbs can be
> allocated from skbuff_head_cache with __GFP_ACCOUNT. Specify
> SLAB_MAY_ACCOUNT when the object may be charged to a memcg.
> __GFP_ACCOUNT without SLAB_MAY_ACCOUNT will not be allowed.
> 
> Path: unix_dgram_sendmsg() -> sock_alloc_send_pskb(sk->sk_allocation)
>   -> alloc_skb_with_frags() -> __alloc_skb()
>   -> kmem_cache_alloc_node(skbuff_head_cache)
> 
> Cc: "David S. Miller" <davem@davemloft.net>
> Cc: Eric Dumazet <edumazet@google.com>
> Cc: Jakub Kicinski <kuba@kernel.org>
> Cc: Paolo Abeni <pabeni@redhat.com>
> Cc: Simon Horman <horms@kernel.org>
> Cc: Jason Xing <kerneljasonxing@gmail.com>
> Cc: Willem de Bruijn <willemb@google.com>
> Cc: Mina Almasry <almasrymina@google.com>
> Cc: "Björn Töpel" <bjorn@kernel.org>
> Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
> Cc: Jiayuan Chen <jiayuan.chen@linux.dev>
> Cc: netdev@vger.kernel.org
> Acked-by: Jakub Kicinski <kuba@kernel.org>
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  net/core/skbuff.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao

