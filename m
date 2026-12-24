Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E6A01606A6A2
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 16:46:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQrjnEi3
Received: by kanga.kvack.org (Postfix)
	id F21486B00EF; Thu, 24 Dec 2026 11:46:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ED2096B05B0; Thu, 24 Dec 2026 11:46:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE8856B05B2; Thu, 24 Dec 2026 11:46:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B02E66B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 11:46:19 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C35EF1A038D
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 16:46:17 +0000 (UTC)
X-FDA: 85579454394.19.EC0C31E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 28732C0017
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 16:46:15 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hQrjnEi3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798130776;
	b=X+Qwtv2JZP4P6j+vwymj9eridVM2g05bW0qkDfmQqBDNN3SRNZkQRP/AaBNoT6BhiGvdzZ
	6pOTDAk40REg7/gQHaMsb3J30cnWQywHE21uiT6PVJbC7D0v+35d+LyJlbp0fIge4biMuc
	6nRhnRJRqiC9CXZuhq6VzNqxsHPeiXU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798130776;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7fABZkZ6gxpc/3ATQD0P+ENBgJ2AwOl9UsrhU1pKVzc=;
	b=Be4hGqi/KXilM/E4Sk05ZTsHdKe4O6ddP957mw/BlUBvah+TT2PLjWcexz/zMHCjOnTR6/
	yp8rMcyK2d/eHQxHMUhnTTU6ZyBMzDQjkSiGyFP6RmjHNK9hJGQ/8gMCMWpqrgOQE/oX+R
	we0oBy5fnbSQt8VcOsP9MPV3Dbt8Ml0=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hQrjnEi3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E893860D50;
	Thu, 24 Dec 2026 16:46:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3340F1F0181F;
	Thu, 24 Dec 2026 16:46:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798130774;
	bh=7fABZkZ6gxpc/3ATQD0P+ENBgJ2AwOl9UsrhU1pKVzc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hQrjnEi3OQWMdayJkf73b6arDOrYvRYz3KublFG4eNKleYo0COeKdvz+TWQjILmqr
	 sNDepAiZ6EjrexwW3hYdbCQgGBJEHvINOdB8SRX8kbcFyfSaFXQzKLxjJtVxe5+BZ7
	 uDdYm2iLiZ9wLkG/YXFRFBwD7LIOh9UmHy5S4LGCZxUs09/xDG2llBsujPkIKeWPle
	 Y9BbFq1E1HEMQLSVRNwm7R5XLq/1PboxJi6D+A+vQ3RVXvZYdMFap+ivFRaCKUPCG5
	 bxwDTFbUOKTDuuq9RAtvb5REfc9lEQ7nRDL9Pn+7GTicv64VsSt6wZmX3biueGAd3V
	 gntlz+Fs4pugw==
Date: Thu, 24 Dec 2026 16:46:09 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Colin =?utf-8?Q?Sch=C3=A4fer?= <colinwsnm@gmail.com>, 
	Andrew Morton <akpm@linux-foundation.org>, "Liam R . Howlett" <liam@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Pedro Falcato <pfalcato@suse.de>, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] fs/proc/task_mmu: reduce per-PTE and THP overhead in
 smaps
Message-ID: <ay1LhpFhttuKYmTg@gremlin>
References: <20261222231710.319374-1-colinwsnm@gmail.com>
 <c6f24a01-f3ea-44be-99a6-093f771e6527@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c6f24a01-f3ea-44be-99a6-093f771e6527@kernel.org>
X-Rspamd-Queue-Id: 28732C0017
X-Stat-Signature: pny9cwe9568fdttikprnryyooh13xbxb
X-Rspam-User:
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798130775-877887
X-HE-Meta: U2FsdGVkX1+xwG4dtaGYm2qt1HMI/T3NzFySsXHrgPQvj23w21mDaUGFPujrOy0ESB1wptFx6MLMxfqbNoFpEXVTHMGxom9HqpCP1SigyAYXO29F8qm0cd7gkOq5WJN8OPmC2Ec9ke6Nf+H1Ipr8kVHI59wgEm9rHVaGjHGRg6BhBpzw0btGmNhU8Lpe/IX041ePmvj4CKuTUPpk9TVNBxIfWtr+zw5d4ABhV01lQG5fW5OVXu9NkbQeexWFCTUq8mL8qnFwDyAhagW6H7b7PzvP5Sybnexa5gM/TH5f/Nej4NPTxVG2+SNX98viyyC4VIEu4h3p+0+6SbFCWd6mmM3+6+3baRoqyRvyiCYmhad5mQoJ52NCVdbdDtq7orqckCaUZeMSWOfnZK1WMRaYNr7TT17b8x/bOLmIqVxYd+XVUzAio1skKd6jCen4P4+OW4vElCQBMynFT1h3ISRqkpjXtUSsFnE87zD8MkedDGis4zNyqI2n/nvAI21huSHN73JiwwHjFW2BrGOb7PKW7zzEnXi1G5TxJ978mSQrZRwc9ehV0kk/wHkPmCHTCkUAbUs0k1ARfxzuLHAFJwJT0w4bfcg2layjPfRSCdmuUBMUolu9f3eonM2CCF2iQQihimJVbWelmFIz5JLcGUMt8GlEOQI5wY7+pFAKJWPo91lC91TuwWNQA7e5G1tsJqO7JscVKSegOxfXp5ritWvj+y8n5wAYevQeDBuY2H7BqMuQMmKtvt6ws+egCm2fCVAF7mMvGpfd40Ols8PL9mdfvHISO3SUFn1iVk9QZL+SUlkFtHFLie65QwmqtUhMSlGIaF6qokrdAM+ULpcrVwqWcbZO3gRGvEIqCPD1JDCGhhwgvBmPnt37k4LNEQ5fqs9rtjCZh46tXkgvKxPPa0aYrPE4ly0FjznAjun0uo09As90c2WtrTwrIJaUXIlICOGy9v94sE7aBeoxoZ6Oyw+
 8xFlAn2z
 CLNg7Le4757P6Twast1Opiik8XrF4fqFUmXAMAYdYeeIL8WFRAO8T7wMRB/BYWFx2we3LiU63k3bfw/cDLRyZl0blOL+DjipodYEy4PbTd7YAbpaBuEi3mmfg7JqHGs4WMqnKBMb2KZuwGO71TwwSRstVN0CfmpR32flO2XA2VT+IZN40Y+PJehz4XDHoQwcVD+uXYu+PJi9/msZSx5/kVU4P15f4dBgzl8BSpUYxFvhbAqueBimXACNg20g0ppKyN2G1qsI0XFJUkygVRCalsFXmovaXds95JTHXECJDDyfySmuFZN/vbq8Uu7hAZGfqYRf0V8ql9cQfRGVGUm4lh9bOAY8JvYLk1QDTb0LdI/07DaSdQ3wKeZelzRCtMUqmwGSxn3SPcnW19ULDHOyxaracmkpkuPKwppFnO3GpV0LxdrD8ORtAefdwiIh8mVNl7JCaLKZgb7zsO1MPWfRkbIs01iCAcYHSM9yucnAPDRAgVpI2HcTzdTKQv34geYhpifd1HrNkWuONmoDJmsUiDpxL9NDW3Pl5xaZR4x2J+RL8faU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 07:19:54AM +0100, David Hildenbrand (Arm) wrote:
>
> Thanks, ignored:
>
> https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

This'd go through the VMA tree now, so let me say... also ignored :P

Happy holidays, relax, enjoy, and resend when the next cycle opens please!

--
Cheers, Lorenzo

