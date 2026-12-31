Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E5862606A68A
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 01:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=BC10UMqu
Received: by kanga.kvack.org (Postfix)
	id C9AD06B05B2; Wed, 30 Dec 2026 20:16:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C4A836B05B3; Wed, 30 Dec 2026 20:16:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B5F9B6B05B4; Wed, 30 Dec 2026 20:16:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 918546B05B2
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 20:16:40 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0F13212011E
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 01:16:40 +0000 (UTC)
X-FDA: 85602513360.26.5848B2E
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	by imf31.hostedemail.com (Postfix) with ESMTP id 088BA2000E
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 01:16:37 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=laveeshbansal.com header.s=zoho header.b=BC10UMqu;
	arc=pass ("zohomail.com:s=zohoarc:i=1");
	dmarc=none;
	spf=pass (imf31.hostedemail.com: domain of laveeshb@laveeshbansal.com designates 165.173.182.15 as permitted sender) smtp.mailfrom=laveeshb@laveeshbansal.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798679798;
	b=QUkZ0E/W1VLKUhFSiKwa0wNdEgiQg3I1Owkn+A8wDu4qOP1pmklN0WpY3/rK8WKkCjh3rD
	ajfGLhUalfXJ+rMqbJHGMORcDN5qpWv/Wurvhhz2MLfTPaGH4fyz19mwod1M/hF6UVVz9C
	5xboex4FcLnQ/6FPO2yHcpfCJYB3j5A=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798679798;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XVuhXkstJqxv3h8XZdMY1Ie6b3rVvNkvqy35y5HKwc8=;
	b=EAUN8VqxEBKp+FCSDPh6EFuVoa1Nz+afuVVHSBXCdNu1o+gjwMyniwSMLxx2VQjygEHnjP
	PopbnQavidVhM2Rlz8LrF/tSsypcn4BOztPdXjcnbYT8cflyNRtI7LMfL7z35LtTCgTAnO
	NZAU2fL0VA63vdaCc69VUrIlC8Ev29I=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=laveeshbansal.com header.s=zoho header.b=BC10UMqu;
	arc=pass ("zohomail.com:s=zohoarc:i=1");
	dmarc=none;
	spf=pass (imf31.hostedemail.com: domain of laveeshb@laveeshbansal.com designates 165.173.182.15 as permitted sender) smtp.mailfrom=laveeshb@laveeshbansal.com
ARC-Seal: i=1; a=rsa-sha256; t=1798679778; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=I4Dx+3hdE1knee3Oz1ipvTE80q8z5etapovwu7clXhQDc715mGWRIuUs2XECxu2Ik3HNP6TezqrsxWKBHMb9RhRrQyvGBfCyyuGTX2JFSnPpUombZWJ7U6WeA0ecxL0AxVD0G0lu6+BYlLa4USLlb2NXecGRD1ef3W/7MHO6dKs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798679778; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=XVuhXkstJqxv3h8XZdMY1Ie6b3rVvNkvqy35y5HKwc8=; 
	b=RR+HtQbocOe0FIR5Z74NdYVtMxphevBsnOS/mJxDiJfl8SV9iCSPn6ACQc7+WdVTyYWKCemirW807BQ2UFu5WvqFlfrS9WqdcwLmYK+TSmnwizVMckpMYACA0iPF2pZJp6nGjfD11xEwIX11rxbPEHDr9C+u/oVkxv/N0eL2rbM=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=BC10UMqubIQOit+1bFsevLi8ivIKO24po4EZhLbTk6stoblRhobYUToO3izoqfjMxCkYUlwxpvjuc3rpXF87Ue1ql3XkQqjU5W6V0W4SHGU/1m5eRm9cG8K5wLR7G6nwfMKkB9vJQzBsA3PoVTyjt5n1vDfGhqxYdXJcUSKlSb4=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=XVuhXkstJqxv3h8XZdMY1Ie6b3rVvNkvqy35y5HKwc8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798679775736239.46522013200376;
	Wed, 30 Dec 2026 17:16:15 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Usama Arif <usama.arif@linux.dev>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	davem@davemloft.net,
	terrelln@fb.com,
	dsterba@suse.com,
	hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	linux-crypto@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] crypto: zstd - Reuse the compression context for one-shot requests
