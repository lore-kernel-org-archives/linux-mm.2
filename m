Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 90F90606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 07:02:43 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 50FE66B05B0; Tue, 22 Dec 2026 02:02:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4BCD76B05B2; Tue, 22 Dec 2026 02:02:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3F9BB6B05B3; Tue, 22 Dec 2026 02:02:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 23B7C6B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:02:42 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9587BA01E5
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 07:02:41 +0000 (UTC)
X-FDA: 85570726122.18.4B4D95E
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	by imf31.hostedemail.com (Postfix) with ESMTP id C77C42000F
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 07:02:39 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=none;
	spf=pass (imf31.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de;
	dmarc=pass (policy=none) header.from=lst.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797922960;
	b=LQCLPDSmxdx8+RkdhRBaOTuuv7rA5Livfmbx9eY/Z4/32Eb+aEvZPX1C2k1GFhYIW4eTaH
	cm6Kxbz1nDzyEMgRLqJRECsJtV+7WpiF9LbVLMSdN5bH/F66FoqxHUSCPxxqtH7yKNVCB4
	hf/YqkCrvLYnmSdcTmTE/7Uv1mcNdtE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797922960;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tBNqaD6VtkU/ALGC6XcDQ1aR+vif7h6cc2yhdj0Wvqk=;
	b=6GShTPMR3N6mtbJ+WDwJSc5Sb8SlRggyLMEWINZSYfMSaRuScQpWnmPlWnfQm5KYjlOTrB
	ZQVU7io9ZQy72JvpOnHZ/zPNwi6cjAqeBtbl7CUicXd1czOB/kH9jNcKmfwRaLed00REbk
	3Pb48p1ONEI2jOkI8+1rH8LWrwihxGs=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=none;
	spf=pass (imf31.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de;
	dmarc=pass (policy=none) header.from=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 1EACF68D7F; Tue, 22 Dec 2026 08:02:34 +0100 (CET)
Date: Tue, 22 Dec 2026 08:02:33 +0100
From: Christoph Hellwig <hch@lst.de>
To: Mike Snitzer <snitzer@kernel.org>
Cc: Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>,
	linux-mm@kvack.org, Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org, Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>, Christoph Hellwig <hch@lst.de>,
	linux-nfs@vger.kernel.org
Subject: Re: [PATCH 0/5] mm, NFSD: fix WB_DONTCACHE_DIRTY drift, skip
 redundant DONTCACHE kicks
Message-ID: <20261222070233.GA7845@lst.de>
References: <20261208040551.94273-1-snitzer@kernel.org> <aybV-VcjXdxKfNNf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aybV-VcjXdxKfNNf@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Stat-Signature: y9sm61hfpqoagq6y41375ezunqxtz6bs
X-Rspam-User:
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: C77C42000F
X-Rspamd-Server: rspam01
X-HE-Tag: 1797922959-51012
X-HE-Meta: U2FsdGVkX18Fqo6hK05k454kVNn6HMub9ttTcYgWnqagVXgqqQP8nVbAAUEzxLFZYZgFVYHb2nEAM0PranzcOe8yCIJ/ANHQQNGhDK/lUUGLdRPbH8mggVXDP9ZranJtP/n9vElfv6sJLkB8LNnpJIg56uPLoGK8FLVXP3lBHYCaYWjuaqvIW302jCKlIX0AGAfp2eTfThReeI7UzElD+YGOiB+hOoFK7VkQ5dQz5jRR4wbYL+yHT/doi0j5BuUyDI/xTEsy60tKZ5cQL+gWkgENRbRBXSswRldArI/B/neqtLZbXQgSKThUKb6s4Sw+JBYwmUm/3D7RdmZIQ1d3tR9rsTz57KlDnQbYSMqMGVB/GMEixm34s1/kqP6mKvUO/cUDPccfrvwwEPj4g6voU1rulwwR7Q+Yuzkzs+v0YIuJklkaUyPK+6NFxg52uwAIgfPBl5kKL1+ySgCFpZ+6ovEotJ6ntaC4ZaTNq/kPc142WhcwIos4vUnfshtOQGBa9oTgBBMWWvlJC7YjjW3xxWqd5UTDKs4Zbyo90lv/2Wm4FHHqAwsH31KChQBjrMzfeLf4Vb6gXFGpyG1mSytPudPJr9/+eyGwVdjq+lxB0OvY3Ow7JQHoEjxPEWRffg8yWcRW4fqF6ZcFYmPXt9CzTSwl3hwl0p/B/xxBW9pusyK/UshKBOdVNg6XiIz9hOrmNCp9bgDcVe9PuGrRMtFeQoEX9gdGYXzyHydmeLka1zMqWXK+l96tvoyxipS3yD+J/fZU09MyTc6pmNH7i/Vf/u1433YhgcOD1+d4xioE/y9c8UyL4jgVbTOYVvuM84VHjH/CQ7/LzxhZG6e3GwAPqdzcHmBnYF9f4zeciYzWBtb8fynAOCdf0VTrrGbLHJlwLWppr7p9yrcgGK+4kTYqmzXUxKgy453mkBGW09evV/LGyyjLR+t67nqY0G9+KGq1d+FS9fkljyTr1fDQd15
 918pIRdq
 Olbp9BP7BJoWN7ptZpZYS1a/Ht3I1xbgs5mMyOMJJwFYYF1Vqz5XqIdx+6s/FwspWuaYkR2m5RNDZIiU8A7yk7woD05JoBEaH2rv4qS3++gWnNreYmMxxyJXr64F9EBotb/nlln3gB+Xy2dRXxl76WbF9JroVZ+5NqbRhveEfS9xGv4w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 02:07:37PM -0500, Mike Snitzer wrote:
> Can a maintainer please pick these fixes up for the 7.5 merge?

Only 1 and 2 qualify as fixes, the rest is still as controversial
as ever.


