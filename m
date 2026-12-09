Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 45B8A606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 22:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=B5CACDez
Received: by kanga.kvack.org (Postfix)
	id 3C4016B05B1; Wed,  9 Dec 2026 17:42:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 374D66B05B2; Wed,  9 Dec 2026 17:42:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 263AE6B05B3; Wed,  9 Dec 2026 17:42:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 05AD86B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:42:44 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 88F931605AB
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:42:44 +0000 (UTC)
X-FDA: 85525920648.17.D1494A6
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	by imf12.hostedemail.com (Postfix) with ESMTP id 74C324000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:42:42 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=B5CACDez;
	spf=pass (imf12.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.49 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796856162;
	b=f/uIovQaVB98eX98KTkf6G/0UJxIIhlKTM93ZoBrBm7d58VseG/0LxqWIgi99fecEgJ0Ua
	uzdbZckio4aBZ9ZQHKdzpYIHV6UQ8Amnbl8U4HPBFPzqiK3GlGNJwB+UvABX1+OWBHc7ju
	/EYixOSowHo6f1B49d+70ADnDVr0L0U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796856162;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0V0oLwX/J5Qi7WvtkKW5XZqZupiaI3cHxUJRQt1ORMg=;
	b=PaklP8OMYMACnklx5zlgjT7ls8ra/De+FJCTL9EApD2NotMiKQv8dfWTQN1LOmbUUdBMv6
	1yXg4lWfJFCA04rK9rRLUFaL3HCJ0Y78aVtjLmZizIM+uNGQyUxeUMSxP4KaqCzDJwLFON
	5f8QG+fO9MPd9hGcKAudZoa8WGY2rTw=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=B5CACDez;
	spf=pass (imf12.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.49 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-921e822b7f1so18881466d6.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 14:42:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796856161; x=1797460961; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0V0oLwX/J5Qi7WvtkKW5XZqZupiaI3cHxUJRQt1ORMg=;
        b=B5CACDezynATPVQIQINcUxs6GD8Q+vb/052t7x3BynymJzJFzFwCEUT2SL/q+QcPLk
         TpiT0vHkNWetRX+hUI8vdEQ9Ri14px1VWP8L6smT0MGQ8sRTdh9kT81NDbzrZDZpIly6
         eCqjw1XZVvRMLJJgRojwP4QshL2d0pIxkGCqdOia7YmLE1k1bjQNxwITXyCa0HFOa8Ht
         HoRlq7MOHyhpdxQkKful7t3Jj2w6UXCIx7P45OCNEhV81fWr0IxP5nhhN8Evmoy3BqUl
         MngjntOqBDwxpckZ3yqFvF40VOgYQyAZk8yKNm7/2kg8m+JRb2g6JQr0kiAUasW77XIG
         A3vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856161; x=1797460961;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0V0oLwX/J5Qi7WvtkKW5XZqZupiaI3cHxUJRQt1ORMg=;
        b=OaXn+ZQvuX1o+2sKezJZKHw1ppPvyzp7B073D0vpGqfFgnwWjUfHvZH5a3j+MPAGCB
         QaW73HXOe8RFBqguvxN5HngzowlWIz/XPXoPrqbjq6HTwc/MtdbuDk+P7d84x+fksxOE
         GGlxZRXm+8gpmZKnjLsbIj8RXAxhM4MjM3dqHv+IeC2gDPtlp8Ywiy0HbBPBZwJ/kzwv
         S3v41HJJoW0M6HCuGMz85p8rq0SecDjggseDfpi7u44QKkr/br1dPtRG43gLlIaI2Q1l
         SYaq4T/T0w/SczR5O7lfrZoZSVuBCrWnf2HxB5Tj9qMru+KhSVlIe4Zoz4gpPUGbyBkj
         WCkg==
X-Forwarded-Encrypted: i=1; AL+hErHqZSuH22ZMoQedR0BrFkjNM3dJMNvK6iYvyYY0DTJ1MTJhCPZS8jdbEw4SeAoszjypLwHeKqgWeg==@kvack.org
X-Gm-Message-State: APuU4Z+RxtCudahocl6Za2LJ2tG9BHBOTH08K3onWKqBAyC6UG17YX+7
	d8NN+WGNVoHm75zCJjB4Uh80+MydQAbmV9gzOZgObRIAU5RbHCafDNs0bQlcdzyKx1U=
X-Gm-Gg: AZFdTZd2jCewjkgCHwKuMZGALO1fivdKuQ1PbMVuvJKr3wUtSoPiH+gn7GEccn6NPNT
	ga0uWpeBWiO3P9KRaF4wFoWYPCRLuTjQDc1a07DcDvYSgAfg/8k1GzMUd+F9nvGXuxaHSuJuuFb
	uLredr8hlfEPwojYtGith4AQlOu8nYqhSllcfLWLp+Ro6NYmMJuiBXsmcfPG7s9JBLAsFmbfnUz
	ucnY+uBh7aSNRdsXNMfsid7fTY7KXPpd8PHuUy7aSmaZ6LoatXqRUqnyhnQH2EDbgxg4VANLTDw
	vLw4xee94wzru0GY8X7rDUfjIwtF19i0vtg3osbSP4qJAX4Z8HnDM3Qqm9t/uV/FOWtYvrWtszM
	aJbgMYz6EABr2nOKiD9EjTsZKAmclvjMZo3vwGkowRPX3Qzun2EH3P1BGsPZ+Xu8xxYvO1J9NgK
	3V9vmBmbk5nEDeNC92txWnEL6DRlreEpVrxP5nvXi6TQ4aBFFFuhXc5Nyek5zYmwahk1pgfXrZF
	QwTSced6qVRF69JL/1yKG/iEtAz4Ez4DipL7OeygrwVTrln/ishoUzOgTIhXwSh/i+nEuBt2dXM
	LdeN1O8JGV+AekWe2rG9G1vLDCmf6dotZeuKpXPvj/Iafh/6JHt4eU6T0ao/AQJbllgqQJVY974
	FL8aec/U=
X-Received: by 2002:a05:622a:54c:b0:533:a4a:8826 with SMTP id d75a77b69052e-55e7d9bbb26mr65132281cf.19.1796856161296;
        Wed, 09 Dec 2026 14:42:41 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c43b6a0sm31774241cf.11.2026.12.09.14.42.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:42:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/4] mm: use release semantics in set_page_refcounted()
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Jan Kara <jack@suse.cz>, Kiryl Shutsemau <kas@kernel.org>, 
 John Hubbard <jhubbard@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261209-set_page_refcounted-v1-1-9608eebc4f7d@kernel.org>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-1-9608eebc4f7d@kernel.org>
Date: Wed, 09 Dec 2026 17:42:40 -0500
Message-Id: <179685616000.3270528.1659341105356365844.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: ae4rcqp1gwo3z4rpkbqfoebjnif87hke
X-Rspam-User:
X-Rspamd-Queue-Id: 74C324000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796856162-971209
X-HE-Meta: U2FsdGVkX1+O5AdJCcmk/yI8AEapqY8N/X4P4sSQf6aOj3WSvRZwAyoF4WaxgNDwDjG9lbPaMA0wyfueB9qsl1Mm0zz8thDkA/D/xuJPSSrtXR5cCYxCY7DsXT53aK00j+iTBYhQ96Y+/WM5R3DU4ERgFz30MPZipvq+Ei/HG5PD/HMe+x2cTcA/jEzQM7b+4v/toEHwZVK7TjVFEqHWN3BnLt2t9sL6DxXpna57hzA5iO4UKkfa/RDOZSIUCWgfqOBv02NJRaN0p+xUtXcZmjJqX4GeNK/j5ta243SWz9GRA6qDxwZOiLGgi95cOn5UDfuU1ZRHxOKARDK5BSj8x1WJd466+2ARch+TveObRbHJMhQ8Tt1cTVy+p1XL9Ac8Q0rU2Bjzg7p59utp3AfHNvVBPbb0EP8J660b7u95vKQCds3HhCYHPBTTiOc0OSaN6er/yjf5pXc7ZdAw50nD/bcC9ciY1JhzaZ/c7fjAoXPmHDRkMIb++sp5eLMS8xmvNxabrz6qte8SzGGnfSbZUkeYo/jMecWE7PVSbStQ16ZwRtmLVyB0MlcU9a/wt6DUnIPn9NYZe/p8dNddbAxT0z2dmgJzhu05ghPlErARrerF0aqFrtCRUyRT0+8EJ1sBV3bSAaDTEbjPrMC6Ons0PTsA3ps2Lwszxvqde1yaJuGJuFKkjPOUJWLlyPP9n48gg+W+hYpgZNjfv4L3ORHgFkejRRbVJtTE+fnckFzhDDqMb/2VLZKzP8d4HvhT7iKhHguCWtqWdmhGUCoYrysC08zmYhysUZoTvuGLSicAET0ViT44w3r14hb09zIYsaOwUiCQ26ierWiJuvYZLFRF+sE4OebpyRr9jY+emDzQL2Ma9/0OypX9LDS0ARHpQZBIRlo1mhZoXQmCLCdgaeGtY//527WZUQyOFOeSoXo4HUi3Xr2qQR33rWPHX4L/O5TMgs18otJVWm+6Ks58ow6
 bwO1dqEV
 PM2U7mRTDo2fG/tiUNKTim4zR9cMD9gtrGrAvpAatYUzAJKGq5m14Lbi4wRP5a74yV9DGWaYxjI+utFCGTjU0OJgdM2yhhbMXp5/9opFw6hPHz7yFDS/E1TdNTqyKPeOypIZeh1Rp1a8mC/HvBGGIxCVQfkKH1MHLhjixzbRUT9Jba4BnNncinxkdj2ncFixx05yIjnQVjpsCtk8/vqO+WpfwZPdsMiGboKaHw3XcQl0ShQtcPscLegOnsuNJvLToZvIrI2DQCvbOzpqzxaU6hpwQAZhZZEJu5XSp5Xmechp4IH0bhDJ1XGtufdv+m7av8dKhiFgFTGKNnwjhzpTlBcll3H5Nv7O/9hnbi5HMdVdj0V1Rxe7qDzrG4UdzxdM2nkr8PUtrP63KTqjGhlEVE7VEWLcFVsCWbdT5NwHNijCpN7bR8ZOLYKEX13ROzrBIQTcub/O+nNbhc3ZHhCKLVPMb0Hz393gj9vNiQ5AAAD/oNHoJKWFYcnBJehSRa3VLy4U38Mh4A/u3e+GxH9ghPSUPc4mcai+RdFuygYR4pOHdpdxlb7DwlA5a+LZhycKZ9Ssi
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-09 21:20 +0100, David Hildenbrand (Arm) wrote:
> When we hand out a refcounted page from the page allocator, we can get
> speculative references as soon as we set the refcount to 1
> ("unfrozen").
> 
> Users like GUP-fast expect the page to be fully initialized at that
> point. For example, they assume that a compound page is fully
> set up (especially _pincount initialized and can be modified).
> 
> However, set_page_refcounted() uses a plain atomic_set(). Consequently,
> on weakly-ordered architectures, we can get a speculative reference on
> a page before initialization finished; for example, GUP-fast can then
> corrupt the _pincount, or leak references on large folios.
> 
> Let's fix it by using page_ref_unfreeze(), which uses atomic_set_release(),
> just like we do when unfreezing frozen folios.
> 
> We'll now trigger the page_ref_unfreeze tracepoint instead of the
> page_ref_set tracepoint.
> 
> The release is free on x86 and costs a store-release instead of a plain
> store on arm64. Even when setting the refcount of many pages, for example,
> in alloc_contig_range(), this should not be relevant. If it ever is, we
> can optimize in set_pages_refcounted().
> 
> This has low urgency, as the race window is tiny. CC stable, as hitting
> it is rather unpleasant.
> 
> Before commit ee66e9c34fd3a ("mm/page_alloc: move set_page_refcounted()
> to callers of prep_new_page()"), the page allocator set the refcount even
> before prep_compound_page(), so kernels without that commit require a
> different fix.
> 
> Fixes: 47e29d32afba ("mm/gup: page->hpage_pinned_refcount: exact pin counts for huge pages")
> Cc: stable@vger.kernel.org # v6.14+
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Could not reproduce directly, but did confirm by inspection

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


