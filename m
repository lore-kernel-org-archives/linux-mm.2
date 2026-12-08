Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 55F27606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 15:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4+IM17J
Received: by kanga.kvack.org (Postfix)
	id 7633F6B05B2; Tue,  8 Dec 2026 10:39:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 73B196B05B4; Tue,  8 Dec 2026 10:39:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 650506B05B5; Tue,  8 Dec 2026 10:39:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 436056B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:39:27 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2D00E120C94
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:39:26 +0000 (UTC)
X-FDA: 85521225132.19.E3A4FC6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 236E510001A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:39:23 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B4+IM17J;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of cel@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=cel@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796744364;
	b=BofMuz9TxwK0WqVxw7EfNK8+Ra0UdmbGp37nlLMcNPlrVonhrmGQS5QnF5Oxc1BHKU8Dn9
	a20gTbJ7EtMcKSbkz9kMWdg25a8pKwAxReWMQaDWdXhznyVll/nyVDGd/U2d81BakEWw3b
	LtFDnDnOVkWJf/kFuSQrSVhp0t9djn0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796744364;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=p9fDficuZdqCRnRQKYt4SVT5GJ3RSGVHGcFlrC2KwPk=;
	b=p29LU1jlqAeO+FwheWhVkDKqIaNnUE5hMx+HOELU22VympiXj96iaLEC27RD5zWGjYbVKd
	44x552NKi3MSxbyvKdY79s7KT3BW5ckGvSOlRy92RunAWuWaxrUOiccBqq/KkbI/IMlrBo
	Uds7tim0+iQcqAzD3MAw+fnZ3PGSbvM=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B4+IM17J;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of cel@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=cel@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 915246210C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:39:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B17F1F00A04;
	Tue,  8 Dec 2026 15:39:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744363;
	bh=p9fDficuZdqCRnRQKYt4SVT5GJ3RSGVHGcFlrC2KwPk=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=B4+IM17JLAsaXmqnoXCZPukdBqgOADaQcTb372GPx/m1ZM+n64cHy0qeh/u6p6a+v
	 RknUZr4Hmx2rVSI6T2+fkD40SjzO8SFQXTkWv/TOKZQkbeqvep8VElspUfD2sG5dO8
	 T2Yp4Cg+gVLdivkdfjMY8+xWOTJRY3f3aeyrNCuiSAW/8nMYKUp71shxQnYI0Gr7Kl
	 Xk9RSbqcNEQ2jTyDeCU7YtxLWfYCU6KSZRp9AeEf9U9fNfUJB43OMHRkw43Z+Dkncd
	 +0i6frSy8pj9MDIR40FpqeHYtpx/jGSMfyucXiq283kWb03XQvmgLdq4C6cDd297H2
	 bNto3qPiL1vpg==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 358C1F40066;
	Tue,  8 Dec 2026 10:39:22 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Tue, 08 Dec 2026 10:39:22 -0500
X-ME-Sender: <xms:qiQYaznTwR2Zg2HzMizY_m-3ts-lLz_jDJglvU3F_bgSvbbortyHZg>
    <xme:qiQYaxr5ZtGiTDpdyH1pKaVGWkqo3xuGoITNSWntSWYh5j7BeLAVsgiNfIT-hodhi
    OZ-EyP60unROyOoFRtCBMnNz3NfJWAMVCUV67YuErms-fkhBNmsL4HU>
