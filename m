Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9CCF9606A681
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:24:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UuYSWd9t
Received: by kanga.kvack.org (Postfix)
	id 9FF146B05C4; Thu,  3 Dec 2026 09:24:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9D6566B05C5; Thu,  3 Dec 2026 09:24:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8C58B6B05C6; Thu,  3 Dec 2026 09:24:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6B5FE6B05C4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:24:20 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id F307F406D6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:24:19 +0000 (UTC)
X-FDA: 85502891838.20.F42D6B5
Received: from mta0.migadu.com (out-253.mta0.migadu.com [91.218.175.253])
	by imf04.hostedemail.com (Postfix) with ESMTP id C871C40004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:24:17 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=UuYSWd9t;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.253 as permitted sender) smtp.mailfrom=hao.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796307858;
	b=Uuxws2++pq82AD7PAgzQl8cQNaenKaAmbvsbCSvyKc0dLeacGa2IzPKvAP+1B3J0V/hv4i
	ILMpHIAS9wAnTlJ30tYaw0XT/5ZLZdtWrOvjcY2FOpnlkg/PgW0v6aiwfw2t0h035zKpsA
	l49OENs3OeqjwD6kWlS6pKDAYFlI3RA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796307858;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gLYOESdoL/cn1EiAYGFvqilMJ7+3aTM2MUKNI1t8sqE=;
	b=XlTPbKhuW+7yyaFALq1V1Zku7voipU3QDZad/003Wu/ejVY3WGfMD2S2lFaHaUVxRXuGvF
	IYDFd+2o0oGi7B9ERFxVnrmU/+0A5yrYXubmALoFefamAompkymKR0J6CX9SG74PFfU42K
	3hCBPmWbAJdJjPPyCQ98WGv+9jkCMeo=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=UuYSWd9t;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.253 as permitted sender) smtp.mailfrom=hao.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=hVHv5lioG+qAM81vcxLTYIzQl+XxNBUKON57kWR4JOw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796307856; v=1; x=1796912656;
 b=UuYSWd9tZKX+faLKNL+egNGEjNykk8Pqy284o4kWzdIEx3VoOBhpYMvLJwpJzqgNfu6XdGKO
 oV85fYKweFdowDx5OQsCsWRfQiRs5q8Wn+fHaFPJ4ufznJK7ZlXFplBrdBwUe8HZrecAlJnw0Cf
 Zr7Dcj2A7ALDEwkl2OzKD2Ow=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 60fb58d5e2863311;
	Thu, 03 Dec 2026 14:24:16 +0000
X-Mizu-Trace-ID: 60fb58d5e2863311
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:23:22 +0000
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
Subject: Re: [PATCH slab/for-next v2 01/14] mm/slab: allow passing
 SLAB_MAY_ACCOUNT to kmem_cache_create()
Message-ID: <axF7BPbiK5sYwJpK@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-1-7c680f02a734@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-1-7c680f02a734@kernel.org>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: C871C40004
X-Rspam-User:
X-Stat-Signature: 4bmq9sshybpg3o5geaf3sf995urbkxcy
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796307857-352498
X-HE-Meta: U2FsdGVkX1+altHV02B7KonzMh4eoF5Xkr7ag7qloLinNZh02eYuGPBfVMU4SvqpK5xB3s7yb4YyMsIOszEOVx0sC565nQ1GmIo0+MB9zCAq85Acm7+KuQnvimu1ngpKQK/i51vd2/aB8RCvWx72R7qGBIxCzHnNCcBpfhAlnU30BHCWXPJR6BljfJhq6myMPAjXM4+X7l6yRzu/YJVJmWGX8kylDtsEhmYZ18RiL7P9GlVaxdGkK93ven9mer60HPiN4T+y/c6G8JPIfoNeFykeflGkyqYO8yjPcOMjsBD7TBTn30zfFduvWR+kYVbhh/7dTlXbsxx7XtvXAgfG0UZi7etnoWeK2eY26/c2r8jpTEPbl0mu1U0dEI+TJyUc4PxmKty2fSGRl+AYvm4NqX58/Elm9jy6JeqmAzFxqWWJReZG6JCLQh2+G0B+gNTLvMg26FsFt8fi5e3mkUcWKXIv3VH+Ec8QQ7YSfUDrlWuQn3X34wY2xwksz57kHZWJn3hsW2xTanMEXNbAH5mEgW0kInzVGwplED2eap/+xlG1LxT2Fs9CixCTk7wcOk22YPHW05oDm6VYf90dDRC2pGN7fLVpwtSlMzaLgSXH6vq8I2+d0M5cInahbFefkUOuDEFV4kSPuiZCtYNOtygt7j0ENtfyL4N3BzCcQRGFVgA8A7p0pgOur9aKPqzgSihaxAUswwzWbiHrbbdNVqkaZ61tm/CcxF/Ejco1QfMiKJg1gCezY142gN6fRF46/lN6OaU9g9mDlrTSob9joU/XFC48L+TEhnlJiBEfcufRcGd7dYwoD98PyISbpqb5/PBgJPQ2qdDM4cUsZWTN4fQRN+R2pbckOKjhIJqRHb0bOwaLRHN7I0UmsuSUbSz6LyRg1iZAaE1M2JCZkfx0/+GVRur6X9fPiG33Vbf+LzjdXV60G9e9BWbhbChwokfcNqqSfZ+zLDnzMYafur41H1F
 cGq7mbw9
 PGzbIUhdar+x5HKVvrJV5h+SFiL7nxVXmhodvPCj4jQUpZZ/PgyLBWFokKf6qS7TFjRZih6fLL2MuLeB18vzt7nIwQPz+D9L126fmY2aDWK5mt00Dmc1ViIEK8A0z1RJ/a56+n70yiCP1VB1nYuvCgu97+g4YtINmkdHy+UWNKEZSgjtLoIDrRYDMtGXXsfyT6h41VUZ5zRq5V0gKRIwfFe0ix+hFER1729YsYfkN4N6vuvN6q+u7g2secCqINXqDA2jTTpTx1G2Kfi7JQMnX+mUC40AIDCUnAEetvHTLKb/FhYiYQ5dasPPBU7/c+IEHmDVj7hFlN4bMz90sQvLuPhXjXKFv27ntMxFjTcMUI3lCsVgMKX+fg9fWaTOO5/XXRmdZPwHU/Klo607qQm1WJDGsEAWyTroJGaByISZMsAAOIDMtQTyqwr4vK8MQhPPyBkVPVZeczyz7BjpDIay5KWP0gI9v49TNOJTzBQc0GVCbSohdELvJAmUgK+J+Zu04rzd4vQdYkBxmmdoyYDdZU6QQeswEpeyVfhPA+QkypM8EY+4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 09:37:02PM +0000, Harry Yoo (Meta) wrote:
> Callers will specify SLAB_MAY_ACCOUNT for caches whose objects may be
> allocated with __GFP_ACCOUNT. Accept the flag in SLAB_CORE_FLAGS.
> 
> SLAB_MAY_ACCOUNT prevents merging but is not part of the sysfs ID. This
> was fine while all mergeable caches had the flag. Now that callers may
> specify it, encode it in create_unique_id() to keep the ID unique.
> 
> Define the flag in tools/ as well to avoid breaking the userspace tests.
> 
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  mm/slab.h                  | 2 +-
>  mm/slub.c                  | 2 ++
>  tools/include/linux/slab.h | 3 +++
>  3 files changed, 6 insertions(+), 1 deletion(-)

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao

