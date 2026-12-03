Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 23C946072C68
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qnsf00Hw
Received: by kanga.kvack.org (Postfix)
	id 4ABBE6B05B5; Thu,  3 Dec 2026 10:00:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4837F6B05C0; Thu,  3 Dec 2026 10:00:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C4006B05C3; Thu,  3 Dec 2026 10:00:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 1CBDB6B05B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:00:32 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 19E2FC07B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:00:31 +0000 (UTC)
X-FDA: 85502983062.21.D5D0985
Received: from mta1.migadu.com (out-222.mta1.migadu.com [95.215.58.222])
	by imf13.hostedemail.com (Postfix) with ESMTP id 2DE2E2000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:00:28 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=qnsf00Hw;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.222 as permitted sender) smtp.mailfrom=hao.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796310029;
	b=LYgWqGTswU0N5e5hwGMug1TNZ33L4QOO8HZ+14cGSlNJGtM5EhIFF8pApZ5i6jywvcoLIZ
	ZXVC7FGlwO3NlWEp+9fwKI3PD65txn7BfSvPCd59VLeByiS+oEyngly7eQyXLmrOE0F0ij
	uWTm05xBwK2S4faPu1UHDux8P4AW55E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796310029;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jRQATDvTtzT7vRg87orGDwrUhnC02dLg0/D9TYRWRwk=;
	b=8W/GGzYr8Q+rgMvVSOtBKj01zzd7FPNkKneqzqIXfL4GRghXWuOf8MX0Imsxmz+B+XZJJl
	oKG5FtefhyqJuIztxAfduztr+0tnAeRrN9j8+hWNfZtXbuZjeO7qsUrXKpA8RFLSkM0j4H
	xTLGCU/coCXAaavYA/H3qUFdWSN2/xM=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=qnsf00Hw;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.222 as permitted sender) smtp.mailfrom=hao.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=AC/uyxytAGkOIejkJl5QnKG+bcfmt4CB6pLRoCbuB5g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796310027; v=1; x=1796914827;
 b=qnsf00HwK3v1Oo7WMl1K9h82Pzl7d8pNvaWeG2LgtWHjH7TEHpBtSdtq0cDcgkwQrfHoXUb4
 sQ+/mdqasYIuoSvCy3Yq89/NQz3XKN/uPG1RA8X+4SLnYEG843XEqcwkvqWFVB+GsA7gI46J9nX
 UdMsMg7S1oCDcqHQpOtdzZ+4=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 3d21167791563ecd;
	Thu, 03 Dec 2026 15:00:24 +0000
X-Mizu-Trace-ID: 3d21167791563ecd
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 15:00:01 +0000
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
	Johannes Berg <johannes@sipsolutions.net>, Eric Dumazet <edumazet@kernel.org>
Subject: Re: [PATCH slab/for-next v2 10/14] fanotify: specify
 SLAB_MAY_ACCOUNT for event caches