X-ME-Proxy-Cause: dmFkZTFDcznxYD/kEe2O/omXf9kwnzZTu10B5YTDdNl4yHnNjS4vbVf24y+HgOhLxG+Sz8
    senBXoxR9KpHeHgi+KdQjQjfdYWofk4BwlS3c28T8s8dyUyX1bbO6DdSmlXOc9PdpdA8zV
    +uWl4Ft6e4CjpNG6hAFl6Cgv09DPGPu+8jhSmOu5Bh2RQSkpsnP3bTrEhla8YhUIBMlEEe
    UobK34AWgGdW2GvnwqXS2FruMR7ww9UZqvcBOVbRLtwzTmR3gAVazwJIHl+ncBAjBbP8C3
    s1Dm7CwYkd48+bs6NXDlmdhjDiXjYKx6w3+hfJwe/MVcNQqWwiKWRV39Hk+0zEhaEWjQjB
    kpnn3CC0ClWTEWiCFkD0oJnFeIT2rRh1VY0JISsAcN1zZaRkHrbycAa9dmBMlaKzd77ngx
    SwSsylzhNUgkUFnwB5y/u7hK+YznPy6abX8wnEHbBurrQt3ZFeoLxP1+g/G4bMpGiI6f9d
    KQ4eTLhng00BwkZ8SJSg9EGDvAPURPGN4E88W9gbnYJUXegphaCfLZGQIFoWXgiBWRgdog
    K57APkL5pkXxVBwZWEfUVsbaEfkGsuLswSTD7Hpd0UhwcZTHf/q1WivCpWbkpe0/M3g6+D
    0cOUc6VmZs6SDkw/4ftKksoNJ92uGCenuuqFD6tmmIaK3T6kKGHd4zBFJU5A
X-ME-Proxy: <xmx:qiQYa725U40dndxSsyuHtC9A3WPMJTVRBqGwLz5Mt-0UXSRnJj10iA>
    <xmx:qiQYa6iZY5d2WMXRm8nkg1gVUU8S1yWFpJaK5v6BkBdPdVS8Kfv_Wg>
    <xmx:qiQYa8lYXBG16LH4h1OfRvSoBL1xj-MmwNb2dSCNxe4_iVO_4s2bfg>
    <xmx:qiQYa4ZKLvt3bMSPzHDhSMqRk0B8WgjH4_FmQuu_MENX-uIGbE97GQ>
    <xmx:qiQYa_FX2ORQEyEdcaXoVdsPWesfdUjh0KmAeZLufgg-qrmUxG26_D0s>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 18755780070; Tue,  8 Dec 2026 10:39:22 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AarnUgkMEl8J
Date: Tue, 08 Dec 2026 10:39:01 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Mike Snitzer" <snitzer@kernel.org>
Cc: "Matthew Wilcox" <willy@infradead.org>, "Jan Kara" <jack@suse.cz>,
 linux-mm@kvack.org, "Christian Brauner" <brauner@kernel.org>,
 linux-fsdevel@vger.kernel.org, "Jeff Layton" <jlayton@kernel.org>,
 "Christoph Hellwig" <hch@lst.de>, linux-nfs@vger.kernel.org
Message-Id: <4fb19a99-fd82-498b-adf1-233bf4c6462d@slotpi15m67>
In-Reply-To: <20261208040551.94273-6-snitzer@kernel.org>
References: <20261208040551.94273-1-snitzer@kernel.org>
 <20261208040551.94273-6-snitzer@kernel.org>
Subject: Re: [PATCH 5/5] NFSD: do not kick DONTCACHE writeback for a WRITE that NFSD
 syncs
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Stat-Signature: fy64ae7d5k5peszdxw13pn6qxwochm1c
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 236E510001A
X-HE-Tag: 1796744363-521417
X-HE-Meta: U2FsdGVkX19RuundP10RL2JPnrHD437RoaP0nhIAu79F5egMeWd78wqPswoG9GBrnZ8uFrJVvqgPoKVgpCtrM3ZcDFG2XD4gIjJbhE1aa9In+J+NAQop3BYP3D3AC03MNy0M9RVOfxoGEPDb2mZcB1fuXEv/gJkZjOy0eIfUZgDkIT2xWpQKteBCqNGFl/7uRM7gfO/WplUYa3d5ocON30Qob+YiQbNDRjvbxKO9KSNB9CDOK/BqyIVAQaz0U0YSbzUQ9br3gy9YFueScXzigWcaX5HbYMpC5KKKC4mK9/rfFt8j/9YOKLC7LHs2AEC8oL7+FF7+DRSAjKQXUx6dYVc1vs95n+07sWvEVZzWfhWgem3IFmgWMJWANqG5rH/3jCtTnL0oBFlMZQ+MGGK0BM8cLvscpY/eiymtAsJmVqzG0le4QEiCllirOxPzCBbvyJjK9Odjq1FWA7vlPrNop5CeDfuPIh44c/UpF6zzq+s+MiU7El49tNtIK6mYMB6dat1dhDYm5Kdcs8htjSCE/kub7at5PKD0Xd3D4WvKjVbMXZgF0EMkxKXhnHyCbNDr5Yk/ewr5Ub8/7hiAEvGgaFKXpRfXK+FNzynOWXh3Fd5quleROOCjdbRUmX2cu+Af6lxvvJdCAjOL4H7d/gvHhPMLMOEBZnjRp9baL6waTXyd3LCTYVRV8sUD/UVB3KsQem0QiFeVZflnzqe2gxkB7VdCRF80V8EKv1PKU7jcvLcIp9I0vsqbyBSU8R2pS+vLeuSyaXu31CaXohXKG00qakYMaOZJ7oWI/2PKWXl8pwaQvdlBUJE00twVNgkwTKPqiwlXn1YCTBKVOVaMqiKUuLHU+8nVMaDOSJZIT0HfhLcpAPAXbIMehkAAFbZNnl+mVBaEQSEFvfgX59U7W2wxpaDXNfEmMnMwesvDPIyu08c2CGQpsUbrTtyiDekcWFUHf430Eo87/dYES/z8E8g
 Q3nqap9a
 kRnXf3fIJC5LnE7IZq8og63Lpz5d9R11yyn70CyHgCxap0kVWM7KhBFRx8yR9DWG7Xfagq5/BX7N95RhSubwYo2y7NEQ1kzBlH5cVfE99Ac+jrH3L+PkJcJQy/gkb4DPIGGCkNMjLDf8Q6yE9lUuiGvSP2eJPdISnJ/hhELS6yABA721FRCs3YpipdV5l4kiAjtL2k+/tFpBxxkZ6lZ/LQLss+zA1kkkeXnqbM0VOTwZFx4p1b7kGsYSNIkhyBG424qiSipprPM9ieEl0xi+KQSKc6NUQGLJGBvE0pFfYWWulPGE3e5Mj8GmVCwvFnmaxzb8w8Xrzw0M7PTvV6VAB/ldqzx9mIS3gvG2a00Ma3l00o//vPZwDxujrWFYaUvVSTuYp3DSMYb3/+6k9Fc5N879+aZCWN7kL0d3gMFRipO1NP2P3HaTrIUUEHf9SLC9zDgPQmXtHCMA0Oi6dRQh5KAsqrf/NYu0TcbyH62MtRLT72sOmHoyZfc7I+FQwBlif2fCmgKDz8x5b+5jf/anvmYC6ryWNzk+foRqK/6Ns7B5fXzg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mike Snitzer wrote:
> @@ -1565,6 +1566,8 @@ nfsd_direct_write(struct svc_rqst *rqstp, struct svc_fh *fhp,
>  	*cnt = 0;
>  	for (i = 0; i < nsegs; i++) {
>  		kiocb->ki_flags = segments[i].flags & ~sync_flags;
> +		if (sync_flags && (kiocb->ki_flags & IOCB_DONTCACHE))
> +			kiocb->ki_flags |= IOCB_DONTCACHE_NOKICK;

NOKICK depends on the vfs_fsync_range() after the loop, but an error
from a later segment returns before that sync runs:

		host_err = vfs_iocb_iter_write(file, kiocb, &segments[i].iter);
		if (host_err < 0)
			return host_err;

Suppose a FILE_SYNC WRITE splits into a buffered prefix, a direct
middle, and a buffered suffix. The prefix completes with NOKICK set,
then the direct middle fails with -EIO or -ENOSPC. The prefix folios
stay dirty and counted in WB_DONTCACHE_DIRTY, and nothing schedules
their writeback until periodic background writeback finds them.
Before this patch, generic_write_sync() kicked writeback for that
prefix.

The client sees the error either way, so data integrity is not at
stake. But those DONTCACHE folios linger in the page cache. Should
we care?


-- 
Chuck Lever