Date: Wed, 30 Dec 2026 17:15:58 -0800
Message-ID: <20261231011558.29964-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217141046.3875611-1-usama.arif@linux.dev>
References: <20261217141046.3875611-1-usama.arif@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
X-Stat-Signature: rojdgo4sti7f5366pqyr594f57at5a89
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 088BA2000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1798679797-966008
X-HE-Meta: U2FsdGVkX1/zux1fNFI1dAdJzH9+5Q3pqNoqwP4Mnr2jd8yxlqr3wvJpTC56flQz2uhzapcV8k9AAJtsbMOOmNhRcMo4fOMV3UQvEAHn0WyH33KrBC+w6G67FHPg6Vykw+jcCitegMdfw9YM76+ATKinHBP+XeOs7TS+Hhxs8N2wRO0h7NMwnPnzd8DSL1iE4ML927YUnC6c0/EZNX7G1JY1PE3TqwsOKNqz+Rhn4uqrAM6uQ04j9CqU2ZomFIoX7pfSGKrrc4SYLCoXTNKaDBdFRdbmau39fCc7Xz509ZDNzikf/x7epCTt8fDOSFny71N0nYDbrtSy6jwlGqFyB56NmmIbzTcPnWiF5JiZoKzuUVqblnuDaMwoGgoDv99ieGvQxwvfGWtl/U1ahhN0yFiVKmBwIwaH+cJnL2IaG1kISGZisZe2iKLGzMw5PDngT2rc9ZTcfs+bXQmJEdQKJ4HsBJg3/L4CmZV3lIfmecNz6leC45iPKlmK5rX5iWzA+khLsw2RlnzoxDkkIYQdqrvjvPIYxsVAjYzuGZFhtNEjjdxteSeDFtznMpi7vEeJIXroEaaxUppLusbtnpHGTXkT4vKCTEQ4FZQIOPKBWghiGd3mIkxzwS1OcugXwv6/Tnkkk3hckVvOnzg1Z0RTThzwtK5vhEif/4beb+1bQRHebI5rlfD2ybkY9tvrVhTnoW5Pr7xVFtlBuEipuEYRFifp3ICaN+RbiGTieJ7Glc+fDm6ghd9n2cNcedjaPQnBfCQv+4TNuvnCPRLlDvOYbw1MufIeGXef8gaWbaxWRMZmTJwSi51ilX1viQANZ2ksPY85UIQzk2FIukaG6H2Q/h66U3od/CzFzLZ2Y/dFHsIFzXD/iDvNxRfGnIyGXB30lwIZFYqiMTx1Lm2v0xaAoCKSzARgh7Tp/+ixXxTXxextnZQ+D+LXytsESzSZB2wGFb/L1ZtTj4c3pizJxeg
 uIYLKwak
 Gu9rmMbBRJ4/BphBTv1Bwt6MCzhmjt0SI5pk6C4uD8NIjG40iEYE1a5C3IPXUTA0Znko04/nDsqJYRBCuzrD0eDYJzPjyG+2G7q5ay9oAkfc4LAoy9VX9qiul2mC5iLPBdBm/wDtjkmQiHlrAGbzBYWe9buDlg9SM1H8I4uQofMq64b+a7vFJ17SrjO8RKu+gBDG2dOoIf6dB1ojnnEZcmOixLeijfpO1PVJPJLBt9H+UC5s6C+5A/ax3UZqB4Naa2rbC8QCrUjEa/4d6YQtO4CWTrE9gQBQNUG78Z2cWtUD4m88uDSggcGxz35lP+p6OFcj0vcnRQqXXfAPhcAx5qF1kL+ZPpLW6bmOpmdmZ+VW24ozmKs5ZL3HcFD3rVxG+dTPOAfyqUdHwq6QXO36Md0tWL5NoSppVtDOQkqXsUKnIawTF/Wo1uwnQrILV7/AuulNoNf3mxsnbolIDMIh7pwYY21t34B5d+LHmNiMA9/GOIhg+HstfUqui68HCGbuA/VeWJxjucaX3zJDJ57NK8TRcnw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch looks correct to me. Its output matched a fresh context on
x86_64 and arm64 with KASAN and lockdep. I also saw your speedup on
x86_64.

On Thu, Dec 17, 2026 at 06:10:46AM -0800, Usama Arif wrote:
> +	/* Reuse only a successful one-shot context under the stream lock. */
> +	if (ret || stream_initialized)
> +		ctx->cctx = NULL;

I have one suggestion for you to consider. The check above could keep
the context after a failed one-shot too. That saved CPU in my zswap test
when pages did not compress. How about this instead?

	/* Keep the context unless it was used for streaming. */
	if (stream_initialized)
		ctx->cctx = NULL;

Reviewed-by: Laveesh Bansal <laveeshb@laveeshbansal.com>
Tested-by: Laveesh Bansal <laveeshb@laveeshbansal.com>

Thanks
Laveesh