Message-ID: <axGD5HWicb03RJ4K@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-10-7c680f02a734@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-10-7c680f02a734@kernel.org>
X-Rspam-User:
X-Stat-Signature: hzbrekmpqcbh7ikbuhf3g1bjiq45fona
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 2DE2E2000E
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796310028-355766
X-HE-Meta: U2FsdGVkX1/uwvCXzoehg9g3VGNhKKNpZHsTY+1a/o8cjWXfwUdn0UanBhUanMpdkqyDw57bwrCTJGBBaGZWtytXvD8EHm/dDcwftKVjJa/KLr/Z0cfJa6jB8TvGzodUQMM0Fo+iUi4JJnRUZSGN6fPcVSfGQbVccyKvveCGj8eRtKf10yLOBtdQGfJld5hcWQfAU3GRPRp3DgwWgyRNY2SQUOw2Q59OerlvYPHMktODaxchrsMK6L2oXkGnSTBCQmw0fZAp8VZEeidP/Ye5GoNVi9ljHgTlvQ5xWOmXX/6kGRnQP/MMijbVjTHpcX6wqyJEkVVRB5lFyMXmaQCnWCVeVFiCJB++0X3kZovNscMElmsp45n6dlM7cLUSy+h5WlkkOo5nDJ4fMCMlZH/d9c3BeAR7C4Ly/vUWXWwH2AQb2/dPm3IBSsw1jWvkvk1u8uvlh19xUVBp/UySCXJMsVHdsSZvBGFFBVNbw8pYAgoupnXXCnFzPVqQ7cHjlemxvCE8mDr5eG9gJANG5aAHrojqRyWYqNfnebL7cXaVsh6hGr/sNZ4pZF+EqL5xXyTRIikdGkVlzvXgoZmlPbswDXQK7UKvJqEh63gSqcdNK+TpVCGllE9mMcVLU9MWkA1RokWRqsMyeREX1ql8I9knuaJkcYyKsvnED92wXWBBhBhSdSfrzAGXo0vrio0qCw4UrkkkwsOgNvdOwrcaFXmQtLl5qUgrVZ6Ittb5iEA/GkwgkcNX5VUL4i4zbqnFazWkPon5/J9BYKd79fxV6rZdwt4+VGlGrn6pYkKof2Rwz1RGnC5ACwaVntRPrFWy/RGG3w/+U2Fxvki8LR9EDDb78PkLFUYmB8MtxkIhTBX+nJrrgUL+L4kF6AaC2OWIgHYnOK6uSqkXFCfXbZ5V7b1zCQrBUQbDKwpntLuKk00dNUksmLI4mcNaWlZd06rGED58NuYWs6L4D9EzPabhLhF
 xK3c2yRc
 mjkjAAd1bI3vSJuI2KzmpelAlivsGj+Ur37RFi02UKqsFBJ2p90R3t82uIkPPewizBVaOzhl00/9sqj5AjfwYXqrCWujl3MoYT4yEIMmHUmK88Cek6Py6woO9HW+bFVBbgUfHzg0U/dAUKR33qX54/OI95rnCOthgI8SJ9Ql1oaJ5kAc3GiuijZq9LXUgmFgbWxZ9JiKLacIf/WgsDsc3Jv/0oCDeE9qawXnv/NL5p6N3HNOzk48sq/qwvYGkAckfwgb8ukl0W6fKXdNI1ebI7Xxneg5ch9ADsuH68fkkVBv514D+WczIHrsEX7BT0RLGmFafqhHUM83p6nYOQnYkyJKUwn1br3MThubqSRDEU19nKYS2mM2c1zEA1vJhnUgfJf/FpYwpcKBfYy0r3K46dOgebh1gf8Z0hezGEptcP21qhHkaBo8p1NnbeiUSygziuX11pTlOWk83d7VSFkkerxFHZ/+T3MskUequ1bj6sIGhsxyFcfcQCbYrtuf2DnSSSyuinv3YNHdagI2LFrI0BkVLvviRo43V2EVQulO8IfS/xcOfAgInDh47O+Gd597QCKRL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 09:37:11PM +0000, Harry Yoo (Meta) wrote:
> fanotify events are allocated with GFP_KERNEL_ACCOUNT and charged to
> the memcg of the listener. Specify SLAB_MAY_ACCOUNT when the object
> may be charged to a memcg. __GFP_ACCOUNT without SLAB_MAY_ACCOUNT
> will not be allowed.
> 
> Path: fsnotify() -> fanotify_handle_event()
>   -> fanotify_alloc_event(GFP_KERNEL_ACCOUNT)
>   -> kmem_cache_alloc(fanotify_{fid,path,perm,mnt}_event_cachep)
> 
> Cc: Jan Kara <jack@suse.cz>
> Cc: Amir Goldstein <amir73il@gmail.com>
> Cc: linux-fsdevel@vger.kernel.org
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  fs/notify/fanotify/fanotify_user.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao

