Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 28DB6606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 01:11:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=p+3IlJ4b
Received: by kanga.kvack.org (Postfix)
	id 441416B05B9; Mon, 14 Dec 2026 20:11:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3F2096B05BB; Mon, 14 Dec 2026 20:11:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 308506B05BC; Mon, 14 Dec 2026 20:11:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C21086B05B9
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:11:48 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D46E9A82DF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:11:47 +0000 (UTC)
X-FDA: 85544440254.29.E1CB8E7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 1811F180011
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:11:45 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=p+3IlJ4b;
	dmarc=none;
	spf=pass (imf24.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797297106;
	b=N5GBhPt6lmrWyV6cs60yGVoai4F+eKQg34gye1NThPuin6g6WVRRRnw6jxyAQWPWZRdI2M
	UmEXLUF/QpiU0fAmeAL5fb+sbMs4CAZb1uI01hdL5gG3OU3RuDRgug9JlpGKGD6w9h4drx
	6fb98SrC3r2I25OdxYgohcFhZIyTnZ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797297106;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gjRJJJx18cGrTLqIQgysKa1iOiw6V8rV6Ij7VQudaFs=;
	b=cXscFb+ZFhqoLzeZ/XO6zRmAlzyMkeD1xEKZ9BuGv7dMKo7DZYPv2Jx+ulNeUwVhhiZ+qW
	lO/nnCbxTMHsd+tMvj9JoPxt2ppfzH98KtO+voatosVxeQsHLmgTd4/gwaMB7+cDYCJfoA
	LS4yPClS7CKBVmbxrGLxPS1nwWvshN0=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=p+3IlJ4b;
	dmarc=none;
	spf=pass (imf24.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3581E40F02;
	Tue, 15 Dec 2026 01:11:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE9511F00936;
	Tue, 15 Dec 2026 01:11:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797297105;
	bh=gjRJJJx18cGrTLqIQgysKa1iOiw6V8rV6Ij7VQudaFs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=p+3IlJ4bpjdR0DLTQZakLU0SdL9a/JZrmocqN8qr5ZBmCNJIx/DcjPclyL3RNnzRy
	 G9vt8NY2mydJCt3pHr1KSrPEpG+3A6JMdb4Jjy5Snh9pMe1MfdHv/K6ygPRLiEWcp8
	 03RGME5i3THmTd3CjhtLRskRHodODksN3d6E2z0U=
Date: Mon, 14 Dec 2026 17:11:44 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: lite luna <NicoleBarnes6102@outlook.com>
Cc: "david@kernel.org" <david@kernel.org>, "liam@infradead.org"
 <liam@infradead.org>, "vbabka@kernel.org" <vbabka@kernel.org>,
 "rppt@kernel.org" <rppt@kernel.org>, "mhocko@suse.com" <mhocko@suse.com>,
 "linux-mm@kvack.org" <linux-mm@kvack.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] mm/cma_debug: use debugfs_create_u32() for
 order_per_bit
Message-Id: <20261214171144.686c6938217ebacb28706c4d@linux-foundation.org>
In-Reply-To: <DM5PR20MB2134364ACAA973A2A7A1899ED2502@DM5PR20MB2134.namprd20.prod.outlook.com>
References: <DM5PR20MB2134364ACAA973A2A7A1899ED2502@DM5PR20MB2134.namprd20.prod.outlook.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: wt1q6d4u6hzzwi9hecnccky71naq64g7
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1811F180011
X-HE-Tag: 1797297105-289486
X-HE-Meta: U2FsdGVkX1+t59fM16wOmUxcwrhBsYj5TNFEJnbdyI8bbwBQqtKBiK5EDvi4NQrdxY4OciKbIj7HsSQBZ/Vm2oFpgRHrJswFKjL4pGNIpLvLyVrrncXl+O4ztocHQmuMqoiE5Nr307jFhltPDCXWmN0L9IWGBeLtN1rhLU31ezLFYYYQc7O/1ew+a9Thr7YKi8RePrTYyaU2Nr3BtloHAvtEieu1XUcgnb/z0wFi0xYgX559UfM9o5ULRtp2rEaoDe+HsjwoDk5QzmikDpxCdgY2lCozwXR7msXaimNldMJG3xYwjov8A0XOZ/y7s6OgOj2KyumwYmZmpyLcQH7UsQs6W/kd4uSBtTd9GerWXarWUW7QY874wxNTR0MDNEkQoDDYcAYXbshmjhwt8u8bKJ+HRFixJwQjdUHszRZJtreoSSICIy2LtWsg1z+p7qMtc4iXiV4R/u9iSjk8wlCEOZWhdz5vTVlW4n232X4EawtOpiAJ/hkl4isIqRkHA7fcoIjJdYrAfigYPWmHDObRQbqHpD/aHE9XBkWM6JfGwCfZEu6c9rgftZiBPDKXtPMh/RjaoGK4722699RbYzJDW37D4jQdFKZxDdW09+MjwWMcj0jlTgfNU1uHoq4nk7lsl3rw6G7SDPBeaXcgJefrXJajr7O33EzNvhTyK0HaEIIEkeA89rAFEJo/XVQ0Hh3thdjeDR4Uc2sxzfLvN12di7X1JjU1usklD8vAwVE3utwcNwj4jX1AUPxtVwdsWDZiUGTdhn1sw81GCtHG+2dLC7ScOStoclgnJKguijdtTl2aoPxi5wJ1K7cjnZ1XITmM2D2Dp34V6PmpS2fIHm6HUo2685ZDQV0mIin94X8HuCWsxwDQfnZV2wrTiNsxcRs5vp9gPI+94LXmHdn3hpIpYs+TwanBlYpyUau5GqgW+2BbqYTwEmjaVgBdb9gXZiHF6KVc6aF/SDfNo4A8AM1
 FO39VNxe
 v96OxKIXQw+gKXaeM1YyeRTRkzKHQhEiydwEAksf17WOjDMOKlYEinYQ1pOmpFKM+XZDlWCiAb/W3+2hrzatdlC2as+exizRrX+2tWM78DQxTg6hgsRCFKOTiWEaeWGJzr0mUdYAo8NVH3YjDejQohDSCERsZyk6REFLPr+e1mwdws6r4RSZykpCb+SwrMpxDcA8PBZz3JpSvAv2Nk63K2GSZqxCYNWAiUUSKy9wyXRdJ9DI0W3gRQ5tpXCcpXTYZoyEicPD5HbCOmdxaI0tTWYAPoA0cUIcWSXKtdpbxeX+M4FcDzH4iaLr5wP41V1h6egwOCSMeaNQm8HHFQ5xJ9cjnJIYFIx1jtAH4hixNhk9JzH2W1bJDQW0K7qlj4Wn79weAwnj29XpCpamOR/cCjwWL4t9O7PZqcIfXPDcLtQMqbqTT1mo+PuQQkEDTf3awCOUmu5ng847cm94KaOj/htNAlh67B31HUVJapOIeZyYmLnEt5yb9WhMr7vsCSyRV0ziL7g0x3eigfKGD128QslT9dN+B2XNBMeC687+aQTanhbIGhV4enoZVnPlekdpQhMDbfuZXD62kzgw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 14:46:10 +0000 lite luna <NicoleBarnes6102@outlook.com> wrote:

> From: luna lite <nicolebarnes6102@outlook.com>
> 
> cma_debugfs_add_one() registers the order_per_bit debugfs file with
> cma_debugfs_fops and passes &cma->order_per_bit as private data.
> cma_debugfs_get() casts that pointer to unsigned long * and reads an
> unsigned long, while struct cma defines order_per_bit as unsigned int.
> 
> On 64-bit architectures, reading order_per_bit performs an 8-byte load
> from a 4-byte field and reads 4 bytes past order_per_bit into the
> adjacent spinlock_t lock. Userspace sees corrupted non-zero values that
> change after lock acquisitions on that CMA area.
> 
> Use debugfs_create_u32() for order_per_bit so debugfs performs a 32-bit
> read and keeps the same decimal output format.
> 
> Fixes: 28b24c1fc8c2 ("mm: cma: debugfs interface")

yup, thanks, thats-a-bug.

> Signed-off-by: luna lite <nicolebarnes6102@outlook.com>

Please can we have a real name here and in the From:?  It isn't hard to
figure out what name will be ;)


