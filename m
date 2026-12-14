Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 077FD606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=FqzEs9Xe
Received: by kanga.kvack.org (Postfix)
	id 19E396B05B1; Mon, 14 Dec 2026 03:34:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1762F6B05BA; Mon, 14 Dec 2026 03:34:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B3676B05C0; Mon, 14 Dec 2026 03:34:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E61AE6B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:34:22 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 873A3A02AE
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:34:22 +0000 (UTC)
X-FDA: 85541926764.25.BDD5CA7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id BA2FB1A0017
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:34:20 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=FqzEs9Xe;
	spf=pass (imf19.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797237261;
	b=eaYPkvCJQRgv51gGLk7lO/6AjK3lEJXRul1pNdQ0qI/dqAElOdAPKEJecmh5SpPGSE/WZI
	cfBG3EcIHlwPZZ0lDYn3clSIXGQNNNRh7++s2ijc/TRDi57/IiG2CCnEjzMdfTWehsuUDQ
	BpC6DsOKs07V8EjI97m4Dqyq7gOoCq8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797237261;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4uqYlWOw9MW6h41/moosYhPdqltAYISIkgk9Vj+UpCM=;
	b=SuK1+rXovXMhQay126curEN2oELISYZ0SfqwuN/puYcyanAIqcy588mZ+PAuceeaOO9L0/
	R22294LTwF7bxBxxcE+lhWU+IhqnUO9hsjKJx8+P7nyelXlg4T3OEEf1R3FNd+Qcc+aQiq
	DRoObk77FFfwExl9qMmAYWCS2E5l3Dk=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=FqzEs9Xe;
	spf=pass (imf19.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 32CAC61E14;
	Mon, 14 Dec 2026 08:34:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99E661F01563;
	Mon, 14 Dec 2026 08:34:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797237259;
	bh=4uqYlWOw9MW6h41/moosYhPdqltAYISIkgk9Vj+UpCM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=FqzEs9XelpGABhKeROfzsdLfjyZnc6RFbXImNLYqAr5J2VRxNkblbj5LzwPfKIKlb
	 GMO5iSiEOKfNU+lT5IEZsItGMa3aF7UPoBneXZagJq3apIMBsa75srPbVn/kPlEwE4
	 OWvotgtEb34RU8jEtbUoQE8M8BWOY30J6YyZpjB4=
Date: Mon, 14 Dec 2026 00:34:19 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Mike Rapoport <rppt@kernel.org>
Cc: linux-mm@kvack.org, Peter Xu <peterx@redhat.com>, David Hildenbrand
 <david@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, Lorenzo Stoakes
 <ljs@kernel.org>, Shuah Khan <shuah@kernel.org>, "Pavel V. Panteleev"
 <panteleev_p@mcst.ru>, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH 4/5] selftests/mm: test UFFDIO_ZEROPAGE on a uffd-wp
 marker
Message-Id: <20261214003419.8640954f4027a9bc880e6fb6@linux-foundation.org>
In-Reply-To: <ax-kUZ8Jnem6zNZn@kernel.org>
References: <0fc41fa96449475ba93e5606298fa1a9.0@linux-foundation.org>
	<0fc41fa96449475ba93e5606298fa1a9.4@linux-foundation.org>
	<ax-kUZ8Jnem6zNZn@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: BA2FB1A0017
X-Stat-Signature: 7b1dqjz4xej5nn3a1s5zyudc536c6ger
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797237260-792060
X-HE-Meta: U2FsdGVkX1/vfYU5hMiylSiwZmcyURr5Bmmev4Nb5+T1QpPwZRBZ6qncN4W0Y2VNBj3NOjdW4EC0vwQeQidlW+uktR5H/vuZ8zl6wduVtJeOyBTjfTxe55AAJ+JSlY5GXXvNnUi2S8z7XGaBu+qUgF1MI/HpPD1OtLPnsIIbugnkX14dNFStWCB3+h005XE2D0J7HxuJQEw2+pCt4PV9xmbQHJkth6pzWy+nEuWcuucYozChMvoDx4zlp6gHXL+844wfcz1/tJREVGZyT0nLE8wF0xs+0YofBrHJoz1jFF4Pfy8QHd61Rh7bP3wgkT3rU1OG7kdOQWhrZ8e6ae0sSQwe57URdw2T+Tn5cEd+L/OiiTB6qn1d0X4tLHnSPGv5SnwPNi2ZV1lB3VtEaGlJDjEZCT9KoFYVKBX4i/7FceUDw23usXTsdLRTyICMxlYO6n9LrmEx+li6UhJBH2D16zEjZlWc3id5/gkGjGP2y57JkNstN1TXCiEqJoLQPgEywdcX1U9QuEbvgM0E4lDVz5sUg773PGnJDt0xCH0mE574lp25waJeEx5BZpZdXnv2ytiVn1ybGAO3rXrMB8yhfO5IC4BJg6M8MVeEuOyihgjOLV3PZ2DdtafGcqaifE3qiG/BRtGzNkpQVUGgcGzcIpsD8VaOYBfA1090w4KzvA+zsUt1NXlZsQddeHISY6vJYYpSf4V+jx/Q/rbrji0JJH/VUnplZonw+5oqoA4BmYdAXTh8iCmXpobOnQdGcfp4eP1ZHpGsVPWtv2c1hEm5DGCrwpBZjE29O0HeAPooo8T9kOpVul1ZmZGiThkVz3WX05/cH19ArlW95y3tyI/u3D+sdurikEddaAtyQMvQNCrCg1s9Q7pGZezuvWRx69QMN4FfQrWzEBHqT/hN7VgnYY8ZwyKo4Ho4N6WA4HrckzG+Jr6UnJiiBQhU0Mp6IcTG4KPDDctuJhUcrF+hXbc
 Kd/xCzHO
 0MgWLAqj54RrjBecOjQW5b7tDwjj24EB6t0mFsWeHo5NYJdfFCq29K8ZpdNzXejOKyB9B9RsA6T8VNv0LoDgrnmOrJ7CiKX+P+iXKoKP4HNYlPHSyn0VmxAUf6bM4ver4wNCdUODOERWW6re/WxINGzN3IWQ78GuRC6As9CHiRxfDktijmK9c+Km5vBEL+zB6ZDVAbDocwenslTc0pcgAYaL9KP2yo6YHu2XK7gOFsn65ugsc3Z3wUEt/0CP2vsn39HxCJd2Gbb8rA7ha30QThwcixWremphx9jR2iXlEUbLO0F2XR2/FCvjzgjWGzncIKgKPvcbfOAU85cQqZ7t82qNrWDfSYSuAKwaxYbrRfuQPeSN9NRUcZH4/5MlZd6aoReQfi1/DXjZUjyDFNH0NboojhQaXFfyJ7xWrTVhoe/AyrUmYHQreEA0Edt2/AkQ5lfo7K5BhQuqyso3BL3ldB3FyYKzcOaSseIP8pYftyyXV8dnPMKpLrfJXs95rQ7EaueOgmo4X3agnh/5hpSLK6KcZaIRUXkuyaIWkG7Khy+a1HpW86RPAzyXL6Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 10:09:53 +0200 Mike Rapoport <rppt@kernel.org> wrote:

> On Sun, Dec 13, 2026 at 12:09:46PM -0800, Andrew Morton wrote:
> > Add wp-marker-zeropage to uffd-unit-tests.  On a range registered
> > MISSING|WP it write-protects an unpopulated page, which leaves a uffd-wp
> > marker, then resolves it with UFFDIO_ZEROPAGE as a monitor would for a
> > MISSING fault there.  The ioctl must succeed, the page must read as zero
> > and pagemap must still show it write-protected.
> > 
> > It runs on anonymous memory with UFFD_FEATURE_WP_UNPOPULATED.  Without
> > "userfaultfd: let UFFDIO_ZEROPAGE fill a uffd-wp marker" it fails with
> > -EEXIST.
> 
> Shouldn't "userfaultfd: let UFFDIO_ZEROPAGE fill a uffd-wp marker" come
> before this?

Conventionally, yes.  But I like to 

- add test which fails
- add fix which makes the test pass

to make the fix more easily demonstrable.

Don't care much, I'll swizzle them around ;)

> > Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> 
> Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

Thanks.

