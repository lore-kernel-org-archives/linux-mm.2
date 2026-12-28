Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0118E606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 02:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BbW8N+Jh
Received: by kanga.kvack.org (Postfix)
	id 0D6CD6B00EF; Sun, 27 Dec 2026 21:37:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0876A6B05B3; Sun, 27 Dec 2026 21:37:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EE1FD6B05B4; Sun, 27 Dec 2026 21:37:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CB7326B00EF
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 21:37:18 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 45AE880525
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 02:37:18 +0000 (UTC)
X-FDA: 85591830156.15.C5A4460
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 7FB681C0005
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 02:37:16 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=BbW8N+Jh;
	spf=pass (imf21.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798425436;
	b=odO8WM8FP5gQW5tLYYLiW0iNau+0D2WAAcPlzqVgcEI/rvGggr04VsBb+ht2FCkI/UTom6
	GGunLy0vM05tRgrfeFvzVPyTIrdcn5FHom1eOKjagviaP3WpqneldZ8SCpzdaIRuncfH1r
	/G7QgzbK9rt6v4nbY8TjQpGCR+L2DsI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798425436;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pdsAdOT4Ri/E1Fn+DcRRppeaSUgdm6XbUm9v6xR0T4E=;
	b=Y1tyOvNwfsRdgZOhOnLB34euBNzfMSaHWtssQ+OqdI/sFeo0WD2Ft7fjQvInYUD30m5++q
	Zn1QBDCmcEMhLbDroFAJZ9nIl/YW3+GuVzMTix1du+o8UiRWciHc8rH/QaHTZcW39rtPII
	AuiXoRkDvzZ0K/QRqnXQNaTeIBotyYE=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=BbW8N+Jh;
	spf=pass (imf21.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8915560D21;
	Mon, 28 Dec 2026 02:37:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0964C1F000D9;
	Mon, 28 Dec 2026 02:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798425435;
	bh=pdsAdOT4Ri/E1Fn+DcRRppeaSUgdm6XbUm9v6xR0T4E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BbW8N+JhYrptmwHIwqsmnHTiG7KeIxegm3vV+1BUEpV05fLMyFxNym6rCkxzEvGF7
	 Qg3Jybb06tD/SzG9EGTs069yMqFkA7wWsabG+HRSlZ2E4Wi6wTXpgQ/w0520XUJFEL
	 cBqAKySEFozDaBL2b/K3zOFkA2poTQaZ9fN7P+/Q=
Date: Sun, 27 Dec 2026 18:37:14 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: peder.bergan@gmail.com
Cc: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH] mm/readahead: skip read_pages() on cache hits with no
 pending I/O
Message-Id: <20261227183714.6ff680df0f82a6f494bfcfb5@linux-foundation.org>
In-Reply-To: <20261221-perf-readahead-empty-batch-v1-1-70940599ad55@gmail.com>
References: <20261221-perf-readahead-empty-batch-v1-1-70940599ad55@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 7FB681C0005
X-Rspamd-Server: rspam03
X-Stat-Signature: mmnz6zcknjnsy73tu9bk7nzpfntxdbtk
X-Spam-Status: No, score=-11.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798425436-60113
X-HE-Meta: U2FsdGVkX1+0YXbVjODN9AQwFVnE5asVMozmdQ2FntWOzXhtMORuhCB43BVbuJlE8fc6pOJJWsHhK5zSjOq4ubbhPTR9NMeB90cJFVRn/+EWObE8E7szRfGVzFJsPfZLuHALdDpVl7IJR4ILUpmpZOZ/VAOpzRX3sOqcg1H77GhnY6gBKT7H7r3ero6OCf+1VrVfhLlVEp6OjxfGK0ULxIGj8a354It/GVVlk7U3OCwqlcdpMh7EZckVGOCPOakTyXMpx3YteSPgpp0VIp5DrwBgMzleY7p0xsBUgNN3MTUKxkA/1MGZ5zY+i/RYiedFiUfaRZBRSt0LbcXzlyoFDBDD5UncW7WWm35nywOsM5hc/+S/WVCv0hLWqT+tiefP6MLhki4ll2XeSoDNOn1yWyNejVZGwKsigP7qGvDpn5tPyDM59+pTjmRAuFgf7pqx9/lTrreT3lYJ+/v6gnvT+wfhNOir4neYcPOMBlB22wKJ/umGxKuW4ig6Hds0Z+PHyohP5ZT47lPKHEW32L2KdT+ucnUzyVHurjAIjxKUkp0jwz2p4QG0gXDsCfrl4DpuOonJDqwfmU9k8VAH7V9QSk2ZfpLLjQc6U9NHMAgyZJPWLiNlQ/mlHsRq8VrIqQ9n982xY1E8JwEQ0Qb6SU+WK0sHd64CtU7S0oHtMqZQAScFbHoNO34mjZ8p2KviDujNIfp53fqPRsHVfT37B1WGePwUcmKJk3UOms2Yi1Ub70HT4ETA2XnLQw+7TQwDus7sDl38ppNGtYIkht7UmJr1t/9QvUqwPnc/3Crme9Lw6PSAfdw6lZg0qVSndVmGEBiax8VsUC0u3O9AZR+4ZbjjnqSkYn2Yt3ZvANgNmeumvmxbw6EIKBnAjJUKXwljzu61k8b3h5qVqNjuQ6xBKd8joH4TqHk6vyOszZXrfFlDpAoLf8b1n4gC/4D9GNTVfvfWyconSxJu0VeVDxMMdx2
 xXNnabnt
 8+CIM+RCBuSi1py3tC7nOLy7vfSrin2oVsEH9XQX7+0GA+QLX3/VkjwKCs0Z1LWJrt6G+JuR5QvdRot9LLWEn5W2D6y1Hil9ivK75bTtZy8b8Qzieb8WLjySVcqmqXCZoHY+YASOxZhiag97SCgdVNTVt83Ss9AWhmPFHpWaPw7zzmds2cudGpB80CnpwfcY8QXbNT7nmLv9cR+XOGCYECtlpOl/qixFFc/yKrLkxDOsfzxXT6rVDEQyShPRWYEWHXlOGWaBo9oplBEs9f8O9xC5Dx3JM9GLaOBkiFmYPrXKPgV3RX8a5mmKObjd6nsn78qVv+rUBXzdYxka4YGX0k/e2Rwhw/WgdzU/oKp7ngmI/unPDInjPhqCLiAWCSXrY4lzp8u35DB22nagLF9s0Xha5MEC+LAtrvm1Nz6JdnUjs8ufcD4NhBr1ieI7hkhAIzIDvI6oGGcOPwdOWtbSNjZfz4cNIqKGxONqhrp+BB4+X8+2pvemeZ7qcd1a2PEESZ9m7Yg9kP+p6Agv7V+wLwdTB7oFdaOeZyqdh09F+CyXgCYYi3CkemUKp0ucAkawvv73b3tZGbNib3pegQYs6spspD0V79FhSOdyE8niUCGT0lNIKq5urnICevQBNf8zjbuDH/Z5CNVCyBEVWK3IG/DMf2w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 19:07:33 +0100 Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org> wrote:

> From: Peder Bergan <peder.bergan@gmail.com>
> 
> On a cache hit, page_cache_ra_unbounded() calls read_pages() to
> submit any folios accumulated before the hit. For a run of cached
> pages, only the first hit can have anything to submit.
> 
> read_pages() already returns early for an empty batch, but both GCC
> and Clang kept it out of line and set up its stack frame before
> checking the count. Check readahead_count() at the cache hit too.
> This avoids 32 empty calls in the loop for a fully cached 128 KiB
> request with 4 KiB folios.
> 
> I timed repeated POSIX_FADV_WILLNEED calls on a fully cached ext4
> file in x86-64 KVM guests on a Ryzen 7 9800X3D. Median reductions in
> elapsed time per call across paired boots were
> 
>                          128 KiB     2 MiB
>   GCC 16.2                 16.6%     18.0%
>   Clang 23.1               11.2%     16.8%
>   Clang 23.1 ThinLTO        4.7%     11.5%
> 
> With GCC the median time per 128 KiB call fell from 203 to 170 ns.
> A hit that does flush a batch now tests the count twice. In a
> follow-up test with 64-page requests, alternating cached and missing
> pages took 0.4% longer on ext4 with Clang. A cached second half took
> 0.7% longer on ext2 with Clang ThinLTO.

Fair enough.

> --- a/mm/readahead.c
> +++ b/mm/readahead.c
> @@ -279,7 +279,8 @@ void page_cache_ra_unbounded(struct readahead_control *ractl,
>  			 * have a stable reference to this page, and it's
>  			 * not worth getting one just for that.
>  			 */
> -			read_pages(ractl);
> +			if (readahead_count(ractl))
> +				read_pages(ractl);
>  			ractl->_index += min_nrpages;
>  			i = ractl->_index - index;
>  			continue;

Problem is, helpful people will now say "hey, that's unneeded" and will
send us cleanup patches.

An explanatory comment

> +			if (readahead_count(ractl))	/* here */

would help.

But perhaps this would be a better approach?

--- a/mm/readahead.c~a
+++ a/mm/readahead.c
@@ -157,15 +157,12 @@ EXPORT_SYMBOL_GPL(file_ra_state_init);
  * to the end of the originally requested range because, for example, the
  * filesystem may expand the range upwards.
  */
-static void read_pages(struct readahead_control *rac)
+static void __read_pages(struct readahead_control *rac)
 {
 	const struct address_space_operations *aops = rac->mapping->a_ops;
 	struct folio *folio;
 	struct blk_plug plug;
 
-	if (!readahead_count(rac))
-		return;
-
 	if (unlikely(rac->_workingset))
 		psi_memstall_enter(&rac->_pflags);
 	blk_start_plug(&plug);
@@ -192,6 +189,12 @@ static void read_pages(struct readahead_
 	BUG_ON(readahead_count(rac));
 }
 
+static inline void read_pages(struct readahead_control *rac)
+{
+	if (readahead_count(rac))
+		__read_pages(rac);
+}
+
 static struct folio *ractl_alloc_folio(struct readahead_control *ractl,
 				       gfp_t gfp_mask, unsigned int order)
 {
_


(I guess the read_pages() kerneldoc will need to be moved to suit)



