Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3D70606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 01:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=lSfXLrnj
Received: by kanga.kvack.org (Postfix)
	id 9B1E36B05B1; Mon, 14 Dec 2026 20:57:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 989BD6B05B2; Mon, 14 Dec 2026 20:57:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 89F566B05B4; Mon, 14 Dec 2026 20:57:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 68DF56B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:57:55 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 738C0402D9
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:57:53 +0000 (UTC)
X-FDA: 85544556426.11.DA17945
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id BDCB140006
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:57:51 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=lSfXLrnj;
	dmarc=none;
	spf=pass (imf27.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797299872;
	b=YfGH0OSFhtaUXAIF8e7wUz+QYkpxntC3tlrOK72FFhuhTbNIh5bF7UGpUeLVWaejQf3ddF
	U2knvk1i3f73PUHIudoK6dOe3/7czAKoZAiPQ9Rt+Cb1xGLjpYRGSc4RAwsX11M0B+LPyR
	oerjB6eUcG2TcppUWdMmSbHFGvY4/kg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797299871;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=B7YuvH9wgNtfbkJDj8VN1W4/b/vcoaI16wHYYh3R44g=;
	b=UalVq4XOl3RGjkvXKY8RyEebzSfRFeQUpVuqSfeLvD7PhbZ8oOGap22bjb35w06WdDgwvJ
	RVO2E+mq8aGhTwdrXHrhDcSLqXkZr9uCWfd9m9gSf+Ukn19OBCMfmJcNR3N6knHoiRGTDg
	pxbOlsndD9xfWi6OM/bgnBQTj/T2NO4=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=lSfXLrnj;
	dmarc=none;
	spf=pass (imf27.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B4982411CC;
	Tue, 15 Dec 2026 01:57:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14C881F00936;
	Tue, 15 Dec 2026 01:57:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797299870;
	bh=B7YuvH9wgNtfbkJDj8VN1W4/b/vcoaI16wHYYh3R44g=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=lSfXLrnj/Opg+8k+odhfnoU5KoYnflR1LYGzEG5kHxVaCtrV/Axb8FZH+9DPFHe80
	 KFxfkSde+CLISHZUtp2rjgFOznK802zDcE2xKLhiXzk3EeolLxxjIj/sKnloggxDq0
	 u41vJTMcS+1eHVaL1b7b3teZ3HV/MjxYwcRRd7vo=
Date: Mon, 14 Dec 2026 17:57:49 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Barry Song <baohua@kernel.org>
Cc: Baoquan He <baoquan.he@linux.dev>, Thadeu Lima de Souza Cascardo
 <cascardo@igalia.com>, Chris Li <chrisl@kernel.org>, Kairui Song
 <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>, Youngjun Park
 <youngjun.park@lge.com>, David Hildenbrand <david@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko
 <mhocko@suse.com>, linux-mm@kvack.org, Usama Arif <usama.arif@linux.dev>,
 Alexandre Ghiti <alex@ghiti.fr>, kernel-dev@igalia.com,
 stable@vger.kernel.org
Subject: Re: [PATCH v2] mm: swap: do not try to swapin large folios on
 non-THP_SWAP configs
Message-Id: <20261214175749.ebc6f1c6d22949abf97855f8@linux-foundation.org>
In-Reply-To: <CAGsJ_4w+TXgTksqQsfLb9U8eGiE9FAC-vbLMcm8gJT9cMuCmPg@mail.gmail.com>
References: <20261214-mthp_orders_below_swapfile_cluster-v2-1-185b55654ae7@igalia.com>
	<ayCZHK6C5jnW9yf9@fedora>
	<CAGsJ_4w+TXgTksqQsfLb9U8eGiE9FAC-vbLMcm8gJT9cMuCmPg@mail.gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: wrz8yg4sg8yfa5naj9bqw1zq8mr1shrn
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: BDCB140006
X-HE-Tag: 1797299871-114800
X-HE-Meta: U2FsdGVkX1+VGNMf7pIG8E9lKLmgPXOQuxGRWYP/QO/DGNJyXbm2BGphH1l8xXSxGKcmT4iF40+UO8/1sTSvH2kmLZTIuMeqP8RX6DACmYCG5jkiJxUgqkK31/YCJ8y/zPDo1rFQoLGdo6vJWiyv0YVD4+NJI0lXkwmiOQ8XJLhQo3jVQL5MFQxXPyYdh9+JNvZUDiYm3pylAyks1e1wJ4o+uICJoiTh6sPls2m7KAeczNHRkrgWq/kOF2FdM+cXdPMiSFv66h+F2thFKc9en2bYPOYwQX+NkkCl5P6LnkpNgzE3sELvcRIqvsjhxDU7WHAYdj6viBDpzZTQa3IDvv7nm1Fo1FyZT/vuEMG7PscmZKfgn0YslFwx6QFZjfQgkLjuO+0me6L9RNaZf0pztrvMiRfLBFpVK+UtnnxQ8S0EbtfeuVQLnb+BMqgnORhvReW/MD2OUWTECsjfiUWVUTitChF7CEtSUSLtmPqCl69tdoHzKJnHgnv9BEpWVTdXXeHfdXqCwpJYqevO2cWKMWFwBzPyrsah2qRPtTNroDzG268H7yKuJu870RHBmoTWgay2ctZJlToG/zZmMbZWP8HZwGeqdLQsze3DF2vJP/E1cUq0zeFYjGbRlCmungNgF/p85WwFJiv9bCTuTZ4prdY6b7Jt1YbUCguehv2nZcGZC0CctTWvaac+A76T5lzlqhQAPPT89i3D472gjAxu67xJ1Xp5CWHGKWbrs/h5wdMtuvFFy8u6eZFG1SNqhDSon0piUmReO0HL7q+CrLoCw35NnQlUhJRVeYF+Cf7nELYIgK7TpE4pKTN+GyTm+h8BSDbGIpCW2NJ66lE85/bnPMiPjLICXfKH06+m8ppmbDQrGoYjgdlt19ZGGWiKvhfMutavHAwZ73RvKFac93pwBEAs/0A5PVJJIbq5aM+JfZg/Nnvl84yLaEJ+kBqkZnkp+0P9dQ+P/UKZlBU8yFa
 tMS0sD0M
 GcnfG3jeTtTvSfNVCoiBH7NTvKdiw9u6nVJ8nXwiDQush8OFQ9gELvrkm928yNcHHQ7rgYTE16WGwCKmQX2RLPsSEk5yeYwe88JfYrYmhPEw6hjIVFinG5dXKvTn02ISDWT5DJ2xGN3s85Oyk0bfRxWLZqd17Zc66pDRqcJNEPMFqRnyxYTqrjhI3ClxvBu5Gi0oc+ePwHvweeESv1qI3OEegVdsX28DcUuNPERtc4l7aIPFBrIVe6kRm6gnS0kCNcUEjlOtiJnBJlColoaGunhnWKObjuisGGCzd1Zv7zTWwSTBayfR62lnRC8ODLz8mmFciHAVTP130vQMvlxRzKo92x6qg4x/gscTRceW98sKEYJIYb5mvkNZWYiazHXdOQC3vEK5zZXdtKQWAKn8FSlEIUOZmihdtfhXLJB9fz6kANWIpt39UZr0/dGCiEHFrSRWYWmwT+htRqbk9CImiD9W+Scwz2DzwqwNPxADa5dE1M0bf+4ETvcLlHTLt79sqbpjn3R/hXdYcTD5YmB3gOWqNAA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 09:38:21 +0800 Barry Song <baohua@kernel.org> wrote:

> On Tue, Dec 15, 2026 at 9:34 AM Baoquan He <baoquan.he@linux.dev> wrote:
> [...]
> > >
> > > As large folio swapout on such systems will be split into 0-order
> > > folios, and those will rarely lead to aligned contiguous slots being
> > > used, such mTHP swapins will rarely happen. That means that checks for
> > > such alignments will also waste CPU time, so just not try to attempt
> > > such large swapins in those systems.
> > >
> > > Running thp_swap_allocater_test shows no such large swapins happen. That
> >            ~~~~~~~~~~~~~~~~~~~~~ typo?
> >
> > [~]git grep thp_swap_allocator_test
> > tools/mm/.gitignore:thp_swap_allocator_test
> > tools/mm/Makefile:BUILD_TARGETS += thp_swap_allocator_test gup_bench
> > tools/mm/Makefile:      $(RM) page-types slabinfo page_owner_sort page_owner_filter thp_swap_allocator_test gup_bench
> > tools/mm/thp_swap_allocator_test.c: * thp_swap_allocator_test
> >
> 
> Good catch! I guess Andrew could update the changelog accordingly?

done.

--- a/patches/mm-swap-do-not-try-to-swapin-large-folios-on-non-thp_swap-configs.patch
+++ b/patches/mm-swap-do-not-try-to-swapin-large-folios-on-non-thp_swap-configs.patch
@@ -49,7 +49,7 @@ mTHP swapins will rarely happen.  That means that checks for such
 alignments will also waste CPU time, so just not try to attempt such large
 swapins in those systems.
 
-Running thp_swap_allocater_test shows no such large swapins happen.  That
+Running thp_swap_allocator_test shows no such large swapins happen.  That
 is due to the splitting of folios leading to a reverse order swapout of
 the 0-order folios.  But even with that fixed, large order swapins rarely
 happen.


