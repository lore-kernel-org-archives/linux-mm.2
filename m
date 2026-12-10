Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42C0F606A327
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 21:14:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1WG4eVaf;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=d4iNMoWS;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1WG4eVaf;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=d4iNMoWS
Received: by kanga.kvack.org (Postfix)
	id 4FEAC6B0993; Thu, 10 Dec 2026 16:14:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4AFB76B0995; Thu, 10 Dec 2026 16:14:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C6846B0996; Thu, 10 Dec 2026 16:14:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1C7FB6B0993
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:14:52 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5FC078088C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:14:50 +0000 (UTC)
X-FDA: 85529327940.29.624280A
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	by imf19.hostedemail.com (Postfix) with ESMTP id 4814F1A000D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:14:48 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=1WG4eVaf;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=d4iNMoWS;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=1WG4eVaf;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=d4iNMoWS;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf19.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.130 as permitted sender) smtp.mailfrom=pfalcato@suse.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796937288;
	b=cStiIxBA3Z8DhAecim6w67ajEcfCIFExkFsO8WBACxpIKsWUPmdJF6ndLaHQtxu27Gc1pg
	GBK+GrvEJBRtw1pJmcDlg8GfzC02LtrVT24PdfDG7TB3/srrm7WkxwZv6/C2KTPjOrBcgn
	qf/NLUbNqeS7sL38u4dcmYa+ApT5Nd4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796937288;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OJNrmPXlCTg7w6kbVJiV8Ez/MN6XeE4jDHioTRdPmBI=;
	b=YTHr63YyJ+79rQTRrZOHm7TDqmMvv5dzP4vAqitEh/Rlc8NHKCggFwSCh8/RHllqNNAEej
	76PpxSEVNlCIui1IWOoq/NhHlQTI/y/fGxN4vx0/NueHurQp60cl3cQ8o3gzUN0r6wxJdv
	mDz47tlsBF+0f1DwN16+cy3ZvhzDR8A=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=1WG4eVaf;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=d4iNMoWS;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=1WG4eVaf;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=d4iNMoWS;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf19.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.130 as permitted sender) smtp.mailfrom=pfalcato@suse.de
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 7ADCB340E5;
	Thu, 10 Dec 2026 21:14:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796937286; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OJNrmPXlCTg7w6kbVJiV8Ez/MN6XeE4jDHioTRdPmBI=;
	b=1WG4eVafUAc+eLV4PmYpJIt6ZEAHsl3p1tub82/zK0IaFOzaFy6hW2XJYS7zHeHDjtQMC1
	lwmg/xR+6r77GFxuzPENr2vF+hUbaOeEZkn9rBu+kX7gTl1JdLbMnmgx8ycV6dfZOjv6Wi
	Wn4P3J5TxjdY6QpbJhQmFqymGRX1v8Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796937286;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OJNrmPXlCTg7w6kbVJiV8Ez/MN6XeE4jDHioTRdPmBI=;
	b=d4iNMoWShMzX6i4+17PnZIwHhGq43RIF15UV10gXB7worbiLbn6leDPtmXuWb06YDa14is
	R0JmJdzZ9ME5MrCA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796937286; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OJNrmPXlCTg7w6kbVJiV8Ez/MN6XeE4jDHioTRdPmBI=;
	b=1WG4eVafUAc+eLV4PmYpJIt6ZEAHsl3p1tub82/zK0IaFOzaFy6hW2XJYS7zHeHDjtQMC1
	lwmg/xR+6r77GFxuzPENr2vF+hUbaOeEZkn9rBu+kX7gTl1JdLbMnmgx8ycV6dfZOjv6Wi
	Wn4P3J5TxjdY6QpbJhQmFqymGRX1v8Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796937286;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OJNrmPXlCTg7w6kbVJiV8Ez/MN6XeE4jDHioTRdPmBI=;
	b=d4iNMoWShMzX6i4+17PnZIwHhGq43RIF15UV10gXB7worbiLbn6leDPtmXuWb06YDa14is
	R0JmJdzZ9ME5MrCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7A73D13506;
	Thu, 10 Dec 2026 21:14:44 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Y0OOEkQWG2ugGQAAD6G6ig
	(envelope-from <pfalcato@suse.de>); Thu, 10 Dec 2026 21:14:44 +0000
Date: Thu, 10 Dec 2026 21:14:42 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Jan Kara <jack@suse.cz>, Kiryl Shutsemau <kas@kernel.org>, 
	John Hubbard <jhubbard@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, 
	linux-cxl@vger.kernel.org, Chris Mason <mason@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 2/4] mm/compaction: call set_page_refcounted() after
 preparing the new page
Message-ID: <axsWKC2M7UPHReLe@pedro-suse.tail5790ac.ts.net>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-2-9608eebc4f7d@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-set_page_refcounted-v1-2-9608eebc4f7d@kernel.org>
X-Spam-Score: -13.30
X-Spam-Level: 
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 16ehqn9tgadyqdwjxj6qohyjw8mueyfi
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4814F1A000D
X-HE-Tag: 1796937288-947095
X-HE-Meta: U2FsdGVkX19+GjYYgbMQJsnJoA66kpF1R57+bKoPDA0H3sOZTBpX7MmPwLEbz17C8isad2+pVib2RbMHib1Cb83doc4ooz1bhcTsA/7HMGEGAAL8fghJyH9LQJYOeRmv3h0VHsjM588sCTo6k8dM8Ra3NQJCcAApaOxNlGav1PuL9rDogRnFr2lnw+yMkpfa1JMj4UzZDzZqixGGFX+Fz7IlI5lWqcVU80pINQ2+tuF7AvGZXdOMCOmaMBao4UPiuGoIAUOCi6onuo2HHTMajTQzEfbbu7M245lNB4IJelzNVNojPcfHmZIxZNewYXs3GCT6FpdoGQ4JAeheoQi3HiUgXebKmrAlottQcNAsdvVGYvnbz41l6GVgQJ8k9Ay2qhwZYH+1SIbHpOnM4goKfOnq++LGlTeEF9wB3xq483w6q46KuN2dxXYbQ6lMEA/gPLFTTZsHp58jkkxQJYm2kqyHk2BO0OggFwtc/KHgfN7XyU5j8eP0j2OKVSJoX0UqS0r5UpZ0qyJ1MD4e1LQKJGIy5lQMPeMOhy2IIq7y254xZghGN5XecfbDoXcv//OicrpECBmQb6VM21iEtNwmAO8sXByt+FmFOIRNBIGvcQZbCTxY6R2qoxvsNjAQ8pcrR60Ggs8sA5czEgtXHHrFV6B+E2dNUuUK2v5zNq0nv3gR6rIwSE5vqSwVE6o4R9o5cNWn2UBQlbZCmoRA5Eo/2JOdq8DHmWgy8GqRAS1fp9Orix7MXyYSO7Hix8jFwfrKAwh1Jy8nMWF1tSwhIUEnYZK6afeZZqjnb0qGBbfYMqTj5flyC26uMTarDy2HEt4Ufc9JRBrVYTGh39PGMrfGD9BiHqaA0xcy1cDbdXAqFyAACuw6Tf7v4npZOA/hqVXF/aVrV1usUucuXY/YiFRjWJQHUHSn18xuId5x7VbocsJLkQ8p1i2nwUfIaBJgFnq6rvIHu6UL0GTNnvp2waL
 kuZftKbb
 Vwiqq+SFwWTshf3mlWvXR91eBkCS5lTpLwVm7wXAmDJ8rkaq5pH5wE2MWTsJ9luUKyhfjUjd4uzULZB941e4+ohClsI0GEyUFANpIMmupvmIocJSLQ/haTajKRJL5nMjlKkb9YPso1EGqMUC53uydw6VMsmFDku1H2pyl7W028Z0s/yWN2h9ncIOhRexK/eDYyj8Sjp+KR/ZYKoLqDNbWhp9NUWy9wi4wGiG/J5iptNfKdzdZtfNOIB6A6E6CeLIPxtq/p82gJjzYHnhYykZg/NKjRsQhDRyXOlxqRaQZR+eFXEHsuva4s00b4tbZoSyoodV/IjNdgcwk08YJL8nGkVqMj6Fibzt2WU6lqutRw8tHcSF78RsYAXw50q0u5f4/Kmx9Mi4u1W1ywU2IrsiW0jOGSTX35IG9Xw5L57LqJIKm2x8RMckB8tZ0oEmix7mhwWb1A8DC9Dj7gyWjch3OA7QtWRDQgfzW4XLrKtZN2Pf0nokI6p6uHBSmpPP16KYCVeykdxhzVTFyEgWmtIeGkQarahlmThI5giWVRDbux1FWeMIc/jT3xPa0+A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 09:20:09PM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> Speculative references, such as GUP-fast through a stale PTE, must not
> succeed on a page that is not fully prepared yet. For this reason,
> we changed the buddy to set the refcount to 1 (unfreeze) after
> prep_compound_page().
> 
> compaction_alloc_noprof() still sets the refcount before
> prep_compound_page(). Consequently, GUP-fast can pin a large folio while
> compaction is still preparing it, which can corrupt the _pincount and
> leak folio references.
> 
> Let's fix it by similarly unfreezing the folio through
> set_page_refcounted() after prep_compound_page().
> 
> This has low urgency, as the race window is tiny. Still CC stable, as it
> is rather unpleasant if hit.
> 
> Fixes: 733aea0b3a7b ("mm/compaction: add support for >0 order folio memory compaction.")
> Cc: stable@vger.kernel.org # v6.14+
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Pedro Falcato <pfalcato@suse.de> 

-- 
Pedro

