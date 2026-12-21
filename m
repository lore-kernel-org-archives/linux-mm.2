Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 024B1606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 19:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X+r9C1u+
Received: by kanga.kvack.org (Postfix)
	id D4AE96B05B0; Mon, 21 Dec 2026 14:32:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CFC3F6B05B1; Mon, 21 Dec 2026 14:32:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BEA8D6B05B2; Mon, 21 Dec 2026 14:32:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A09326B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:32:41 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 27114A15FA
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 19:32:41 +0000 (UTC)
X-FDA: 85568987322.12.85FCB64
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf09.hostedemail.com (Postfix) with ESMTP id E9CBF140020
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 19:32:38 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=X+r9C1u+;
	spf=pass (imf09.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797881559;
	b=di303i8n14Bc0JtD1qqGWAkVPjSbTiz8+oWS+CSnG5RTqi09o/DvFsAGjQs8V2sUrEAofV
	ofPBJZVqUCyx3gh+zDbW5gwE+xUjGntZ0+BAiR+23x/c6vWgYBuope1+OFnZ3Fg6LPbULi
	TYzrvHb0Ce1u9z5pIc2yHwa3n5qtpmY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797881559;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=u9xLvkcTlGYBpPnQOfKCGzlrWxiF5JWZuN41syEYhP4=;
	b=8JBzuv+mJfPV9jiAGYR4rmFR7piyAYT8usR5K1LW9gtz0motabZT0iYs7Aru6cCD5TMlc8
	HCEt6KlDMRLdJFpZ6D1/iOEwI0M/ML5nvfRTy6h4oJD445onA55ErW6Nuo5x8jWsRzE3BX
	OK/vspIojzW4cFNhpFop//E9Bao6bd0=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=X+r9C1u+;
	spf=pass (imf09.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=u9xLvkcTlGYBpPnQOfKCGzlrWxiF5JWZuN41syEYhP4=; b=X+r9C1u+R+qoJ3y4SVQEJlCxYO
	s1DaGGjFzWonqSiHAIKFpdNScr5QQ8AHGNc+oi+Q0G0Mevhp+UkZXp3hHJXC8nxPkJsBZDlIUhiWP
	SOORsMxokXSFIo84HM6AGvJX9lNTHgOcB2YcGsHh8wUHBxvNs0HBeaRUFjiwOVWTPQ3GsmiKP2TlU
	MKwt/oqOw02Z/BUYcWzWWfKiEtcy2kfksweBFRIG/ex8sewKc32K3IRDBAa1he33l05j8SldDfKRB
	MmzRSi4aAnxOw8QwZazgQYKSAuQOO+gc7mgX2RUxCC91TKv5Vn1gAjAj3HPsCLDNFv4qfUkxPuGn1
	A/sqzSKg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfj7c-0000000972F-3oCx;
	Mon, 21 Dec 2026 19:32:37 +0000
Date: Mon, 21 Dec 2026 14:32:30 -0500
From: "Liam R . Howlett" <liam@infradead.org>
To: Alexander Potapenko <glider@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Alice Ryhl <aliceryhl@google.com>, Andrew Ballance <andrewjballance@gmail.com>, 
	maple-tree@lists.infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] maple_tree: fix out-of-bounds read in node_finalise()
Message-ID: <oftmq5smv5qvrypgpuwquhlaatiomsl4qyhmfmsrimhqcvfphl@patxtuwrpep2>
References: <20261220134402.1021531-1-glider@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220134402.1021531-1-glider@google.com>
X-Rspam-User:
X-Rspamd-Queue-Id: E9CBF140020
X-Rspamd-Server: rspam03
X-Stat-Signature: zxagifzwk4ou3318j9jfdgszngmytqob
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797881558-875033
X-HE-Meta: U2FsdGVkX19tkho0S8Xygx2hWJbztkc4pCPg7DpU8f+OHUF2V2N+qKmx6wU9vWTUBHYd/gvHymzBgP5L3xPOyWnOpmdkcF0ZmuflJffFvJlpGFw/3gX1ZAGV98Sla8F+FWfLfZpbT1OAiT8n0UeEIItbQK5ttswzERVZ3iVe8geVOURYm1JbLvXY/uMdgw9y42XeNxX/teVo5cm9Wd0NWqwvFY6lP2fOOWDlVSrwnZHUHHiS51b2EEWRsVjCWLbjTL9eP0IGfFk6ol9pQqKRlTP8MAiKv6KhAIAxr/uPlOsSQJBMotmL1Vmhx71WwRGyqHUqfWb8oi19s+ywkSwie/aroEVwL1GjBnVPIGbnuoNXIssLNA58gGAEGBLpvdSKrUOgGiaMxj1zVygHOc3oiqTE1X2/RuCrahX7vFm70cEyAfJEzKAVWBqK/Fa3SS52ckB1SlA+FmkHt2Y5+DFSdmAJDIFR/DoU3ld4qlDA1saMNqKLLmcRO5XuqWLNqJlNSypYNpGo7t0HwNdoMD/CV1djTBEtNb7KLSkQoK5twc34hUVodurWOAsdyIqAk+5u2vNgVAOB0nrfmHYBJOUzwO9QT0UkTYe0FT1rX+W5SXU2Cqy6CCgxIOWJ8QB/5dNIsZ61j/XOPs4zqJOVHrUMHNxXbtDzghXX6mjk/9eqXEZ2O1DMm/SRPIQ3AUtemnrHNEEA/fZZbzfWNEzNj4mpvTyzD7YmwzWWZ3g21mSAh42H1/MqSX3IiTgy9EFxodjCNt4aanq43SpC695NUhWNC1/iUppAPPFQjlGcoF6fQnpinGt3g16Y38kLqVGLEoY4svVUV4sLjvZSmnIss1sAGkoSP5dnWWzHvYMu172m3DFdpKE64A5IJEfkn8DfAa4/dX3Zo8TqSa58DnPJLUVEzmVgAft4R2NsQiCN7OQ5+y0OJqRfwOPLghRW2SxJ/qcGTyCwAAsgPpOfgxYJgkM
 NxXWR1Y0
 S8jO9YZFNJaouDFxcA8IpttwT0wt4GhDZNURL7lD3INobT7S5/pzsIoWvOaEqtVHRMJh29zRVC4nhS9RR30WWwaQgLF55g1HZ/Y/tHocJ1Wl0vP2uU+RtLoIO3JL26nvTT+ChFbfszZ/D6FvZfXL/FAJJDT8j86LWeOkcD6KtOxCHAHCPKN7BVCr10B2/dHOBu79X5z8B3kmMrZDXJIZhHRW+ag89iHpG5LSk3HySr52cC53U6LYzHnzz3T3Gp6TIw7b1M5C/M5zKznbGn35+PS+Ax3bm+Q4j6BzJeA7ysoOoqu1XQiDA3b9SJE4rxYTtzb7kJv5ROL6/+QDOGWUKasze2s2ytEq2RVCOfn8j9Vz/NXfnSezSYleRHd0zn/AEbcjsL9OqXnMxAtkSZHEw/Ml/GDG3VytH5n466KYvKYMdlyIu6AOaLDHymIkserc+vPSe/0+oPGALVe5wt7YkFZKHmG/4ZoOMYzqrwX4g5w/A2Td7nOc8Tvi2Do4zLsj1M62boUejqsgmV6fwe7G0CP2EKaqJUy2mxxyfvFOe1zxDfz4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/20 01:44PM, Alexander Potapenko wrote:
> node_finalise(node, mt, end) treats end as a 1-based count of populated
> slots (in the range 1..mt_slots[mt]): it zeroes unused trailing slots
> starting at end, records end - 1 via ma_set_meta(), and its callers pass
> counts such as dst_offset in cp_data_write() and cp->end + 1 in
> cp_is_new_root().
> 
> However, the max-gap scan loop in node_finalise() uses an inclusive upper
> bound (i <= end), so it reads one element past the last populated slot
> (gaps[end]).
> 
> When an internal maple_arange_64 node is filled to capacity
> (end == MAPLE_ARANGE64_SLOTS, i.e. 10 on 64-bit or 21 on 32-bit),
> gaps[end] reads one unsigned long past
> `struct maple_arange_64::gap[MAPLE_ARANGE64_SLOTS]` into the immediately
> following struct maple_metadata meta (and tail padding).
> 
> This escaped KASAN and UBSAN because mas_pop_node() zeroes newly allocated
> nodes (so the out-of-bounds read observes 0), KASAN does not place
> intra-struct redzones between gap[] and meta, and UBSAN's array-bounds
> check loses the fixed array extent once ma_gaps() decays node->ma64.gap to
> unsigned long *. The out-of-bounds read was caught at boot time under
> Safe C (-fsafe-c) subobject bounds checking as part of the work-in-progress
> Safe C Linux port (https://github.com/ramosian-glider/safe-c-linux), and
> reproduced standalone with the userspace maple-tree test harness (72
> sequential mtree_insert_range() calls into an MT_FLAGS_ALLOC_RANGE tree
> reach node_finalise() with mt == maple_arange_64 and end == 10).
> 
> Change the loop condition to i < end so only the populated slots
> 0..end - 1 are scanned.
> 
> Fixes: a9c6716e088a ("maple_tree: start using maple copy node for destination")
> Link: https://github.com/ramosian-glider/safe-c-linux/issues/6
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Alexander Potapenko <glider@google.com>

I have the same fix in my branch.

This does not affect any user - it is benign, as you stated in your
description.  So we shouldn't be sending it to stable.

My patch also changes the kernel doc to make it clean what end
represents.

I've been holding off sending out unnecessary fixes until after the
holidays but this is the second one of my fixes that has been sent out
recently.

Thanks,
Liam

> 
> ---
> Note: An LLM helped verify the reproducer and draft the commit message.
> 
>  lib/maple_tree.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/lib/maple_tree.c b/lib/maple_tree.c
> index f7f51f1..2f7e4e3 100644
> --- a/lib/maple_tree.c
> +++ b/lib/maple_tree.c
> @@ -2024,7 +2024,7 @@ void node_finalise(struct maple_node *node, enum maple_type mt,
>  		unsigned long max_gap;
>  
>  		max_gap = 0;
> -		for (int i = 0; i <= end; i++)
> +		for (int i = 0; i < end; i++)
>  			if (gaps[i] > max_gap) {
>  				gap_slot = i;
>  				max_gap = gaps[i];

