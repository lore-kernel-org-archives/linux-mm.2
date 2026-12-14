Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4EEFD606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 07:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EkhbhoPo
Received: by kanga.kvack.org (Postfix)
	id 705396B05B2; Mon, 14 Dec 2026 02:10:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6AE686B05B3; Mon, 14 Dec 2026 02:10:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5C4146B05B4; Mon, 14 Dec 2026 02:10:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 404706B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:10:07 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id BFEF3C02A1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:10:06 +0000 (UTC)
X-FDA: 85541714412.22.AC938BE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id EE709100004
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:10:04 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=EkhbhoPo;
	spf=pass (imf05.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797232205;
	b=l9IQ2tkCJ5HX6I/IjwlNuAh4K0MaGqqPqbMwNbIDqactH3+MXeo5N50uVKmlQV/TccCWKb
	GPT0Ib9HTVRxd17QAtTNPqbPPeCGM+RyeIMgV2T5HISjpD5JUbVvx0gEzbwQe1ACFpcp1m
	jtSarJQCxfaapHTPZJTaiinChWN6Lo8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797232205;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7y3r1yQ3hbt77QBQFe+3iGQUMoSvxbJahj4tAccENFs=;
	b=WNXb2HVie/8yaMBpOg2FvQonQBQs9ma98Yfsem9o9EqcQyn6pq8J+1ttK+hmNRG2EcxxRA
	l2B5JlIHk3VUiGxnTtcUDpsMqTasPFep0n7HfqSR7DRzBr/1VNIimV+zyATfqWpyN1Pufc
	3GRCT5F33q2AN0Q13aL1jY8XGYzsUpQ=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=EkhbhoPo;
	spf=pass (imf05.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 527B961B43;
	Mon, 14 Dec 2026 07:10:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D02BC1F01564;
	Mon, 14 Dec 2026 07:10:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797232204;
	bh=7y3r1yQ3hbt77QBQFe+3iGQUMoSvxbJahj4tAccENFs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=EkhbhoPo9EfwcnsTIaOJtMPbNUp15eVHiEZJrnNhk8WKSCQvrXRYgcVeew5KdN83j
	 owAAdSB17oobryeibfu91/fRLgEpPo6Mj9O3lAD+DY7Do4lesUDUN2OwO5kVVx2X9Y
	 Zz97YU9eVpdQjS/qUu1Enm9p3/jsx3WGNODdLzRY=
Date: Sun, 13 Dec 2026 23:10:03 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Minchan Kim <minchan@kernel.org>, linux-mm@kvack.org, David Hildenbrand
 <david@kernel.org>, Huacai Chen <chenhuacai@kernel.org>
Subject: Re: [PATCH] mm/zsmalloc: pin the module once its movable_ops are
 registered
Message-Id: <20261213231003.79558c185ddbdb9202a58b3c@linux-foundation.org>
In-Reply-To: <ax-B7nE_S8Ry-Jm1@google.com>
References: <43b2b2de2be74de98e7759cc2ab0ed8a.1@linux-foundation.org>
	<ax98Bvw1etDItVC6@google.com>
	<20261213214113.638054148347d35719fca690@linux-foundation.org>
	<ax-B7nE_S8Ry-Jm1@google.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: aykjpsa9defuixifh4eeptjj48bxdeuf
X-Rspam-User:
X-Rspamd-Queue-Id: EE709100004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797232204-337586
X-HE-Meta: U2FsdGVkX1/CD4AqJZ/9wMldgiv16zB5w4ffhsaZA8vgJTvVW2KVzTZHORva9tXiN1YsKyrdLE2ZK/tyb5rDEr6Rk20MW1rm/jA0WGp0n1AduhkjWdkvIJyPWclFpytYEVPF/gG/pO9mNs/ckyqmWX/BFR+OzXfGQw62W8q6pmExImW3qG9hBvLrNG72dcaGiUlZVIVs5nLwSkPB40g5i8/4nJB9ypr2h4PuSgDUl+0QQwoG15S59e6NuP8ymT1YhMiQpyyaW5GHO/7BkVXx/Dc88/iePSaf2mrmk77Snr4BtvmJkpwXHcLe+mVN/77y8IyKM0hEWpZ/KgsusUIhdcsxky0snSje2VsQU4vzcS/Z7/I/Wccuf9AduTpqRZdvMpRODDWdIdIS+1cklcZHZmthDlU1X4N36DSahIfoTGZnsNLHrgjU1TKSjLHL0XhajRGh/68XfLskaxGDnwRdYUZkIcD4SXkP2u1NBitMmfRyi/Kp1VXI/uys9/ImgrxZjHEiWFYyokrwBSDIdc5+w+vEtBdK9QTm0zDMX5iSueUpkTQnq0aIgdxkKcbAXZficrOO6Os6a4PyauNiDQiTZoedaIxDl8MCggS43pvRPFh3JGr7J0bZN5PlDGa8mu5m1CVGeTpFX+Fg12flqa4cj9YXiZ7cvoSrYPG0wQrVp44p4KTN5l2at1kRINv3EWcmJGvft3i9aTBWk+kK2jR0vreisWGNYpDKyAhnkdU23dI+K+os0wfsklXfGfaEeblUkwp9Ic6aGUz2kmts5NRAVsFXAffviPC+iWxU4zrqZ7kLaf+DsMxEN2+YKkaxJs9U7cwAQJ4swov8+JCxoL9/jTI4nJYA8TEtwlGJpgd/zyqxBda12ZErFrA8/keIkaqY8YhvbcjKHGBzLsusQDwRlI7oxQIzjWNMC2e2vNq33u6AHSVERqUlKsPeVKrmtRlwXwbNFnLmGH3DC7kXqqO
 UYMD+mBs
 c9QyaDsL22U7K3JP1o+mNkFqpZalk8Jr0VUvViPyBB9xrn512BLVLxJrzNLUbCbytBGIOXojSxE4s76h0Z8r7hF2clibfm3Ix3XVwt9XDE2H2ykJsUsUYM5EJ9AG5aIcpSTAam2trKpPNKOWXJzQY+ZXD39DaIx2rKAB6ZoVtYG9MSfoHzP2TDo7jCEEvYieV24GKA9DCNpSIGxh8gBCIcx4EeJnQ4gPcfk6kiTI0zpQGfEVD20Y9IlWqXPP4ndhChsZaXA/1gWkzwLU0VLoHvYypLDRWwbTsoDV/Nrwp5KBv+1V8dElXAgRsryJoQCnTi7Fx6Ep8wxSQlRZQQwqt1OvD3mtwUSuZzJsvKqdJL/CeUZZr09f5kMTxQXvFeUOL8Ui8XaRoxyZnGj4y7bO9M5P+2DdhUMWg3V/rbUFZWpP9qxadNPz4zbAr0rRtXkxBJZ4j8ZWjPl9S4l8GPnAnkxCaLLA4GqvF4ciuWTwk/08NH5xoe3KjXVaKdA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 14:46:09 +0900 Sergey Senozhatsky <senozhatsky@chromium.org> wrote:

> > It's a quick-n-dirty workaround for an improbable oops, pending
> > something better.  A proper fix could involve taking a ref on the
> > module while a page is isolated in isolate_movable_ops_page(), and drop
> > it in putback_movable_ops_page() and migrate_movable_ops_page().  That
> > needs an owner field in struct movable_operations and is a lot more
> > code.  Or maybe there are better ideas.
> 
> Maybe also __rcu zsmalloc_movable_ops, but adding ref get/put to every
> isolate/migrate call is probably too much.  zsmalloc tradeoff looks
> acceptable to me.

OK, I think so - it seems that rmmod zsmalloc is rare.

If we were to add this module handling in movable_operations, zsmalloc
would be its only user which makes it harder to justify.  Tricky
problem :(


