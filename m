Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 292B0606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 08:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=Z7zDfO21
Received: by kanga.kvack.org (Postfix)
	id D05EB6B05B3; Tue,  1 Dec 2026 03:52:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CB6AC6B05B4; Tue,  1 Dec 2026 03:52:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BA5B36B05B5; Tue,  1 Dec 2026 03:52:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 953A56B05B3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:52:36 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3013F140D7F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:52:36 +0000 (UTC)
X-FDA: 85494798312.08.F554F8A
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	by imf27.hostedemail.com (Postfix) with ESMTP id 85EB240004
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:52:33 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gondor.apana.org.au header.s=h01 header.b=Z7zDfO21;
	dmarc=pass (policy=quarantine) header.from=apana.org.au;
	spf=pass (imf27.hostedemail.com: domain of herbert@gondor.apana.org.au designates 180.181.231.80 as permitted sender) smtp.mailfrom=herbert@gondor.apana.org.au
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796115154;
	b=qU2p4wiv8Jn7tNKYqBmWmENs0v3n8BvrKYnpwurlwTiQ/lUO9EyPodyM29n8JrBj/dPSOS
	NSnV1wUcKatTJx4NSiHhoXqAig+pDroWjmeWO7rs1OwhUIIEwPbrktgNKBCNqi6ty5PBku
	CpDuJbRj0KJcShubER7341uIK8gJiig=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796115154;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=59uiB6+/nORCQmNDo43rB99fTP8Wgk154TrSMB6eOWc=;
	b=vXwQNdcpbgZqUWCgHOQthypMxP+3RdC5KoKzxJZUDeTj09Q+saer0bGXgoSDyX6o02S2+0
	9XxH8OUo8O91Wc6XZ6PJyFI6zrWEIKnkGtOnKzAv/L2pvxGpvjRnf4JhIWHreIRjAiTIUp
	cIvqxarQV2CvqSKjSF40Mkw2UY6NsH8=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gondor.apana.org.au header.s=h01 header.b=Z7zDfO21;
	dmarc=pass (policy=quarantine) header.from=apana.org.au;
	spf=pass (imf27.hostedemail.com: domain of herbert@gondor.apana.org.au designates 180.181.231.80 as permitted sender) smtp.mailfrom=herbert@gondor.apana.org.au
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=59uiB6+/nORCQmNDo43rB99fTP8Wgk154TrSMB6eOWc=; 
	b=Z7zDfO21dtlvkeZGvKf5C+1xxW/p59EDi1VwOBaz6TNsNwTr+VrJBlRc1CzYnj8qVlze4oQ70Tq
	UtpVcVGluwOXXCQaicGmH0tClDb0sTjC61I4UbOnszJkIZT00CRo0Q/7fdLOL5hnORF2V3nYgtYTz
	DLdJdlIWVG4g53zuq0D+6o/nsnFOTiz+cEnuTyOXe8HpFX6SUTn7zQ4v0xUxzC5E1tP8KxQFKeLlz
	9wj3+icVxoi6/UoYMsucrQtwef5wBeRdQZLnpFKm7itTR71mvVw5zksQ9bPjm1iLgAEwrz0z+rGf5
	LzDI5fiHzaJeJMge1Ai8kBOwnhMQLsmxmhcw==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xYJaz-00000003stP-2nHD;
	Tue, 01 Dec 2026 16:52:18 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Tue, 01 Dec 2026 16:52:17 +0800
Date: Tue, 1 Dec 2026 16:52:17 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Uladzislau Rezki <urezki@gmail.com>, netdev@vger.kernel.org,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>, Michal Hocko <mhocko@suse.com>,
	Baoquan He <bhe@redhat.com>,
	Alexander Potapenko <glider@google.com>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>,
	Marco Elver <elver@google.com>, Michal Hocko <mhocko@kernel.org>,
	Linux Crypto Mailing List <linux-crypto@vger.kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Thomas Graf <tgraf@suug.ch>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, maple-tree@lists.infradead.org,
	Lorenzo Stoakes <ljs@kernel.org>, Chris Mason <mason@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>, stable@vger.kernel.org,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Jordan Rife <jordan@jrife.io>,
	Martin KaFai Lau <martin.lau@kernel.org>
Subject: [PATCH net] bpf: udp: Do not call kvmalloc while holding BH spin lock
Message-ID: <aw6KwbtmeFFSf_MS@gondor.apana.org.au>
References: <auaFhOa5EBz4gJwK@gondor.apana.org.au>
 <xdzcyoou73blpfdlgy47i2ktrcsffnclerzojpgrxphid54gjc@nicdcvzqx447>
 <auqtTjXhD8is-y9f@gondor.apana.org.au>
 <CAHk-=wiE0KG+jkhmJWifXuAVivtB63WCWtdEpGAex7-T0SHd2g@mail.gmail.com>
 <aurAxRpCwzeyXeVj@gondor.apana.org.au>
 <CAHk-=wgPvbYRcKpQ8WTH-EYZRgMG0KSH+cZxY5-Hyf+X7JjWsw@mail.gmail.com>
 <aurJZ81qnbiHH_P1@gondor.apana.org.au>
 <ausS3LQNkdc6lBy3@milan>
 <auxDm_YO4oACA_d2@gondor.apana.org.au>
 <auzOjphJ8DWpXwUy@milan>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <auzOjphJ8DWpXwUy@milan>
X-Stat-Signature: yksezpo5abacokyupcmufqrrkw6h81ze
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 85EB240004
X-HE-Tag: 1796115153-91128
X-HE-Meta: U2FsdGVkX19xH0PbWO7ImANbXP+qzcyE1TowWUF2tIeQucJSjb2kJ+GPB582oH1+2PVIsTbAnzBQ4Lt/SA03VFqZNQofN2YJiotY3Uq9GEbhCEpL9bZTHLRB/KhKruX63ZOdWQN897v2/qBy2nrFPfJbkMyKZfMlx9xJtYBe8ZMYHoGviwDF836FLXcYKNIGU9jJsTNfFDSVqArnSvNtK7BLDXe5etpcAEarqTWAvr4mkBDDfbYRdoszuGUMPvxQgi+8YgOsKuK3GLlk0w4Leu5dBU9QEJ+cI1X8UPVBHSMgCGlVwXL3tTpxKTN9aSL8PlNS1Mw99v253nHsb2/d5Jw9s5VYIrDIgi+uslIIG5UYQXYSUiB8GWI3J6yplczkA4m95TFewTRx1TrOB9YxNL/uyi6X5VZUzpGNcVHDrSb2IHf8apgXfD7lVjor4U3/uzujGbw/0D8qw23+3tJ5U3qAJCukSpDJCV6NN4oMlkah1BbcThr8p/woHTqjaegKUNjFmStVXC67I+RrbbRjBT2NESo9Y060X43YgKPecOwn/xGOqEq0haSPZRwKl3LDl/RLZ+Jx0ndIcU/MYMcS6x6ezulCN7h+sjnqA4bDQT1nqxt9afL+qFK9ePu0D8eQlL7BQ62wdtPHzU+DCiAup2JMQ8453qv6azZEPkSIhLzflEnm/Vxccn7J99oHIPEnzbqO+HkhiXQdOLx60LnBe+T3yE9+AUADXnuUKlizhxoYc9RZb+FVeeRdipn6MXM47I2KIwcAZxA8kLSZO5LTjozAxkkDRip9X05iy40ddJ0xINiX2+jO7ft2+Zl2DADAs6mDE93tVLSldKNLZJjvvhgEfpGE9CaZmUCWeuzsJl+C7bnzJtA5uIUIwzYveoC7VThh1zTHawzpKsR/CbqarRiagmXIvfU4Ny27tGqT09P5FCYSXdGWVDlYuEMNi9G3zu/OLfYD3CUjShaba38
 Xr23leSp
 y272r9h1eqODkSb59yjtSprRnqk0RCAZ1rjLCYhILXYTbiikiEF++5EnICBwXEet/AgICqiyatx2D5Dqp9ea6aovzMB4YZWXfSwg8dHbQ62g1zCSJ0U2nbvrUk1mJOpCJUfnw/1AhVnf1bLN3xHU8t7HBaVHTi2y6yZd/ulOpXf8RyOb6ndSsrKUWv/3XABCNXBqKQiSw8nPQzGZ6+6IX0wAA6GpQ3eeY0MYH45fxKzeBp0DqG6dXosMTsPPknNg8SQ0EMhd2+Hd8kIZBQ1DeB4+DROlzHM/OawUQgIdez75KtsOYzZet9NvtGZ0vepE2TRKXo0ihC26tqqAeTN8amOCGT/dBbLOSaEH/vPXF24Q/gy97UXjyEFS1Mx2oNXWzj66PPWaq59pNB7Vuyhb15W+sQ40se99b4TCMcPUCIDmK21CXSd6cdyq1V6H0yDAPDwfo0qa7hmQuyT7WIpkXVgLYl+qLjOJInuEEeNDsjnvRzpmS2mn1RWeNLaDhTEwRtqlJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 05, 2026 at 07:44:30PM +0100, Uladzislau Rezki wrote:
> On Thu, Nov 05, 2026 at 04:51:39PM +0800, Herbert Xu wrote:
> > On Wed, Nov 04, 2026 at 12:11:24PM +0100, Uladzislau Rezki wrote:
>
> > > net/ipv4/udp.c:
> > >     err = bpf_iter_udp_realloc_batch(iter, batch_sks, GFP_NOWAIT);
> > 
> > This looks buggy in exactly the same way as rhashtable.  It's
> > called under spin_lock_bh, and the same lock can be taken on
> > the softirq path on another CPU.

Since we're not making any progress on resolving this within kvmalloc,
let's fix UDP to not call kvmalloc with GFP_NOWAIT.

---8<---
Even though kvmalloc was modified to support being called with
non-blocking flags such as GFP_NOWAIT and GFP_ATOMIC, it cannot
do so safely when used inside spin locks that may be taken from
soft or hard IRQs.  Doing so can lead to dead-lock because the
kvmalloc code takes naked spin locks without disabling soft or
hard IRQs.

Fix the UDP path to not call kvmalloc when BH spin locks are held.

Fixes: c6307674ed82 ("mm: kvmalloc: add non-blocking support for vmalloc")
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>

diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
index d784faf939c3..613ea92e95b1 100644
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -3886,8 +3886,12 @@ static int bpf_iter_udp_realloc_batch(struct bpf_udp_iter_state *iter,
 {
 	union bpf_udp_iter_batch_item *new_batch;
 
-	new_batch = kvmalloc_objs(*new_batch, new_batch_sz,
-				  flags | __GFP_NOWARN);
+	if (flags != GFP_NOWAIT)
+		new_batch = kvmalloc_objs(*new_batch, new_batch_sz,
+					  flags | __GFP_NOWARN);
+	else
+		new_batch = kmalloc_objs(*new_batch, new_batch_sz,
+					 flags | __GFP_NOWARN);
 	if (!new_batch)
 		return -ENOMEM;
 
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt

